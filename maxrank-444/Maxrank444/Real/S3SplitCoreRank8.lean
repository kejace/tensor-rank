module

public import Maxrank444.Real.S2RankOneAndS3TangentRank8
public import Maxrank444.Real.S2BoundaryAndS3Completion
public import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Eigenspace.Charpoly

/-!
# S3 split-core completion: certified intermediate results

This file proves the rank-two crossed boundary, a four-distinct-root spectral
criterion, finite-scale root persistence, and the rank accounting from an
actual diagonal-completion witness. It does not yet prove existence of a
completion for arbitrary independent borders (R17 Theorem 6.1).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology
set_option maxRecDepth 4096

/-- The matrix at the semisimple crossed-support boundary. -/
def s3CrossedBoundary (p q r l k m n : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, p, 0; q, l, r, m; 0, 0, k, 0; 0, 0, n, 0]

/-- An explicit basis candidate for the two-dimensional kernel. -/
def s3CrossedBoundaryKernel (q l m : ℝ) : Matrix (Fin 4) (Fin 2) ℝ :=
  !![m, 0; 0, m; 0, 0; -q, -l]

public theorem s3_crossed_boundary_kernel (p q r l k m n : ℝ) :
    s3CrossedBoundary p q r l k m n * s3CrossedBoundaryKernel q l m = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s3CrossedBoundary, s3CrossedBoundaryKernel, Matrix.mul_apply,
      Fin.sum_univ_four] <;> ring

public theorem s3_crossed_boundary_kernel_independent (q l m : ℝ) (hm : m ≠ 0) :
    LinearIndependent ℝ (s3CrossedBoundaryKernel q l m).col := by
  apply Fintype.linearIndependent_iff.mpr
  intro c hc
  have h0 := congrFun hc 0
  have h1 := congrFun hc 1
  simp [s3CrossedBoundaryKernel, Matrix.col, Fin.sum_univ_two] at h0 h1
  have hc0 : c 0 = 0 := h0.resolve_right hm
  have hc1 : c 1 = 0 := h1.resolve_right hm
  intro i
  fin_cases i <;> assumption

/-- The crossed boundary has exactly the nullity required for semisimplicity. -/
public theorem s3_crossed_boundary_rank (p q r l k m n : ℝ)
    (hm : m ≠ 0) (hn : n ≠ 0) :
    Matrix.rank (s3CrossedBoundary p q r l k m n) = 2 := by
  let C : Matrix (Fin 4) (Fin 2) ℝ := !![p, 0; r, 1; k, 0; n, 0]
  let D : Matrix (Fin 2) (Fin 4) ℝ := !![0, 0, 1, 0; q, l, 0, m]
  have hCD : s3CrossedBoundary p q r l k m n = C * D := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [C, D, s3CrossedBoundary, Matrix.mul_apply, Fin.sum_univ_two]
  apply le_antisymm
  · rw [hCD]
    exact (Matrix.rank_mul_le_left C D).trans (by simpa using C.rank_le_card_width)
  · let a : Fin 2 → Fin 4 := ![1, 3]
    let b : Fin 2 → Fin 4 := ![2, 3]
    have hd : ((s3CrossedBoundary p q r l k m n).submatrix a b).det ≠ 0 := by
      simpa [s3CrossedBoundary, a, b, Matrix.det_fin_two, Matrix.submatrix] using
        neg_ne_zero.mpr (mul_ne_zero hm hn)
    have hr := Matrix.rank_of_det_ne_zero hd
    have hle := Matrix.rank_submatrix_le (s3CrossedBoundary p q r l k m n) a b
    simpa [hr] using hle

/-- The actual boundary matrix, with its nonzero last border entry retained. -/
public theorem s3_crossed_original_boundary
    (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ) (M N l₁ l₂ : ℝ → ℝ)
    (α r : ℝ) (h00 : B 0 0 0 = 0) (h01 : B 0 0 1 = 0)
    (h20 : B 0 2 0 = 0) (h21 : B 0 2 1 = 0) :
    s3CrossedOriginal B M N l₁ l₂ α 0 r =
      s3CrossedBoundary (B 0 0 2) (B 0 1 0) (B 0 1 2)
        (r⁻¹ * l₁ 0) (r⁻¹ * l₂ 0) (M 0) (N 0) := by
  simp [s3CrossedOriginal, s3CrossedBoundary, h00, h01, h20, h21]

/-- Four distinct real roots supply an actual four-term pencil decomposition. -/
public theorem s3_pencil_rank_le_four_of_distinct_roots
    (G M : Matrix (Fin 4) (Fin 4) ℝ) (hg : G.det ≠ 0)
    (d : Fin 4 → ℝ) (hd : Function.Injective d)
    (hr : ∀ i, (d i • G - M).det = 0) :
    HasRankLe (![G, M] : Tensor3 ℝ 4 4 2) 4 := by
  classical
  have hu : IsUnit G.det := isUnit_iff_ne_zero.mpr hg
  have he (i : Fin 4) : Module.End.HasEigenvalue (G⁻¹ * M).toLin' (d i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot, Matrix.eval_charpoly]
    have hm : scalar (Fin 4) (d i) - G⁻¹ * M = G⁻¹ * (d i • G - M) := by
      simp [Matrix.mul_sub, Matrix.nonsing_inv_mul G hu,
        Matrix.scalar, Matrix.smul_one_eq_diagonal]
    rw [hm, Matrix.det_mul, hr i, mul_zero]
  choose v hv using fun i ↦ (he i).exists_hasEigenvector
  let β := basisOfPiSpaceOfLinearIndependent
    (Module.End.eigenvectors_linearIndependent' (G⁻¹ * M).toLin' d hd v hv)
  let β₀ := Pi.basisFun ℝ (Fin 4)
  let P := β₀.toMatrix β
  let V := β.toMatrix β₀
  have hPV : P * V = 1 := β₀.toMatrix_mul_toMatrix_flip β
  have hMP : (G⁻¹ * M) * P = P * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    have hP (i j : Fin 4) : P i j = v j i := by
      simp [P, β, β₀, Module.Basis.toMatrix_apply]
    simp only [Matrix.mul_apply, hP]
    have hij := congrFun ((hv j).apply_eq_smul) i
    change (∑ k, (G⁻¹ * M) i k * v j k) = v j i * d j
    change (∑ k, (G⁻¹ * M) i k * v j k) = d j * v j i at hij
    simpa only [mul_comm] using hij
  have hG : G = (G * P) * diagonal (fun _ ↦ 1) * V := by
    simp [Matrix.diagonal_one, Matrix.mul_assoc, hPV]
  have hM : M = (G * P) * diagonal d * V := by
    rw [Matrix.mul_assoc G P, ← hMP]
    simp [Matrix.mul_assoc, hPV, Matrix.mul_nonsing_inv_cancel_left G M hu]
  have h := hasRankLe_mul_right V (hasRankLe_mul_left (G * P)
    (hasRankLe_of_diag (![fun _ ↦ 1, d] : Fin 2 → Fin 4 → ℝ)))
  convert h using 1
  funext k
  fin_cases k
  · exact hG
  · exact hM

/-- One rank-one subtraction leaves precisely the Schur core in the upper block. -/
public theorem s3_rank_one_subtraction
    (B : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) :
    s3Bordered B u v + diagonal ![0, 0, 0, 1] -
      vecMulVec ![u 0, u 1, u 2, 1] ![v 0, v 1, v 2, 1] =
      s3Bordered (B - vecMulVec u v) 0 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [s3Bordered, Matrix.vecMulVec, Matrix.diagonal_apply]

/-- Three diagonal generators cover all upper diagonal slices, including repeats. -/
public theorem s3_diagonal_rank_le_three {p : ℕ} (d : Fin p → Fin 3 → ℝ) :
    HasRankLe (fun k ↦ diagonal ![d k 0, d k 1, d k 2, 0]) 3 := by
  refine ⟨![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0]],
    ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0]], fun l k ↦ d k l, ?_⟩
  intro k i j
  fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_three]

/-- The normalized `1 + 3 + 4` assembly, from an actual completion witness.
No simplicity or distinctness condition is imposed on the Schur-core entries `d`.
The completion hypothesis is not an existence theorem. -/
public theorem s3_normalized_hasRankLe_eight_of_completion
    (T : Tensor3 ℝ 4 4 4) (d c₁ c₂ : Fin 3 → ℝ) (x y : Fin 4 → ℝ)
    (h₀ : T 0 = diagonal ![1, 1, 1, 0])
    (h₃ : T 3 = diagonal ![d 0, d 1, d 2, 0] + vecMulVec x y)
    (hp : HasRankLe (![T 1 + diagonal ![c₁ 0, c₁ 1, c₁ 2, 0],
      T 2 + diagonal ![c₂ 0, c₂ 1, c₂ 2, 0]] : Tensor3 ℝ 4 4 2) 4) :
    HasRankLe T 8 := by
  let a : Fin 4 → Fin 3 → ℝ := ![fun _ ↦ 1, -c₁, -c₂, d]
  let D : Tensor3 ℝ 4 4 4 := fun k ↦ diagonal ![a k 0, a k 1, a k 2, 0]
  let Q : Tensor3 ℝ 4 4 4 := ![0,
    T 1 + diagonal ![c₁ 0, c₁ 1, c₁ 2, 0],
    T 2 + diagonal ![c₂ 0, c₂ 1, c₂ 2, 0], 0]
  let R : Tensor3 ℝ 4 4 4 := rankOne x y ![0, 0, 0, 1]
  have hD : HasRankLe D 3 := s3_diagonal_rank_le_three a
  have hR : HasRankLe R 1 := hasRankLe_rankOne x y ![0, 0, 0, 1]
  have hQ : HasRankLe Q 4 := by
    obtain ⟨u, v, w, hw⟩ := hp
    refine ⟨u, v, fun l ↦ ![0, w l 0, w l 1, 0], ?_⟩
    intro k i j
    fin_cases k
    · simp [Q]
    · simpa [Q] using hw 0 i j
    · simpa [Q] using hw 1 i j
    · simp [Q]
  have heq : T = R + D + Q := by
    funext k
    change T k = R k + D k + Q k
    fin_cases k
    · change T 0 = R 0 + D 0 + Q 0
      rw [h₀]
      ext i j
      simp [R, D, Q, a, rankOne]
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [R, D, Q, a, rankOne]
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [R, D, Q, a, rankOne]
    · change T 3 = R 3 + D 3 + Q 3
      rw [h₃]
      ext i j
      simp [R, D, Q, a, rankOne, Matrix.vecMulVec, add_comm]
  rw [heq]
  exact hasRankLe_add (hasRankLe_add hR hD) hQ

/-- Rank-nullity makes the double-root kernel dimension exact. -/
public theorem s3_crossed_boundary_nullity (p q r l k m n : ℝ)
    (hm : m ≠ 0) (hn : n ≠ 0) :
    Module.finrank ℝ (LinearMap.ker
      (s3CrossedBoundary p q r l k m n).mulVecLin) = 2 := by
  have h := (s3CrossedBoundary p q r l k m n).mulVecLin.finrank_range_add_finrank_ker
  have hr := s3_crossed_boundary_rank p q r l k m n hm hn
  change Module.finrank ℝ (LinearMap.range
    (s3CrossedBoundary p q r l k m n).mulVecLin) = 2 at hr
  simp only [Module.finrank_pi, Fintype.card_fin] at h
  omega

/-- Four disjoint limiting sign changes give four distinct roots at finite scale. -/
public theorem s3_eventually_four_roots_of_sign_changes
    (f : ℝ → ℝ → ℝ) (hf : ∀ H, Continuous (f H))
    (a b u v : Fin 4 → ℝ) (hab : ∀ i, a i < b i)
    (hsep : ∀ i j, i < j → b i ≤ a j)
    (ha : ∀ i, Tendsto (fun H ↦ f H (a i)) atTop (𝓝 (u i)))
    (hb : ∀ i, Tendsto (fun H ↦ f H (b i)) atTop (𝓝 (v i)))
    (hs : ∀ i, u i * v i < 0) :
    ∀ᶠ H in atTop, ∃ d : Fin 4 → ℝ,
      Function.Injective d ∧ ∀ i, f H (d i) = 0 := by
  have h (i : Fin 4) : ∀ᶠ H in atTop, ∃ r ∈ Ioo (a i) (b i), f H r = 0 :=
    exists_root_of_tendsto_sign_change f hf (hab i) (ha i) (hb i) (hs i)
  filter_upwards [Filter.eventually_all.mpr h] with H hH
  choose d hd hz using hH
  refine ⟨d, ?_, hz⟩
  intro i j hij
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hij' := hsep i j hlt
    have hi := (hd i).2
    have hj := (hd j).1
    linarith
  · have hji' := hsep j i hgt
    have hi := (hd i).1
    have hj := (hd j).2
    linarith

/-- The normalized Schur-core consequence, conditional on an actual completion. -/
public theorem s3_diagonal_schurCore_hasRankLe_eight_of_completion
    (T : Tensor3 ℝ 4 4 4) (B : Matrix (Fin 3) (Fin 3) ℝ)
    (u v d c₁ c₂ : Fin 3 → ℝ)
    (h₀ : T 0 = diagonal ![1, 1, 1, 0])
    (h₃ : T 3 = s3Bordered B u v + diagonal ![0, 0, 0, 1])
    (hcore : B - vecMulVec u v = diagonal d)
    (hp : HasRankLe (![T 1 + diagonal ![c₁ 0, c₁ 1, c₁ 2, 0],
      T 2 + diagonal ![c₂ 0, c₂ 1, c₂ 2, 0]] : Tensor3 ℝ 4 4 2) 4) :
    HasRankLe T 8 := by
  have he := s3_rank_one_subtraction B u v
  rw [hcore] at he
  have hdiag : s3Bordered (diagonal d) 0 0 = diagonal ![d 0, d 1, d 2, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [s3Bordered]
  rw [hdiag] at he
  exact s3_normalized_hasRankLe_eight_of_completion T d c₁ c₂
    ![u 0, u 1, u 2, 1] ![v 0, v 1, v 2, 1] h₀
      (h₃.trans (sub_eq_iff_eq_add.mp he)) hp

/-- The exceptional crossed pencil has rank exactly two at the double root,
for every scale, with no regularity assumption on the other member. -/
public theorem s3_crossed_original_rank_at_zero
    (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ) (M N l₁ l₂ : ℝ → ℝ)
    (α r : ℝ) (h00 : B 0 0 0 = 0) (h01 : B 0 0 1 = 0)
    (h20 : B 0 2 0 = 0) (h21 : B 0 2 1 = 0)
    (hm : M 0 ≠ 0) (hn : N 0 ≠ 0) :
    Matrix.rank (s3CrossedOriginal B M N l₁ l₂ α 0 r) = 2 := by
  rw [s3_crossed_original_boundary B M N l₁ l₂ α r h00 h01 h20 h21]
  exact s3_crossed_boundary_rank _ _ _ _ _ _ _ hm hn

/-- The corresponding two explicit kernel vectors at the original double root. -/
public theorem s3_crossed_original_kernel_at_zero
    (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ) (M N l₁ l₂ : ℝ → ℝ)
    (α r : ℝ) (h00 : B 0 0 0 = 0) (h01 : B 0 0 1 = 0)
    (h20 : B 0 2 0 = 0) (h21 : B 0 2 1 = 0) :
    s3CrossedOriginal B M N l₁ l₂ α 0 r *
      s3CrossedBoundaryKernel (B 0 1 0) (r⁻¹ * l₁ 0) (M 0) = 0 := by
  rw [s3_crossed_original_boundary B M N l₁ l₂ α r h00 h01 h20 h21]
  exact s3_crossed_boundary_kernel _ _ _ _ _ _ _


end Maxrank444.Real
