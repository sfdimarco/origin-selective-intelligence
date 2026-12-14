> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Withdrawal | What survives when reader mutation stops?

This exploratory plan follows the [adoption experiment](ADOPTION.md). It is recorded locally before simulating the continuation and has no external timestamp. Readers were still present in all 32 low-fee truthful populations, with 466 carriers among 1024 slots. Mutation in that experiment could replace lost readers.

## Continuation

Use every terminal true4 state from blocks 40000 through 40031 as generation zero. Duplicate its genomes, books and age flags unchanged into two branches. Keep the reception fee of 4, the direct recognition fee of 16 and all [existing rules](PLAN.md) for choice, contact, direct memory and turnover. Keep ordinary mutations of the low 28 controller bits. Set all social mutation tickets to zero before selection. Each child thus has exactly its parent's reception switch. Adults keep their own switches.

Run 512 more seasons per branch using matched new tapes from stream 42000 plus the block index. In true4 continue accurate handoffs. In mixed4 shuffle only the new report rows created after each turnover over the 16 surviving identities, including empty entries. Use the same independent within-row permutation procedure as in Adoption and stream `shoal/withdrawal-labels-v1` with the new block seed. Existing books are never retroactively permuted. The first season therefore starts identically and the first difference can arise in records created by its births.

Never rescue, restart, substitute or stop a block on observing an outcome. Keep the full trajectories and the first census of fixation or loss, including generation zero. Fixation means all 32 carry the switch. Loss means none carry it in a living population. Either state persists while that population lives. Record population extinction separately. Count any initially resolved populations in the terminal outcomes and identify them by their resolution time of zero. For unresolved populations at 512 report polymorphism through the observation limit. Record the last polymorphic generation or leave it empty if there was none.

## Comparisons

One paired sign per block for each comparison. Use directional exact binomial tails under the [sign-test assumptions](PLAN.md) with threshold 0.05/3 each. Report ties, exclude them from the tail and give no pass to all ties. Use zero occupied receiver slots for extinct populations in the first two comparisons.

1. Are there more terminal carriers in true4 than in its own starting state?
2. Are there more terminal carriers in true4 than in mixed4?
3. Among resolved true4 populations at 512, is fixation more common than loss? Classify fixation as positive, loss as negative and unresolved or extinct as tied.

Use the same census fields as in Adoption. Report total nonempty newborn receipts and actual report counts separately from enabled births over the last 128 seasons. Describe fixation and loss timing by block, including any starting resolutions. A fixed switch is inherited automatically in this model. Once fixed, it can persist without conveying useful information.

## Neutral reference

Under hypothetical neutral reproduction with no extinction or mutation, a population with x carriers among 32 expects x/2 carrier survivors and x/2 carrier newborns. Its frequency is then a bounded martingale. With eventual absorption, the probability of fixation is its starting frequency x/32. Sum the 32 initial frequencies to obtain a reference for eventual fixations. This calculation uses starting frequencies alone and supplies no additional statistical test.

The directional tests assume independent blocks with a positive sign probability at most one half under each stated null, conditional on a nonzero sign. Unequal initial frequencies, random drift, finite observation time, selection on linked controller bits and conditioning on resolution can change those probabilities even without a direct reader benefit. The half-probability null is not a mechanistic test against neutral drift. This follow-up reuses the original histories and cannot establish indefinite persistence or inevitability.
