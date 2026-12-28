module

public import Maxrank444.Real.MaxRankReal443Final
public import Maxrank444.Real.Div443AllDerogatory
public import Maxrank444.Real.NonDiv443Rank3
public import Maxrank444.Real.QuatLowerBound6
import Mathlib.Tactic

/-!
Real 443 maximum rank and the complete rank-one-contraction case for real 444.

For simultaneous feedback cyclicity, first arrange a nonzero pairing in the
open split-spectrum locus. The mixed secular polynomial then has nonzero cubic
coefficient. Scaling the feedback direction avoids its finitely many real roots
while preserving the simple real spectrum. Spectral coordinates give cyclicity.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Polynomial

/-- A nonzero mixed secular value detects every spectral coordinate. -/
theorem spectral_coordinates_ne_zero_of_secular
    (A S V : Matrix (Fin 4) (Fin 4) ℝ) (u h d x : Fin 4 → ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0)
    (hSV : S * V = 1)
    (hF : A - vecMulVec u h = S * diagonal d * V)
    (hr : ∀ i, (secularPolynomial A x h).eval (d i) ≠ 0) :
    ∀ i, (V *ᵥ x) i ≠ 0 := by
  have hVS : V * S = 1 := mul_eq_one_comm.mp hSV
  have hVA : V * A = diagonal d * V + vecMulVec (V *ᵥ u) h := by
    calc
      V * A = V * ((A - vecMulVec u h) + vecMulVec u h) := by rw [sub_add_cancel]
      _ = _ := by
        rw [Matrix.mul_add, hF, Matrix.mul_vecMulVec]
        simp only [← Matrix.mul_assoc, hVS, Matrix.one_mul]
  intro i hi
  have hrow : V i ᵥ* (Matrix.scalar (Fin 4) (d i) - A) =
      -((V *ᵥ u) i) • h := by
    ext j
    have he := congrFun (congrFun hVA i) j
    simp only [Matrix.add_apply, Matrix.diagonal_mul, Matrix.vecMulVec_apply] at he
    simp only [Matrix.vecMul_sub, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
    change (V i ᵥ* Matrix.scalar (Fin 4) (d i)) j - (V * A) i j = _
    rw [he]
    simp [Matrix.scalar_apply, Matrix.vecMul, dotProduct, Matrix.diagonal_apply,
      mul_comm]
  have he := congrArg (fun y => y ⬝ᵥ
      ((Matrix.scalar (Fin 4) (d i) - A).adjugate *ᵥ x)) hrow
  rw [Matrix.dotProduct_mulVec, Matrix.vecMul_vecMul, Matrix.mul_adjugate] at he
  have hu := feedback_spectral_coordinates_ne_zero A S V u h d hn hSV hF i
  have hz : -((V *ᵥ u) i) * (secularPolynomial A x h).eval (d i) = 0 := by
    change V i ⬝ᵥ x = 0 at hi
    rw [Matrix.vecMul_smul, Matrix.vecMul_one, smul_dotProduct, hi,
      smul_dotProduct, ← eval_secularPolynomial] at he
    simpa using he.symm
  exact (mul_ne_zero (neg_ne_zero.mpr hu) (hr i)) hz

/-- A nonzero prescribed pairing makes the mixed secular polynomial nonzero. -/
theorem secularPolynomial_ne_zero_of_pairing
    (A : Matrix (Fin 4) (Fin 4) ℝ) (x h : Fin 4 → ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (hp : h ⬝ᵥ x ≠ 0) :
    secularPolynomial A x h ≠ 0 := by
  intro hz
  have hc := congrArg (fun p : ℝ[X] => p.coeff 3) hz
  rw [secularPolynomial_eq_moments A hn] at hc
  simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul_X_pow,
    Polynomial.coeff_C, ite_true] at hc
  simp [secularMoment] at hc
  exact hp hc

/-- Scaling near one avoids every mixed secular root simultaneously. -/
theorem exists_scale_avoiding_roots (p q r : ℝ[X])
    (hp : ∀ z : ℝ, p.eval z ≠ 0) (hr : r ≠ 0)
    (Q : ℝ → Prop) (hQ : ∀ᶠ t in nhds (1 : ℝ), Q t) :
    ∃ t : ℝ, Q t ∧ t ≠ 0 ∧
      ∀ z : ℝ, r.eval z = 0 → (p + C (t^2) * q).eval z ≠ 0 := by
  classical
  let f (z : ℝ) : ℝ[X] := C (p.eval z) + C (q.eval z) * X^2
  have hf (z : ℝ) : f z ≠ 0 := by
    intro hz
    have he := congrArg (Polynomial.eval (0 : ℝ)) hz
    exact hp z (by simpa [f] using he)
  let P : ℝ[X] := X * ∏ z ∈ r.roots.toFinset, f z
  have hP : P ≠ 0 := mul_ne_zero X_ne_zero
    (Finset.prod_ne_zero_iff.mpr (fun z _ => hf z))
  obtain ⟨ε, hε, he⟩ := Metric.eventually_nhds_iff.mp hQ
  obtain ⟨t, ht, hbad⟩ := (Set.Ioo_infinite (show 1-ε < 1+ε by linarith)).exists_notMem_finite
    (Polynomial.finite_setOfPred_isRoot hP)
  have htP : P.eval t ≠ 0 := hbad
  have htn : t ≠ 0 := by
    intro hz
    apply htP
    simp [P, hz]
  refine ⟨t, he ?_, htn, ?_⟩
  · rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [ht.1, ht.2]
  · intro z hz
    have hzr : z ∈ r.roots.toFinset := by
      simpa using (Polynomial.mem_roots hr).mpr hz
    have hprod : (∏ y ∈ r.roots.toFinset, f y).eval t ≠ 0 := by
      intro hh
      apply htP
      simp [P, hh]
    have hfz : (f z).eval t ≠ 0 := by
      rw [Polynomial.eval_prod] at hprod
      exact (Finset.prod_ne_zero_iff.mp hprod) z hzr
    simp only [f, eval_add, eval_mul, eval_C, eval_pow, eval_X] at hfz ⊢
    convert hfz using 1; ring

/-- Both prescribed vectors can be made cyclic while the spectrum remains real and simple. -/
theorem exists_split_feedback
    (A Ω : Matrix (Fin 4) (Fin 4) ℝ) (v x : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (hx : x ≠ 0) :
    SplitFeedbackExists A Ω x := by
  obtain ⟨u₀, h₀⟩ := exists_feedback_prescribed_real_roots A Ω v hv hA hd hn
    (fun i => (i.val : ℝ))
  let Q (u : Fin 4 → ℝ) := ∃ d : Fin 4 → ℝ, Function.Injective d ∧
    ∀ i, (A - vecMulVec u (u ᵥ* Ω)).charpoly.eval (d i) = 0
  have hQ : ∀ᶠ u in nhds u₀, Q u := eventually_four_feedback_roots A Ω u₀ h₀
  obtain ⟨w, hw, hp⟩ := exists_pairing_ne_zero_in_nhds Ω hd x u₀ hx
    (fun w => ∀ᶠ u in nhds w, Q u) (eventually_eventually_nhds.mpr hQ)
  have ht : ∀ᶠ t in nhds (1 : ℝ), Q (t • w) := by
    have hc : Continuous (fun t : ℝ => t • w) := by fun_prop
    exact (hc.tendsto 1).eventually (by simpa using hw)
  obtain ⟨t, hQt, htn, havoid⟩ := exists_scale_avoiding_roots A.charpoly
    (secularPolynomial A w (w ᵥ* Ω)) (secularPolynomial A x (w ᵥ* Ω)) hn
    (secularPolynomial_ne_zero_of_pairing A x (w ᵥ* Ω) hn hp) _ ht
  obtain ⟨d, hdi, hr⟩ := hQt
  obtain ⟨S, V, hSV, hdiag⟩ := diagonalization_of_four_roots _ d hdi hr
  have hmix (i : Fin 4) :
      (secularPolynomial A x ((t • w) ᵥ* Ω)).eval (d i) ≠ 0 := by
    have hchar : (A - vecMulVec (t • w) ((t • w) ᵥ* Ω)).charpoly =
        A.charpoly + C (t^2) * secularPolynomial A w (w ᵥ* Ω) := by
      rw [charpoly_sub_vecMulVec A hn, Matrix.smul_vecMul, secularPolynomial_smul]
    have hz : (secularPolynomial A x (w ᵥ* Ω)).eval (d i) ≠ 0 := by
      intro he
      exact havoid (d i) he (by rw [← hchar]; exact hr i)
    rw [eval_secularPolynomial, Matrix.smul_vecMul, smul_dotProduct]
    exact mul_ne_zero htn (by simpa only [eval_secularPolynomial] using hz)
  refine ⟨t • w, S, V, d, hSV, hdi, hdiag,
    feedback_direction_cyclic A S V (t • w) ((t • w) ᵥ* Ω) d hn hSV hdi hdiag,
    ?_, ?_⟩
  · rw [realKrylov_spectral _ S V d x hSV hdiag, Matrix.det_mul,
      Matrix.det_mul, Matrix.det_diagonal]
    exact mul_ne_zero (Matrix.det_ne_zero_of_right_inverse hSV)
      (mul_ne_zero (Finset.prod_ne_zero_iff.mpr (fun i _ =>
        spectral_coordinates_ne_zero_of_secular A S V _ _ d x hn hSV hdiag hmix i))
        (Matrix.det_vandermonde_ne_zero_iff.mpr hdi))
  · rw [Matrix.smul_vecMul, smul_dotProduct]
    exact mul_ne_zero htn hp

/-- Symmetric feedback can make any prescribed nonzero vector cyclic. -/
theorem exists_feedback_x_cyclic
    (A Ω : Matrix (Fin 4) (Fin 4) ℝ) (v x : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hΩ : Ω.IsSymm) (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (hx : x ≠ 0) :
    ∃ u : Fin 4 → ℝ, (realKrylov (A - vecMulVec u (Ω *ᵥ u)) x).det ≠ 0 := by
  obtain ⟨u, S, V, d, hSV, hdi, hdiag, hu, hxF, hp⟩ :=
    exists_split_feedback A Ω v x hv hA hd hn hx
  have he : u ᵥ* Ω = Ω *ᵥ u := by rw [← Matrix.mulVec_transpose, hΩ.eq]
  exact ⟨u, by simpa only [he] using hxF⟩

public theorem cyclic_division_443_hasRankLe_seven
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hcyc : ∃ v : Fin 4 → ℝ,
      LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v]) :
    HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  apply cyclic_division_443_hasRankLe_seven_of_split_feedback A B hdiv hcyc
  obtain ⟨v, hv⟩ := hcyc
  intro Ω x _ hA hd hx
  exact exists_split_feedback A Ω v x hv hA hd
    (division_charpoly_no_real_roots A B hdiv) hx

end Maxrank444.Real.Div443

namespace Maxrank444.Real
open Matrix Polynomial

private theorem cyclic_of_degree_four (M : Matrix (Fin 4) (Fin 4) ℝ)
    (hM : (minpoly ℝ M).natDegree = 4) :
    ∃ w : Fin 4 → ℝ,
      LinearIndependent ℝ ![w, M *ᵥ w, (M^2) *ᵥ w, (M^3) *ᵥ w] := by
  classical
  let f := M.toLin'
  obtain ⟨v, hv⟩ := Module.exists_ker_toSpanSingleton_eq_annihilator
    (R := ℝ[X]) (M := Module.AEval' f)
  let w := (Module.AEval'.of f).symm v
  have hsep (p : ℝ[X]) (hp : (Polynomial.aeval f p) w = 0) :
      Polynomial.aeval f p = 0 := by
    have hpv : p ∈ LinearMap.ker (LinearMap.toSpanSingleton ℝ[X] _ v) := hp
    have hpall := Module.mem_annihilator.mp (hv ▸ hpv)
    apply LinearMap.ext
    intro z
    exact hpall ((Module.AEval'.of f) z)
  have hdeg : (minpoly ℝ f).natDegree = 4 := by simpa [f] using hM
  have hli : LinearIndependent ℝ (fun i : Fin 4 ↦ (f ^ i.val) w) := by
    rw [Fintype.linearIndependent_iff]
    intro c hc i
    let p : ℝ[X] := ∑ j : Fin 4, Polynomial.monomial j.val (c j)
    have hp : Polynomial.aeval f p = 0 := hsep p (by
      simpa [p, Polynomial.aeval_monomial, Algebra.algebraMap_eq_smul_one] using hc)
    have hpdeg : p.natDegree ≤ 3 :=
      Polynomial.natDegree_sum_le_of_forall_le _ _ (fun j _ ↦
        (Polynomial.natDegree_monomial_le _).trans (by omega))
    have hpzero : p = 0 := Polynomial.eq_zero_of_dvd_of_natDegree_lt
      (minpoly.dvd ℝ f hp) (by rw [hdeg]; omega)
    have hi := congrArg (fun q : ℝ[X] ↦ q.coeff i.val) hpzero
    simpa [p, Polynomial.finsetSum_coeff, Polynomial.coeff_monomial,
      Finsupp.single_apply, Fin.val_inj] using hi
  refine ⟨w, ?_⟩
  convert hli using 1
  funext i
  fin_cases i <;> simp [f, ← Matrix.toLin'_pow, Matrix.toLin'_apply]

private theorem normalized_division_scalar
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (h : IsDivision443 (![1,A,B] : Tensor3 ℝ 4 4 3)) :
    ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0 := by
  intro a b c habc
  have hn : (![a,b,c] : Fin 3 → ℝ) ≠ 0 := by
    intro hz
    rcases habc with ha | hb | hc
    · exact ha (by simpa using congrFun hz 0)
    · exact hb (by simpa using congrFun hz 1)
    · exact hc (by simpa using congrFun hz 2)
  simpa [Fin.sum_univ_three] using h _ hn

private theorem normalized_bound_of_cyclic_combination
    (A B : Matrix (Fin 4) (Fin 4) ℝ) (a b c : ℝ) (hb : b ≠ 0)
    (hdiv : ∀ s t z : ℝ, (s ≠ 0 ∨ t ≠ 0 ∨ z ≠ 0) →
      (s • (1 : Matrix (Fin 4) (Fin 4) ℝ) + t • A + z • B).det ≠ 0)
    (hcyc : ∃ v : Fin 4 → ℝ, LinearIndependent ℝ
      ![v, (a • 1 + b • A + c • B) *ᵥ v,
        ((a • 1 + b • A + c • B)^2) *ᵥ v,
        ((a • 1 + b • A + c • B)^3) *ᵥ v]) :
    HasRankLe (![1,A,B] : Tensor3 ℝ 4 4 3) 7 := by
  have hnew : ∀ s t z : ℝ, (s ≠ 0 ∨ t ≠ 0 ∨ z ≠ 0) →
      (s • (1 : Matrix (Fin 4) (Fin 4) ℝ) +
        t • (a • 1 + b • A + c • B) + z • B).det ≠ 0 := by
    intro s t z hstz
    have hn : s+t*a ≠ 0 ∨ t*b ≠ 0 ∨ z+t*c ≠ 0 := by
      by_contra! hh
      have ht : t = 0 := (mul_eq_zero.mp hh.2.1).resolve_right hb
      simp_all
    convert hdiv (s+t*a) (t*b) (z+t*c) hn using 1
    congr 1
    module
  have hbase := Div443.cyclic_division_443_hasRankLe_seven
    (a • 1 + b • A + c • B) B hnew hcyc
  convert hasRankLe_slice_map
    (!![1,0,0; -a/b,1/b,-c/b; 0,0,1] : Matrix (Fin 3) (Fin 3) ℝ) hbase using 1
  ext k i j
  fin_cases k <;> by_cases hij : i = j <;>
    simp [Fin.sum_univ_three, Matrix.add_apply, Matrix.smul_apply,
      smul_eq_mul, hij] <;> field_simp [hb] <;> ring

private theorem normalized_division_bound (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : IsDivision443 (![1,A,B] : Tensor3 ℝ 4 4 3)) :
    HasRankLe (![1,A,B] : Tensor3 ℝ 4 4 3) 7 := by
  classical
  by_cases hd : AllDerogatory443 A B
  · exact allDerogatory_division_443_hasRankLe_seven A B hdiv hd
  · simp only [AllDerogatory443, not_forall, not_lt] at hd
    obtain ⟨a,b,c,hd⟩ := hd
    let C : Matrix (Fin 4) (Fin 4) ℝ := a • 1 + b • A + c • B
    have hle : (minpoly ℝ C).natDegree ≤ 4 := by
      simpa using Polynomial.natDegree_le_of_dvd (Matrix.minpoly_dvd_charpoly C)
        C.charpoly_monic.ne_zero
    have hfour : (minpoly ℝ C).natDegree = 4 := by dsimp [C] at hle ⊢; omega
    have hcyc := cyclic_of_degree_four C hfour
    have hscalar := normalized_division_scalar A B hdiv
    by_cases hb : b ≠ 0
    · exact normalized_bound_of_cyclic_combination A B a b c hb hscalar hcyc
    · have hb0 : b = 0 := not_ne_iff.mp hb
      have hc : c ≠ 0 := by
        intro hc0
        have hone : (minpoly ℝ C).natDegree = 1 :=
          minpoly.natDegree_eq_one_iff.mpr ⟨a, by
            simp [C, hb0, hc0, Algebra.algebraMap_eq_smul_one]⟩
        omega
      have hswap : ∀ s t z : ℝ, (s ≠ 0 ∨ t ≠ 0 ∨ z ≠ 0) →
          (s • (1 : Matrix (Fin 4) (Fin 4) ℝ) + t • B + z • A).det ≠ 0 := by
        intro s t z hn
        convert hscalar s z t (by tauto) using 1
        congr 1
        abel
      have hcyc' : ∃ v : Fin 4 → ℝ, LinearIndependent ℝ
          ![v, (a • 1 + c • B + b • A) *ᵥ v,
            ((a • 1 + c • B + b • A)^2) *ᵥ v,
            ((a • 1 + c • B + b • A)^3) *ᵥ v] := by
        have he : a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + c • B + b • A = C := by
          dsimp [C]; abel
        simpa only [he] using hcyc
      have hh := normalized_bound_of_cyclic_combination B A a c b hc hswap hcyc'
      convert hasRankLe_slice_map
        (!![1,0,0; 0,0,1; 0,1,0] : Matrix (Fin 3) (Fin 3) ℝ) hh using 1
      ext k i j
      fin_cases k <;> simp [Fin.sum_univ_three]

public theorem division_443_hasRankLe_seven
    (T : Tensor3 ℝ 4 4 3) (hT : IsDivision443 T) : HasRankLe T 7 := by
  have hd : (T 0).det ≠ 0 := by
    have hc : (Pi.single 0 1 : Fin 3 → ℝ) ≠ 0 := by
      intro hz
      have := congrFun hz 0
      norm_num at this
    simpa using hT (Pi.single 0 1) hc
  let L := (T 0)⁻¹
  have hL : L.det ≠ 0 := by
    dsimp [L]
    rw [Matrix.det_nonsing_inv]
    exact (isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hd).ringInverse)
  have hnorm : IsDivision443 (fun k => L * T k) := by
    intro c hc
    have he : (∑ k, c k • (L * T k)) = L * (∑ k, c k • T k) := by
      simp only [Matrix.mul_sum, Matrix.mul_smul]
    rw [he, Matrix.det_mul]
    exact mul_ne_zero hL (hT c hc)
  have htuple : (![1, L*T 1, L*T 2] : Tensor3 ℝ 4 4 3) =
      (fun k => L*T k) := by
    funext k
    fin_cases k <;> simp [L, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hd)]
  have hh := normalized_division_bound (L*T 1) (L*T 2) (by rwa [htuple])
  rw [htuple] at hh
  convert hasRankLe_mul_left (T 0) hh using 1
  funext k
  simp [L, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hd)]

public theorem maxrank_real_443_eq_seven : ExactMaxRank ℝ 4 4 3 7 := by
  exact maxrank_real_443_eq_seven_of_bounds division_443_hasRankLe_seven
    nondivision_443_hasRankLe_seven ⟨H3, quaternion_triple_exact_rank_seven.2⟩

/-- Complete S1: a rank-one contraction in any mode gives eight real terms. -/
public theorem rank_le_eight_of_rankOne_slice (T : Tensor3 ℝ 4 4 4)
    (hS1 : (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • T k).rank = 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeA T k).rank = 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeB T k).rank = 1)) :
    HasRankLe T 8 := by
  exact rank_le_eight_of_rankOne_any_mode_of_bound maxrank_real_443_eq_seven.1 T hS1


end Maxrank444.Real
