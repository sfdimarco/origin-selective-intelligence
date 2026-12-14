> Archive excerpt. [Return to the report](../REPORT.md). References to the original lab refer to the complete research archive.

# Origin model and proof guide

Origin asks three different questions. Can a finite inventory rearrange under cooling? Can a cloud of nearly uniform mass form structure under its own periodic gravity? Can an initially random digital system start copying or making predictions? Each has a distinct test. The simulation connects them with supplied rates. No claim about the physical origin of life follows from these connections.

## Where the assumptions enter

The order of the physical analogies follows the early hot plasma, cooling, neutral atoms and subsequent structure described by [CERN](https://home.cern/science/experiments/alice/) and [NASA](https://science.nasa.gov/universe/overview/). The constituent counts follow [DOE's account of protons and neutrons](https://www.energy.gov/science/doe-explainsprotons). The rendering uses a dimensionless periodic patch. The apparent growing cube is a camera convention for a patch of expanding space. There is no modeled exterior, preferred center, singularity or creation from nothing.

The initial matter asymmetry, elemental reaction channels, heat thresholds, marker lifetimes and conversion to digital activity are choices for this experiment. It omits gluon fields, antimatter, weak reactions, photon transport, reverse reactions, chemistry beyond the table below, dark energy, stellar interiors, planetary evolution and a physical mechanism that could create the computer-like tapes. It makes no prediction of real abundances, absolute ages, stellar populations or the chance of intelligent life.

## Clock, scales and reproducibility

universe.geo and matter.geo are executable STCP source. engine.js compiles each with a separate instance of the local, import-free clock module rebuilt from the STCP sources with build-geo.cjs. The two files use the native first-matching-rule semantics. Signal names are read back from the compiler. An all-HOLD clock produces zero subsystem steps in the test. The JavaScript host implements the continuous solver, reactions, field and digital machine. Changing a rule requires rebuilding the offline HTML.

For tick t starting at 1, the shipping clock advances the mask through 8, 4, 2, 1. Every fourth tick increments the expansion count k and solves gravity. Even ticks update the thermal sample and rotary field. Every tick calls the digital step. For t ≤ 704, expansion precedes reactions, which precede gravity, rotation and the tape step. Afterward the field reads the last spatial input and the tapes continue. The maximum tick is 1,000,000. A long run therefore has 176 force steps, 352 thermal steps, 500,000 rotary steps and 1,000,000 digital steps. The distinctions matter when comparing accelerated runs.

    k = floor(min(t,704)/4)
    τ = 0.0225 k       a = exp(τ)       T = exp(−τ)
    cooling depth = floor(16 τ / ln 2)

The step variable τ is logarithmic scale factor. Relative heat T is a prescribed background. The displayed cube side occupies a fraction 1 − 0.82 T^1.7 of the final framing, for legibility. The in-box positions are comoving. The chart draws neutral fraction and min(1, density RMS / 8) on a common height with samples every eight ticks. The time scale is a numerical axis.

The space seed is the supplied unsigned 32-bit integer. Its initial positions are independent draws from the seeded stream, each scaled to the box, with zero initial velocity. The thermal seed is seed XOR 0x7e2e5. Both streams use Mulberry32. Particles start randomly shuffled in a side-eight box with each velocity component 0.45(U − 0.5). U denotes the next unit draw. Rotary seed is seed XOR 0x4455. Tape seed is seed XOR 0xc0ffee. The last two use their own integer mixers given in field.js and soup.js. No simulation update reads wall time, camera state or input from the browser. Numerical replay is tested on the installed engines. We do not assume bitwise identity across every possible math library.

## Token conservation

In a sample with B = 8k₀ baryon equivalents, choose proton and neutron capacity 7k₀ and k₀. This bakes in a possible ratio. Place 15k₀ up tokens, 9k₀ down tokens and 7k₀ electron tokens. Define an inventory vector c = (u,d,e) with integer entries. Baryon count b and charge q in elementary-charge units satisfy

    3b = u + d
    3q = 2u − d − 3e
    3b₀ = 24k₀     3q₀ = 30k₀ − 9k₀ − 21k₀ = 0

Every accepted event replaces its leaders by a single leader with their componentwise sum. Its absorbed partners retain a parent reference and a joining tick. All rates and distances below are designed for a small, finite sample.

| First available depth | Reaction | Output c | Attempt probability | Squared radius |
|---:|---|---|---:|---:|
| 12 | u + d + u → p | (2,1,0) | 0.095 combined | 0.60 |
| 12 | u + d + d → n | (1,2,0) | shared with p | 0.60 |
| 24 | p + n → D⁺ | (3,3,0) | 0.22 | 0.62 |
| 32 | D⁺ + D⁺ → He²⁺ | (6,6,0) | 0.28 | 0.81 |
| 48 | p + e → H | (2,1,1) | 0.23 | 0.58 |
| 48 | D⁺ + e → D | (3,3,1) | 0.23 | 0.58 |
| 48 | He²⁺ + e → He⁺ | (6,6,1) | 0.23 | 0.58 |
| 48 | He⁺ + e → He | (6,6,2) | 0.23 | 0.58 |
| 64 | H + H → H₂ | (4,2,2) | 0.00065 | 0.03 |

These are conditional attempts, evaluated in matter.js order. The two triplet types compete in proportion to remaining capacity. A proton pairing attempt takes priority over electron capture when the previous inventory contained neutrons. Likewise two deuterons can join before electron capture. Failure to find a partner on a selected branch consumes the attempt. A leader acts once per sweep, while available leaders can still be selected as partners. The first visited ID is randomized. Earlier decisions within the sweep affect later ones.

    v′ = 0.92 v + 0.13 (0.2 + 0.8 √T) (U − 0.5)
    x′ = (x + v′) mod 8
    Δx = x₂ − x₁ − 8 round((x₂ − x₁)/8)

A 3 × 3 × 3 neighborhood of unit bins is searched for the nearest matching token with squared distance strictly below the table limit, using up to 160 candidate visits per search. A triplet uses two distinct partners close to the same leader. The outcome inherits the first position and mean leader velocity. The model is dissipative. It preserves inventory and charge, and makes no energy or momentum conservation claim. The local turnover may leave unmatched quarks or ions. The neutral fraction is

    f = (H + 2D + 4He + 2H₂) / B.

**Proof.** For any untouched inventory r and reacting inputs I with output o, the table gives c(o) = Σ c(i) over I. Add r to both sides. This proves conservation for one event. Applying that equality successively proves conservation for every finite event chain. Linearity gives conservation of b and q. [Origin.lean](Origin.lean) verifies these identities. Runtime checks separately test each actual merge. A deep audit follows every token to its surviving leader and reconstructs that leader's vector. This also catches discrepancies that would cancel in the global totals.

## Gravity, stellar markers and flux

MESH.md derives the periodic mesh deposition, discrete Fourier inverse, force interpolation, cancellation proof, error bounds tested and resource cost. For grid density ρ, mean μ, and grid spacing one, the solver uses

    δ = ρ / μ − 1       ∇²mesh φ = δ       g = −∇center φ
    σ = √mean(δ²)
    v′ = clip((v + 1.5 Δτ g)/(1 + 0.5 Δτ), −24, 24)
    x′ = (x + Δτ v′) mod n

The last two equations apply independently to each axis, using Float32 positions and velocities and Δτ = 0.0225. Treat the drag term implicitly and the force explicitly in v̇ + 0.5v = 1.5g to obtain the update. The constants are a simplified pressureless matter model. Clipping bounds displacement to 0.54 cell per axis. A clip is recorded once per affected packet-step, including exact equality. There were zero hits in the 22 report files. An earlier trial at a larger step and lower velocity cap hit the limiter extensively and was discarded. This check alone provides no convergence guarantee.

Use the local interpolated density ratio R to label an ordinary packet as stellar with probability f min(0.12, 0.002(R−12)) when f > 0.60 and R > 12. After 12 + floor(22U) further gravity updates it becomes a remnant. A packet retains unit mass throughout. Markers exert no additional force. The distribution of neutral material in the separate thermal sample enters through f only.

Before the drift, count the particles by x,y in a 32² projection. If a bin holds h of N packets, its input to the field is min(255, floor(65536 h/N)). At t = 704 recompute the measurement after the drift for the held state. Between force updates telemetry refers to the last force sample, so it can lag the positions by one drift. The mesh mass diagnostic is |Σρ − N|/N. Spatial entropy is −Σ p log₂p with p = h/N, ignoring zeros. The axis projection loses depth information. Spatial RMS, entropy and pattern energy measure different aspects of clustering.

## Emergence rules

The implementation uses the local Cortex vote, Morton-addressed sibling, fatigue and fade, plus one extra vote modulated by the spatial projection. FIELD.md specifies each term. For each 4 × 4 tile of integer observations xᵢ, let sⱼ denote the sums in four disjoint 2 × 2 quadrants and S their total.

    A = Σᵢ (16xᵢ − S)²
    B = Σᵢ (16xᵢ − 4s_quadrant(i))²
    G = 4 Σⱼ (4sⱼ − S)²
    A = B + G

Within a quadrant the four centered terms 16xᵢ − 4sⱼ sum to zero. Expanding the parent square cancels the cross term and leaves the stated gain. The dashboard uses ΣG / ΣA with a zero denominator mapped to zero. PatternEnergy.lean contains the original integer proof from the STCP kernel. A high ratio means that coarse differences explain much of the variation. It provides no test of cognition.

Let qᵣ be the fraction of packets marked remnant and v the fraction of field sites that just turned. The digital power is p = min(1, 8qᵣ) f (1+v)/2. The encounter count K = floor(16p + U) lies from 0 to 16. This one-way interface is an imposed coupling. Tapes already exist as random inert symbols before the first powered contact. They cannot alter matter. They compete for a fixed amount of storage through local overwrites. See SOUP.md for every instruction, proof of the provenance test, mutation law, occupancy entropy, and prediction tasks. DE-NOVO.md explains selection bias and the separate constant-power experiment.

## Gaussian rendering and hydrogen

This viewer uses Morton indexing, Shannon measurements and a velocity-oriented version of Σ = R S Sᵀ Rᵀ. A positive isotropic width s plus elongation along velocity v gives the following projected covariance, where w is v rotated into the camera frame and projected into the screen plane.

    C = s² (I + β w wᵀ)
    β = min(0.27, 4 / ‖w‖²)    when ‖w‖ > 0
    λparallel = s² [1 + min(4, 0.27 ‖w‖²)]
    λperpendicular = s²

For w = 0 both eigenvalues are s². This is the orthographic image of a positive 3D covariance s²(I + β v vᵀ). The elongation cap is view dependent. For screen offset d define z = dᵀ C⁻¹d. The fragment shader adds a soft halo to the Gaussian with weight 0.94 exp(−z/2) + 0.058 exp(−0.135z) inside z ≤ 16 and zero beyond. Color uses screen blending, with brightness controlled by class, depth, density and zoom. This is a display model. Splat brightness and size have no effect on simulation dynamics. If WebGL 2 is unavailable, a CPU path draws at most 16,000 isotropic sprites from a fixed stride.

For a selected hydrogen leader the inspector reuses that atom's electron ID 32,768 times as samples. The analytic ground-state probability density, in Bohr units x = r/a₀, is proportional to exp(−2x). The spherical shell factor gives the normalized radial law 4x²exp(−2x). See the [University of Virginia hydrogen derivation](https://galileo.phys.virginia.edu/classes/751.mf1i.fall02/HydrogenAtom.htm) and [University of Delaware radial formula](https://www1.udel.edu/pchem/C444/spLectures/04222008a.pdf).

atom.js draws x = −ln(U₁U₂U₃)/2 with independent uniform variates in the ideal sampling model. Each −ln U is exponential with unit rate. The three-fold convolution is y² exp(−y)/2, so changing variables y = 2x gives the radial law above and mean 3/2. A uniform cosine and azimuth supply directions. The three numbered quarks have 720 schematic points apiece inside an enlarged proton. No electron trajectories, gluon dynamics or stationary quantum solution are computed in the thermal sample.

## What the proofs cover

Lean 4.8.0 accepted both files in this transcript. The inventory theorem is by induction on the specified reactions. The three encounter decisions in Origin.lean use native_decide and trust Lean's native reduction. They check specific before/after byte arrays with a second interpreter. They do not prove equivalence of arbitrary JavaScript and Lean programs. The numerical force solver, browser behavior and cross-engine replay have empirical checks. No theorem establishes that physical life or intelligence must emerge.
