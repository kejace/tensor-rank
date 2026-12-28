module

public import WaringEsymm4.BorderRemovalStrong
public import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Data.Fintype.Pigeonhole

/-!
# Cubic obstruction and compact frame tools

The asymmetric `(2,1)` catalecticant allows the existing one-sided removal
theorem to prove the squarefree cubic monomial obstruction.

This file also proves compactness of orthonormal spanning frames for sequences
of subspaces of dimension at most three, and convergence of exact projectors
on a fixed transverse chart. It does not yet prove that a limiting span of
three cubic powers is transverse to the squarefree cubic subspace. Consequently
the cubic six-summand removal theorem and the sextic `+6` lower bounds are not
established here.
-/

@[expose] public section

namespace WaringEsymm4

open Matrix MvPolynomial Filter Topology

/-- The full asymmetric cubic catalecticant, with factorial normalization. -/
noncomputable def cubicCatalecticant {n : ℕ} (F : MvPolynomial (Fin n) ℂ) :
    Matrix (ExpDeg n 2) (ExpDeg n 1) ℂ := fun α β =>
  (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) *
    F.coeff (expDegToFinsupp α + expDegToFinsupp β)

theorem cubicCatalecticant_pure_power {n : ℕ} (v : Fin n → ℂ)
    (α : ExpDeg n 2) (β : ExpDeg n 1) :
    cubicCatalecticant (linearForm v ^ 3) α β =
      symmetricEval v α * 6 * symmetricEval v β := by
  have hdeg : (∑ i : Fin n, (expDegToFinsupp α + expDegToFinsupp β) i) = 3 := by
    simp only [Finsupp.add_apply, expDegToFinsupp_apply, Finset.sum_add_distrib, α.2, β.2]
  have h := factorial_mul_coeff_linearForm_pow v 3
    (expDegToFinsupp α + expDegToFinsupp β) hdeg
  have hsix : ((Nat.factorial 3 : ℕ) : ℂ) = 6 := by norm_num [Nat.factorial]
  simpa only [cubicCatalecticant, Finsupp.add_apply, expDegToFinsupp_apply, pow_add,
    Finset.prod_mul_distrib, symmetricEval, hsix,
    mul_left_comm, mul_comm, mul_assoc] using h

/-- A cubic flattening with a quadratic output and a linear input. -/
noncomputable def cubicSymmetricFlattening (n : ℕ) :
    SymmetricFlattening n 3 1 2 1 Unit Unit where
  toLinearMap := {
    toFun := fun F row col => cubicCatalecticant F row.1 col.1
    map_add' := fun F G => by
      ext row col
      change cubicCatalecticant (F + G) row.1 col.1 =
        cubicCatalecticant F row.1 col.1 + cubicCatalecticant G row.1 col.1
      simp [cubicCatalecticant, mul_add]
    map_smul' := fun c F => by
      ext row col
      change cubicCatalecticant (c • F) row.1 col.1 =
        c * cubicCatalecticant F row.1 col.1
      simp [cubicCatalecticant, mul_left_comm] }
  coefficientFormula := fun row col => ⟨{expDegToFinsupp row.1 + expDegToFinsupp col.1},
    fun _ => ∏ i : Fin n, (((row.1.1 i : ℕ) + (col.1.1 i : ℕ)).factorial : ℂ),
    fun F => by
      change cubicCatalecticant F row.1 col.1 = _
      simp [cubicCatalecticant]⟩
  pureFactor := fun v => ⟨fun _ _ => 6, fun α _ β _ =>
    cubicCatalecticant_pure_power v α β⟩
  pureRank := fun v => by
    have heq : (fun (row : ExpDeg n 2 × Unit) (col : ExpDeg n 1 × Unit) =>
        cubicCatalecticant (linearForm v ^ 3) row.1 col.1) =
        Matrix.vecMulVec (fun row => symmetricEval v row.1 * 6)
          (fun col => symmetricEval v col.1) := by
      ext row col
      exact cubicCatalecticant_pure_power v row.1 col.1
    change Matrix.rank (fun (row : ExpDeg n 2 × Unit) (col : ExpDeg n 1 × Unit) =>
      cubicCatalecticant (linearForm v ^ 3) row.1 col.1) ≤ 1
    rw [heq]
    exact Matrix.rank_vecMulVec_le _ _

/-- The asymmetric cubic catalecticant of an elementary symmetric cubic. -/
theorem cubicCatalecticant_esymm {n : ℕ} (α : ExpDeg n 2) (β : ExpDeg n 1) :
    cubicCatalecticant (esymm (Fin n) ℂ 3) α β =
      if ∀ i : Fin n, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  unfold cubicCatalecticant
  rw [coeff_esymm_eq]
  have hsum : (∑ i : Fin n, ((α.1 i : ℕ) + (β.1 i : ℕ))) = 3 := by
    rw [Finset.sum_add_distrib, α.2, β.2]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hsum, true_and]
  by_cases h : ∀ i : Fin n, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · simp only [h, implies_true, ↓reduceIte, mul_one]
    apply Finset.prod_eq_one
    intro i _
    have hi := h i
    have he : (α.1 i : ℕ) + (β.1 i : ℕ) = 0 ∨
        (α.1 i : ℕ) + (β.1 i : ℕ) = 1 := by omega
    rcases he with he | he <;> simp [he]
  · simp [h]

/-- The quadratic monomial complementary to a variable among three variables. -/
def cubicComplementExp (i : Fin 3) : ExpDeg 3 2 :=
  ⟨fun j => if j = i then 0 else 1, by
    fin_cases i <;> decide⟩

/-- Three complementary quadratic rows and linear columns form an identity minor. -/
theorem cubicCatalecticant_xyz_minor :
    ((cubicSymmetricFlattening 3).toLinearMap (esymm (Fin 3) ℂ 3)).submatrix
      (fun i => (cubicComplementExp i, ()))
      (fun j => (purePowExp j, ())) = (1 : Matrix (Fin 3) (Fin 3) ℂ) := by
  ext i j
  change cubicCatalecticant (esymm (Fin 3) ℂ 3)
    (cubicComplementExp i) (purePowExp j) = _
  rw [cubicCatalecticant_esymm]
  fin_cases i <;> fin_cases j <;>
    norm_num [cubicComplementExp, purePowExp, Matrix.one_apply, Fin.forall_fin_succ]

theorem cubicCatalecticant_xyz_rank_ge_three :
    3 ≤ ((cubicSymmetricFlattening 3).toLinearMap (esymm (Fin 3) ℂ 3)).rank := by
  have h := Matrix.rank_submatrix_le
    ((cubicSymmetricFlattening 3).toLinearMap (esymm (Fin 3) ℂ 3))
    (fun i => (cubicComplementExp i, ()))
    (fun j : Fin 3 => (purePowExp j, ()))
  simpa only [cubicCatalecticant_xyz_minor, Matrix.rank_one, Fintype.card_fin] using h

/-- The squarefree cubic monomial cannot be a limit of three cubic powers. -/
theorem sqfree_monomial_three_not_hasBorderWaringDecompℂ (r : ℕ) (hr : r ≤ 3) :
    ¬ HasBorderWaringDecompℂ 3 r
      ((X 0 : MvPolynomial (Fin 3) ℂ) * X 1 * X 2) := by
  have hpoly : (X 0 : MvPolynomial (Fin 3) ℂ) * X 1 * X 2 = esymm (Fin 3) ℂ 3 := by
    rw [esymm_fin_self_eq_squarefree_monomial]
    simp [Fin.prod_univ_succ, mul_assoc]
  rw [hpoly]
  intro hborder
  have hrows : ∀ i (u : Unit) col,
      (cubicSymmetricFlattening 3).toLinearMap (esymm (Fin 3) ℂ 3)
        (purePowExp i, u) col = 0 := by
    intro i u col
    change cubicCatalecticant (esymm (Fin 3) ℂ 3) (purePowExp i) col.1 = 0
    rw [cubicCatalecticant_esymm]
    have hnot : ¬ ∀ j : Fin 3,
        ((purePowExp (k := 2) i).1 j : ℕ) + (col.1.1 j : ℕ) ≤ 1 := by
      intro h
      have hi := h i
      simp [purePowExp] at hi
      omega
    simp [hnot]
  have h := (cubicSymmetricFlattening 3).border_removal (by decide) _
    (fun _ => hrows) (by omega) hborder
  have hlow := cubicCatalecticant_xyz_rank_ge_three
  norm_num at h
  omega


section FrameProjector

variable {S K J : Type*} [Fintype S] [Fintype K] [Fintype J]
  [DecidableEq S] [DecidableEq K]

/-- Projection away from a frame `E`, using a fixed system of transverse coordinates `R`.
In the squarefree application `R` uses only nonsquarefree coordinates. -/
noncomputable def frameProjector (E : Matrix S K ℂ) (R : Matrix K S ℂ) :
    Matrix S S ℂ := 1 - E * (R * E)⁻¹ * R

/-- An invertible coordinate chart makes the projector annihilate its entire frame. -/
theorem frameProjector_kill (E : Matrix S K ℂ) (R : Matrix K S ℂ)
    (h : (R * E).det ≠ 0) : frameProjector E R * E = 0 := by
  simp only [frameProjector, Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc]
  rw [Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr h), Matrix.mul_one, sub_self]

omit [Fintype J] in
/-- The same projector fixes every matrix annihilated by the transverse coordinates. -/
theorem frameProjector_fix (E : Matrix S K ℂ) (R : Matrix K S ℂ)
    (M : Matrix S J ℂ) (h : R * M = 0) : frameProjector E R * M = M := by
  simp only [frameProjector, Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc]
  rw [h, Matrix.mul_zero, Matrix.mul_zero, sub_zero]

omit [DecidableEq S] in
/-- A fixed transverse chart remains invertible along a convergent sequence of frames. -/
theorem eventually_frame_chart (E : ℕ → Matrix S K ℂ) (E₀ : Matrix S K ℂ)
    (R : Matrix K S ℂ) (hE : Tendsto E atTop (nhds E₀))
    (h : (R * E₀).det ≠ 0) : ∀ᶠ t in atTop, (R * E t).det ≠ 0 := by
  have hRE := tendsto_matrix_mul (fun _ => R) E R E₀ tendsto_const_nhds hE
  have hd := (continuous_id.matrix_det.tendsto (R * E₀)).comp hRE
  exact hd.eventually (isOpen_ne.mem_nhds h)

/-- Matrix inversion on a transverse chart gives convergent exact frame projectors. -/
theorem tendsto_frameProjector (E : ℕ → Matrix S K ℂ) (E₀ : Matrix S K ℂ)
    (R : Matrix K S ℂ) (hE : Tendsto E atTop (nhds E₀))
    (h : (R * E₀).det ≠ 0) :
    Tendsto (fun t => frameProjector (E t) R) atTop (nhds (frameProjector E₀ R)) := by
  have hRE := tendsto_matrix_mul (fun _ => R) E R E₀ tendsto_const_nhds hE
  have hi : Tendsto (fun t => (R * E t)⁻¹) atTop (nhds (R * E₀)⁻¹) := by
    apply (continuousAt_matrix_inv (R * E₀) ?_).tendsto.comp hRE
    simpa only [Ring.inverse_eq_inv'] using (continuousAt_inv₀ h)
  have hp := tendsto_matrix_mul _ _ _ _ hE hi
  have hpr := tendsto_matrix_mul _ (fun _ => R) _ R hp tendsto_const_nhds
  exact tendsto_const_nhds.sub hpr


end FrameProjector

/-- Finite orthonormal frames have a common convergent subsequence; the limiting
frame is still orthonormal, including for an empty frame. -/
theorem exists_orthonormal_frame_subsequence {S K : Type*} [Fintype S] [Fintype K]
    (e : ℕ → K → EuclideanSpace ℂ S) (he : ∀ t, Orthonormal ℂ (e t)) :
    ∃ (e₀ : K → EuclideanSpace ℂ S) (φ : ℕ → ℕ),
      StrictMono φ ∧ Tendsto (e ∘ φ) atTop (nhds e₀) ∧ Orthonormal ℂ e₀ := by
  classical
  have hmem : ∀ t, e t ∈ Metric.closedBall (0 : K → EuclideanSpace ℂ S) 1 := by
    intro t
    rw [Metric.mem_closedBall, dist_zero_right]
    exact (pi_norm_le_iff_of_nonneg zero_le_one).mpr fun i => (he t |>.norm_eq_one i).le
  obtain ⟨e₀, _, φ, hφ, hlim⟩ := (isCompact_closedBall
    (0 : K → EuclideanSpace ℂ S) 1).tendsto_subseq hmem
  refine ⟨e₀, φ, hφ, hlim, ?_⟩
  rw [orthonormal_iff_ite]
  intro i j
  have hi := tendsto_pi_nhds.1 hlim i
  have hj := tendsto_pi_nhds.1 hlim j
  have hip := hi.inner (𝕜 := ℂ) hj
  have hconst : Tendsto (fun t => inner ℂ (e (φ t) i) (e (φ t) j)) atTop
      (nhds (if i = j then 1 else 0)) := by
    have heq : (fun t => inner ℂ (e (φ t) i) (e (φ t) j)) =
        (fun _ : ℕ => if i = j then (1 : ℂ) else 0) :=
      funext fun t => orthonormal_iff_ite.mp (he (φ t)) i j
    rw [heq]
    exact tendsto_const_nhds
  exact tendsto_nhds_unique hip hconst


/-- Constant-dimensional subspaces admit convergent orthonormal spanning frames. -/
theorem exists_spanning_frame_subsequence {S : Type*} [Fintype S]
    (E : ℕ → Submodule ℂ (EuclideanSpace ℂ S)) (k : ℕ)
    (hdim : ∀ t, Module.finrank ℂ (E t) = k) :
    ∃ (e : ℕ → Fin k → EuclideanSpace ℂ S) (e₀ : Fin k → EuclideanSpace ℂ S)
      (φ : ℕ → ℕ), StrictMono φ ∧
      (∀ t, Orthonormal ℂ (e t)) ∧
      (∀ t, Submodule.span ℂ (Set.range (e t)) = E (φ t)) ∧
      Tendsto e atTop (nhds e₀) ∧ Orthonormal ℂ e₀ := by
  classical
  let b (t : ℕ) : OrthonormalBasis (Fin k) ℂ (E t) :=
    (stdOrthonormalBasis ℂ (E t)).reindex (finCongr (hdim t))
  let f (t : ℕ) (i : Fin k) : EuclideanSpace ℂ S := b t i
  have hf : ∀ t, Orthonormal ℂ (f t) := fun t =>
    (b t).orthonormal.comp_linearIsometry (E t).subtypeₗᵢ
  obtain ⟨e₀, φ, hφ, hconv, he₀⟩ := exists_orthonormal_frame_subsequence f hf
  refine ⟨f ∘ φ, e₀, φ, hφ, fun t => hf (φ t), ?_, hconv, he₀⟩
  intro t
  have h := congrArg (Submodule.map (E (φ t)).subtype) (b (φ t)).toBasis.span_eq
  simpa only [Submodule.map_span, ← Set.range_comp, Submodule.map_top,
    Submodule.range_subtype, OrthonormalBasis.coe_toBasis, f, Function.comp_def,
    Submodule.subtype_apply] using h


/-- Compact frame extraction for subspaces of dimension at most three. -/
theorem exists_small_spanning_frame_subsequence {S : Type*} [Fintype S]
    (E : ℕ → Submodule ℂ (EuclideanSpace ℂ S))
    (hdim : ∀ t, Module.finrank ℂ (E t) ≤ 3) :
    ∃ (k : ℕ) (_ : k ≤ 3) (e : ℕ → Fin k → EuclideanSpace ℂ S)
      (e₀ : Fin k → EuclideanSpace ℂ S) (φ : ℕ → ℕ), StrictMono φ ∧
      (∀ t, Orthonormal ℂ (e t)) ∧
      (∀ t, Submodule.span ℂ (Set.range (e t)) = E (φ t)) ∧
      Tendsto e atTop (nhds e₀) ∧ Orthonormal ℂ e₀ := by
  classical
  let d (t : ℕ) : Fin 4 := ⟨Module.finrank ℂ (E t), by have := hdim t; omega⟩
  obtain ⟨k, hk⟩ := Finite.exists_infinite_fiber d
  have hs : (d ⁻¹' {k}).Infinite := Set.infinite_coe_iff.mp hk
  obtain ⟨ψ, hψ, hψmem⟩ := Nat.exists_strictMono_subsequence (P := fun t => d t = k)
    (fun N => by
      obtain ⟨t, ht, hNt⟩ := hs.exists_gt N
      exact ⟨t, hNt, ht⟩)
  have hconstant : ∀ t, Module.finrank ℂ (E (ψ t)) = k.val := fun t =>
    congrArg Fin.val (hψmem t)
  obtain ⟨e, e₀, φ, hφ, he, hspan, hconv, he₀⟩ :=
    exists_spanning_frame_subsequence (E ∘ ψ) k.val hconstant
  exact ⟨k.val, by omega, e, e₀, ψ ∘ φ, hψ.comp hφ, he, hspan, hconv, he₀⟩


end WaringEsymm4
