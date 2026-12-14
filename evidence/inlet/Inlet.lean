namespace Inlet

abbrev Slot := Fin 32
abbrev Mark := Slot → Bool

-- A turn describes a successful turnover. A survivor is its own parent.
structure Turn where
  child : Mark
  donor : Slot → Slot

def parent (p : Turn) (i : Slot) := if p.child i then p.donor i else i
def copy (p : Turn) (x : Mark) : Mark := fun i => x (parent p i)
def inherited (p : Turn) (r : Mark) : Mark :=
  fun i => if p.child i then r (p.donor i) else r i

-- Forward transmission of the switch and backward tracing of individual
-- ancestry use different recursions. The path is in chronological order.
def readers (r : Mark) : List Turn → Mark
  | [] => r
  | p :: ps => readers (inherited p r) ps

def ancestor : List Turn → Slot → Slot
  | [], i => i
  | p :: ps, i => parent p (ancestor ps i)

theorem parent_rule (p : Turn) (r : Mark) (i : Slot) :
    inherited p r i = r (parent p i) := by
  unfold inherited parent
  cases p.child i <;> rfl

theorem exact_descent (r : Mark) (ps : List Turn) (i : Slot) :
    readers r ps i = r (ancestor ps i) := by
  induction ps generalizing r with
  | nil => rfl
  | cons p ps ih =>
    exact (ih (inherited p r)).trans (parent_rule p r (ancestor ps i))

def single (j : Slot) : Mark := fun i => decide (i = j)

theorem reader_iff (j i : Slot) (ps : List Turn) :
    readers (single j) ps i = true ↔ ancestor ps i = j := by
  rw [exact_descent]
  exact ⟨of_decide_eq_true, decide_eq_true⟩

theorem silent_branch (ps : List Turn) (i : Slot) :
    readers (fun _ => false) ps i = false := exact_descent _ ps i

def bit : Bool → Nat | false => 0 | true => 1
def count (x : Mark) : (n : Nat) → n ≤ 32 → Nat
  | 0, _ => 0
  | n+1, h => count x n (Nat.le_of_succ_le h) + bit (x ⟨n,h⟩)
def total (x : Mark) := count x 32 (Nat.le_refl 32)

theorem count_bound (x : Mark) (n : Nat) (h : n ≤ 32) : count x n h ≤ n := by
  induction n with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    apply Nat.add_le_add (ih (Nat.le_of_succ_le h))
    cases x ⟨n,h⟩
    · exact Nat.zero_le 1
    · exact Nat.le_refl 1

def kept (p : Turn) (x : Mark) : Mark := fun i => if p.child i then false else x i
def born (p : Turn) (x : Mark) : Mark := fun i => if p.child i then x (p.donor i) else false

theorem census (p : Turn) (x : Mark) :
    total (copy p x) = total (kept p x) + total (born p x) := by
  have split (i : Slot) :
      bit (copy p x i) = bit (kept p x i) + bit (born p x i) := by
    unfold copy parent kept born
    cases p.child i
    · rfl
    · exact (Nat.zero_add _).symm
  have aux (n : Nat) (h : n ≤ 32) :
      count (copy p x) n h = count (kept p x) n h + count (born p x) n h := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [count, count, count, ih, split, ← Nat.add_assoc, Nat.add_right_comm (count (kept p x) n _),
          Nat.add_assoc]
  exact aux 32 (Nat.le_refl 32)

def extreme (n : Nat) : Bool → Nat | false => 0 | true => n

theorem homogeneous (x : Mark) (b : Bool) :
    total x = extreme 32 b ↔ ∀ i, x i = b := by
  have last (m n : Nat) (a : Bool) (le : m ≤ n)
      (eq : m + bit a = extreme (n+1) b) : m = extreme n b ∧ a = b := by
    cases b <;> cases a
    · exact ⟨eq,rfl⟩
    · exact False.elim (Nat.succ_ne_zero m eq)
    · change m = n+1 at eq
      rw [eq] at le
      exact False.elim (Nat.not_succ_le_self n le)
    · exact ⟨Nat.succ.inj eq,rfl⟩
  constructor
  · have all (n : Nat) (h : n ≤ 32) (eq : count x n h = extreme n b)
        (i : Slot) (hi : i.val < n) : x i = b := by
      induction n with
      | zero => exact False.elim (Nat.not_lt_zero _ hi)
      | succ n ih =>
        have pair := last _ n (x ⟨n,h⟩) (count_bound x n (Nat.le_of_succ_le h)) eq
        cases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with
        | inl lt => exact ih (Nat.le_of_succ_le h) pair.left lt
        | inr e =>
          have same : i = (⟨n,h⟩ : Slot) := Fin.ext e
          exact (congrArg x same).trans pair.right
    exact fun eq i => all 32 (Nat.le_refl 32) eq i i.isLt
  · intro h
    have all (n : Nat) (hn : n ≤ 32) : count x n hn = extreme n b := by
      induction n with
      | zero => cases b <;> rfl
      | succ n ih =>
        rw [count, ih, h]
        cases b <;> rfl
    exact all 32 (Nat.le_refl 32)

-- None means no population. The zero tally on its own cannot detect this.
abbrev State := Option Mark
def advance : State → Option Turn → State
  | some x, some p => some (copy p x)
  | _, _ => none
def run (s : State) : List (Option Turn) → State
  | [] => s
  | p :: ps => run (advance s p) ps
def tally : State → Nat | none => 0 | some x => total x

theorem extinction (ps : List (Option Turn)) : run none ps = none := by
  induction ps with
  | nil => rfl
  | cons p ps ih => cases p <;> exact ih

theorem absorbing (x : Mark) (ps : List (Option Turn)) (b : Bool)
    (h : total x = extreme 32 b) :
    run (some x) ps = none ∨ tally (run (some x) ps) = extreme 32 b := by
  induction ps generalizing x with
  | nil => exact Or.inr h
  | cons p ps ih =>
    cases p with
    | none => exact Or.inl (extinction ps)
    | some p =>
      apply ih (copy p x)
      exact (homogeneous _ _).mpr (fun i => (homogeneous x b).mp h (parent p i))

theorem loss (x : Mark) (ps : List (Option Turn)) (h : total x = 0) :
    tally (run (some x) ps) = 0 := by
  cases absorbing x ps false h with
  | inl dead => rw [dead]; rfl
  | inr lost => exact lost

theorem fixation (x : Mark) (ps : List (Option Turn)) (h : total x = 32)
    (live : run (some x) ps ≠ none) : tally (run (some x) ps) = 32 :=
  (absorbing x ps true h).resolve_left live

theorem zero_is_ambiguous :
    tally (some (fun _ => false)) = tally none ∧
    (some (fun _ => false) : State) ≠ none := by
  exact ⟨(homogeneous _ false).mpr (fun _ => rfl),fun h => nomatch h⟩

def replaceHalf (j : Slot) : Turn := ⟨fun i => decide (i.val < 16),fun _ => j⟩

theorem one_founder :
    total (single 0) = 1 ∧ total (copy (replaceHalf 0) (single 0)) = 16 ∧
    total (copy (replaceHalf 1) (single 0)) = 0 ∧
    total (copy (replaceHalf 16) (single 16)) = 17 := by decide

def marks (x : Mark) : List Turn → Mark
  | [] => x
  | p :: ps => marks (copy p x) ps

theorem switch_tracks_mark (x r : Mark) (ps : List Turn) (i : Slot)
    (h : ∀ j, r j = x j) : readers r ps i = marks x ps i := by
  induction ps generalizing x r with
  | nil => exact h i
  | cons p _ ih =>
    exact ih _ _ (fun j => (parent_rule p r j).trans (h (parent p j)))

theorem first_bound (p : Turn) (x : Mark) (start : total x = 1) (half : total p.child = 16) :
    total (copy p x) ≤ 17 := by
  have mono (u v : Mark) (h : ∀ i, bit (u i) ≤ bit (v i)) : total u ≤ total v := by
    have aux (n : Nat) (hn : n ≤ 32) : count u n hn ≤ count v n hn := by
      induction n with
      | zero => exact Nat.le_refl 0
      | succ n ih => exact Nat.add_le_add (ih (Nat.le_of_succ_le hn)) (h ⟨n,hn⟩)
    exact aux 32 (Nat.le_refl 32)
  rw [census]
  change _ ≤ 1+16
  rw [← start, ← half]
  apply Nat.add_le_add
  · apply mono
    intro i
    unfold kept
    cases p.child i
    · exact Nat.le_refl _
    · exact Nat.zero_le _
  · apply mono
    intro i
    unfold born
    cases p.child i <;> cases x (p.donor i) <;> decide

-- q is the integer offset. Its two inequalities uniquely specify floor(M*u/D).
def Floor (D value q : Nat) := D*q ≤ value ∧ value < D*(q+1)
def Cut (D M edge c : Nat) := ∀ k, c ≤ k ↔ D*edge ≤ M*k

theorem rank_edge (D M u q r a : Nat) (h : Floor D (M*u) q) :
    a ≤ M*r+q ↔ D*a ≤ M*(D*r+u) := by
  have exchange (n : Nat) : M*(D*n) = D*(M*n) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Nat.mul_succ D n, Nat.mul_succ M n, Nat.mul_add M, Nat.mul_add D, ih, Nat.mul_comm M D]
  rw [Nat.mul_add M, exchange]
  constructor
  · intro le
    apply Nat.le_trans (Nat.mul_le_mul_left D le)
    rw [Nat.mul_add D]
    exact Nat.add_le_add_left h.left _
  · intro le
    apply Nat.le_of_not_gt
    intro gt
    have hi : D*(M*r)+M*u < D*(M*r+q+1) := by
      rw [Nat.add_assoc (M*r), Nat.mul_add D (M*r)]
      exact Nat.add_lt_add_left h.right _
    exact Nat.not_lt_of_le (Nat.le_trans (Nat.mul_le_mul_left D gt) le) hi

theorem grid_window (D M u q r a b lo hi : Nat) (h : Floor D (M*u) q)
    (L : Cut D M a lo) (U : Cut D M b hi) :
    (a ≤ M*r+q ∧ M*r+q < b) ↔ (lo ≤ D*r+u ∧ D*r+u < hi) := by
  have left := (rank_edge D M u q r a h).trans (L _).symm
  have right := (rank_edge D M u q r b h).trans (U _).symm
  constructor
  · intro z
    exact ⟨left.mp z.left, Nat.lt_of_not_ge (fun w => Nat.not_le_of_lt z.right (right.mpr w))⟩
  · intro z
    exact ⟨left.mpr z.left, Nat.lt_of_not_ge (fun w => Nat.not_le_of_lt z.right (right.mp w))⟩

-- A bijection from the integer positions in the winning window to Fin (hi-lo).
theorem window_size (lo w k : Nat) :
    (lo ≤ k ∧ k < lo+w) ↔ ∃ j : Fin w, k = lo+j.val := by
  have gap (a : Nat) (le : lo ≤ a) : ∃ v, a = lo+v := by
    induction le with
    | refl => exact ⟨0,rfl⟩
    | step _ ih =>
      obtain ⟨v,eq⟩ := ih
      exact ⟨v+1, congrArg Nat.succ eq⟩
  constructor
  · intro z
    obtain ⟨v,h⟩ := gap k z.left
    have bound : lo+v < lo+w := by rw [← h]; exact z.right
    exact ⟨⟨v,Nat.add_lt_add_iff_left.mp bound⟩,h⟩
  · intro z
    obtain ⟨j,h⟩ := z
    rw [h]
    exact ⟨Nat.le_add_right _ _,Nat.add_lt_add_left j.isLt lo⟩

theorem unique_position (lo w : Nat) (i j : Fin w) (h : lo+i.val = lo+j.val) : i = j := by
  have cancel (a b : Nat) (eq : lo+a = lo+b) : a ≤ b :=
    Nat.le_of_not_gt (fun lt => Nat.not_lt_of_le (Nat.le_of_eq eq) (Nat.add_lt_add_left lt lo))
  exact Fin.ext (Nat.le_antisymm (cancel _ _ h) (cancel _ _ h.symm))

#print axioms parent_rule
#print axioms exact_descent
#print axioms reader_iff
#print axioms silent_branch
#print axioms count_bound
#print axioms census
#print axioms homogeneous
#print axioms extinction
#print axioms absorbing
#print axioms loss
#print axioms fixation
#print axioms zero_is_ambiguous
#print axioms one_founder
#print axioms switch_tracks_mark
#print axioms first_bound
#print axioms rank_edge
#print axioms grid_window
#print axioms window_size
#print axioms unique_position

end Inlet
