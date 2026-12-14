> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Adoption | Can a new report reader spread?

This exploratory follow-up to the [individual price test](PRICE.md) has a local plan written before running the new blocks. It has no external timestamp. A single reader's immediate return does not establish that a population of readers can invade or sustain a majority. This experiment allows readers to spread, disappear and recur.

## Matched histories

Run 32 new blocks in order, indexed from 0 to 31. Start each with 32 [Cove](../cove/PLAN.md) founders and evolve its open population for 768 seasons with seed 40000 plus the block index. Copy that block's final 28-bit controllers into three populations. Every founder has an empty book, direct recognition on, witnessing off and reception of parental reports off. Direct recognition stays on and costs 16 each season. Witnessing stays off.

Use 512 [Shoal](PLAN.md) seasons per population with one common tape per season from stream 41000 plus the block index. Keep partner choice, 128 ticks, forced separations and normal turnover. Apply the ordinary controller mutation to each birth. Mask each social mutation ticket to bit 30, giving the reception switch a probability of 1/48 of flipping in either direction at each birth. Copy reports according to the newborn's switch after mutation. Retain all blocks including any extinction. No rescue, replacement block or early stop is allowed.

* **true4** transmits direct records of surviving individuals to enabled newborns. Reception costs 4 units each season, including seasons with no information.
* **mixed4** charges the same fee. After each turnover independently permute each newborn's records over the 16 survivors, including zero entries. Use descending Fisher–Yates in ascending slot order with a separate stream named `shoal/adoption-labels-v1` seeded by 41000 plus the block index. This preserves the count of each sign in that row at that birth. Later histories can diverge.
* **true16** transmits the same kind of accurate records at a fee of 16.

For the lower fee, refund 12 to each enabled agent before clipping any reproductive weights. Recompute total positive mass and use the same systematic selection rule. Both fees apply to every carrier, including adults and carriers with empty books. No other scores change at this accounting step.

## Outcomes

Record a census after every turnover. The principal outcome is the number of receiver slots occupied across the last 128 censuses, after seasons 385 through 512, divided by 4096 planned slots per block. Count empty slots after extinction as zero. Each block supplies one sign per comparison. Use three one-sided exact sign tests under the [original assumptions](PLAN.md), with threshold 0.05/3 each. Report ties, omit them from the binomial denominator and never pass an all-tie result.

1. Does the late receiver frequency in true4 exceed one half?
2. Does that frequency in true4 exceed mixed4 in the same block?
3. Does that frequency in true4 exceed true16 in the same block?

For description, record births with the switch, actual newborn recipients with at least one report, the number of reports, mutations in each direction, seasons with at least one receiver and seasons with a strict receiver majority. Report the final census and four successive 128-season totals. Separately record the preceding season's number of charged readers, total reader charges, net energy and uses of inherited entries at new encounters. A receipt need not be used, and a use need not change behavior.

The unit of replication is a block. Continued mutation can maintain or reintroduce a switch even without a selective advantage. The experiment supplies direct recognition, a copying mechanism and a fee schedule. A late majority would describe this finite run, not fixation, invention of the mechanism, indefinite persistence or general intelligence.
