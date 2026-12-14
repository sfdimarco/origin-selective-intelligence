> Archive excerpt. [Return to the report](../../REPORT.md). References to the original lab refer to the complete research archive.

# Which instruction limits favor the inherited edit?

For **every recipient different from both tapes**, and any 24 consecutive operation limits starting at 91 or later, the original succeeds 20 times and the edit 21. Each recipient also has at least two limits where **only the original** succeeds. These are exact statements about the two seed 5 programs and the interpreter.

| Assumption to test | Decision | Reason |
|---|---|---|
| More operations can only help | Discard | An arithmetic write briefly invalidates an otherwise complete copy. |
| A correct final string establishes copying | Discard | All 12 recipient tags must point to the matching source slots. A recipient that started identical is excluded. |
| Comparing the same 256 recipients establishes a universal ranking | Discard | The cap and the two identity exclusions change the comparison. |
| Targets and stopping phases are uniformly distributed in the habitat | Discard | The actual limit is fixed at 144. Uniformity is only a mathematical comparison used below. |
| Equality masks suffice for this pair | Retain | Neither tape switches the code bank. The only data-dependent decision is equality, and a temporary decrement is overwritten before the next comparison. |
| A faster detached query speeds up an evolving universe by the same factor | Discard | A later encounter needs exact tapes and provenance. Success counts alone do not supply them. |

## 1. Derive the two stopping laws

The old tape is **b07531885823**. The new tape is **b07531b85823**. Heads start aligned at zero. The opcode **b** conditionally skips the next instruction on equality. Each pass compares a position, skips **0** on a match, decrements the target (**7**), copies the source symbol and its tag (**5**), then advances both heads (**3**, **1**). The old tape jumps back (**8**). The edit tests the next position and either jumps immediately or first writes a fresh tag and symbol at that matching next position.

Let $B$ be a nonnegative integer cap, $M$ the count of positions matching the old tape initially, $i$ the first-position match bit, and $j$ the last-position match bit. The endpoints are shared by the two tapes. Throughout this section exclude each tape's own identity when scoring it.

**Original.** The first sweep takes $7\cdot12-M=84-M$ operations. The last required write precedes its end by three operations. Later passes each take six operations. Only phase two, just after the decrement, fails provenance. Subtracting $84-M$ from the cap gives

$$
A(B,M)=[B+M\ge81]\,[(B+M)\bmod6\ne2].
$$

The final three operations of the first sweep and its last write are all safe. This is why the same expression works before the sweep ends. The earliest success is at 70 operations, with 11 initial matches.

**Edit.** Let $m_k$ denote equality at the start of pass $k$. The next-position test leaves its value unchanged, so the pass length is $8-m_k+m_{k+1}$. Telescoping gives the start of pass $k$ at $T_k=8k-i+m_k$. In particular $T_{11}=88-i+j$ and $T_{12}=97-i$, since the first symbol has already been fixed. The final ordinary write occurs at $T_{11}+4-j=92-i$.

If the last position initially matches, the extra write in pass ten supplies its tag at $T_{11}-1=88-i$. That early success survives until the temporary decrement at $91-i$. All later passes have length eight and fail at phase two. Thus

$$
E(B,i,j)=[B+i\ge92-4j]\,[(B+i)\bmod8\ne3].
$$

The earliest success is at 87 operations. At 90 the threshold can still matter. From 91 onward it is redundant because the only remaining short case, $B+i=91$, already fails the residue test.

## 2. Calculate the ratios

The joint period is $\mathrm{lcm}(6,8)=24$. In a complete cycle a given nonidentical recipient has four original failures and three edited failures. Therefore under a uniform stopping phase

$$
p_A=5/6,\qquad p_E=7/8,\qquad p_E-p_A=1/24,\qquad p_E/p_A=21/20.
$$

This comparison works for any distribution supported on recipients distinct from both programs when phase is independently uniform. For fixed-cap experiments, the actual phase matters. Neither the clock period nor the success ratio is a universal constant of physics.

The failure congruences are $B\equiv2-M\pmod6$ and $B\equiv3-i\pmod8$. Their joint solution exists exactly when the residues have the same parity, meaning $M-i$ is odd. When it exists it is unique modulo 24. This determines **paired** outcomes.

| Shared nonidentity recipient | Both succeed | Edit only | Original only | Neither |
|---|---:|---:|---:|---:|
| $M-i$ odd | 18 | 3 | 2 | 1 |
| $M-i$ even | 17 | 4 | 3 | 0 |

Among the 11 positions after the first, the difference between counts with even and odd numbers of original matches is $(11-1)^{11}$ by binomial expansion. Multiplying by 12 choices of first symbol and excluding the old identity leaves $O=6(12^{11}-10^{11})-1$ odd targets. The new identity had 10 matches there, so $D=12^{12}-2-O$ are even. Over all targets and all 24 caps, gains equal $3O+4D+21$ and losses equal $2O+3D+20$. The last terms restore the two identity cases. These totals agree with the measured phase sums. See Lean coverage for the scope of the arithmetic proofs.

## 3. Exact counts at a specified limit

The solver groups recipients by both endpoint bits and the number $k$ of interior matches to the original. Each group has

$$
11^{2-i-j}\binom{10}{k}11^{10-k}
$$

members with $M=k+i+j$. The old identity has $M=12$. Subtract the new identity from edited successes in the group $(i,j,k)=(1,1,9)$ if the edited timing test passes. The 44 groups contain every target once. The arithmetic stays within exact integer range, including large input caps reduced modulo 24 before adding offsets.

| Limit | Original successes | Edited successes | Gained on same target | Lost on same target |
|---:|---:|---:|---:|---:|
| 144 | 7,204,223,177,294 | 8,916,100,448,255 | 1,711,877,270,962 | 1 |
| 147 | 8,900,666,608,691 | 743,008,370,687 | 6,430,766,551 | 8,164,089,004,555 |

At 144, the sole loss is the edited string itself. Its original match count is 11, so the old tape changes it successfully. The edit cannot earn a transfer by overwriting itself. Across the complete cycle, edited counts exceed original counts at 20 caps and trail at four. This ranking by total count is a separate statistic from the 21 versus 20 successes for an individual target.

## 4. Reproduce and benchmark

Run from the project root.

~~~sh
node --max-old-space-size=96 audit/ratios.cjs
node -e "console.log(require('./audit/ratio.js')(147))"
~~~

The checker partitions recipients into $3\cdot2^{11}=6,144$ shared classes. Each common position can match or differ. At the differing position a target matches the old tape, the edit or neither, with weights 1, 1 and 10. These classes cover every one of the 4,096 individual masks for each tape. It replaces only the interpreter limit and export binding in memory for variable-cap checks. At each cap 0 through 168 it compares both predicted outcomes per class against the VM and all weighted counts against the solver, totaling 2,076,672 class-program checks. It separately checks the unmodified VM at 144 and tests 1,024 caps near the safe integer boundary.

The benchmark compares repeated full paired-count queries at cap 144. One route invokes the unmodified interpreter on both tapes for all prebuilt classes. The other evaluates the 44 weights without caching answers. The seven warm-process batches for each route exclude setup and use checksums to consume results. The JSON report records queries per batch, per-query nanoseconds and the ratio of medians. Repeating the command replaces the timings. The comparison measures this specialist query against class enumeration, with no claim for general programs, simulation ticks, quantum propagation or rendering.
