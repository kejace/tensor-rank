module

public import Maxrank444.Real.TheoremKAlgebraicClosure
import Mathlib.LinearAlgebra.Complex.Module

@[expose] public section
noncomputable section
namespace Maxrank444.Real.PersistentPfaffianNet
open Matrix

/-- Coordinates in the supplied complex eigenframe. -/
def eigenCoord (R : Mat ℂ) (X : Mat ℝ) : Mat ℂ :=
  R⁻¹ * X.map Complex.ofReal * R

private def realPart (A : Mat ℂ) : Mat ℝ := A.map Complex.re

private theorem inverse_reality (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j)) :
    ∀ i j, R⁻¹ (sigma i) j = star (R⁻¹ i j) := by
  let S : Mat ℂ := fun i j => star (R⁻¹ (sigma i) j)
  have hS : S * R = 1 := by
    ext i j
    have he := congrArg (fun A : Mat ℂ => star (A (sigma i) (sigma j)))
      (Matrix.nonsing_inv_mul R hR)
    change (∑ k, star (R⁻¹ (sigma i) k) * R k j) = _
    simpa [Matrix.mul_apply, hr, star_sum, star_mul,
      Matrix.one_apply, sigma.injective.eq_iff, mul_comm] using he
  have he : S = R⁻¹ := by
    calc
      S = S * (R * R⁻¹) := by rw [Matrix.mul_nonsing_inv R hR, mul_one]
      _ = R⁻¹ := by rw [← mul_assoc, hS, one_mul]
  intro i j
  have hh := congrArg (fun A : Mat ℂ => A i j) he
  exact (star_eq_iff_star_eq.mp hh).symm

private theorem sum_sigma (f : Fin 4 → ℂ) : (∑ i, f (sigma i)) = ∑ i, f i :=
  Equiv.sum_comp sigma f

private theorem coord_reality (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j)) (X : Mat ℝ) :
    ∀ i j, eigenCoord R X (sigma i) (sigma j) = star (eigenCoord R X i j) := by
  intro i j
  simp only [eigenCoord, Matrix.mul_apply, Matrix.map_apply,
    inverse_reality R hR hr, hr, star_sum, star_mul, Complex.star_def, Complex.conj_ofReal, mul_comm]

private theorem coord_offdiag_reality (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j)) (X : Mat ℝ) :
    SigmaRealOffdiag (offdiag (eigenCoord R X)) := by
  intro i j hij
  simpa [offdiag, hij, sigma.injective.ne hij] using coord_reality R hR hr X i j

private theorem transport_real (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j))
    (a b : Fin 4 → ℂ) (ha : SigmaReal a) (hb : SigmaReal b) :
    ∃ x y : Fin 4 → ℝ,
      R *ᵥ a = (fun i => (x i : ℂ)) ∧ b ᵥ* R⁻¹ = (fun j => (y j : ℂ)) ∧
      R * vecMulVec a b * R⁻¹ = (vecMulVec x y).map Complex.ofReal := by
  let x := R *ᵥ a
  let y := b ᵥ* R⁻¹
  change ∀ i, a (sigma i) = star (a i) at ha
  change ∀ i, b (sigma i) = star (b i) at hb
  have hx (i) : star (x i) = x i := by
    change star (∑ k, R i k * a k) = ∑ k, R i k * a k
    calc
      _ = ∑ k, R i (sigma k) * a (sigma k) := by simp only [star_sum, star_mul, hr, ha, mul_comm]
      _ = _ := sum_sigma (fun k => R i k * a k)
  have hy (j) : star (y j) = y j := by
    change star (∑ k, b k * R⁻¹ k j) = ∑ k, b k * R⁻¹ k j
    calc
      _ = ∑ k, b (sigma k) * R⁻¹ (sigma k) j := by
        simp only [star_sum, star_mul, inverse_reality R hR hr, hb, mul_comm]
      _ = _ := sum_sigma (fun k => b k * R⁻¹ k j)
  refine ⟨fun i => (x i).re, fun j => (y j).re, ?_, ?_, ?_⟩
  · funext i; exact (Complex.conj_eq_iff_re.mp (hx i)).symm
  · funext j; exact (Complex.conj_eq_iff_re.mp (hy j)).symm
  · rw [mul_vecMulVec, vecMulVec_mul]
    ext i j
    simp only [vecMulVec_apply, Matrix.map_apply, Complex.ofReal_mul]
    rw [Complex.conj_eq_iff_re.mp (hx i), Complex.conj_eq_iff_re.mp (hy j)]

private def frameLeft (R : Mat ℂ) : Mat ℝ :=
  fun i j => (![ (R i 0).re, (R i 1).re, (R i 2).re, (R i 2).im] : Fin 4 → ℝ) j
private def frameRight (R : Mat ℂ) : Mat ℝ :=
  fun i j => (![ (R⁻¹ 0 j).re, (R⁻¹ 1 j).re,
    2 * (R⁻¹ 2 j).re, -2 * (R⁻¹ 2 j).im] : Fin 4 → ℝ) i

private theorem diagonal_kernel (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j))
    (X : Mat ℝ) (hX : offdiag (eigenCoord R X) = 0) :
    InSpectralAlgebra (frameLeft R) (frameRight R) X := by
  let d := fun i => eigenCoord R X i i
  have hd : eigenCoord R X = diagonal d := by
    ext i j
    by_cases hij : i = j
    · subst j; simp [d]
    · have he := congrArg (fun A : Mat ℂ => A i j) hX
      simpa [offdiag, hij, Matrix.diagonal_apply] using he
  have he : X.map Complex.ofReal = R * diagonal d * R⁻¹ := by
    rw [← hd, eigenCoord]
    simp only [← mul_assoc, Matrix.mul_nonsing_inv R hR, one_mul]
    rw [mul_assoc, Matrix.mul_nonsing_inv R hR, mul_one]
  refine ⟨(d 0).re, (d 1).re, (d 2).re, -(d 2).im, ?_⟩
  ext i j
  have hh := congrArg (fun A : Mat ℂ => (A i j).re) he
  have h₀ := hr i 0; have h₁ := hr i 1; have h₂ := hr i 2
  have q₀ := inverse_reality R hR hr 0 j
  have q₁ := inverse_reality R hR hr 1 j
  have q₂ := inverse_reality R hR hr 2 j
  have d₀ := coord_reality R hR hr X 0 0
  have d₁ := coord_reality R hR hr X 1 1
  have d₂ := coord_reality R hR hr X 2 2
  change d (sigma 0) = star (d 0) at d₀
  change d (sigma 1) = star (d 1) at d₁
  change d (sigma 2) = star (d 2) at d₂
  simp [sigma, Equiv.swap_apply_def] at h₀ h₁ h₂ q₀ q₁ q₂ d₀ d₁ d₂
  have hi₀ : (R i 0).im = 0 := by
    have h := congrArg Complex.im h₀; simp at h; linarith
  have hi₁ : (R i 1).im = 0 := by
    have h := congrArg Complex.im h₁; simp at h; linarith
  have qi₀ : (R⁻¹ 0 j).im = 0 := by
    have h := congrArg Complex.im q₀; simp at h; linarith
  have qi₁ : (R⁻¹ 1 j).im = 0 := by
    have h := congrArg Complex.im q₁; simp at h; linarith
  have di₀ : (d 0).im = 0 := by
    have h := congrArg Complex.im d₀; simp at h; linarith
  have di₁ : (d 1).im = 0 := by
    have h := congrArg Complex.im d₁; simp at h; linarith
  simp [Matrix.mul_apply, Fin.sum_univ_four,
    h₂, q₂, d₂, hi₀, hi₁, qi₀, qi₁, di₀, di₁,
    Complex.mul_re, Complex.mul_im, frameLeft, frameRight, spectralBlock] at hh ⊢
  linear_combination hh

private def residue (R : Mat ℂ) : Mat ℝ →ₗ[ℝ] Mat ℂ where
  toFun X := offdiag (eigenCoord R X)
  map_add' X Y := by
    ext i j
    by_cases h : i = j <;> simp [offdiag, eigenCoord, Matrix.map_add, mul_add, add_mul, h]
  map_smul' c X := by
    ext i j
    simp [offdiag, eigenCoord, Matrix.map_smul]

private theorem residue_transport (R : Mat ℂ) (hR : IsUnit R.det)
    (a b : Fin 4 → ℂ) (X : Mat ℝ)
    (hX : R * vecMulVec a b * R⁻¹ = X.map Complex.ofReal) :
    residue R X = offdiag (vecMulVec a b) := by
  change offdiag (R⁻¹ * X.map Complex.ofReal * R) = _
  rw [← hX]
  simp only [← mul_assoc, Matrix.nonsing_inv_mul R hR, one_mul]
  rw [mul_assoc, Matrix.nonsing_inv_mul R hR, mul_one]

private theorem completion (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j)) (P : Mat ℝ)
    (hp : ∃ u v, offdiag (vecMulVec u v) = residue R P) :
    ∃ a b : Fin 4 → ℝ, residue R (vecMulVec a b) = residue R P := by
  obtain ⟨u, v, huv⟩ := hp
  obtain ⟨a, b, ha, hb, hab⟩ := reality_descent_offdiag u v
    (by rw [huv]; exact coord_offdiag_reality R hR hr P)
  obtain ⟨x, y, _, _, hxy⟩ := transport_real R hR hr a b ha hb
  exact ⟨x, y, (residue_transport R hR a b _ hxy).trans (hab.trans huv)⟩

private theorem assembled {n : ℕ} (T : Tensor3 ℝ 4 4 4)
    (R : Mat ℂ) (hR : IsUnit R.det) (hr : ∀ i j, R i (sigma j) = star (R i j))
    (a b : Fin n → Fin 4 → ℝ)
    (h : ∀ k, residue R (T k) ∈ Submodule.span ℝ
      (Set.range (fun l => residue R (vecMulVec (a l) (b l))))) :
    HasRankLe T (5 + n) := by
  classical
  choose c hc using fun k => (Submodule.mem_span_range_iff_exists_fun ℝ).mp (h k)
  let Y : Tensor3 ℝ 4 4 4 := fun k => ∑ l, c k l • vecMulVec (a l) (b l)
  have hX (k) : InSpectralAlgebra (frameLeft R) (frameRight R) (T k - Y k) := by
    apply diagonal_kernel R hR hr
    change residue R (T k - Y k) = 0
    simp only [map_sub, Y, map_sum, map_smul, ← hc k, sub_self]
  have hY : HasRankLe Y n := hasRankLe_of_outer_span Y a b (by
    intro k; exact Submodule.sum_mem _ (fun l _ => Submodule.smul_mem _ _
      (Submodule.subset_span ⟨l, rfl⟩)))
  have hh := hasRankLe_add
    (twoRealOneComplex_centralizer_hasRankLe_five (fun k => T k - Y k)
      (frameLeft R) (frameRight R) hX) hY
  convert hh using 1
  funext k; exact (sub_add_cancel (T k) (Y k)).symm

private theorem span_residue (R : Mat ℂ) (M : Mat ℝ)
    (hI : residue R 1 = 0) (hM : residue R M = 0)
    (P D : Mat ℝ) (W : Submodule ℝ (Mat ℂ))
    (hP : residue R P ∈ W) (hD : residue R D ∈ W) :
    ∀ X ∈ Submodule.span ℝ ({1, M, P, D} : Set (Mat ℝ)), residue R X ∈ W := by
  apply (Submodule.span_le (p := W.comap (residue R))).mpr
  intro X hX
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hX
  rcases hX with rfl | rfl | rfl | rfl
  · change residue R 1 ∈ W; rw [hI]; exact W.zero_mem
  · change residue R X ∈ W; rw [hM]; exact W.zero_mem
  · exact hP
  · exact hD

private theorem residue_one (R : Mat ℂ) (hR : IsUnit R.det) : residue R 1 = 0 := by
  ext i j
  simp [residue, eigenCoord, Matrix.map_one, Matrix.nonsing_inv_mul R hR,
    offdiag, Matrix.one_apply]

/-- The real image branches (zero polar rank and hyperbolic polar rank two).
The stronger seven-term estimate uses one real completion for each image point. -/
theorem theoremK_step3_twoRealImages (T : Tensor3 ℝ 4 4 4) (M : Mat ℝ)
    (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j))
    (lam1 lam2 : ℝ) (z : ℂ) (_hlam : lam1 ≠ lam2) (_hz : z.im ≠ 0)
    (hM : eigenCoord R M = diagonal ![↑lam1, ↑lam2, z, star z])
    (P₁ P₂ : Mat ℝ)
    (hP₁ : ∃ u v, offdiag (vecMulVec u v) = offdiag (eigenCoord R P₁))
    (hP₂ : ∃ u v, offdiag (vecMulVec u v) = offdiag (eigenCoord R P₂))
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, P₁, P₂} : Set (Mat ℝ))) :
    HasRankLe T 8 := by
  obtain ⟨a, b, hab⟩ := completion R hR hr P₁ hP₁
  obtain ⟨c, d, hcd⟩ := completion R hR hr P₂ hP₂
  have hm : residue R M = 0 := by
    ext i j; by_cases h : i = j <;> simp [residue, hM, offdiag, h]
  apply (hasRankLe_mono · (by omega : 7 ≤ 8))
  apply assembled T R hR hr ![a, c] ![b, d]
  intro k
  apply span_residue R M (residue_one R hR) hm P₁ P₂ _ _ _ (T k) (hT k)
  · rw [← hab]; exact Submodule.subset_span ⟨0, rfl⟩
  · rw [← hcd]; exact Submodule.subset_span ⟨1, rfl⟩

private def cresidue (R : Mat ℂ) : Mat ℂ →ₗ[ℂ] Mat ℂ where
  toFun X := offdiag (R⁻¹ * X * R)
  map_add' X Y := by
    ext i j; by_cases h : i = j <;> simp [offdiag, mul_add, add_mul, h]
  map_smul' c X := by
    ext i j; by_cases h : i = j <;> simp [offdiag, h]

private theorem cresidue_transport (R : Mat ℂ) (hR : IsUnit R.det) (A : Mat ℂ) :
    cresidue R (R * A * R⁻¹) = offdiag A := by
  change offdiag (R⁻¹ * (R * A * R⁻¹) * R) = _
  simp only [← mul_assoc, Matrix.nonsing_inv_mul R hR, one_mul]
  rw [mul_assoc, Matrix.nonsing_inv_mul R hR, mul_one]

private theorem cresidue_star (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j)) (H : Mat ℂ) (i j : Fin 4) :
    cresidue R (H.map star) (sigma i) (sigma j) = star (cresidue R H i j) := by
  by_cases hij : i = j
  · simp [cresidue, offdiag, hij]
  · simp only [cresidue, LinearMap.coe_mk, AddHom.coe_mk, offdiag,
      sigma.injective.ne hij, hij, ↓reduceIte, Matrix.mul_apply, Matrix.map_apply,
      inverse_reality R hR hr, hr, star_sum, star_mul, mul_comm]

private theorem kernel_star (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j)) (H : Mat ℂ)
    (hH : cresidue R H = 0) : cresidue R (H.map star) = 0 := by
  ext i j
  have he := cresidue_star R hR hr H (sigma i) (sigma j)
  simpa [sigma, Equiv.swap_apply_self, hH] using he

private theorem kernel_re (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j)) (H : Mat ℂ)
    (hH : cresidue R H = 0) : residue R (realPart H) = 0 := by
  have he : (realPart H).map Complex.ofReal = (1 / 2 : ℂ) • (H + H.map star) := by
    ext i j
    apply Complex.ext <;> simp [realPart, Complex.mul_re, Complex.mul_im]; ring
  change cresidue R ((realPart H).map Complex.ofReal) = 0
  rw [he, map_smul, map_add, hH, kernel_star R hR hr H hH, add_zero, smul_zero]

/-- The definite branch: a conjugate pair of complex image points costs three
real outer products beyond the five-term real diagonal kernel. -/
theorem theoremK_step3_conjugatePair (T : Tensor3 ℝ 4 4 4) (M : Mat ℝ)
    (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j))
    (lam1 lam2 : ℝ) (z : ℂ) (_hlam : lam1 ≠ lam2) (_hz : z.im ≠ 0)
    (hM : eigenCoord R M = diagonal ![↑lam1, ↑lam2, z, star z])
    (P : Mat ℂ)
    (hP : ∃ u v, offdiag (vecMulVec u v) = offdiag (R⁻¹ * P * R))
    (hT : ∀ k, (T k).map Complex.ofReal ∈ Submodule.span ℂ
      ({1, M.map Complex.ofReal, P, P.map star} : Set (Mat ℂ))) : HasRankLe T 8 := by
  obtain ⟨u, v, huv⟩ := hP
  let U := R * vecMulVec u v * R⁻¹
  have hH : cresidue R (P - U) = 0 := by
    rw [map_sub, cresidue_transport R hR]; exact sub_eq_zero.mpr huv.symm
  have hI : cresidue R 1 = 0 := by
    change residue R 1 = 0; exact residue_one R hR
  have hm : cresidue R (M.map Complex.ofReal) = 0 := by
    change residue R M = 0
    ext i j; by_cases h : i = j <;> simp [residue, hM, offdiag, h]
  apply twoRealOneComplex_plus_complexRankOne_hasRankLe_eight T
    (frameLeft R) (frameRight R) (R *ᵥ u) (v ᵥ* R⁻¹)
  intro k
  obtain ⟨α, Y, hY, he⟩ := Submodule.mem_span_insert.mp (hT k)
  obtain ⟨β, c, d, hd⟩ := Submodule.mem_span_triple.mp hY
  let H := α • (1 : Mat ℂ) + β • M.map Complex.ofReal +
    c • (P - U) + d • (P - U).map star
  have hk : cresidue R H = 0 := by
    simp only [H, map_add, map_smul, hI, hm, hH,
      kernel_star R hR hr (P - U) hH, smul_zero, add_zero]
  refine ⟨realPart H, diagonal_kernel R hR hr _ (kernel_re R hR hr H hk),
    c + star d, ?_⟩
  have he' : (T k).map Complex.ofReal = H + c • U + d • U.map star := by
    rw [he, ← hd]
    have hmap : (P - U).map star = P.map star - U.map star := by ext i j; simp
    simp only [H, hmap, smul_sub]
    abel
  have hU : U = vecMulVec (R *ᵥ u) (v ᵥ* R⁻¹) := by
    dsimp [U]; rw [mul_vecMulVec, vecMulVec_mul]
  rw [hU] at he'
  have hh := congrArg realPart he'
  ext i j
  have h := congrArg (fun A : Mat ℝ => A i j) hh
  simp [realPart, vecMulVec_apply, Complex.mul_re, Complex.mul_im] at h ⊢
  linear_combination h

/-- The full-support parabolic branch. The six polar equations provide the
complex tangent direction; its real part uses the same descended factors. -/
theorem theoremK_step3_parabolicFullSupport (T : Tensor3 ℝ 4 4 4) (M : Mat ℝ)
    (R : Mat ℂ) (hR : IsUnit R.det)
    (hr : ∀ i j, R i (sigma j) = star (R i j))
    (lam1 lam2 : ℝ) (z : ℂ) (_hlam : lam1 ≠ lam2) (_hz : z.im ≠ 0)
    (hM : eigenCoord R M = diagonal ![↑lam1, ↑lam2, z, star z])
    (P D : Mat ℝ) (u v : Fin 4 → ℂ)
    (hu : ∀ i, u i ≠ 0) (hv : ∀ j, v j ≠ 0)
    (hP : offdiag (vecMulVec u v) = offdiag (eigenCoord R P))
    (hpolar : PolarSystem (offdiag (eigenCoord R P)) (offdiag (eigenCoord R D)))
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, P, D} : Set (Mat ℝ))) :
    HasRankLe T 8 := by
  obtain ⟨a, b, ha, hb, hab⟩ := reality_descent_offdiag u v
    (by rw [hP]; exact coord_offdiag_reality R hR hr P)
  have hn (i j : Fin 4) (hij : i ≠ j) : a i * b j ≠ 0 := by
    have he := congrArg (fun A : Mat ℂ => A i j) hab
    simp only [offdiag, hij, ↓reduceIte, vecMulVec_apply] at he
    rw [he]; exact mul_ne_zero (hu i) (hv j)
  have ha' (i) : a i ≠ 0 := by
    obtain ⟨j, hj⟩ := exists_ne i
    exact left_ne_zero_of_mul (hn i j hj.symm)
  have hb' (j) : b j ≠ 0 := by
    obtain ⟨i, hi⟩ := exists_ne j
    exact right_ne_zero_of_mul (hn i j hi)
  obtain ⟨α, β, ht⟩ := polar_system_offdiag a b (offdiag (eigenCoord R D)) ha' hb'
    (by rw [hab, hP]; exact hpolar)
  let A := vecMulVec (fun i => a i * α i) b + vecMulVec a (fun j => b j * β j)
  have hA : offdiag A = offdiag (eigenCoord R D) := by
    ext i j; by_cases hij : i = j
    · simp [offdiag, hij]
    · have he := ht i j hij
      simp only [offdiag, hij, ↓reduceIte] at he ⊢
      dsimp [A, vecMulVec]
      rw [he]; ring
  obtain ⟨x, y, hx, hy, hxy⟩ := transport_real R hR hr a b ha hb
  let x' := R *ᵥ (fun i => a i * α i)
  let y' := (fun j => b j * β j) ᵥ* R⁻¹
  let N := vecMulVec (fun i => (x' i).re) y + vecMulVec x (fun j => (y' j).re)
  have hN : realPart (R * A * R⁻¹) = N := by
    simp only [A, mul_add, add_mul, mul_vecMulVec, vecMulVec_mul, hx, hy]
    ext i j
    simp [realPart, N, x', y', vecMulVec_apply, Complex.mul_re]
  have hk : cresidue R (D.map Complex.ofReal - R * A * R⁻¹) = 0 := by
    rw [map_sub, cresidue_transport R hR, hA]; exact sub_self _
  have hd : residue R D = residue R N := by
    have he := kernel_re R hR hr _ hk
    have hh : realPart (D.map Complex.ofReal - R * A * R⁻¹) = D - N := by
      ext i j
      have h := congrArg (fun B : Mat ℝ => B i j) hN
      simpa [realPart] using congrArg (fun t : ℝ => D i j - t) h
    rw [hh, map_sub] at he
    exact sub_eq_zero.mp he
  have hp : residue R (vecMulVec x y) = residue R P :=
    (residue_transport R hR a b _ hxy).trans (hab.trans hP)
  have hm : residue R M = 0 := by
    ext i j; by_cases hij : i = j <;> simp [residue, hM, offdiag, hij]
  apply assembled T R hR hr ![x, fun i => (x' i).re, x]
    ![y, y, fun j => (y' j).re]
  intro k
  apply span_residue R M (residue_one R hR) hm P D _ _ _ (T k) (hT k)
  · rw [← hp]; exact Submodule.subset_span ⟨0, rfl⟩
  · rw [hd]
    change residue R (vecMulVec (fun i => (x' i).re) y +
      vecMulVec x (fun j => (y' j).re)) ∈ _
    rw [map_add]
    exact Submodule.add_mem _ (Submodule.subset_span ⟨1, rfl⟩)
      (Submodule.subset_span ⟨2, rfl⟩)

end Maxrank444.Real.PersistentPfaffianNet
