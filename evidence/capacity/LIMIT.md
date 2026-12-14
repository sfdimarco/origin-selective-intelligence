> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# When does more memory pay?

**At Standard, four extra allocated states cost one meal before any change in switching.** With the same switch count, one extra meal exactly covers those four states. Two extra meals give a strict advantage over a parent with positive weight. This follows from the price rule. Whether the extra states help an agent find those meals is an experimental question.

## 1. Compare two lifetimes

Let $h$ count meals, $k$ allocated states and $u$ register changes, including the final turn. The bounds are $0\le h,u\le128$ and $k\ge1$. At a common nonnegative integer price $p$, define

$$
q=64(k-1)+u,\qquad E=1024h-pq,\qquad W=\max(0,E).
$$

For a candidate $B$ and reference $A$, use candidate minus reference throughout. In particular $\Delta q=64\Delta k+\Delta u$. Subtraction gives $\Delta E=1024\Delta h-p\Delta q$. Clipping matters when comparing reproductive weights.

* $W_B>W_A$ exactly when $E_B>0$ **and** $1024\Delta h>p\Delta q$.
* The weights tie if and only if both raw nets are nonpositive or $1024\Delta h=p\Delta q$.
* If $W_A>0$, the candidate gains strictly if and only if $\Delta h\ge1+\lfloor p\Delta q/1024\rfloor$. This also handles savings in switches.

| Price | Cost of one extra state in meals | Extra meals for a strict gain with one extra state and unchanged switches | Maximum allocated states compatible with positive weight |
|---|---:|---:|---:|
| Free (0) | 0 | 1 | No price limit |
| Low (1) | 1/16 | 1 | 2,048 |
| Standard (4) | 1/4 | 1 | 512 |
| High (16) | 1 | 2 | 128 |

The strict-gain column assumes a positive reference weight. Apply clipping to each lifetime before summing weights. These comparisons concern individual weight. Realized offspring also depend on competitors and lottery draws. The uniform-parent Drift control ignores these weights.

## 2. Why a ceiling exists

For $p>0$, a positive integer net needs at least one credit. Rearranging gives the exact test

$$
W>0\iff k-1\le\left\lfloor\frac{1024h-pu-1}{64p}\right\rfloor.
$$

At most 128 meals and nonnegative switch costs imply $k\le1+\lfloor131071/(64p)\rfloor$. At High, an agent with 128 states needs all 128 meals and fewer than 64 switches. The table gives upper bounds from accounting alone. Reachable food, mutations and run length can impose tighter limits. A child can inherit a larger table and receive zero weight.

## 3. When a duplicated state adds no useful behavior

Suppose each state in the enlarged controller maps to an old state. On either input, the enlarged controller must give the same action as its image, and updating then mapping must give the same state as mapping then updating. Start in corresponding states. These conditions describe a pure split, with no change to the projected behavior.

Two inductions in Lean cover **every finite Boolean input sequence**. The action lists agree, and the enlarged register changes at least as often. Whenever the old state changes, the new register must change too. It can also switch between copies of the same old state.

For paired runs, equal harvest follows if identical actions under matched initial conditions and a fixed schedule yield the same observations and food. This environmental premise lies outside the Lean model. With equal harvest and no fewer switches, extra storage can never raise weight. It strictly lowers weight precisely when the price and the old weight are both positive. At zero price a pure split is neutral.

A different encoding or a mutated copy may violate the projection condition. Even then, with equal harvest and a positive price, **any larger controller that strictly improves weight must add exactly one state and save at least 65 switches**. A strict gain needs $64\Delta k+\Delta u<0$, while at most 128 switches can be saved. These are necessary conditions. They do not guarantee a positive net.

## 4. Verification boundary

Limit.lean proves the statements about integer accounting and controller traces. limit.txt records the source digest, compiler version and dependencies of all 16 theorems. From the workspace root, run `lean -j 1 capacity/Limit.lean` with Lean 4.8.0. No simulation output enters these proofs. They establish when extra capacity can pay under the chosen rules, leaving its actual evolution and persistence to the experiment.
