namespace Harvest

-- One patch on a ring, no fresh deposits or competitors. Gap is the
-- patch's position minus the animal's position, reduced modulo 32.
structure Patch where
  gap : Nat
  stock : Nat

def start : Patch := ⟨0, 28⟩
def wind (phase : Nat) : Bool := decide (phase % 4 < 2)

inductive Move where
  | left | stay | right

def gapAfter (p : Patch) (a : Move) (d : Bool) : Nat :=
  let drift := p.gap + (if d then 1 else 31)
  match a with
  | .left => (drift + 1) % 32
  | .stay => drift % 32
  | .right => (drift + 31) % 32

def meal (p : Patch) (a : Move) (d : Bool) : Nat :=
  if p.stock == 0 then 0 else if gapAfter p a d == 0 then 1 else 0

-- Natural subtraction saturates at zero. One pellet erodes after feeding.
def advance (p : Patch) (a : Move) (d : Bool) : Patch :=
  ⟨gapAfter p a d, p.stock - meal p a d - 1⟩

-- A deliberately generous upper bound. The state can store arbitrary
-- history, the agent sees the full patch, and the sign is revealed after
-- each commitment. The initial state must be the same for all phases.
structure Agent (S : Type) where
  act : S → Patch → Move
  update : S → Patch → Bool → S

variable {S : Type}

def run (m : Agent S) : Nat → Nat → S → Patch → Nat
  | 0, _, _, _ => 0
  | n+1, t, s, p =>
    let a := m.act s p
    let d := wind t
    meal p a d + run m n (t+1) (m.update s p d) (advance p a d)

def trial (m : Agent S) (s : S) (phase : Nat) := run m 12 phase s start
def pooled (f : Nat → Nat) := (f 0 + f 1) + (f 2 + f 3)

private theorem one_meal (p : Patch) (a : Move) (d : Bool) : meal p a d ≤ 1 := by
  unfold meal
  cases (p.stock == 0) <;> cases (gapAfter p a d == 0) <;> decide

theorem remaining_cap (m : Agent S) (n t : Nat) (s : S) (p : Patch) :
    run m n t s p ≤ n := by
  induction n generalizing t s p with
  | zero => exact Nat.le_refl 0
  | succ n ih =>
    exact Nat.le_trans
      (Nat.add_le_add (one_meal p (m.act s p) (wind t)) (ih _ _ _))
      (Nat.le_of_eq (Nat.add_comm 1 n))

-- All four phases require the same first move. For the second move
-- there are at most two histories, indexed by the first sign.
def first (a : Move) (t : Nat) := meal start a (wind t)
def second (a : Move) (reply : Bool → Move) (t : Nat) :=
  meal (advance start a (wind t)) (reply (wind t)) (wind (t+1))

theorem first_cap (a : Move) : pooled (first a) ≤ 2 := by
  cases a <;> decide

theorem second_cap (a : Move) (reply : Bool → Move) : pooled (second a reply) ≤ 2 := by
  change (meal (advance start a true) (reply true) true +
          meal (advance start a true) (reply true) false) +
         (meal (advance start a false) (reply false) false +
          meal (advance start a false) (reply false) true) ≤ 2
  generalize reply true = x
  generalize reply false = y
  cases a <;> cases x <;> cases y <;> decide

private theorem shuffle (a b c d : Nat) :
    (a + b) + (c + d) = (a + c) + (b + d) := by
  rw [Nat.add_assoc, Nat.add_left_comm b c, ← Nat.add_assoc]

private theorem pool_add (f g : Nat → Nat) :
    pooled (fun t => f t + g t) = pooled f + pooled g := by
  unfold pooled
  rw [shuffle (f 0), shuffle (f 2), shuffle (f 0 + f 1)]

private theorem pool_le {f g : Nat → Nat} (h : ∀ t, f t ≤ g t) : pooled f ≤ pooled g :=
  Nat.add_le_add (Nat.add_le_add (h 0) (h 1)) (Nat.add_le_add (h 2) (h 3))

theorem meal_cap (m : Agent S) (s : S) : pooled (trial m s) ≤ 44 := by
  let a := m.act s start
  let reply := fun d => m.act (m.update s start d) (advance start a d)
  have bound : ∀ t, trial m s t ≤ first a t + (second a reply t + 10) := by
    intro t
    exact Nat.add_le_add (Nat.le_refl (first a t))
      (Nat.add_le_add (Nat.le_refl (second a reply t)) (remaining_cap m 10 _ _ _))
  have h := pool_le (f := trial m s)
    (g := fun t => first a t + (second a reply t + 10)) bound
  rw [pool_add (first a) (fun t => second a reply t + 10),
      pool_add (second a reply) (fun _ => 10)] at h
  exact Nat.le_trans h
    (Nat.add_le_add (first_cap a) (Nat.add_le_add (second_cap a reply) (Nat.le_refl 40)))

-- Both controllers read just the local cue, ignore sign feedback
-- and begin in state 0. The same decoder runs both programs.
def sensor (p : Patch) : Nat :=
  if p.stock == 0 then 0 else if p.gap == 0 then 2 else
  if p.gap == 31 then 1 else if p.gap == 1 then 3 else 0

def word (digits : List Nat) (s : Nat) (p : Patch) := digits.getD (4*s + sensor p) 0

def controller (digits : List Nat) : Agent Nat where
  act s p := match word digits s p % 3 with
    | 0 => .left
    | 1 => .stay
    | _ => .right
  update s p _ := word digits s p / 3

-- Constructed witness 0050006080900020.
def gene : List Nat := [0,0,5,0, 0,0,6,0, 8,0,9,0, 0,0,2,0]
def witness := controller gene

theorem witness_phases :
    trial witness 0 0 = 11 ∧ trial witness 0 1 = 12 ∧
    trial witness 0 2 = 10 ∧ trial witness 0 3 = 11 := by
  decide

-- Only the pooled meal count for these four starts is optimized.
-- Costs, competition, environmental changes and evolution are outside it.
theorem optimal (m : Agent S) (s : S) :
    pooled (trial witness 0) = 44 ∧ pooled (trial m s) ≤ pooled (trial witness 0) := by
  obtain ⟨h0, h1, h2, h3⟩ := witness_phases
  have exactTotal : pooled (trial witness 0) = 44 := by
    unfold pooled
    rw [h0, h1, h2, h3]
  rw [exactTotal]
  exact ⟨rfl, meal_cap m s⟩

-- The final modal program in runs/12001.json, arm p1024_3, is
-- 296b36ba2a56370a (a = 10, b = 11). The source of the digits is
-- empirical. The following statements prove what these digits do.
def gene12001 : List Nat := [2,9,6,11, 3,6,11,10, 2,10,5,6, 3,7,0,10]
def evolved := controller gene12001

theorem evolved_phases :
    trial evolved 0 0 = 10 ∧ trial evolved 0 1 = 11 ∧
    trial evolved 0 2 = 11 ∧ trial evolved 0 3 = 12 := by
  decide

theorem evolved_optimal (m : Agent S) (s : S) :
    pooled (trial evolved 0) = 44 ∧ pooled (trial m s) ≤ pooled (trial evolved 0) := by
  obtain ⟨h0, h1, h2, h3⟩ := evolved_phases
  have exactTotal : pooled (trial evolved 0) = 44 := by
    unfold pooled
    rw [h0, h1, h2, h3]
  rw [exactTotal]
  exact ⟨rfl, meal_cap m s⟩

#print axioms remaining_cap
#print axioms first_cap
#print axioms second_cap
#print axioms meal_cap
#print axioms witness_phases
#print axioms optimal
#print axioms evolved_phases
#print axioms evolved_optimal

end Harvest
