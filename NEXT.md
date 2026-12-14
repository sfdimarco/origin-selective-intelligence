# The next frontier is selective intelligence

**Research proposal · No runs or results yet**

[Report](REPORT.md) · [Source index](SOURCES.md) · [Inlet baseline](evidence/inlet/PLAN.md) · [Peers follow-up](evidence/inlet/PEERS.md)

## Question

Can selection produce a rule for when to acquire costly social information, and can that rule help a single newborn establish a lasting lineage?

A reader in Inlet paid every season even if it received an empty file at birth. Across the observed opening seasons, 244 empty files cost 976 units. Waiving those fees would still leave a combined shortfall of 83 units. This observation motivates the proposal. It is insufficient to tell us which files are worth buying, or how a fee change affects descendants.

## Start from the saved baseline

Preserve the Inlet histories as the published reference. Reproduce the summary with `python verify.py` before editing the full lab. In the original simulator the resident block index i runs from 0 through 127. A founder's rank j runs from 0 through 15 among newborns in ascending slot order. The rank differs from the visible slot number.

| Stage | Original stream | Duration |
| --- | --- | --- |
| Cove preparation | 43000 + i | 768 generations |
| Shoal preparation | 44000 + i | 256 seasons |
| Inlet introduction | 45000 + 16i + j | Up to 256 seasons |
| Peers comparison | 48000 + 16i + j | One season before reproduction |

Keep the original 32 slots, 16 births, 128 ticks per season, direct recognition at 16 per season and forced separation every eight ticks for the initial comparison. Keep the one-hop restriction. A file contains only a parent's firsthand observations of surviving adults. Clear a former occupant's identity on replacement.

## Separate three decisions

1. **How to bill.** Compare continued subscription with a one-time purchase at birth. Include a rule that automatically waives charges for empty files. This measures the effect of pricing. Report both the gross return and who paid when.
2. **When to ask.** Give a newborn only a count of available entries before the purchase decision. A heritable lookup table may act on that count, which ranges from 0 to 16. Start from constant choices in separate populations. Let mutation alter the choices. Charge for maintaining the lookup rule as well as for access, and report the cost assigned to the count itself.
3. **Whether the decision survives selection.** Train the rule in development populations. Freeze it before opening fresh evaluation worlds. Introduce one marked carrier at a time. Copy its access rule exactly in that lineage while allowing ordinary controller mutation as in Inlet. Compare the same founder against its alternatives on the same external draws.

This first version tests an acquisition decision. Choosing which partner to trust after reading would require a separate intervention. The simulator supplies the choice and the metadata. Only the mapping from visible count to purchase is open to evolution.

## Controls that could change the conclusion

| Comparison | What it isolates |
| --- | --- |
| Never buy, with a passive family marker | Total advantage over having no access mechanism |
| Always buy under the same birth tariff | Benefit over universal access |
| Buy every nonempty file | Any gain beyond detecting absence of information |
| Buy on a random subset of otherwise eligible births at equal spend | Value of matching the decision to the situation |
| Keep the purchase rule and shuffle the target identities | Dependence on correct social content |
| Keep the rule, deliver blank contents and charge the same fees | Effects of the purchase and bookkeeping alone |

For an exact spending comparison, first use the **frozen one-season panel**. Record the rule's purchase decisions for every founder in a block without opening reports. Permute those decisions among eligible founders in that same block. Keep the number of purchases, access price, overhead and all other inputs identical. Use the same empty-file eligibility in both arms. A rule that buys all eligible files gives an all-tie timing comparison. None of these assignments may depend on the outcomes.

For **multi-season lineages**, the number of living carriers can diverge. Use a random policy calibrated on training worlds and fix its probability before evaluation. Charge the same tariff per purchase and report realized spending separately. Equal prices or equal expected rates do not ensure equal total cost. Avoid using future survival or eventual purchases to set today's budget.

## What would count as progress?

Before running the experiment, write and commit the fee schedule, gate overhead, mutation rule, training budget, independent seed ranges, sample size, selection of the frozen policy, endpoints, test directions, tie handling and correction for multiple comparisons. Plan sample size around the high fraction of tied worlds in Inlet. Keep development and evaluation worlds disjoint. Include failed training runs and population extinctions.

- **Useful timing** would require a reproducible net gain over equal spending on the held-out one-season panel. Show the purchase rate by file size. A constant policy is a legitimate outcome.
- **An evolutionary advantage** would require a higher rate of filling all 32 slots at season 256 than the passive marker and the best simple alternative chosen on development data. Use one paired difference per independently trained resident world. Report absolute differences, uncertainty and the number of ties. Track survival at 64 and first births separately.
- **Self-maintenance** is a further question. If the frozen rule wins, restore mutation to the rule in a separate experiment. Test whether profitable selective behavior persists when constant policies can replace it and no outside process reintroduces the successful rule.

If a simple empty-file exemption explains the entire gain, record a pricing result. If timing helps energy but fails the family comparison, record a decision benefit with unresolved evolutionary value. If it works only with free metadata, report that dependency.

## Implementation checks before training

- A newborn that declines must never receive a hidden file. Changing unseen identities, signs, future food or later partners must leave the purchase decision unchanged at fixed visible count.
- An always-decline switch with no overhead must reproduce the passive control. An always-read switch in the original subscription mode must reproduce the original paid arm, including empty files.
- The purchase lottery must use a separate random stream so adding it never changes food, pairing or turnover draws in the controls.
- Charge the fee once per defined billing event before clipping scores for reproduction. Log maintenance and access separately.
- Check mark inheritance, the 17-member first-turnover bound and the impossibility of return from zero without mutation. Keep the experiments in a new study directory and preserve the original histories.

The first work after the pause is to settle the design choices above and test the controls. The existing data have already been inspected and should serve only for development and regression checks.
