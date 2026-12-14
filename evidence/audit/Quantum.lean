import Lean

-- Components share a denominator. All equalities are for integer numerators.
namespace QuantumAudit

def norm2 (x y : Int) := x*x + y*y

theorem rotation (c s x y : Int) :
    norm2 (c*x - s*y) (s*x + c*y) = norm2 c s * norm2 x y := by
  simp only [norm2, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add]
  simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]
  omega

theorem scaled (c s d x y : Int) (unit : norm2 c s = d*d) :
    norm2 (c*x - s*y) (s*x + c*y) = d*d * norm2 x y := by
  rw [rotation, unit]

-- a+ib and u+iv are the complex amplitudes at one detector cell.
def bright (a b u v : Int) := norm2 (a+u) (b+v)
def dark (a b u v : Int) := norm2 (a-u) (b-v)
def tagged (a b u v : Int) := norm2 a b + norm2 u v

theorem pair (a b u v : Int) :
    bright a b u v + dark a b u v = 2 * tagged a b u v ∧
    bright a b u v - dark a b u v = 4 * (a*u+b*v) := by
  simp only [bright, dark, tagged, norm2, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add]
  rw [Int.mul_comm u a, Int.mul_comm v b]
  omega

theorem balanced (a b : Int) :
    bright a b a b = 4 * norm2 a b ∧
    tagged a b a b = 2 * norm2 a b ∧ dark a b a b = 0 := by
  have h := pair a b a b
  unfold tagged norm2 at *
  omega

-- The tag components g/d and h/d form a unit vector for d ≠ 0.
theorem overlap (a b u v g h d : Int) (unit : norm2 g h = d*d) :
    norm2 (d*a+g*u) (d*b+g*v) + norm2 (h*u) (h*v) =
    d*d * tagged a b u v + 2 * (d*g*(a*u+b*v)) := by
  have hu := congrArg (fun k => k*(u*u+v*v)) unit
  rw [show 2*(d*g*(a*u+b*v)) = d*g*(a*u+b*v) + d*g*(a*u+b*v) by omega]
  simp only [tagged, norm2, Int.add_mul, Int.mul_add] at *
  simp only [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] at *
  omega

-- Equal magnitudes alone do not fix the phase.
theorem quadrature :
    norm2 1 0 = norm2 0 1 ∧
    bright 1 0 0 1 = 2 ∧ tagged 1 0 0 1 = 2 ∧ dark 1 0 0 1 = 2 := by decide

#print axioms rotation
#print axioms scaled
#print axioms pair
#print axioms balanced
#print axioms overlap
#print axioms quadrature
end QuantumAudit
