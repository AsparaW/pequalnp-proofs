import PEqualNP.Defs

/-!
# L-meta-54618

The 4 by 6 bipartite graph with mask 287738, in 13 fan-in-two AND/OR gates.
Inputs are the 4 left wires and the 6 right wires; gate j drives wire 10 + j.
-/

namespace PEqualNP.Outside.L_meta_54618

open PEqualNP.CircuitLowerBounds PEqualNP.MetaComplexity
open PEqualNP.Represents

/-- Gate from a code: 0 is AND, 1 is OR. -/
def asGate (t : ℕ × ℕ × ℕ) : Gate :=
  if t.1 = 0 then ⟨GateOp.and, [t.2.1, t.2.2]⟩ else ⟨GateOp.or, [t.2.1, t.2.2]⟩

/-- The gate list. -/
def codes : List (ℕ × ℕ × ℕ) := [
   (1, 9, 8),
   (1, 3, 1),
   (1, 6, 5),
   (0, 0, 10),
   (0, 4, 11),
   (1, 2, 1),
   (0, 15, 12),
   (1, 13, 14),
   (1, 7, 5),
   (1, 17, 16),
   (1, 0, 1),
   (0, 18, 20),
   (1, 21, 19)
]

/-- The circuit, with output wire 22. -/
def C : Circuit := ⟨codes.map asGate, 22⟩

/-- Every gate is AND or OR. -/
theorem monotone : Monotone2 C := by
  intro g hg
  obtain ⟨⟨o, i, j⟩, _, rfl⟩ := List.mem_map.mp (show g ∈ codes.map asGate from hg)
  unfold asGate
  split
  · simp
  · simp

/-- 13 gates. -/
theorem size_le : C.size ≤ 13 := by
  decide

/-- It represents the graph of mask 287738. -/
theorem represents :
    Represents (fun (u : Fin 4) (v : Fin 6) => (287738 : ℕ).testBit (6 * u.val + v.val)) C := by
  decide

end PEqualNP.Outside.L_meta_54618

open PEqualNP.CircuitLowerBounds PEqualNP.MetaComplexity PEqualNP.Represents
open PEqualNP.Outside.L_meta_54618

theorem PEqualNP.Outside.L_meta_54618 :
    RepSizeAtMost (fun (u : Fin 4) (v : Fin 6) => (287738 : ℕ).testBit (6 * u.val + v.val)) 13 :=
  ⟨C, monotone, size_le, represents⟩
