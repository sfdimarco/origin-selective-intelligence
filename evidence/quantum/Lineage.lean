import Lean

-- Detached checks only. No claim about the intervening simulation, times,
-- random draws, genealogy in the live grid, or biological fitness.
namespace Lineage
open Lean

structure Event where
  parent : Nat
  child : Nat
  code : String
  before : String
  instructions : Nat
  changed : Nat
  deriving FromJson

structure Edit where
  site : Nat
  index : Nat
  «from» : String
  to : String
  before : String
  code : String
  deriving FromJson

structure Witness where
  birth : Event
  edit : Edit
  chain : List Event
  deriving FromJson

structure Report where
  input : Nat
  energy : Nat
  encounters : Nat
  spent : Nat
  spill : Nat
  witness : Witness
  deriving FromJson

def record : Except String Report := do
  let j ← Json.parse (include_str "evidence/first-lineage.json")
  fromJson? j

def verify (test : Report → Bool) : Bool :=
  match record with
  | .ok row => test row
  | .error _ => false

-- Validate before indexing. Values outside the alphabet map to a sentinel.
def decode (s : String) : Array Nat :=
  (s.toList.map fun c =>
    if '0' ≤ c && c ≤ '9' then c.toNat - '0'.toNat
    else if c == 'a' then 10 else if c == 'b' then 11 else 255).toArray

def valid (a : Array Nat) := a.size == 12 && a.all (· < 12)

-- Instrumented version of the discrete Origin.lean interpreter.
-- Index 9 is the tenth symbol. Fetching it as an opcode is different
-- from using it as the source symbol in a copy instruction.
structure VM where
  tape : Array Nat
  tag : Array Nat
  pc : Nat := 0
  rd : Nat := 0
  wr : Nat := 0
  src : Nat := 0
  dst : Nat := 12
  count : Nat := 0
  fetched9 : Nat := 0
  copiedFrom9 : Nat := 0
  maxPc : Nat := 0

def writeAt (s : VM) (i value tag : Nat) : VM :=
  { s with tape := s.tape.set! i value, tag := s.tag.set! i tag }

def op (v : VM) : VM :=
  if v.pc ≥ 12 then v else
  let s := { v with pc := v.pc+1, count := v.count+1, maxPc := max v.maxPc v.pc,
                    fetched9 := v.fetched9 + (if v.pc = 9 then 1 else 0) }
  let i := v.src+v.rd
  let j := v.dst+v.wr
  match v.tape[v.pc]! with
  | 1 => {s with rd := (s.rd+1)%12}
  | 2 => {s with rd := (s.rd+11)%12}
  | 3 => {s with wr := (s.wr+1)%12}
  | 4 => {s with wr := (s.wr+11)%12}
  | 5 => { (writeAt s j s.tape[i]! s.tag[i]!) with
           copiedFrom9 := s.copiedFrom9 + (if i = 9 then 1 else 0) }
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

def detached (e : Event) : Bool :=
  let a := decode e.code
  let b := decode e.before
  if !valid a || !valid b || a == b then false else
  let out := encounter a b
  let changed := ((List.range 12).filter fun i => a[i]! != b[i]!).length
  out.count == 144 && out.count == e.instructions && changed == e.changed &&
    out.tape == a ++ a && out.tag == ((List.range 12 ++ List.range 12).toArray)

def change (w : Witness) : Bool :=
  let e := w.edit
  let a := decode w.birth.code
  let b := decode e.code
  if !valid a || !valid b then false else
  e.site == w.birth.child && e.site == 269 && e.before == w.birth.code &&
    e.index == 9 && e.«from» == "6" && e.to == "9" && a[9]! == 6 &&
    b == a.set! 9 9 && w.chain.all (fun item => item.code == e.code)

def events (w : Witness) := w.birth :: w.chain

def pairs (w : Witness) : Bool :=
  w.birth.code == "534351849657" && w.edit.code == "534351849957" &&
    (events w).map (fun e => (e.parent,e.child)) ==
    [(301,269),(269,270),(270,238),(238,206),(206,174)] &&
    (events w).all detached

def trace9 (e : Event) : Bool :=
  let a := decode e.code
  let b := decode e.before
  if !valid a || !valid b then false else
  let out := encounter a b
  out.fetched9 == 0 && out.maxPc == 6 && out.copiedFrom9 == 2 &&
    out.tape[21]! == a[9]! && out.tag[21]! == 9

theorem five_detached_pairs : verify (fun r => pairs r.witness) = true := by native_decide
theorem single_substitution : verify (fun r => change r.witness) = true := by native_decide
theorem inherited_not_fetched :
    verify (fun r => (events r.witness).length == 5 && (events r.witness).all trace9) = true :=
  by native_decide

-- u is the previous local balance plus this attempt's new input.
def paid (u : Nat) := if min u 255 ≥ 64 then 1 else 0
def remaining (u : Nat) := min u 255 - 64 * paid u
def overflow (u : Nat) := u - 255

theorem one_attempt (u : Nat) :
    remaining u + 64 * paid u + overflow u = u ∧ remaining u ≤ 255 := by
  unfold remaining paid overflow
  split <;> omega

theorem preserve_balance (total energy contacts spill site incoming : Nat)
    (h : total = energy + 64 * contacts + spill) (sub : site ≤ energy) :
    total + incoming = (energy - site + remaining (site + incoming)) +
      64 * (contacts + paid (site + incoming)) + (spill + overflow (site + incoming)) := by
  have eq := (one_attempt (site + incoming)).1
  omega

def ledger (r : Report) : Bool :=
  r.input == 25294881 && r.energy == 31649 && r.spent == 25263232 &&
    r.spill == 0 && r.encounters == 394738 &&
    r.input == r.energy + r.spent + r.spill && r.spent == 64 * r.encounters

theorem final_fuel : verify ledger = true := by native_decide

#eval match record with
  | .error error => error
  | .ok r => reprStr ((events r.witness).map fun (e : Event) =>
    let out := encounter (decode e.code) (decode e.before)
    (e.parent,e.child,out.count,out.maxPc,out.fetched9,out.copiedFrom9,out.tape[21]!,out.tag[21]!))

#print axioms five_detached_pairs
#print axioms single_substitution
#print axioms inherited_not_fetched
#print axioms one_attempt
#print axioms preserve_balance
#print axioms final_fuel

-- Independently execute the selected gain, including both arms of the bank.
structure Bank where
  witness : Witness
  held : List String
  deriving FromJson

def data : Except String Bank := do
  let j ← Json.parse (include_str "evidence/bank.json")
  fromJson? j

def succeeds (a b : Array Nat) : Bool :=
  if !valid a || !valid b || a == b then false else
  let out := encounter a b
  out.tape == a ++ a && out.tag.extract 12 24 == (List.range 12).toArray

def confirm (bank : Bank) : Bool :=
  let w := bank.witness
  let a := decode w.birth.code
  let b := decode w.edit.code
  w.birth.code == "b07531885823" && w.edit.code == "b07531b85823" &&
    w.edit.index == 6 && w.edit.site == 1013 && b == a.set! 6 11 &&
    w.edit.before == w.birth.code && w.edit.«from» == "8" && w.edit.to == "b" &&
    (events w).map (fun e => (e.parent,e.child)) ==
      [(981,1013),(1013,21),(21,53),(53,85),(85,86)] &&
    (events w).all detached &&
    w.chain.all (fun e => e.code == w.edit.code && succeeds a (decode e.before)) &&
    bank.held.length == 256 && bank.held.eraseDups.length == 256 &&
    (bank.held.filter fun target => succeeds a (decode target)).length == 212 &&
    bank.held.all (fun target => succeeds b (decode target))

def checkedBank : Bool :=
  match data with
  | .error _ => false
  | .ok bank => confirm bank

theorem observed_gain : checkedBank = true := by native_decide
#print axioms observed_gain

-- An altered time budget. Detached copies only. No feedback to the simulation.
def atCap (count : Nat) (a b : Array Nat) : Bool :=
  if !valid a || !valid b || a == b then false else
  let out := run count {tape := a ++ b, tag := (List.range 24).toArray}
  out.tape == a ++ a && out.tag.extract 12 24 == (List.range 12).toArray

def alternative : Nat × Nat :=
  match data with
  | .error _ => (0,0)
  | .ok bank =>
    let hits := fun c => (bank.held.filter fun target =>
      atCap 147 (decode c) (decode target)).length
    (hits bank.witness.birth.code, hits bank.witness.edit.code)

#eval alternative
theorem reversed_at_147 : alternative.1 > alternative.2 := by native_decide
#print axioms reversed_at_147
end Lineage
