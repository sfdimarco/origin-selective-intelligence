import Force
import Witness

/- The event is defined on the raw draw of an attempt. It is false
   unless the draw actually triggers a whole-site replacement.
   All behavioral predicates rerun a detached test on the written symbols. -/
namespace Inevitable

def Recall (a : Array Nat) : Prop :=
  ∀ x z : Fin 12,
    let next := (Witness.encounter a (Witness.cue x.val)).tape.extract 0 12
    Witness.query next z.val 11 = x.val

-- A held-apart rule-transfer probe teaches 0 ↦ 1 and asks for 1 ↦ 2.
def OffsetOne (a : Array Nat) : Nat :=
  let next := (Witness.encounter a (Witness.cue 0 1)).tape.extract 0 12
  Witness.query next 1 0

def Event (q : Nat) : Prop :=
  Force.mix q = 683820 ∧ Force.mix q / 8388608 = 0 ∧ Force.width q = 13 ∧
  Force.tape q = Witness.decode Witness.observed ∧
  Force.tape q ≠ Witness.decode Witness.live ∧
  Recall (Force.tape q) ∧ OffsetOne (Force.tape q) ≠ 2

-- For each start word and every later window of consecutive attempts,
-- the very same written tape can recall in all 144 symbol pairs.
-- The bound is for the continued schedule, not the shipped tick cap.
theorem forced_recall (start t : Nat) :
    ∃ n, n+1 ≤ 4294967296 ∧ n/16+1 ≤ 268435456 ∧
      Event (Force.raw (Force.walk Force.width start (t+n))) := by
  obtain ⟨n,attempts,ticks,word,generated⟩ := Force.witness start t
  let q := Force.raw (Force.walk Force.width start (t+n))
  have code : Force.tape q = Witness.decode Witness.observed := by
    exact generated.trans (by decide)
  have width : Force.width q = 13 := by
    change Force.draws (Force.mix (Force.raw (Force.walk Force.width start (t+n)))) = 13
    rw [word]
    decide
  refine ⟨n,attempts,ticks,word,?_,width,code,?_,?_,?_⟩
  · rw [word]
  · rw [code]; decide
  · rw [code]; exact Witness.observed_recall
  · rw [code]
    have answer : OffsetOne (Witness.decode Witness.observed) = 1 :=
      Witness.observed_identity 0 1 1
    rw [answer]
    decide

#print axioms forced_recall
end Inevitable
