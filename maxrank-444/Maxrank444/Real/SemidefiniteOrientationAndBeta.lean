module

public import Maxrank444.Real.DivisionBetaNegativityLandmark
public import Maxrank444.Real.SemidefiniteLocalCollision
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.Instances.Matrix
import Mathlib.Tactic

/-!
# R63 §§2.2, 3.2, 3.3: Semidefinite Cross-Block Orientation, Punctured-Locus Winding, and Strict β-Negativity

Formalizes audited Astra R63 §§2.2, 3.2, and 3.3 (Audit #85 PASS):

1. **Finite kernel lines (`HasFiniteKernelLines`, `hasFiniteKernelLines_of_hasFiniteRank3SingularLocus`)**:
   A real 3-space `span(1, M, A)` with finitely many real projective singular points, all of
   rank 3 (`HasFiniteRank3SingularLocus M A`), has finitely many right-kernel lines.
2. **Cross-block orientation (§2.2, `finite_kernel_lines_cross_det_neg`, `finite_rank3_cross_det_neg`)**:
   For `M = spectralBlocks a b c d` (`b, d > 0`) and `A` with finite kernel lines and
   `(cross12 A).det ≠ 0`, `(cross21 A).det ≠ 0`, both cross blocks have strictly negative
   determinant: `(cross12 A).det < 0 ∧ (cross21 A).det < 0`.
   Proved by conjugating `A` by a commuting first-block rotation/scaling `R` sending `(1, 0)`
   outside the finitely many projected kernel lines, reducing to the existing winding-number-2
   Schur engine in `DivisionOrientationTheorem`.
3. **Punctured-locus winding (§3.2, `punctured_krylov_loop_winding`, `exists_f3_neg_p2_on_avoiding_krylov_loop`)**:
   Along any Krylov loop `t ↦ (cos(2πt) • 1 + sin(2πt) • M) *ᵥ w` avoiding all kernels of
   `span(1, M, A)`, each kernel vector `k ∈ K` forbids at most one complex relative-block
   scale `ζ_k ∈ ℂˣ`. Deforming along an explicit parabolic arc `ζ_y(s) = s(1 + i y(1 - s))`
   (`s ∈ [0, 1]`) avoids all `ζ_k` and transfers the leading winding number `-2` from `s = 0`
   to `s = 1` with zero manifold theory.
4. **Strict `β_A(w) < 0` (§3.3 Lemma 3.1, `finite_rank3_beta_neg_of_krylov_line_avoids`,
   `finite_rank3_beta_neg_of_cross_det_ne_zero`, `finite_rank3_eta_neg_of_krylov_line_avoids`)**:
   At any cyclic `w` with `p₃(w) = 0` whose Krylov line `span(w, M w)` avoids all kernels of
   `span(1, M, A)`, we have `divisionBeta M A w < 0`, and hence `etaInfinity < 0` whenever
   `uFactor ≠ 0`.
-/

noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex

set_option maxRecDepth 2048
set_option maxHeartbeats 1600000

/-! ### Part 1: Finite Kernel Lines from Finite Rank-3 Singular Locus -/

/-- Every nonzero kernel vector of a nonzero singular member of `span(1, M, A)` lies in the
line spanned by one of finitely many vectors `k ∈ K`. -/
@[expose] public def HasFiniteKernelLines (M A : Mat) : Prop :=
  ∃ K : Finset Vec, ∀ (r s t : ℝ) (v : Vec),
    (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) → v ≠ 0 →
    (r • (1 : Mat) + s • M + t • A) *ᵥ v = 0 →
    ∃ k ∈ K, ∃ μ : ℝ, v = μ • k

/-- A 3-space with finitely many real projective singular points, all of rank 3, has finitely
many right-kernel lines. -/
public theorem hasFiniteKernelLines_of_hasFiniteRank3SingularLocus (M A : Mat)
    (hfin : HasFiniteRank3SingularLocus M A) : HasFiniteKernelLines M A := by
  classical
  obtain ⟨S, hS⟩ := hfin.1
  let Q : (Fin 3 → ℝ) → Mat := fun p => p 0 • (1 : Mat) + p 1 • M + p 2 • A
  let pick : (Fin 3 → ℝ) → Vec := fun p =>
    if h : ∃ k : Vec, k ≠ 0 ∧ Q p *ᵥ k = 0 then Classical.choose h else 0
  refine ⟨S.image pick, fun r s t v hne hv hker => ?_⟩
  let c : Fin 3 → ℝ := ![r, s, t]
  have hc_ne : c ≠ 0 := by
    intro hc0
    rcases hne with h | h | h
    · exact h (congrFun hc0 0)
    · exact h (congrFun hc0 1)
    · exact h (congrFun hc0 2)
  have hQc_eq : c 0 • (1 : Mat) + c 1 • M + c 2 • A =
      r • (1 : Mat) + s • M + t • A := rfl
  have hdet0 : (c 0 • (1 : Mat) + c 1 • M + c 2 • A).det = 0 :=
    Matrix.exists_mulVec_eq_zero_iff.mp ⟨v, hv, hQc_eq ▸ hker⟩
  obtain ⟨p, hpS, α, hα⟩ := hS c hc_ne hdet0
  have hα_ne : α ≠ 0 := fun h0 => hc_ne (by simpa [h0] using hα)
  have hp_ne : p ≠ 0 := fun h0 => hc_ne (by simpa [h0] using hα)
  have hQc_smul : c 0 • (1 : Mat) + c 1 • M + c 2 • A = α • Q p := by
    have h0 : c 0 = α * p 0 := congrFun hα 0
    have h1 : c 1 = α * p 1 := congrFun hα 1
    have h2 : c 2 = α * p 2 := congrFun hα 2
    simp only [Q, h0, h1, h2]
    module
  have hQpv : Q p *ᵥ v = 0 := by
    have hsm : α • (Q p *ᵥ v) = 0 := by
      rw [← Matrix.smul_mulVec, ← hQc_smul, hQc_eq]; exact hker
    exact (smul_eq_zero.mp hsm).resolve_left hα_ne
  have hex : ∃ k : Vec, k ≠ 0 ∧ Q p *ᵥ k = 0 := ⟨v, hv, hQpv⟩
  have hpick_spec : pick p ≠ 0 ∧ Q p *ᵥ pick p = 0 := by
    simp only [pick, hex, ↓reduceDIte]
    exact Classical.choose_spec hex
  have hQp_det : (Q p).det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp hex
  have hQp_rank : (Q p).rank = 3 := hfin.2 p hp_ne hQp_det
  have hker_dim : Module.finrank ℝ (LinearMap.ker (Q p).mulVecLin) = 1 := by
    have hrn := (Q p).mulVecLin.finrank_range_add_finrank_ker
    change (Q p).rank + _ = _ at hrn
    simp only [hQp_rank, Module.finrank_pi, Fintype.card_fin] at hrn
    omega
  have hker_eq : LinearMap.ker (Q p).mulVecLin =
      Submodule.span ℝ ({pick p} : Set Vec) :=
    (Submodule.eq_of_le_of_finrank_le
      ((Submodule.span_singleton_le_iff_mem (pick p) _).mpr hpick_spec.2)
      (by rw [finrank_span_singleton hpick_spec.1, hker_dim])).symm
  have hv_mem : v ∈ Submodule.span ℝ ({pick p} : Set Vec) := hker_eq ▸ hQpv
  obtain ⟨μ, hμ⟩ := Submodule.mem_span_singleton.mp hv_mem
  exact ⟨pick p, Finset.mem_image.mpr ⟨p, hpS, rfl⟩, μ, hμ.symm⟩

/-- Affine changes of `A` preserve `HasFiniteKernelLines` with the exact same kernel set. -/
public theorem hasFiniteKernelLines_affine (M A : Mat)
    (hK : HasFiniteKernelLines M A) (r s t : ℝ) (hr : r ≠ 0) :
    HasFiniteKernelLines M (r • A + s • 1 + t • M) := by
  obtain ⟨K, hK⟩ := hK
  refine ⟨K, fun x y z v hne hv hker => ?_⟩
  have he : x • (1 : Mat) + y • M + z • (r • A + s • 1 + t • M) =
      (x + z * s) • (1 : Mat) + (y + z * t) • M + (z * r) • A := by module
  rw [he] at hker
  refine hK (x + z * s) (y + z * t) (z * r) v ?_ hv hker
  by_contra! hh
  have hz : z = 0 := (mul_eq_zero.mp hh.2.2).resolve_right hr
  simp only [hz, zero_mul, add_zero] at hh
  rcases hne with h | h | h
  · exact h hh.1
  · exact h hh.2.1
  · exact h hz

/-! ### Part 2: Cross-Block Orientation (R63 §2.2) -/

private def complexVec (z w : ℂ) : Vec := ![z.re, z.im, w.re, w.im]

private theorem planar_mul (P Q : Matrix (Fin 2) (Fin 2) ℝ) (z : ℂ) :
    planarAction (P * Q) z = planarAction P (planarAction Q z) := by
  apply Complex.ext <;>
    simp [planarAction, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring

private theorem planar_one (z : ℂ) : planarAction 1 z = z := by
  apply Complex.ext <;> simp [planarAction]

private theorem planar_neg (P : Matrix (Fin 2) (Fin 2) ℝ) (z : ℂ) :
    planarAction P (-z) = -planarAction P z := by
  apply Complex.ext <;> simp [planarAction] <;> ring

private theorem planar_real (P : Matrix (Fin 2) (Fin 2) ℝ) (t : ℝ) :
    planarAction P (t : ℂ) = (t : ℂ) * planarAction P 1 := by
  apply Complex.ext <;> simp [planarAction] <;> ring

private theorem planar_ne_zero (P : Matrix (Fin 2) (Fin 2) ℝ)
    (hP : P.det ≠ 0) (z : ℂ) (hz : z ≠ 0) : planarAction P z ≠ 0 := by
  intro he
  have h := congrArg (planarAction P⁻¹) he
  rw [← planar_mul, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP), planar_one] at h
  exact hz (by simpa [planarAction] using h)

private theorem ellipse_ne_zero (a b : ℝ) (hb : 0 < b) (t : unitInterval) :
    spectralEllipse a b t ≠ 0 := by
  intro h
  have hi := congrArg Complex.im h
  have hr := congrArg Complex.re h
  simp only [spectralEllipse, Complex.add_im, Complex.add_re, Complex.mul_im,
    Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    zero_add, add_zero, mul_one, mul_zero, zero_mul, sub_zero] at hi hr
  have hs : Real.sin (2 * Real.pi * (t : ℝ)) = 0 := (mul_eq_zero.mp hi).resolve_right hb.ne'
  rw [hs] at hr
  have hh := Real.sin_sq_add_cos_sq (2 * Real.pi * (t : ℝ))
  simp_all

private theorem pencil_action_complexVec (a b c d r s t : ℝ) (A : Mat) (z w : ℂ) :
    (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ complexVec z w =
      complexVec
        (((r : ℂ) + (s : ℂ) * ((a : ℂ) + (b : ℂ) * I)) * z +
          (t : ℂ) * (planarAction (diagonal11 A) z + planarAction (cross12 A) w))
        (((r : ℂ) + (s : ℂ) * ((c : ℂ) + (d : ℂ) * I)) * w +
          (t : ℂ) * (planarAction (cross21 A) z + planarAction (diagonal22 A) w)) := by
  ext i
  fin_cases i <;> simp [complexVec, spectralBlocks, diagonal11, diagonal22,
    cross12, cross21, planarAction, Matrix.mulVec, dotProduct, Fin.sum_univ_succ,
    Matrix.one_apply] <;> ring

private theorem orientationSchur_eq_zero_imp_ker (a b c d : ℝ) (A : Mat)
    (hB : (cross12 A).det ≠ 0) (ε r s : ℝ)
    (hz : orientationSchur a b c d A ε r s = 0) :
    ∃ v : ℂ, (r • (1 : Mat) + s • spectralBlocks a b c d + ε • A) *ᵥ
      complexVec (ε : ℂ) (-v) = 0 := by
  let v := planarAction (cross12 A)⁻¹
    ((r : ℂ) + (s : ℂ) * ((a : ℂ) + (b : ℂ) * I) + (ε : ℂ) * planarAction (diagonal11 A) 1)
  refine ⟨v, ?_⟩
  have hv : planarAction (cross12 A) v =
      (r : ℂ) + (s : ℂ) * ((a : ℂ) + (b : ℂ) * I) + (ε : ℂ) * planarAction (diagonal11 A) 1 := by
    dsimp [v]
    rw [← planar_mul, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hB), planar_one]
  have hz' : (ε : ℂ) ^ 2 * planarAction (cross21 A) 1 -
      (((r : ℂ) + (s : ℂ) * ((c : ℂ) + (d : ℂ) * I)) * v +
        (ε : ℂ) * planarAction (diagonal22 A) v) = 0 := by
    simpa only [orientationSchur, v] using hz
  rw [pencil_action_complexVec, planar_neg, planar_neg, planar_real, planar_real, hv]
  have h00 : complexVec 0 0 = 0 := by ext i; fin_cases i <;> simp [complexVec]
  rw [← h00]
  congr 1
  · ring
  · linear_combination hz'

private def firstBlockRot (t : ℝ) : Mat :=
  !![1, -t, 0, 0; t, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]

private def firstBlockRotInv (t : ℝ) : Mat :=
  !![(1 + t ^ 2)⁻¹, t / (1 + t ^ 2), 0, 0;
     -t / (1 + t ^ 2), (1 + t ^ 2)⁻¹, 0, 0;
     0, 0, 1, 0;
     0, 0, 0, 1]

private theorem firstBlockRot_mul_inv (t : ℝ) :
    firstBlockRot t * firstBlockRotInv t = 1 := by
  have hd : 1 + t ^ 2 ≠ 0 := by positivity
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [firstBlockRot, firstBlockRotInv, Matrix.mul_apply, Fin.sum_univ_four] <;>
    field_simp [hd] <;> ring

private theorem firstBlockRot_conj_spectral (a b c d t : ℝ) :
    firstBlockRotInv t * spectralBlocks a b c d * firstBlockRot t = spectralBlocks a b c d := by
  have hd : 1 + t ^ 2 ≠ 0 := by positivity
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [firstBlockRot, firstBlockRotInv, spectralBlocks, Matrix.mul_apply,
      Fin.sum_univ_four] <;>
    field_simp [hd] <;> ring

private theorem firstBlockRot_conj_cross12_det (A : Mat) (t : ℝ) :
    (cross12 (firstBlockRotInv t * A * firstBlockRot t)).det =
      (1 + t ^ 2)⁻¹ * (cross12 A).det := by
  have hd : 1 + t ^ 2 ≠ 0 := by positivity
  simp [cross12, firstBlockRot, firstBlockRotInv, Matrix.mul_apply, Matrix.vecMul,
    dotProduct, Matrix.det_fin_two, Fin.sum_univ_four]
  field_simp [hd]
  ring

/-- **R63 §2.2 (upper-right cross block):** If `span(1, M, A)` has finitely many kernel lines
and `(cross12 A).det ≠ 0`, then `(cross12 A).det < 0`. -/
public theorem finite_kernel_lines_cross12_det_neg (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A : Mat) (hK : HasFiniteKernelLines (spectralBlocks a b c d) A)
    (hB : (cross12 A).det ≠ 0) :
    (cross12 A).det < 0 := by
  obtain ⟨K, hK⟩ := hK
  let t : ℝ := 1 + ∑ k ∈ K, |k 1 / k 0|
  let A' : Mat := firstBlockRotInv t * A * firstBlockRot t
  have hB'det : (cross12 A').det = (1 + t ^ 2)⁻¹ * (cross12 A).det :=
    firstBlockRot_conj_cross12_det A t
  have hden : 0 < (1 + t ^ 2)⁻¹ := by positivity
  have hB' : (cross12 A').det ≠ 0 := by rw [hB'det]; exact mul_ne_zero hden.ne' hB
  have hschur_ne : ∀ (ε r s : ℝ), ε ≠ 0 → orientationSchur a b c d A' ε r s ≠ 0 := by
    intro ε r s hε hz
    obtain ⟨v, hv⟩ := orientationSchur_eq_zero_imp_ker a b c d A' hB' ε r s hz
    have hconj : r • (1 : Mat) + s • spectralBlocks a b c d + ε • A' =
        firstBlockRotInv t * (r • (1 : Mat) + s • spectralBlocks a b c d + ε • A) *
          firstBlockRot t := by
      have h1 : firstBlockRotInv t * (1 : Mat) * firstBlockRot t = 1 := by
        have hd0 : 1 + t ^ 2 ≠ 0 := by positivity
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [firstBlockRot, firstBlockRotInv, Matrix.mul_apply, Fin.sum_univ_four] <;>
          field_simp [hd0] <;> ring
      calc
        r • (1 : Mat) + s • spectralBlocks a b c d + ε • A'
            = r • (firstBlockRotInv t * (1 : Mat) * firstBlockRot t) +
              s • (firstBlockRotInv t * spectralBlocks a b c d * firstBlockRot t) +
              ε • (firstBlockRotInv t * A * firstBlockRot t) := by
          rw [h1, firstBlockRot_conj_spectral]
        _ = firstBlockRotInv t * (r • (1 : Mat) + s • spectralBlocks a b c d + ε • A) *
              firstBlockRot t := by
          simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul]
    rw [hconj, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec] at hv
    have hker : (r • (1 : Mat) + s • spectralBlocks a b c d + ε • A) *ᵥ
        (firstBlockRot t *ᵥ complexVec (ε : ℂ) (-v)) = 0 := by
      have h := congrArg (fun x => firstBlockRot t *ᵥ x) hv
      rw [Matrix.mulVec_mulVec, firstBlockRot_mul_inv, Matrix.one_mulVec, Matrix.mulVec_zero] at h
      exact h
    let w' : Vec := firstBlockRot t *ᵥ complexVec (ε : ℂ) (-v)
    have hw'0 : w' 0 = ε := by simp [w', firstBlockRot, complexVec]
    have hw'1 : w' 1 = t * ε := by simp [w', firstBlockRot, complexVec]; ring
    have hw'_ne : w' ≠ 0 := fun h0 => hε (by simpa [hw'0] using congrFun h0 0)
    obtain ⟨k, hkK, μ, hμ⟩ := hK r s ε w' (Or.inr (Or.inr hε)) hw'_ne hker
    have h0 : ε = μ * k 0 := by simpa [hw'0] using congrFun hμ 0
    have h1 : t * ε = μ * k 1 := by simpa [hw'1] using congrFun hμ 1
    have hμ_ne : μ ≠ 0 := fun h => hε (by simp [h] at h0; exact h0)
    have hk0_ne : k 0 ≠ 0 := fun h => hε (by simp [h] at h0; exact h0)
    have ht_eq : t = k 1 / k 0 := by
      rw [eq_div_iff hk0_ne]
      have hmul : μ * (t * k 0) = μ * k 1 := by linear_combination t * h0.symm + h1
      exact mul_left_cancel₀ hμ_ne hmul
    have hle : |k 1 / k 0| ≤ ∑ q ∈ K, |q 1 / q 0| :=
      Finset.single_le_sum (f := fun q : Vec => |q 1 / q 0|) (fun _ _ => abs_nonneg _) hkK
    linarith [le_abs_self (k 1 / k 0)]
  -- Winding-number-2 contradiction on A' (exact engine from DivisionOrientationTheorem)
  suffices hneg' : (cross12 A').det < 0 by
    rw [hB'det] at hneg'
    exact neg_of_mul_neg_right hneg' hden.le
  by_contra hnB
  have hpos : 0 < (cross12 A').det := lt_of_le_of_ne (le_of_not_gt hnB) (Ne.symm hB')
  have hP : 0 < ((cross12 A')⁻¹).det := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv]; exact inv_pos.mpr hpos
  let H : unitInterval × unitInterval → ℂ := fun x =>
    orientationSchur a b c d A' (x.1 : ℝ)
      (Real.cos (2 * Real.pi * (x.2 : ℝ))) (Real.sin (2 * Real.pi * (x.2 : ℝ)))
  have hc : Continuous H := by dsimp [H, orientationSchur, planarAction]; fun_prop
  have hzero (u : unitInterval) : H (0, u) =
      -(spectralEllipse c d u * planarAction (cross12 A')⁻¹ (spectralEllipse a b u)) := by
    simp [H, orientationSchur, spectralEllipse]
  have hne : ∀ x, H x ≠ 0 := by
    intro x
    by_cases he : (x.1 : ℝ) = 0
    · have he' : x.1 = 0 := Subtype.ext he
      change H (x.1, x.2) ≠ 0
      rw [he', hzero]
      apply neg_ne_zero.mpr
      apply mul_ne_zero (ellipse_ne_zero c d hd x.2)
      have hv := planar_deformation_ne_zero (cross12 A')⁻¹ hP 0
        (spectralEllipse a b x.2) (ellipse_ne_zero a b hb x.2)
      simpa [planarAction_decomposition] using hv
    · exact hschur_ne _ _ _ he
  have hl : ∀ s, H (s, 0) = H (s, 1) := by intro s; simp [H]
  obtain ⟨θ, hθc, hθ, hw⟩ := winding_leading_complex a b c d hb hd (cross12 A')⁻¹ hP
  let F : ℂ → ℂ := fun z => orientationSchur a b c d A' 1 z.re z.im
  have hFc : Continuous F := by dsimp [F, orientationSchur, planarAction]; fun_prop
  have hFn : ∀ z, F z ≠ 0 := fun z => hschur_ne 1 z.re z.im one_ne_zero
  obtain ⟨φ, hφc, hφ⟩ := continuous_angle_lift F hFc hFn 0
  let e : unitInterval → ℂ := fun u => Complex.exp (((2 * Real.pi * (u : ℝ) : ℝ) : ℂ) * I)
  let ψ : unitInterval → ℝ := fun u => φ (e u)
  have he (u : unitInterval) : H (1, u) = F (e u) := by
    dsimp only [H, F, e]
    rw [Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    rfl
  have hψ : ∀ u, H (1, u) = (‖H (1, u)‖ : ℂ) * Complex.exp ((ψ u : ℂ) * I) := by
    intro u; rw [he]; exact hφ (e u)
  have hi := winding_eq_of_homotopy H hc hne hl θ ψ hθc
    (by dsimp [ψ, e]; fun_prop) (by intro u; rw [hzero]; exact hθ u) hψ
  have hz : ψ 1 - ψ 0 = 0 := by simp [ψ, e]
  rw [hw, hz, zero_div] at hi
  norm_num at hi

private def blockSwapEquiv : Fin 4 ≃ Fin 4 where
  toFun := ![2, 3, 0, 1]
  invFun := ![2, 3, 0, 1]
  left_inv i := by fin_cases i <;> rfl
  right_inv i := by fin_cases i <;> rfl

/-- **R63 §2.2 (finite kernel lines form):** Both nonzero cross blocks have negative determinant. -/
public theorem finite_kernel_lines_cross_det_neg (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A : Mat) (hK : HasFiniteKernelLines (spectralBlocks a b c d) A)
    (hB : (cross12 A).det ≠ 0) (hD : (cross21 A).det ≠ 0) :
    (cross12 A).det < 0 ∧ (cross21 A).det < 0 := by
  refine ⟨finite_kernel_lines_cross12_det_neg a b c d hb hd A hK hB, ?_⟩
  let A' : Mat := A.submatrix blockSwapEquiv blockSwapEquiv
  have hK' : HasFiniteKernelLines (spectralBlocks c d a b) A' := by
    classical
    obtain ⟨K, hK⟩ := hK
    refine ⟨K.image (fun k => k ∘ blockSwapEquiv), fun r s t v hne hv hker => ?_⟩
    have hmat : r • (1 : Mat) + s • spectralBlocks c d a b + t • A' =
        (r • (1 : Mat) + s • spectralBlocks a b c d + t • A).submatrix
          blockSwapEquiv blockSwapEquiv := by
      ext i j; fin_cases i <;> fin_cases j <;> rfl
    have hker' : (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ
        (v ∘ blockSwapEquiv) = 0 := by
      ext i
      have hsub (M : Mat) : (M *ᵥ (v ∘ blockSwapEquiv)) i =
          (M.submatrix blockSwapEquiv blockSwapEquiv *ᵥ v) (blockSwapEquiv i) := by
        fin_cases i <;>
          simp [blockSwapEquiv, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring
      rw [hsub, ← hmat]
      exact congrFun hker (blockSwapEquiv i)
    have hv' : v ∘ blockSwapEquiv ≠ 0 := fun h0 => hv (by
      ext i; have := congrFun h0 (blockSwapEquiv i)
      fin_cases i <;> simpa [blockSwapEquiv] using this)
    obtain ⟨k, hkK, μ, hμ⟩ := hK r s t (v ∘ blockSwapEquiv) hne hv' hker'
    refine ⟨k ∘ blockSwapEquiv, Finset.mem_image.mpr ⟨k, hkK, rfl⟩, μ, ?_⟩
    ext i
    have := congrFun hμ (blockSwapEquiv i)
    fin_cases i <;> simpa [blockSwapEquiv] using this
  have hcross : cross12 A' = cross21 A := by ext i j; fin_cases i <;> fin_cases j <;> rfl
  simpa only [hcross] using
    finite_kernel_lines_cross12_det_neg c d a b hd hb A' hK' (by rwa [hcross])

/-- **R63 §2.2 (main theorem):** For `M = spectralBlocks a b c d` (`b, d > 0`) and `A` such that
`span(1, M, A)` has finitely many real projective singular points, all of rank 3, both nonzero
cross blocks have strictly negative determinant. -/
public theorem finite_rank3_cross_det_neg (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A : Mat) (hfin : HasFiniteRank3SingularLocus (spectralBlocks a b c d) A)
    (hB : (cross12 A).det ≠ 0) (hD : (cross21 A).det ≠ 0) :
    (cross12 A).det < 0 ∧ (cross21 A).det < 0 :=
  finite_kernel_lines_cross_det_neg a b c d hb hd A
    (hasFiniteKernelLines_of_hasFiniteRank3SingularLocus _ A hfin) hB hD

/-! ### Part 3: Punctured-Locus Winding via Explicit Parabolic Homotopy (R63 §3.2) -/

/-- Determinant of a real linear combination `r • 1 + s • spectralBlocks a b c d`. -/
private theorem spectralBlocks_linear_det (a b c d r s : ℝ) :
    (r • (1 : Mat) + s • spectralBlocks a b c d).det =
      ((r + s * a) ^ 2 + (s * b) ^ 2) * ((r + s * c) ^ 2 + (s * d) ^ 2) := by
  have heq : r • (1 : Mat) + s • spectralBlocks a b c d =
      spectralBlocks (r + s * a) (s * b) (r + s * c) (s * d) := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [spectralBlocks]
  rw [heq, Matrix.det_succ_row_zero]
  simp [spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem spectralBlocks_linear_det_pos (a b c d r s : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hrs : r ≠ 0 ∨ s ≠ 0) :
    0 < (r • (1 : Mat) + s • spectralBlocks a b c d).det := by
  rw [spectralBlocks_linear_det]
  by_cases hs : s = 0
  · have hr : r ≠ 0 := hrs.resolve_right (not_not.mpr hs)
    subst hs; simp only [zero_mul, add_zero]; positivity
  · exact mul_pos
      (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (mul_ne_zero hs hb.ne')))
      (add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (mul_ne_zero hs hd.ne')))

/-- Every nonzero real linear combination `(r • 1 + s • M) *ᵥ w` of a cyclic vector is cyclic,
using only the spectrum of `M = spectralBlocks a b c d` (no division hypothesis). -/
public theorem spectral_krylov_line_cyclic (a b c d r s : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hrs : r ≠ 0 ∨ s ≠ 0) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0) :
    (realKrylov (spectralBlocks a b c d)
      (r • w + s • (spectralBlocks a b c d *ᵥ w))).det ≠ 0 := by
  let M := spectralBlocks a b c d
  let L := r • (1 : Mat) + s • M
  have hcomm : L * M = M * L := by
    simp only [L, Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.one_mul, Matrix.mul_one]
  have hK : realKrylov M (L *ᵥ w) = L * realKrylov M w :=
    (realKrylov_intertwine M L w hcomm).symm
  have hLv : L *ᵥ w = r • w + s • (M *ᵥ w) := by
    simp [L, Matrix.add_mulVec, Matrix.smul_mulVec]
  rw [← hLv, hK, Matrix.det_mul]
  exact mul_ne_zero (spectralBlocks_linear_det_pos a b c d r s hb hd hrs).ne' hc

/-- The unique forbidden complex relative-block scale `ζ_k ∈ ℂ` at which the scaled Krylov
loop `t ↦ (e₁(t) u, ζ · e₂(t) v)` can projectively meet a kernel vector `k`. -/
private def badZeta (a b c d : ℝ) (u v : ℂ) (k : Vec) : ℂ :=
  let k₁ : ℂ := ⟨k 0, k 1⟩
  let k₂ : ℂ := ⟨k 2, k 3⟩
  let q₁ : ℂ := k₁ / u
  let α : ℝ := b * q₁.re - a * q₁.im
  let β : ℝ := q₁.im
  let z₀ : ℂ := (α : ℂ) + (β : ℂ) * ((a : ℂ) + (b : ℂ) * I)
  let w₀ : ℂ := (α : ℂ) + (β : ℂ) * ((c : ℂ) + (d : ℂ) * I)
  (k₂ * u * z₀) / (k₁ * v * w₀)

/-- Algebraic uniqueness: if `(e₁(t) u, ζ · e₂(t) v) = r · (k₁, k₂)` for `r ∈ ℝˣ`, then
`ζ = badZeta a b c d u v k` is uniquely determined independently of `t` and `r`. -/
private theorem badZeta_eq_of_proportional (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (u v ζ : ℂ) (hu : u ≠ 0) (hv : v ≠ 0) (k : Vec) (t : unitInterval) (r : ℝ) (hr : r ≠ 0)
    (h1 : spectralEllipse a b t * u = (r : ℂ) * ⟨k 0, k 1⟩)
    (h2 : ζ * (spectralEllipse c d t * v) = (r : ℂ) * ⟨k 2, k 3⟩) :
    ζ = badZeta a b c d u v k := by
  let k₁ : ℂ := ⟨k 0, k 1⟩
  let k₂ : ℂ := ⟨k 2, k 3⟩
  let q₁ : ℂ := k₁ / u
  let α : ℝ := b * q₁.re - a * q₁.im
  let β : ℝ := q₁.im
  let z₀ : ℂ := (α : ℂ) + (β : ℂ) * ((a : ℂ) + (b : ℂ) * I)
  let w₀ : ℂ := (α : ℂ) + (β : ℂ) * ((c : ℂ) + (d : ℂ) * I)
  have hk₁ : k₁ ≠ 0 := fun h0 =>
    mul_ne_zero (ellipse_ne_zero a b hb t) hu (by simpa [k₁, h0] using h1)
  have hq₁ : q₁ ≠ 0 := div_ne_zero hk₁ hu
  have he₁ : spectralEllipse a b t = (r : ℂ) * q₁ := by
    dsimp [q₁]; rw [mul_div_assoc', eq_div_iff hu]; exact h1
  let C : ℝ := Real.cos (2 * Real.pi * (t : ℝ))
  let S : ℝ := Real.sin (2 * Real.pi * (t : ℝ))
  have hre : C + a * S = r * q₁.re := by
    have h := congrArg Complex.re he₁
    simp only [spectralEllipse, Complex.add_re, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, mul_zero, sub_zero, zero_mul,
      add_zero, mul_one] at h
    dsimp only [C, S]; linarith
  have him : b * S = r * β := by
    have h := congrArg Complex.im he₁
    simp only [spectralEllipse, Complex.add_im, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, Complex.I_re, Complex.I_im, mul_zero, add_zero, zero_mul,
      zero_add, mul_one] at h
    dsimp only [S, β]; linarith
  have hcross : β * C - α * S = 0 := by
    dsimp [α]; linear_combination β * hre - q₁.re * him
  have hratio : spectralEllipse a b t * w₀ = spectralEllipse c d t * z₀ := by
    have hdiff : spectralEllipse a b t * w₀ - spectralEllipse c d t * z₀ =
        (((β * C - α * S : ℝ) : ℂ)) * (((c : ℂ) + (d : ℂ) * I) - ((a : ℂ) + (b : ℂ) * I)) := by
      simp only [spectralEllipse, C, S, z₀, w₀]
      push_cast
      ring
    rw [hcross, Complex.ofReal_zero, zero_mul] at hdiff
    exact sub_eq_zero.mp hdiff
  have hw₀ : w₀ ≠ 0 := by
    intro h0
    have h0i := congrArg Complex.im h0
    have h0r := congrArg Complex.re h0
    simp only [w₀, Complex.add_im, Complex.add_re, Complex.mul_im, Complex.mul_re,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      Complex.zero_im, Complex.zero_re, zero_add, add_zero, mul_one, mul_zero,
      zero_mul, sub_zero] at h0i h0r
    have hβ0 : β = 0 := (mul_eq_zero.mp h0i).resolve_right hd.ne'
    have hα0 : α = 0 := by simpa [hβ0] using h0r
    have hqre0 : q₁.re = 0 := (mul_eq_zero.mp (by simpa [α, β, hβ0] using hα0)).resolve_left hb.ne'
    exact hq₁ (Complex.ext hqre0 hβ0)
  have hmul : (r : ℂ) * (ζ * (k₁ * v * w₀)) = (r : ℂ) * (k₂ * u * z₀) := by
    calc
      (r : ℂ) * (ζ * (k₁ * v * w₀))
          = ζ * (((r : ℂ) * k₁) * w₀ * v) := by ring
      _ = ζ * ((spectralEllipse a b t * u) * w₀ * v) := by rw [← h1]
      _ = ζ * ((spectralEllipse a b t * w₀) * (u * v)) := by ring
      _ = ζ * ((spectralEllipse c d t * z₀) * (u * v)) := by rw [hratio]
      _ = (ζ * (spectralEllipse c d t * v)) * (u * z₀) := by ring
      _ = ((r : ℂ) * k₂) * (u * z₀) := by rw [h2]
      _ = (r : ℂ) * (k₂ * u * z₀) := by ring
  have hcancel : ζ * (k₁ * v * w₀) = k₂ * u * z₀ :=
    mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr hr) hmul
  have hden : k₁ * v * w₀ ≠ 0 := mul_ne_zero (mul_ne_zero hk₁ hv) hw₀
  exact eq_div_of_mul_eq hden hcancel

private theorem krylov_ellipse_line (a b c d : ℝ) (u v : ℂ) (t : unitInterval) :
    divisionVector (spectralEllipse a b t * u) (spectralEllipse c d t * v) =
      Real.cos (2 * Real.pi * (t : ℝ)) • divisionVector u v +
      Real.sin (2 * Real.pi * (t : ℝ)) • (spectralBlocks a b c d *ᵥ divisionVector u v) := by
  ext i
  fin_cases i <;>
    simp only [divisionVector, spectralEllipse, spectralBlocks, Matrix.mulVec,
      dotProduct, Fin.sum_univ_succ, Complex.mul_re, Complex.mul_im, Complex.add_re,
      Complex.add_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
      Matrix.cons_val_zero, Pi.add_apply, Pi.smul_apply, smul_eq_mul] <;> norm_num <;> ring

/-- **R63 §3.2 (punctured-locus winding):** Along a Krylov loop avoiding all kernels of
`span(1, M, A)` (with `(cross21 A).det < 0` and finite kernel lines), the tail map `(p₂, p₃)`
has winding number `-2` (twice around the projective Krylov line, `-1` per projective turn). -/
public theorem punctured_krylov_loop_winding (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (A : Mat) (hD : (cross21 A).det < 0)
    (hK : HasFiniteKernelLines (spectralBlocks a b c d) A)
    (u v : ℂ) (hu : u ≠ 0) (hv : v ≠ 0)
    (havoid : ∀ r s : ℝ, (r ≠ 0 ∨ s ≠ 0) →
      divisionCoefficients (spectralBlocks a b c d) A
        (r • divisionVector u v + s • (spectralBlocks a b c d *ᵥ divisionVector u v)) 2 ≠ 0 ∨
      divisionCoefficients (spectralBlocks a b c d) A
        (r • divisionVector u v + s • (spectralBlocks a b c d *ᵥ divisionVector u v)) 3 ≠ 0) :
    let γ : unitInterval → ℂ := fun t =>
      divisionTail (divisionCoefficients (spectralBlocks a b c d) A
        (divisionVector (spectralEllipse a b t * u) (spectralEllipse c d t * v)))
    Continuous γ ∧ (∀ t, γ t ≠ 0) ∧ γ 0 = γ 1 ∧
      ∃ θ : unitInterval → ℝ, Continuous θ ∧
        (∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) ∧
        (θ 1 - θ 0) / (2 * Real.pi) = -2 := by
  obtain ⟨K, hK⟩ := hK
  let M := spectralBlocks a b c d
  let y : ℝ := 1 + ∑ k ∈ K,
    |(badZeta a b c d u v k).im /
      ((badZeta a b c d u v k).re * (1 - (badZeta a b c d u v k).re))|
  let ω : unitInterval → ℂ := fun s => 1 + ((y * (1 - (s : ℝ)) : ℝ) : ℂ) * I
  have hω_ne : ∀ s : unitInterval, ω s ≠ 0 := fun s h0 => by
    have := congrArg Complex.re h0; simp [ω] at this
  have hω_one : ω 1 = 1 := by simp [ω]
  let z₁ : unitInterval × unitInterval → ℂ := fun x => spectralEllipse a b x.2 * u
  let z₂ : unitInterval × unitInterval → ℂ := fun x => ω x.1 * (spectralEllipse c d x.2 * v)
  have hz₁_ne : ∀ x, z₁ x ≠ 0 := fun x => mul_ne_zero (ellipse_ne_zero a b hb x.2) hu
  have hz₂_ne : ∀ x, z₂ x ≠ 0 := fun x =>
    mul_ne_zero (hω_ne x.1) (mul_ne_zero (ellipse_ne_zero c d hd x.2) hv)
  let H : unitInterval × unitInterval → ℂ := fun x =>
    divisionTail (divisionHomotopyCoefficients a b c d A (z₁ x) (z₂ x) (x.1 : ℝ))
  have hH_cont : Continuous H := by
    have hK_cont : Continuous (fun x : unitInterval × unitInterval =>
        realKrylov M (divisionVector (z₁ x) (z₂ x))) := by
      apply continuous_matrix; intro i j
      change Continuous (fun x : unitInterval × unitInterval =>
        ((M ^ j.val) *ᵥ divisionVector (z₁ x) (z₂ x)) i)
      dsimp [Matrix.mulVec, dotProduct, divisionVector, z₁, z₂, spectralEllipse, ω]
      fun_prop
    have hKi_cont : Continuous (fun x : unitInterval × unitInterval =>
        (realKrylov M (divisionVector (z₁ x) (z₂ x)))⁻¹) := by
      apply continuous_iff_continuousAt.mpr; intro x
      apply (continuousAt_matrix_inv _ ?_).comp hK_cont.continuousAt
      simpa only [Ring.inverse_eq_inv'] using continuousAt_inv₀
        (divisionVector_cyclic a b c d hb hd hne (z₁ x) (z₂ x) (hz₁_ne x) (hz₂_ne x))
    have hq_cont : Continuous (fun x : unitInterval × unitInterval =>
        divisionHomotopyCoefficients a b c d A (z₁ x) (z₂ x) (x.1 : ℝ)) := by
      apply hKi_cont.matrix_mulVec
      dsimp [divisionHomotopyRhs, divisionVector, planarAction, z₁, z₂, spectralEllipse, ω]
      fun_prop
    dsimp [H, divisionTail]
    fun_prop
  have hH_zero (t : unitInterval) : H (0, t) =
      planarAction (interpolationL2 a c d ((c - a) ^ 2 - d ^ 2 + b ^ 2) (2 * (c - a) * d))
        (planarAction (cross21 A) (spectralEllipse a b t * u) /
          (spectralEllipse c d t * (ω 0 * v))) := by
    dsimp [H, divisionTail]
    rw [division_homotopy_zero a b c d hb hd hne A (z₁ (0, t)) (z₂ (0, t))
      (hz₁_ne (0, t)) (hz₂_ne (0, t))]
    dsimp [z₁, z₂]
    congr 2; ring
  have hH_one (t : unitInterval) : H (1, t) =
      divisionTail (divisionCoefficients M A
        (divisionVector (spectralEllipse a b t * u) (spectralEllipse c d t * v))) := by
    dsimp [H, z₁, z₂]
    rw [hω_one, one_mul, division_homotopy_coefficients_eq a b c d hb hd hne A _ _
      (mul_ne_zero (ellipse_ne_zero a b hb t) hu)
      (mul_ne_zero (ellipse_ne_zero c d hd t) hv) 1 one_ne_zero]
    simp [M]
  have hH_ne : ∀ x : unitInterval × unitInterval, H x ≠ 0 := by
    rintro ⟨s, t⟩
    by_cases hs0 : (s : ℝ) = 0
    · have hs0' : s = 0 := Subtype.ext hs0
      subst hs0'; rw [hH_zero]
      apply planar_ne_zero _ (ne_of_gt (interpolationL2_orientation a b c d hb hd hne))
      exact div_ne_zero
        (planar_ne_zero _ hD.ne _ (mul_ne_zero (ellipse_ne_zero a b hb t) hu))
        (mul_ne_zero (ellipse_ne_zero c d hd t) (mul_ne_zero (hω_ne 0) hv))
    · by_cases hs1 : (s : ℝ) = 1
      · have hs1' : s = 1 := Subtype.ext hs1
        subst hs1'; rw [hH_one, krylov_ellipse_line]
        have hcs : Real.cos (2 * Real.pi * (t : ℝ)) ≠ 0 ∨ Real.sin (2 * Real.pi * (t : ℝ)) ≠ 0 := by
          by_contra! h0
          have hh := Real.sin_sq_add_cos_sq (2 * Real.pi * (t : ℝ))
          rw [h0.1, h0.2] at hh; norm_num at hh
        intro htail0
        have hr := congrArg Complex.re htail0
        have hi := congrArg Complex.im htail0
        simp [divisionTail] at hr hi
        rcases havoid _ _ hcs with h | h
        · exact h hr
        · exact h hi
      · intro h0
        have hs_pos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
        have hs_lt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 hs1
        dsimp [H] at h0
        rw [division_homotopy_coefficients_eq a b c d hb hd hne A (z₁ (s, t)) (z₂ (s, t))
          (hz₁_ne (s, t)) (hz₂_ne (s, t)) (s : ℝ) hs0] at h0
        let ζ : ℂ := ((s : ℝ) : ℂ) * ω s
        let w' : Vec := divisionVector (spectralEllipse a b t * u) (ζ * (spectralEllipse c d t * v))
        have hw'_eq : divisionVector (z₁ (s, t)) (((s : ℝ) : ℂ) * z₂ (s, t)) = w' := by
          simp [w', z₁, z₂, ζ, mul_assoc]
        rw [hw'_eq] at h0
        have hre := congrArg Complex.re h0
        have him := congrArg Complex.im h0
        simp [divisionTail] at hre him
        have hs_ne : s ≠ 0 := fun h => hs0 (congrArg Subtype.val h)
        have hp2 : divisionCoefficients M A w' 2 = 0 := hre.resolve_left hs_ne
        have hp3 : divisionCoefficients M A w' 3 = 0 := him.resolve_left hs_ne
        have hζ_ne : ζ ≠ 0 := mul_ne_zero (Complex.ofReal_ne_zero.mpr hs0) (hω_ne s)
        have hcw' : (realKrylov M w').det ≠ 0 :=
          divisionVector_cyclic a b c d hb hd hne _ _
            (mul_ne_zero (ellipse_ne_zero a b hb t) hu)
            (mul_ne_zero hζ_ne (mul_ne_zero (ellipse_ne_zero c d hd t) hv))
        have hw'_ne : w' ≠ 0 := division_cyclic_ne_zero M w' hcw'
        have hrec := divisionCoefficients_reconstruct M A w' hcw'
        have hAw' : A *ᵥ w' = divisionCoefficients M A w' 0 • w' +
            divisionCoefficients M A w' 1 • (M *ᵥ w') := by
          rw [← hrec]; ext i; rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
          change ((M ^ 0) *ᵥ w') i * divisionCoefficients M A w' 0 +
            ((M ^ 1) *ᵥ w') i * divisionCoefficients M A w' 1 +
            ((M ^ 2) *ᵥ w') i * divisionCoefficients M A w' 2 +
            ((M ^ 3) *ᵥ w') i * divisionCoefficients M A w' 3 = _
          simp [hp2, hp3, mul_comm]
        have hker : ((-divisionCoefficients M A w' 0) • (1 : Mat) +
            (-divisionCoefficients M A w' 1) • M + (1 : ℝ) • A) *ᵥ w' = 0 := by
          rw [Matrix.add_mulVec, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
            Matrix.smul_mulVec, Matrix.one_mulVec, one_smul, hAw']
          module
        obtain ⟨k, hkK, r, hr⟩ := hK _ _ 1 w' (Or.inr (Or.inr one_ne_zero)) hw'_ne hker
        have hr_ne : r ≠ 0 := fun h => hw'_ne (by simpa [h] using hr)
        have h1 : spectralEllipse a b t * u = (r : ℂ) * ⟨k 0, k 1⟩ := by
          apply Complex.ext
          · simpa [w', divisionVector] using congrFun hr 0
          · simpa [w', divisionVector] using congrFun hr 1
        have h2 : ζ * (spectralEllipse c d t * v) = (r : ℂ) * ⟨k 2, k 3⟩ := by
          apply Complex.ext
          · simpa [w', divisionVector] using congrFun hr 2
          · simpa [w', divisionVector] using congrFun hr 3
        have hζ_eq : ζ = badZeta a b c d u v k :=
          badZeta_eq_of_proportional a b c d hb hd u v ζ hu hv k t r hr_ne h1 h2
        have hre_eq : (badZeta a b c d u v k).re = (s : ℝ) := by
          rw [← hζ_eq]; simp [ζ, ω]
        have him_eq : (badZeta a b c d u v k).im = y * (s : ℝ) * (1 - (s : ℝ)) := by
          rw [← hζ_eq]; simp [ζ, ω]; ring
        have hprod_pos : 0 < (s : ℝ) * (1 - (s : ℝ)) := mul_pos hs_pos (sub_pos.mpr hs_lt)
        have hy_eq : y = (badZeta a b c d u v k).im /
            ((badZeta a b c d u v k).re * (1 - (badZeta a b c d u v k).re)) := by
          rw [hre_eq, him_eq, eq_div_iff hprod_pos.ne']; ring
        have hle : |(badZeta a b c d u v k).im /
            ((badZeta a b c d u v k).re * (1 - (badZeta a b c d u v k).re))| ≤
            ∑ q ∈ K, |(badZeta a b c d u v q).im /
              ((badZeta a b c d u v q).re * (1 - (badZeta a b c d u v q).re))| :=
          Finset.single_le_sum (f := fun q : Vec => |(badZeta a b c d u v q).im /
              ((badZeta a b c d u v q).re * (1 - (badZeta a b c d u v q).re))|)
            (fun _ _ => abs_nonneg _) hkK
        linarith [le_abs_self ((badZeta a b c d u v k).im /
          ((badZeta a b c d u v k).re * (1 - (badZeta a b c d u v k).re)))]
  have hH_loop : ∀ s : unitInterval, H (s, 0) = H (s, 1) := by
    intro s; simp [H, z₁, z₂, spectralEllipse]
  -- Winding at s = 0 via negative cross21 and orientation-preserving interpolationL2
  obtain ⟨θ₁, hθ₁c, hθ₁, hθ₁w⟩ := division_spectralEllipse_angle a b hb u
  obtain ⟨θ₂, hθ₂c, hθ₂, hθ₂w⟩ := division_spectralEllipse_angle c d hd (ω 0 * v)
  obtain ⟨α, hαc, hα, hαw⟩ := winding_negative_planar_quotient (cross21 A) hD
    (fun t => spectralEllipse a b t * u) (fun t => spectralEllipse c d t * (ω 0 * v))
    (by dsimp [spectralEllipse]; fun_prop) (by dsimp [spectralEllipse]; fun_prop)
    (fun t => mul_ne_zero (ellipse_ne_zero a b hb t) hu)
    (fun t => mul_ne_zero (ellipse_ne_zero c d hd t) (mul_ne_zero (hω_ne 0) hv))
    1 (Or.inl rfl) (by simp [spectralEllipse]) (by simp [spectralEllipse])
    θ₁ θ₂ hθ₁c hθ₂c hθ₁ hθ₂
  let qLoop : unitInterval → ℂ := fun t =>
    planarAction (cross21 A) (spectralEllipse a b t * u) /
      (spectralEllipse c d t * (ω 0 * v))
  have hqLoop_cont : Continuous qLoop :=
    Continuous.div (by dsimp [planarAction, spectralEllipse]; fun_prop)
      (by dsimp [spectralEllipse]; fun_prop)
      (fun t => mul_ne_zero (ellipse_ne_zero c d hd t) (mul_ne_zero (hω_ne 0) hv))
  have hqLoop_ne : ∀ t, qLoop t ≠ 0 := fun t => div_ne_zero
    (planar_ne_zero _ hD.ne _ (mul_ne_zero (ellipse_ne_zero a b hb t) hu))
    (mul_ne_zero (ellipse_ne_zero c d hd t) (mul_ne_zero (hω_ne 0) hv))
  have hqLoop_loop : qLoop 0 = qLoop 1 := by simp [qLoop, spectralEllipse]
  obtain ⟨θ₀, hθ₀c, hθ₀, hθ₀w⟩ := winding_positive_planar _
    (interpolationL2_orientation a b c d hb hd hne) qLoop hqLoop_cont hqLoop_ne hqLoop_loop
    α hαc hα
  -- Transfer winding from s = 0 to s = 1
  obtain ⟨θ, hθc, hθ⟩ := continuous_angle_lift_of_nonvanishing (fun t => H (1, t))
    (hH_cont.comp (continuous_const.prodMk continuous_id)) (fun t => hH_ne (1, t))
  have hwind := winding_eq_of_homotopy H hH_cont hH_ne hH_loop θ₀ θ hθ₀c hθc
    (by intro t; rw [hH_zero]; exact hθ₀ t) hθ
  have hwind_val : (θ 1 - θ 0) / (2 * Real.pi) = -2 := by
    rw [← hwind, hθ₀w, hαw, hθ₁w, hθ₂w]
    have hpi : (2 * Real.pi : ℝ) ≠ 0 := by positivity
    field_simp [hpi]; ring
  have hγ_eq : (fun t : unitInterval =>
      divisionTail (divisionCoefficients (spectralBlocks a b c d) A
        (divisionVector (spectralEllipse a b t * u) (spectralEllipse c d t * v)))) =
      fun t => H (1, t) := funext fun t => (hH_one t).symm
  refine ⟨?_, ?_, ?_, θ, hθc, ?_, hwind_val⟩
  · rw [hγ_eq]; exact hH_cont.comp (continuous_const.prodMk continuous_id)
  · intro t; dsimp only; rw [← hH_one t]; exact hH_ne (1, t)
  · dsimp only; rw [← hH_one 0, ← hH_one 1]; exact hH_loop 1
  · intro t; dsimp only; rw [← hH_one t]; exact hθ t

/-- On an avoiding Krylov loop with `(cross21 A).det < 0`, there is a parameter where
`p₃ = 0` and `p₂ < 0`. -/
public theorem exists_f3_neg_p2_on_avoiding_krylov_loop (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (A : Mat) (hD : (cross21 A).det < 0)
    (hK : HasFiniteKernelLines (spectralBlocks a b c d) A)
    (u v : ℂ) (hu : u ≠ 0) (hv : v ≠ 0)
    (havoid : ∀ r s : ℝ, (r ≠ 0 ∨ s ≠ 0) →
      divisionCoefficients (spectralBlocks a b c d) A
        (r • divisionVector u v + s • (spectralBlocks a b c d *ᵥ divisionVector u v)) 2 ≠ 0 ∨
      divisionCoefficients (spectralBlocks a b c d) A
        (r • divisionVector u v + s • (spectralBlocks a b c d *ᵥ divisionVector u v)) 3 ≠ 0) :
    ∃ t : unitInterval,
      divisionCoefficients (spectralBlocks a b c d) A
        (divisionVector (spectralEllipse a b t * u) (spectralEllipse c d t * v)) 3 = 0 ∧
      divisionCoefficients (spectralBlocks a b c d) A
        (divisionVector (spectralEllipse a b t * u) (spectralEllipse c d t * v)) 2 < 0 := by
  obtain ⟨hγc, hγn, hγl, θ, hθc, hθ, hwind⟩ :=
    punctured_krylov_loop_winding a b c d hb hd hne A hD hK u v hu hv havoid
  have hwne : θ 1 - θ 0 ≠ 0 := by
    intro hz; rw [hz, zero_div] at hwind; norm_num at hwind
  obtain ⟨t, hti, htr⟩ :=
    exists_negative_ray_of_angle_increment_ne_zero _ hγc hγn hγl θ hθc hθ hwne
  exact ⟨t, by simpa [divisionTail] using hti, by simpa [divisionTail] using htr⟩

/-! ### Part 4: Strict `β_A(w) < 0` on an Avoiding Krylov Line (R63 §3.3 Lemma 3.1) -/

private theorem normalized_beta_neg_of_krylov_avoiding (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) (A : Mat) (hD : (cross21 A).det < 0)
    (hK : HasFiniteKernelLines (spectralBlocks a b c d) A)
    (u v : ℂ) (hu : u ≠ 0) (hv : v ≠ 0)
    (hAw : A *ᵥ divisionVector u v = (spectralBlocks a b c d) ^ 2 *ᵥ divisionVector u v)
    (havoid : ∀ r s : ℝ, (r ≠ 0 ∨ s ≠ 0) →
      divisionCoefficients (spectralBlocks a b c d) A
        (r • divisionVector u v + s • (spectralBlocks a b c d *ᵥ divisionVector u v)) 2 ≠ 0 ∨
      divisionCoefficients (spectralBlocks a b c d) A
        (r • divisionVector u v + s • (spectralBlocks a b c d *ᵥ divisionVector u v)) 3 ≠ 0) :
    divisionBeta (spectralBlocks a b c d) A (divisionVector u v) < 0 := by
  let M := spectralBlocks a b c d
  let w := divisionVector u v
  have hc := divisionVector_cyclic a b c d hb hd hne u v hu hv
  obtain ⟨t, ht3, ht2⟩ :=
    exists_f3_neg_p2_on_avoiding_krylov_loop a b c d hb hd hne A hD hK u v hu hv havoid
  let S := Real.sin (2 * Real.pi * (t : ℝ))
  let C := Real.cos (2 * Real.pi * (t : ℝ))
  have hline := krylov_ellipse_line a b c d u v t
  change divisionVector _ _ = C • w + S • (M *ᵥ w) at hline
  rw [hline] at ht3 ht2
  have hcoeff := divisionCoefficients_eq_single_of_normalized M A w hc hAw
  by_cases hS : S = 0
  · have hC : C ≠ 0 := by
      have hh := Real.sin_sq_add_cos_sq (2 * Real.pi * (t : ℝ))
      change S ^ 2 + C ^ 2 = 1 at hh
      intro hz; rw [hS, hz] at hh; norm_num at hh
    simp only [hS, zero_smul, add_zero] at ht2
    rw [divisionCoefficients_smul M A w hc C hC, hcoeff] at ht2
    norm_num at ht2
  · have he : C • w + S • (M *ᵥ w) = S • (M *ᵥ w - (-C / S) • w) := by
      ext i
      simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
      field_simp [hS]
      ring
    have hct : (realKrylov M (M *ᵥ w - (-C / S) • w)).det ≠ 0 := by
      have hrew : M *ᵥ w - (-C / S) • w = (C / S) • w + (1 : ℝ) • (M *ᵥ w) := by
        ext i; simp; ring
      rw [hrew]
      exact spectral_krylov_line_cyclic a b c d (C / S) 1 hb hd (Or.inr one_ne_zero) w hc
    rw [he, divisionCoefficients_smul M A _ hct S hS] at ht3 ht2
    have hi := division_projective_line_tail_identity M A w hc hAw (-C / S) hct
    rw [ht3, mul_zero, add_zero] at hi
    rw [divisionBeta_eq_tail_of_normalized M A w hc hAw]
    linarith

private theorem cross21_affine_det (a b c d : ℝ) (A : Mat) (r s t : ℝ) :
    (cross21 (r • A + s • (1 : Mat) + t • spectralBlocks a b c d)).det =
      r ^ 2 * (cross21 A).det := by
  simp [cross21, spectralBlocks, Matrix.det_fin_two]
  ring

/-- **R63 §3.3 Lemma 3.1 (tail-avoidance + finite-kernel-lines form):**
If `w` is cyclic, `p₃(w) = 0`, `(cross21 A).det < 0`, `span(1, M, A)` has finite kernel lines,
and the tail `(p₂, p₃)` never vanishes on `span(w, M w) \ {0}`, then `divisionBeta M A w < 0`. -/
public theorem finite_kernel_lines_beta_neg_of_tail_avoids (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hD : (cross21 A).det < 0)
    (hK : HasFiniteKernelLines (spectralBlocks a b c d) A)
    (w : Vec) (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0)
    (havoid : ∀ r s : ℝ, (r ≠ 0 ∨ s ≠ 0) →
      divisionCoefficients (spectralBlocks a b c d) A
        (r • w + s • (spectralBlocks a b c d *ᵥ w)) 2 ≠ 0 ∨
      divisionCoefficients (spectralBlocks a b c d) A
        (r • w + s • (spectralBlocks a b c d *ᵥ w)) 3 ≠ 0) :
    divisionBeta (spectralBlocks a b c d) A w < 0 := by
  let M := spectralBlocks a b c d
  let u : ℂ := ⟨w 0, w 1⟩
  let v : ℂ := ⟨w 2, w 3⟩
  have hw : divisionVector u v = w := by ext i; fin_cases i <;> rfl
  have hu : u ≠ 0 := by
    intro h
    have hr := congrArg Complex.re h; have hi := congrArg Complex.im h
    simp only [u, Complex.zero_re, Complex.zero_im] at hr hi
    exact hc (by simp [spectral_realKrylov_det, hr, hi])
  have hv : v ≠ 0 := by
    intro h
    have hr := congrArg Complex.re h; have hi := congrArg Complex.im h
    simp only [v, Complex.zero_re, Complex.zero_im] at hr hi
    exact hc (by simp [spectral_realKrylov_det, hr, hi])
  have h2 : divisionCoefficients M A w 2 ≠ 0 := by
    have h10 := havoid 1 0 (Or.inl one_ne_zero)
    simp only [one_smul, zero_smul, add_zero] at h10
    exact h10.resolve_right (not_not.mpr h3)
  let B : Mat := normalizedDivisionGenerator M A w
  have hBD : (cross21 B).det < 0 := by
    dsimp [B, normalizedDivisionGenerator]
    rw [cross21_affine_det]
    exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero (inv_ne_zero h2)) hD
  have hBK : HasFiniteKernelLines M B :=
    hasFiniteKernelLines_affine M A hK _ _ _ (inv_ne_zero h2)
  have hBw : B *ᵥ divisionVector u v = M ^ 2 *ᵥ divisionVector u v := by
    simpa only [hw] using normalizedDivisionGenerator_apply M A w hc h3 h2
  have hBavoid : ∀ r s : ℝ, (r ≠ 0 ∨ s ≠ 0) →
      divisionCoefficients M B
        (r • divisionVector u v + s • (M *ᵥ divisionVector u v)) 2 ≠ 0 ∨
      divisionCoefficients M B
        (r • divisionVector u v + s • (M *ᵥ divisionVector u v)) 3 ≠ 0 := by
    intro r s hrs
    rw [hw]
    have hcv := spectral_krylov_line_cyclic a b c d r s hb hd hrs w hc
    have hp2 := divisionCoefficients_affine_tail M A (r • w + s • (M *ᵥ w)) hcv
      (divisionCoefficients M A w 2)⁻¹
      (-(divisionCoefficients M A w 0) / divisionCoefficients M A w 2)
      (-(divisionCoefficients M A w 1) / divisionCoefficients M A w 2)
      2 (by decide) (by decide)
    have hp3 := divisionCoefficients_affine_tail M A (r • w + s • (M *ᵥ w)) hcv
      (divisionCoefficients M A w 2)⁻¹
      (-(divisionCoefficients M A w 0) / divisionCoefficients M A w 2)
      (-(divisionCoefficients M A w 1) / divisionCoefficients M A w 2)
      3 (by decide) (by decide)
    rcases havoid r s hrs with h | h
    · exact Or.inl (by dsimp [B, normalizedDivisionGenerator]; rw [hp2]; exact mul_ne_zero (inv_ne_zero h2) h)
    · exact Or.inr (by dsimp [B, normalizedDivisionGenerator]; rw [hp3]; exact mul_ne_zero (inv_ne_zero h2) h)
  have hneg := normalized_beta_neg_of_krylov_avoiding a b c d hb hd hne B hBD hBK u v hu hv hBw hBavoid
  rw [hw, normalizedDivisionGenerator_beta M A w hc h3] at hneg
  exact neg_of_mul_neg_right hneg (sq_nonneg _)

/-- Tail nonvanishing on `span(w, M w) \ {0}` follows from the Krylov plane avoiding all
nonzero kernels of singular members of `span(1, M, A)`. -/
public theorem tail_avoids_of_krylov_span_avoids_kernels (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (A : Mat) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (havoid : ∀ (r s t : ℝ) (v : Vec),
      (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) → v ≠ 0 →
      (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0 →
      v ∉ Submodule.span ℝ ({w, spectralBlocks a b c d *ᵥ w} : Set Vec)) :
    ∀ r s : ℝ, (r ≠ 0 ∨ s ≠ 0) →
      divisionCoefficients (spectralBlocks a b c d) A
        (r • w + s • (spectralBlocks a b c d *ᵥ w)) 2 ≠ 0 ∨
      divisionCoefficients (spectralBlocks a b c d) A
        (r • w + s • (spectralBlocks a b c d *ᵥ w)) 3 ≠ 0 := by
  let M := spectralBlocks a b c d
  intro r s hrs
  by_contra! hz
  let v := r • w + s • (M *ᵥ w)
  have hcv : (realKrylov M v).det ≠ 0 := spectral_krylov_line_cyclic a b c d r s hb hd hrs w hc
  have hv_ne : v ≠ 0 := division_cyclic_ne_zero M v hcv
  have hrec := divisionCoefficients_reconstruct M A v hcv
  have hz1 : divisionCoefficients M A v 2 = 0 := hz.1
  have hz2 : divisionCoefficients M A v 3 = 0 := hz.2
  have hAv : A *ᵥ v = divisionCoefficients M A v 0 • v +
      divisionCoefficients M A v 1 • (M *ᵥ v) := by
    rw [← hrec]; ext i; rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    change ((M ^ 0) *ᵥ v) i * divisionCoefficients M A v 0 +
      ((M ^ 1) *ᵥ v) i * divisionCoefficients M A v 1 +
      ((M ^ 2) *ᵥ v) i * divisionCoefficients M A v 2 +
      ((M ^ 3) *ᵥ v) i * divisionCoefficients M A v 3 = _
    simp [hz1, hz2, mul_comm]
  have hker : ((-divisionCoefficients M A v 0) • (1 : Mat) +
      (-divisionCoefficients M A v 1) • M + (1 : ℝ) • A) *ᵥ v = 0 := by
    rw [Matrix.add_mulVec, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
      Matrix.smul_mulVec, Matrix.one_mulVec, one_smul, hAv]
    module
  have hv_mem : v ∈ Submodule.span ℝ ({w, M *ᵥ w} : Set Vec) :=
    Submodule.add_mem _ (Submodule.smul_mem _ r (Submodule.subset_span (by simp)))
      (Submodule.smul_mem _ s (Submodule.subset_span (by simp)))
  exact havoid _ _ 1 v (Or.inr (Or.inr one_ne_zero)) hv_ne hker hv_mem

/-- **R63 §3.3 Lemma 3.1 (main theorem):** If `M = spectralBlocks a b c d` (`b, d > 0`,
`(a, b) ≠ (c, d)`), `span(1, M, A)` has finitely many real projective singular points all of
rank 3, `(cross21 A).det < 0`, and `w` is cyclic with `p₃(w) = 0` whose Krylov plane
`span(w, M w)` avoids all nonzero kernels of `span(1, M, A)`, then `divisionBeta M A w < 0`. -/
public theorem finite_rank3_beta_neg_of_krylov_line_avoids (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hfin : HasFiniteRank3SingularLocus (spectralBlocks a b c d) A)
    (hD : (cross21 A).det < 0)
    (w : Vec) (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0)
    (havoid : ∀ (r s t : ℝ) (v : Vec),
      (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) → v ≠ 0 →
      (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0 →
      v ∉ Submodule.span ℝ ({w, spectralBlocks a b c d *ᵥ w} : Set Vec)) :
    divisionBeta (spectralBlocks a b c d) A w < 0 :=
  finite_kernel_lines_beta_neg_of_tail_avoids a b c d hb hd hne A hD
    (hasFiniteKernelLines_of_hasFiniteRank3SingularLocus _ A hfin) w hc h3
    (tail_avoids_of_krylov_span_avoids_kernels a b c d hb hd A w hc havoid)

/-- Combined §2.2 + §3.3 corollary: nonzero cross determinants already imply `(cross21 A).det < 0`,
yielding `divisionBeta M A w < 0` on any avoiding Krylov line with `p₃(w) = 0`. -/
public theorem finite_rank3_beta_neg_of_cross_det_ne_zero (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hfin : HasFiniteRank3SingularLocus (spectralBlocks a b c d) A)
    (hB : (cross12 A).det ≠ 0) (hD : (cross21 A).det ≠ 0)
    (w : Vec) (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0)
    (havoid : ∀ (r s t : ℝ) (v : Vec),
      (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) → v ≠ 0 →
      (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0 →
      v ∉ Submodule.span ℝ ({w, spectralBlocks a b c d *ᵥ w} : Set Vec)) :
    divisionBeta (spectralBlocks a b c d) A w < 0 :=
  finite_rank3_beta_neg_of_krylov_line_avoids a b c d hb hd hne A hfin
    (finite_rank3_cross_det_neg a b c d hb hd A hfin hB hD).2 w hc h3 havoid

/-- Direct `etaInfinity < 0` corollary for R63 Theorem 5.1 (Semidefinite Triple Transfer). -/
public theorem finite_rank3_eta_neg_of_krylov_line_avoids (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (Ω A : Mat)
    (hfin : HasFiniteRank3SingularLocus (spectralBlocks a b c d) A)
    (hB : (cross12 A).det ≠ 0) (hD : (cross21 A).det ≠ 0)
    (w x : Vec) (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0)
    (hx : (Ω *ᵥ w) ⬝ᵥ x = 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0)
    (hU : uFactor (spectralBlocks a b c d) Ω w x ≠ 0)
    (havoid : ∀ (r s t : ℝ) (v : Vec),
      (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) → v ≠ 0 →
      (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0 →
      v ∉ Submodule.span ℝ ({w, spectralBlocks a b c d *ᵥ w} : Set Vec)) :
    etaInfinity (spectralBlocks a b c d) Ω A w x < 0 :=
  division_eta_neg_of_beta_neg _ Ω A w x hc h0 h1 hx h3 hU
    (finite_rank3_beta_neg_of_cross_det_ne_zero a b c d hb hd hne A hfin hB hD w hc h3 havoid)

end Maxrank444.Real.Div443
