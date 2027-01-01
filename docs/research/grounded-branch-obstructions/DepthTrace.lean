import Mathlib

open scoped BigOperators Matrix

namespace PeakTree

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Inverse of grounded incidence has a one at each grounded ancestor. -/
def ancestorMatrix (ancestors : ι → Finset ι) : Matrix ι ι ℝ :=
  fun i j => if j ∈ ancestors i then 1 else 0

theorem trace_ancestor_gram (ancestors : ι → Finset ι) :
    (ancestorMatrix ancestors * (ancestorMatrix ancestors)ᵀ).trace =
      ∑ i, ((ancestors i).card : ℝ) := by
  rw [Matrix.trace]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Matrix.diag_apply, Matrix.mul_apply, Matrix.transpose_apply, ancestorMatrix]
  have h (j : ι) : (if j ∈ ancestors i then (1 : ℝ) else 0) *
      (if j ∈ ancestors i then (1 : ℝ) else 0) = if j ∈ ancestors i then 1 else 0 := by
    by_cases hj : j ∈ ancestors i <;> simp [hj]
  simp [h]

#print axioms trace_ancestor_gram

end PeakTree
