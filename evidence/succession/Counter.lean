namespace Counter

-- The sampled policy at generation 751 of run 3002.
-- 0010000111101101 | 0563 0257 | 11 | 01212020
-- Both storage bits are enabled. The low bit selects the forecast row.
-- Only the transition table and update gate influence the next state.
structure Memory where
  high : Bool
  low : Bool
  deriving DecidableEq

structure Clue where
  x : Bool
  y : Bool
  z : Bool

def bit (b : Bool) : Nat := if b then 1 else 0
def proposal : List Nat := [0,0,1,0,0,0,0,1, 1,1,1,0,1,1,0,1]
def gate : List Nat := [0,1,2,1,2,0,2,0]

-- This is the table lookup used by the simulator. A gate digit's high
-- bit sets the new high bit. Its low bit tells the old low bit to toggle.
def update (m : Memory) (c : Clue) : Memory :=
  let obs := 4 * bit c.x + 2 * bit c.y + bit c.z
  let v := (proposal.get? (8 * bit m.low + obs)).getD 0 == 1
  let key := 4 * bit m.high + 2 * bit c.y + bit (v != m.low)
  let a := (gate.get? key).getD 0
  ⟨a / 2 == 1, m.low != (a % 2 == 1)⟩

-- Independent specification of an ordered, saturating confidence counter.
inductive Level where
  | strongEcho | weakEcho | weakParity | strongParity
  deriving DecidableEq

def encode : Level → Memory
  | .strongEcho   => ⟨true, true⟩    -- 3
  | .weakEcho     => ⟨false, true⟩   -- 1
  | .weakParity   => ⟨false, false⟩  -- 0, initial state
  | .strongParity => ⟨true, false⟩   -- 2

def towardEcho : Level → Level
  | .strongEcho   => .strongEcho
  | .weakEcho     => .strongEcho
  | .weakParity   => .weakEcho
  | .strongParity => .weakParity

def towardParity : Level → Level
  | .strongEcho   => .weakEcho
  | .weakEcho     => .weakParity
  | .weakParity   => .strongParity
  | .strongParity => .strongParity

def step (s : Level) (c : Clue) : Level :=
  if c.y then
    if c.x == c.z then towardEcho s else towardParity s
  else s

-- All four states and all eight observations, including both saturations.
theorem step_agrees (s : Level) (c : Clue) :
    update (encode s) c = encode (step s c) := by
  rcases c with ⟨x,y,z⟩
  cases s <;> cases x <;> cases y <;> cases z <;> decide

theorem holds (m : Memory) (x z : Bool) :
    update m ⟨x,false,z⟩ = m := by
  rcases m with ⟨h,l⟩
  cases h <;> cases l <;> cases x <;> cases z <;> decide

def changes (a b : Memory) : Nat :=
  bit (a.high != b.high) + bit (a.low != b.low)

theorem gray_step (m : Memory) (c : Clue) :
    changes m (update m c) ≤ 1 := by
  rcases m with ⟨h,l⟩
  rcases c with ⟨x,y,z⟩
  cases h <;> cases l <;> cases x <;> cases y <;> cases z <;> decide

def run (m : Memory) : List Clue → Memory
  | [] => m
  | c :: cs => run (update m c) cs

def walk (s : Level) : List Clue → Level
  | [] => s
  | c :: cs => walk (step s c) cs

theorem histories (s : Level) (cs : List Clue) :
    run (encode s) cs = encode (walk s cs) := by
  induction cs generalizing s with
  | nil => rfl
  | cons c cs ih => rw [run, walk, step_agrees, ih]

theorem from_birth (cs : List Clue) :
    run ⟨false,false⟩ cs = encode (walk .weakParity cs) :=
  histories .weakParity cs

-- If the mimicking one-bit policy changes state at most once in each
-- of 16 waves, it saves at least 48 credits relative to the shadow bill.
theorem disconnected_charge (single shadow : Nat) (cap : single ≤ 16) :
    64 + single + 48 ≤ 128 + shadow := by
  have h : 64 + single + 48 ≤ 64 + 16 + 48 :=
    Nat.add_le_add (Nat.add_le_add (Nat.le_refl _) cap) (Nat.le_refl _)
  exact Nat.le_trans h (Nat.le_add_right 128 shadow)

#print axioms step_agrees
#print axioms holds
#print axioms gray_step
#print axioms histories
#print axioms from_birth
#print axioms disconnected_charge
end Counter
