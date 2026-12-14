namespace Shoal

-- Keep receipts and expenses separate. Cross-add before comparing, so
-- losses are still losses and not truncated to zero at the lottery.
structure Season where
  receipts : Nat
  turns : Nat
  active : Nat

def bill (s : Season) := s.turns + 16 * s.active
def Better (a b : Season) := b.receipts + bill a < a.receipts + bill b
def weight (s : Season) := s.receipts - bill s

-- Programs may make different choices everywhere, not just at the first
-- meeting affected by the record. Both totals include all later payoffs.
theorem fee_threshold (a b s t common extra : Nat) :
    Better ⟨a,s,common + extra⟩ ⟨b,t,common⟩ ↔
      b + s + 16 * extra < a + t := by
  change b + (s + 16 * (common + extra)) < a + (t + 16 * common) ↔ _
  rw [Nat.mul_add, ← Nat.add_assoc s, ← Nat.add_assoc b,
      ← Nat.add_assoc b, ← Nat.add_assoc a,
      Nat.add_right_comm (b+s)]
  exact Nat.add_lt_add_iff_right

theorem same_fee (a b s t common : Nat) :
    Better ⟨a,s,common⟩ ⟨b,t,common⟩ ↔ b + s < a + t := by
  exact fee_threshold a b s t common 0

theorem one_extra (a b s t common : Nat) :
    Better ⟨a,s,common+1⟩ ⟨b,t,common⟩ ↔ b + s + 16 < a + t := by
  exact fee_threshold a b s t common 1

theorem reproduction_limit :
    Better ⟨12,1,1⟩ ⟨0,8,0⟩ ∧
    weight ⟨12,1,1⟩ = 0 ∧ weight ⟨0,8,0⟩ = 0 := by
  unfold Better
  decide

-- Fixed own behavior, same joint hits and turns. Only the partner's
-- choice differs on k occasions, each worth 12 in additional receipts.
theorem rescued_hits (base k : Nat) :
    Better ⟨base + 12 * k,0,1⟩ ⟨base,0,0⟩ ↔ 2 ≤ k := by
  apply (one_extra (base+12*k) base 0 0 0).trans
  change base + 16 < base + 12*k ↔ _
  apply Nat.add_lt_add_iff_left.trans
  constructor
  · intro h
    cases k with
    | zero => contradiction
    | succ n =>
      cases n with
      | zero => contradiction
      | succ m => exact Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le m))
  · intro h
    exact Nat.lt_of_lt_of_le (show 16 < 12 * 2 by decide) (Nat.mul_le_mul_left 12 h)

-- One chooser has exactly three candidates. A predicted preference is
-- separate from what the partner would actually do on a joint catch.
structure Candidate where
  preferred : Bool
  helps : Bool

def pick (a b c : Candidate) :=
  if a.preferred then a else
  if b.preferred then b else
  if c.preferred then c else a

def bit (x : Bool) : Nat := if x then 1 else 0
def helped (a : Candidate) := bit a.helps
def preferred (a : Candidate) := bit a.preferred
def both (a : Candidate) := bit (a.preferred && a.helps)
def sum3 (f : Candidate → Nat) (a b c : Candidate) := f a + f b + f c
def successes (a b c : Candidate) :=
  helped (pick a b c) + helped (pick a c b) +
  helped (pick b a c) + helped (pick b c a) +
  helped (pick c a b) + helped (pick c b a)
def baseline (a b c : Candidate) := 2 * sum3 helped a b c

-- With no preferred partner the algorithm simply takes the first one.
-- With a preferred partner, it takes the earliest preferred partner.
theorem first_or_fallback (a b c : Candidate) :
    (pick a b c).preferred = (a.preferred || b.preferred || c.preferred) ∧
    ((a.preferred || b.preferred || c.preferred) = false → pick a b c = a) := by
  cases a with | mk x _ =>
    cases b with | mk y _ =>
      cases c with | mk z _ =>
        cases x <;> cases y <;> cases z <;> constructor
        all_goals first | rfl | (intro h; first | rfl | contradiction)

-- Over all six orders, the first candidate is uniform among the three.
-- Conditional on any preference being present, the earliest preferred
-- candidate is uniform over those preferred. The identity uses counts.
theorem six_orders (a b c : Candidate) :
    (sum3 preferred a b c = 0 → successes a b c = baseline a b c) ∧
    successes a b c * sum3 preferred a b c = 6 * sum3 both a b c := by
  cases a with | mk x u =>
    cases b with | mk y v =>
      cases c with | mk z w =>
        cases x <;> cases y <;> cases z <;> cases u <;> cases v <;> cases w <;> decide

-- Strict improvement occurs exactly when the actual helping fraction
-- among preferred candidates exceeds that of the full candidate set.
-- If no candidate is preferred both sides of the equivalence are false.
theorem preference_gain (a b c : Candidate) :
    baseline a b c < successes a b c ↔
      sum3 helped a b c * sum3 preferred a b c < 3 * sum3 both a b c := by
  cases a with | mk x u =>
    cases b with | mk y v =>
      cases c with | mk z w =>
        cases x <;> cases y <;> cases z <;> cases u <;> cases v <;> cases w <;> decide

-- Three distinct identities even if two candidates have the same type.
def clear := successes ⟨true,true⟩ ⟨false,false⟩ ⟨false,false⟩
def blank := successes ⟨false,true⟩ ⟨false,false⟩ ⟨false,false⟩
def swapped := successes ⟨false,true⟩ ⟨true,false⟩ ⟨false,false⟩

theorem report_example : clear = 6 ∧ blank = 2 ∧ swapped = 0 := by decide

-- All other credits and expenses cancel. One extra ability costs 16
-- per season. Multiplying through by six keeps expectations integral.
def pays (hits n : Nat) := 12 * blank * n + 16 * 6 < 12 * hits * n

theorem report_value :
    ¬pays clear 1 ∧ 12 * blank * 2 + 16 * 6 = 12 * clear * 2 ∧
    pays clear 3 ∧ ¬pays swapped 3 := by
  unfold pays
  decide

-- One cell in a social ledger. A target's identity survives only if that
-- very individual survives. Genome equality is never used as a proxy.
def transmit : Nat → Nat
  | 1 => 5
  | 2 => 6
  | _ => 0

def handoff (targetAlive newborn enabled : Bool) (record : Nat) : Nat :=
  if targetAlive then
    if newborn then (if enabled then transmit record else 0)
    else record
  else 0

def context (record : Nat) := if record == 0 then 0 else if record % 2 == 1 then 1 else 2

theorem replaced_target (born enabled : Bool) (r : Nat) :
    handoff false born enabled r = 0 := by rfl

theorem survivors (enabled : Bool) (r : Nat) :
    handoff true false enabled r = r := by rfl

theorem disabled_newborn (alive : Bool) (r : Nat) :
    handoff alive true false r = 0 := by cases alive <;> rfl

theorem direct_only (r : Nat) :
    (handoff true true true r ≠ 0 ↔ r = 1 ∨ r = 2) := by
  cases r with
  | zero => decide
  | succ r =>
    cases r with
    | zero => decide
    | succ r =>
      cases r with
      | zero => decide
      | succ r =>
        constructor
        · intro h
          exact False.elim (h rfl)
        · intro h
          cases h with
          | inl h => exact False.elim (Nat.succ_ne_zero _ (Nat.succ.inj h))
          | inr h => exact False.elim (Nat.succ_ne_zero _ (Nat.succ.inj (Nat.succ.inj h)))

theorem meaning_preserved :
    context (handoff true true true 1) = context 1 ∧
    context (handoff true true true 2) = context 2 ∧
    context 3 = context 1 ∧ context 4 = context 2 := by decide

-- No fresh direct observation between these two transfers.
theorem one_hop (r : Nat) :
    handoff true true true (handoff true true true r) = 0 := by
  cases r with
  | zero => rfl
  | succ r =>
    cases r with
    | zero => rfl
    | succ r =>
      cases r <;> rfl

-- Transfer of the direct labels 1 and 2. Ignore both blank and negative
-- records when seeking partners. A swapped report is an intervention.
def recordCandidate (record : Nat) (willHelp : Bool) : Candidate :=
  ⟨context record == 1, willHelp⟩

def reportRank (a b : Nat) :=
  helped (pick (recordCandidate a false) (recordCandidate b true) (recordCandidate 0 false))

theorem ranking_witness :
    reportRank (handoff true true true 2) (handoff true true true 1) = 1 ∧
    reportRank (handoff true true false 2) (handoff true true false 1) = 0 ∧
    reportRank (handoff true true true 1) (handoff true true true 2) = 0 := by decide

#print axioms fee_threshold
#print axioms same_fee
#print axioms one_extra
#print axioms reproduction_limit
#print axioms rescued_hits
#print axioms first_or_fallback
#print axioms six_orders
#print axioms preference_gain
#print axioms report_example
#print axioms report_value
#print axioms replaced_target
#print axioms survivors
#print axioms disabled_newborn
#print axioms direct_only
#print axioms meaning_preserved
#print axioms one_hop
#print axioms ranking_witness

end Shoal
