import Lean
-- Discrete specifications. No claims about the floating point integrator or consciousness.
namespace Origin

structure Stock where
  up : Nat
  down : Nat
  electron : Nat

def plus (a b : Stock) : Stock :=
  ⟨a.up+b.up, a.down+b.down, a.electron+b.electron⟩

def baryonThirds (a : Stock) := a.up + a.down
def chargeThirds (a : Stock) : Int := 2*(a.up : Int) - a.down - 3*a.electron

def u : Stock := ⟨1,0,0⟩
def d : Stock := ⟨0,1,0⟩
def e : Stock := ⟨0,0,1⟩
def p : Stock := ⟨2,1,0⟩
def n : Stock := ⟨1,2,0⟩
def deut : Stock := ⟨3,3,0⟩
def alpha : Stock := ⟨6,6,0⟩
def hydrogen : Stock := ⟨2,1,1⟩
def heavy : Stock := ⟨3,3,1⟩
def ion : Stock := ⟨6,6,1⟩
def helium : Stock := ⟨6,6,2⟩
def molecule : Stock := ⟨4,2,2⟩

inductive Join : Stock → Stock → Prop
  | proton : Join (plus u (plus d u)) p
  | neutron : Join (plus u (plus d d)) n
  | pair : Join (plus p n) deut
  | fuse : Join (plus deut deut) alpha
  | captureH : Join (plus p e) hydrogen
  | captureD : Join (plus deut e) heavy
  | capture1 : Join (plus alpha e) ion
  | capture2 : Join (plus ion e) helium
  | bindH : Join (plus hydrogen hydrogen) molecule

theorem balanced {a b : Stock} (r : Join a b) : a = b := by cases r <;> rfl

-- Every move replaces reactants in the presence of an arbitrary remaining stock.
inductive Path : Stock → Stock → Prop
  | empty (a) : Path a a
  | append {a b c rest} : Path a (plus rest b) → Join b c → Path a (plus rest c)

theorem conserved {a b} (h : Path a b) : a = b := by
  induction h with
  | empty => rfl
  | append _ step ih => exact ih.trans (congrArg (plus _) (balanced step))

theorem ledger {a b} (h : Path a b) :
    baryonThirds a = baryonThirds b ∧ chargeThirds a = chargeThirds b := by
  rw [conserved h]
  exact ⟨rfl, rfl⟩

theorem initial (k : Nat) :
    baryonThirds ⟨15*k,9*k,7*k⟩ = 3*(8*k) ∧ chargeThirds ⟨15*k,9*k,7*k⟩ = 0 := by
  simp [baryonThirds,chargeThirds]
  omega

theorem work_cap (k : Nat) (h : k ≤ 16) : k*144 ≤ 2304 := by omega

-- Independent, total interpreter for the recorded pair of twelve-symbol tapes.
-- Tags 0..11 are parent provenance. 255 is arithmetic destruction of a tag.
structure VM where
  tape : Array Nat
  tag : Array Nat
  pc : Nat := 0
  rd : Nat := 0
  wr : Nat := 0
  src : Nat := 0
  dst : Nat := 12

def writeAt (s : VM) (i value tag : Nat) : VM :=
  { s with tape := s.tape.set! i value, tag := s.tag.set! i tag }

def op (v : VM) : VM :=
  if v.pc ≥ 12 then v else
  let s := {v with pc := v.pc+1}
  let i := v.src+v.rd
  let j := v.dst+v.wr
  match v.tape[v.pc]! with
  | 1 => {s with rd := (s.rd+1)%12}
  | 2 => {s with rd := (s.rd+11)%12}
  | 3 => {s with wr := (s.wr+1)%12}
  | 4 => {s with wr := (s.wr+11)%12}
  | 5 => writeAt s j s.tape[i]! s.tag[i]!
  | 6 => writeAt s j ((s.tape[j]!+1)%12) 255
  | 7 => writeAt s j ((s.tape[j]!+11)%12) 255
  | 8 => {s with pc := 0}
  | 9 => if s.tape[j]! = 0 then {s with pc := s.pc+1} else s
  | 10 => {s with src := v.dst, dst := v.src}
  | 11 => if s.tape[i]! = s.tape[j]! then {s with pc := s.pc+1} else s
  | _ => s

def run : Nat → VM → VM
  | 0, s => s
  | k+1, s => run k (op s)

def encounter (a b : Array Nat) : VM :=
  run 144 {tape := a ++ b, tag := (List.range 24).toArray}
def copied (a b : Array Nat) : Bool :=
  let out := encounter a b
  a != b && out.tape == a ++ a && out.tag.extract 12 24 == (List.range 12).toArray

-- Universe seed 12648437, encounter 5426 and 5537. a=10, b=11.
def writer := #[5,8,5,8,0,8,3,11,9,0,11,10]
def before := #[2,0,4,11,9,9,2,7,6,8,8,11]
def after := #[5,0,4,11,9,9,2,7,6,8,8,11]
def target := #[3,3,7,5,11,8,0,11,0,6,2,8]
theorem contact : (encounter writer before).tape = writer ++ after := by native_decide
theorem precursor : copied before target = false := by native_decide
theorem witness : copied after target = true := by native_decide
#print axioms ledger
#print axioms initial
#print axioms work_cap
#print axioms contact
#print axioms precursor
#print axioms witness
end Origin
