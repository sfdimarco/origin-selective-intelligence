# Origin · When does information pay for its own evolution?

**Research synthesis · 13 December 2026 · From the .geo particle sandbox through Inlet and Peers**

[Reader guide](README.md) · [Evidence index](SOURCES.md) · [Founder data](evidence/inlet-trials.csv) · [Next experiment](NEXT.md)

## The result in one family

A newborn is about to meet a stranger. It has four reports from its parent. One says that individual 9 helped the parent the last time they had a chance to share food. In one version of this encounter, the newborn receives the reports, passes over candidate 32 and chooses 9. Both help each other. In a second version, the newborn has no reports and takes 32. They miss the chance to share.

![The same newborn meets two different partners in matched versions of its first tick](figures/encounter.png)

*Inlet, world 43001, founding slot 16. The screen shows the first tick. The reported partner is a survivor from the previous season. The two sides are separate runs with the same external draws.*

By the end of the season the reader has earned **1,099 energy units**, compared with **1,060** for the same newborn without access. Its family lasts longer too. The control disappears in season 15 and the reader's family in season 26. Both leave zero descendants at the end.

This example was chosen after inspecting the histories. Across all 2,048 matched starts, paid readers filled the population in 53 cases and their controls in 59. The central question is why information that changes a decision, improves a score and sometimes keeps a family alive can still fail to spread.

## Abstract

Origin began with a proposal to watch intelligence emerge in a simulated universe. The early experiments produced a traceable digital copy and a change in copying ability whose value reversed with the execution time limit. A separate mathematical result guaranteed the arrival of a narrowly competent program under specified replacement rules. That guarantee survived even when programs could never execute.

We then changed the question. **When can processing information help sustain the very ability that processes it?** In designed environments, populations evolved useful memory, adjusted to reversed associations within a lifetime, and maintained forecasting or foraging performance under some conditions. Interventions on who reproduced showed that assigning offspring to successful parents could be necessary for an advantage to persist. Other experiments lost beneficial strategies or found that a simple rule could do as well.

The last studies followed social information from a parent's experience through a child's choice, reproductive lottery and descendants. Correctly identifying a partner could raise earnings at equal cost. A reliable advantage in establishing a lineage remained undetected even when access was free. The next proposal tests **selective intelligence**, an inherited ability to decide when information is worth acquiring, using only what is observable before paying.

These are results about digital agents in several deliberately constructed environments. The studies do not demonstrate a continuous path from atoms to life, consciousness, general intelligence or inevitability.

## How to read the evidence

1. [Origins and guarantees](#from-particles-to-a-testable-question) follow the first copy and the limits of what can be proved.
2. [The economics of memory](#when-can-memory-pay-for-itself) follows the cost of storage, learning and forecasting.
3. [Individual decisions and partnerships](#from-individual-decisions-to-partnerships) examines survival, communication and who receives the gains.
4. [Shoal](#shoal-and-social-learning) separates useful social information from the price of access.
5. [Inlet and Peers](#inlet-and-rare-founders) follow rare founders, their relatives and the effects of other readers.
6. [Synthesis](#what-the-evidence-supports) distinguishes conclusions, potential applications and the next experiment.

Each study changes a particular set of rules. Some studies start with populations saved by their predecessors. Others start afresh. The study names identify experimental designs. Similar words such as *energy* denote scores within a design and need not have the same units across studies.

| Assumption to test | Evidence that would be needed |
| --- | --- |
| Matching strings establish descent | Track where the symbols came from or identify the parent at each birth. |
| A behavior had to evolve because it appeared | Check whether the generator supplies it even with execution or selection disabled. |
| An agent learned because its behavior changed | Freeze its inherited rule, change the environment within its lifetime and erase the writable state in a matched comparison. |
| Memory pays whenever a forecast is accurate | Compare against a strong simpler policy that gets the same current observation and pays only for what it uses. |
| The better earner leaves more descendants | Compare reproductive weights, sampled offspring and complete family histories separately. |
| A trait is favored because it became common | Remove the supply of new carriers and compare with an otherwise matched inherited marker. |

A **controller** is the small program mapping observations and internal state to actions. **Mutation** changes inherited instructions at birth. **Learning** here means changing a response using experience while those instructions stay fixed. A **lineage** follows actual parentage even if instructions change. **Fixation** means all living slots carry a specified mark at the stated census. It says nothing by itself about why the mark spread.

The linked study records are the basis of this report. The [source index](SOURCES.md) distinguishes original data and proofs from edited extracts of the lab notes. We use *proved* for deductions within explicit mathematical rules, *observed* for outcomes of finite runs and *proposed* for tests still to come.

## From particles to a testable question

At tick 1,150 of an early Origin experiment, two short programs met. The encounter changed the first symbol of one program from `2` to `5`. Eleven ticks later, that program wrote all twelve of its symbols into a neighbor and kept its own sequence intact. A replay tested both versions against the same neighbor. The old version failed. The edited version copied itself. The record even tracks which source position supplied each symbol. The replay and its formal check are in [evidence/screened-coupled.json](evidence/evidence/screened-coupled.json) and [Origin.lean](evidence/Origin.lean).

How far could copying take a population? Answering that question meant separating three events. A useful program can appear. Its descendants can inherit the change. The change can help those descendants compete. Each event needed its own test.

### What the sandbox supplied

Origin began with a picture of an expanding universe. Soft points of light showed mass moving under gravity in a box whose opposite faces connect. A separate sample tracked particles through cooling and binding rules. The standard run contained 1,497 individual neutral hydrogen atoms at tick 704. The rules specified which combinations could form. The gravity and particle calculations then stopped, leaving a landscape that helped determine where programs could run. The designers supplied the programming language and the rules for encounters. The model boundaries and particle inventory are recorded in [MATH.md](evidence/MATH.md) and [evidence/12012-standard-normal-1000000.json](evidence/evidence/12012-standard-normal-1000000.json).

The opening example came from a grid chosen because its 1,024 starting programs made no copies across 49,152 screening trials. A finite screen can miss a rare ability. After 20,000 ticks, programs from the active grid succeeded in 19,080 of 24,576 fresh copying trials. A matched grid with program execution disabled during its history scored zero on the same test. See [evidence/screened-coupled.json](evidence/evidence/screened-coupled.json).

In the standard run, a copier was already present at the start. A million digital ticks yielded 3,587,206 exact copies. On each of two prediction tasks the final sample scored 256 out of 3,072, exactly what a constant answer earned. The test results appear alongside the copy counts in [evidence/12012-standard-normal-1000000.json](evidence/evidence/12012-standard-normal-1000000.json).

### Three extra instructions reversed a result

Origin II added a simulated wave passing through two openings and a quantum circuit simulated on a conventional computer. Their outputs shaped the distribution of resources for a new population of programs. Copying occurred even with the circuit's entangling gates disabled. The design and controls are in [quantum/MODEL.md](evidence/quantum/MODEL.md) and [quantum/README.md](evidence/quantum/README.md).

One inherited edit stood out in a search across nine starting conditions. Given 144 operations, the original program copied itself into 212 of 256 unfamiliar recipients. The variant succeeded on all 256. With 147 operations the original scored 256 and the variant only 16. Both programs briefly damaged a symbol during a repeating loop. Where the clock stopped mattered. Over a complete cycle of 24 stopping times, the original succeeded 20 times and the variant 21 for recipients initially different from both programs. The cycle result holds from operation 91 onward. See [quantum/evidence/story.json](evidence/quantum/evidence/story.json), [quantum/Lineage.lean](evidence/quantum/Lineage.lean) and [audit/RATIOS.md](evidence/audit/RATIOS.md).

A replay followed 64 paired futures, keeping or undoing that one edit. After 8,192 more ticks, every branch had lost the marked line of exact copies. Copying continued elsewhere. The family histories are in [quantum/evidence/branches.json](evidence/quantum/evidence/branches.json).

### What the clock and the image mean

The original .geo rules scheduled the subsystems. The host implementation updated the numerical states. By tick 704 the model had taken 176 gravity steps and 352 thermal steps. The remaining digital ticks used the resulting landscape. A million digital ticks therefore say little about the time needed to produce physical complexity.

![Origin’s hydrogen inspector displaying one electron sampled many times and three schematic markers in an enlarged proton](figures/hydrogen.png)

*All 32,768 blue samples represent the same electron. In units of the Bohr radius, the display samples the supplied radial density 4x² exp(−2x). Quark markers are schematic. Gaussian splats render the model's data. They provide no evidence of an independently derived atomic wavefunction.*

The audit checked 2,902 generated scenarios across ten families, including conservation, attribution of copies and changes in program time limits. A faster detector sweep agreed at all 8,939,520 stored sample values in the coherent comparison. The measured speedup there was 111.31× across 97 steps. A separate pair of complete two-million-tick runs measured 2.67×. Both figures are specific to the recorded machine and workloads. A smaller packaged runtime included a reduced binary. Source text grew. The records support neither a hundredfold gain for the entire simulation nor a halving of the source. See [audit/properties.json](evidence/audit/properties.json), [audit/sweep.json](evidence/audit/sweep.json), [audit/benchmark.json](evidence/audit/benchmark.json) and [audit/results.json](evidence/audit/results.json).

### What could actually be guaranteed?

A new test gave a program one example of a rule, then asked it to apply the rule to a different number. The rule either kept the number unchanged or added one, wrapping around after eleven. Each question appeared under both rules. Any deterministic program blind to the lesson could get at most 132 of 264 answers right.

For every starting seed of the modeled generator, a proof established that by tick 1,999,172 a whole-site replacement would write a program capable of exceeding that ceiling in isolation. The guarantee held even with no power to run programs in the world. It came from the replacement schedule. In one powered history, 131 distinct programs exceeded the ceiling. None was observed making an exact copy there. The proof, its computational assumptions and the follow-up are documented in [necessity/Bounded.lean](evidence/necessity/Bounded.lean), [necessity/results.json](evidence/necessity/results.json) and [selection/NATIVE.md](evidence/selection/NATIVE.md).

### Could memory pay for itself?

Selection introduced a reproductive lottery. An earlier cue predicted which of two ports held food. Remembering it across a distraction could earn credits, while writing to memory cost credits. In 3 of 12 random starts, populations exceeded both the accuracy and net earnings of the best cue-blind strategy at all nine late checkpoints. No matched population passed when the cue carried no information or when memory was erased after charging for it. See [selection/PLAN.md](evidence/selection/PLAN.md) and [selection/results.json](evidence/selection/results.json).

One successful run, chosen after seeing the results, allowed a closer test. Undoing a single edit at generation 692 changed final accuracy from 77.85% to 49.96% under the same future draws. In the original run, all 1,024 final programs descended from the edited individual. None retained its exact sequence. The paired histories are in [selection/undo.json](evidence/selection/undo.json).

Frontier then put 128 foragers in competition for shared food. Each sensed only whether it had just eaten. A recovery experiment began with a controller whose next memory state ignored that signal. After evolution, behavior depended on past meals in every population tested, even when parents were chosen uniformly.

The decisive test preserved immediate actions while trying 256 ways to disconnect meals from memory updates. At generations 256 and 512, the most common program in 14 of 16 food-selected populations beat every tested edit in expected offspring across fresh competitive worlds. No population with uniformly chosen parents passed at both checkpoints. The comparison in [frontier/RECOVERY-PLAN.md](evidence/frontier/RECOVERY-PLAN.md) and [frontier/recovery.json](evidence/frontier/recovery.json) gave the project a measurable question for later experiments. When does using the past help a lineage leave more descendants?

## When can memory pay for itself?

A forager misses a meal. Should it turn or keep going? One successful strategy turned right after the first miss, turned right again after the second, then walked straight through any further misses. Finding food after two or more misses triggered a left turn. The forager could make all those decisions with three internal states. Researchers found the rule by simplifying an evolved program and checking that its choices stayed identical for every possible sequence of meals and misses. [ratchet/mechanism.json](evidence/ratchet/mechanism.json) and [ratchet/README.md](evidence/ratchet/README.md) give the rule and its tests.

That small example raises three questions. How much extra food can a memory earn? Can evolution find the useful rule from a simple starting point? And once a lineage has it, what keeps it around?

### The cost of getting started

In the Capacity experiment, 128 digital foragers shared a field. Each sensed only whether it had just eaten. A reflex could choose among four movements after a meal and four after a miss, giving 16 possible reflexes. Memory let a program respond differently to the same observation depending on earlier events.

At the low price, each extra stored state cost a sixteenth of a meal per lifetime, plus a charge for switching states. After 2,048 generations, the most common program in each of 12 populations used memory and beat every reflex on fresh landscapes. The comparison covered net energy, reproductive weight and expected offspring. At four times the price, none of the 12 representatives that evolved from one state passed. When each founder started with eight fixed states, all 12 representatives passed at that higher price. The initial design changed which improvements a single mutation could reach. [capacity/results.json](evidence/capacity/results.json) and [capacity/LIMIT.md](evidence/capacity/LIMIT.md) document the comparison and costs.

Could competition keep pushing both sides to improve? In Rivals, researchers played older and newer populations against the same opponents. Both sides improved in all 12 live contests over the first 256 generations. The same early result appeared against fixed rivals and against changing rivals that could never respond to the focal population. Across the last two intervals, no live pair improved together in both. Replaying those contests on 256 fresh landscapes per pair gave the same verdict. Adaptation to the terrain could explain the early gains. See [race/results.json](evidence/race/results.json) and [race/repeat.json](evidence/race/repeat.json).

### A useful strategy can disappear

In one population from the Economy study, a mutation reduced a five-state program to four states while preserving its decisions. Researchers revisited all 25 lifetimes of the compact form. Substituting the larger version left everyone’s harvest unchanged. The cheaper implementation raised the sum of expected offspring from 23.676 to 24.222. Yet its last two carriers left no children at generation 824. Larger versions of the behavior survived through generation 853. The reconstruction in [economy/sighting.json](evidence/economy/sighting.json) follows one case selected after the fact.

The Ratchet experiment replayed that moment in 128 pairs of possible futures. Spacing the reproductive draws evenly after one random start reduced the chance that a successful parent would miss every draw. Over a 128-generation window, average retention of the compact form rose from 6.04 to 12.95 generations. Only one of those 128 lineages still carried it at the end under the revised lottery. In a separate experiment across two terrains, the test asked whether a lineage could gain an advantage on one terrain, add an advantage on the second and keep both. The two main treatments each recorded zero passes in 12 runs. See [ratchet/lineage.json](evidence/ratchet/lineage.json) and [ratchet/results.json](evidence/ratchet/results.json).

### Learning within a lifetime

The Learning experiment gave newborns blank, writable memory. Each of four cues pointed toward a side where food appeared with 75% probability. Each individual had to discover its own assignments. Researchers then froze the inherited programs and reversed the assignments midway through a test life.

Across the 12 original representatives trained with stable assignments, accuracy in choosing the richer side fell to 13.66% over the first four choices after reversal. It recovered to 85.84% over the last 16. Clearing memory before every choice held accuracy at 50%. These scores measure the choice of side. Even a correct choice could miss a meal. [learning/results.json](evidence/learning/results.json) records the recovery.

Did the learning rule last? A separate test taught each association without noise, distracted the forager for 64 visits, then asked for a choice. Across two cohorts, the most common program passed every delayed recall probe at all five late checkpoints in 23 of 24 stable populations. In 22 of those 23 the leading genome changed. The checkpoints leave gaps between observations. See [learning/persist.json](evidence/learning/persist.json).

Architecture then let populations starting with zero writable bits evolve how much storage to install. At three meals per bit, one group first encountered cues linked in pairs. Its counterpart faced four independent cues throughout. Both had equal evolutionary time and faced identical independent cues in the second half. In 38 of 48 fresh pairs, the simpler start led to higher population earnings over the last 512 generations. The average gain was 0.413 net meals per 128 choices. See [architecture/confirmation.json](evidence/architecture/confirmation.json).

### Looking six choices ahead

In Prediction, agents observed two food locations and committed to six choices before seeing any further outcomes. The echo rule favored the side from two visits ago. The parity rule favored the right side when the previous two locations differed and the left side when they matched.

With immediate feedback during the first half of training, the final leading program chose the most likely side for every possible history in 31 of 32 echo populations and 19 of 32 parity populations. Training on blind commitments throughout the same period yielded 11 and 13. Over the final 512 generations, the populations given early feedback earned more after costs in 26 of 32 echo pairs and 23 of 32 parity pairs. Even an optimal sixth guess under the parity rule had only a 53.125% chance of success. See [prediction/results.json](evidence/prediction/results.json) and [prediction/ROLLOUT.md](evidence/prediction/ROLLOUT.md).

A follow-up separated the value of a fresh clue from the value of keeping old clues. In 32 new paired blocks where the hidden law could change, populations receiving informative clues outperformed those receiving unrelated clues 27 times. Keeping a memory bit between rounds beat clearing it before each genuine clue only 14 times. The first comparison alone passed the planned statistical threshold. The cleared agents could still use the latest clue. That control shows why a claim about profitable memory needs a comparison that preserves what an agent can learn right now. See [prediction-followup/audit/results.json](evidence/prediction-followup/audit/results.json).

## From individual decisions to partnerships

### How long can a useful memory survive?

Imagine a program that pays to remember a clue. It earns more with memory than it would with storage disconnected and the bill canceled. Could a simpler program still beat it? Could its descendants afford the bill?

In Retention, programs began with storage disabled. Mutation could unlock one bit. Each noisy clue preceded three forecasts committed together. A bit counted as useful when it raised that program’s expected earnings after costs on a forecasting task. Once new storage gains stopped, all 32 populations in the first live experiment lost storage within 667 generations.

A fresh experiment waived the fixed storage fee for 4,096 generations. After the fee returned and new gains stopped, two of 32 populations still had memory 2,048 generations later. In one, 23 descendants had an uninterrupted history of useful memory. All traced back to a single ancestor at the price change. Neither planned comparison with populations paying full price throughout cleared its threshold. See [retention/results.json](evidence/retention/results.json) and [retention/trial-results.json](evidence/retention/trial-results.json).

Succession gave the two populations that retained memory a dormant second bit. One evolved rule tracked both a preferred forecast and the strength of the evidence. One contradictory clue weakened a strong preference. A second switched the forecast. Eight of 32 continuations ended with programs that beat the best one-bit rule in the specified class. Six sustained such a lineage throughout 2,048 paid generations. See [succession/Counter.lean](evidence/succession/Counter.lean) and [succession/results.json](evidence/succession/results.json).

That resistance to noise carried a risk. In a follow-up from two selected successes, all 32 populations beat their one-bit earnings benchmark over the final 512 generations when the hidden rule reversed in one life out of eight on average. When the reversal probability rose to one half, zero beat the corresponding benchmark. See [succession/results.json](evidence/succession/results.json).

### What a warning can buy

Alarm supplied a pulse that occurred in seven eighths of lives with a reversal and one eighth without. Programs could evolve a response. At a price of 25 meals per birth, 29 of 32 populations survived 1,024 generations. All matched copies receiving random pulses died, as did every copy with its response removed and its fee refunded. In Alarm’s closed model with independent noise, the chance of missing every forecast in a generation is always at least 2⁻⁴⁹¹⁵². That tiny positive bound implies eventual extinction with probability one. It gives little guidance about when. See [alarm/results.json](evidence/alarm/results.json) and [alarm/MATH.md](evidence/alarm/MATH.md).

Refuge divided each population among four habitats and supplied voting, savings, aid and migration. When outages rolled through one habitat at a time, all 32 connected networks survived, compared with three without migration. Incoming newborns recolonized empty habitats 13 times. Three consecutive harvest failures everywhere killed every network under the original spending rule. See [refuge/analysis.json](evidence/refuge/analysis.json) and [refuge/dark.json](evidence/refuge/dark.json).

Could a warning help the network ration savings? Foresight trained a shared policy to limit births at the first failed harvest. Over short episodes, informative warnings increased cumulative occupancy, the sum of living residents across censuses, in all 32 comparisons with uninformative warnings. The average number of immediate births was identical. Timing mattered. On fresh extended schedules a fixed cap of six births per habitat saved all 32 networks and the forecast policy saved 28. Six won only 15 paired occupancy comparisons. See [foresight/analysis.json](evidence/foresight/analysis.json) and [foresight/holdout.json](evidence/foresight/holdout.json).

Judgment allowed the source to become systematically misleading. With ample savings the selected policy reversed the warning after a previous mistake. When trained across two crises it ignored warnings at low reserves. It beat the shorter-horizon policy on occupancy in 16 pairs, lost four and tied 12. Against the fixed cap of six it won 17 and lost 15, an inconclusive result. See [judgment/confirm.json](evidence/judgment/confirm.json).

Mind charged for storing information and reading it. A one-bit policy skipped the read when reserves ran low. It survived 62 of 64 fresh schedules, as did fixed caps of four and six. The researchers froze each shared policy during evaluation while residents continued evolving. See [mind/confirm.json](evidence/mind/confirm.json).

### Who gets credit for a good decision?

Causal exchanged forecast choices between simultaneous trials within each parent. The operation preserved the choices and their processing costs while changing which situation each answer addressed. Intact populations survived all 64 schedules. Continuous exchange killed every population. On 32 fresh schedules an engineered one-bit substitute saved 22. A rule optimized for the current clue and question, with no history and all processing charges refunded, saved none. See [causal/analysis.json](evidence/causal/analysis.json) and [causal/recovery.json](evidence/causal/recovery.json).

Researchers copied 26 surviving populations where no individual beat all three benchmarks in isolation. These were the best matched one-bit predictor, random warnings and removal of the response with a refund. Mutation restored this skill in every pair. Under ordinary scoring, 19 populations had qualifying programs at every one of the last 64 censuses. With forecast exchange targeting qualifying programs, zero did. In a separate test, randomly redistributing earned harvests among local parents killed all 26 networks. That left no survivors for a comparison of skill alone. See [causal/return.json](evidence/causal/return.json) and [causal/lottery.json](evidence/causal/lottery.json).

### Earning energy by catching food

Tide started fresh foragers on a ring of drifting food. Only eating supplied energy. Frozen programs beat their own memory-disabled copies in 15 blocks, lost four and tied 13. Against the best of 81 fixed reflexes chosen on those trials, they won twice and lost 20 times. See [tide/analysis.json](evidence/tide/analysis.json).

Undertow found little support for a second bit on the shared ring. Private food patches changed the result. Across four hidden starting phases, the best of 1,679,616 deterministic one-bit tables caught 33 meals in 48 opportunities. An evolved four-state program caught 44, the proven maximum for a deterministic controller starting each phase in the same state. See [undertow/analysis.json](evidence/undertow/analysis.json), [undertow/probe.json](evidence/undertow/probe.json) and [undertow/Harvest.lean](evidence/undertow/Harvest.lean).

In a fresh experiment with private patches, 29 of 32 populations kept a strict majority above 33 meals at every one of the final 128 censuses. Matched copies kept the same family sizes and mutation draws. A shuffle reassigned those families to parents. Zero maintained that majority. The control borrowed its population sizes, isolating who reproduced. See [undertow/inheritance.json](evidence/undertow/inheritance.json).

### When partners share the gains

Relay supplied silent scouts and foragers with a one-bit channel and a shared reproductive account. Food took two ticks to travel downstream. In 25 of 32 worlds the most common final pair chose the correct lane for every possible inlet sequence. One pair inverted the lane twice, once per partner. Against 31 fixed residents split between lanes, rare entrants took over in all 256 trials. Their muted copies took over in none. See [relay/analysis.json](evidence/relay/analysis.json), [relay/Code.lean](evidence/relay/Code.lean) and [relay/balance.json](evidence/relay/balance.json).

Split gave each role its own reproductive account and rematched partners each generation. A temporary payment of eight units per catch preceded evolving offers and minimum payments. The test compared messages with a muted replay that refunded pulse costs. Both roles gained from messages at all four later checks in 11 of 32 worlds. One world passed when terms evolved from zero throughout. Initial prices and exposure to price mutation also differed. See [split/repeat.json](evidence/split/repeat.json).

Cove let any individual observe a neighbor’s movement, help, stay or leave. Memory covered only the current partner. Populations with access to it earned more in 31 of 32 matched worlds. Helping cost four and opened 12 extra units for the partner. See [cove/analysis.json](evidence/cove/analysis.json) and [cove/PLAN.md](evidence/cove/PLAN.md).

What if one partner withheld its first mutual gift in the first half of a lifetime? Across 13,494 eligible replays, withholding once often paid. Helping changed the giver’s final score by a median of −4 and a mean of +47.8. The larger gains outweighed more frequent losses. When the pair separated either way, every one of 1,055 comparisons cost the giver exactly four. The value of helping depended on what could happen after the gift. See [cove/choice.json](evidence/cove/choice.json) and [cove/motion.json](evidence/cove/motion.json).

## Shoal and social learning

Cove's memory ended with the partnership. Shoal let an individual recognize an old partner after a separation. It also allowed a newborn to receive a parent's direct observations about individuals still alive. A report contains the partner's identity and the last observed act of helping or withholding at a shared opportunity. An absence of food is no evidence of withholding. Records of replaced individuals are cleared. The newborn can pass on a new firsthand experience, but cannot forward an inherited story unchanged.

![In Shoal, newborn 11 chooses 1 over 21 after a parental report of help](figures/partners.png)

*At tick 42 in this recorded example, newborn 11 skips a candidate to choose 1. Forced separations provide opportunities to switch partners. The fish illustrate programs and the links show exchanges. Their screen positions are for legibility.*

### Is the message useful?

Three mechanisms could initially turn on by mutation. They were remembering individual partners, witnessing others and receiving a parent's file. Each cost 16 units per season. Only 70 of 512 newborns in the final full populations had any report. None of the eight comparisons passed the planned threshold. See [shoal/PLAN.md](evidence/shoal/PLAN.md) and [shoal/analysis.json](evidence/shoal/analysis.json).

Handoff supplied recognition and access to everyone. Correct reports predicted 12,205 of 14,848 standardized stranger responses. Replacing reports with empty files while keeping the fees reduced newborn earnings in 28 of 32 blocks. Correct identities beat shuffled ones in 23 blocks, with a one-sided p of 0.01003. That missed the threshold of 0.05 divided by six. See [shoal/handoff.json](evidence/shoal/handoff.json).

Foster asked the question again on 32 fresh populations. Moving entire files between families kept the names intact. Shuffling the names within files preserved how much information was supplied and how many records were favorable, while breaking the connection to the individual. Each block contributed one comparison after aggregating multiple draws and checkpoints. See [shoal/FOSTER.md](evidence/shoal/FOSTER.md) and [shoal/foster.json](evidence/shoal/foster.json).

| Newborn earnings in Foster | Wins | Losses | Ties | One-sided p | Passed 0.05 / 3 |
| --- | ---: | ---: | ---: | ---: | --- |
| Correct names over shuffled names | 22 | 9 | 1 | 0.014725 | Yes |
| Another parent's file over empty at the same price | 27 | 4 | 1 | 0.00001698 | Yes |
| Original file over empty with the reading fee refunded | 6 | 26 | 0 | 0.999943 | No |

The first comparison supports the value of knowing **who** helped. The second shows that reports could help even when supplied by a different parent. Donors and recipients could still share ancestors. The third addresses price. Original files earned an average of 7.63 extra units over blanks at equal fees. Access cost 16.

### Does the advantage reach the next generation?

Price changed one newborn at a time in 32,768 comparisons on the Foster histories. Dividing the total gross gain, 305,923, by that count gives a break-even charge of about 9.34 units for average first-season energy. The experiment tested charges of 4 and 16. At 4 the readers earned 174,851 extra units in aggregate, yet produced **six fewer** immediate children in the lotteries that actually ran. At 16 they earned 218,365 less and produced 224 fewer children. See [shoal/price.json](evidence/shoal/price.json).

The lottery explains how these measures differ. Negative scores receive no weight. A parent with positive weight w occupies an interval beginning at cumulative weight b in total weight M. One random offset u places all B = 16 birth draws on an evenly spaced grid, with D = 65,536 possible offsets. Birth rank r selects that parent precisely when

    B b ≤ r M + floor(M u / D) < B (b + w).

As r and u run through their ranges, Dr + u visits each integer from 0 through BD − 1 once. Counting the integers in the parent's interval and dividing by the number of offsets gives, for M > 0,

    E[children | weights, order] =
        (ceil(B D (b+w) / M) − ceil(B D b / M)) / D.

Averaged over offsets at the observed scores and ordering, the estimated difference at price 4 was **+78.25 expected children in total**. The actual difference was −6. An expectation over this one draw does not integrate over all the future populations those births might produce. None of the four planned Price tests passed. See [shoal/expected.json](evidence/shoal/expected.json) and [shoal/MATH.md](evidence/shoal/MATH.md).

Adoption allowed mutations to add or remove the reader. In the last 128 seasons, accurate readers at price 4 occupied 50.86% of slots, shuffled readers at 4 occupied 47.03% and accurate readers at 16 occupied 41.55%. No planned comparison passed. Withdrawal then disabled new changes to reader status and continued the same low-price populations for 512 seasons. Accurate reports produced 14 populations of all readers and 18 with none. With future names shuffled the counts were 15 and 17. Only five paired outcomes disagreed. See [shoal/adoption.json](evidence/shoal/adoption.json) and [shoal/withdrawal.json](evidence/shoal/withdrawal.json).

Exact inheritance makes an all-reader population stay that way as long as it survives. The harder test starts where membership is most precarious, with one carrier.

## Inlet and rare founders

### One founder, four futures

We prepared 128 fresh worlds, each with 32 individuals. Each underwent 768 generations in Cove followed by 256 seasons of Shoal. Every resident now recognized individuals at a charge of 16. Nobody witnessed encounters or received inherited reports during preparation. We took the 16 newborns at the last turnover and tried each **separately** as the founder in four copies of the world. Read the [study plan](evidence/inlet/PLAN.md).

Each season has 128 ticks. An individual gets a private view of the common food lane with probability one half. When pairing, a chooser can consider up to three candidates. Partners must both enable contact to exchange help. The simulation separates all pairs after every eighth tick, even when both would stay. If only one reaches the food it earns eight. If both reach it they earn six each before gifts. Giving costs four and opens twelve for the partner. Changing direction costs one. These are supplied payoffs. When both give, each earns 6 − 4 + 12 = 14 before turning or access costs.

Sixteen slots turn over per season. A survivor keeps its ancestry. A newborn inherits the mark of its selected parent, even if born in a slot previously occupied by another family. The ordinary 28-bit controller can mutate. The reader switch cannot. For each introduction all four copies share food, sight, ordering, turnover and mutation draws. Later choices and parentage can differ.

| Branch | What the founder and marked descendants receive | Extra charge per carrier per season |
| --- | --- | ---: |
| `tag` | Passive ancestry mark only | 0 |
| `true4` | Accurate parental records | 4 |
| `mixed4` | Records with identities shuffled among survivors, including unknowns | 4 |
| `true0` | Accurate parental records | 0 |

The original founder counts while alive. Write mₜ(i) for the mark on slot i and P(i) for the previous occupant if surviving, or the selected parent if replaced. Each successful turnover obeys

    mₜ₊₁(i) = mₜ(P(i))
    next family size = marked survivors + children of marked parents.

One founder can occupy at most 17 places after one turnover. At zero there is no parent to restore the mark. A branch stops at loss or whole-population extinction. A family filling all 32 slots is followed through season 256 to check survival. No whole population died during the recorded seasons. We do not observe population outcomes after a branch stopped at lineage loss. See [inlet/Inlet.lean](evidence/inlet/Inlet.lean) and [inlet/MATH.md](evidence/inlet/MATH.md).

### How often did the family take over?

![Alternative futures for founder 26 in world 43024 at season 38](figures/lineage.png)

*At season 38 the reader's family has 24 members and the marker's has 12. The family on the left fills the population at season 58. The other disappears in season 90. Changing to founder 23 in the same world reverses the result. There the reader earns 36 extra units up front, disappears in season 19 and the marker fills the population in season 82.*

| Across 2,048 starts per branch | Alive at 64 | Ever reached 8 | All 32 at 256 | Mixed at 256 | Lost |
| --- | ---: | ---: | ---: | ---: | ---: |
| Passive marker | 115 | 240 | 59 (2.88%) | 1 | 1,988 |
| Accurate, fee 4 | 106 | 238 | 53 (2.59%) | 1 | 1,994 |
| Shuffled, fee 4 | 92 | 206 | 48 (2.34%) | 1 | 1,999 |
| Accurate, free | 109 | 244 | 66 (3.22%) | 0 | 1,982 |

The last three columns partition each row. The first two describe paths to those outcomes. In 35 starts only the paid reader fixed, in 41 only the marker fixed, in 18 both did and in 1,954 neither did. These are paired comparisons across alternative histories. The two founders never competed head to head. The [founder table](evidence/inlet-trials.csv) includes every start.

A dramatic example is world 43112, slot 1. At season 93 the paid family occupied **31 out of 32** places. By season 180 it had disappeared. The replay's **31 of 32** button opens that history. All highlighted examples were selected after inspecting outcomes.

### Why 128 worlds matter more than 2,048 starts

The 16 founders from a world share residents and a training history. We sum each outcome over those founders before taking the sign of the difference between branches. Let W and L count worlds favoring and opposing the proposed advantage. Ties are reported and omitted from the binomial denominator. The one-sided exact upper tail is

    n = W + L
    p = 2^(−n) × Σ choose(n,k) for k from W through n.

This test assumes independent worlds and a probability at most one half of a positive sign conditional on a nonzero difference under the null. It measures consistency of direction across worlds. It gives equal weight to a narrow and a wide win. The four planned tests each required p ≤ 0.0125.

| Proposed advantage | Wins | Losses | Ties | One-sided p |
| --- | ---: | ---: | ---: | ---: |
| Paid over marker, fixation | 24 | 30 | 74 | 0.82955 |
| Paid over shuffled, fixation | 25 | 19 | 84 | 0.22569 |
| Free over marker, fixation | 28 | 25 | 75 | 0.39192 |
| Paid over marker, alive at 64 | 35 | 37 | 56 | 0.63803 |

**None passed.** The large number of ties leaves considerable uncertainty. Failure to establish an advantage does not establish equivalence. The observed marker is the reference because it shares the founder's age, controller and neighbors. An idealized fixation probability of 1/32 would require additional assumptions about exchangeability and eventual absorption. See [inlet/analysis.json](evidence/inlet/analysis.json).

### The bill for an empty file

There were 17,086 reports spread over 1,804 nonempty files. Another 244 were empty. Charging every paid reader four units yields the following accounting for the founders' first season.

| Quantity | Total across 2,048 introductions |
| --- | ---: |
| Gross gain from accurate reports relative to the marker | +7,133 |
| Reader fees | −8,192 |
| Net change | −1,059 |
| Contribution of empty files | −976 |
| Net change among the nonempty files | −83 |

The fee exceeded the mean gross gain of 3.48. Waiving only empty-file fees would recover 976 units on those opening scores, leaving an aggregate shortfall of 83. This is arithmetic on observed decisions. Changing fees also changes the reproductive lottery and future partners. The subtraction cannot predict the resulting family sizes.

The actual first turnover produced 1,051 children for paid founders and 1,047 for controls. Averaging over all offsets at the observed weights and order gave a difference of −149,803 / 65,536, about −2.29 expected children in aggregate. This time the sampled difference and the conditional expectation again had opposite signs. See [inlet/opening.json](evidence/inlet/opening.json).

### Peers · Is a report worth more when others can read?

We reused the 128 starting cohorts with fresh encounter draws. For each focal newborn we changed access with either zero or all 15 of the other newborns equipped. Adults remained non-readers. This test stopped before reproduction. See [inlet/PEERS.md](evidence/inlet/PEERS.md) and [inlet/peers.json](evidence/inlet/peers.json).

| Other equipped newborns | Mean gain before fee | Mean gain after fee |
| --- | ---: | ---: |
| 0 | 8,906 / 2,048 ≈ 4.35 | 714 / 2,048 ≈ 0.35 |
| 15 | 7,419 / 2,048 ≈ 3.62 | −773 / 2,048 ≈ −0.38 |

The change in advantage favored having peers in 58 worlds, went the other way in 54 and tied in 16 (p = 0.38848). With peers, net advantage was positive in 60, negative in 67 and tied in one (p = 0.76104). Neither met the 0.025 threshold. The sign of the average alone is too fragile to justify a general rule about crowding or a universal price for information.

## What the evidence supports

The original question was whether intelligence inevitably emerges. It helps to separate the claims in that sentence.

| Claim | Strongest evidence here | Where the claim stops |
| --- | --- | --- |
| A capable program can appear | A replacement theorem gives a finite deadline in one generator. | It can happen in an inert world. Capability in an isolated test requires no evolutionary advantage. |
| Experience can change behavior usefully | A frozen controller learned reversed cue assignments during a lifetime. | The task, storage and actions were supplied. |
| Extra state can beat a simpler class | In Undertow the optimum of 44 exceeded the enumerated one-bit limit of 33. | The result depends on the patch dynamics, controller class and common starting state. |
| Selection can maintain a learned or inherited ability | In private patches, 29 populations maintained an above-benchmark majority, versus zero with parent assignment shuffled. | The result covers a finite window and a particular ecology. |
| Another individual's experience can help | In Foster, intact identities and transferred files raised earnings against specific controls. | The gain depended on the price and context. |
| A rare reader has a reliable lineage advantage | Paid, shuffled, free and passive histories were compared from identical starts. | The planned Inlet tests gave insufficient evidence. |
| Intelligence must emerge and persist | No such theorem or empirical result was obtained. | Closed worlds can lose all inhabitants. A finite collection of successes cannot establish inevitability. |

The strongest recurring finding is **a dependence on who receives the return**. A cue can be predictive while too expensive to access. A profitable action can reward the partner. A cheaper implementation can win in expectation and leave no children. A successful hereditary switch can persist simply because everyone already carries it. Each claim needs its own comparison.

### Possible applications

These proposals translate the experiments into tests that other researchers could run. Performance outside the sandbox remains unknown.

| Setting | Experiment suggested by Origin | What to measure |
| --- | --- | --- |
| AI retrieval | Give a model an option to buy a search or consult memory. Compare it with a random policy using the same number of calls. | Accuracy, uncorrected mistakes, latency and total cost on unseen tasks |
| Robotics | Let a controller trigger an expensive sensor from cheap cues. Include continuous sensing and fixed schedules at the same budget. | Successful missions per unit of energy and failures after the environment changes |
| Multi-agent systems | Let newcomers consult recent first-person records. Shuffle the names while preserving message counts. | Return to the recipient, return to the sender, bandwidth and losses from stale records |
| Digital evolution | Pair every new trait with a passive ancestry marker and cut off new mutations to that trait. | Frequency of invasion, time to loss and duration of useful behavior after the cutoff |
| Teaching and replication | Replay the same founder with different access rules and ask students to predict its descendants before revealing the ending. | Whether viewers distinguish a good decision, a high score and an evolutionary advantage |

### The next frontier is selective intelligence

Can an agent evolve a rule for **when to ask**, while remaining ignorant of the answer until after it pays? In the simplest version, let X denote the information visible before purchase, G the difference in gross return between acquiring and declining a file in matched futures, and c its cost. A rule g(X) taking values 0 or 1 earns an expected extra return

    E[g(X) · (G − c)].

For a fixed environment and a single decision, conditional expectation turns this into E[g(X) · (E[G | X] − c)]. At each value of X, the larger term comes from requesting the file when E[G | X] > c, with either action equally good at equality. The best such rule in this idealized comparison earns E[max(0, E[G | X] − c)]. This can be positive even when buying every file loses on average. Strict improvement over both constant policies requires positive and negative conditional net values to occur with positive probability, before any additional cost of maintaining the rule.

The agent has no access to that conditional expectation. It must acquire a useful decision rule through selection. The fixed-environment calculation also omits the cost of keeping the rule, effects on other agents and the changing competition faced by descendants. It identifies what to test. The [proposed experiment](NEXT.md) compares evolved timing against equal spending, a simple empty-file exemption and passive ancestry on fresh worlds. No result for that proposal is claimed.

## Verification and limits

- **Mathematical proofs.** The [Necessity transcript](evidence/necessity/proofs.txt) lists its assumptions, including use of Lean's native evaluator for the bounded result. The [Shoal](evidence/shoal/shoal-proof.txt) and [Inlet](evidence/inlet/inlet-proof.txt) transcripts list 17 and 19 statements respectively that Lean reported without axioms. They concern abstract rules such as inheritance and counting. They cannot certify the complete simulator, biological interpretation or future experiments.
- **Simulation audits.** The [Inlet audit record](evidence/inlet/check.json) covers 139,677 recorded seasons and 2,234,832 parent assignments. A separate implementation sharing the seeded generator recomputed the 8,192 opening seasons and one entire resident block including its continuations. The rest of the later histories received consistency checks. The [Shoal audit record](evidence/shoal/check.json) gives the scope of the earlier comparisons.
- **Reader verification.** Run [verify.py](verify.py) with Python 3.10 or newer from the downloaded edition. It checks the published file digests, aggregates the paired founder data and reconstructs the Inlet and Peers sign tests. The [reader guide](README.md#verify-the-results) explains what can be checked without the complete laboratory.
- **Scope of inference.** Local plans describe the intended comparisons. They have no independent registration timestamp. Later designs were informed by earlier results. Corrections for multiple tests were applied within the specified studies. No correction covers the entire exploratory program. Some case studies begin from selected successes. Repeated introductions into the same residents share history. The artificial populations, rules, prices and observation windows constrain every conclusion.

The point at which to resume is the decision just before a newborn opens its parent's file. The next test asks whether choosing that moment well enough to cover its cost also helps the family endure.
