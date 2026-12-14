> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Inlet | Can one reader establish a lineage?

This follow-up starts after the [Shoal withdrawal result](../shoal/WITHDRAWAL.md). There, everyone descended from a population already containing some readers. Here we introduce one reader at a normal birth. This local plan precedes the new runs and has no external timestamp.

## Residents

Use 128 independent seed blocks indexed i = 0 through 127. Evolve 32 fixed-lane founders under [Cove](../cove/PLAN.md) in open mode for 768 generations on stream 43000 + i. Give everyone direct recognition at cost 16, empty books and no witnessing or parental reception. Use [Shoal](../shoal/PLAN.md) full partner choice on stream 44000 + i for another 256 seasons. Disable social mutations throughout. Keep ordinary 28-bit controller variation. Keep the final turnover, the chosen parent of each newborn, and the adults' books immediately before that turnover.

## Matched introductions

Test all 16 newborns in ascending slot order, including those whose parents have no relevant experience. For each j from 0 to 15 start four isolated copies of the same terminal residents with common future tape stream 45000 + 16i + j. Mark only the focal newborn. Track the mark through parentage independently of any other bit. Survivors keep it. Every new occupant inherits its chosen parent's mark. A reused slot has no other claim to it.

| Branch | Focal newborn and descendants | Fee per carrier and season |
| --- | --- | ---: |
| tag | Unchanged program, passive lineage marker only | 0 |
| true4 | Receives accurate parental records | 4 |
| mixed4 | Receives records with shuffled targets | 4 |
| true0 | Receives accurate parental records | 0 |

For the three reader branches, add only the reader bit and the file the newborn would have received at that birth. Use its genetic parent's firsthand records about survivors only. For mixed4, shuffle each newborn's row among survivors including zeros, using Shoal's descending permutation in ascending newborn order and a separate inlet/names-v1 stream with the same introduction key. Run this at introduction and each future turnover. Leave adult records untouched. No witnesses or new reader mutations. Direct recognition remains universal. Charge even if the reader has an empty file. Settle the reader price before clipping reproductive weights and sampling. All other rules and external draws are matched. These are paired alternative futures. Founders from different trials do not compete with each other.

## Endpoints

Run each introduction through season 256. Stop a branch early only if the lineage is lost or the population goes extinct. Without a marked parent the lineage cannot return. Continue after everyone is descended from the founder to check survival. Record which boundary was reached and when. A lineage counts as fixed at the observation limit only if all 32 living occupants bear that mark at season 256. Record population extinction separately. There is no rescue, replacement or exclusion of unfavorable trials. If resident training fails, report that failure and do not substitute a new block.

Use one paired sign per resident block, summing its 16 cases. Compare counts of

1. terminal fixations with true4 over tag,
2. terminal fixations with true4 over mixed4,
3. terminal fixations with true0 over tag,
4. lineages with at least one living descendant including the founder if still present at season 64 with true4 over tag.

Use one-sided exact binomial upper tails with threshold 0.05 / 4. Count ties, exclude them from the binomial denominator and never pass an all-tie outcome. This assumes independent blocks and at most a half chance of a positive sign conditional on a nonzero difference under the respective null. The tests address the consistency of the block differences. A passive tag still follows its founder's particular genome and age. The matched tag is the baseline. The familiar 1/32 neutral fixation probability assumes exchangeability and eventual absorption, neither of which is required here.

All other summaries, including initial score, actual offspring, report use, reaching eight slots, conditional subsets, pathway examples and fixation times, are descriptive. A report use counts a fresh pairing that starts from a parental record, even when the same action would have occurred with an empty record. The tests do not establish indefinite persistence, a mechanism invented from scratch, or the inevitability of intelligence.
