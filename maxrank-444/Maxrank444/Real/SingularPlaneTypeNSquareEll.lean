module

public import Maxrank444.Real.SingularPlaneTypeNSquares
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Tactic

/-!
# Real eigenframes for common-square pencils

The spectral statements return invertible real eigenframes in the convention
used by `projective_pencil_realDiag_hasRankLe_four`.

For the completion, choose `P = r w` and
`U = r (k₀ b₁ + k₁ b₀ + f₀ a) + ℓ (k₁ b₁ + f₁ a)`.
The two free coefficients `f₀,f₁` independently prescribe the middle
coefficients of the residual cubic. Its endpoint coefficients are fixed.
Explicit real factors therefore give a finite completion. When its constant
coefficient vanishes, the residual has a factor `ℓ`; the rank certificates
at `ℓ = 0` supply the two-dimensional eigenspace required for diagonalization.
A projective coordinate change handles the possible simple root at infinity.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial Module

private theorem eigenframe_of_independent (M : BorderMatrix4)
    (v : Fin 4 → BorderVector4) (d : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ v)
    (he : ∀ i, M *ᵥ v i = d i • v i) :
    ∃ S : BorderMatrix4, S.det ≠ 0 ∧ S⁻¹ * M * S = diagonal d := by
  let S : BorderMatrix4 := fun i j ↦ v j i
  have hs : IsUnit S := Matrix.linearIndependent_col_iff_isUnit.mp hv
  have hd : S.det ≠ 0 := ((Matrix.isUnit_iff_isUnit_det S).mp hs).ne_zero
  have hm : M * S = S * diagonal d := by
    ext i j
    rw [Matrix.mul_apply, Matrix.mul_diagonal]
    simpa only [S, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, mul_comm] using
      congrFun (he j) i
  refine ⟨S, hd, ?_⟩
  rw [Matrix.mul_assoc, hm, ← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul S (isUnit_iff_ne_zero.mpr hd), Matrix.one_mul]

/-- Four distinct real characteristic roots give a real eigenframe. -/
public theorem real_4x4_diag_of_four_distinct_roots
    (M : BorderMatrix4) (r : Fin 4 → ℝ) (hr : Function.Injective r)
    (hroot : ∀ i, M.charpoly.IsRoot (r i)) :
    ∃ S : BorderMatrix4, S.det ≠ 0 ∧ S⁻¹ * M * S = diagonal r := by
  have hh : ∀ i, Module.End.HasEigenvalue M.toLin' (r i) := by
    intro i
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']
    exact hroot i
  choose v hv using fun i ↦ (hh i).exists_hasEigenvector
  exact eigenframe_of_independent M v r
    (Module.End.eigenvectors_linearIndependent' M.toLin' r hr v hv)
    (fun i ↦ (hv i).apply_eq_smul)

private theorem eigenframe_of_dimensions (M : BorderMatrix4)
    (r : Fin 3 → ℝ) (hr : Function.Injective r) (n : Fin 3 → ℕ)
    (hn : ∑ i, n i = 4)
    (hdim : ∀ i, n i ≤ finrank ℝ (Module.End.eigenspace M.toLin' (r i))) :
    ∃ S : BorderMatrix4, ∃ d : Fin 4 → ℝ,
      S.det ≠ 0 ∧ S⁻¹ * M * S = diagonal d := by
  choose v hv using fun i ↦ exists_linearIndependent_of_le_finrank (hdim i)
  let w : (i : Fin 3) → Fin (n i) → BorderVector4 := fun i j ↦ v i j
  have hw (i) : LinearIndependent ℝ (w i) :=
    (hv i).map' _ (Submodule.ker_subtype _)
  have hspan (i) : Submodule.span ℝ (Set.range (w i)) ≤
      Module.End.eigenspace M.toLin' (r i) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨j, rfl⟩
    exact (v i j).property
  have hind := (Module.End.eigenspaces_iSupIndep M.toLin').comp hr
  have hli : LinearIndependent ℝ (fun x : (Σ i, Fin (n i)) ↦ w x.1 x.2) := by
    apply linearIndependent_iUnion_finite hw
    intro i t _ hi
    exact (hind.disjoint_biSup hi).mono (hspan i)
      (iSup_mono fun j ↦ iSup_mono fun _ ↦ hspan j)
  let e : (Σ i, Fin (n i)) ≃ Fin 4 := Fintype.equivFinOfCardEq (by
    simpa only [Fintype.card_sigma, Fintype.card_fin] using hn)
  obtain ⟨S, hS, hd⟩ := eigenframe_of_independent M
    (fun i ↦ w (e.symm i).1 (e.symm i).2) (fun i ↦ r (e.symm i).1)
    (hli.comp _ e.symm.injective) (fun i ↦
      Module.End.mem_eigenspace_iff.mp (v (e.symm i).1 (e.symm i).2).property)
  exact ⟨S, _, hS, hd⟩

/-- A double real root with nullity at least two, and two other distinct
real roots, give four independent eigenvectors. The nullity assumption is on
`ker (M - r₀ I)`, expressed as the corresponding eigenspace. -/
public theorem real_4x4_diag_of_double_nullity2_two_simple
    (M : BorderMatrix4) (r : Fin 3 → ℝ) (hr : Function.Injective r)
    (hchar : M.charpoly = (X - C (r 0)) ^ 2 * (X - C (r 1)) * (X - C (r 2)))
    (hnull : 2 ≤ finrank ℝ (Module.End.eigenspace M.toLin' (r 0))) :
    ∃ S : BorderMatrix4, ∃ d : Fin 4 → ℝ,
      S.det ≠ 0 ∧ S⁻¹ * M * S = diagonal d := by
  have he (i : Fin 3) : Module.End.HasEigenvalue M.toLin' (r i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']
    fin_cases i <;> simp [hchar, Polynomial.IsRoot]
  have hp (i : Fin 3) : 1 ≤ finrank ℝ (Module.End.eigenspace M.toLin' (r i)) :=
    Module.End.pos_finrank_genEigenspace_of_hasEigenvalue (he i) (by decide : 0 < 1)
  apply eigenframe_of_dimensions M r hr ![2, 1, 1] (by decide)
  intro i
  fin_cases i
  · exact hnull
  · exact hp 1
  · exact hp 2

/-- Rank-nullity in the matrix convention used by the pencil lemmas. -/
public theorem real_4x4_eigenspace_dim_of_rank_le_two
    (M : BorderMatrix4) (r : ℝ) (h : (M - r • (1 : BorderMatrix4)).rank ≤ 2) :
    2 ≤ finrank ℝ (Module.End.eigenspace M.toLin' r) := by
  have he : Module.End.eigenspace M.toLin' r =
      LinearMap.ker (M - r • (1 : BorderMatrix4)).mulVecLin := by
    ext v
    simp only [Module.End.mem_eigenspace_iff, LinearMap.mem_ker,
      Matrix.mulVecLin_apply, Matrix.toLin'_apply, Matrix.sub_mulVec,
      Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero]
  rw [he]
  have hn := (M - r • (1 : BorderMatrix4)).mulVecLin.finrank_range_add_finrank_ker
  change (M - r • (1 : BorderMatrix4)).rank + _ = _ at hn
  simp only [Module.finrank_pi, Fintype.card_fin] at hn
  omega

/-- In the third branch of R49 §4, proportional columns give rank at most
 two at the double-root point. No invertibility hypothesis is needed. -/
public theorem typeNSquareEllMatrix_rank_at_k_zero
    (C : Matrix (Fin 2) (Fin 2) ℝ) (b P : Fin 2 → ℝ) (t j m : ℝ) :
    (typeNSquareEllMatrix C 0 b (t • b) P 0 j m).rank ≤ 2 := by
  let A : Matrix (Fin 4) (Fin 2) ℝ := !![b 0, 0; b 1, 0; 0, 0; 0, 1]
  let B : Matrix (Fin 2) (Fin 4) ℝ := !![0, 0, 1, t; P 0, P 1, j, m]
  have he : typeNSquareEllMatrix C 0 b (t • b) P 0 j m = A * B := by
    ext i j
    simp only [Matrix.mul_apply, Fin.sum_univ_two]
    fin_cases i <;> fin_cases j <;> simp [A, B, typeNSquareEllMatrix, mul_comm]
  rw [he]
  exact (Matrix.rank_mul_le_left A B).trans (by simpa using Matrix.rank_le_card_width A)

private theorem eigenframe_of_pencil_double (G H : BorderMatrix4)
    (hg : G.det ≠ 0) (r : Fin 3 → ℝ) (hr : Function.Injective r)
    (hz : ∀ i, (r i • G - H).det = 0) (hrank : (H - r 0 • G).rank ≤ 2) :
    ∃ S : BorderMatrix4, ∃ d : Fin 4 → ℝ,
      S.det ≠ 0 ∧ S⁻¹ * (G⁻¹ * H) * S = diagonal d := by
  have hu := isUnit_iff_ne_zero.mpr hg
  have hm (t : ℝ) : (G⁻¹ * H) - t • (1 : BorderMatrix4) =
      G⁻¹ * (H - t • G) := by
    simp [Matrix.mul_sub, Matrix.nonsing_inv_mul G hu]
  have he (i : Fin 3) : Module.End.HasEigenvalue (G⁻¹ * H).toLin' (r i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot, Matrix.eval_charpoly]
    have hh : Matrix.scalar (Fin 4) (r i) - G⁻¹ * H = G⁻¹ * (r i • G - H) := by
      simp [Matrix.mul_sub, Matrix.nonsing_inv_mul G hu,
        Matrix.scalar, Matrix.smul_one_eq_diagonal]
    rw [hh, Matrix.det_mul, hz i, mul_zero]
  apply eigenframe_of_dimensions (G⁻¹ * H) r hr ![2, 1, 1] (by decide)
  intro i
  fin_cases i
  · apply real_4x4_eigenspace_dim_of_rank_le_two
    rw [hm]
    exact (Matrix.rank_mul_le_right _ _).trans hrank
  · exact Module.End.pos_finrank_genEigenspace_of_hasEigenvalue (he 1) (by decide : 0 < 1)
  · exact Module.End.pos_finrank_genEigenspace_of_hasEigenvalue (he 2) (by decide : 0 < 1)

private theorem projective_double (A B : BorderMatrix4) (α β γ δ : ℝ)
    (hc : α * δ - β * γ ≠ 0)
    (hg : (α • A + β • B).det ≠ 0)
    (r : Fin 3 → ℝ) (hr : Function.Injective r)
    (hz : ∀ i, (r i • (α • A + β • B) - (γ • A + δ • B)).det = 0)
    (hk : ((γ • A + δ • B) - r 0 • (α • A + β • B)).rank ≤ 2) :
    HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 4 := by
  obtain ⟨S, d, hs, hd⟩ := eigenframe_of_pencil_double _ _ hg r hr hz hk
  exact projective_pencil_realDiag_hasRankLe_four A B S d α β γ δ hc hg hs
    (by simpa only [Matrix.mul_assoc] using hd)

private theorem projective_simple (A B : BorderMatrix4) (α β γ δ : ℝ)
    (hc : α * δ - β * γ ≠ 0)
    (hg : (α • A + β • B).det ≠ 0)
    (r : Fin 4 → ℝ) (hr : Function.Injective r)
    (hz : ∀ i, (r i • (α • A + β • B) - (γ • A + δ • B)).det = 0) :
    HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 4 := by
  let G := α • A + β • B
  let H := γ • A + δ • B
  have hu := isUnit_iff_ne_zero.mpr hg
  have he (i) : (G⁻¹ * H).charpoly.IsRoot (r i) := by
    rw [Polynomial.IsRoot, Matrix.eval_charpoly]
    have hh : Matrix.scalar (Fin 4) (r i) - G⁻¹ * H = G⁻¹ * (r i • G - H) := by
      simp [Matrix.mul_sub, Matrix.nonsing_inv_mul G hu,
        Matrix.scalar, Matrix.smul_one_eq_diagonal]
    rw [hh, Matrix.det_mul, hz i, mul_zero]
  obtain ⟨S, hs, hd⟩ := real_4x4_diag_of_four_distinct_roots (G⁻¹ * H) r hr he
  exact projective_pencil_realDiag_hasRankLe_four A B S r α β γ δ hc hg hs
    (by simpa only [Matrix.mul_assoc] using hd)

/-- Linearity of the normal form in its binary coefficients. -/
public theorem typeNSquareEllMatrix_pencil
    (C : Matrix (Fin 2) (Fin 2) ℝ) (b U P : Fin 2 → Fin 2 → ℝ)
    (k j m : Fin 2 → ℝ) (r l : ℝ) :
    r • typeNSquareEllMatrix C 0 (b 0) (U 0) (P 0) (k 0) (j 0) (m 0) +
      l • typeNSquareEllMatrix C 1 (b 1) (U 1) (P 1) (k 1) (j 1) (m 1) =
    typeNSquareEllMatrix C l (r • b 0 + l • b 1) (r • U 0 + l • U 1)
      (r • P 0 + l • P 1) (r*k 0+l*k 1) (r*j 0+l*j 1) (r*m 0+l*m 1) := by
  ext i t
  fin_cases i <;> fin_cases t <;>
    simp [typeNSquareEllMatrix, Matrix.add_apply]

private theorem mixed_pencil (A B : BorderMatrix4) (x : ℝ) :
    x • (A + (2 : ℝ) • B) - B = x • A + (2*x-1) • B := by
  ext i j
  simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

private theorem double_factor_pencil (A B : BorderMatrix4) (D : ℝ)
    (hd : ∀ r l : ℝ, (r • A + l • B).det =
      l^2 * (if D = 0 then r*(r-l) else D*(l^2-r^2)))
    (hk : A.rank ≤ 2) : HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 4 := by
  by_cases hD : D = 0
  · have hg : (A + (2 : ℝ) • B).det ≠ 0 := by
      have hh := hd 1 2
      norm_num [hD] at hh
      linarith
    apply projective_double A B 1 2 0 1 (by norm_num) (by simpa using hg)
      ![(1/2:ℝ), 0, 1]
    · intro i j hij
      fin_cases i <;> fin_cases j <;> norm_num at *
    · intro i
      simp only [one_smul, zero_smul, zero_add]
      rw [mixed_pencil, hd]
      fin_cases i <;> norm_num [hD]
    · have hh : B - (1/2:ℝ) • (A + (2 : ℝ) • B) = (-1/2:ℝ) • A := by
        ext i j
        simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
        ring
      simpa only [one_smul, zero_smul, zero_add, Matrix.cons_val_zero, hh,
        Matrix.rank_smul_of_mem_nonZeroDivisors A
          (mem_nonZeroDivisors_of_ne_zero (by norm_num : (-1/2:ℝ) ≠ 0))] using hk
  · have hg : B.det ≠ 0 := by
      rw [show B.det = D by simpa [hD] using hd 0 1]
      exact hD
    apply projective_double A B 0 1 1 0 (by norm_num) (by simpa using hg)
      ![0, 1, -1]
    · intro i j hij
      fin_cases i <;> fin_cases j <;> norm_num at *
    · intro i
      have hh (x : ℝ) : x • B - A = (-1:ℝ) • A + x • B := by module
      simp only [one_smul, zero_smul, zero_add, add_zero]
      rw [hh, hd]
      fin_cases i <;> norm_num [hD]
    · simpa using hk

private theorem simple_factor_pencil (A B : BorderMatrix4) (a D : ℝ) (ha : a ≠ 0)
    (hd : ∀ r l : ℝ, (r • A + l • B).det =
      if D = 0 then a*l*r*(r^2-l^2) else
        D*l*(l-a*D*r)*(l-2*(a*D)*r)*(l+(a/(2*D*(a*D)^2))*r)) :
    HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 4 := by
  by_cases hD : D = 0
  · have hg : (A + (2:ℝ) • B).det ≠ 0 := by
      have hh := hd 1 2
      norm_num [hD] at hh
      rw [hh]
      simp [ha]
    apply projective_simple A B 1 2 0 1 (by norm_num) (by simpa using hg)
      ![0, (1/2:ℝ), 1, (1/3:ℝ)]
    · intro i j hij
      fin_cases i <;> fin_cases j <;> norm_num at *
    · intro i
      simp only [one_smul, zero_smul, zero_add]
      rw [mixed_pencil, hd]
      fin_cases i <;> norm_num [hD]
  · let c := a*D
    let h := a/(2*D*c^2)
    have hpos : 0 < c*h := by
      have hh : c*h = 1/(2*D^2) := by dsimp [c, h]; field_simp
      rw [hh]
      positivity
    have hg : B.det ≠ 0 := by
      rw [show B.det = D by simpa [hD] using hd 0 1]
      exact hD
    apply projective_simple A B 0 1 1 0 (by norm_num) (by simpa using hg)
      ![0, -c, -2*c, h]
    · rcases mul_pos_iff.mp hpos with ⟨hcpos, hhpos⟩ | ⟨hcneg, hhneg⟩ <;>
        intro i j hij <;> fin_cases i <;> fin_cases j
      all_goals first | rfl | (dsimp at hij; linarith)
    · intro i
      have hh (x : ℝ) : x • B - A = (-1:ℝ) • A + x • B := by module
      simp only [one_smul, zero_smul, zero_add, add_zero]
      rw [hh, hd]
      simp only [hD, ite_false]
      fin_cases i <;> dsimp [h, c] <;> ring

private theorem exists_pairing (C : Matrix (Fin 2) (Fin 2) ℝ)
    (hc : C.det ≠ 0) (a : Fin 2 → ℝ) (ha : a ≠ 0) :
    ∃ w : Fin 2 → ℝ, dotProduct w (C.adjugate *ᵥ a) ≠ 0 := by
  have hu : IsUnit C.adjugate := (Matrix.isUnit_iff_isUnit_det _).mpr
    (isUnit_iff_ne_zero.mpr (by simpa [Matrix.det_adjugate] using hc))
  have hn : C.adjugate *ᵥ a ≠ 0 := by
    intro hz
    exact ha (Matrix.mulVec_injective_of_isUnit hu (by simpa using hz))
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hn
  refine ⟨Pi.single i 1, ?_⟩
  simpa using hi

private def completionU (b : Fin 2 → Fin 2 → ℝ) (k : Fin 2 → ℝ)
    (a : Fin 2 → ℝ) (f : Fin 2 → ℝ) : Fin 2 → Fin 2 → ℝ :=
  ![k 0 • b 1 + k 1 • b 0 + f 0 • a, k 1 • b 1 + f 1 • a]

private def ellPencil (C : Matrix (Fin 2) (Fin 2) ℝ)
    (b U : Fin 2 → Fin 2 → ℝ) (w : Fin 2 → ℝ) (k j m : Fin 2 → ℝ) :
    Tensor3 ℝ 4 4 2 :=
  ![typeNSquareEllMatrix C 0 (b 0) (U 0) w (k 0) (j 0) (m 0),
    typeNSquareEllMatrix C 1 (b 1) (U 1) 0 (k 1) (j 1) (m 1)]

private theorem programmed_det (C : Matrix (Fin 2) (Fin 2) ℝ)
    (b : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ) (a w : Fin 2 → ℝ)
    (f : Fin 2 → ℝ) (r l : ℝ) :
    let N := ellPencil C b (completionU b k a f) w k j m
    (r • N 0 + l • N 1).det = l *
      (k 0 * dotProduct w (C.adjugate *ᵥ b 0) * r^3 +
      (-k 0*j 0*C.det - f 0*dotProduct w (C.adjugate *ᵥ a)) * r^2*l +
      ((m 0-k 0*j 1-k 1*j 0)*C.det - f 1*dotProduct w (C.adjugate *ᵥ a)) * r*l^2 +
      (m 1-k 1*j 1)*C.det*l^3) := by
  change (r • typeNSquareEllMatrix C 0 (b 0) _ w _ _ _ +
    l • typeNSquareEllMatrix C 1 (b 1) _ 0 _ _ _).det = _
  have hh := typeNSquareEllMatrix_pencil C b (completionU b k a f) ![w, 0] k j m r l
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at hh
  rw [hh, typeNSquareEllMatrix_det]
  simp [completionU, Matrix.mulVec_add, Matrix.mulVec_sub, Matrix.mulVec_smul,
    smul_add, smul_smul]
  ring_nf
  simp

private theorem scalar_completion
    (N : (Fin 2 → ℝ) → Tensor3 ℝ 4 4 2) (A L K D p : ℝ) (hp : p ≠ 0)
    (hd : ∀ f r l, (r • N f 0 + l • N f 1).det =
      l*(A*r^3+(L-f 0*p)*r^2*l+(K-f 1*p)*r*l^2+D*l^3))
    (hk : A = 0 → ∀ f, (N f 0).rank ≤ 2) :
    ∃ f, HasRankLe (N f) 4 := by
  have hN (f) : (![N f 0, N f 1] : Tensor3 ℝ 4 4 2) = N f := by
    funext i
    fin_cases i <;> rfl
  by_cases hA : A = 0
  · let f : Fin 2 → ℝ := ![(L-(if D=0 then 1 else -D))/p,
      (K-(if D=0 then -1 else 0))/p]
    refine ⟨f, ?_⟩
    rw [← hN f]
    apply double_factor_pencil _ _ D _ (hk hA f)
    intro r l
    rw [hd]
    dsimp [f]
    by_cases hD : D = 0 <;> simp only [hA, hD, ite_true, ite_false]
    all_goals field_simp
    all_goals ring
  · let c := A*D
    let h := A/(2*D*c^2)
    let f : Fin 2 → ℝ := ![(L-(if D=0 then 0 else D*(2*c^2-3*c*h)))/p,
      (K-(if D=0 then -A else D*(h-3*c)))/p]
    refine ⟨f, ?_⟩
    rw [← hN f]
    apply simple_factor_pencil _ _ A D hA
    intro r l
    rw [hd]
    dsimp [f, c, h]
    by_cases hD : D = 0 <;> simp only [hD, ite_true, ite_false]
    all_goals field_simp
    all_goals ring

private theorem ell_completion (C : Matrix (Fin 2) (Fin 2) ℝ) (hc : C.det ≠ 0)
    (b : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ) :
    ∃ U w, HasRankLe (ellPencil C b U w k j m) 4 := by
  obtain ⟨a, ha, hcase⟩ : ∃ a : Fin 2 → ℝ, a ≠ 0 ∧ (b 0 = 0 ∨ a = b 0) := by
    by_cases hb : b 0 = 0
    · refine ⟨![1, 0], ?_, Or.inl hb⟩
      intro hh
      have hz := congrFun hh 0
      norm_num at hz
    · exact ⟨b 0, hb, Or.inr rfl⟩
  obtain ⟨w, hp⟩ := exists_pairing C hc a ha
  let N := fun f ↦ ellPencil C b (completionU b k a f) w k j m
  let A := k 0 * dotProduct w (C.adjugate *ᵥ b 0)
  have hk : A = 0 → ∀ f, (N f 0).rank ≤ 2 := by
    intro hA f
    by_cases hb : b 0 = 0
    · simpa only [N, ellPencil, Matrix.cons_val_zero, hb] using
        typeNSquareEllMatrix_rank_at_b_zero C (completionU b k a f 0) w (k 0) (j 0) (m 0)
    · have hae : a = b 0 := hcase.resolve_left hb
      have hk0 : k 0 = 0 := (mul_eq_zero.mp hA).resolve_right (hae ▸ hp)
      have hh : completionU b k a f 0 = (k 1 + f 0) • b 0 := by
        simp [completionU, hk0, hae, add_smul]
      simpa only [N, ellPencil, Matrix.cons_val_zero, hh, hk0] using
        typeNSquareEllMatrix_rank_at_k_zero C (b 0) w (k 1 + f 0) (j 0) (m 0)
  obtain ⟨f, hf⟩ := scalar_completion N A (-k 0*j 0*C.det)
    ((m 0-k 0*j 1-k 1*j 0)*C.det) ((m 1-k 1*j 1)*C.det)
    (dotProduct w (C.adjugate *ᵥ a)) hp (programmed_det C b k j m a w) hk
  exact ⟨completionU b k a f, w, hf⟩

/-- A corrected rank-four pencil with its two endpoint matrices exposed. -/
public theorem ell_completion_pencil (C : Matrix (Fin 2) (Fin 2) ℝ) (hc : C.det ≠ 0)
    (b : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ) :
    ∃ (U : Fin 2 → Fin 2 → ℝ) (w : Fin 2 → ℝ), HasRankLe
      (![typeNSquareEllMatrix C 0 (b 0) (U 0) w (k 0) (j 0) (m 0),
         typeNSquareEllMatrix C 1 (b 1) (U 1) 0 (k 1) (j 1) (m 1)] :
        Tensor3 ℝ 4 4 2) 4 := ell_completion C hc b k j m


/-- The endpoints in `(r,ℓ)` coordinates followed by the two fixed square borders. -/
public def typeNSquareEllTensor (C : Matrix (Fin 2) (Fin 2) ℝ)
    (b U P : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ) : Tensor3 ℝ 4 4 4 :=
  ![typeNSquareEllMatrix C 0 (b 0) (U 0) (P 0) (k 0) (j 0) (m 0),
    typeNSquareEllMatrix C 1 (b 1) (U 1) (P 1) (k 1) (j 1) (m 1),
    squareBorder 1 0 1 0, squareBorder 0 1 0 1]

/-- R49 §4, all three branches with invertible `C`. The freely chosen borders
produce a regular real diagonalizable pencil, including semisimple double roots. -/
public theorem typeN_square_d_eq_ell_hasRankLe_eight
    (C : Matrix (Fin 2) (Fin 2) ℝ) (hc : C.det ≠ 0)
    (b : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ) :
    ∃ U P : Fin 2 → Fin 2 → ℝ,
      HasRankLe (typeNSquareEllTensor C b U P k j m) 8 := by
  obtain ⟨U, w, hp⟩ := ell_completion C hc b k j m
  have hz : squareBorder 0 0 0 0 = 0 := by
    ext i t
    fin_cases i <;> fin_cases t <;> rfl
  refine ⟨U, ![w, 0], ?_⟩
  apply squareBorder_pencil_hasRankLe_eight _ _ 0 0 0 0
  simpa only [Pi.zero_apply, hz, add_zero, ellPencil,
    Matrix.cons_val_zero, Matrix.cons_val_one] using hp



end Maxrank444.Real

namespace Maxrank444.Real

public theorem typeN_square_d_eq_ell_arbitrary_border_hasRankLe_eight
    (C : Matrix (Fin 2) (Fin 2) ℝ) (hc : C.det ≠ 0)
    (b U₀ P₀ : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ) :
    HasRankLe (typeNSquareEllTensor C b U₀ P₀ k j m) 8 := by
  obtain ⟨U, w, hp⟩ := ell_completion C hc b k j m
  apply squareBorder_pencil_hasRankLe_eight _ _
    (fun i ↦ U i 0 - U₀ i 0)
    (fun i ↦ U i 1 - U₀ i 1)
    (fun i ↦ (![w, 0] : Fin 2 → Fin 2 → ℝ) i 0 - P₀ i 0)
    (fun i ↦ (![w, 0] : Fin 2 → Fin 2 → ℝ) i 1 - P₀ i 1)
  convert hp using 1
  ext i r s
  fin_cases i <;>
    fin_cases r <;> fin_cases s <;>
    simp [ellPencil, typeNSquareEllMatrix, squareBorder]


end Maxrank444.Real
