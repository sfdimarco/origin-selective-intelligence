import Lean

/- One tick is a total deterministic map on the FULL future-determining
   state. A finite state cover is an explicit assumption, not a hash. -/
namespace Reach
variable {S : Type} (f : S → S) (P : S → Prop)

def orbit (x : S) : Nat → S
  | 0 => x
  | n+1 => f (orbit x n)

theorem resume (x : S) (i d : Nat) :
    orbit f x (i+d) = orbit f (orbit f x i) d := by
  induction d with
  | zero => rfl
  | succ d ih => exact congrArg f ih

def Clear (x : S) (t : Nat) := ∀ u, u < t → ¬ P (orbit f x u)
def First (x : S) (t : Nat) := P (orbit f x t) ∧ Clear f P x t
def Hit (x : S) := ∃ t, P (orbit f x t)
def Trap (x : S) (i j : Nat) :=
  i < j ∧ orbit f x i = orbit f x j ∧ Clear f P x j

theorem trap_blocks {x : S} {i j : Nat} (w : Trap f P x i j) : ¬ Hit f P x := by
  obtain ⟨ij,loopEq,clear⟩ := w
  rintro ⟨t,ht⟩
  induction t using Nat.strongInductionOn with
  | ind t ih =>
    by_cases done : t < j
    · exact clear t done ht
    · apply ih (i+(t-j)) (by omega)
      rwa [resume, loopEq, ← resume, Nat.add_sub_of_le (by omega : j ≤ t)]

-- An arbitrary cap alone implies nothing about an uncapped continuation.
-- When the cap is a fixed point, one last transition suffices for a lasso.
theorem frozen {x : S} {T : Nat} (stop : f (orbit f x T) = orbit f x T) :
    Hit f P x ↔ ∃ t, t ≤ T ∧ P (orbit f x t) := by
  constructor
  · intro hit
    apply Classical.byContradiction
    intro fail
    have h : Trap f P x T (T+1) :=
      ⟨Nat.lt_succ_self T,stop.symm,fun t ht p => fail ⟨t,by omega,p⟩⟩
    exact trap_blocks f P h hit
  · rintro ⟨t,_,p⟩
    exact ⟨t,p⟩

-- Pigeonhole by deleting the label at index 0. Replace the largest
-- remaining label with that deleted label when shrinking the codomain.
theorem collision (N : Nat) (a : Nat → Nat) (bound : ∀ t, t ≤ N → a t < N) :
    ∃ i j, i < j ∧ j ≤ N ∧ a i = a j := by
  induction N generalizing a with
  | zero => have := bound 0 (by decide); omega
  | succ n ih =>
    by_cases first : ∃ j, 0 < j ∧ j ≤ n+1 ∧ a 0 = a j
    · exact ⟨0,first⟩
    let b (t : Nat) := if a (t+1) = n then a 0 else a (t+1)
    have fresh (t : Nat) (h : t ≤ n) : a 0 ≠ a (t+1) :=
      fun eq => first ⟨t+1, by omega, by omega, eq⟩
    have rangeB (t : Nat) (h : t ≤ n) : b t < n := by
      have := fresh t h
      have := bound 0 (by omega)
      have := bound (t+1) (by omega)
      dsimp [b]
      split <;> omega
    obtain ⟨i,j,ij,jn,eq⟩ := ih b rangeB
    refine ⟨i+1,j+1,by omega,by omega,?_⟩
    have := fresh i (by omega)
    have := fresh j jn
    dsimp [b] at eq
    split at eq <;> split at eq <;> omega

theorem earliest {x : S} {t : Nat} (hits : P (orbit f x t)) :
    ∃ d, d ≤ t ∧ First f P x d := by
  induction t using Nat.strongInductionOn with
  | ind t ih =>
    by_cases sooner : ∃ u, u < t ∧ P (orbit f x u)
    · obtain ⟨u,ut,hu⟩ := sooner
      obtain ⟨d,du,first⟩ := ih u ut hu
      exact ⟨d,by omega,first⟩
    · exact ⟨t,Nat.le_refl t,hits,fun u ut hu => sooner ⟨u,ut,hu⟩⟩

theorem first_unique {x : S} {i j : Nat}
    (a : First f P x i) (b : First f P x j) : i = j := by
  have h : ¬ i < j := fun ij => b.2 i ij a.1
  have k : ¬ j < i := fun ji => a.2 j ji b.1
  omega

theorem distance_step {x : S} {d : Nat} (h : First f P x (d+1)) :
    First f P (f x) d := by
  have next (t : Nat) : orbit f (f x) t = orbit f x (t+1) := by
    rw [Nat.add_comm, resume]; rfl
  constructor
  · rw [next]; exact h.1
  · intro i id
    rw [next]
    exact h.2 (i+1) (by omega)

structure Cover (S : Type) (N : Nat) where
  key : S → Nat
  bounded : ∀ s, key s < N
  unique : ∀ x y, key x = key y → x = y

variable {N : Nat} (initial : S → Prop)

def Inevitable := ∀ x, initial x → Hit f P x
def BadLoop (limit : Nat) := ∃ x i j, initial x ∧ j ≤ limit ∧ Trap f P x i j

theorem cycle_test (finite : Cover S N) :
    Inevitable f P initial ↔ ¬ BadLoop f P initial N := by
  constructor
  · rintro hit ⟨x,i,j,start,_,h⟩
    exact trap_blocks f P h (hit x start)
  · intro noLoop x start
    apply Classical.byContradiction
    intro miss
    obtain ⟨i,j,ij,jn,e⟩ := collision N (fun t => finite.key (orbit f x t))
      (fun t _ => finite.bounded _)
    exact noLoop ⟨x,i,j,start,jn,ij,finite.unique _ _ e,fun u _ p => miss ⟨u,p⟩⟩

theorem bounded_distance (finite : Cover S N) :
    Inevitable f P initial ↔ ∀ x, initial x → ∃ d, d < N ∧ First f P x d := by
  constructor
  · intro allHit x start
    obtain ⟨t,ht⟩ := allHit x start
    obtain ⟨d,_,h⟩ := earliest f P ht
    refine ⟨d,?_,h⟩
    apply Classical.byContradiction
    intro late
    obtain ⟨i,j,ij,jn,e⟩ := collision N (fun u => finite.key (orbit f x u))
      (fun _ _ => finite.bounded _)
    have trap : Trap f P x i j :=
      ⟨ij,finite.unique _ _ e,fun u uj => h.2 u (by omega)⟩
    exact trap_blocks f P trap ⟨t,ht⟩
  · intro allFirst x start
    obtain ⟨d,_,h⟩ := allFirst x start
    exact ⟨d,h.1⟩

-- A certificate can use a coarse upper bound instead of the exact distance.
-- It may live on an invariant subset that includes all admitted states.
theorem decreasing (keep : S → Prop) (rank : S → Nat)
    (admit : ∀ x, initial x → keep x)
    (drop : ∀ x, keep x → ¬ P x → keep (f x) ∧ rank (f x) < rank x) :
    Inevitable f P initial := by
  have progress (r : Nat) (x : S) (safe : keep x) (atRank : rank x = r) : Hit f P x := by
    induction r using Nat.strongInductionOn generalizing x with
    | ind r ih =>
      by_cases yes : P x
      · exact ⟨0,yes⟩
      obtain ⟨closed,lt⟩ := drop x safe yes
      obtain ⟨t,h⟩ := ih (rank (f x)) (by omega) (f x) closed rfl
      exact ⟨1+t, by rw [resume]; exact h⟩
  exact fun x h => progress (rank x) x (admit x h) rfl

#print axioms resume
#print axioms trap_blocks
#print axioms frozen
#print axioms collision
#print axioms earliest
#print axioms first_unique
#print axioms distance_step
#print axioms cycle_test
#print axioms bounded_distance
#print axioms decreasing
end Reach

/- A constructed two-site countermodel. It has its own power, mutation and
   contact schedule, not a claim about the native seeded Origin scheduler.
   The only programs are 531080000000 and 531080000001. Their five-op
   motif writes the same slot, advances both heads and jumps back.
   Source slots 0..11 have tags 0..11. Recipient tags start at 12..23. -/
namespace PairWorld
open Reach
def symbol (b : Bool) (i : Nat) : Nat :=
  match i with
  | 0 => 5 | 1 => 3 | 2 => 1 | 4 => 8 | 11 => b.toNat | _ => 0

def out (b : Bool) (cue : Nat → Nat) (slot : Nat) : Nat → Nat × Nat
  | 0 => (cue slot,12+slot)
  | n+1 => if n%12 = slot then (symbol b slot,slot) else out b cue slot n

theorem overwritten (b : Bool) (cue : Nat → Nat) (slot n : Nat)
    (valid : slot < 12) (enough : slot < n) :
    out b cue slot n = (symbol b slot,slot) := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [out]
    split
    · rfl
    · rename_i neq
      have : n ≠ slot := fun e => neq (by rw [e,Nat.mod_eq_of_lt valid])
      exact ih (by omega)

-- Write at instruction indices 0,5,...,140 (using 0-based numbering).
def writes := (144+4)/5
theorem exact_transfer (b : Bool) (cue : Nat → Nat) (i : Nat) (hi : i < 12) :
    out b cue i writes = (symbol b i,i) :=
  overwritten b cue i writes hi (by unfold writes; omega)

def answer (b : Bool) (cue : Nat → Nat) := (out b cue 11 writes).1
theorem constant (b : Bool) (cue : Nat → Nat) : answer b cue = b.toNat := by
  unfold answer
  rw [exact_transfer b cue 11 (by decide)]
  rfl

structure World where
  phase : Nat
  left : Bool
  right : Bool
  bank : Nat
  deriving DecidableEq
def seed : World := ⟨0,false,false,0⟩
def paid (x : World) := min 255 (x.bank+64)
theorem funded (x : World) : 64 ≤ paid x := by
  unfold paid
  omega

def step (x : World) : World :=
  let forward := x.phase == 0 || x.phase == 3
  let src := if forward then x.left else x.right
  let dst := if forward then x.right else x.left
  let bit := answer src (symbol dst) == 1
  let child := if x.phase%2 = 0 then !bit else bit
  ⟨(x.phase+1)%4, if forward then src else child, if forward then child else src,
    paid x - 64⟩

def Responsive (x : World) :=
  ∃ (left : Bool) (u v : Nat → Nat),
    answer (if left then x.left else x.right) u ≠ answer (if left then x.left else x.right) v

theorem silent (x : World) : ¬ Responsive x := by
  rintro ⟨site,u,v,h⟩
  exact h (by rw [constant,constant])

theorem one_round :
    orbit step seed 1 = ⟨1,false,true,0⟩ ∧
    orbit step seed 2 = ⟨2,true,true,0⟩ ∧
    orbit step seed 3 = ⟨3,false,true,0⟩ ∧
    orbit step seed 4 = seed := by decide

theorem round_repeats (n : Nat) :
    orbit step seed (4+n) = orbit step seed n := by
  rw [resume,one_round.2.2.2]

theorem counterexample : ¬ Inevitable step Responsive (fun x => x = seed) := by
  intro allHit
  have h : Trap step Responsive seed 0 4 :=
    ⟨by decide,one_round.2.2.2.symm,fun _ _ => silent _⟩
  exact trap_blocks step Responsive h (allHit seed rfl)

#print axioms overwritten
#print axioms exact_transfer
#print axioms constant
#print axioms funded
#print axioms silent
#print axioms one_round
#print axioms round_repeats
#print axioms counterexample
end PairWorld
