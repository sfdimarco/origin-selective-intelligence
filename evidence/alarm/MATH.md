> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# When a warning pays

## Assumptions to separate

| Assumption | What can be established here |
|---|---|
| A helpful response requires an additional memory bit. | Test both one- and two-bit controllers with the same pulse. One bit can exploit the signal. |
| A random warning carries no information. | It marks the possible switch time. It is independent of the reversal itself. |
| Copying a successful stock proves independent discovery. | Both earlier populations were selected. Fresh blocks test outcomes conditional on these origins. |
| More average food implies indefinite survival. | Extinction is absorbing. Risk, integers, the cap, and clipping matter. |
| Detecting an external pulse is the same as detecting change without one. | The pulse is supplied. Mutation reshapes the response table. |
| A mathematical optimum over one architecture implies a universal limit. | The benchmark specifies outputs, observations, transitions, storage, costs and reset. |

## Signal structure

Let $F$ be the event of one reversal, and $A$ a positive pulse. The possible switch time $K$ is uniform on 5 through 10 completed waves. With $P(F)=1/2$, sensitivity $P(A\mid F)=r$ and false-positive rate $P(A\mid\neg F)=1-r$, the marginal event probability is $1/2$ and $P(F\mid A)=r$. The joint law on (steady silent, steady pulse, reversal silent, reversal pulse) is

$$\tfrac12\big(r,1-r,1-r,r\big).$$

For an observer who knows $K$, $I(F;A)=1-H_2(r)$ bits, where $H_2(r)=-r\log_2 r-(1-r)\log_2(1-r)$. The program only notices an actual pulse. It does not observe the cut on silent trials. The ordinary diagnostic has law $z=x\oplus hy\oplus e$ with fair $x,y$, hidden rule $h$ and independent $P(e=1)=1/4$. The three predictions use a fresh probe pair and the previous recursive targets. All three commit together.

## Exact score

The state is $i=2b+s$ with confidence bit $b$ and preference bit $s$ for the verified counter. The new genes specify $f(i)$ on a warning. Then the usual table produces $T(i,o)$ and the forecast row. The score charges Hamming distance $d$ for each operation separately. With $n_h(o)$ of the sixteen diagnostic tickets for observation $o$ and $G_h(i,o)$ expected forecast credits, define

$$K_h(i,j)=\sum_{o:T(i,o)=j}n_h(o)/16,\qquad
R_h(i)=\sum_o n_h(o)[G_h(i,o)-d(i,T(i,o))]/16.$$

For a disabled memory the temporary output row remains available for the current wave and the stored state stays zero. Let $V_{h,0}=0$ and $V_{h,n+1}=R_h+K_h V_{h,n}$. For start law $h$, incoming mass $\pi=e_0^\top K_h^k$, post-cut law $l$ and $n=16-k$, the incremental value of the pulse before the new observation is

$$\sum_i\pi_i [V_{l,n}(f(i))-V_{l,n}(i)-d(i,f(i))].$$

This isolates the single pulse. The previous assay provides the baseline. Subtract the fixed response fee on every life for any effective nonidentity map. Independently, the oracle directly enumerates the twelve starting law and cut combinations, all probe and target-error tickets, and every diagnostic transition with multiplicities. Exact conditional signed credit numerators share $M=24\cdot16^{16}$. The mixture uses the meal denominator $16\cdot256M$. Integer cross-products decide every comparison. All 200 sampled codes and both matched optima agreed.

Write $S_0,S_1,F_0,F_1$ for the four conditional scores of a fixed controller after fees. For its response-disabled, fee-refunded value $U$, the full score and break-even reliability satisfy

$$V(r)=\tfrac12[S_1+F_0+r(S_0+F_1-S_1-F_0)],\qquad
r_*=\frac{2U-S_1-F_0}{S_0+F_1-S_1-F_0}.$$

The denominator is positive for the run 3200 example. Its value at $r=7/8$ is **30.536783** meals versus **30.035750** without the response. Its own break-even reliability is **53.4578%**. This comparison fixes the rest of the code. It is neither a population threshold nor a universal constant.

## What the code does

In the traced sample at generation 6,751 and a top endpoint policy from the same run, the four digits 1032 map $0\mapsto1$, $1\mapsto0$, $2\mapsto3$, $3\mapsto2$. This is exactly $i\mapsto i\oplus1$. The high bit is preserved during the remap. The subsequent ordinary clue moves one step toward the corresponding rule on the ordered scale $(3,1,0,2)$, saturating at either end. An uninformative clue changes nothing. Thus from weak parity, a warning followed by parity evidence can return to weak parity. The bill is two credits. A check based only on net changes would incorrectly charge zero.

Lean proves the finite-sequence correspondence and write charges for both specimens. The proof log identifies them and their input hashes. The saved traced lineage ends with different digits. No claim of direct descent connects those two specimens. Testing all 256 maps with the selected endpoint's ordinary policy fixed gave **1032** as the unique signal optimum and **1111** as the unique sham optimum. This exhaustive search fixes every other gene.

## Survival and its limit

For each parent pool four lives. Let $H_i$ count hits and $C_i$ all credits spent on storage, response and writes. Given child price $b$ in meals, the next census is

$$N_{t+1}=\min\left(128,\left\lfloor\frac{\sum_{i=1}^{N_t}\max(0,256H_i-C_i-4\cdot24\cdot256)}{256b}\right\rfloor\right).$$

The mutation-free one-bit control earned 25.10438 meals of positive surplus per parent averaged across observed parents at the 25-meal price. Only two populations reached the horizon. A surplus of 0.10438 per parent can fund just over half an additional child at the cap in expectation before rounding. Surpluses vanish above the cap, deficits compound, and fractional births are discarded.

There is a stronger limitation under the idealized model with fresh independent noise. For any committed triple there is a target triple opposite on all three bits. The recursive target generator can realize it with conditional probability at least $(1/4)^3$ because each required error choice has probability at least $1/4$. This remains true conditioning on all past history and each current forecast. There are at most $128\cdot4\cdot16$ waves per generation. Hence the conditional probability of zero hits everywhere, and thus no funded child, is at least

$$\epsilon=4^{-3\cdot128\cdot4\cdot16}=2^{-49152}>0.$$

By the chain rule $P(N_t>0\mid N_0>0)\le(1-\epsilon)^t\to0$. This extremely loose bound is not a lifetime estimate. It shows that eventual extinction has probability one in the finite, closed, independent-noise model with no rescue. The implementation uses finite deterministic pseudorandom streams. This argument concerns the stochastic model, not the fate of a specific seed. The finite-horizon advantage and the absence of a guarantee of eternal survival are consistent.
