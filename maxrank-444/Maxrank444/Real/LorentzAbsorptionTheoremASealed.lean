module

public import Maxrank444.Real.LorentzAbsorptionTheoremARank8
import Mathlib.LinearAlgebra.Vandermonde

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Lorentz
open Matrix Polynomial
open scoped BigOperators

private theorem spectral_krylov (F S V : Mat) (ev x : Vec)
    (hSV : S * V = 1) (hF : F = S * diagonal ev * V) :
    Div443.realKrylov F x = S * (diagonal (V *ᵥ x) * vandermonde ev) := by
  have hVS : V * S = 1 := mul_eq_one_comm.mp hSV
  have hFS : S * diagonal ev = F * S := by
    rw [hF]
    simp only [Matrix.mul_assoc, hVS, Matrix.mul_one]
  have hx : S *ᵥ (V *ᵥ x) = x := by
    rw [Matrix.mulVec_mulVec, hSV, Matrix.one_mulVec]
  ext i j
  change ((F ^ j.val) *ᵥ x) i = _
  conv_lhs => rw [← hx, Matrix.mulVec_mulVec,
    ← SemiconjBy.pow_right hFS j.val, ← Matrix.mulVec_mulVec]
  simp [Matrix.diagonal_pow, Matrix.mulVec, dotProduct, Matrix.mul_apply,
    Matrix.diagonal_apply, Matrix.vandermonde, mul_comm]

/-- Cyclicity forces every spectral coordinate of the generator to be nonzero. -/
public theorem cyclic_spectral_coordinates_ne_zero
    (F S V : Mat) (ev u : Vec) (hSV : S * V = 1)
    (hF : F = S * diagonal ev * V)
    (hu : (Div443.realKrylov F u).det ≠ 0) :
    ∀ i, (V *ᵥ u) i ≠ 0 := by
  rw [spectral_krylov F S V ev u hSV hF,
    Matrix.det_mul, Matrix.det_mul, Matrix.det_diagonal] at hu
  intro i hi
  exact hu (by simp [Finset.prod_eq_zero (Finset.mem_univ i) hi])

private theorem basis_matrices (F : Mat) (b : Module.Basis (Fin 4) ℝ Vec)
    (ev : Vec) (hb : ∀ i, F *ᵥ b i = ev i • b i) :
    F = (Pi.basisFun ℝ (Fin 4)).toMatrix b * diagonal ev *
      b.toMatrix (Pi.basisFun ℝ (Fin 4)) := by
  let S := (Pi.basisFun ℝ (Fin 4)).toMatrix b
  let V := b.toMatrix (Pi.basisFun ℝ (Fin 4))
  have hSV : S * V = 1 := (Pi.basisFun ℝ (Fin 4)).toMatrix_mul_toMatrix_flip b
  have hcol (i j : Fin 4) : S i j = b j i := by
    simp [S, Module.Basis.toMatrix_apply]
  have hFS : F * S = S * diagonal ev := by
    ext i j
    rw [Matrix.mul_diagonal]
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct, hcol, mul_comm]
      using congrFun (hb j) i
  change F = S * diagonal ev * V
  rw [← hFS, Matrix.mul_assoc, hSV, Matrix.mul_one]

/-- Rescale the eigenbasis by the generator coordinates and move the
specified eigenline to index zero. -/
public theorem exists_normalized_eigenbasis
    (F : Mat) (u s : Vec) (μ : ℝ)
    (b : Module.Basis (Fin 4) ℝ Vec) (ev : Vec)
    (hb : ∀ i, F *ᵥ b i = ev i • b i)
    (hu : (Div443.realKrylov F u).det ≠ 0)
    (hs : s ≠ 0) (hFs : F *ᵥ s = μ • s) :
    ∃ (S : Matˣ) (e : Vec) (σ : ℝ),
      F = S.val * diagonal e * S.inv ∧
      S.inv *ᵥ u = (fun _ => 1) ∧ S.inv *ᵥ s = Pi.single 0 σ := by
  classical
  let b₀ := Pi.basisFun ℝ (Fin 4)
  let V := b.toMatrix b₀
  let U := b₀.toMatrix b
  have hUV : U * V = 1 := b₀.toMatrix_mul_toMatrix_flip b
  have hVU : V * U = 1 := mul_eq_one_comm.mp hUV
  have hF : F = U * diagonal ev * V := basis_matrices F b ev hb
  have hv (x : Vec) : V *ᵥ x = b.repr x := by
    change b.toMatrix (Pi.basisFun ℝ (Fin 4)) *ᵥ x = b.repr x
    have hp : ((Pi.basisFun ℝ (Fin 4)).repr x : Vec) = x := by
      ext i
      exact Pi.basisFun_repr ℝ (Fin 4) x i
    simpa only [hp] using (Pi.basisFun ℝ (Fin 4)).toMatrix_mulVec_repr b x
  have hc : ∀ i, b.repr u i ≠ 0 := by
    simpa only [hv] using cyclic_spectral_coordinates_ne_zero F U V ev u hUV hF hu
  have hi := simple_spectrum_of_cyclic_eigenbasis F u hu b ev hb
  have hcoord : diagonal ev *ᵥ (V *ᵥ s) = μ • (V *ᵥ s) := by
    have hh := congrArg (fun x => V *ᵥ x) hFs
    rw [hF] at hh
    simpa only [Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hVU,
      Matrix.one_mul, Matrix.mulVec_smul] using hh
  obtain ⟨j, hj⟩ : ∃ j, b.repr s j ≠ 0 := by
    by_contra hn
    apply hs
    apply b.repr.injective
    ext i
    simpa using not_exists.mp hn i
  have hμ : ev j = μ := by
    have hh := congrFun hcoord j
    simp only [Matrix.mulVec_diagonal, Pi.smul_apply, smul_eq_mul, hv] at hh
    exact mul_right_cancel₀ hj hh
  have hsupp : ∀ i, i ≠ j → b.repr s i = 0 := by
    intro i hij
    have hh := congrFun hcoord i
    simp only [Matrix.mulVec_diagonal, Pi.smul_apply, smul_eq_mul, hv] at hh
    exact (mul_eq_zero.mp (show (ev i - μ) * b.repr s i = 0 by nlinarith)).resolve_left
      (sub_ne_zero.mpr (fun he => hij (hi (he.trans hμ.symm))))
  let p := Equiv.swap (0 : Fin 4) j
  let q := b.reindex p
  let e : Vec := fun i => ev (p i)
  have hq (i : Fin 4) : F *ᵥ q i = e i • q i := by
    simpa [q, e, p, Module.Basis.reindex_apply] using hb (p i)
  have hqu (i : Fin 4) : q.repr u i ≠ 0 := by
    simpa [q, Module.Basis.repr_reindex, p] using hc (p i)
  let w : Fin 4 → ℝˣ := fun i => Units.mk0 (q.repr u i) (hqu i)
  let r := q.unitsSMul w
  have hr (i : Fin 4) : F *ᵥ r i = e i • r i := by
    simp only [r, Module.Basis.unitsSMul_apply, Units.smul_def,
      Matrix.mulVec_smul, hq, smul_smul]
    rw [mul_comm]
  let S := b₀.toMatrix r
  let W := r.toMatrix b₀
  have hSW : S * W = 1 := b₀.toMatrix_mul_toMatrix_flip r
  have hWS : W * S = 1 := mul_eq_one_comm.mp hSW
  let T : Matˣ := ⟨S, W, hSW, hWS⟩
  have hw (x : Vec) : W *ᵥ x = r.repr x := by
    change r.toMatrix (Pi.basisFun ℝ (Fin 4)) *ᵥ x = r.repr x
    have hp : ((Pi.basisFun ℝ (Fin 4)).repr x : Vec) = x := by
      ext i
      exact Pi.basisFun_repr ℝ (Fin 4) x i
    simpa only [hp] using (Pi.basisFun ℝ (Fin 4)).toMatrix_mulVec_repr r x
  refine ⟨T, e, r.repr s 0, basis_matrices F r e hr, ?_, ?_⟩
  · change W *ᵥ u = _
    rw [hw]
    ext i
    simp [r, Module.Basis.repr_unitsSMul, w, Units.smul_def, hqu i]
  · change W *ᵥ s = _
    rw [hw]
    ext i
    by_cases hi0 : i = 0
    · subst i
      simp
    · have hp : p i ≠ j := by
        intro hh
        apply hi0
        apply p.injective
        simpa [p] using hh
      simp [hi0, r, Module.Basis.repr_unitsSMul,
        q, Module.Basis.repr_reindex, p, hsupp (p i) hp]

private theorem krylov_smul_target (F : Mat) (u y : Vec) (α : ℝ) :
    Div443.krylovOperator F u (α • y) = α • Div443.krylovOperator F u y := by
  simp only [Div443.krylovOperator, Matrix.mulVec_smul, Pi.smul_apply,
    smul_eq_mul, mul_smul, Finset.smul_sum]

/-- The A6 frame determinant is homogeneous of degree four in its direction. -/
public theorem absorption_frame_smul (F Y : Mat) (u s : Vec) (α : ℝ) :
    Matrix.det (![u, Y *ᵥ (α • s),
      Div443.krylovOperator F u (Y *ᵥ (α • s)) *ᵥ (Y *ᵥ (α • s)), α • s] : Mat) =
    α^4 * Matrix.det (![u, Y *ᵥ s,
      Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s), s] : Mat) := by
  have he : (![u, Y *ᵥ (α • s),
      Div443.krylovOperator F u (Y *ᵥ (α • s)) *ᵥ (Y *ᵥ (α • s)), α • s] : Mat) =
      diagonal ![1, α, α^2, α] *
        (Matrix.of ![u, Y *ᵥ s, Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s), s] : Mat) := by
    ext i j
    fin_cases i <;>
      simp [Matrix.diagonal_mul, Matrix.mulVec_smul, krylov_smul_target,
        Matrix.smul_mulVec, smul_smul, pow_two]
  rw [he, Matrix.det_mul, Matrix.det_diagonal]
  change (∏ i : Fin 4, (![1, α, α^2, α] : Vec) i) *
    Matrix.det (![u, Y *ᵥ s, Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s), s] : Mat) = _
  rw [Fin.prod_univ_four]
  change (1*α*α^2*α) * _ = _
  ring

/-- Lorentzian absorption from A1–A6, including the unnormalized A6 frame. -/
public theorem lorentzian_absorption_hasRankLe_eight
    (Ω M Y Z : Mat) (μ : ℝ) (s k : Vec)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M)
    (hLor : LorentzDirection (shiftForm Ω M μ) s)
    (hs : pairing Ω s s ≠ 0)
    (hYs : (Ω * Y - Y.transpose * Ω) *ᵥ s = 0)
    (hYne : Ω * Y - Y.transpose * Ω ≠ 0)
    (hYk : (Ω * Y - Y.transpose * Ω) *ᵥ k = 0)
    (hu : (Div443.realKrylov
      (M - vecMulVec (normalizedDirection Ω M μ s)
        (Ω *ᵥ normalizedDirection Ω M μ s))
      (normalizedDirection Ω M μ s)).det ≠ 0)
    (hkcyc : (Div443.realKrylov
      (M - vecMulVec (normalizedDirection Ω M μ s)
        (Ω *ᵥ normalizedDirection Ω M μ s)) k).det ≠ 0)
    (ht : k ⬝ᵥ ((Ω * Z - Z.transpose * Ω) *ᵥ s) ≠ 0)
    (h6 : let u := normalizedDirection Ω M μ s
      let F := M - vecMulVec u (Ω *ᵥ u)
      Matrix.det (![u, Y *ᵥ s,
        Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s), s] : Mat) ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1, M, Y, Z] i) 8 := by
  let u := normalizedDirection Ω M μ s
  let F := M - vecMulVec u (Ω *ᵥ u)
  have he : 0 < pairing Ω s (feedbackDirection M μ s) := by
    rw [← shiftForm_energy]
    exact hLor.positive
  have hn : (Ω *ᵥ u) ⬝ᵥ s ≠ 0 := by
    rw [normalizedDirection_pairing Ω M μ s he]
    exact Real.sqrt_ne_zero'.mpr he
  let α := ((Ω *ᵥ u) ⬝ᵥ s)⁻¹
  have hα : α ≠ 0 := inv_ne_zero hn
  have hs0 : s ≠ 0 := by
    intro hz
    simp [hz, pairing] at hs
  have hFs : F *ᵥ s = μ • s := by
    rw [show F = rationalFeedback Ω M μ s from
      normalized_feedback_eq_rational Ω M μ s he]
    exact rationalFeedback_eigenvector Ω M μ s hΩ0 hLor.positive.ne'
  obtain ⟨⟨b, ev, hb⟩, _⟩ :=
    lorentz_feedback_real_diagonalizable Ω M μ s hΩ hΩ0 hM hLor hs
  obtain ⟨S, e, σ, hF, huc, hsc⟩ := exists_normalized_eigenbasis F u (α • s) μ
    b ev hb hu (smul_ne_zero hα hs0) (by rw [Matrix.mulVec_smul, hFs, smul_comm])
  have h6α : Matrix.det (![u, Y *ᵥ (α • s),
      Div443.krylovOperator F u (Y *ᵥ (α • s)) *ᵥ (Y *ᵥ (α • s)), α • s] : Mat) ≠ 0 := by
    rw [absorption_frame_smul]
    exact mul_ne_zero (pow_ne_zero _ hα) h6
  apply lorentzian_absorption_of_limit_hasRankLe_eight Ω M Y Z μ s k
    hΩ hΩ0 hM hLor hs hYs hYne hYk hu hkcyc ht
  simpa only [normalizedPerturbation, zero_smul, add_zero] using
    residual_cubic_of_normalized_eigenbasis F Y S e u (α • s) σ hu hF huc hsc h6α

end Maxrank444.Real.Lorentz
