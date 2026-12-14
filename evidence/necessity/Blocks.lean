import Chance

/- A different probability model with fresh uniform 32-bit words. We count
   explicit subsets of favorable words and prove a conditional survival
   theorem. This does not assert that a simulator run realizes a certificate. -/
namespace OriginBlocks
open OriginChance

-- Inject k into 32-bit words of residue r. Division recovers the index.
theorem representatives (m r k : Nat) (hm : m = 11 ∨ m = 12)
    (hr : r < m) (hk : k < 2^28) :
    m*k+r < 2^32 ∧ (m*k+r)%m = r ∧ (m*k+r)/m = k := by
  rcases hm with rfl | rfl <;> omega

-- Every requested change is selectable by a residue of the second draw.
theorem substitution (x y : Nat) (hx : x < 12) (hy : y < 12) (diff : x ≠ y) :
    ∃ r, r < 11 ∧ (x + 1 + r)%12 = y := by
  exact ⟨(y+11-x)%12, by omega, by omega⟩

-- Prescribe the low twelve bits and enumerate a subset of the possible
-- higher bits. The quotient identity proves injectivity in k for fixed base.
def word (lo base k : Nat) := lo + 4096 * (2048 * base + k)

theorem reset_words (lo k : Nat) (hl : lo < 4096) (hk : k < 2^11) :
    word lo 0 k < 2^32 ∧ word lo 0 k % 4096 = lo ∧
    word lo 0 k / 8388608 = 0 ∧ word lo 0 k / 4096 = k := by
  unfold word
  omega

theorem mutation_words (lo k : Nat) (hl : lo < 4096) (hk : k < 2^13) :
    word lo 1 k < 2^32 ∧ word lo 1 k % 4096 = lo ∧
    1 ≤ word lo 1 k / 8388608 ∧ word lo 1 k / 8388608 ≤ 4 ∧
    word lo 1 k / 4096 = 2048 + k := by
  unfold word
  omega

-- Use only 256 of the 507 quiet high-bit patterns.
theorem quiet_words (lo k : Nat) (hl : lo < 4096) (hk : k < 2^19) :
    word lo 5 k < 2^32 ∧ word lo 5 k % 4096 = lo ∧
    5 ≤ word lo 5 k / 8388608 ∧ word lo 5 k / 4096 = 10240 + k := by
  unfold word
  omega

-- Each equation reads (favorable subset size) * 2^cost = all tuples.
theorem counts :
    2^11 * (2^28)^12 * 2^69 = (2^32)^13 ∧
    2^13 * (2^28)^2 * 2^27 = (2^32)^3 ∧
    2^19 * 2^13 = 2^32 := by decide

-- Eight consecutive opportunities at the same source. Only the evolution
-- before the first payment matters. The initial balance can be any Nat.
theorem paid (fuel credit : Nat → Nat)
    (input : ∀ i < 8, 8 ≤ credit i)
    (unpaid : ∀ i < 8, min (fuel i + credit i) 255 < 64 →
      fuel (i+1) = min (fuel i + credit i) 255) :
    ∃ i, i < 8 ∧ 64 ≤ min (fuel i + credit i) 255 := by
  apply Classical.byContradiction
  intro bad
  have dry (i : Nat) (hi : i < 8) : min (fuel i + credit i) 255 < 64 :=
    Nat.not_le.mp (fun pay => bad ⟨i,hi,pay⟩)
  have grow (n : Nat) (hn : n ≤ 7) : 8*n ≤ fuel n := by
    induction n with
    | zero => omega
    | succ n ih =>
      have small := dry n (by omega)
      have e := unpaid n (by omega) small
      have enough := input n (by omega)
      have old := ih (by omega)
      omega
  have a := dry 7 (by decide)
  have b := grow 7 (by decide)
  have c := input 7 (by decide)
  omega

def cost (r m q : Nat) := 69*r + 27*m + 13*q
def D : Nat := 2^781

theorem budget (r m q : Nat) (hr : r ≤ 4) (hm : m ≤ 11) (hq : q ≤ 16) :
    r + m + q ≤ 31 ∧ r + m + q < 2*16 ∧ cost r m q ≤ 781 := by
  unfold cost
  omega

theorem worst_case :
    cost 4 11 16 = 781 ∧
    (2^11 * (2^28)^12)^4 * (2^13 * (2^28)^2)^11 * (2^19)^16 * D =
      (2^32)^(13*4+3*11+16) := by decide

-- A gate lists all possible word tuples, the size of our favorable subset
-- and the number of bits charged. Only these three choices are permitted.
inductive Gate : Nat → Nat → Nat → Prop where
  | reset : Gate ((2^32)^13) (2^11 * (2^28)^12) 69
  | mutation : Gate ((2^32)^3) (2^13 * (2^28)^2) 27
  | quiet : Gate (2^32) (2^19) 13

theorem gate_count {all kept c : Nat} (g : Gate all kept c) :
    kept * 2^c = all := by
  cases g with
  | reset => exact counts.1
  | mutation => exact counts.2.1
  | quiet => exact counts.2.2

/- Certify a lower bound on success by nested favorable choices. The two
   masses have the same denominator, e.g. pad every branch with unused draws.
   'choose' retains the favorable subset of a gate, with weight m per tuple.
   'split' allows continuations to depend on prior outcomes.
   'slack' permits some branches to finish early. -/
inductive Route : Nat → Nat → Nat → Prop where
  | done (w : Nat) : Route w w 0
  | choose {all kept m hits b c : Nat} (gate : Gate all kept c)
      (next : Route (kept*m) hits b) : Route (all*m) hits (c+b)
  | split {u v a b c : Nat} (lhs : Route u a c) (rhs : Route v b c) :
      Route (u+v) (a+b) c
  | slack {w hits b c : Nat} (proof : Route w hits b) (room : b ≤ c) : Route w hits c

theorem route_bound {w hits b : Nat} (h : Route w hits b) : w ≤ hits * 2^b := by
  induction h with
  | done => simp
  | @choose all kept m hits b c gate _ ih =>
    calc
      all*m = kept*m*2^c := by rw [← gate_count gate]; ac_rfl
      _ ≤ (hits*2^b)*2^c := Nat.mul_le_mul_right _ ih
      _ = _ := by rw [Nat.pow_add]; ac_rfl
  | split _ _ ih1 ih2 =>
    rw [Nat.add_mul]
    exact Nat.add_le_add ih1 ih2
  | slack _ room ih =>
    exact Nat.le_trans ih (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) room))

-- A script validation would have to supply this premise on every block.
-- Scale both the prior and next surviving mass to the common denominator
-- S.total n * S.total (n+1). Any additional hits only improve the bound.
def Certified (S : Survival) : Prop :=
  ∀ n, ∃ hits,
    Route (S.left n * S.total (n+1)) hits 781 ∧
    S.left (n+1) * S.total n + hits ≤ S.left n * S.total (n+1)

theorem envelope (S : Survival) (h : Certified S) : Envelope S (D-1) D := by
  refine ⟨by decide, ?_⟩
  intro n
  obtain ⟨hits,route,inside⟩ := h n
  have bound : S.left n * S.total (n+1) ≤ hits * D := route_bound route
  apply (Nat.add_le_add_iff_right (n := S.left n * S.total (n+1))).mp
  calc
    _ ≤ S.left (n+1) * S.total n * D + hits * D := Nat.add_le_add_left bound _
    _ = (S.left (n+1) * S.total n + hits) * D := (Nat.add_mul _ _ _).symm
    _ ≤ S.left n * S.total (n+1) * D := Nat.mul_le_mul_right _ inside
    _ = _ := by rw [← Nat.mul_succ, show (D-1).succ = D by decide]

theorem conditional (S : Survival) (h : Certified S) :
    (∀ n, S.left n * D^n ≤ S.total n * (D-1)^n) ∧ GoesToZero S := by
  have e := envelope S h
  exact ⟨geometric S _ _ e, vanishes S _ _ e⟩

#print axioms representatives
#print axioms substitution
#print axioms reset_words
#print axioms mutation_words
#print axioms quiet_words
#print axioms counts
#print axioms paid
#print axioms budget
#print axioms worst_case
#print axioms gate_count
#print axioms route_bound
#print axioms envelope
#print axioms conditional

end OriginBlocks
