# Origin

**When does information pay for its own evolution?**

[Read the full research report](REPORT.md) · [Watch the 52-second film](https://raw.githubusercontent.com/sfdimarco/origin-selective-intelligence/main/replay/Inlet.mp4) · [Download the offline edition](https://github.com/sfdimarco/origin-selective-intelligence/archive/refs/heads/main.zip) · [Explore the next experiment](NEXT.md)

One family reached **31 of 32 places** in its world. By season 180, it was gone.

Its founder began life with six reports. Before meeting a stranger, it could check whether that individual had helped its parent. The family paid for that ability every season. Did knowing whom to approach give it a better chance of taking over the population?

![A paid reader's family and an otherwise matched family shown side by side in the Inlet viewer](figures/lineage.png)

*Two possible futures for the same newborn in world 43024, slot 26. Each glowing branch follows a surviving family member or a birth. In this example the reader wins. The viewer also lets you find the family that reached 31 and lost everything.*

## What we discovered

Origin began with a .geo sandbox showing an expanding patch of space, simulated particles and small programs able to change one another. It became a series of controlled digital evolution experiments. We kept asking a harder question each time a promising behavior appeared. Could the program repeat it, learn from it, pay for it and pass the advantage to descendants?

| Discovery | What the experiment showed |
| --- | --- |
| [Copying can begin with one edit](REPORT.md#from-particles-to-a-testable-question) | Changing one symbol enabled a program to copy itself into a particular neighbor. Millions of copies in a separate run left prediction at chance. |
| [Learning can occur within a lifetime](REPORT.md#when-can-memory-pay-for-itself) | After the food associations reversed, frozen programs went from choosing the richer side 13.66% of the time in the first four choices to 85.84% in the last 16. Clearing memory held performance at 50%. |
| [Extra memory can earn its keep](REPORT.md#earning-energy-by-catching-food) | In one private foraging task, the best one-bit rule caught 33 of 48 meals. An evolved four-state rule reached the proven ceiling of 44. In a fresh test, 29 of 32 populations maintained a majority above 33. Shuffling which parents received the offspring reduced that count to zero. |
| [Social information can travel between families](REPORT.md#shoal-and-social-learning) | A file from a different parent improved newborn earnings over a blank file at the same price in 27 of 32 blocks, lost in four and tied in one. A full refund for going without access changed the economics. |
| [A good decision can still end in a lost lineage](REPORT.md#inlet-and-rare-founders) | Across 2,048 matched introductions, a paid reader filled every slot in 53 cases, compared with 59 for a passive marker, 48 for shuffled reports and 66 for free access. None of the four planned tests established a reliable advantage. |

**Our conclusion so far** is that information processing can sustain a measurable advantage under particular rules. The evidence leaves open whether an inherited ability to read social reports can reliably spread from rarity. The experiments do not show that intelligence is inevitable, that the agents are conscious or that biological life arose from simulated atoms.

## Watch one decision unfold

1. [Download the ZIP](https://github.com/sfdimarco/origin-selective-intelligence/archive/refs/heads/main.zip), extract it and open `replay/Inlet.html` in a recent Chrome or Edge browser. The recording runs locally with no server, installation or training job. The [captioned film](replay/Inlet.mp4) gives a short tour.
2. Choose **First choice**. The newborn with access selects partner 9. Without access it meets 32. Step through the encounter, then switch to **Lineage** to see what happened to both families.
3. Try **Reader wins**, **Marker wins** and **31 of 32**. The examples were chosen after inspecting the results. **All founders** opens the entire set. Select any cell to explore its paired futures.

The fish are illustrations of digital programs. Their branches, decisions, scores and family counts come from the recorded simulation.

## A few terms make the results easier to read

- A **world** is one independently seeded resident population. The 16 newborns tried separately in that world share its history. The 2,048 introductions therefore give 128 independent world comparisons.
- A **reader** can inherit a parent's firsthand report about a surviving partner. The paid reader owes four energy units per season even if the file is empty.
- A **passive marker** follows the same newborn's family without changing its abilities. It lets us see how far that family might have gone anyway.
- **Fixation** means every living slot belongs to the marked family at the final census. This differs from improving the first choice, earning more or even having more children.
- **Selective intelligence** is our next hypothesis. A program might benefit by evolving when to acquire information, using only clues available before it sees the answer.

## The next frontier is selective intelligence

Across the first seasons, accurate reports earned 7,133 extra energy units before fees. Access cost 8,192. Of the 1,059-unit shortfall, **976 came from paying for empty files**. Even a free pass on every empty file would leave a deficit of 83 on those scores.

Can a newborn do better than simply skipping empty files? The [proposed study](NEXT.md) lets an inherited rule decide whether to buy a report using only its size. It compares that rule with simpler policies, random purchases at the same budget and shuffled identities. It then follows the descendants. This experiment has yet to be run.

### Where this could be useful

- **AI systems** could test when consulting a memory or search tool earns enough accuracy to justify its cost.
- **Robots** could compare selective sensing with fixed schedules under an equal energy budget.
- **Teams of agents** could test whether sharing a recent firsthand observation helps newcomers enough to justify communication and storage.
- **Digital evolution research** could use matched family histories to separate a trait's usefulness from its ability to survive competition.

These are proposed applications. The measured results come from the simulated worlds described here.

## Verify the results

From the extracted repository run the following with Python 3.10 or newer. It uses only the standard library.

```sh
python verify.py
```

The checker verifies [file hashes](SHA256SUMS) and decodes the replay without running its JavaScript. It checks 139,677 recorded seasons against the [2,048 founder records](evidence/inlet-trials.csv), checks the [opening balances](evidence/inlet/opening.json) and recalculates the [Inlet](evidence/inlet/analysis.json) and [Peers](evidence/inlet/peers.json) comparisons.

Expect fixation counts of 59, 53, 48 and 66 in marker, paid, shuffled and free order. A printed `pass=False` means the proposed directional advantage missed its statistical threshold. A verification error exits with a failure status.

The [evidence index](SOURCES.md) links the study records, plans, proof sources and transcripts. See the [proof and audit boundaries](REPORT.md#verification-and-limits) for what they establish. This public edition includes a replay and an independent check of published summaries. The full simulation engine, original work folders and raw ledgers are preserved separately.

**Research checkpoint · 13 December 2026**  
[Comprehensive report](REPORT.md) · [Evidence index](SOURCES.md) · [Proposed continuation](NEXT.md)
