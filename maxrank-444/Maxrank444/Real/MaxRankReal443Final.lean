module

public import Maxrank444.Real.Div443Final
public import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
The open split-spectrum and nonzero-pairing steps for real symmetric feedback.
The remaining obligation is simultaneous cyclicity, especially for the specified
nonzero vector. No unconditional maximum-rank theorem is asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Polynomial Set

/-- Four simple equally spaced roots persist under small vector perturbations. -/
theorem eventually_four_feedback_roots (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (u₀ : Fin 4 → ℝ)
    (h₀ : (A - vecMulVec u₀ (u₀ ᵥ* Ω)).charpoly =
      ∏ i : Fin 4, (X - C (i.val : ℝ))) :
    ∀ᶠ u in nhds u₀, ∃ d : Fin 4 → ℝ, Function.Injective d ∧
      ∀ i, (A - vecMulVec u (u ᵥ* Ω)).charpoly.eval (d i) = 0 := by
  let P (u : Fin 4 → ℝ) (z : ℝ) :=
    (A - vecMulVec u (u ᵥ* Ω)).charpoly.eval z
  let a (j : Fin 5) : ℝ := j.val - 1 / 2
  let w : Fin 5 → ℝ := ![105 / 16, -15 / 16, 9 / 16, -15 / 16, 105 / 16]
  have hpoints (j : Fin 5) : P u₀ (a j) = w j := by
    dsimp [P]
    rw [h₀]
    fin_cases j <;> norm_num [a, w, Fin.prod_univ_four]
  have hn (j : Fin 5) : P u₀ (a j) ≠ 0 := by
    rw [hpoints]
    fin_cases j <;> norm_num [w]
  have hc (j : Fin 5) : Continuous (fun u => P u (a j)) := by
    simp only [P, Matrix.eval_charpoly]
    fun_prop
  have hs : ∀ᶠ u in nhds u₀, ∀ j, 0 < P u (a j) * P u₀ (a j) := by
    rw [Filter.eventually_all]
    intro j
    exact ((hc j).mul_const (P u₀ (a j))).continuousAt.eventually
      (isOpen_Ioi.mem_nhds (mul_self_pos.mpr (hn j)))
  filter_upwards [hs] with u hu
  have hr (i : Fin 4) : ∃ z ∈ Ioo ((i.val : ℝ) - 1 / 2)
      ((i.val : ℝ) + 1 / 2), P u z = 0 := by
    have hl := hu i.castSucc
    have hh := hu i.succ
    have hb : P u₀ (a i.castSucc) * P u₀ (a i.succ) < 0 := by
      rw [hpoints, hpoints]
      fin_cases i <;> norm_num [w]
    have hneg : P u (a i.castSucc) * P u (a i.succ) < 0 := by
      have hp := mul_pos hl hh
      have hp' : 0 < (P u (a i.castSucc) * P u (a i.succ)) *
          (P u₀ (a i.castSucc) * P u₀ (a i.succ)) := by nlinarith [hp]
      exact (mul_pos_iff.mp hp').resolve_left (fun h => (not_lt_of_gt hb) h.2) |>.1
    have ha : a i.castSucc = (i.val : ℝ) - 1 / 2 := by simp [a]
    have hb : a i.succ = (i.val : ℝ) + 1 / 2 := by simp [a]; ring
    rw [ha, hb] at hneg
    have hcont : Continuous (P u) := by
      simp only [P, Matrix.eval_charpoly]
      have hs : Continuous (fun z : ℝ => Matrix.scalar (Fin 4) z) := by
        apply continuous_pi
        intro i
        apply continuous_pi
        intro j
        by_cases hij : i = j <;> simp [Matrix.scalar_apply, hij] <;> fun_prop
      exact (hs.sub continuous_const).matrix_det
    have hab : (i.val : ℝ) - 1 / 2 ≤ (i.val : ℝ) + 1 / 2 := by linarith
    obtain ⟨z, hz, he⟩ : ∃ z ∈ Icc ((i.val : ℝ) - 1 / 2)
        ((i.val : ℝ) + 1 / 2), P u z = 0 := by
      rcases mul_neg_iff.mp hneg with h | h
      · exact intermediate_value_Icc' hab hcont.continuousOn ⟨h.2.le, h.1.le⟩
      · exact intermediate_value_Icc hab hcont.continuousOn ⟨h.1.le, h.2.le⟩
    refine ⟨z, ⟨lt_of_le_of_ne hz.1 ?_, lt_of_le_of_ne hz.2 ?_⟩, he⟩
    · intro heq
      rw [heq, he, zero_mul] at hneg
      exact lt_irrefl _ hneg
    · intro heq
      rw [← heq, he, mul_zero] at hneg
      exact lt_irrefl _ hneg
  choose d hd he using hr
  refine ⟨d, ?_, he⟩
  intro i j hij
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · have hv : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast hlt
    linarith [(hd i).2, (hd j).1]
  · have hv : (j.val : ℝ) + 1 ≤ i.val := by exact_mod_cast hlt
    linarith [(hd i).1, (hd j).2]

/-- Every neighborhood meets the complement of a nonzero pairing functional. -/
theorem exists_pairing_ne_zero_in_nhds (Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (hd : Ω.det ≠ 0) (x u₀ : Fin 4 → ℝ) (hx : x ≠ 0)
    (Q : (Fin 4 → ℝ) → Prop) (hQ : ∀ᶠ u in nhds u₀, Q u) :
    ∃ u, Q u ∧ (u ᵥ* Ω) ⬝ᵥ x ≠ 0 := by
  have hΩx : Ω *ᵥ x ≠ 0 := by
    intro hz
    apply hx
    have hh := congrArg (fun y => Ω⁻¹ *ᵥ y) hz
    simpa [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul Ω
      (isUnit_iff_ne_zero.mpr hd)] using hh
  obtain ⟨i, hi⟩ : ∃ i, (Ω *ᵥ x) i ≠ 0 := by
    simpa only [ne_eq, funext_iff, Pi.zero_apply, not_forall] using hΩx
  let v : Fin 4 → ℝ := Pi.single i 1
  have hv : v ⬝ᵥ (Ω *ᵥ x) ≠ 0 := by simpa [v] using hi
  have hc : Continuous (fun t : ℝ => u₀ + t • v) := by fun_prop
  have ht : ∀ᶠ t in nhds (0 : ℝ), Q (u₀ + t • v) := by
    have ht := hc.tendsto (0 : ℝ)
    simp only [zero_smul, add_zero] at ht
    exact ht.eventually hQ
  obtain ⟨ε, hε, he⟩ := Metric.eventually_nhds_iff.mp ht
  obtain ⟨t, ht, hbad⟩ := (Set.Ioo_infinite hε).exists_notMem_finite
    (Set.finite_singleton (-(u₀ ⬝ᵥ (Ω *ᵥ x)) / (v ⬝ᵥ (Ω *ᵥ x))))
  refine ⟨u₀ + t • v, he ?_, ?_⟩
  · simpa [Real.dist_eq, abs_of_pos ht.1] using ht.2
  · rw [← Matrix.dotProduct_mulVec, add_dotProduct, smul_dotProduct]
    intro hz
    apply hbad
    simp only [Set.mem_singleton_iff]
    apply (eq_div_iff hv).mpr
    change t * (v ⬝ᵥ (Ω *ᵥ x)) = -(u₀ ⬝ᵥ (Ω *ᵥ x))
    change u₀ ⬝ᵥ (Ω *ᵥ x) + t * (v ⬝ᵥ (Ω *ᵥ x)) = 0 at hz
    linarith

/-- The split-spectrum condition and the required pairing can be attained together. -/
theorem exists_split_feedback_pairing (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (v x : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (hx : x ≠ 0) :
    ∃ (u d : Fin 4 → ℝ), Function.Injective d ∧
      (∀ i, (A - vecMulVec u (u ᵥ* Ω)).charpoly.eval (d i) = 0) ∧
      (u ᵥ* Ω) ⬝ᵥ x ≠ 0 := by
  obtain ⟨u₀, h₀⟩ := exists_feedback_prescribed_real_roots A Ω v hv hA hd hn
    (fun i => (i.val : ℝ))
  obtain ⟨u, ⟨d, hd', hr⟩, hp⟩ := exists_pairing_ne_zero_in_nhds Ω hd x u₀ hx _
    (eventually_four_feedback_roots A Ω u₀ h₀)
  exact ⟨u, d, hd', hr, hp⟩

/-- Krylov coordinates in a real eigenbasis are a diagonal times a Vandermonde matrix. -/
theorem realKrylov_spectral (F S V : Matrix (Fin 4) (Fin 4) ℝ)
    (d x : Fin 4 → ℝ) (hSV : S * V = 1)
    (hF : F = S * diagonal d * V) :
    realKrylov F x = S * (diagonal (V *ᵥ x) * vandermonde d) := by
  have hVS : V * S = 1 := mul_eq_one_comm.mp hSV
  have hFS : S * diagonal d = F * S := by
    rw [hF]
    simp only [Matrix.mul_assoc, hVS, Matrix.mul_one]
  have hrec : S *ᵥ (V *ᵥ x) = x := by
    rw [Matrix.mulVec_mulVec, hSV, Matrix.one_mulVec]
  ext i j
  change ((F ^ j.val) *ᵥ x) i = _
  conv_lhs => rw [← hrec, Matrix.mulVec_mulVec,
    ← SemiconjBy.pow_right hFS j.val, ← Matrix.mulVec_mulVec]
  simp [Matrix.diagonal_pow, Matrix.mulVec, dotProduct, Matrix.mul_apply,
    Matrix.diagonal_apply, Matrix.vandermonde, mul_comm]

/-- No coordinate of the feedback direction vanishes in a real eigenbasis. -/
theorem feedback_spectral_coordinates_ne_zero
    (A S V : Matrix (Fin 4) (Fin 4) ℝ) (u h d : Fin 4 → ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0)
    (hSV : S * V = 1) (hF : A - vecMulVec u h = S * diagonal d * V) :
    ∀ i, (V *ᵥ u) i ≠ 0 := by
  have hVS : V * S = 1 := mul_eq_one_comm.mp hSV
  have hVA : V * A = diagonal d * V + vecMulVec (V *ᵥ u) h := by
    calc
      V * A = V * ((A - vecMulVec u h) + vecMulVec u h) := by rw [sub_add_cancel]
      _ = _ := by
        rw [Matrix.mul_add, hF, Matrix.mul_vecMulVec]
        simp only [← Matrix.mul_assoc, hVS, Matrix.one_mul]
  intro i hi
  have hrow : V i ᵥ* (Matrix.scalar (Fin 4) (d i) - A) = 0 := by
    ext j
    have he := congrFun (congrFun hVA i) j
    simp only [Matrix.add_apply, Matrix.diagonal_mul, Matrix.vecMulVec_apply, hi,
      zero_mul, add_zero] at he
    simp only [Matrix.vecMul_sub, Pi.sub_apply, Pi.zero_apply]
    change (V i ᵥ* Matrix.scalar (Fin 4) (d i)) j - (V * A) i j = 0
    rw [he]
    simp [Matrix.scalar_apply, Matrix.vecMul, dotProduct, Matrix.diagonal_apply, mul_comm]
  have hdet : (Matrix.scalar (Fin 4) (d i) - A).det ≠ 0 := by
    simpa only [Matrix.eval_charpoly] using hn (d i)
  have hz : V i = 0 := Matrix.eq_zero_of_vecMul_eq_zero hdet hrow
  have he := congrFun (congrFun hVS i) i
  have he0 : (V * S) i i = 0 := by simp [Matrix.mul_apply, hz]
  rw [he0, Matrix.one_apply_eq] at he
  exact zero_ne_one he

/-- A split rank-one feedback direction is automatically cyclic. -/
theorem feedback_direction_cyclic
    (A S V : Matrix (Fin 4) (Fin 4) ℝ) (u h d : Fin 4 → ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0)
    (hSV : S * V = 1) (hd : Function.Injective d)
    (hF : A - vecMulVec u h = S * diagonal d * V) :
    (realKrylov (A - vecMulVec u h) u).det ≠ 0 := by
  rw [realKrylov_spectral _ S V d u hSV hF, Matrix.det_mul, Matrix.det_mul,
    Matrix.det_diagonal]
  exact mul_ne_zero (Matrix.det_ne_zero_of_right_inverse hSV)
    (mul_ne_zero (Finset.prod_ne_zero_iff.mpr (fun i _ =>
      feedback_spectral_coordinates_ne_zero A S V u h d hn hSV hF i))
      (Matrix.det_vandermonde_ne_zero_iff.mpr hd))

/-- Four distinct real roots supply an actual real diagonalization. -/
theorem diagonalization_of_four_roots (F : Matrix (Fin 4) (Fin 4) ℝ)
    (d : Fin 4 → ℝ) (hd : Function.Injective d)
    (hr : ∀ i, F.charpoly.eval (d i) = 0) :
    ∃ S V : Matrix (Fin 4) (Fin 4) ℝ, S * V = 1 ∧ F = S * diagonal d * V := by
  classical
  have he (i : Fin 4) : Module.End.HasEigenvalue F.toLin' (d i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot]
    exact hr i
  choose v hv using fun i => (he i).exists_hasEigenvector
  let b := basisOfPiSpaceOfLinearIndependent
    (Module.End.eigenvectors_linearIndependent' F.toLin' d hd v hv)
  let b₀ := Pi.basisFun ℝ (Fin 4)
  let S := b₀.toMatrix b
  let V := b.toMatrix b₀
  have hSV : S * V = 1 := b₀.toMatrix_mul_toMatrix_flip b
  have hS (i j : Fin 4) : S i j = v j i := by
    simp [S, b₀, b, Module.Basis.toMatrix_apply]
  have hFS : F * S = S * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    simp only [Matrix.mul_apply, hS]
    have hij := congrFun ((hv j).apply_eq_smul) i
    change (∑ k, F i k * v j k) = v j i * d j
    change (∑ k, F i k * v j k) = d j * v j i at hij
    simpa only [mul_comm] using hij
  refine ⟨S, V, hSV, ?_⟩
  calc
    F = (F * S) * V := by rw [Matrix.mul_assoc, hSV, Matrix.mul_one]
    _ = S * diagonal d * V := by rw [hFS]

/-- Split feedback with a cyclic feedback direction and nonzero prescribed pairing.
The additional cyclicity of `x` is not claimed by this theorem. -/
theorem exists_split_cyclic_direction_pairing
    (A Ω : Matrix (Fin 4) (Fin 4) ℝ) (v x : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (hx : x ≠ 0) :
    ∃ (u : Fin 4 → ℝ) (S V : Matrix (Fin 4) (Fin 4) ℝ) (d : Fin 4 → ℝ),
      S * V = 1 ∧ Function.Injective d ∧
      A - vecMulVec u (u ᵥ* Ω) = S * diagonal d * V ∧
      (A - vecMulVec u (u ᵥ* Ω)).charpoly = ∏ i : Fin 4, (X - C (d i)) ∧
      (realKrylov (A - vecMulVec u (u ᵥ* Ω)) u).det ≠ 0 ∧
      (u ᵥ* Ω) ⬝ᵥ x ≠ 0 := by
  obtain ⟨u, d, hdi, hr, hp⟩ := exists_split_feedback_pairing A Ω v x hv hA hd hn hx
  obtain ⟨S, V, hSV, hF⟩ := diagonalization_of_four_roots _ d hdi hr
  refine ⟨u, S, V, d, hSV, hdi, hF, ?_,
    feedback_direction_cyclic A S V u (u ᵥ* Ω) d hn hSV hdi hF, hp⟩
  rw [hF, Matrix.charpoly_mul_comm, ← Matrix.mul_assoc, mul_eq_one_comm.mp hSV,
    Matrix.one_mul, Matrix.charpoly_diagonal]

end Maxrank444.Real.Div443
