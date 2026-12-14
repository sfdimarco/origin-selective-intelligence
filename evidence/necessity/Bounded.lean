import Cover
import Advantages

namespace Bounded
open Witness Force Advantages

-- At least one genuinely different query is solved under both labels.
def paired (q : Nat) (p : Nat × Nat) : Bool :=
  p.1 < 12 && p.2 < 12 && p.1 != p.2 &&
  predicts (code q) p.1 p.2 0 == p.2 &&
  predicts (code q) p.1 p.2 1 == (p.2+1)%12

theorem tested : targets.all (fun q => held.any (paired q)) = true := by
  native_decide

theorem forced_advantage (start : Nat) :
    ∃ n, n+1 ≤ 31986742 ∧ n/16+1 ≤ 1999172 ∧
      let q := raw (walk width start n)
      Good q ∧ restored q < transferCount (code q) ∧
      ∃ p ∈ held, paired q p = true := by
  obtain ⟨n,attempts,ticks,mem,_,_⟩ := Cover.recurrence start 0
  rw [Nat.zero_add] at mem
  let q := raw (walk width start n)
  have pair : held.any (paired q) = true := List.all_eq_true.mp tested q mem
  exact ⟨n,attempts,ticks,good q mem,(erase_lowers q mem).2,List.any_eq_true.mp pair⟩

#print axioms tested
#print axioms forced_advantage
end Bounded
