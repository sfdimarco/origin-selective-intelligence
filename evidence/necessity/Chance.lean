import Lean

namespace OriginChance

-- S(n) = left(n) / total(n) is the probability of no qualifying episode
-- through n blocks. Counts can use different denominators at each n.
structure Survival where
  left : Nat → Nat
  total : Nat → Nat
  positive : ∀ n, 0 < total n
  start : left 0 = total 0

-- A single bound on conditional failure after survival. It allows
-- history-dependent, non-identically distributed trials.
def Envelope (S : Survival) (r d : Nat) : Prop :=
  r < d ∧ ∀ n, S.left (n+1) * S.total n * d ≤ S.left n * S.total (n+1) * r

-- Group finite histories with a common denominator at one transition.
-- The pair stores (mass of extensions avoiding success, all extension mass).
def mass (f : Nat × Nat → Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | x :: xs => f x + mass f xs

theorem combine (r d : Nat) (xs : List (Nat × Nat))
    (bound : ∀ x ∈ xs, x.1 * d ≤ x.2 * r) :
    mass Prod.fst xs * d ≤ mass Prod.snd xs * r := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih =>
    simp only [mass, Nat.add_mul]
    exact Nat.add_le_add (bound x (by simp)) (ih (fun y hy => bound y (by simp [hy])))

theorem geometric (S : Survival) (r d : Nat) (h : Envelope S r d) (n : Nat) :
    S.left n * d^n ≤ S.total n * r^n := by
  induction n with
  | zero => simp [S.start]
  | succ n ih =>
    rw [Nat.pow_succ,Nat.pow_succ]
    apply Nat.le_of_mul_le_mul_left _ (S.positive n)
    calc
      _ = (S.left (n+1) * S.total n * d) * d^n := by ac_rfl
      _ ≤ (S.left n * S.total (n+1) * r) * d^n := Nat.mul_le_mul_right _ (h.2 n)
      _ = (S.left n * d^n) * (S.total (n+1) * r) := by ac_rfl
      _ ≤ (S.total n * r^n) * (S.total (n+1) * r) := Nat.mul_le_mul_right _ ih
      _ = _ := by ac_rfl

-- A weak rational bound is enough to make the limit quantifiers explicit.
theorem powers (r d : Nat) (gap : r < d) (n : Nat) :
    (d+n) * r^n ≤ d * d^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hr : (d+n+1)*r ≤ (d+n)*d := by
      have h := Nat.mul_le_mul_left (d+n) (Nat.succ_le_of_lt gap)
      rw [Nat.mul_succ] at h
      rw [Nat.add_mul,Nat.one_mul]
      omega
    rw [Nat.pow_succ,Nat.pow_succ]
    calc
      _ = ((d+n+1)*r)*r^n := by rw [← Nat.add_assoc]; ac_rfl
      _ ≤ ((d+n)*d)*r^n := Nat.mul_le_mul_right _ hr
      _ = ((d+n)*r^n)*d := by ac_rfl
      _ ≤ (d*d^n)*d := Nat.mul_le_mul_right _ ih
      _ = _ := by ac_rfl

theorem tail (S : Survival) (r d : Nat) (h : Envelope S r d) (n : Nat) :
    S.left n * (d+n) ≤ S.total n * d := by
  have hd : 0 < d := Nat.lt_of_le_of_lt (Nat.zero_le r) h.1
  apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (n := n) hd)
  calc
    _ = (S.left n * d^n)*(d+n) := by ac_rfl
    _ ≤ (S.total n * r^n)*(d+n) := Nat.mul_le_mul_right _ (geometric S r d h n)
    _ = S.total n * ((d+n)*r^n) := by ac_rfl
    _ ≤ S.total n * (d*d^n) := Nat.mul_le_mul_left _ (powers r d h.1 n)
    _ = _ := by ac_rfl

-- For any desired positive reciprocal tolerance 1/m, every n ≥ d*m works.
theorem vanishes (S : Survival) (r d : Nat) (h : Envelope S r d) :
    ∀ m : Nat, 0 < m → ∃ N : Nat, ∀ n ≥ N, S.left n * m < S.total n := by
  intro m _
  refine ⟨d*m, ?_⟩
  intro n hn
  have hd : 0 < d := Nat.lt_of_le_of_lt (Nat.zero_le r) h.1
  by_cases bad : S.total n ≤ S.left n * m
  · have p : S.total n * (d+n) ≤ S.total n * (d*m) := by
      calc
        _ ≤ (S.left n * m)*(d+n) := Nat.mul_le_mul_right _ bad
        _ = (S.left n * (d+n))*m := by ac_rfl
        _ ≤ (S.total n*d)*m := Nat.mul_le_mul_right _ (tail S r d h n)
        _ = _ := by ac_rfl
    have q := Nat.mul_lt_mul_of_pos_left (show d*m < d+n by omega) (S.positive n)
    omega
  · omega

-- Exact limit-zero formulation over rational tails. No measure library needed.
def GoesToZero (S : Survival) : Prop :=
  ∀ m : Nat, 0 < m → ∃ N : Nat, ∀ n ≥ N, S.left n * m < S.total n

def fair : Survival where
  left := fun _ => 1
  total := fun n => 2^n
  positive := fun _ => Nat.pow_pos (by decide)
  start := rfl

theorem fair_coin : GoesToZero fair ∧ ∀ n, 0 < fair.left n := by
  constructor
  · apply vanishes fair 1 2
    constructor
    · decide
    · intro n
      simp [fair,Nat.pow_succ]
  · intro _
    exact Nat.succ_pos 0

-- A genuine decreasing rational tail where every conditional hit chance
-- is positive yet the avoidance probability stays above 1/2.
def dwindling : Survival where
  left := fun n => n+2
  total := fun n => 2*(n+1)
  positive := by intro n; exact Nat.mul_pos (by decide) (Nat.succ_pos n)
  start := rfl

theorem positive_hazard (n : Nat) :
    dwindling.left (n+1) * dwindling.total n + 2 =
      dwindling.left n * dwindling.total (n+1) ∧
    dwindling.left n * dwindling.total (n+1) = 2 * (n+2)^2 ∧
    dwindling.total n < 2*dwindling.left n := by
  simp only [dwindling,Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.add_mul,Nat.mul_add,
    Nat.mul_one,Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm]
  omega

theorem not_enough : ¬ GoesToZero dwindling ∧ ¬ ∃ r d, Envelope dwindling r d := by
  have a : ¬ GoesToZero dwindling := by
    intro h
    obtain ⟨N, hN⟩ := h 2 (by decide)
    have h₁ := hN N (Nat.le_refl N)
    have h₂ := (positive_hazard N).2.2
    omega
  refine ⟨a, ?_⟩
  rintro ⟨r,d,h⟩
  exact a (vanishes dwindling r d h)

-- For a finite set of deterministic seeds, surviving counts are integers.
-- Strict progress in every nonempty block exhausts the set in at most its size.
theorem finite_seeds (alive : Nat → Nat)
    (drop : ∀ n, alive (n+1) ≤ alive n - 1) :
    ∀ n ≥ alive 0, alive n = 0 := by
  have bound (n : Nat) : alive n ≤ alive 0 - n := by
    induction n with
    | zero => omega
    | succ n ih =>
      have := drop n
      omega
  intro n hn
  have := bound n
  omega

-- Constant denominator N for a uniform choice among N deterministic seeds.
-- If the survival bound is below one seed then every seed has hit by n.
theorem deadline (S : Survival) (r d : Nat) (h : Envelope S r d) (n : Nat)
    (cutoff : S.total n * r^n < d^n) : S.left n = 0 := by
  by_cases pos : 0 < S.left n
  · have a := Nat.mul_le_mul_right (d^n) (show 1 ≤ S.left n from pos)
    rw [Nat.one_mul] at a
    have b := geometric S r d h n
    omega
  · omega

-- Hypothetical half-survivor rule, never assumed of the measured sandbox.
theorem half_of_32bit (S : Survival) (h : Envelope S 1 2)
    (seeds : ∀ n, S.total n = 2^32) : S.left 33 = 0 := by
  apply deadline S 1 2 h
  rw [seeds]
  decide

#print axioms combine
#print axioms geometric
#print axioms powers
#print axioms tail
#print axioms vanishes
#print axioms fair_coin
#print axioms positive_hazard
#print axioms not_enough
#print axioms finite_seeds
#print axioms deadline
#print axioms half_of_32bit
end OriginChance
