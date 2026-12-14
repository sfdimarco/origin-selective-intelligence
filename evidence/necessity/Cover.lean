import Force
import Targets

/- A cyclic list certificate on the post-add, pre-mix cursor words.
   List entries are words, ordered by Force.index, not by their value.
   No scoring property is presumed of the selected words. -/
namespace Cover
open Force

-- Walk the sorted list, then close the gap back to the lifted first index.
def chain (span last : Nat) (prev : Nat) : List Nat → Bool
  | [] => decide (prev ≤ last ∧ last ≤ prev + span)
  | q :: qs => decide (prev ≤ index q ∧ index q ≤ prev + span) &&
               chain span last (index q) qs

def gaps (span : Nat) : List Nat → Bool
  | [] => false
  | q :: qs => chain span (index q + M) (index q) qs

def clean (q : Nat) : Bool :=
  decide (q < M ∧ mix q / 8388608 = 0) &&
    decide (∀ i : Fin 12, 5 ≤ mix (back q (i.val+1))/8388608)

theorem index_lt (q : Nat) : index q < M := Nat.mod_lt _ (by decide)

-- Search the first interval that contains the lifted start s. Intervals
-- are open on the left and closed on the right, so y-s is strictly < span.
theorem bracket (span first prev s : Nat) (tail : List Nat)
    (check : chain span (index first + M) prev tail = true)
    (lo : prev < s) (hi : s ≤ index first + M) :
    ∃ q y, (q = first ∨ q ∈ tail) ∧ s ≤ y ∧ y < s+span ∧ y%M = index q := by
  induction tail generalizing prev with
  | nil =>
    have h : prev ≤ index first+M ∧ index first+M ≤ prev+span :=
      of_decide_eq_true check
    exact ⟨first,index first+M,Or.inl rfl,hi,by omega,by
      rw [Nat.add_mod_right,Nat.mod_eq_of_lt (index_lt _)]⟩
  | cons q qs ih =>
    simp only [chain,Bool.and_eq_true,decide_eq_true_eq] at check
    by_cases here : s ≤ index q
    · exact ⟨q,index q,Or.inr (by simp),here,by omega,Nat.mod_eq_of_lt (index_lt _)⟩
    · obtain ⟨r,y,m,low,high,eq⟩ := ih (index q) check.2 (by omega)
      refine ⟨r,y,?_,low,high,eq⟩
      exact m.elim Or.inl (fun member => Or.inr (List.mem_cons.mpr (Or.inr member)))

theorem nearby {span : Nat} {qs : List Nat} (check : gaps span qs = true)
    (start : Nat) :
    ∃ q d, q ∈ qs ∧ d < span ∧ (start+d)%M = index q := by
  cases qs with
  | nil => contradiction
  | cons a tail =>
    let s := if start%M ≤ index a then start%M + M else start%M
    have lt := index_lt a
    have sm := Nat.mod_lt start (by decide : 0 < M)
    have lo : index a < s := by dsimp [s]; split <;> omega
    have hi : s ≤ index a + M := by dsimp [s]; split <;> omega
    have rem : s%M = start%M := by dsimp [s]; split <;> simp
    obtain ⟨q,y,m,low,high,eq⟩ := bracket span a (index a) s tail check lo hi
    refine ⟨q,y-s,List.mem_cons.mpr m,by omega,?_⟩
    rw [← Nat.mod_add_mod, ← rem, Nat.mod_add_mod, Nat.add_sub_of_le low,eq]

theorem valid {q : Nat} (h : clean q = true) :
    q < M ∧ mix q / 8388608 = 0 ∧ width q = 13 ∧
    ∀ d, 1 ≤ d → d ≤ 12 → width (back q d) = 1 := by
  simp only [clean, Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1.1,h.1.2,by simp [width,draws,h.1.2],?_⟩
  intro d lo hi
  have bound := h.2 ⟨d-1,by omega⟩
  change 5 ≤ mix (back q (d-1+1))/8388608 at bound
  rw [show d-1+1=d by omega] at bound
  unfold width draws
  split
  · omega
  · split <;> omega

theorem window {qs : List Nat} {span : Nat} (check : gaps span qs = true)
    (guards : qs.all clean = true) (start t : Nat) :
    ∃ n, n+1 ≤ span ∧ raw (walk width start (t+n)) ∈ qs ∧
      mix (raw (walk width start (t+n))) / 8388608 = 0 ∧
      width (raw (walk width start (t+n))) = 13 := by
  let x := walk width start
  have bounds : Bounded x := by
    intro i
    have jump : 1 ≤ width (raw (x i)) ∧ width (raw (x i)) ≤ 13 := by
      unfold width draws
      split
      · omega
      · split <;> omega
    change x i + 1 ≤ x i + width (raw (x i)) ∧
      x i + width (raw (x i)) ≤ x i + 13
    omega
  obtain ⟨q,d,mem,near,rem⟩ := nearby check (x t)
  obtain ⟨lt,trigger,step,guarded⟩ := valid (List.all_eq_true.mp guards q mem)
  have atGoal : raw (x t+d) = q%M := by
    rw [← (words q).1]
    unfold raw
    rw [Nat.mul_mod C,rem,Nat.mod_eq_of_lt (by decide : C < M)]
  have guard : Guard x (x t+d) := by
    intro i small close
    let r := x t+d-x i
    have eq : raw (x i+r) = q%M := by
      rw [show x i+r=x t+d by dsimp [r]; omega,atGoal]
    change x i + width (raw (x i)) = x i + 1
    rw [← predecessor eq,guarded r (by dsimp [r]; omega) (by dsimp [r]; omega)]
  obtain ⟨n,limit,hit⟩ := forced bounds guard (t:=t) (by omega)
  have landed : raw (walk width start (t+n)) = q := by
    change raw (x (t+n)) = q
    rw [hit,atGoal,Nat.mod_eq_of_lt lt]
  refine ⟨n,by omega,?_⟩
  rw [landed]
  exact ⟨mem,trigger,step⟩

-- Check the circular gap INCLUDING the seam, and every pre-mix word.
-- The one-shorter failure is for this list, not an optimality claim for
-- the encounter bound, which also depends on skips and on omitted words.
theorem max_gap : gaps 31986742 targets = true ∧ gaps 31986741 targets = false := by
  native_decide

theorem guards : targets.length = 184 ∧ targets.all clean = true := by
  native_decide

theorem recurrence (start t : Nat) :
    ∃ n, n+1 ≤ 31986742 ∧ n/16+1 ≤ 1999172 ∧
      raw (walk width start (t+n)) ∈ targets ∧
      mix (raw (walk width start (t+n))) / 8388608 = 0 ∧
      width (raw (walk width start (t+n))) = 13 := by
  obtain ⟨n,steps,rest⟩ := window max_gap.1 guards.2 start t
  exact ⟨n,steps,by omega,rest⟩

-- Instantiating the first window never needs an attempt past the cap.
theorem in_cap (start : Nat) :
    ∃ n, n+1 ≤ 32000000 ∧ n/16+1 ≤ 2000000 ∧
      raw (walk width start n) ∈ targets ∧
      mix (raw (walk width start n)) / 8388608 = 0 ∧
      width (raw (walk width start n)) = 13 := by
  obtain ⟨n,h,k,event⟩ := recurrence start 0
  rw [Nat.zero_add] at event
  exact ⟨n,by omega,by omega,event⟩

#print axioms index_lt
#print axioms bracket
#print axioms nearby
#print axioms valid
#print axioms window
#print axioms max_gap
#print axioms guards
#print axioms recurrence
#print axioms in_cap
end Cover
