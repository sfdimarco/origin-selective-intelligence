namespace Code

-- Modal pair at census 1024 of the middle arm in runs/14010.json.
-- Provenance is checked against the saved run outside Lean. The theorem
-- below is about the complete, fixed program transcribed here.
def scoutText := "2031bc2ga7be2da708"
def foragerText := "20310b01i0e5ha042031"

def digit (c : Char) : Nat :=
  if c.toNat ≤ '9'.toNat then c.toNat - '0'.toNat else c.toNat - 'a'.toNat + 10

def scout := scoutText.toList.map digit
def forager := foragerText.toList.map digit

theorem full_tables :
    scoutText ++ "/" ++ foragerText = "2031bc2ga7be2da708/20310b01i0e5ha042031" ∧
    scout = [2,0,3,1,11,12,2,16,10,7,11,14,2,13,10,7,0,8] ∧
    forager = [2,0,3,1,0,11,0,1,18,0,14,5,17,10,0,4,2,0,3,1] := by
  decide

def bit (x : Bool) : Nat := if x then 1 else 0

-- Each transition returns its output bit and next row in that order.
def edge (table : List Nat) (row : Nat) (x : Bool) : Bool × Nat :=
  let v := table.getD (2*row + bit x) 0
  (v % 2 == 1, v / 2)

-- In either of the two reachable rows, both partners output their old
-- register and overwrite it with the complement of their current input.
theorem scout_rule (q x : Bool) : edge scout (bit q) x = (q, bit (!x)) := by
  cases q <;> cases x <;> decide

theorem forager_rule (q x : Bool) : edge forager (bit q) x = (q, bit (!x)) := by
  cases q <;> cases x <;> decide

-- The scout's outgoing bit is read by its partner on this same tick.
def advance (s : Nat × Nat) (x : Bool) : Nat × Nat :=
  let a := edge scout s.1 x
  let b := edge forager s.2 a.1
  (a.2, b.2)

def state (xs : Nat → Bool) : Nat → Nat × Nat
  | 0 => (0,0)
  | t+1 => advance (state xs t) (xs t)

def message (xs : Nat → Bool) (t : Nat) : Bool :=
  (edge scout (state xs t).1 (xs t)).1

def choice (xs : Nat → Bool) (t : Nat) : Bool :=
  (edge forager (state xs t).2 (message xs t)).1

private theorem update (u v x : Bool) :
    advance (bit u, bit v) x = (bit (!x), bit (!u)) := by
  unfold advance
  rw [scout_rule]
  change (bit (!x), (edge forager (bit v) u).2) = (bit (!x), bit (!u))
  rw [forager_rule]

-- Exactly four of the 9 × 10 installed row pairs can be reached.
theorem confined (xs : Nat → Bool) (t : Nat) :
    ∃ u v : Bool, state xs t = (bit u, bit v) := by
  induction t with
  | zero => exact ⟨false, false, rfl⟩
  | succ t ih =>
    obtain ⟨u,v,h⟩ := ih
    exact ⟨!(xs t), !u, (congrArg (fun p => advance p (xs t)) h).trans (update u v _)⟩

theorem all_four (u v : Bool) :
    ∃ xs : Nat → Bool, state xs 2 = (bit u, bit v) := by
  refine ⟨fun t => if t == 0 then v else !u, ?_⟩
  cases u <;> cases v <;> decide

theorem scout_delay (xs : Nat → Bool) (t : Nat) : message xs (t+1) = !(xs t) := by
  obtain ⟨u,v,h⟩ := confined xs t
  unfold message
  rw [state, h, update, scout_rule]

theorem forager_delay (xs : Nat → Bool) (t : Nat) :
    choice xs (t+1) = !(message xs t) := by
  obtain ⟨u,v,h⟩ := confined xs t
  unfold choice message
  rw [state, h, update, forager_rule, scout_rule u]

-- After the two-tick warm-up the outlet recovers the inlet exactly,
-- on every stream. Winning a unit against competitors is a separate issue.
theorem perfect_two (xs : Nat → Bool) (t : Nat) : choice xs (t+2) = xs t := by
  change choice xs ((t+1)+1) = xs t
  rw [forager_delay, scout_delay]
  cases xs t <;> rfl

#print axioms full_tables
#print axioms scout_rule
#print axioms forager_rule
#print axioms confined
#print axioms all_four
#print axioms scout_delay
#print axioms forager_delay
#print axioms perfect_two

end Code
