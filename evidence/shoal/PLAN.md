> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Shoal | Does knowing the individual pay?

This local plan precedes runs 32000–32031. It has no external timestamp. Start 32 identical-condition blocks from the [Cove founder distribution](../cove/PLAN.md). Use one 32-member population per condition, one reproduction pool, 512 seasons and 128 contacts on the .geo clock per season. A fair rich lane is common to all patches at each tick. Each individual independently sees it with probability 1/2. Use matched food, sight, encounter, observation, turnover, inheritance and mutation draws within a block.

## Decisions

Keep Cove's 28-bit controller, two physical moves, mutual opt-in and payoffs. A sole arrival earns 8. On a shared hit each receives 6 and, under contact, can spend 4 to expose another 12 for the other. A turn costs 1. Agents have a current partner context, new or unknown, last helped, or last withheld, that controls movement, helping and retention. An unobserved miss does not count as withholding. Both parties have to agree to stay. Every eighth tick separates everyone. A chance reunion counts as a new match.

Match free individuals in order. The first chooses the first preferred neighbor in the next three free positions, or the first if none is preferred. Remove this pair preserving order. Preference uses the chooser's retention bit for the candidate's recorded context. Rank before opt-in. Each member starts a new match in the context it has on file for that particular neighbor. Keep using current partner context during a retained encounter even without individual recognition. A new shared hit under contact updates it for the next decision including staying.

The following abilities are supplied as switches. All founders start with them off. Each active switch costs 16 net energy per season, even if unused.

* Bit 28 enables direct recognition. Save the latest help or withholding at a joint success under contact. Only another direct experience overwrites it.
* Bit 29 enables witnessing one other individual per tick, by adding a uniform offset from 1 to 31 to one's own slot modulo 32. The same offset applies to all. Skip the current partner. Only a target's actual choice on a shared successful contact is visible. It can replace an older observation or inherited report. It cannot overwrite firsthand knowledge.
* Bit 30 enables receipt of a parent's own firsthand records about living individuals at birth. No secondhand information can be passed on in turn. No record is used before it exists. A record about a replaced individual is always erased. No information about the new occupant is supplied.

At season end replace 16 uniformly shuffled individuals, independently of their fortunes. Remaining individuals keep their genome and records about other survivors. Any positive scorer can reproduce, including someone about to leave. Use systematic proportional sampling with 16 children in the same integer convention as Cove. A newborn takes the selected parent's low genome after the usual Cove ticket and its three social bits with an independent 1/16 chance to flip one uniformly chosen bit. All conditions generate the same tickets. A season with zero total positive weight ends that population with no rescue. No record is shared in the genome.

## Comparisons

Full enables all three switches and partner choice. Local disables all switches. Direct allows only direct recognition. Private disables witnessing. Untaught disables receiving reports. Random enables all switches but pairs each chooser with the first free candidate without ranking. Disabled switches cannot store information or incur costs, but the alleles can still mutate. Keep all conditions including any failures.

Five one-sided comparisons use total net energy after all charges over seasons 385–512, full minus local, direct, private, untaught and random respectively. The remaining three use fresh evaluation of each terminal full population from the start of season 513. Score 32 fresh seasons per block from stream(33000 + block index), always resetting to that saved population. The same starting compartments, genome, fees and draws apply to each intervention. Then let interactions diverge.

6. Full population energy over disabling only the ranking rule, retaining all the same memories and fees.
7. Newborns' total energy with original records over erasing the inherited records of those newborns only at season start.
8. Newborns' total energy with original records over shuffling their received entries among the 16 surviving targets at season start. Include zero labels. Use independent per-recipient, per-replay Fisher–Yates shuffles. This preserves each number of positive and negative reports. Adults retain all their own information.

Use one matched sign per block. Directional exact binomial tails assume independent blocks and probability at most half in the proposed direction conditional on a nonzero difference. Exclude ties only from the denominator, report them and give no pass to all ties. Require p ≤ 0.05/8 for each. All other comparisons and selected stories are descriptive. A positive difference from correctly labeled information would be evidence of a benefit in this supplied system. An inherited report, a preferred partner, a repeated bond or help after withholding is a behavior record. It cannot establish personal intent, language or inevitable intelligence.
