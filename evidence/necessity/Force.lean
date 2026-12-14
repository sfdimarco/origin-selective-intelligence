import Lean

/- A raw cursor is unwrapped. x t is the index sampled at the start of
   attempt t, counting the first eligible attempt as zero. -/
namespace Force

def Bounded (x : Nat → Nat) :=
  ∀ t, x t + 1 ≤ x (t+1) ∧ x (t+1) ≤ x t + 13

def Guard (x : Nat → Nat) (goal : Nat) :=
  ∀ t, x t < goal → goal ≤ x t + 12 → x (t+1) = x t + 1

theorem cannot_skip {x : Nat → Nat} {goal : Nat} (bounds : Bounded x)
    (guarded : Guard x goal) (t : Nat) (early : x t < goal) :
    x t < x (t+1) ∧ x (t+1) ≤ goal := by
  have h := bounds t
  by_cases near : goal ≤ x t + 12
  · have := guarded t early near
    omega
  · omega

-- The argument also works for starts INSIDE the 12-position guard.
theorem forced {x : Nat → Nat} {goal : Nat} (bounds : Bounded x)
    (guarded : Guard x goal) {t : Nat} (start : x t ≤ goal) :
    ∃ n, n ≤ goal - x t ∧ x (t+n) = goal := by
  suffices lemma : ∀ m t, x t ≤ goal → goal - x t ≤ m →
      ∃ n, n ≤ m ∧ x (t+n) = goal from
    lemma (goal-x t) t start (Nat.le_refl _)
  intro m
  induction m with
  | zero =>
    intro i h d
    exact ⟨0,by omega,by simpa only [Nat.add_zero] using (show x i = goal by omega)⟩
  | succ m ih =>
    intro i h d
    by_cases e : x i = goal
    · exact ⟨0,by omega,e⟩
    obtain ⟨pos,up⟩ := cannot_skip bounds guarded i (by omega)
    obtain ⟨n,nm,land⟩ := ih (i+1) up (by omega)
    exact ⟨n+1,by omega,by rw [show i+(n+1) = i+1+n by omega]; exact land⟩

def CyclicGuard (x : Nat → Nat) (M r : Nat) :=
  ∀ t d, 1 ≤ d → d ≤ 12 → (x t + d)%M = r%M → x (t+1) = x t + 1

theorem next_lift (M start r : Nat) (p : 0 < M) :
    ∃ d, d < M ∧ (start+d)%M = r%M := by
  let d := (r%M + M - start%M)%M
  have lt := Nat.mod_lt start p
  refine ⟨d,Nat.mod_lt _ p,?_⟩
  dsimp [d]
  rw [Nat.add_mod_mod, ← Nat.mod_add_mod]
  rw [show start%M + (r%M + M - start%M) = r%M + M by omega]
  simp

theorem cyclic {x : Nat → Nat} {M r : Nat} (p : 0 < M)
    (bounds : Bounded x) (guarded : CyclicGuard x M r) (t : Nat) :
    ∃ n, n < M ∧ x (t+n) - x t < M ∧ x (t+n)%M = r%M := by
  obtain ⟨d,dm,eq⟩ := next_lift M (x t) r p
  have near : Guard x (x t + d) := by
    intro i lt close
    apply guarded i (x t + d - x i) (by omega) (by omega)
    rwa [show x i + (x t + d - x i) = x t + d by omega]
  obtain ⟨n,nd,hit⟩ := forced bounds near (t:=t) (by omega)
  refine ⟨n,by omega,by omega,?_⟩
  rwa [hit]

abbrev M := 4294967296

-- Upper bounds are inclusive for the one-based ordinal of the hit.
theorem tick_bound {x : Nat → Nat} {r : Nat}
    (bounds : Bounded x) (guarded : CyclicGuard x M r) (t : Nat) :
    ∃ n, x (t+n)%M = r%M ∧ n+1 ≤ 4294967296 ∧
      n/16+1 ≤ 268435456 ∧ x (t+n) - x t ≤ M+11 := by
  obtain ⟨n,h1,h2,h3⟩ := cyclic (by decide : 0 < M) bounds guarded t
  unfold M at h1
  exact ⟨n,h3,by omega,by omega,by omega⟩

-- The post-add, pre-mix word at global raw index k is raw k.
abbrev C := 2654435769
abbrev U := 340573321
def raw (k : Nat) := C*k%M
def index (word : Nat) := U*word%M

private theorem inverse (a b u : Nat) (ab : a*b = 1 + 210485888*M) :
    a*(b*u%M)%M = u%M := by
  rw [Nat.mul_mod a, Nat.mod_mod, ← Nat.mul_mod, ← Nat.mul_assoc,ab,
      Nat.add_mul,Nat.one_mul,Nat.mul_right_comm 210485888 M u,Nat.add_mul_mod_self_right]

theorem words (k : Nat) :
    raw (index k) = k%M ∧ index (raw k) = k%M :=
  ⟨inverse C U k (by decide),inverse U C k (by decide)⟩

theorem stride (k d : Nat) :
    raw (k+d) = (raw k + C*d)%M := by
  unfold raw
  rw [Nat.mul_add,Nat.mod_add_mod]

-- width includes the sampled draw and any auxiliary draws it requests.
def walk (width : Nat → Nat) (start : Nat) : Nat → Nat
  | 0 => index start
  | n+1 => let k := walk width start n; k + width (raw k)

theorem walk_rule (w : Nat → Nat) (start n : Nat) :
    raw (walk w start 0) = start%M ∧
    raw (walk w start (n+1)) =
      (raw (walk w start n) + C*w (raw (walk w start n)))%M := by
  exact ⟨(words start).1,stride _ _⟩

theorem sampled {w : Nat → Nat} (start target : Nat)
    (bounds : ∀ z, 1 ≤ w z ∧ w z ≤ 13)
    (clean : ∀ k d, 1 ≤ d → d ≤ 12 → raw (k+d) = target%M → w (raw k) = 1)
    (t : Nat) :
    ∃ n, raw (walk w start (t+n)) = target%M ∧
      n+1 ≤ 4294967296 ∧ n/16+1 ≤ 268435456 := by
  have b : Bounded (walk w start) := by
    intro i
    have := bounds (raw (walk w start i))
    simp only [walk]
    omega
  have g : CyclicGuard (walk w start) M (index target) := by
    intro i d dl du eq
    have z : raw (walk w start i+d) = target%M := by
      rw [← (words target).1]
      unfold raw
      rw [Nat.mul_mod C, eq, ← Nat.mul_mod]
    simp only [walk, clean _ d dl du z]
  obtain ⟨n,land,steps,ticks,_⟩ := tick_bound b g t
  refine ⟨n,?_,steps,ticks⟩
  rw [← (words target).1]
  unfold raw
  rw [Nat.mul_mod C,land, ← Nat.mul_mod]

def back (q d : Nat) := (q%M + M - (C*d)%M)%M

private theorem recover (a b : Nat) (ha : a < M) (hb : b < M) :
    ((a+b)%M + M - b)%M = a := by
  by_cases h : a+b < M
  · rw [Nat.mod_eq_of_lt h,show a+b+M-b = a+M by omega]
    simp only [Nat.add_mod_right,Nat.mod_eq_of_lt ha]
  · rw [Nat.mod_eq_sub_mod (by omega : a+b ≥ M),
        Nat.mod_eq_of_lt (by omega : a+b-M < M),
        show a+b-M+M-b = a by omega, Nat.mod_eq_of_lt ha]

theorem predecessor {k d q : Nat} (h : raw (k+d) = q%M) :
    back q d = raw k := by
  unfold back
  rw [← h,stride,← Nat.add_mod_mod]
  exact recover _ _ (Nat.mod_lt _ (by decide)) (Nat.mod_lt _ (by decide))

-- Arithmetic equivalent of the top-nine-bit test in Ecology.step.
def draws (sample : Nat) :=
  if sample / 8388608 = 0 then 13 else if sample / 8388608 ≤ 4 then 3 else 1

theorem guarded_word (mix : Nat → Nat) (start target : Nat)
    (gate : ∀ d, 1 ≤ d → d ≤ 12 → 5 ≤ mix (back target d) / 8388608)
    (t : Nat) :
    ∃ n, raw (walk (fun z => draws (mix z)) start (t+n)) = target%M ∧
      n+1 ≤ 4294967296 ∧ n/16+1 ≤ 268435456 := by
  apply sampled
  · intro z
    unfold draws
    split
    · omega
    · split <;> omega
  · intro k d lo hi eq
    have := gate d lo hi
    rw [← predecessor eq]
    unfold draws
    split
    · omega
    · split <;> omega

-- With just eleven unit predecessors, a 13-draw skip can jump over
-- every visit to residue M-1. This example is an abstract schedule.
def skip : Nat → Nat
  | 0 => 0
  | n+1 => skip n + if skip n % M = M-13 then 13 else 1

theorem short_guard_fails :
    Bounded skip ∧
    (∀ t d, 1 ≤ d → d ≤ 11 → (skip t + d)%M = M-1 → skip (t+1) = skip t + 1) ∧
    (∀ t, skip t % M ≠ M-1) := by
  have big : 13 < M := by decide
  refine ⟨?_,?_,?_⟩
  · intro t
    rw [skip]
    split <;> omega
  · intro t d hd du eq
    rw [skip]
    split
    · rename_i hit
      rw [← Nat.mod_add_mod,hit,Nat.mod_eq_of_lt (by omega : M-13+d < M)] at eq
      omega
    · rfl
  · have inv (t : Nat) : skip t % M ≤ M-13 := by
      induction t with
      | zero => simp [skip]
      | succ n ih =>
        rw [skip,← Nat.mod_add_mod]
        split
        · rename_i hit
          rw [hit,show M-13+13 = M by omega,Nat.mod_self]
          omega
        · rw [Nat.mod_eq_of_lt (by omega : skip n%M + 1 < M)]
          omega
    intro t
    have := inv t
    omega

-- Direct translation of the unsigned operations in Soup.draw and mix.
def mix (n : Nat) :=
  let a := n % M
  let b := ((a ^^^ (a >>> 16)) * 0x7feb352d) % M
  let c := ((b ^^^ (b >>> 15)) * 0x846ca68b) % M
  c ^^^ (c >>> 16)

def width (word : Nat) := draws (mix word)
def target : Nat := 2142149783

-- A replacement consumes the next twelve draws, starting one increment
-- after the word used to choose the event.
def tape (q : Nat) : Array Nat :=
  ((List.range 12).map (fun j => mix ((q + C*(j+1))%M) % 12)).toArray

theorem target_word :
    target < M ∧ index target = 3628380367 ∧ mix target = 683820 ∧
    mix target / 8388608 = 0 ∧ width target = 13 := by decide

theorem target_gate : ∀ d, 1 ≤ d → d ≤ 12 → 5 ≤ mix (back target d)/8388608 := by
  have finite : ∀ i : Fin 12, 5 ≤ mix (back target (i.val+1))/8388608 := by
    decide
  intro d lo hi
  have h := finite ⟨d-1,by omega⟩
  change 5 ≤ mix (back target (d-1+1))/8388608 at h
  rwa [show d-1+1 = d by omega] at h

theorem target_tape : tape target = #[2,0,4,5,10,1,3,4,0,6,7,5] := by decide

theorem witness (start t : Nat) :
    ∃ n, n+1 ≤ 4294967296 ∧ n/16+1 ≤ 268435456 ∧
      mix (raw (walk width start (t+n))) = 683820 ∧
      tape (raw (walk width start (t+n))) = #[2,0,4,5,10,1,3,4,0,6,7,5] := by
  obtain ⟨n,sample,steps,ticks⟩ := guarded_word mix start target target_gate t
  rw [Nat.mod_eq_of_lt target_word.1] at sample
  refine ⟨n,steps,ticks,?_⟩
  change raw (walk width start (t+n)) = target at sample
  rw [sample]
  exact ⟨target_word.2.2.1,target_tape⟩

#print axioms cannot_skip
#print axioms forced
#print axioms next_lift
#print axioms cyclic
#print axioms tick_bound
#print axioms words
#print axioms stride
#print axioms walk_rule
#print axioms sampled
#print axioms predecessor
#print axioms guarded_word
#print axioms short_guard_fails
#print axioms target_word
#print axioms target_gate
#print axioms target_tape
#print axioms witness

end Force
