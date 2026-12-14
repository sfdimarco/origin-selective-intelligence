> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Did the original world reward memory?

In the original powered seed 27, **none of the 131 programs above the paired transfer ceiling made a tagged exact copy**. They initiated 82 paid contacts. Conversely, every one of the 69,725 programs that did make an exact copy scored exactly 72 out of 144 on the new parity task. An important exception to a stronger claim emerged on further examination. A naturally appearing program *could* both process lesson information and copy itself, but only onto one particular recipient.

## 1. What happened in the habitat

This is the earlier default 12-qubit world replayed to its 2,000,000-tick cap. Neither test scores nor additional rewards enter the world. The observer assigns each action to its actor's twelve symbols immediately **before** the contact. The simulator credits a copy only if a visibly changed recipient finishes with the original actor's symbols and all twelve correct provenance tags, while the actor retains its original symbol values. Later noise can still destroy the product.

| Measurement | Above 132 out of 264 | All remaining programs |
|---|---:|---:|
| Distinct programs | 131 | 359,141 |
| Continuous site residences | 140 | 8,254,107 |
| Programs initiating a paid contact | 72 | 217,601 |
| Paid contacts initiated | 82 | 15,796,317 |
| Paid contacts with a different recipient tape | 82 | 8,166,503 |
| Programs making at least one exact copy | 0 | 69,725 |
| Exact copies | 0 | 7,511,305 |
| Occupied sites at the cap | 0 | 1,024 |

One residence runs from a visible program's appearance at a site through its next visible change, measured in scheduled opportunities. An unchanged rewrite continues that residence. This convention describes persistence of a symbol sequence. It cannot identify an ancestry chain across rewrites or edits. Each site contributes exactly 32,000,000 intervals, totaling 32,768,000,000.

The 140 qualifying residences began with 65 changes by the actor, 21 changes as recipient, 1 substitution and 53 whole-site replacements. Their exits consisted of 65 changes by the actor, 9 ordinary recipient changes, 65 overwrites by a tagged copy, and 1 substitution. The separate perfect-recall program occupied site 825 for 475 opportunities, took no paid action and was overwritten by a copy.

These groups have very different exposure. A prolific program creates many further opportunities for copies of its own code. A ratio of observed copies to opportunities is descriptive and cannot isolate the causal effect of retaining a lesson.

## 2. A comparison across the two environments

After observing the native counts, we tested every native copying program with the parity assay. For each of the 144 cue and distractor pairs, H counts the correct even or odd choices and C sums the number of program symbols changed by the first contact. A net payoff above 6 requires 12H − C > 864. The contest externally supplies reproduction, which the original habitat never guaranteed.

* All 69,725 native copying programs had H = 72 and exact recall 12. For every one, flipping the cue's low bit changed the selected port on zero of the 144 cases. Of these programs 51 paid a positive write cost. None cleared the net threshold.
* A control-flow check rules out any write to the actor on **every recipient** for 69,530 copying programs. Together they made 7,498,110 exact copies. Until a first write to the actor, its instructions are unchanged. Exploring both branches of each conditional over the program counter and bank orientation includes every possible route to such a write. The other 195 programs were independently checked with the slow assay. A possible write path alone says nothing about whether a write actually occurs.
* Among the 131 above-ceiling transfer programs, 20 exceeded 72 parity hits. None beat net 6. The separate perfect-recall program **47275a417755** would score H = 144 and C = 276, beating net 6. It cannot make a tagged exact copy in one contact with any recipient.

This last comparison does not classify the parity scores of all noncopying programs outside the two measured groups.

## 3. Why recipient compatibility matters

We subsequently asked a different question. Holding one actor program fixed, how many of the 12¹² possible recipient tapes allow a tagged exact copy on that contact?

| Program or group | Realized native copies | Eligible recipient tapes per actor |
|---|---:|---:|
| 130 above-ceiling transfer programs | 0 | 0 |
| **39a981304583** | 0 | 1 |
| Perfect recall **47275a417755** | 0 | 0 |
| Leading copier **531aab5bb874** | 31,070 | 8,916,100,448,255 |
| **531856121230** | 20,906 | 8,916,100,448,255 |
| **531856b21692** | 19,098 | 8,916,100,448,255 |
| **531816904376** | 18,858 | 8,916,100,448,255 |

**39a981304583** appeared once at site 256, after opportunity 20,931,340. It initiated one paid contact and changed itself without copying at opportunity 20,932,274. It scored 133/264 on transfer, 121 after erasure and 83/144 on parity, with net payoff (12 × 83 − 132) / 144 = 6. The production VM verified its one eligible recipient **000000000000**. This is a constructive counterexample to strict incompatibility of memory-dependent transfer and copying. The four most prolific copying programs each succeed on every recipient except one identical to themselves, where no visible change can be credited.

The counts describe a finite input space. They are not estimates of the availability of these recipients among the neighbors of any particular site.

### How the count was checked

The symbolic interpreter represents each symbol as a constant or one of the twelve original recipient symbols plus a fixed offset modulo 12. Copying, incrementing and decrementing preserve this representation. An initial recipient slot has a domain of twelve possible values. For zero tests or equality with a fixed value, divide its remaining domain into disjoint matching and nonmatching subsets. Before comparing different unknown slots, or fetching an unknown instruction, enumerate one slot's remaining values. Every terminal path thus describes a Cartesian product of restricted domains.

An original actor tag that disappears from both banks cannot be recovered. Prune that branch immediately. A program initially lacking opcode 5 cannot duplicate a tag before its first arithmetic change to its own code, which necessarily loses a tag. At a completed path check the twelve recipient tags, restrict final actor symbols to their original values, multiply the domain sizes, and subtract the unchanged recipient if present. Correct recipient tags entail correct values because any arithmetic operation destroys provenance. Sum the disjoint path counts. A limit of 65,536 branch entries per program reports an unresolved case explicitly. None remained for the 131 transfer tapes, the recall tape or the four leading controls.

The checker replays a concrete witness for each successful symbolic leaf with the actual interpreter. It also tested all 8,119 recipients within two edits of blank for each of the 136 actors, totaling 1,104,184 direct contacts. These are computational checks. Formal equivalence of the symbolic interpreter with the runtime remains unproved.
