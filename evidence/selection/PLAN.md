> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Can selection maintain useful memory?

Written before executing the new competition. This is a separate, constructed digital environment. The original Habitat is measured separately under its existing rules. No hand-designed programs enter the populations.

## Hypotheses and design choices

Use 12 paired blocks with fresh world seeds 100 through 111, never selecting on success. Start each with the same 1,024 random twelve-symbol programs as a fresh Soup(seed). No immigration or subsequent whole-program noise. The .geo clock and the same VM drive a different life cycle. Keep a heritable program distinct from its temporary working copy. The simulator provides reproduction, random pairing and the resource task. A successful result would demonstrate selection for a specific ability where the environment makes information useful. It cannot establish a natural origin of reproduction or a guarantee of intelligence.

Every individual gets one opportunity each generation. First, execute the inherited program on a new bank with cue x in slot zero and zeros elsewhere. Charge one credit per program symbol changed at this boundary. Retain the resulting program alone, then present independent distractor z in slot zero on a fresh bank. All other slots again start at zero. Choose the even or odd port using final slot 11 modulo two. This is the previous recall interface. Both x and z range uniformly over 0 through 11. The rich port pays 12 credits, the other zero. Costs and payoffs are abstract units. No measured test score is passed back into the world.

Pair without replacement. For payoff A minus B equal to D, A wins both child positions with probability (24+D)/48, else B wins both. Each child gets the original inherited program with an independent 1/8 chance of changing one uniformly chosen symbol to a different symbol. No learned state passes to the children. A change cannot recreate its own parent's identical tape in this step.

Use reproducible pseudorandom schedules with unbiased integer mapping by rejection. Keep the same cue, distractor, extraneous bit, pairing, win draw and mutation opportunities across arms for a block. Generate fresh schedules independently of the tapes. The probability calculations refer to ideal uniform draws. Simulated seeds are deterministic and are summaries of a specified set of runs.

## Interventions

Run to generation 2,048. The three initial arms are

1. **Signal.** The rich port is x mod 2.
2. **Noise.** A separate random bit determines the rich port. The same cue distribution and physical costs remain.
3. **Erase.** The rich port follows the cue. Pay the same write cost, then restore the pre-cue program before the query.

Fork the signal population at generation 1,024. Keep the original arm running. Give a second copy independent food as in Noise for the remaining 1,024 generations. Give a third the original signal with mutation disabled. Consume all scheduled draws on all arms. Those forks separate continued demand from fresh variation. The no-mutation fork cannot discover a better program than the best already present. A shift among existing types still counts as selection.

## Measurements fixed before results

* Use the isolated, unmodified VM to measure every inherited program in a common environment over all 144 ordered pairs. Let H be hits and C total paid writes. Without the cue, H=72 exactly even when z is known. Compare mean H/144 and mean (12H−C)/144 against 1/2 and 6. An individual above 6 would have an expected reproductive advantage over a constant program with no writes in this contest. Include exact recall and susceptibility to flipping x's low bit.
* Primary comparison per seed is the signal arm minus each of Noise and Erase for mean common-environment accuracy across the nine snapshots at generations 1,024 through 2,048 inclusive at intervals of 128. Report all paired differences. Treat seeds, never individual tapes, as replicates. A directional difference alone does not establish maintenance.
* Call the function sustained in one run only when **both** population mean accuracy exceeds 1/2 and mean net payoff exceeds 6 at **all nine** late snapshots. State the number of runs satisfying this criterion and whether skill subsequently drops after loss of the signal. This is a finite observation at specified times. No extrapolation to eternity.
* Measure selection and transmission separately in each of the final 64 generations of the three primary arms. The change in mean H is the sum of (i) mean parental H weighted by realized child count minus starting mean H and (ii) children's mean H minus that weighted parental mean. Report both signs, the net change, mutation counts and whether mutant children from above-6 parents themselves exceed 6. Check exact telescoping. Detect a continuing role for selection when a positive selection term opposes negative transmission. This is a decomposition of observed change, not an independent intervention.
* Track inherited identities in the signal arm. For the most frequent final code of every seed, take its first final carrier, trace its actual parental path to generation zero, replay each substitution, and report how functional performance changed. Use lexicographic code order to break abundance ties. Check all 132 one-edit neighbors of each final representative. In a separate audit, apply the previously defined 264-case transfer test to representatives. It is not a target of this world.
* Report failures and controls, regardless of direction. Preserve the original safety cap in Habitat. The new model permits only the five arms specified here, a fixed population, finite generations, and a single bounded study process.
