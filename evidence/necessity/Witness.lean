import Lean

-- Keep the production-model instruction semantics from quantum/Lineage.lean.
-- Detached VM contacts only. No claims about how any tape was obtained.
namespace Witness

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

-- Only A survives the first contact. Every contact initializes program
-- counter, heads, banks and tags afresh. Fresh B contains only the cue.
def cue (x : Nat) (y : Nat := 0) : Array Nat :=
  #[x,y,0,0,0,0,0,0,0,0,0,0]

def keep (code : String) (b : Array Nat) : Array Nat :=
  (encounter (decode code) b).tape.extract 0 12

def query (a : Array Nat) (z : Nat) (slot : Nat) : Nat :=
  (encounter a (cue z)).tape[12+slot]!

def recalled (code : String) (x z : Nat) : Nat :=
  query (keep code (cue x)) z 11

def learned (code : String) (x d : Nat) : Array Nat :=
  keep code (cue x ((x+d)%12))

def predicts (code : String) (x z d : Nat) : Nat :=
  query (learned code x d) z 0

def memory := "4251a5440090"
def learner := "a451b3646080"
def observed := "2045a1340675"
def simple := "a451b3622450"
def live := "47275a417755"
def precursor := "47275a4177b5"

theorem controls_valid :
    [memory,learner,observed,simple,live,precursor].all (fun s => valid (decode s)) := by
  native_decide

theorem recall_all : ∀ x z : Fin 12, recalled memory x.val z.val = x.val := by
  native_decide

-- One-slot register mechanism. The last cell of A retains the old input.
theorem recall_register : ∀ x : Fin 12, keep memory (cue x.val) =
    (decode memory).set! 11 x.val := by native_decide

theorem observed_recall : ∀ x z : Fin 12, recalled observed x.val z.val = x.val := by
  native_decide

theorem live_recall : ∀ x z : Fin 12, recalled live x.val z.val = x.val := by
  native_decide

theorem live_tags : ∀ x z : Fin 12,
    let t := encounter (decode live) (cue x.val)
    let a := t.tape.extract 0 12
    t.tag[11]! = 12 ∧ (encounter a (cue z.val)).tag[23]! = 11 := by native_decide

-- The first two demo cells may both vary. The other cells here are zero.
theorem live_store : ∀ x y : Fin 12,
    keep live (cue x.val y.val) = #[4,7,2,7,5,10,4,1,7,7,3,x.val] := by native_decide

-- Replace the stored value arbitrarily. The response follows that value.
theorem intervention : ∀ y z : Fin 12,
    query #[4,7,2,7,5,10,4,1,7,7,3,y.val] z.val 11 = y.val := by native_decide

theorem changed_answer (x y z : Fin 12) :
    query ((keep live (cue x.val)).set! 11 y.val) z.val 11 = y.val := by
  have h : keep live (cue x.val) = #[4,7,2,7,5,10,4,1,7,7,3,x.val] := live_store x 0
  rw [h]
  exact intervention y z

-- A second query loses the original value precisely when that value is
-- opcode 8, the jump. This is a test of a third encounter, not a new rule.
theorem second_query : ∀ x z y : Fin 12,
    let a := keep live (cue x.val)
    let post := (encounter a (cue z.val)).tape.extract 0 12
    (query post y.val 11 = x.val ↔ x.val ≠ 8) := by native_decide

-- Replay the local creation and replacement pairs recorded for seed 27.
theorem local_events :
    let partner := decode "53182bb20171"
    let birth := encounter (decode precursor) partner
    let erase := encounter partner (decode live)
    birth.tape = decode live ++ decode "53182bb20175" ∧ birth.tag[10]! = 12 ∧
    erase.tape = partner ++ partner ∧
    erase.tag.extract 12 24 = (List.range 12).toArray := by native_decide

def recallCount (code : String) : Nat :=
  ((List.range 12).bind fun x =>
    (List.range 12).filter fun z => recalled code x z == x).length

theorem recall_jump :
    (decode precursor).set! 10 5 = decode live ∧
    recallCount precursor = 13 ∧ recallCount live = 144 := by native_decide

-- Check exact source tags across the boundary. Tags reset on each contact.
theorem observed_tags : ∀ x z : Fin 12,
    let t := encounter (decode observed) (cue x.val)
    let a := t.tape.extract 0 12
    a = (decode observed).set! 11 x.val ∧ t.tag[11]! = 12 ∧
    (encounter a (cue z.val)).tag[23]! = 11 := by native_decide

-- The same mechanism need not preserve the first input across a third contact.
theorem overwritten :
    let a := keep observed (cue 5)
    let b := (encounter a (cue 2)).tape.extract 0 12
    query a 2 11 = 5 ∧ query b 4 11 = 2 := by native_decide

theorem recall_reset (f : Nat → Fin 12) (z : Nat) :
    ((List.range 12).filter (fun x => x == (f z).val)).length = 1 := by
  have h : ∀ y : Fin 12, ((List.range 12).filter (fun x => x == y.val)).length = 1 := by
    native_decide
  exact h (f z)

theorem transfer_all : ∀ x z : Fin 12, ∀ d : Fin 2,
    predicts learner x.val z.val d.val = (z.val+d.val)%12 := by native_decide

theorem simple_all : ∀ x z : Fin 12, ∀ d : Fin 2,
    predicts simple x.val z.val d.val = (z.val+d.val)%12 := by native_decide

-- The simpler program implements an equality bit, even for unseen offsets.
theorem simple_bit : ∀ x z d : Fin 12,
    predicts simple x.val z.val d.val = (z.val + (if d.val = 0 then 0 else 1))%12 := by
  native_decide

theorem observed_identity : ∀ x z : Fin 12, ∀ d : Fin 2,
    predicts observed x.val z.val d.val = z.val := by native_decide

-- Generalization fails for a new offset even on held-apart query symbols.
theorem offset_two : ∀ x z : Fin 12, x ≠ z →
    predicts learner x.val z.val 2 ≠ (z.val+2)%12 := by native_decide

theorem distinct (z : Nat) : z%12 ≠ (z+1)%12 := by omega

-- Detaching the cue from a demonstration forces a deterministic response
-- to produce at most one correct answer across the balanced pair.
def hits (z y : Nat) : Nat :=
  (if y = z%12 then 1 else 0) + (if y = (z+1)%12 then 1 else 0)

theorem reset_pair (z y : Nat) : hits z y ≤ 1 := by
  unfold hits
  split <;> split <;> omega

def combined (f : Nat → Nat → Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (x,z)::xs => hits z (f x z) + combined f xs

theorem reset_list (f : Nat → Nat → Nat) (xs : List (Nat × Nat)) :
    combined f xs ≤ xs.length := by
  induction xs with
  | nil => simp [combined]
  | cons p xs ih =>
    obtain ⟨x,z⟩ := p
    simp only [combined,List.length_cons]
    have := reset_pair z (f x z)
    omega

def held : List (Nat × Nat) :=
  (List.range 12).bind fun x => ((List.range 12).filter (· != x)).map (fun z => (x,z))

theorem pair_count : held.length = 132 := by native_decide

def transferCount (code : String) : Nat :=
  ((held.bind fun p => [0,1].filter fun d =>
    predicts code p.1 p.2 d == (p.2+d)%12)).length

theorem live_transfer : transferCount live = 128 ∧ transferCount precursor = 132 := by
  native_decide

theorem reset_bound (f : Nat → Nat → Nat) : combined f held ≤ 132 := by
  rw [← pair_count]
  exact reset_list f held

theorem reset_actual : combined (fun _ z => query (decode learner) z 0) held = 132 := by
  native_decide

-- The two first contacts must leave distinguishable retained A states.
theorem different_states (x : Fin 12) : learned learner x.val 0 ≠ learned learner x.val 1 := by
  have a : query (learned learner x.val 0) 0 0 = 0 := transfer_all x 0 0
  have b : query (learned learner x.val 1) 0 0 = 1 := transfer_all x 0 1
  intro h
  rw [h,b] at a
  contradiction

#print axioms controls_valid
#print axioms recall_all
#print axioms recall_register
#print axioms observed_recall
#print axioms live_recall
#print axioms live_tags
#print axioms live_store
#print axioms intervention
#print axioms changed_answer
#print axioms second_query
#print axioms local_events
#print axioms recall_jump
#print axioms observed_tags
#print axioms overwritten
#print axioms recall_reset
#print axioms transfer_all
#print axioms simple_all
#print axioms simple_bit
#print axioms observed_identity
#print axioms offset_two
#print axioms distinct
#print axioms reset_pair
#print axioms reset_list
#print axioms pair_count
#print axioms live_transfer
#print axioms reset_bound
#print axioms reset_actual
#print axioms different_states
end Witness
