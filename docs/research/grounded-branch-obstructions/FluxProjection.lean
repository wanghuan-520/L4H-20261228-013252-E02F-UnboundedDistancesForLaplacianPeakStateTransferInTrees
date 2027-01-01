import Mathlib

open scoped BigOperators

namespace PeakTree

variable {ι : Type*} [Fintype ι]

/-- The flux condition in the direct sum of the Dirichlet eigenspaces. -/
def flux (g x : ι → ℝ) : ℝ := ∑ i, g i * x i

/-- Orthogonal projection onto the subspace orthogonal to the flux vector. -/
noncomputable def removeFlux (g x : ι → ℝ) (i : ι) : ℝ :=
  x i - (flux g x / flux g g) * g i

private theorem flux_sub_smul (g x y : ι → ℝ) (a : ℝ) :
    flux g (fun i => x i - a * y i) = flux g x - a * flux g y := by
  simp only [flux, mul_sub, Finset.sum_sub_distrib, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem removeFlux_flux (g x : ι → ℝ) (hg : flux g g ≠ 0) :
    flux g (removeFlux g x) = 0 := by
  rw [show flux g (removeFlux g x) = flux g x - (flux g x / flux g g) * flux g g
      from flux_sub_smul g x g _]
  field_simp
  ring

theorem removeFlux_fixes (g x : ι → ℝ) (hx : flux g x = 0) :
    removeFlux g x = x := by
  ext i
  simp [removeFlux, hx]

theorem removeFlux_remainder_orthogonal (g x y : ι → ℝ) (hy : flux g y = 0) :
    flux (fun i => x i - removeFlux g x i) y = 0 := by
  calc
    _ = (flux g x / flux g g) * flux g y := by
      simp only [flux, removeFlux, sub_sub_cancel, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = 0 := by rw [hy, mul_zero]

theorem flux_self_pos (g : ι → ℝ) (i : ι) (hi : g i ≠ 0) :
    0 < flux g g := by
  exact Finset.sum_pos' (fun j _ => mul_self_nonneg (g j))
    ⟨i, Finset.mem_univ _, mul_self_pos.mpr hi⟩

theorem removeFlux_cross_negative [DecidableEq ι] (g : ι → ℝ) {i j : ι}
    (hij : i ≠ j) (hi : 0 < g i) (hj : 0 < g j) :
    removeFlux g (fun k => if j = k then 1 else 0) i < 0 := by
  have hnorm := flux_self_pos g j (ne_of_gt hj)
  have hs : flux g (fun k => if j = k then 1 else 0) = g j := by
    simp [flux, mul_ite]
  rw [removeFlux, ite_eq_right (Ne.symm hij), hs, zero_sub]
  exact neg_lt_zero.mpr (mul_pos (div_pos hj hnorm) hi)

#print axioms removeFlux_flux
#print axioms removeFlux_remainder_orthogonal
#print axioms removeFlux_cross_negative

end PeakTree
