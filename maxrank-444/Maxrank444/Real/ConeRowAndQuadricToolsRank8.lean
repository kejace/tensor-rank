module

public import Maxrank444.Real.SingularPlaneTypeIRank8
public import Maxrank444.Real.FactorLemma4RRank8
public import Maxrank444.Real.ZeroCornerAndQuatExt
import Mathlib.Tactic

/-!
# Cone rows and ruled quadrics

Coordinates for `isoG` are `(r,v₁,v₂,v₃)`. Quaternion coordinates in
this file are `(i,j,k,1)`, so `diag(G,0)` has its literal block meaning.
All coordinate transformations below are explicit matrix identities.

The degree-one results cover the normalized square and definite residual
families. The general degree-one factor branches and their normalization
are not asserted in this module.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

set_option autoImplicit false

/-- The signed permutation from Audit 59, Section 7. -/
def isoPermutation : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,1,0,0; 0,0,1,0; 0,0,0,1; -1,0,0,0]

/-- Right multiplication by the three imaginary units, in `(i,j,k,1)` order. -/
def rightI : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,1; 0,0,1,0; 0,-1,0,0; -1,0,0,0]
def rightJ : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,-1,0; 0,0,0,1; 1,0,0,0; 0,-1,0,0]
def rightK : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,1,0,0; -1,0,0,0; 0,0,0,1; 0,0,-1,0]

/-- The quaternion slice model, with its four columns as slices. -/
def quatModel (B : Matrix (Fin 4) (Fin 4) ℝ) : Tensor3 ℝ 4 4 4 :=
  mode3 (![rightI, rightJ, rightK, B] : Tensor3 ℝ 4 4 4)

/-- Extension of a three-dimensional matrix by a zero coordinate. -/
def diagZero (G : Matrix (Fin 3) (Fin 3) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![G 0 0,G 0 1,G 0 2,0;
     G 1 0,G 1 1,G 1 2,0;
     G 2 0,G 2 1,G 2 2,0;
     0,0,0,0]

/-- The matrix space `[[rI+[v]×,v],[vᵀG,0]]`. -/
def isoG (G : Matrix (Fin 3) (Fin 3) ℝ) : Tensor3 ℝ 4 4 4 :=
  ![!![1,0,0,0; 0,1,0,0; 0,0,1,0; 0,0,0,0],
    !![0,0,0,1; 0,0,-1,0; 0,1,0,0; G 0 0,G 0 1,G 0 2,0],
    !![0,0,1,0; 0,0,0,1; -1,0,0,0; G 1 0,G 1 1,G 1 2,0],
    !![0,-1,0,0; 1,0,0,0; 0,0,0,1; G 2 0,G 2 1,G 2 2,0]]

/-- The audit's permutation is orthogonal. -/
theorem isoPermutation_orthogonal : isoPermutationᵀ * isoPermutation = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [isoPermutation, Matrix.mul_apply, Fin.sum_univ_four]

/-- Universal coordinate identity, with no symmetry condition on `G`. -/
theorem isoG_equiv_quatModel_diag_zero (G : Matrix (Fin 3) (Fin 3) ℝ) :
    (fun k => isoPermutation * mode3 (isoG G) k) =
      mode3 (quatModel (diagZero G)) := by
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [isoG, isoPermutation, quatModel, diagZero, mode3,
      rightI, rightJ, rightK, Matrix.mul_apply, Fin.sum_univ_four]

/-- Rank bounds transfer in both directions through the displayed equivalence. -/
theorem isoG_hasRankLe_iff (G : Matrix (Fin 3) (Fin 3) ℝ) (n : ℕ) :
    HasRankLe (isoG G) n ↔ HasRankLe (quatModel (diagZero G)) n := by
  constructor
  · intro h
    have hh := hasRankLe_mul_left isoPermutation (hasRankLe_mode3 h)
    rw [isoG_equiv_quatModel_diag_zero] at hh
    exact (hasRankLe_mode3_iff _).mp hh
  · intro h
    have hh := hasRankLe_mul_left isoPermutationᵀ (hasRankLe_mode3 h)
    rw [← isoG_equiv_quatModel_diag_zero] at hh
    simp only [← Matrix.mul_assoc, isoPermutation_orthogonal, Matrix.one_mul] at hh
    exact (hasRankLe_mode3_iff _).mp hh

private theorem positive_biquadratic_roots (A K C : ℝ)
    (hA : 0 < A) (hC : 0 < C) (hK : 0 < K)
    (hdisc : 0 < K ^ 2 - 4 * A * C) :
    ∃ r : Fin 4 → ℝ, Function.Injective r ∧
      ∀ i, A * r i ^ 4 - K * r i ^ 2 + C = 0 := by
  let s := Real.sqrt (K ^ 2 - 4 * A * C)
  have hs : 0 < s := Real.sqrt_pos.mpr hdisc
  have hs2 : s ^ 2 = K ^ 2 - 4 * A * C := Real.sq_sqrt hdisc.le
  have hsK : s < K := by nlinarith [mul_pos hA hC]
  let y := (K - s) / (2 * A)
  let z := (K + s) / (2 * A)
  have hy : 0 < y := div_pos (by linarith) (by positivity)
  have hyz : y < z := (div_lt_div_iff_of_pos_right (by positivity : 0 < 2*A)).mpr (by linarith)
  have hz : 0 < z := hy.trans hyz
  have hey : A*y^2-K*y+C = 0 := by dsimp [y]; field_simp; nlinarith
  have hez : A*z^2-K*z+C = 0 := by dsimp [z]; field_simp; nlinarith
  have hry : 0 < Real.sqrt y := Real.sqrt_pos.mpr hy
  have hrz : 0 < Real.sqrt z := Real.sqrt_pos.mpr hz
  have hryz : Real.sqrt y < Real.sqrt z := Real.sqrt_lt_sqrt hy.le hyz
  have hsy := Real.sq_sqrt hy.le
  have hsz := Real.sq_sqrt hz.le
  refine ⟨![-Real.sqrt z, -Real.sqrt y, Real.sqrt y, Real.sqrt z], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> linarith
  · have hroot (x v : ℝ) (hv : v^2=x) (hx : A*x^2-K*x+C=0) :
        A*v^4-K*v^2+C=0 := by
      rw [show v^4 = (v^2)^2 by ring, hv]; exact hx
    intro i
    fin_cases i
    · exact hroot z (-Real.sqrt z) (by nlinarith [hsz]) hez
    · exact hroot y (-Real.sqrt y) (by nlinarith [hsy]) hey
    · exact hroot y (Real.sqrt y) hsy hey
    · exact hroot z (Real.sqrt z) hsz hez


private theorem cone_quaternion_det (a b c u v w : ℝ) :
    (diagonal ![a,b,-c,0] + u • rightI + v • rightJ + w • rightK).det =
      (u^2+v^2+w^2)^2 - b*c*u^2 - a*c*v^2 + a*b*w^2 := by
  rw [Matrix.det_succ_row_zero]
  simp [Matrix.det_fin_three, rightI, rightJ, rightK, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- An explicit four-root line for every diagonal cone of signature `(2,1)`.
The small parameter is chosen exactly; no limiting argument is needed. -/
theorem quatModel_indefinite_diagonal_hasRankLe_eight (a b c : ℝ)
    (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c) :
    HasRankLe (quatModel (diagonal ![a,b,-c,0])) 8 := by
  let x := a*c^2/(8*(b+c))
  have hbc : 0 < b+c := by linarith
  have hx : 0 < x := by dsimp [x]; positivity
  have he : 8*(b+c)*x = a*c^2 := by dsimp [x]; field_simp
  let u := Real.sqrt x
  have hu : u^2 = x := Real.sq_sqrt hx.le
  have hsmall : 4*x < a*c := by
    have : 0 ≤ b*x := mul_nonneg hb hx.le
    nlinarith
  have hK : 0 < a*c-2*x := by linarith
  have hC : 0 < x*(x+a*b) := mul_pos hx (by nlinarith)
  have hΔ : 0 < (a*c-2*x)^2-4*1*(x*(x+a*b)) := by
    have : 0 < a*(a*c^2-4*(b+c)*x) := mul_pos ha (by nlinarith)
    nlinarith
  obtain ⟨r, hr, hz⟩ := positive_biquadratic_roots 1 (a*c-2*x)
    (x*(x+a*b)) (by norm_num) hC hK hΔ
  let T : Tensor3 ℝ 4 4 4 := ![rightI, rightJ, rightK, diagonal ![a,b,-c,0]]
  have hdet (t : ℝ) : (∑ k, ((![0,0,u,1] : Fin 4 → ℝ) k +
      t*(![0,1,0,0] : Fin 4 → ℝ) k) • T k).det =
      t^4-(a*c-2*x)*t^2+x*(x+a*b) := by
    simp only [T, Fin.sum_univ_four]
    convert cone_quaternion_det a b c 0 t u using 1
    all_goals simp [hu, add_comm, add_left_comm, add_assoc]
    ring
  apply hasRankLe_mode3
  refine hasRankLe_eight_of_four_distinct_real_roots_on_line T
    ![0,0,u,1] ![0,1,0,0] 0 ?_ r hr ?_
  · rw [hdet]; simpa using ne_of_gt hC
  · intro i; rw [hdet]; simpa using hz i

/-- The indefinite symmetric diagonal `isoG` family, including a rank-two boundary. -/
theorem isoG_indefinite_symmetric_hasRankLe_eight (a b c : ℝ)
    (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c) :
    HasRankLe (isoG (diagonal ![a,b,-c])) 8 := by
  apply (isoG_hasRankLe_iff _ _).mpr
  have he : diagZero (diagonal ![a,b,-c]) = diagonal ![a,b,-c,0] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [diagZero]
  rw [he]
  exact quatModel_indefinite_diagonal_hasRankLe_eight a b c ha hb hc

private theorem basis_tail (v : Fin 2 → Fin 4 → ℝ) (hv : LinearIndependent ℝ v) :
    ∃ β : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ), β 2 = v 0 ∧ β 3 = v 1 := by
  classical
  obtain ⟨a, ha⟩ := exists_linearIndependent_cons_of_lt_finrank hv (by simp)
  obtain ⟨b, hb⟩ := exists_linearIndependent_cons_of_lt_finrank ha (by simp)
  exact ⟨basisOfPiSpaceOfLinearIndependent hb,
    by rw [coe_basisOfPiSpaceOfLinearIndependent]; rfl,
    by rw [coe_basisOfPiSpaceOfLinearIndependent]; rfl⟩

/-- Basis-free zero-corner criterion: a source two-plane has image in the
span of two specified vectors, without any regularity assumption. -/
theorem two_plane_image_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (v : Fin 2 → Fin 4 → ℝ) (hv : LinearIndependent ℝ v)
    (a b : Fin 4 → ℝ)
    (hm : ∀ k j, ∃ s t : ℝ, T k *ᵥ v j = s • a + t • b) :
    HasRankLe T 8 := by
  classical
  let H : Matrix (Fin 2) (Fin 4) ℝ := ![a,b]
  have hdim : 2 ≤ Module.finrank ℝ (LinearMap.ker H.mulVecLin) := by
    have h := H.mulVecLin.finrank_range_add_finrank_ker
    have hh := H.rank_le_card_height
    change Module.finrank ℝ (LinearMap.range H.mulVecLin) ≤ _ at hh
    simp only [Module.finrank_pi, Fintype.card_fin] at h hh
    omega
  obtain ⟨w, hw⟩ := exists_linearIndependent_of_le_finrank hdim
  have hw' := hw.map' (LinearMap.ker H.mulVecLin).subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  obtain ⟨α, hα0, hα1⟩ := basis_tail _ hw'
  obtain ⟨β, hβ0, hβ1⟩ := basis_tail v hv
  let e := Pi.basisFun ℝ (Fin 4)
  let L := (e.toMatrix α)ᵀ
  let R := e.toMatrix β
  have hL : (α.toMatrix e)ᵀ * L = 1 := by
    dsimp only [L]
    rw [← Matrix.transpose_mul, e.toMatrix_mul_toMatrix_flip α, Matrix.transpose_one]
  have hR : R * β.toMatrix e = 1 := e.toMatrix_mul_toMatrix_flip β
  have hzero : ∀ k (i j : Fin 4), 2 ≤ i.val → 2 ≤ j.val → (L * T k * R) i j = 0 := by
    intro k i j hi hj
    have hi' : i = 2 ∨ i = 3 := by omega
    have hj' : j = 2 ∨ j = 3 := by omega
    have hrow (l : Fin 2) : a ⬝ᵥ (w l).val = 0 ∧ b ⬝ᵥ (w l).val = 0 := by
      have hh := (w l).property
      exact ⟨congrFun hh 0, congrFun hh 1⟩
    have hcalc (l m : Fin 2) : (w l).val ⬝ᵥ (T k *ᵥ v m) = 0 := by
      obtain ⟨s,t,ht⟩ := hm k m
      rw [ht, dotProduct_add, dotProduct_smul, dotProduct_smul,
        dotProduct_comm _ a, dotProduct_comm _ b, (hrow l).1, (hrow l).2]
      simp
    rcases hi' with rfl | rfl <;> rcases hj' with rfl | rfl
    all_goals
      simp only [L, R, Matrix.mul_apply, Matrix.transpose_apply,
        Module.Basis.toMatrix_apply, e, Pi.basisFun_repr, hα0, hα1, hβ0, hβ1]
    all_goals simp only [Function.comp_apply, Submodule.coe_subtype]
    · have hh := hcalc 0 0
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four] at hh
      simp only [Fin.sum_univ_four]
      linear_combination hh
    · have hh := hcalc 0 1
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four] at hh
      simp only [Fin.sum_univ_four]
      linear_combination hh
    · have hh := hcalc 1 0
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four] at hh
      simp only [Fin.sum_univ_four]
      linear_combination hh
    · have hh := hcalc 1 1
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four] at hh
      simp only [Fin.sum_univ_four]
      linear_combination hh
  have hr := hasRankLe_mul_right (β.toMatrix e)
    (hasRankLe_mul_left (α.toMatrix e)ᵀ
      (zeroCorner_444_hasRankLe_eight (fun k => L * T k * R) hzero))
  simp only [← Matrix.mul_assoc, hL, Matrix.one_mul] at hr
  simpa only [Matrix.mul_assoc, hR, Matrix.mul_one] using hr

/-- Coordinates of `y(Jp)ᵀ`, read row by row, for `Jp=(-p₁,p₀)`. -/
def ruledCoordinates (y p : Fin 2 → ℝ) : Fin 4 → ℝ :=
  ![-y 0*p 1, y 0*p 0, -y 1*p 1, y 1*p 0]

private theorem ruled_relations (T : Tensor3 ℝ 4 4 4)
    (κ : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ))
    (h : ∀ y p, (∑ k, ruledCoordinates y p k • T k) *ᵥ κ p = 0) :
    T 1 *ᵥ κ ![1,0] = 0 ∧ T 0 *ᵥ κ ![0,1] = 0 ∧
    T 3 *ᵥ κ ![1,0] = 0 ∧ T 2 *ᵥ κ ![0,1] = 0 ∧
    T 1 *ᵥ κ ![0,1] = T 0 *ᵥ κ ![1,0] ∧
    T 3 *ᵥ κ ![0,1] = T 2 *ᵥ κ ![1,0] := by
  have h10 : T 1 *ᵥ κ ![1,0] = 0 := by
    simpa [ruledCoordinates, Fin.sum_univ_four] using h ![1,0] ![1,0]
  have h01 : T 0 *ᵥ κ ![0,1] = 0 := by
    simpa [ruledCoordinates, Fin.sum_univ_four, Matrix.neg_mulVec] using h ![1,0] ![0,1]
  have h30 : T 3 *ᵥ κ ![1,0] = 0 := by
    simpa [ruledCoordinates, Fin.sum_univ_four] using h ![0,1] ![1,0]
  have h21 : T 2 *ᵥ κ ![0,1] = 0 := by
    simpa [ruledCoordinates, Fin.sum_univ_four, Matrix.neg_mulVec] using h ![0,1] ![0,1]
  have he : κ ![1,1] = κ ![1,0] + κ ![0,1] := by
    rw [← map_add]
    congr 1
    ext i
    fin_cases i <;> norm_num
  have hs (y : Fin 2 → ℝ) := h y ![1,1]
  simp only [ruledCoordinates, Fin.sum_univ_four, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val,
    mul_one, he] at hs
  refine ⟨h10,h01,h30,h21,?_,?_⟩
  · have hh := hs ![1,0]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, neg_smul, one_smul,
      zero_smul, neg_zero, add_zero, Matrix.add_mulVec, Matrix.neg_mulVec,
      Matrix.mulVec_add, h10, h01, zero_add] at hh
    ext i
    have hi := congrFun hh i
    simp only [Pi.add_apply, Pi.neg_apply, Pi.zero_apply] at hi
    linarith
  · have hh := hs ![0,1]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, neg_smul, one_smul,
      zero_smul, neg_zero, zero_add, Matrix.add_mulVec, Matrix.neg_mulVec,
      Matrix.mulVec_add, h30, h21, add_zero, zero_add] at hh
    ext i
    have hi := congrFun hh i
    simp only [Pi.add_apply, Pi.neg_apply, Pi.zero_apply] at hi
    linarith

/-- Lemma 6: an injective linear kernel map on the entire ruled quadric
forces a common zero corner and hence eight real tensor terms. -/
theorem bidegree_10_ruled_quadric_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (κ : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ)) (hκ : Function.Injective κ)
    (h : ∀ y p, (∑ k, ruledCoordinates y p k • T k) *ᵥ κ p = 0) :
    HasRankLe T 8 := by
  classical
  let v : Fin 2 → Fin 4 → ℝ := ![κ ![1,0], κ ![0,1]]
  have hv : LinearIndependent ℝ v := by
    have he : v = κ ∘ (Pi.basisFun ℝ (Fin 2)) := by
      funext i
      fin_cases i <;> change κ _ = κ _ <;> congr 1 <;>
        ext j <;> fin_cases j <;> simp [Pi.basisFun_apply]
    rw [he]
    exact (Pi.basisFun ℝ (Fin 2)).linearIndependent.map' κ
      (LinearMap.ker_eq_bot.mpr hκ)
  obtain ⟨h10,h01,h30,h21,h11,h31⟩ := ruled_relations T κ h
  apply two_plane_image_hasRankLe_eight T v hv (T 0 *ᵥ κ ![1,0]) (T 2 *ᵥ κ ![1,0])
  intro k j
  fin_cases k <;> fin_cases j
  · exact ⟨1,0,by simp [v]⟩
  · exact ⟨0,0,by simpa [v] using h01⟩
  · exact ⟨0,0,by simpa [v] using h10⟩
  · exact ⟨1,0,by simpa [v] using h11⟩
  · exact ⟨0,1,by simp [v]⟩
  · exact ⟨0,0,by simpa [v] using h21⟩
  · exact ⟨0,0,by simpa [v] using h30⟩
  · exact ⟨0,1,by simpa [v] using h31⟩

/-- A linear form in the three cone coordinates. -/
def coneForm (p : Fin 3 → ℝ) : MvPolynomial (Fin 3) ℝ :=
  MvPolynomial.C (p 0) * MvPolynomial.X 0 +
  MvPolynomial.C (p 1) * MvPolynomial.X 1 +
  MvPolynomial.C (p 2) * MvPolynomial.X 2

/-- The affine parametrization of the cone. -/
def conePullback : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] Polynomial ℝ :=
  MvPolynomial.aeval ![Polynomial.X^2, Polynomial.X, 1]

/-- The irreducible cone equation. -/
def coneEquation : MvPolynomial (Fin 3) ℝ :=
  MvPolynomial.X 0 * MvPolynomial.X 2 - MvPolynomial.X 1 ^ 2

/-- Divisibility by the cone kills a linear factor if the other factor
has nonzero restriction to the cone. -/
theorem cone_linear_factor_eq_zero (p : Fin 3 → ℝ) (σ : MvPolynomial (Fin 3) ℝ)
    (hσ : conePullback σ ≠ 0) (hd : coneEquation ∣ coneForm p * σ) : p = 0 := by
  obtain ⟨f,hf⟩ := hd
  have hh := congrArg conePullback hf
  have hq : conePullback coneEquation = 0 := by
    simp [conePullback, coneEquation]
  simp only [map_mul, hq, zero_mul] at hh
  have hp : conePullback (coneForm p) = 0 :=
    (mul_eq_zero.mp hh).resolve_right hσ
  have he (t : ℝ) : p 0 * t^2 + p 1 * t + p 2 = 0 := by
    have ht := congrArg (Polynomial.eval t) hp
    simpa [conePullback, coneForm] using ht
  have h0 := he 0
  have h1 := he 1
  have hn := he (-1)
  ext i
  fin_cases i <;> simp only [Pi.zero_apply] <;> norm_num at h0 h1 hn ⊢ <;> linarith

/-- The displayed degree-zero primitive-pair normal form. -/
def coneD0Matrix (P : Fin 2 → Fin 2 → Fin 3 → ℝ)
    (Q R : Fin 2 → Fin 3 → ℝ) (r x y z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let f := fun p : Fin 3 → ℝ => p 0*x+p 1*y+p 2*z
  !![r+f (P 0 0),f (P 0 1),f (Q 0),f (Q 1);
     f (P 1 0),r+f (P 1 1),0,0;
     0,f (R 0),x,y;
     0,f (R 1),y,z]

/-- Exact degree-zero determinant identity; its border term is `p₂₁σ`. -/
theorem coneD0Matrix_det (P : Fin 2 → Fin 2 → Fin 3 → ℝ)
    (Q R : Fin 2 → Fin 3 → ℝ) (r x y z : ℝ) :
    let f := fun p : Fin 3 → ℝ => p 0*x+p 1*y+p 2*z
    (coneD0Matrix P Q R r x y z).det =
      (x*z-y^2)*((r+f (P 0 0))*(r+f (P 1 1))-f (P 0 1)*f (P 1 0)) +
      f (P 1 0)*(f (Q 0)*(z*f (R 0)-y*f (R 1))+
        f (Q 1)*(x*f (R 1)-y*f (R 0))) := by
  rw [Matrix.det_succ_row_zero]
  simp [coneD0Matrix, Matrix.det_fin_three, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]
  ring

/-- The four coordinate slices of the degree-zero normal form. -/
def coneD0Tensor (P : Fin 2 → Fin 2 → Fin 3 → ℝ)
    (Q R : Fin 2 → Fin 3 → ℝ) : Tensor3 ℝ 4 4 4 :=
  ![coneD0Matrix P Q R 1 0 0 0, coneD0Matrix P Q R 0 1 0 0,
    coneD0Matrix P Q R 0 0 1 0, coneD0Matrix P Q R 0 0 0 1]

/-- The border factor `σ` in the constant determinant coefficient. -/
def coneD0Border (Q R : Fin 2 → Fin 3 → ℝ) : MvPolynomial (Fin 3) ℝ :=
  coneForm (Q 0) * (MvPolynomial.X 2 * coneForm (R 0) -
    MvPolynomial.X 1 * coneForm (R 1)) +
  coneForm (Q 1) * (MvPolynomial.X 0 * coneForm (R 1) -
    MvPolynomial.X 1 * coneForm (R 0))

/-- Degree-zero cone-row closure: the divisibility condition forces `p₂₁=0`,
and the nonzero first column direction gives a rank-one mode-2 slice. -/
theorem coneRow_d0_hasRankLe_eight (P : Fin 2 → Fin 2 → Fin 3 → ℝ)
    (Q R : Fin 2 → Fin 3 → ℝ)
    (hσ : conePullback (coneD0Border Q R) ≠ 0)
    (hd : coneEquation ∣ coneForm (P 1 0) * coneD0Border Q R) :
    HasRankLe (coneD0Tensor P Q R) 8 := by
  have hp := cone_linear_factor_eq_zero (P 1 0) _ hσ hd
  apply (hasRankLe_mode2_iff _).mp
  apply rank_le_eight_of_rankOne_slice_of_bound maxrank_real_443_eq_seven.1
    (mode2 (coneD0Tensor P Q R)) 0 ![1,0,0,0] ![1,P 0 0 0,P 0 0 1,P 0 0 2]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [mode2, modeB, coneD0Tensor, coneD0Matrix, hp]

/-- The image space denoted `V · im κ` in Lemma 6. -/
def ruledImage (T : Tensor3 ℝ 4 4 4)
    (κ : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ)) : Submodule ℝ (Fin 4 → ℝ) :=
  Submodule.span ℝ (Set.range (fun kp : Fin 4 × (Fin 2 → ℝ) => T kp.1 *ᵥ κ kp.2))

/-- The dimension conclusion of Lemma 6; this part even allows noninjective `κ`. -/
theorem bidegree_10_ruled_quadric_image_finrank_le_two (T : Tensor3 ℝ 4 4 4)
    (κ : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ))
    (h : ∀ y p, (∑ k, ruledCoordinates y p k • T k) *ᵥ κ p = 0) :
    Module.finrank ℝ (ruledImage T κ) ≤ 2 := by
  classical
  let a := T 0 *ᵥ κ ![1,0]
  let b := T 2 *ᵥ κ ![1,0]
  let W := Submodule.span ℝ (Set.range (![a,b] : Fin 2 → Fin 4 → ℝ))
  have ha : a ∈ W := Submodule.subset_span ⟨0,rfl⟩
  have hb : b ∈ W := Submodule.subset_span ⟨1,rfl⟩
  obtain ⟨h10,h01,h30,h21,h11,h31⟩ := ruled_relations T κ h
  have hm (k : Fin 4) : T k *ᵥ κ ![1,0] ∈ W ∧ T k *ᵥ κ ![0,1] ∈ W := by
    fin_cases k
    · exact ⟨ha, h01.symm ▸ W.zero_mem⟩
    · exact ⟨h10.symm ▸ W.zero_mem, h11.symm ▸ ha⟩
    · exact ⟨hb, h21.symm ▸ W.zero_mem⟩
    · exact ⟨h30.symm ▸ W.zero_mem, h31.symm ▸ hb⟩
  have hle : ruledImage T κ ≤ W := by
    apply Submodule.span_le.mpr
    rintro _ ⟨⟨k,p⟩,rfl⟩
    change T k *ᵥ κ p ∈ W
    have hp : p = p 0 • ![1,0] + p 1 • ![0,1] := by
      ext i
      fin_cases i <;> simp
    have hkp := congrArg κ hp
    simp only [map_add, map_smul] at hkp
    rw [hkp, Matrix.mulVec_add,
      Matrix.mulVec_smul, Matrix.mulVec_smul]
    exact W.add_mem (W.smul_mem _ (hm k).1) (W.smul_mem _ (hm k).2)
  exact (Submodule.finrank_mono hle).trans
    (by simpa only [W, Set.finrank, Fintype.card_fin] using finrank_range_le_card (R := ℝ) (![a,b] : Fin 2 → Fin 4 → ℝ))

/-- The remaining definite degree-one family, including `ρ=0`. -/
def coneResidualMatrix (ρ r x y z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![r,ρ*(x+z),0,ρ*(x+z);
     -ρ*(x+z),r,-ρ*(x+z),0;
     x+z,0,x,y;
     0,x+z,y,z]

def coneResidualTensor (ρ : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![coneResidualMatrix ρ 1 0 0 0, coneResidualMatrix ρ 0 1 0 0,
    coneResidualMatrix ρ 0 0 1 0, coneResidualMatrix ρ 0 0 0 1]

/-- The definite residual family is closed directly by the sealed split-pencil
criterion at `S′=X(0;1,0,-1)` and `G=S′+2X(1;1,0,1)`. -/
theorem coneRow_d1_definite_hasRankLe_eight (ρ : ℝ) :
    HasRankLe (coneResidualTensor ρ) 8 := by
  classical
  let G : Matrix (Fin 4) (Fin 4) ℝ :=
    !![2,4*ρ,0,4*ρ; -4*ρ,2,-4*ρ,0; 4,0,3,0; 0,4,0,1]
  let S : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![0,0,1,-1]
  let P : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1,0,-2*ρ,0; 0,1,0,2*ρ; 0,0,2*ρ,1; 0,0,1,-2*ρ]
  have hGdet : G.det = 12*(4*ρ^2+1) := by
    rw [Matrix.det_succ_row_zero]
    simp [G, Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
    ring
  have hPdet : P.det = -(4*ρ^2+1) := by
    rw [Matrix.det_succ_row_zero]
    simp [P, Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
    ring
  have hg : G.det ≠ 0 := by rw [hGdet]; positivity
  have hp : P.det ≠ 0 := by rw [hPdet]; nlinarith [sq_nonneg ρ]
  have hcomb (c : Fin 4 → ℝ) : (∑ k, c k • coneResidualTensor ρ k) ∈
      Submodule.span ℝ (Set.range (coneResidualTensor ρ)) :=
    Submodule.sum_mem _ (fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k,rfl⟩))
  have hG : G ∈ Submodule.span ℝ (Set.range (coneResidualTensor ρ)) := by
    convert hcomb ![2,3,0,1] using 1
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [G, coneResidualTensor, coneResidualMatrix, Fin.sum_univ_four] <;> ring
  have hS : S ∈ Submodule.span ℝ (Set.range (coneResidualTensor ρ)) := by
    convert hcomb ![0,1,0,-1] using 1
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [S, coneResidualTensor, coneResidualMatrix, Fin.sum_univ_four]
  have hli : LinearIndependent ℝ (![G,S] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ) := by
    apply linearIndependent_fin2.mpr
    constructor
    · intro hz
      have hh := congrArg (fun M => M 2 2) hz
      norm_num [S] at hh
    · intro t ht
      have hh := congrArg (fun M => M 0 0) ht
      norm_num [S, G] at hh
  have hSP : S * P = G * P * diagonal (![0,0,-1,1/3] : Fin 4 → ℝ) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [S, P, G, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  apply real_split_regular_pencil_in_span_hasRankLe_eight (coneResidualTensor ρ)
    G S P ![0,0,-1,1/3] hG hS hli hg hp
  calc
    P⁻¹ * G⁻¹ * S * P = P⁻¹ * G⁻¹ * (S * P) := by noncomm_ring
    _ = P⁻¹ * G⁻¹ * (G * P * diagonal (![0,0,-1,1/3] : Fin 4 → ℝ)) := by rw [hSP]
    _ = diagonal ![0,0,-1,1/3] := by
      simp [Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left G _ (isUnit_iff_ne_zero.mpr hg),
        Matrix.nonsing_inv_mul_cancel_left P _ (isUnit_iff_ne_zero.mpr hp)]

/-- The residual degree-one family with its exact upper-block formula
`P = ρ γ_R J⁻¹H`, in the original cone coordinates. -/
def coneResidualGeneralMatrix (ρ : ℝ) (H : Matrix (Fin 2) (Fin 2) ℝ)
    (r x y z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  let γ := H 0 0*x+(H 0 1+H 1 0)*y+H 1 1*z
  !![r+ρ*γ*H 1 0,ρ*γ*H 1 1,0,ρ*γ;
     -ρ*γ*H 0 0,r-ρ*γ*H 0 1,-ρ*γ,0;
     γ,0,x,y; 0,γ,y,z]

/-- The displayed top block is exactly the signed formula from Audit 59. -/
theorem coneResidualGeneralMatrix_top_block (ρ : ℝ) (H : Matrix (Fin 2) (Fin 2) ℝ)
    (x y z : ℝ) :
    (coneResidualGeneralMatrix ρ H 0 x y z).submatrix
      (fun i : Fin 2 => i.castAdd 2) (fun j : Fin 2 => j.castAdd 2) =
      (ρ*(H 0 0*x+(H 0 1+H 1 0)*y+H 1 1*z)) •
        (!![0,1;-1,0] * H) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [coneResidualGeneralMatrix, Matrix.vecMul, dotProduct, Fin.sum_univ_two]

/-- The normalized square branch has the rank-one slice `A_z=E₄₄`. -/
theorem coneRow_d1_square_hasRankLe_eight (ρ : ℝ) :
    HasRankLe (![coneResidualGeneralMatrix ρ (diagonal ![1,0]) 1 0 0 0,
      coneResidualGeneralMatrix ρ (diagonal ![1,0]) 0 1 0 0,
      coneResidualGeneralMatrix ρ (diagonal ![1,0]) 0 0 1 0,
      coneResidualGeneralMatrix ρ (diagonal ![1,0]) 0 0 0 1] : Tensor3 ℝ 4 4 4) 8 := by
  apply rank_le_eight_of_rankOne_slice_of_bound maxrank_real_443_eq_seven.1
    _ 3 ![0,0,0,1] ![0,0,0,1]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [coneResidualGeneralMatrix]

/-- The definite normalization `H=I` is exactly the family used above. -/
theorem coneResidualGeneralMatrix_one (ρ r x y z : ℝ) :
    coneResidualGeneralMatrix ρ 1 r x y z = coneResidualMatrix ρ r x y z := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [coneResidualGeneralMatrix, coneResidualMatrix]


end Maxrank444.Real
