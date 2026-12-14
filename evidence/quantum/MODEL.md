> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# From Origin to the quantum experiment

There are three clocks. The original expansion ends at tick 704. A wave and a simulated register then run for 128 wave steps. Their output supplies the initial geography of a digital habitat that runs up to two million ticks. Each stage reads a fixed result from the preceding one. No later stage alters its parent. These clocks have no common conversion to years.

## 1. Recover the parent

prepare.cjs runs the [original universe](../MATH.md) with seed 12648437 and compares its history, space and matter to the earlier [saved state](../evidence/screened-coupled.json). The snapshot has fingerprint 273e2cd5. It supplies a projected 32 × 32 field $D_j$, neutral fraction $f=0.9501953125$, ash count $A=6907$ and packet count $N=32768$. The stellar count of 6,058 is a model proxy. No previous programs enter the new habitat.

## 2. Drive the wave and circuit

The compact STCP runtime executes pulse.geo. Every pulse step advances the two-path wave. Every fourth step first advances the qubit register, alternating between even and odd bonds. If $\ell$ layers have finished, the input for qubit $k$ at the next layer is

$$d_k=D_{(73k+37\ell)\bmod 1024}/127.5-1.$$

In **New run**, selecting stride 197 replaces 73 in the address calculation. The address proof shows why that eliminates repeats. The reference runs use 73.

At step 32, let $a$ and $b$ be the path amplitudes with relative phase $\phi$ applied separately. With a real overlap $g$ of the two detector records, the combined probability at a point is

$$P=|a|^2+|b|^2+2g\,\mathrm{Re}(a^* b e^{i\phi}).$$

Indistinguishable records give $g=1$. Orthogonal records give $g=0$. The register option uses a path-dependent $Z_0$ on a hypothetical copy of the register after layer eight. Its overlap is $\langle Z_0\rangle=P(0)-P(1)=-0.038696069159077806$ in the default circuit. A negative overlap adds $\pi$ to the phase and uses $|g|$ in the solver. The main circuit continues unchanged. This shortcut evaluates the marginal wave intensity without evolving a joint detector and register through the rest of the run.

For background on path information see [APS Physics](https://physics.aps.org/articles/v6/133). The probability calculations follow the state and measurement formalism described by [IBM Quantum](https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/general-measurements/formulations-of-measurements). The Gaussian splats show the calculated data. Camera motion, colors and detector sampling leave the calculation unchanged.

## 3. Convert probabilities into a field

Let $B_j$ be the 4 × 4 tile of pixels with $j=32\lfloor y/4\rfloor+\lfloor x/4\rfloor$. Write $c_k$ for the final circuit amplitudes. The two dimensionless inputs are

$$
w_j=\frac{1024}{97T_*}\sum_{t=32}^{128}\sum_{(x,y)\in B_j}P_t(x,y),
\qquad q_j=1024\sum_{k\bmod 1024=j}|c_k|^2 .
$$

Here $T_*=0.19256764024855405$ is the fixed transmission of the reference two-opening preparation. Holding it fixed preserves changes in exposure. The lower ten bits of the basis index choose a site. This is a chosen mapping of the register onto the grid.

Let $C$ round to the nearest integer and clamp to $[0,255]$. With $s=f\min(1,8A/N)$, the local credit supply is

$$
F_j=C\left[s\left(9+\frac{22D_j}{D_j+64}+
\frac{19q_j}{1+q_j}+\frac{31\sqrt{w_j}}{1+\sqrt{w_j}}\right)\right].
$$

All three contributions saturate. The baseline and weights are design parameters. Because $s\le1$, the base supply cannot exceed 81 credits per opportunity. The reference map averages 29.8837890625 and has fingerprint f39602cc. The wave and circuit freeze here.

## 4. Supply local interactions

habitat.geo orders contacts every tick and a Cortex field vote before contacts on multiples of 64. The field starts fresh with parent seed XOR 0x4455. Until the first vote the input is $F_j$. Each vote uses the base field and sets the next input to $C(F_j+6\,\mathrm{moved}_j)$ until the following vote.

Each tick gives 16 opportunities to a randomly chosen source and one adjacent recipient per opportunity. Incoming credits fill a source store up to 255. Any surplus spills. A balance of at least 64 buys one encounter with a budget of 144 operations. The ledger and ancestry rules track the identity

$$\text{stored}+64\,\text{paid encounters}+\text{spill}=\text{total input}.$$

The interpreter, symbol set, random substitutions and site replacements are supplied. The tapes have to perform their own individual writes for a transfer to count. These credits measure computation within the model. The model does not derive a molecular interpreter or a physical energy conversion.

## 5. Change one setting at a time

Each row uses tape seed 27 at 50,000 ticks. The mean refers to the base map, before the vote and any power cutoff.

| Setting | Mean base credits | Exact transfers |
|---|---:|---:|
| Standard 12 qubits | 29.884 | 132,004 |
| Power cut | 29.884 | 0 |
| Interpreter disabled | 29.884 | 0 |
| Orthogonal path records | 29.909 | 149,361 |
| Register-derived overlap | 29.911 | 150,513 |
| Entangling gates removed | 24.183 | 117,006 |
| Relative phase π | 29.894 | 125,198 |
| Upper opening only | 27.772 | 152,003 |
| 16 qubits | 30.384 | 141,654 |

The settings alter the distribution and often the total amount of power. These single-seed comparisons show sensitivity to the interface. Copying also occurs without entangling gates. The runs cannot establish a special quantum origin for the behavior.

The functional study asks whether a transmitted edit changed copying performance. The paired branches ask whether its descendants persisted. Neither test establishes autonomous life. For perspective, [NASA’s discussion of definitions of life](https://science.nasa.gov/universe/search-for-life/life-on-other-planets-what-is-life-and-what-does-it-need/) explains why inheritance alone leaves major questions open.
