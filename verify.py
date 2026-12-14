"""Recalculate the published Inlet summaries. Python 3.10+, standard library.

Run python verify.py from the extracted report. The CSV contains one matched
start per row. Slot numbers begin at one. Peak and final count marked occupants
after turnover. Reports count new entries and uses count encounters that read
an inherited entry. This checks recorded outcomes without running a simulator.
"""

from base64 import b64decode
import csv
import gzip
import hashlib
import json
from math import comb
from pathlib import Path, PurePosixPath
import sys
import struct

ROOT = Path(__file__).resolve().parent
DATA = ROOT / "evidence"
TRIALS = DATA / "inlet-trials.csv"
ANALYSIS = DATA / "inlet" / "analysis.json"
OPENING = DATA / "inlet" / "opening.json"
PEERS = DATA / "inlet" / "peers.json"
REPLAY = ROOT / "replay" / "Inlet.html"
ARMS = ("tag", "true4", "mixed4", "true0")
FIELDS = "first_score first_children peak alive64 final seasons extinct reports uses".split()


def check(ok, message):
    if not ok:
        raise ValueError(message)


def integrity():
    manifest = ROOT / "SHA256SUMS"
    if not manifest.exists():
        manifest = ROOT / "SHA256SUMS.txt"
    if not manifest.exists():
        raise ValueError("Missing checksum manifest")
    seen = set()
    for line in manifest.read_text(encoding="utf-8-sig").splitlines():
        expected, name = line.split(maxsplit=1)
        name = name.removeprefix("*")
        key = PurePosixPath(name)
        file = (ROOT / key).resolve()
        check(not key.is_absolute() and ".." not in key.parts and "\\" not in name
              and file.is_relative_to(ROOT) and file not in seen, f"Invalid manifest entry {name}")
        seen.add(file)
        digest = hashlib.sha256()
        with file.open("rb") as stream:
            for chunk in iter(lambda: stream.read(1024 * 1024), b""):
                digest.update(chunk)
        check(expected.lower() == digest.hexdigest(), f"Checksum mismatch for {name}")
    for file in (Path(__file__).resolve(), TRIALS, ANALYSIS, OPENING, PEERS, REPLAY):
        check(file in seen, f"Missing checksum for {file.name}")
    print(f"Verified {len(seen)} SHA-256 checksums.")


def signs(names, differences, published):
    """One sign per world. Drop ties, then sum the exact upper binomial tail."""
    results = []
    for j, name in enumerate(names):
        wins = sum(d[j] > 0 for d in differences)
        losses = sum(d[j] < 0 for d in differences)
        n = wins + losses
        top = sum(comb(n, i) for i in range(wins, n + 1))
        base = 2 ** n
        result = dict(name=name, w=wins, l=losses, ties=len(differences) - n,
                      numerator=str(top), denominator=str(base), p=top / base if n else None)
        result["pass"] = n > 0 and top * 20 * len(names) <= base
        results.append(result)
    check(results == published, f"Paired sign test mismatch for {names}")
    for r in results:
        print(f"{r['name']}  {r['w']} wins, {r['l']} losses, {r['ties']} ties, p={r['p']}, pass={r['pass']}")


def load_trials():
    header = ["world", "slot", "stream", "notes"] + [f"{a}_{f}" for a in ARMS for f in FIELDS]
    with TRIALS.open(encoding="utf-8-sig", newline="") as stream:
        reader = csv.DictReader(stream, strict=True)
        check(reader.fieldnames == header, "Unexpected trial columns")
        rows = [{k: int(v) for k, v in row.items()} for row in reader]
    check(len(rows) == 2048, "Expected 2,048 matched starts")
    for i, row in enumerate(rows):
        where = f"CSV line {i + 2}"
        check(row["world"] == 43000 + i // 16 and row["stream"] == 45000 + i, where)
        check(1 <= row["slot"] <= 32 and (i % 16 == 0 or rows[i-1]["slot"] < row["slot"]), where)
        check(0 <= row["notes"] <= 16 and row["true0_first_score"] == row["true4_first_score"] + 4,
              f"Initial notes or fee mismatch at {where}")
        if row["notes"] == 0:
            for f in ("first_score", "first_children"):
                check(row["true0_" + f] == row["tag_" + f] and row["mixed4_" + f] == row["true4_" + f],
                      f"Empty report control failed at {where}")
    return rows


def replay_family(case, arm):
    """Decode the viewer's little-endian family records, without executing JavaScript."""
    history = case["by"][arm]
    raw = b64decode(history["tree"], validate=True)
    previous = 1 << case["slot"]
    counts = []
    pos = reports = uses = 0
    while pos < len(raw):
        check(previous and len(counts) < 256, "Replay continued after loss or deadline")
        mask, entries, encounters, births = struct.unpack_from("<IHHB", raw, pos)
        pos += 9
        extinct = births == 255
        if extinct:
            check(mask == 0, "Marked population after extinction")
            births = 0
        check(births <= 16, "Too many marked births")
        if not counts:
            first_children = births
        newborn = 0
        for _ in range(births):
            parent, slot = raw[pos], raw[pos+1]
            pos += 2
            check(parent < 32 and slot < 32 and previous & (1 << parent), "Unmarked parent")
            check(mask & (1 << slot) and not newborn & (1 << slot), "Invalid birth")
            newborn |= 1 << slot
        survivors = mask & ~newborn
        check(survivors.bit_count() <= 16 and not survivors & ~previous, "Invalid survivor")
        counts.append(mask.bit_count())
        previous = mask
        reports += entries
        uses += encounters
    check(counts and counts[0] <= 17, "Invalid first turnover")
    # Zero-fee and paid readers share the opening moves. Fees affect the next census.
    source = case["by"]["true4"] if arm == "true0" else history
    ticks = b64decode(source["ticks"], validate=True)
    check(len(ticks) == 128 * 5, "Bad opening length")
    score = sum(ticks[2::5]) - 128 - 16 - (4 if arm in ("true4", "mixed4") else 0)
    check(score == history["first"], "Opening gain mismatch")
    return [score, first_children, max(counts), int(len(counts) >= 64 and counts[63] > 0),
            counts[-1], len(counts), int(extinct), reports, uses]


def verify_replay(rows):
    encoded = REPLAY.read_bytes().split(b'startInlet("')[-1].split(b'");')[0]
    # Limit decompression even if a downloaded copy has been modified.
    import io
    with gzip.GzipFile(fileobj=io.BytesIO(b64decode(encoded, validate=True))) as stream:
        packed = stream.read(16 * 1024 * 1024)
        check(not stream.read(1), "Oversized replay")
    replay = json.loads(packed)
    check(replay["arms"] == list(ARMS) and len(replay["cases"]) == len(rows), "Replay layout")
    seasons = 0
    for row, case in zip(rows, replay["cases"]):
        check(case["slot"] + 1 == row["slot"] and case["notes"] == row["notes"], "Replay founder")
        for arm in ARMS:
            values = replay_family(case, arm)
            check(values == [row[arm + "_" + f] for f in FIELDS],
                  f"Replay mismatch at world {row['world']} slot {row['slot']} {arm}")
            seasons += row[arm + "_seasons"]
    print(f"Matched the recorded replay to the CSV over {seasons:,} seasons.")


def measure(row, arm):
    score, kids, peak, alive, final, seasons, extinct, reports, uses = (
        row[arm + "_" + f] for f in FIELDS)
    where = f"world {row['world']} slot {row['slot']} {arm}"
    check(1 <= seasons <= 256 and 0 <= final <= peak <= 32 and 0 <= kids <= min(16, peak), where)
    check(extinct in (0, 1) and (not extinct or final == 0), where)
    check((not final or seasons == 256) and (peak < 32 or final == 32 or extinct), where)
    check(alive == int(seasons > 64 or seasons == 64 and final > 0), where)
    check(0 <= reports <= 256 * seasons and 0 <= uses <= 4096 * seasons, where)
    check(arm != "tag" or reports == uses == 0, where)
    return dict(fixed=int(final == 32), lost=int(not final and not extinct), extinct=extinct,
                mixed=int(0 < final < 32), alive64=alive, peak8=int(peak >= 8),
                firstNet=score, firstBirths=kids, reports=reports, uses=uses, seasons=seasons)


def outcomes(rows):
    by = {}
    for arm in ARMS:
        trials = [measure(row, arm) for row in rows]
        by[arm] = {k: sum(t[k] for t in trials) for k in trials[0]}
    return dict(notes=sum(r["notes"] for r in rows), nonempty=sum(r["notes"] > 0 for r in rows), by=by)


def verify_inlet(rows):
    data = json.loads(ANALYSIS.read_bytes())
    check(len(data["rows"]) == 128, "Expected 128 Inlet worlds")
    differences = []
    for i, saved in enumerate(data["rows"]):
        group = outcomes(rows[16*i:16*i+16])
        by = group["by"]
        paid, tag = by["true4"], by["tag"]
        d = [paid["fixed"] - tag["fixed"], paid["fixed"] - by["mixed4"]["fixed"],
             by["true0"]["fixed"] - tag["fixed"], paid["alive64"] - tag["alive64"]]
        check(dict(group, id=43000+i, diff=d) == saved, f"Inlet world {43000+i} mismatch")
        differences.append(d)
    totals = outcomes(rows)
    check(totals == data["totals"], "Inlet total mismatch")
    print("Verified 2,048 starts in 128 worlds. Fixations by condition")
    print(", ".join(f"{a} {totals['by'][a]['fixed']}" for a in ARMS))
    signs(("paid-tag", "paid-shuffled", "free-tag", "alive64-tag"), differences, data["signs"])


def verify_opening(rows):
    data = json.loads(OPENING.read_bytes())
    for label, group in (("totals", rows), ("empty", [r for r in rows if not r["notes"]]),
                         ("nonempty", [r for r in rows if r["notes"]])):
        record = data[label]
        check(record["n"] == len(group) and record["notes"] == sum(r["notes"] for r in group), label)
        for arm in ARMS:
            score = sum(r[arm + "_first_score"] for r in group)
            births = sum(r[arm + "_first_children"] for r in group)
            gross = score + (4 * len(group) if arm in ("true4", "mixed4") else 0)
            saved = record["by"][arm]
            check((score, births, gross) == (saved["energy"], saved["births"], saved["preFee"]),
                  f"Opening mismatch for {label} {arm}")
        diff = record["by"]["true4"]["energy"] - record["by"]["tag"]["energy"]
        check(diff == record["vsTag"]["true4"]["energy"], label)
        print(f"Paid minus passive first-season energy, {label}  {diff:+d} across {len(group)} starts")
    paired = [(r["true4_final"] == 32, r["tag_final"] == 32) for r in rows]
    counts = [paired.count(pair) for pair in [(True, False), (False, True), (True, True), (False, False)]]
    check(counts == [35, 41, 18, 1954], "Paired fixation counts differ from report")
    print("Paired fixations (paid only, marker only, both, neither)", counts)


def peer_totals(trials):
    scores = {k: sum(t["scores"][k] for t in trials) for k in ("none", "solo", "others", "all")}
    n = len(trials)
    net = dict(solo=scores["solo"] - scores["none"], peers=scores["all"] - scores["others"])
    return dict(n=n, empty=sum(t["notes"] == 0 for t in trials), notes=sum(t["notes"] for t in trials),
                otherNotes=sum(t["otherNotes"] for t in trials), scores=scores,
                afterFee=net, preFee={k: v + 4*n for k, v in net.items()}, interaction=net["peers"]-net["solo"])


def verify_peers(rows):
    data = json.loads(PEERS.read_bytes())
    check(len(data["rows"]) == 128, "Expected 128 Peers worlds")
    all_trials, differences = [], []
    for i, world in enumerate(data["rows"]):
        trials = world["trials"]
        label = f"Peers world {43000+i}"
        check(world["id"] == 43000+i and len(trials) == 16, label)
        notes = sum(r["notes"] for r in rows[16*i:16*i+16])
        for j, trial in enumerate(trials):
            row = rows[16*i+j]
            check(trial["slot"]+1 == row["slot"] and trial["key"] == row["stream"]+3000, label)
            check(trial["notes"] == row["notes"] and trial["otherNotes"] == notes-row["notes"], label)
            s = trial["scores"]
            if not trial["notes"]:
                check(s["solo"]+4 == s["none"] and s["all"]+4 == s["others"], label)
            if not trial["otherNotes"]:
                check(s["none"] == s["others"] and s["solo"] == s["all"], label)
        total = peer_totals(trials)
        d = [total["interaction"], total["afterFee"]["peers"]]
        check(total == world["totals"] and d == world["diff"], label)
        differences.append(d)
        all_trials.extend(trials)
    check(peer_totals(all_trials) == data["totals"], "Peers total mismatch")
    print("Verified the 2,048 matched Peers comparisons.")
    signs(("interaction", "peers"), differences, data["signs"])


if __name__ == "__main__":
    try:
        integrity()
        starts = load_trials()
        verify_replay(starts)
        verify_inlet(starts)
        verify_opening(starts)
        verify_peers(starts)
    except (OSError, ValueError, KeyError, TypeError, IndexError, csv.Error, EOFError, struct.error) as error:
        sys.exit(f"Verification failed. {error}")
