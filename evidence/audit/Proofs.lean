import Lean

-- Origin II discrete audit. No floating-point or JS extraction assumptions in
-- these statements. See PROOFS.md for the correspondence with the host.
namespace OriginAudit

-- A multiplier can see only the residue. q is an explicit quotient witness.
private theorem residue {a b c d q : Nat} (h : a*b+c = d + 1024*q) :
    (a*(b%1024)+c)%1024 = d%1024 := by
  calc
    _ = (a*b+c)%1024 := by
      rw [Nat.add_mod (a*(b%1024)), Nat.add_mod (a*b)]
      simp only [Nat.mul_mod a, Nat.mod_mod]
    _ = _ := by rw [h]; simp

-- Address permutation in field.js and the inverse at each fixed offset.
def gate (off t : Nat) := (off+405*t)%1024
def undo (off r : Nat) := (445*r+579*off)%1024

theorem gate_bijection (off x : Nat) :
    undo off (gate off x) = x%1024 ∧ gate off (undo off x) = x%1024 := by
  unfold gate undo
  constructor
  · apply residue (q := off + 176*x)
    omega
  · rw [Nat.add_comm off]
    apply residue (q := 176*x + 229*off)
    omega

theorem gate_period (off a b : Nat) :
    gate off a = gate off b ↔ a%1024 = b%1024 := by
  constructor
  · intro h
    rw [← (gate_bijection off a).1, ← (gate_bijection off b).1, h]
  · intro h
    unfold gate
    rw [Nat.add_mod off, Nat.add_mod off (405*b), Nat.mul_mod 405 a, Nat.mul_mod 405 b, h]

-- Signed differences are avoided by ordering the qubits k ≤ p.
def drive (stride k l : Nat) := (stride*k + 37*l)%1024

theorem alias (k l : Nat) : drive 73 (k+12) (l+4) = drive 73 k l := by
  unfold drive
  rw [show 73*(k+12)+37*(l+4) = 73*k+37*l+1024 by omega]
  simp

private theorem unpack73 (k l : Nat) :
    (941 * drive 73 k l + 0)%1024 = (85*k+l)%1024 := by
  apply residue (q := 67*k + 34*l)
  omega

theorem only_alias (k l p r : Nat) (order : k ≤ p) (high : p < 16)
    (left : l < 32) (right : r < 32) :
    drive 73 k l = drive 73 p r ↔ (p = k ∧ r = l) ∨ (p = k+12 ∧ r = l+4) := by
  constructor
  · intro h
    have e : (85*k+l)%1024 = (85*p+r)%1024 := by rw [← unpack73, ← unpack73 p r, h]
    have h₁ : (85*k+l)/1024 = 0 ∨ (85*k+l)/1024 = 1 := by omega
    have h₂ : (85*p+r)/1024 = 0 ∨ (85*p+r)/1024 = 1 := by omega
    rcases h₁ with h₁|h₁ <;> rcases h₂ with h₂|h₂ <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact (alias k l).symm

private theorem unpack197 (k l : Nat) :
    (941 * drive 197 k l + 0)%1024 = (33*k+l)%1024 := by
  apply residue (q := 181*k + 34*l)
  omega

theorem unique197 (k l p r : Nat) (lo : k < 16) (hi : p < 16)
    (left : l < 32) (right : r < 32) (h : drive 197 k l = drive 197 p r) :
    p = k ∧ r = l := by
  have e : (33*k+l)%1024 = (33*p+r)%1024 := by rw [← unpack197, ← unpack197 p r, h]
  rw [Nat.mod_eq_of_lt (by omega : 33*k+l < 1024), Nat.mod_eq_of_lt (by omega : 33*p+r < 1024)] at e
  omega

def addresses (stride n : Nat) :=
  ((List.range (32*n)).map fun j => drive stride (j/32) (j%32)).eraseDups.length

theorem read_counts :
    [10,12,14,16].map (addresses 73) = [320,384,392,400] ∧
    [10,12,14,16].map (addresses 197) = [320,384,448,512] := by native_decide

-- Fuel accounting per site, in chronological order.
structure Ledger where
  fuel : Nat
  paid : Nat
  spill : Nat
  deriving DecidableEq

def deposit (b : Ledger) (v : Nat) : Ledger :=
  let u := b.fuel + v
  let charge := if min u 255 ≥ 64 then 1 else 0
  ⟨min u 255 - 64*charge, b.paid+charge, b.spill+(u-255)⟩

def balance (b : Ledger) := b.fuel + 64*b.paid + b.spill

theorem step_balance (b : Ledger) (v : Nat) :
    balance (deposit b v) = balance b + v ∧ (deposit b v).fuel ≤ 191 := by
  simp only [deposit, balance]
  split <;> omega

def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

theorem trace_balance (xs : List Nat) (b : Ledger) :
    balance (xs.foldl deposit b) = balance b + total xs := by
  induction xs generalizing b with
  | nil => simp [total]
  | cons v xs ih =>
    rw [List.foldl_cons, ih, (step_balance b v).1, total]
    omega

private theorem safe_credit (xs : List Nat) (b : Ledger) (hf : b.fuel < 64)
    (hs : b.spill = 0) (hv : ∀ x ∈ xs, x ≤ 64) :
    (xs.foldl deposit b).fuel < 64 ∧ (xs.foldl deposit b).spill = 0 := by
  induction xs generalizing b with
  | nil => exact ⟨hf,hs⟩
  | cons v xs ih =>
    have h := hv v (by simp)
    rw [List.foldl_cons]
    apply ih
    · simp only [deposit]; split <;> omega
    · simp only [deposit]; omega
    · exact fun x hx => hv x (by simp [hx])

theorem credit_formula (xs : List Nat) (hv : ∀ x ∈ xs, x ≤ 64) :
    xs.foldl deposit ⟨0,0,0⟩ = ⟨total xs % 64, total xs / 64, 0⟩ := by
  have bound := safe_credit xs ⟨0,0,0⟩ (by decide) rfl hv
  have eq := trace_balance xs ⟨0,0,0⟩
  unfold balance at eq
  cases h : xs.foldl deposit ⟨0,0,0⟩ with
  | mk fuel paid spill =>
    rw [h] at bound eq
    dsimp only at bound eq
    simp only [Ledger.mk.injEq]
    omega

theorem spill_at_65 :
    (List.replicate 192 65).foldl deposit ⟨0,0,0⟩ = ⟨191,192,1⟩ := by native_decide

-- The copied-tape mutation always changes the selected symbol, even on wrap.
theorem substitution (old draw : Nat) :
    let value := (old + 1 + draw%11)%12
    value < 12 ∧ value ≠ old := by
  dsimp
  omega

-- Maximum interpreter fetches exclude external probes, field votes and presentation.
theorem limits (t attempts paid fetches : Nat) (time : t ≤ 2000000)
    (rate : attempts = 16*t) (funds : paid ≤ attempts) (cap : fetches ≤ 144*paid) :
    attempts ≤ 32000000 ∧ fetches ≤ 4608000000 ∧ fetches < 2^53 := by
  omega

-- The two selected programs, abstracted to pass costs. A true bit marks an
-- equal symbol on entry to a pass. At wraparound, symbol 0 has been repaired.
def bit (b : Bool) : Nat := if b then 1 else 0
def first : List Bool → Nat
  | [] => 1
  | b :: _ => bit b
def eqs : List Bool → Nat
  | [] => 0
  | b :: bs => bit b + eqs bs
def costs (edited : Bool) : List Bool → Nat
  | [] => 0
  | b :: bs =>
    (if edited then 8 - bit b + first bs else 7 - bit b) + costs edited bs

theorem sweep (bs : List Bool) :
    costs false bs + eqs bs = 7*bs.length ∧
    costs true bs + first bs = 8*bs.length+1 := by
  induction bs with
  | nil => decide
  | cons b bs ih =>
    simp [first,bit] at ih
    cases b <;> simp [costs,eqs,first,bit] <;> omega

-- At last-pass entry the original needs 4 (mismatch) or 3 (match) fetches
-- for a complete transfer. The edited tape has a one-fetch head start on
-- last-position matches because the previous pass already wrote that tag.
theorem thresholds (a b m i last : Nat) (hl : last ≤ 1) (hi : i ≤ 1)
    (ha : a+m = 77+last) (hb : b+i = 88+last) :
    a+(4-last)+m = 81 ∧ (if last=1 then b-1 else b+4)+i = (if last=1 then 88 else 92) := by
  split <;> omega

-- Shift from first completion to the cap. An in-progress decrement loses
-- the last intact tag for one phase. Identity targets are excluded separately.
def oldHit (m cap : Nat) := decide (81 ≤ cap+m ∧ (cap+m)%6 ≠ 2)
def newHit (i : Nat) (last : Bool) (cap : Nat) :=
  decide ((if last then 88 else 92) ≤ cap+i ∧ (cap+i)%8 ≠ 3)

theorem first_completion (cap m i : Nat) :
    (oldHit m cap = true ↔ 81 ≤ cap+m ∧ (cap+m-81)%6 ≠ 5) ∧
    (newHit i true cap = true ↔ 88 ≤ cap+i ∧ (cap+i-88)%8 ≠ 3) ∧
    (newHit i false cap = true ↔ 92 ≤ cap+i ∧ (cap+i-92)%8 ≠ 7) := by
  simp [oldHit,newHit]
  omega

theorem scored_caps (m i : Nat) (last : Bool) (hm : m < 12) (hi : i ≤ 1) :
    (oldHit m 144 = false ↔ m=2 ∨ m=8) ∧ newHit i last 144 = true ∧
    (oldHit m 147 = false ↔ m=5 ∨ m=11) ∧ (newHit i last 147 = false ↔ i=0) := by
  cases last <;> simp [oldHit,newHit] <;> omega

-- This is also the cap reduction used by ratio.js.
def reduceCap (b : Nat) := if b < 91 then b else 91 + (b-91)%24

theorem reduction (b m i : Nat) (last : Bool) :
    reduceCap b ≤ 114 ∧
    oldHit m b = oldHit m (reduceCap b) ∧ newHit i last b = newHit i last (reduceCap b) := by
  unfold reduceCap
  split
  · exact ⟨by omega,rfl,rfl⟩
  · constructor
    · omega
    constructor
    · unfold oldHit
      congr 1
      apply propext
      omega
    · unfold newHit
      congr 1
      apply propext
      split <;> omega

theorem minimal (p : Nat)
    (h : ∀ b : Nat, b ≥ 91 → oldHit 0 b = oldHit 0 (b+p) ∧
      newHit 0 false b = newHit 0 false (b+p)) : p%24 = 0 := by
  have h₁ := (h 92 (by decide)).1
  have h₂ := (h 91 (by decide)).2
  simp [oldHit] at h₁
  simp [newHit] at h₂
  omega

theorem boundary : newHit 0 false 90 = false ∧ newHit 0 false 114 = true := by decide

-- The tuple reports old successes, new successes, common hits, gains, losses.
def tally (a b : Nat → Bool) :=
  let count := fun f : Nat → Bool => ((List.range 24).filter f).length
  (count a, count b, count (fun r => a r && b r),
    count (fun r => !(a r) && b r), count (fun r => a r && !(b r)))

private theorem tally_phases : ∀ u : Fin 6, ∀ v : Fin 8,
    tally (fun r => decide ((u.val+r)%6 ≠ 2)) (fun r => decide ((v.val+r)%8 ≠ 3)) =
    if u.val%2 = v.val%2 then (20,21,17,4,3) else (20,21,18,3,2) := by native_decide

theorem pooled (cap m i : Nat) (last : Bool) (hc : cap ≥ 91) :
    tally (fun r => oldHit m (cap+r)) (fun r => newHit i last (cap+r)) =
    if m%2 = i%2 then (20,21,17,4,3) else (20,21,18,3,2) := by
  let u : Fin 6 := ⟨(cap+m)%6, by omega⟩
  let v : Fin 8 := ⟨(cap+i)%8, by omega⟩
  have a : (fun r => oldHit m (cap+r)) = (fun r => decide ((u.val+r)%6 ≠ 2)) := by
    funext r
    unfold oldHit
    dsimp only [u]
    congr 1
    apply propext
    omega
  have b : (fun r => newHit i last (cap+r)) = (fun r => decide ((v.val+r)%8 ≠ 3)) := by
    funext r
    unfold newHit
    dsimp only [v]
    congr 1
    apply propext
    split <;> omega
  have par : (u.val%2 = v.val%2) ↔ (m%2 = i%2) := by
    dsimp [u,v]
    omega
  rw [a,b,tally_phases]
  simp only [par]

#print axioms gate_bijection
#print axioms gate_period
#print axioms alias
#print axioms only_alias
#print axioms unique197
#print axioms read_counts
#print axioms step_balance
#print axioms trace_balance
#print axioms credit_formula
#print axioms spill_at_65
#print axioms substitution
#print axioms limits
#print axioms sweep
#print axioms thresholds
#print axioms first_completion
#print axioms scored_caps
#print axioms reduction
#print axioms minimal
#print axioms boundary
#print axioms pooled
end OriginAudit
