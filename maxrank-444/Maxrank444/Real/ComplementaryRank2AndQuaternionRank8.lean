module

public import Mathlib.LinearAlgebra.Matrix.Rank
public import Maxrank444.Real.SingularPlaneTypeIRank8
import Maxrank444.Real.FactorLemma4RRank8
import Maxrank444.Real.RealInvariantPlaneFinal
import Maxrank444.Real.NonDiv443Rank3
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.Tactic

/-!
# Complementary slices and quaternion models

Exact real rank bounds associated with Astra R45 and Audit 56.
The quaternion convention is the basis `(1,i,j,k)`, with right multiplication.

The complementary-slice proof uses the direct sum of the two kernels to
construct a real eigenbasis, then invokes the sealed four-plus-four theorem.
That theorem supplies the finite diagonal perturbation of the residual pencil.

For quaternion signature `(2,2)`, the two coordinate pencils cover unequal
products. The common exceptional locus has an explicit complex realification.
For indefinite cones, the small positive parameter is chosen by a square root;
the proof includes the boundary where the second diagonal parameter is zero.

The stress-family proof allocates four outer products to the crossing entries.
An explicit border correction gives a regular pencil with four real roots.
All root witnesses come from positive roots of a real quadratic in `t²`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Set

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

private theorem complementary_diagonalization
    (A B : Matrix (Fin 4) (Fin 4) ℝ) (hsum : A+B=1)
    (ha : A.rank=2) (hb : B.rank=2) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, ∃ d : Fin 4 → ℝ,
      IsUnit P.det ∧ A=P*diagonal d*P⁻¹ := by
  let p := LinearMap.ker B.mulVecLin
  let q := LinearMap.ker A.mulVecLin
  have hp : Module.finrank ℝ p = 2 := by
    have h := B.mulVecLin.finrank_range_add_finrank_ker
    change B.rank + Module.finrank ℝ p = _ at h
    simp only [hb, Module.finrank_pi, Fintype.card_fin] at h
    omega
  have hq : Module.finrank ℝ q = 2 := by
    have h := A.mulVecLin.finrank_range_add_finrank_ker
    change A.rank + Module.finrank ℝ q = _ at h
    simp only [ha, Module.finrank_pi, Fintype.card_fin] at h
    omega
  have hv (x : Fin 4 → ℝ) : A*ᵥx+B*ᵥx=x := by
    rw [← Matrix.add_mulVec, hsum, Matrix.one_mulVec]
  have hdis : Disjoint p q := by
    rw [Submodule.disjoint_def]
    intro x hx hy
    have hx' : B*ᵥx=0 := hx
    have hy' : A*ᵥx=0 := hy
    simpa [hx', hy'] using (hv x).symm
  have hcompl : IsCompl p q := ⟨hdis, codisjoint_iff.mpr
    (Submodule.eq_top_of_disjoint p q (by simp [hp,hq]) hdis)⟩
  let bp := Module.finBasisOfFinrankEq ℝ p hp
  let bq := Module.finBasisOfFinrankEq ℝ q hq
  let e : (Fin 2 ⊕ Fin 2) ≃ Fin 4 := finSumFinEquiv
  let β := ((bp.prod bq).map (p.prodEquivOfIsCompl q hcompl)).reindex e
  let d : Fin 4 → ℝ := fun i ↦ Sum.elim (fun _ ↦ 1) (fun _ ↦ 0) (e.symm i)
  have heig (j : Fin 4) : A*ᵥβ j = d j • β j := by
    obtain ⟨j,rfl⟩ := e.surjective j
    cases j with
    | inl j =>
      have hz : B*ᵥ(bp j : Fin 4 → ℝ)=0 := (bp j).property
      have hh := hv (bp j)
      simpa [β, d, Module.Basis.prod_apply, hz] using hh
    | inr j =>
      have hz : A*ᵥ(bq j : Fin 4 → ℝ)=0 := (bq j).property
      simpa [β, d, Module.Basis.prod_apply] using hz
  let β₀ := Pi.basisFun ℝ (Fin 4)
  let P := β₀.toMatrix β
  let Q := β.toMatrix β₀
  have hPQ : P*Q=1 := β₀.toMatrix_mul_toMatrix_flip β
  have hQP : Q*P=1 := β.toMatrix_mul_toMatrix_flip β₀
  have hP : IsUnit P.det := by
    apply isUnit_iff_ne_zero.mpr
    intro hz
    have hh := congrArg Matrix.det hPQ
    rw [Matrix.det_mul, hz, zero_mul, Matrix.det_one] at hh
    exact zero_ne_one hh
  have hQ : Q=P⁻¹ := (Matrix.inv_eq_left_inv hQP).symm
  have hAP : A*P=P*diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    have hij := congrFun (heig j) i
    simpa [P, β₀, Module.Basis.toMatrix_apply, Matrix.mulVec,
      dotProduct, Matrix.mul_apply, mul_comm] using hij
  refine ⟨P,d,hP,?_⟩
  calc
    A = A*(P*Q) := by rw [hPQ, Matrix.mul_one]
    _ = P*diagonal d*P⁻¹ := by rw [← Matrix.mul_assoc, hAP, hQ]

/-- Two complementary rank-two members of the slice span imply eight terms. -/
theorem complementary_rank2_slices_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (S R : Matrix (Fin 4) (Fin 4) ℝ)
    (hS : S ∈ Submodule.span ℝ (Set.range T))
    (hR : R ∈ Submodule.span ℝ (Set.range T))
    (hs : Matrix.rank S=2) (hr : Matrix.rank R=2) (hreg : (S+R).det ≠ 0) :
    HasRankLe T 8 := by
  let G := S+R
  have hg : IsUnit G.det := isUnit_iff_ne_zero.mpr hreg
  have hgi : IsUnit G⁻¹.det := by simpa using hg.inv
  have hsum : G⁻¹*S+G⁻¹*R=1 := by rw [← Matrix.mul_add, Matrix.nonsing_inv_mul G hg]
  have hsa : (G⁻¹*S).rank=2 := (Matrix.rank_mul_eq_right_of_isUnit_det G⁻¹ S hgi).trans hs
  have hra : (G⁻¹*R).rank=2 := (Matrix.rank_mul_eq_right_of_isUnit_det G⁻¹ R hgi).trans hr
  obtain ⟨P,d,hP,hd⟩ := complementary_diagonalization _ _ hsum hsa hra
  have hli : LinearIndependent ℝ (![G,S] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ) := by
    rw [linearIndependent_fin2]
    change S ≠ 0 ∧ ∀ t : ℝ, t • S ≠ G
    refine ⟨?_,?_⟩
    · intro hzero; rw [hzero, Matrix.rank_zero] at hs; omega
    · intro t ht
      have ht0 : t ≠ 0 := by
        intro hz; rw [hz, zero_smul] at ht
        exact hreg (by change G.det=0; rw [← ht, Matrix.det_zero])
      have hh := Matrix.rank_smul_of_mem_nonZeroDivisors S (mem_nonZeroDivisors_of_ne_zero ht0)
      rw [ht, Matrix.rank_of_det_ne_zero hreg, hs] at hh
      norm_num at hh
  exact real_four_plus_four_rank_le_eight T G S
    (Submodule.add_mem _ hS hR) hS hli hg ⟨P,d,hP,hd⟩


/-- Right multiplication by `i` in quaternion coordinates. -/
def quaternionRi : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,0,0; 1,0,0,0; 0,0,0,1; 0,0,-1,0]

/-- Right multiplication by `j` in quaternion coordinates. -/
def quaternionRj : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,-1,0; 0,0,0,-1; 1,0,0,0; 0,1,0,0]

/-- Right multiplication by `k` in quaternion coordinates. -/
def quaternionRk : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,-1; 0,0,1,0; 0,-1,0,0; 1,0,0,0]

/-- The model with slices `q ↦ [Bq, qi, qj, qk]`. -/
def quaternionModel (B : Matrix (Fin 4) (Fin 4) ℝ) : Tensor3 ℝ 4 4 4 :=
  mode2 (![B, quaternionRi, quaternionRj, quaternionRk] : Tensor3 ℝ 4 4 4)

private theorem quaternion_det (a b c d s u v w : ℝ) :
    (s • diagonal ![a,b,-c,-d] + u • quaternionRi +
      v • quaternionRj + w • quaternionRk).det =
    (u^2+v^2+w^2)^2 + s^2*((a*b+c*d)*u^2 -
      (a*c+b*d)*v^2-(a*d+b*c)*w^2) + a*b*c*d*s^4 := by
  rw [Matrix.det_succ_row_zero]
  simp [Matrix.det_fin_three, quaternionRi, quaternionRj, quaternionRk, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

private theorem biquadratic_line_bound (T : Tensor3 ℝ 4 4 4)
    (u v : Fin 4 → ℝ) (A K C : ℝ)
    (hA : 0 < A) (hC : 0 < C) (hK : 0 < K)
    (hΔ : 0 < K^2-4*A*C)
    (hdet : ∀ t : ℝ, (∑ k, (u k+t*v k) • T k).det =
      A*t^4-K*t^2+C) : HasRankLe T 8 := by
  obtain ⟨r, hr, hz⟩ := positive_biquadratic_roots A K C hA hC hK hΔ
  refine hasRankLe_eight_of_four_distinct_real_roots_on_line T u v 0 ?_ r hr ?_
  · rw [hdet]; simpa using ne_of_gt hC
  · intro i; rw [hdet]; exact hz i

private theorem quaternion_paired_bound (a c : ℝ) :
    HasRankLe (quaternionModel (diagonal ![a,a,-c,-c])) 8 := by
  let X : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ :=
    ![!![a,0;0,-c], !![Complex.I,0;0,-Complex.I],
      !![0,-1;1,0], !![0,Complex.I;Complex.I,0]]
  apply hasRankLe_mode2
  convert m2c_universal_rank_le_eight X using 1
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [X, realify₂, quaternionRi, quaternionRj, quaternionRk]

/-- All positive diagonal parameters of signature `(2,2)` are covered. -/
theorem symmetric_quaternion_22_hasRankLe_eight (a b c d : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    HasRankLe (quaternionModel (diagonal ![a,b,-c,-d])) 8 := by
  let T : Tensor3 ℝ 4 4 4 := ![diagonal ![a,b,-c,-d],
    quaternionRi, quaternionRj, quaternionRk]
  have hC : 0 < a*b*c*d := by positivity
  by_cases hj : a*c = b*d
  · by_cases hk : a*d = b*c
    · have hab : a = b := by
        have hprod : a^2*(c*d) = b^2*(c*d) := by
          calc
            _ = (a*c)*(a*d) := by ring
            _ = (b*d)*(b*c) := by rw [hj, hk]
            _ = _ := by ring
        have : a^2=b^2 := (mul_right_cancel₀ (ne_of_gt (mul_pos hc hd))) hprod
        nlinarith
      have hcd : c = d := by rw [hab] at hj; nlinarith
      rw [hab, hcd]
      exact quaternion_paired_bound b d
    · apply hasRankLe_mode2
      refine biquadratic_line_bound T ![1,0,0,0] ![0,0,0,1] 1
        (a*d+b*c) (a*b*c*d) (by norm_num) hC (by positivity) ?_ ?_
      · nlinarith [sq_pos_of_ne_zero (sub_ne_zero.mpr hk)]
      · intro t
        simp only [T, Fin.sum_univ_four]
        convert quaternion_det a b c d 1 0 0 t using 1 <;> simp; ring
  · apply hasRankLe_mode2
    refine biquadratic_line_bound T ![1,0,0,0] ![0,0,1,0] 1
      (a*c+b*d) (a*b*c*d) (by norm_num) hC (by positivity) ?_ ?_
    · nlinarith [sq_pos_of_ne_zero (sub_ne_zero.mpr hj)]
    · intro t
      simp only [T, Fin.sum_univ_four]
      convert quaternion_det a b c d 1 0 t 0 using 1 <;> simp; ring


/-- Every indefinite diagonal quaternion cone, including the rank-two boundary. -/
theorem symmetric_quaternion_cone_hasRankLe_eight (a b c : ℝ)
    (ha : 0 < a) (hb : 0 ≤ b) (hc : 0 < c) :
    HasRankLe (quaternionModel (diagonal ![a,b,-c,0])) 8 := by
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
  let T : Tensor3 ℝ 4 4 4 := ![diagonal ![a,b,-c,0],
    quaternionRi, quaternionRj, quaternionRk]
  have hdet (t : ℝ) : (∑ k, ((![1,u,0,0] : Fin 4 → ℝ) k +
      t*(![0,0,1,0] : Fin 4 → ℝ) k) • T k).det =
      t^4-(a*c-2*x)*t^2+x*(x+a*b) := by
    simp only [T, Fin.sum_univ_four]
    convert quaternion_det a b c 0 1 u t 0 using 1 <;>
      simp [hu]; ring
  apply hasRankLe_mode2
  refine hasRankLe_eight_of_four_distinct_real_roots_on_line T
    ![1,u,0,0] ![0,0,1,0] 0 ?_ r hr ?_
  · rw [hdet]; simpa using ne_of_gt hC
  · intro i; rw [hdet]; simpa using hz i

/-- The slices of R45 formula (15), in the order `(x,y,z,t)`. -/
def stressFamily15 (a b c : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![!![0,0,0,-a; 0,0,-1,0; 0,0,0,0; 1,0,0,0],
    !![0,0,1,0; 0,0,0,-b; 0,0,0,0; 0,1,0,0],
    !![0,0,0,0; 0,0,0,0; 0,0,0,1; 0,0,-c,0], 1]

/-- The coordinate presentation is exactly the matrix in R45 formula (15). -/
theorem stressFamily15_linear_combination (a b c x y z t : ℝ) :
    (∑ k, (![x,y,z,t] : Fin 4 → ℝ) k • stressFamily15 a b c k) =
      !![t,0,y,-a*x; 0,t,-x,-b*y; 0,0,t,z; x,y,-c*z,t] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [stressFamily15, Fin.sum_univ_four, mul_comm]


/-- Audit 56's border absorption closes all positive stress-family parameters. -/
theorem r45_stressFamily15_hasRankLe_eight (a b c : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    HasRankLe (stressFamily15 a b c) 8 := by
  let M := Real.sqrt ((2*a*b*c+3)/b)
  have hm : M^2 = (2*a*b*c+3)/b := Real.sq_sqrt (by positivity)
  have he : b*M^2=2*a*b*c+3 := by rw [hm]; field_simp
  let A : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![-a,-b,1,1]
  let B : Matrix (Fin 4) (Fin 4) ℝ :=
    !![0,1,0,M; -1,0,0,0; 0,0,0,1; -M,0,-c,0]
  have hA : A.det ≠ 0 := by
    simp [A, det_diagonal, Fin.prod_univ_four, ne_of_gt ha, ne_of_gt hb]
  have hdet (t : ℝ) : (t • A-B).det =
      a*b*t^4-(a*b*c+2)*t^2+c := by
    rw [Matrix.det_succ_row_zero]
    simp [A, B, Matrix.det_fin_three, Fin.sum_univ_four,
      Matrix.submatrix, Fin.succAbove]
    nlinarith [he]
  obtain ⟨r, hr, hz⟩ := positive_biquadratic_roots (a*b) (a*b*c+2) c
    (mul_pos ha hb) hc (by positivity) (by nlinarith [sq_nonneg (a*b*c)])
  have hp := real_pencil_four_of_distinct_roots A B
    (isUnit_iff_ne_zero.mpr hA) r hr (fun i ↦ by rw [hdet]; exact hz i)
  let P : Tensor3 ℝ 4 4 4 := ![0,0,B,A]
  have hP : HasRankLe P 4 := by
    obtain ⟨u,v,w,hw⟩ := hp
    refine ⟨u,v, fun l ↦ ![0,0,w l 1,w l 0], ?_⟩
    intro k i j
    fin_cases k
    · simp [P]
    · simp [P]
    · simpa [P] using hw 1 i j
    · simpa [P] using hw 0 i j
  let u : Fin 4 → Fin 4 → ℝ := ![![1,0,0,0], ![0,0,0,1],
    ![0,1,0,0], ![0,0,0,1]]
  let v : Fin 4 → Fin 4 → ℝ := ![![0,0,0,1], ![1,0,0,0],
    ![0,0,0,1], ![0,1,0,0]]
  let w : Fin 4 → Fin 4 → ℝ := ![![1,0,-M,0], ![1,0,M,0],
    ![0,1,0,0], ![0,1,0,0]]
  let D : Tensor3 ℝ 4 4 4 := fun k i j ↦ ∑ l, u l i*v l j*w l k
  have hD : HasRankLe D 4 := ⟨u,v,w,fun _ _ _ ↦ rfl⟩
  have hsplit : mode2 (stressFamily15 a b c) = P+D := by
    ext k i j
    change stressFamily15 a b c j i k = P k i j + D k i j
    fin_cases k <;> fin_cases i <;> fin_cases j <;>
      simp [stressFamily15, P, D, A, B, u, v, w, Fin.sum_univ_four]
  apply hasRankLe_mode2_iff (stressFamily15 a b c) |>.mp
  rw [hsplit]
  exact hasRankLe_add hP hD



end Maxrank444.Real
