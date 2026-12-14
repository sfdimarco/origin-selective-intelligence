> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Why the missing-feedback update must equal the hit update

**For these two laws and this four-state controller, perfect six-step forecasts force the autonomous transition to equal the ordinary hit transition in every state.** Even just the first three forecasts of waves one and two suffice, provided they work for every possible observed pair in both waves and all six internal updates occur in wave one.

The two transition tables are inherited separately. The equality is a mathematical consequence of successful behavior under the capacity and timing constraints. Counting it as independent confirmation of an internal model would double-count the same evidence.

## What counts as a correct forecast?

Suppose the last observed sides are $x,y$. For echo, put $F(x,y)=x$. For XOR, put $F(x,y)=x\oplus y$. Define the noiseless pair update $L(x,y)=(y,F(x,y))$. Each real future side receives a fresh, independent error bit with probability $1/4$ of a flip. Future feedback is unavailable until the entire sequence is committed.

Both rules are linear over binary arithmetic. A future side equals its noiseless value plus the XOR of a subset of the independent errors. Each error twice in an expression cancels. For a forecast involving $k$ distinct errors, the probability that the noiseless answer is right is

$$P(\text{even error parity})=\frac{1+(1-2\cdot\tfrac14)^k}{2}=\frac{1+2^{-k}}{2}.$$

To see this, encode each flip as $-1$ and each non-flip as $+1$. Their mean product is $2^{-k}$ by independence, which equals twice the probability of even parity minus one. At any finite horizon this is strictly above chance. Hence the unique most probable side is exactly the one produced by iterating $L$.

| Horizon | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|
| Echo error count | 1 | 1 | 2 | 2 | 3 | 3 |
| Echo best chance of eating | 75% | 75% | 62.5% | 62.5% | 56.25% | 56.25% |
| XOR error count | 1 | 2 | 2 | 3 | 4 | 4 |
| XOR best chance of eating | 75% | 62.5% | 62.5% | 56.25% | 53.125% | 53.125% |

Summing those chances and adding one expected meal for the two fair observations gives the gross ceilings of 78 and 74 meals respectively over 16 waves. The noiseless forecast patterns continue indefinitely while the advantage over chance decays. An unlimited sequence of correct *most probable* choices provides no guarantee of predicting the realized noisy future.

## What the first wave forces

Let $a(s)$ be the chosen side, $T(s,h)$ the ordinary update using hit bit $h$, and $G(s)$ the update when feedback is missing. Define

$$D_x(s)=T(s,[a(s)=x]),\qquad P(x,y)=D_y(D_x(s_0)),$$

where $s_0$ is the reset state. The two-action signature of a forecast state is $(a(s),a(G(s)))$. For each of the four starting pairs, the first two optimal choices give the following signature.

| Observed pair | Echo | XOR |
|---|---|---|
| 00 | 00 | 00 |
| 01 | 01 | 10 |
| 10 | 10 | 11 |
| 11 | 11 | 01 |

Both columns contain four distinct signatures. Thus $P$ fills all four states and the signatures identify them uniquely. A single bit cannot succeed. The second and third choices are the signature of $G(P(x,y))$, forcing

$$G(P(x,y))=P(y,F(x,y)).$$

This fixes the entire autonomous graph up to state labels. Echo swaps the two previous sides. XOR maps $(x,y)$ to $(y,x\oplus y)$ and returns to the original pair after three applications. Each rule's period divides six. Consequently $G^6(P(x,y))=P(x,y)$. Every possible controller state is reachable at the start of the second wave.

## What the second wave adds

The next observed pair is independent of the previous starting state $t$. Its first two required forecasts give the same unique signature as before. Consequently

$$D_y(D_x(t))=P(x,y)\quad\text{for every state }t.$$

Apply this identity to $t=D_x(s_0)$ and the pair $y,z$. It gives

$$D_z(P(x,y))=D_z(D_y(D_x(s_0)))=P(y,z).$$

Thus observing real food shifts the pair even when the meal contradicts the forecast. When the observed food equals the chosen side $z=F(x,y)$, the hit bit is true. Then $T(P(x,y),1)=P(y,F(x,y))=G(P(x,y))$. Since $P$ covers all four states, **$G(s)=T(s,1)$ everywhere**.

The machine can therefore run forward autonomously by the same update it would use after a correct prediction. It also behaves correctly after two observations from any prior state. Both conclusions follow from the first two waves alone.

## Why carryover matters

As a counterexample, reset to state 00 before every wave. Use the ordinary shift-register observations and autonomous noiseless updates. Change just the ordinary hit destination from state 10 to state 00. In both worlds the autonomous destination from 10 is 01. This violates the identity, yet all forecasts still succeed. The only states that can receive ordinary feedback in this reset design are 00 and 01. A single successful wave cannot constrain the unused branch. Extra states or a separate clock could also break the four-signature argument.

## What was formally checked

Lean 4.8.0 checked 14 declarations. They include the four-state reachability, shift correspondence, return after six updates, erasure of previous-wave dependence by the new observed pair, equality of the autonomous and hit updates, and correctness at every finite horizon against the noiseless recurrence. The probability calculation above explains why that recurrence is the target at the chosen noise level. It is separate from the deterministic Lean proof, as are simulator execution and evolutionary success rates.

~~~powershell
lean -j 1 -M 320 prediction/Rollout.lean
~~~
