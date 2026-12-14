> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Inlet | What can one founder pass on?

One founder can occupy **at most 17 of the 32 slots after one turnover**. The founder can survive in one slot and be the parent of all 16 newborns. Even that extreme result falls short of fixation. A lineage that has reached all 32 slots can still disappear if the entire population dies.

These are consequences of the turnover rules. The [Lean file](Inlet.lean) proves the statements below about abstract parent maps and integer thresholds. The trial audit checks recorded histories separately.

## Which individuals count?

At introduction let slot f hold the founder. Set m₀(f) = 1 and all other marks to zero. A successful turnover keeps 16 occupants and replaces 16. Write Y for the replaced slots. Define P(i) as i for a survivor and the selected parent's slot for a newborn. A parent can be selected repeatedly, including in the same turnover that replaces that parent.

    mₜ₊₁(i) = mₜ(P(i))
    Nₜ₊₁   = Σ over i outside Y of mₜ(i) + Σ over i in Y of mₜ(P(i))

The first sum counts marked survivors. The second counts children of marked parents. The proof of `census` splits the 32 terms by these disjoint cases. Reusing slot f confers no mark by itself. If a child in f bears the mark, its parent explains why.

The following exact examples replace slots 0 through 15 and give every birth to a single parent. They illustrate possible parent maps without estimating how often a particular map occurs.

| Founder | Parent | Marked survivors | Marked children | New total |
| --- | --- | --- | --- | --- |
| 0 | 1 | 0 | 0 | 0 |
| 0 | 0 | 0 | 16 | 16 |
| 16 | 16 | 1 | 16 | 17 |

`one_founder` evaluates all three maps. `first_bound` proves the upper bound for any map with 16 replacements and a single initial mark.

## When does a reader identify the lineage?

In each reader branch, only the founder begins with the reading switch enabled. The switch passes intact through births, and survivors retain it. The other controller bits may change. Follow the parent maps backward from a slot i at time t to the introduction. Call that slot Aₜ(i). Then

    readerₜ(i) = 1  ⇔  Aₜ(i) = f  ⇔  mₜ(i) = 1.

`exact_descent` and `reader_iff` relate forward inheritance to this backward trace. `switch_tracks_mark` establishes pointwise agreement of switch and mark on any successful path starting in agreement. The proof applies separately within each branch. Matching the external draws does not force branches to choose the same parents.

In the tag control the founder is marked but has no reader. `silent_branch` proves that an initially absent switch stays absent under exact inheritance. In a reader branch an enabled individual can have an empty file. Neither reading a report nor acting on one follows from ancestry. New reader mutations would invalidate the equivalence.

## What can safely stop early?

`homogeneous` proves that totals 0 and 32 in a living population imply every slot has the corresponding bit. Every subsequent copy preserves that bit. The state also allows an empty population when total positive reproductive weight vanishes.

| State now | Possible future marked counts | Consequence for the study |
| --- | --- | --- |
| Living population, no marks | 0 | A later lineage success is impossible. |
| Living population, all marked | 32 while alive, 0 after extinction | Continue through season 256. |
| Empty population | 0 | Record population extinction separately. |

`extinction`, `absorbing`, `loss`, `fixation` and `zero_is_ambiguous` distinguish these cases. When a trial stops at lineage loss, the later fate of the remaining population is unobserved. The stop still determines that lineage's later success indicators.

## Exact expected children for a fixed parent order

Condition on one completed season, its fees and the parent order. Clip each signed score at zero **after** settling the reader charge. Let M be the total positive weight, b the weight preceding a given parent and w its own weight. If M is zero there are no births. Otherwise let B = 16 and D = 65,536. Use one common uniform integer offset u from 0 through D − 1. For rank r from 0 through B − 1, the parent wins exactly when

    B b ≤ M r + floor(M u / D) < B (b + w).

Let q be the floor, so D q ≤ M u < D (q + 1). Because the two endpoints are integers, the same test can be written

    D B b ≤ M k < D B (b + w),     k = D r + u.

Define L = ceil(D B b / M) and U = ceil(D B (b + w) / M). The winning indices satisfy L ≤ k < U. The Lean lemmas `rank_edge` and `grid_window` use the defining floor inequalities and the ceiling cutoffs. `window_size` and `unique_position` give a bijection between this window and the U − L integers starting at zero.

To finish the expectation calculation, each rank covers one consecutive block of D indices as u varies. Together the blocks cover 0 through B D − 1 exactly once. Both cutoffs lie between 0 and B D. Summing children over all offsets therefore gives U − L wins, so

    E[children | fixed scores and order] = (U − L) / D.

The denominator is D because an offset determines the entire set of births. The ranks need no independence assumption. Each ceiling adds an error in [0, 1), so this expectation differs from B w / M by less than 1/D. The averaging and error bound here are paper derivations. The Lean proof covers the integer window.

Even an exact one-season expectation leaves future fitness, survival and partner choice unresolved. The [study plan](PLAN.md) compares each reader intervention with a matched control over a finite horizon. It makes no exchangeability assumption that would assign every founder a fixation probability of 1/32.

## Reproduce the proofs

Run the checker from the project root with Lean 4.8.0 on the path.

```powershell
./inlet/check-inlet.ps1
```

The script also accepts `-Lean` with a local executable path. It starts one below-normal-priority worker with a 144 MB Lean limit and a 45-second deadline per invocation. It checks the source fingerprint and the axiom reports for all 19 statements before writing [inlet-proof.txt](inlet-proof.txt).
