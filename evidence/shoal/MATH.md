> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Shoal | When is social information worth its cost?

A record can change the choice of a partner, but a better choice still has to pay for keeping the record. Consider three candidates in a uniformly random order. Suppose one will help on a joint catch. An accurate report that singles out the helper raises the chance of receiving help from 1/3 to 1. If the chooser's own action, its catch and its turn cost are fixed, the expected gain is **8 energy units per such encounter**. One active ability costs 16 per season. Two encounters like this break even in expectation. Three produce a surplus. A mislabeled record can steer the chooser away from the only helper.

This is a constructed example. The simulation measures how often the required circumstances actually occur.

## The season ledger

Each season spans 128 ticks. A sole arrival earns 8. A joint arrival earns 6, reduced by 4 if the agent helps and increased by 12 if the partner helps. Each turn costs one. Each enabled social ability costs 16 even when it is unused.

Let H count the individual's successful arrivals, J those that were joint arrivals, G its contributions, R the contributions it received, T its turns and A its active abilities. The encounter proof establishes the underlying payoff table. The resulting individual score and reproductive weight are

    receipts = 8H − 2J − 4G + 12R
    score    = receipts − T − 16A
    weight   = max(0, score).

Compare two complete histories. Write subscripts 1 and 0 for histories with and without a particular ability. If history 1 pays for k extra abilities, it has a strictly higher signed score exactly when

    receipts₁ + T₀ > receipts₀ + T₁ + 16k.

The [fee_threshold proof](Shoal.lean) moves expenses to the other side of the inequality before comparing natural numbers. This keeps deficits intact. When an intervention changes only the records and charges both versions the same fee, k is zero. A record can be useful under that test while losing money relative to a cheaper mechanism.

If the only change is receiving help on d extra joint catches, the one-ability threshold becomes 12d > 16. With integer counts this requires at least two additional receipts of help. A score gain can still fail to change reproductive weight. For example, 12 receipts, one turn and one ability yield −5. Zero receipts, eight turns and no ability yield −8. Both weights are zero. Even positive weight is only one input to competitive parent selection.

## Preference and prediction

For each available candidate ask two questions. Does the chooser prefer this identity given its record? Would this candidate actually help on a joint catch? No independence assumption on the two answers is needed. The program uses the retention bit associated with the candidate's record context as the preference bit. The first preferred candidate among the next three free slots is chosen. If none is preferred, the first candidate is chosen. With just one candidate left, there is no choice. In the random condition, the chooser always takes the first.

Freeze the three identities and their behavior. Give all six orders equal weight. Define H here as the number of helpers among the three, P the number preferred and C the number both preferred and helpful. The first candidate helps with probability H/3. If P is positive, the earliest preferred identity is uniform on those P identities, so the probability becomes C/P. The exact criterion for improvement is

    3C > HP.

When P is zero both policies take the first candidate, so neither gains. The Lean statements `six_orders` and `preference_gain` exhaust all 64 combinations of the three preference bits and three helping bits. They count all six orders of distinct identities even when their behavioral types coincide. They do not assert that every remaining triple in a season is uniformly ordered. Earlier choices, retention and prior interactions can affect both availability and order.

In the opening example, suppose the chooser contributes every time, everyone reaches the rich lane, and no one turns. Its gross receipts are 2 plus 12 if its partner helps. Use the record of a previous gift as the only preferred label.

| Assignment of the preferred label | Orders yielding help | Total receipts in six orders | Expected receipts per encounter |
| --- | ---: | ---: | ---: |
| Helper | 6 | 84 | 14 |
| No label | 2 | 36 | 6 |
| One non-helper | 0 | 12 | 2 |

These labels affect only the choice in this fixture. Other policies can also use their context for movement, helping or retention. Even a truthful account of earlier behavior can predict future behavior poorly.

## Identity across turnover

The model stores a separate cell for each observer and target. The three policy contexts collapse different sources of information about the same kind of act.

| Source | Gave | Withheld | Can pass to a newborn? |
| --- | ---: | ---: | --- |
| Direct encounter | 1 | 2 | Yes, if the target survived and the child's reader is enabled |
| Witnessed encounter | 3 | 4 | No |
| Parent's direct account | 5 | 6 | No |

Code 0 means unknown. Positive odd codes use the gave context, positive even codes use the withheld context. A witness cannot overwrite a direct account. A new direct observation can replace an older record. A partnership's short-term memory can also update during a bond without a permanent record.

At turnover, every reference to a replaced target is cleared, even when its successor has an identical genome. If both observer and target survive, that entry remains unchanged. A newborn's enabled reader converts its parent's own direct codes 1 and 2 about survivors to codes 5 and 6. It cannot copy a witnessed report or a report that parent received at birth. The exact identity

    transmit(transmit(r)) = 0

holds for every record r in the absence of a new direct observation. A child can acquire new first-hand evidence and later transmit that. A survivor can also retain a report over multiple seasons. Identity validity does not imply that a prediction is still accurate.

## Recheck the example

From the extracted project root in PowerShell, this small deterministic fixture exercises the actual season and turnover functions. The first part reuses slots with identical genomes. The second constructs the candidate triples above and scores the first tick in each order, before season fees. It uses artificial inputs separate from the experimental populations.

```powershell
@'
const {A,bounded,start,stream,turnover,season,list} = require('./shoal/world.cjs')
const pause = bounded(15000)
const s = start(0), tape = stream(0)()
s.pop.fill((1<<27)|(1<<28)|(1<<29)|(1<<30))
const slots = list(32,i=>i)
tape.children.set(slots)
tape.parents.set(slots)
tape.edits.fill(0)
tape.flips.fill(0)
tape.offset = 0
const pass = book=>turnover(s,
  {scores:slots.map(i=>i<16?2:0),book,log:{mass:32}},tape,'full').end
s.book[1] = 1
s.book[31*32+1] = 1
for (const i of [0,31]) for (let j=0;j<7;j++) s.book[i*32+16+j] = j
const child = pass(s.book)
A.deepEqual(child.pop,s.pop)
for (const i of [0,31]) A.equal(child.book[i*32+1],0)
A.deepEqual(child.book.slice(16,23),[0,5,6,0,0,0,0])
A.deepEqual(child.book.slice(31*32+16,31*32+23),[0,1,2,3,4,5,6])
A.deepEqual(pass(child.book).book.slice(16,23),[0,0,0,0,0,0,0])
tape.priority.set(slots)
tape.food.fill(0)
tape.see.fill(1)
const contact = 1<<27, give = 128*(1+512+512**2)
s.young.fill(0)
s.young.fill(1,0,1)
s.young.fill(1,17)
s.pop.fill(contact)
s.pop[0] = contact | give | (256<<9) | (1<<30)
s.pop[1] = contact | give
const orders = [[1,2,3],[1,3,2],[2,1,3],[2,3,1],[3,1,2],[3,2,1]]
for (const [codes,expected] of [[[5,6,6],6],[[0,0,0],2],[[6,5,6],0]]) {
  s.book.fill(0)
  s.book.splice(1,3,...codes)
  let count=0, earnings=0
  for (const order of orders) {
    tape.priority.set(order,1)
    season(s,tape,'full',v=>{
      if(v.t) return
      const k = codes.indexOf(5)
      A.equal(v.peer[0],k<0?order[0]:k+1)
      count+=v.gift[v.peer[0]]
      earnings+=v.gain[0]
    })
  }
  A.equal(count,expected)
  A.equal(earnings,12+12*count)
  console.log(codes, count, earnings)
}
pause().catch(e=>{console.error(e);process.exitCode=1})
'@ | node --max-old-space-size=144 --max-semi-space-size=4
```

To run the formal checker with Lean 4.8.0 on the path, use the commands below. Otherwise assign the absolute executable path to `$lean`.

```powershell
$lean = (Get-Command lean.exe -CommandType Application).Source
./shoal/check-shoal.ps1 -Lean $lean
```

The checker runs one worker at below-normal priority with a 144 MB Lean limit and a 45-second process deadline. It requires an axiom-free report for each of the [17 named statements](shoal-proof.txt) and records the source hash. These proofs cover the stated score comparisons, triple selection and single-cell turnover model. The implementation, evolutionary histories, statistical assumptions and causal estimates require their own checks.
