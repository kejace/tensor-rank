module

public import Maxrank444.Real.Sig22ParityElimination
public import Maxrank444.Real.LeafRAndLeafCMasterClosure
import Maxrank444.Real.FullModeInvariantPlaneSealedFinal
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.FieldTheory.IsRealClosed.Real
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic

/-!
# Rank-2 PSD Cofactor Parity Obstruction & Unconditional R2 Odd-Bidegree Closure (R62 §5.4)

Extends the R47 Lemma P / R62 §5.2 parity obstruction from `Sig22ParityElimination.lean`
(`3 ≤ H.rank`) to `H.rank = 2` via the R62 §5.4 normalization-colength argument (Formula `(5.1)`),
implemented purely algebraically with finite-dimensional graded quotients and commuting real
operators — zero scheme-theoretic machinery.

## Main mathematical dichotomy at `H.rank = 2`

When `det (leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with `Q` symmetric of signature
`(2, 2)` and `H` symmetric PSD of rank `2`, let `L = ker H` (a 2-dimensional real subspace):

1. **Generic radical rank 3 (`not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad`):**
   If there exists `p ∈ ker H` with `(leafMatrix T p).adjugate ≠ 0` (equivalently rank `3`),
   then `¬ Sig22OddBidegree T Q`.
   On a real plane `Π` meeting `L` solely at a rank-3 point `p = (0, 0, 1)` where `H|_Π = x₀² + x₁²`
   splits over `ℂ` into conjugate lines `L_+ ∪ L_-`, we normalize `l_+(0, 1) = l_p ∈ ℝ⁴ \ {0}`
   and build graded quotients `Q_n = W_n ⧸ range (Φ_n)` encoding the exact local gluing at `p`:
   - **Case A (`p ∉ C₁`, i.e., `L ⊄ Q`):** 1 real gluing equation `Im(h₂(0, 1)) = 0` (`δ_p = 1`),
     giving `finrank ℝ (Q_n) = d₁ + 2 d₂ - 2` (odd), while commuting shift operators `T₀, T₁, T₂`
     satisfy `(T₀² + T₁²)^N = 0` and `q(T₀, T₁, T₂)^N = 0` with `T₂ = 1` and `q(0, 0, 1) ≠ 0`.
   - **Case B (`p ∈ C₁`, i.e., `L ⊂ Q`):** normal form `q = x₀² - x₁ x₂`, 3 real gluing
     equations at `p` (`δ_p = 3`) via `0`-jet and `1`-jet coefficients, giving
     `finrank ℝ (Q_n) = d₁ + 2 d₂ - 4` (odd), while commuting shift operators `T₀, T₁, T₂`
     satisfy `(T₀² + T₁²)^N = 0` and `(T₁ + T₂)^N = 0` with `T₂ - T₁ = 1`.
   In both cases, a common real eigenvector of `(T₀, T₁, T₂)` on odd-dimensional `Q_0` yields
   an immediate contradiction.

2. **Degenerate radical rank `≤ 2` (`sig22OddBidegree_implies_hasRankLe_eight`):**
   If instead every `p ∈ ker H` has rank `≤ 2`, then `ker H` supplies an infinite projective
   rank-≤-2 locus (or a nonzero zero slice), which closes `HasRankLe T 8` unconditionally via
   `rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`.
   (Note: `Sig22OddBidegree T Q` *can* genuinely occur in this degenerate `H.rank = 2` regime,
   so `Sig22OddBidegree T Q → HasRankLe T 8` is the sharp unconditional theorem across all
   `2 ≤ H.rank`.)

3. **Unconditional Leaf R discharge (`r2_all_ranks_no_odd_bidegree_or_rank8`,
   `leafR_sig22_master_hasRankLe_eight_unconditional`,
   `leafR_master_hasRankLe_eight_no_odd_premise`):**
   Eliminates the `MasterNoOddBidegree` premise completely from the Leaf R master closure.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix MvPolynomial
open scoped BigOperators

set_option autoImplicit false

/-! ### Section 1: Common Real Eigenvector for Commuting Operators on Odd-Dimensional Spaces -/

private theorem exists_real_eigenvalue_of_odd_finrank
    {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
    (T : V →ₗ[ℝ] V) (hodd : Module.finrank ℝ V % 2 = 1) :
    ∃ (r : ℝ) (v : V), v ≠ 0 ∧ T v = r • v := by
  let d := Module.finrank ℝ V
  let b : Module.Basis (Fin d) ℝ V := Module.finBasis ℝ V
  let M : Matrix (Fin d) (Fin d) ℝ := LinearMap.toMatrix b b T
  have hdeg : M.charpoly.natDegree = d := by simp [d]
  obtain ⟨r, hr⟩ := IsRealClosed.exists_isRoot_of_odd_natDegree (f := M.charpoly)
    (by rw [hdeg]; exact Nat.odd_iff.mpr hodd)
  have hdet0 : (r • (1 : Matrix (Fin d) (Fin d) ℝ) - M).det = 0 := by
    have hsc : r • (1 : Matrix (Fin d) (Fin d) ℝ) = Matrix.scalar (Fin d) r := by
      ext i j; simp [Matrix.scalar_apply, Matrix.one_apply, Matrix.diagonal_apply]
    rw [hsc, ← Matrix.eval_charpoly]; exact hr
  obtain ⟨x, hx0, hMx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet0
  refine ⟨r, b.equivFun.symm x, fun hv0 => hx0 (b.equivFun.symm.injective (by simpa using hv0)), ?_⟩
  apply b.equivFun.injective
  have h1 : M *ᵥ x = b.equivFun (T (b.equivFun.symm x)) := by
    have hrepr := LinearMap.toMatrix_mulVec_repr b b T (b.equivFun.symm x)
    have hx : (b.repr (b.equivFun.symm x) : Fin d → ℝ) = x := by
      ext i; exact congrFun (b.equivFun.apply_symm_apply x) i
    simpa only [M, hx] using hrepr.trans (by ext i; rfl)
  have h2 : r • x - M *ᵥ x = 0 := by
    simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hMx
  rw [← h1, map_smul, LinearEquiv.apply_symm_apply]
  exact (sub_eq_zero.mp h2).symm

private theorem exists_common_real_eigenvector.{u} :
    ∀ (k : ℕ) {V : Type u} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V],
      Module.finrank ℝ V % 2 = 1 →
      ∀ (T : Fin k → Module.End ℝ V),
      (∀ i j, T i ∘ₗ T j = T j ∘ₗ T i) →
      ∃ (r : Fin k → ℝ) (v : V), v ≠ 0 ∧ ∀ i, T i v = r i • v := by
  intro k
  induction k with
  | zero =>
    intro V _ _ _ hodd _ _
    obtain ⟨v, hv⟩ := Module.finrank_pos_iff_exists_ne_zero.mp (by omega : 0 < Module.finrank ℝ V)
    exact ⟨Fin.elim0, v, hv, fun i => Fin.elim0 i⟩
  | succ k ihk =>
    have haux : ∀ (d : ℕ) {V : Type u} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V],
        Module.finrank ℝ V = d → d % 2 = 1 →
        ∀ (T : Fin (k + 1) → Module.End ℝ V),
        (∀ i j, T i ∘ₗ T j = T j ∘ₗ T i) →
        ∃ (r : Fin (k + 1) → ℝ) (v : V), v ≠ 0 ∧ ∀ i, T i v = r i • v := by
      intro d
      induction d using Nat.strong_induction_on with
      | ind d ihd =>
        intro V _ _ _ hd hodd T hcomm
        classical
        obtain ⟨r₀, v₀, hv₀, hT₀v₀⟩ := exists_real_eigenvalue_of_odd_finrank (T 0) (hd.symm ▸ hodd)
        let f : Module.End ℝ V := T 0 - r₀ • (1 : Module.End ℝ V)
        have hf_comm (i : Fin (k + 1)) : f ∘ₗ T i = T i ∘ₗ f := by
          ext x; simp only [f, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.smul_apply,
            one_apply_eq_self, map_sub, map_smul]
          rw [show T 0 (T i x) = T i (T 0 x) from congrArg (fun L : Module.End ℝ V => L x) (hcomm 0 i)]
        have hpow_comm (i : Fin (k + 1)) (m : ℕ) : (f ^ m) ∘ₗ T i = T i ∘ₗ (f ^ m) := by
          induction m with
          | zero => ext x; simp
          | succ m ihm =>
            ext x; change (f ^ m) (f (T i x)) = T i ((f ^ m) (f x))
            rw [show f (T i x) = T i (f x) from congrArg (fun L : Module.End ℝ V => L x) (hf_comm i)]
            exact congrArg (fun L : Module.End ℝ V => L (f x)) ihm
        let K : Submodule ℝ V := LinearMap.ker (f ^ d)
        let R : Submodule ℝ V := LinearMap.range (f ^ d)
        have hsum : Module.finrank ℝ R + Module.finrank ℝ K = d := by
          simpa [R, K, hd] using (f ^ d).finrank_range_add_finrank_ker
        have hK_pos : 0 < Module.finrank ℝ K := by
          have hvK : v₀ ∈ K := by
            have hfv : f v₀ = 0 := by simp [f, hT₀v₀]
            change (f ^ d) v₀ = 0
            rw [show d = (d - 1) + 1 by omega, pow_succ, mul_apply_eq_comp, hfv, map_zero]
          exact Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨v₀, hvK⟩, fun h => hv₀ (congrArg Subtype.val h)⟩
        have hpresK (i : Fin (k + 1)) : ∀ x ∈ K, T i x ∈ K := fun x hx => by
          change (f ^ d) (T i x) = 0
          rw [show (f ^ d) (T i x) = T i ((f ^ d) x) from
            congrArg (fun L : Module.End ℝ V => L x) (hpow_comm i d), show (f ^ d) x = 0 from hx, map_zero]
        have hpresR (i : Fin (k + 1)) : ∀ x ∈ R, T i x ∈ R := by
          rintro _ ⟨y, rfl⟩; refine ⟨T i y, ?_⟩
          exact congrArg (fun L : Module.End ℝ V => L y) (hpow_comm i d)
        by_cases hRodd : Module.finrank ℝ R % 2 = 1
        · let TR : Fin (k + 1) → Module.End ℝ R := fun i => (T i).restrict (hpresR i)
          have hcommR (i j : Fin (k + 1)) : TR i ∘ₗ TR j = TR j ∘ₗ TR i := by
            ext ⟨x, hx⟩; exact congrArg (fun L : Module.End ℝ V => L x) (hcomm i j)
          obtain ⟨r, ⟨v, hvR⟩, hvne, hv⟩ := ihd (Module.finrank ℝ R) (by omega) rfl hRodd TR hcommR
          exact ⟨r, v, fun h => hvne (Subtype.ext h), fun i => congrArg Subtype.val (hv i)⟩
        · have hKodd : Module.finrank ℝ K % 2 = 1 := by omega
          let TK : Fin k → Module.End ℝ K := fun i => (T i.succ).restrict (hpresK i.succ)
          have hcommK (i j : Fin k) : TK i ∘ₗ TK j = TK j ∘ₗ TK i := by
            ext ⟨x, hx⟩; exact congrArg (fun L : Module.End ℝ V => L x) (hcomm i.succ j.succ)
          obtain ⟨r', ⟨w, hwK⟩, hwne, hw⟩ := ihk hKodd TK hcommK
          have hw0 : w ≠ 0 := fun h => hwne (Subtype.ext h)
          have hex_m : ∃ m, (f ^ m) w = 0 := ⟨d, hwK⟩
          set m := Nat.find hex_m
          have hm0 : (f ^ m) w = 0 := Nat.find_spec hex_m
          have hm_pos : 0 < m := by
            by_contra h0; push Not at h0
            have hm' : m = 0 := by omega
            rw [hm'] at hm0; exact hw0 (by simpa using hm0)
          let v : V := (f ^ (m - 1)) w
          have hv_ne : v ≠ 0 := Nat.find_min hex_m (by omega : m - 1 < m)
          have hfv : f v = 0 := by
            have hm_eq : m - 1 + 1 = m := by omega
            have h1 : f ((f ^ (m - 1)) w) = (f ^ (m - 1 + 1)) w := by rw [pow_succ', mul_apply_eq_comp]
            rw [hm_eq] at h1; exact h1.trans hm0
          refine ⟨Fin.cons r₀ r', v, hv_ne, fun i => Fin.cases ?_ ?_ i⟩
          · exact sub_eq_zero.mp hfv
          · intro j
            have hj : T j.succ w = r' j • w := congrArg Subtype.val (hw j)
            change T j.succ ((f ^ (m - 1)) w) = r' j • (f ^ (m - 1)) w
            rw [show T j.succ ((f ^ (m - 1)) w) = (f ^ (m - 1)) (T j.succ w) from
              (congrArg (fun L : Module.End ℝ V => L w) (hpow_comm j.succ (m - 1))).symm, hj, map_smul]
    intro V _ _ _ hodd T hcomm
    exact haux (Module.finrank ℝ V) rfl hodd T hcomm

/-! ### Section 2: Homogeneous Polynomials, Field-Generic Bézout, UFD & Segre Lift -/

private theorem isHomogeneous_X_pow (K : Type*) [CommSemiring K] {σ : Type*} (i : σ) (k : ℕ) :
    ((X i : MvPolynomial σ K) ^ k).IsHomogeneous k := by
  simpa using (isHomogeneous_X K i).pow k

private theorem isHomogeneous_zero' (K : Type*) [CommSemiring K] {σ : Type*} (n : ℕ) :
    (0 : MvPolynomial σ K).IsHomogeneous n := fun _ h => by simp at h

private theorem isHomogeneous_monomial' {K : Type*} [CommSemiring K] {σ : Type*}
    (d : σ →₀ ℕ) (c : K) (n : ℕ) (h : Finsupp.weight (1 : σ → ℕ) d = n) :
    (monomial d c).IsHomogeneous n := by
  classical
  intro m hm; rw [coeff_monomial] at hm; split_ifs at hm with hdm
  · rwa [← hdm]
  · exact absurd rfl hm

private theorem real_smul_mvPoly_complex {σ : Type*} (r : ℝ) (f : MvPolynomial σ ℂ) :
    r • f = C (r : ℂ) * f := by
  ext m; simp [coeff_C_mul, Complex.real_smul]

private theorem mv_coeff_add {K : Type*} [CommSemiring K] {σ : Type*}
    (p q : MvPolynomial σ K) (d : σ →₀ ℕ) : (p + q).coeff d = p.coeff d + q.coeff d :=
  map_add (MvPolynomial.lcoeff K d) p q

private theorem mv_coeff_sub {K : Type*} [CommRing K] {σ : Type*}
    (p q : MvPolynomial σ K) (d : σ →₀ ℕ) : (p - q).coeff d = p.coeff d - q.coeff d :=
  map_sub (MvPolynomial.lcoeff K d) p q

private theorem mv_coeff_neg {K : Type*} [CommRing K] {σ : Type*}
    (p : MvPolynomial σ K) (d : σ →₀ ℕ) : (-p).coeff d = -p.coeff d :=
  map_neg (MvPolynomial.lcoeff K d) p

private theorem congr_quad_fin {m n : ℕ} (A : Matrix (Fin m) (Fin m) ℝ)
    (S : Matrix (Fin m) (Fin n) ℝ) (y : Fin n → ℝ) :
    y ⬝ᵥ ((Sᵀ * A * S) *ᵥ y) = (S *ᵥ y) ⬝ᵥ (A *ᵥ (S *ᵥ y)) := by
  rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose, Matrix.mulVec_mulVec]

private theorem finrank_homSubmodule_fin2 (K : Type*) [Field K] (d : ℕ) :
    Module.finrank K (homogeneousSubmodule (Fin 2) K d) = d + 1 := by
  let expFn (i : Fin (d + 1)) : Fin 2 →₀ ℕ := Finsupp.single 0 i.val + Finsupp.single 1 (d - i.val)
  have hexp_hom (i : Fin (d + 1)) : (monomial (expFn i) (1 : K)).IsHomogeneous d :=
    isHomogeneous_monomial' (expFn i) (1 : K) d (by
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_two]
      have := i.isLt; simp [expFn]; omega)
  let v : Fin (d + 1) → homogeneousSubmodule (Fin 2) K d := fun i => ⟨monomial (expFn i) 1, hexp_hom i⟩
  have hv_li : LinearIndependent K v := by
    rw [Fintype.linearIndependent_iff]; intro c hc i
    have h := congrArg (fun p : homogeneousSubmodule (Fin 2) K d => p.val.coeff (expFn i)) hc
    simp only [Submodule.coe_sum, Submodule.coe_smul_of_tower, ZeroMemClass.coe_zero, v,
      coeff_sum, coeff_smul, coeff_monomial, AddMonoidAlgebra.coeff_zero, smul_eq_mul,
      mul_ite, mul_one, mul_zero] at h
    rw [Finset.sum_eq_single i] at h
    · simpa using h
    · intro j _ hji
      have hne : expFn j ≠ expFn i := fun heq => hji (Fin.ext (by
        have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) heq; simpa [expFn] using this))
      simp [hne]
    · intro hi; exact absurd (Finset.mem_univ i) hi
  have hv_span : ⊤ ≤ Submodule.span K (Set.range v) := by
    intro p _
    have hp : p = ∑ i : Fin (d + 1), p.val.coeff (expFn i) • v i := by
      apply Subtype.ext; apply MvPolynomial.ext; intro m
      simp only [Submodule.coe_sum, Submodule.coe_smul_of_tower, coeff_sum, coeff_smul,
        v, coeff_monomial, smul_eq_mul, mul_ite, mul_one, mul_zero]
      by_cases hm : m ∈ p.val.support
      · have hdeg : m 0 + m 1 = d := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using
            p.property (mem_support_iff.mp hm)
        let i₀ : Fin (d + 1) := ⟨m 0, by omega⟩
        have heq : expFn i₀ = m := Finsupp.ext fun a => by fin_cases a <;> simp [expFn, i₀]; omega
        rw [Finset.sum_eq_single i₀]
        · simp [heq]
        · intro j _ hji
          have hne : expFn j ≠ m := fun h => hji (Fin.ext (by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) (h.trans heq.symm)
            simpa [expFn] using this))
          simp [hne]
        · intro hi; exact absurd (Finset.mem_univ i₀) hi
      · rw [notMem_support_iff.mp hm]
        refine (Finset.sum_eq_zero fun i _ => ?_).symm
        by_cases h : expFn i = m
        · simp [h, notMem_support_iff.mp hm]
        · simp [h]
    rw [hp]; exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  simpa using Module.finrank_eq_card_basis (Module.Basis.mk hv_li hv_span)

private theorem finrank_homSubmodule_fin3 (K : Type*) [Field K] (n : ℕ) :
    2 * Module.finrank K (homogeneousSubmodule (Fin 3) K n) = (n + 2) * (n + 1) := by
  let idx (m : ℕ) := { p : Fin (m + 1) × Fin (m + 1) // p.1.val + p.2.val ≤ m }
  let expFn (p : idx n) : Fin 3 →₀ ℕ :=
    Finsupp.single 0 p.val.1.val + Finsupp.single 1 p.val.2.val +
      Finsupp.single 2 (n - p.val.1.val - p.val.2.val)
  have hexp_hom (p : idx n) : (monomial (expFn p) (1 : K)).IsHomogeneous n :=
    isHomogeneous_monomial' (expFn p) (1 : K) n (by
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_three]
      have := p.property; simp [expFn]; omega)
  let v : idx n → homogeneousSubmodule (Fin 3) K n := fun p => ⟨monomial (expFn p) 1, hexp_hom p⟩
  have hv_li : LinearIndependent K v := by
    rw [Fintype.linearIndependent_iff]; intro c hc p
    have h := congrArg (fun f : homogeneousSubmodule (Fin 3) K n => f.val.coeff (expFn p)) hc
    simp only [Submodule.coe_sum, Submodule.coe_smul_of_tower, ZeroMemClass.coe_zero, v,
      coeff_sum, coeff_smul, coeff_monomial, AddMonoidAlgebra.coeff_zero, smul_eq_mul,
      mul_ite, mul_one, mul_zero] at h
    rw [Finset.sum_eq_single p] at h
    · simpa using h
    · intro q _ hqp
      have hne : expFn q ≠ expFn p := fun heq => hqp (Subtype.ext (Prod.ext
        (Fin.ext (by have := congrArg (fun f : Fin 3 →₀ ℕ => f 0) heq; simpa [expFn] using this))
        (Fin.ext (by have := congrArg (fun f : Fin 3 →₀ ℕ => f 1) heq; simpa [expFn] using this))))
      simp [hne]
    · intro hp; exact absurd (Finset.mem_univ p) hp
  have hv_span : ⊤ ≤ Submodule.span K (Set.range v) := by
    intro f _
    have hf : f = ∑ p : idx n, f.val.coeff (expFn p) • v p := by
      apply Subtype.ext; apply MvPolynomial.ext; intro m
      simp only [Submodule.coe_sum, Submodule.coe_smul_of_tower, coeff_sum, coeff_smul,
        v, coeff_monomial, smul_eq_mul, mul_ite, mul_one, mul_zero]
      by_cases hm : m ∈ f.val.support
      · have hdeg : m 0 + m 1 + m 2 = n := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using
            f.property (mem_support_iff.mp hm)
        let p₀ : idx n := ⟨(⟨m 0, by omega⟩, ⟨m 1, by omega⟩), by simp; omega⟩
        have heq : expFn p₀ = m := Finsupp.ext fun a => by fin_cases a <;> simp [expFn, p₀]; omega
        rw [Finset.sum_eq_single p₀]
        · simp [heq]
        · intro q _ hqp
          have hne : expFn q ≠ m := fun h => hqp (Subtype.ext (Prod.ext
            (Fin.ext (by have := congrArg (fun g : Fin 3 →₀ ℕ => g 0) (h.trans heq.symm); simpa [expFn] using this))
            (Fin.ext (by have := congrArg (fun g : Fin 3 →₀ ℕ => g 1) (h.trans heq.symm); simpa [expFn] using this))))
          simp [hne]
        · intro hp; exact absurd (Finset.mem_univ p₀) hp
      · rw [notMem_support_iff.mp hm]
        refine (Finset.sum_eq_zero fun p _ => ?_).symm
        by_cases h : expFn p = m
        · simp [h, notMem_support_iff.mp hm]
        · simp [h]
    rw [hf]; exact Submodule.sum_mem _ fun p _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨p, rfl⟩)
  rw [Module.finrank_eq_card_basis (Module.Basis.mk hv_li hv_span)]
  have hcard : ∀ m, 2 * Fintype.card (idx m) = (m + 2) * (m + 1) := by
    intro m; induction m with
    | zero =>
      have : Fintype.card (idx 0) = 1 := by
        rw [Fintype.card_eq_one_iff]
        exact ⟨⟨(0, 0), by simp⟩, fun ⟨⟨a, b⟩, _⟩ => Subtype.ext (Prod.ext (Fin.ext (by have := a.isLt; omega)) (Fin.ext (by have := b.isLt; omega)))⟩
      rw [this]
    | succ m ihm =>
      let e : idx (m + 1) ≃ idx m ⊕ Fin (m + 2) :=
        { toFun := fun p => if h : p.val.1.val + p.val.2.val ≤ m then
            Sum.inl ⟨(⟨p.val.1.val, by omega⟩, ⟨p.val.2.val, by omega⟩), h⟩
            else Sum.inr ⟨p.val.1.val, p.val.1.isLt⟩
          invFun := fun s => match s with
            | Sum.inl q => ⟨(⟨q.val.1.val, by omega⟩, ⟨q.val.2.val, by omega⟩), by have := q.property; simp; omega⟩
            | Sum.inr i => ⟨(i, ⟨m + 1 - i.val, by omega⟩), by simp; omega⟩
          left_inv := fun ⟨⟨a, b⟩, hab⟩ => by
            dsimp only; split_ifs with h
            · rfl
            · apply Subtype.ext; apply Prod.ext; · rfl
              · apply Fin.ext; dsimp at hab h ⊢; omega
          right_inv := fun s => match s with
            | Sum.inl ⟨⟨a, b⟩, hab⟩ => by simp [hab]
            | Sum.inr i => by
              have hnot : ¬ (i.val + (m + 1 - i.val) ≤ m) := by omega
              simp [hnot] }
      rw [Fintype.card_congr e, Fintype.card_sum, Fintype.card_fin]
      linarith
  exact hcard n

private theorem hom_eq_of_eval_one {K : Type*} [Field K] [Infinite K]
    (p q : MvPolynomial (Fin 2) K) (m : ℕ) (hp : p.IsHomogeneous m) (hq : q.IsHomogeneous m)
    (heq : ∀ t : K, MvPolynomial.eval ![t, 1] p = MvPolynomial.eval ![t, 1] q) : p = q := by
  have hscale (f : MvPolynomial (Fin 2) K) (hf : f.IsHomogeneous m) (x y : K) (hy : y ≠ 0) :
      MvPolynomial.eval ![x, y] f = y ^ m * MvPolynomial.eval ![x / y, 1] f := by
    conv_lhs => rw [f.as_sum, map_sum]
    conv_rhs => rw [f.as_sum, map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun d hd => ?_
    have hw : d 0 + d 1 = m := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hf (mem_support_iff.mp hd)
    simp only [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two,
      Matrix.cons_val_zero, Matrix.cons_val_one, one_pow, mul_one, div_pow]
    rw [← hw, pow_add]; field_simp [hy]
  have hX1 : (X 1 : MvPolynomial (Fin 2) K) * (p - q) = 0 := MvPolynomial.funext fun z => by
    simp only [map_mul, map_sub, eval_X, map_zero]
    by_cases hz1 : z 1 = 0
    · simp [hz1]
    · have hz_eq : z = ![z 0, z 1] := by ext i; fin_cases i <;> rfl
      rw [hz_eq, hscale p hp (z 0) (z 1) hz1, hscale q hq (z 0) (z 1) hz1, heq (z 0 / z 1), sub_self, mul_zero]
  exact sub_eq_zero.mp ((mul_eq_zero.mp hX1).resolve_left (X_ne_zero 1))

private theorem hom_div_of_four_distinct_roots
    (F D : MvPolynomial (Fin 2) ℂ) (m : ℕ) (hm : 4 ≤ m)
    (hF : F.IsHomogeneous m) (hD : D.IsHomogeneous 4)
    (a : ℂ) (ha : a ≠ 0) (r : Fin 4 → ℂ) (hr_inj : Function.Injective r)
    (hD_eval : ∀ t : ℂ, MvPolynomial.eval ![t, 1] D = a * ∏ k : Fin 4, (t - r k))
    (hF_roots : ∀ k : Fin 4, MvPolynomial.eval ![r k, 1] F = 0) :
    ∃ Q : MvPolynomial (Fin 2) ℂ, Q.IsHomogeneous (m - 4) ∧ F = D * Q := by
  let dehom : MvPolynomial (Fin 2) ℂ →+* Polynomial ℂ :=
    MvPolynomial.eval₂Hom Polynomial.C ![Polynomial.X, 1]
  have hdehom_eval (p : MvPolynomial (Fin 2) ℂ) (t : ℂ) :
      Polynomial.eval t (dehom p) = MvPolynomial.eval ![t, 1] p := by
    have hcomp : (Polynomial.evalRingHom t).comp dehom = MvPolynomial.eval ![t, 1] :=
      MvPolynomial.ringHom_ext (fun c => by simp [dehom]) (fun i => by fin_cases i <;> simp [dehom])
    exact congrArg (fun f => f p) hcomp
  have hD_eq : dehom D = Polynomial.C a * ∏ k : Fin 4, (Polynomial.X - Polynomial.C (r k)) :=
    Polynomial.funext fun t => by simp [hdehom_eval, hD_eval t, Polynomial.eval_prod]
  have hcop : Pairwise fun i j : Fin 4 =>
      IsCoprime (Polynomial.X - Polynomial.C (r i)) (Polynomial.X - Polynomial.C (r j)) := by
    intro i j hij
    have hne : r j - r i ≠ 0 := sub_ne_zero.mpr fun h => hij (hr_inj h.symm)
    refine ⟨Polynomial.C (r j - r i)⁻¹, -Polynomial.C (r j - r i)⁻¹, ?_⟩
    apply Polynomial.funext; intro t; simp only [Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_sub, Polynomial.eval_neg, Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_one]
    field_simp [hne]; ring
  have hprod_dvd : (∏ k : Fin 4, (Polynomial.X - Polynomial.C (r k))) ∣ dehom F := by
    refine Finset.prod_dvd_of_coprime (fun i _ j _ hij => hcop hij) fun k _ => ?_
    exact Polynomial.dvd_iff_isRoot.mpr (by rw [Polynomial.IsRoot.def, hdehom_eval]; exact hF_roots k)
  obtain ⟨q₀, hq₀⟩ := hprod_dvd
  let q : Polynomial ℂ := Polynomial.C a⁻¹ * q₀
  have hFq : dehom F = dehom D * q := by
    rw [hD_eq, hq₀]; dsimp [q]
    calc (∏ k : Fin 4, (Polynomial.X - Polynomial.C (r k))) * q₀
        = (Polynomial.C a * Polynomial.C a⁻¹) * ((∏ k : Fin 4, (Polynomial.X - Polynomial.C (r k))) * q₀) := by
          rw [← map_mul, mul_inv_cancel₀ ha, map_one, one_mul]
      _ = _ := by ring
  have hdehom_deg (p : MvPolynomial (Fin 2) ℂ) (n : ℕ) (hp : p.IsHomogeneous n) :
      (dehom p).natDegree ≤ n := by
    refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun k hk => ?_
    have hpeq : dehom p = ∑ d ∈ p.support, Polynomial.C (p.coeff d) * Polynomial.X ^ d 0 := by
      conv_lhs => rw [p.as_sum, map_sum]
      refine Finset.sum_congr rfl fun d _ => ?_
      rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
      simp [dehom, map_mul, map_pow]
    rw [hpeq]; change (Polynomial.lcoeff ℂ k) _ = _; rw [map_sum]
    refine Finset.sum_eq_zero fun d hd => ?_
    have hw : d 0 + d 1 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hd)
    change (Polynomial.C (p.coeff d) * Polynomial.X ^ d 0).coeff k = 0
    rw [Polynomial.coeff_C_mul_X_pow, ite_eq_right_iff.mpr (by omega)]
  have hD_deg : (dehom D).natDegree = 4 := by
    rw [hD_eq, Polynomial.natDegree_C_mul ha, Polynomial.natDegree_prod_of_monic _ _ (fun k _ => Polynomial.monic_X_sub_C _)]
    simp
  have hq_deg : q.natDegree ≤ m - 4 := by
    by_cases hq0 : q = 0
    · simp [hq0]
    · have hD0 : dehom D ≠ 0 := by intro h0; rw [h0] at hD_deg; simp at hD_deg
      have h1 := hdehom_deg F m hF
      rw [hFq, Polynomial.natDegree_mul hD0 hq0, hD_deg] at h1; omega
  let Q : MvPolynomial (Fin 2) ℂ :=
    ∑ i ∈ Finset.range (m - 4 + 1), C (q.coeff i) * X 0 ^ i * X 1 ^ (m - 4 - i)
  have hQ_hom : Q.IsHomogeneous (m - 4) := by
    refine IsWeightedHomogeneous.sum _ _ _ fun i hi => ?_
    have hi' : i ≤ m - 4 := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    rw [mul_assoc]
    have h := ((isHomogeneous_X_pow ℂ (0 : Fin 2) i).mul (isHomogeneous_X_pow ℂ (1 : Fin 2) (m - 4 - i))).C_mul (q.coeff i)
    rwa [show i + (m - 4 - i) = m - 4 by omega] at h
  refine ⟨Q, hQ_hom, hom_eq_of_eval_one F (D * Q) m hF (by rw [show m = 4 + (m - 4) by omega]; exact hD.mul hQ_hom) fun t => ?_⟩
  have hQ_eval : MvPolynomial.eval ![t, 1] Q = Polynomial.eval t q := by
    simp only [Q, map_sum, map_mul, map_pow, eval_C, eval_X, Matrix.cons_val_zero,
      Matrix.cons_val_one, one_pow, mul_one]
    rw [Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hq_deg)]
  rw [map_mul, hQ_eval, ← hdehom_eval, ← hdehom_eval, hFq, Polynomial.eval_mul]

private theorem isHomogeneous_of_mul' {K : Type*} [Field K] {σ : Type*}
    {p q : MvPolynomial σ K} {n : ℕ}
    (hp : p ≠ 0) (hq : q ≠ 0) (hmul : (p * q).IsHomogeneous n) :
    ∃ a b : ℕ, a + b = n ∧ p.IsHomogeneous a ∧ q.IsHomogeneous b := by
  classical
  let w : σ → ℕ := 1
  have hps : (p.support.image (Finsupp.weight w)).Nonempty := (support_nonempty.mpr hp).image _
  have hqs : (q.support.image (Finsupp.weight w)).Nonempty := (support_nonempty.mpr hq).image _
  set pmax := (p.support.image (Finsupp.weight w)).max' hps
  set pmin := (p.support.image (Finsupp.weight w)).min' hps
  set qmax := (q.support.image (Finsupp.weight w)).max' hqs
  set qmin := (q.support.image (Finsupp.weight w)).min' hqs
  have hcomp_ne (f : MvPolynomial σ K) (k : ℕ) (hk : k ∈ f.support.image (Finsupp.weight w)) :
      weightedHomogeneousComponent w k f ≠ 0 := by
    obtain ⟨d, hd, hdk⟩ := Finset.mem_image.mp hk; intro hz
    have h0 := congrArg (fun r : MvPolynomial σ K => r.coeff d) hz
    simp only [coeff_weightedHomogeneousComponent, hdk, ↓reduceIte, AddMonoidAlgebra.coeff_zero] at h0
    exact mem_support_iff.mp hd h0
  have hext (a b : ℕ) (ha : a ∈ p.support.image (Finsupp.weight w))
      (hb : b ∈ q.support.image (Finsupp.weight w))
      (hmono : ∀ d₁ d₂, p.coeff d₁ ≠ 0 → q.coeff d₂ ≠ 0 →
        Finsupp.weight w d₁ + Finsupp.weight w d₂ = a + b →
        Finsupp.weight w d₁ = a ∧ Finsupp.weight w d₂ = b) : a + b = n := by
    have hne : weightedHomogeneousComponent w a p * weightedHomogeneousComponent w b q ≠ 0 :=
      mul_ne_zero (hcomp_ne p a ha) (hcomp_ne q b hb)
    obtain ⟨d, hd⟩ : ∃ d, (weightedHomogeneousComponent w a p *
        weightedHomogeneousComponent w b q).coeff d ≠ 0 := by
      by_contra h; push Not at h; exact hne (MvPolynomial.ext _ _ fun d => by simpa using h d)
    have hwd : Finsupp.weight w d = a + b :=
      ((weightedHomogeneousComponent_isWeightedHomogeneous a p).mul
        (weightedHomogeneousComponent_isWeightedHomogeneous b q)) hd
    have hcoeff : (p * q).coeff d =
        (weightedHomogeneousComponent w a p * weightedHomogeneousComponent w b q).coeff d := by
      rw [coeff_mul, coeff_mul]; refine Finset.sum_congr rfl fun x hx => ?_
      have hxsum : Finsupp.weight w x.1 + Finsupp.weight w x.2 = a + b := by
        rw [← map_add, Finset.mem_antidiagonal.mp hx, hwd]
      simp only [coeff_weightedHomogeneousComponent]
      by_cases hp0 : p.coeff x.1 = 0
      · simp [hp0]
      · by_cases hq0 : q.coeff x.2 = 0
        · simp [hq0]
        · obtain ⟨h1, h2⟩ := hmono x.1 x.2 hp0 hq0 hxsum; simp [h1, h2]
    rw [← hwd]; exact hmul (hcoeff.symm ▸ hd)
  have hmax_eq : pmax + qmax = n := hext pmax qmax (Finset.max'_mem _ _) (Finset.max'_mem _ _)
    fun d₁ d₂ h1 h2 hs => by
      have le1 := Finset.le_max' (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr h1))
      have le2 := Finset.le_max' (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr h2))
      exact ⟨by omega, by omega⟩
  have hmin_eq : pmin + qmin = n := hext pmin qmin (Finset.min'_mem _ _) (Finset.min'_mem _ _)
    fun d₁ d₂ h1 h2 hs => by
      have ge1 := Finset.min'_le (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr h1))
      have ge2 := Finset.min'_le (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr h2))
      exact ⟨by omega, by omega⟩
  have hp_le : pmin ≤ pmax := Finset.min'_le _ _ (Finset.max'_mem _ _)
  have hq_le : qmin ≤ qmax := Finset.min'_le _ _ (Finset.max'_mem _ _)
  refine ⟨pmax, qmax, hmax_eq, fun d hd => ?_, fun d hd => ?_⟩
  · have h1 := Finset.min'_le (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr hd))
    have h2 := Finset.le_max' (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr hd))
    change Finsupp.weight w d = pmax; omega
  · have h1 := Finset.min'_le (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr hd))
    have h2 := Finset.le_max' (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem _ (mem_support_iff.mpr hd))
    change Finsupp.weight w d = qmax; omega

private theorem isHomogeneous_unique' {K : Type*} [Field K] {σ : Type*}
    {f : MvPolynomial σ K} {a b : ℕ} (hf : f ≠ 0) (ha : f.IsHomogeneous a) (hb : f.IsHomogeneous b) :
    a = b := by
  obtain ⟨d, hd⟩ : ∃ d, f.coeff d ≠ 0 := by
    by_contra h; push Not at h; exact hf (MvPolynomial.ext _ _ fun d => by simpa using h d)
  exact (ha hd).symm.trans (hb hd)

private theorem isUnit_mvPoly_eq_C {K : Type*} [Field K] {σ : Type*}
    {u : MvPolynomial σ K} (hu : IsUnit u) : ∃ α : K, α ≠ 0 ∧ u = C α := by
  classical
  obtain ⟨v, huv⟩ := hu.exists_right_inv
  have hu0 : u ≠ 0 := fun hz => by simp [hz] at huv
  have hv0 : v ≠ 0 := fun hz => by simp [hz] at huv
  obtain ⟨a, b, hab, hua, _⟩ := isHomogeneous_of_mul' hu0 hv0 (by rw [huv]; exact isWeightedHomogeneous_C _ 1)
  have hC : u = C (u.coeff 0) := by
    refine MvPolynomial.ext _ _ fun d => ?_
    by_cases hd : d = 0
    · subst hd; simp [coeff_C]
    · simp only [coeff_C, Ne.symm hd, ↓reduceIte]; by_contra hnz
      obtain ⟨s, hs⟩ : ∃ s, d s ≠ 0 := by by_contra h; push Not at h; exact hd (Finsupp.ext h)
      have hpos : 0 < Finsupp.weight (1 : σ → ℕ) d := by
        rw [Finsupp.weight_apply, Finsupp.sum]
        exact Finset.sum_pos' (fun _ _ => Nat.zero_le _)
          ⟨s, Finsupp.mem_support_iff.mpr hs, by simp; omega⟩
      have := hua hnz; omega
  exact ⟨u.coeff 0, fun h0 => hu0 (by rw [hC, h0, map_zero]), hC⟩

private theorem isHomogeneous_adjugate' {K : Type*} [Field K] {σ : Type*}
    (m : ℕ) (A : Matrix (Fin 4) (Fin 4) (MvPolynomial σ K))
    (hA : ∀ i j, (A i j).IsHomogeneous m) (i j : Fin 4) :
    (A.adjugate i j).IsHomogeneous (3 * m) := by
  classical
  rw [Matrix.adjugate_apply, Matrix.det_apply]
  refine IsWeightedHomogeneous.sum _ _ _ fun π _ => ?_
  suffices h : (∏ k : Fin 4, A.updateRow j (Pi.single i 1) (π k) k).IsHomogeneous (3 * m) by
    have hsmul : Equiv.Perm.sign π • (∏ k : Fin 4, A.updateRow j (Pi.single i 1) (π k) k) =
        C ((Equiv.Perm.sign π : ℤ) : K) * ∏ k : Fin 4, A.updateRow j (Pi.single i 1) (π k) k := by
      rw [Units.smul_def, zsmul_eq_mul, map_intCast]
    rw [hsmul]; exact h.C_mul ((Equiv.Perm.sign π : ℤ) : K)
  by_cases hπ : π i = j
  · have hprod : ∏ k : Fin 4, A.updateRow j (Pi.single i 1) (π k) k =
        ∏ k ∈ Finset.univ.erase i, A (π k) k := by
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i), hπ, Matrix.updateRow_self,
        Pi.single_eq_same, one_mul]
      refine Finset.prod_congr rfl fun k hk => congrFun (Matrix.updateRow_ne (M := A) (b := Pi.single i 1)
        (fun heq => (Finset.ne_of_mem_erase hk) (π.injective (heq.trans hπ.symm)))) k
    rw [hprod]
    have hgen (s : Finset (Fin 4)) : (∏ k ∈ s, A (π k) k).IsHomogeneous (s.card * m) := by
      induction s using Finset.induction_on with
      | empty => simpa using isHomogeneous_C σ (1 : K)
      | insert a s ha ih =>
        rw [Finset.prod_insert ha, Finset.card_insert_of_notMem ha, add_mul, one_mul, add_comm]
        exact (hA _ _).mul ih
    simpa using hgen (Finset.univ.erase i)
  · rw [Finset.prod_eq_zero (Finset.mem_univ (π.symm j)) (by
      simp only [Equiv.apply_symm_apply, Matrix.updateRow_self]
      exact Pi.single_eq_of_ne (fun heq => hπ (by rw [← heq, Equiv.apply_symm_apply])) _)]
    exact isHomogeneous_zero' K (3 * m)

/-- Field-generic homogeneous binary Bézout theorem (used over both `ℝ` and `ℂ`). -/
private theorem primitive4_bezout_hom {K : Type*} [Field K] [Infinite K]
    (l : Fin 4 → MvPolynomial (Fin 2) K) (d : ℕ)
    (hl_prim : Primitive4 l) (hl_hom : ∀ i, (l i).IsHomogeneous d) :
    ∃ M : ℕ, ∀ Kdeg ≥ M, ∀ p : MvPolynomial (Fin 2) K, p.IsHomogeneous (Kdeg + d) →
      ∃ f : Fin 4 → MvPolynomial (Fin 2) K, (∀ i, (f i).IsHomogeneous Kdeg) ∧ ∑ i, f i * l i = p := by
  classical
  have hnot_van (idx : Fin 2) : ∃ i, MvPolynomial.eval (if idx = 0 then ![0, 1] else ![1, 0]) (l i) ≠ 0 := by
    by_contra h; push Not at h
    have hdvd (i : Fin 4) : (X idx : MvPolynomial (Fin 2) K) ∣ l i := by
      have hsupp : ∀ m ∈ (l i).support, 1 ≤ m idx := by
        intro m hm; by_contra h0; push Not at h0
        have hmi : m idx = 0 := by omega
        have hdeg : m 0 + m 1 = d := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hl_hom i (mem_support_iff.mp hm)
        have hm_eq : m = Finsupp.single (if idx = 0 then (1 : Fin 2) else 0) d := by
          ext a; fin_cases idx <;> fin_cases a <;> simp at hmi ⊢ <;> omega
        have hev := h i
        rw [(l i).as_sum, map_sum, Finset.sum_eq_single m] at hev
        · rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two] at hev
          have h1 : (if idx = 0 then (![0, 1] : Fin 2 → K) else ![1, 0]) 0 ^ m 0 *
              (if idx = 0 then (![0, 1] : Fin 2 → K) else ![1, 0]) 1 ^ m 1 = 1 := by
            fin_cases idx <;> simp [hm_eq]
          rw [h1, mul_one] at hev
          exact mem_support_iff.mp hm hev
        · intro m' hm' hne
          have hdeg' : m' 0 + m' 1 = d := by
            simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hl_hom i (mem_support_iff.mp hm')
          have hm'_pos : m' idx ≠ 0 := fun hz => hne (Finsupp.ext fun a => by
            fin_cases idx <;> fin_cases a <;> simp [hm_eq] at hz ⊢ <;> omega)
          rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
          fin_cases idx
          · change m' 0 ≠ 0 at hm'_pos; simp [zero_pow hm'_pos]
          · change m' 1 ≠ 0 at hm'_pos; simp [zero_pow hm'_pos]
        · intro hm'; exact absurd hm hm'
      refine ⟨∑ m ∈ (l i).support, monomial (m - Finsupp.single idx 1) ((l i).coeff m), ?_⟩
      conv_lhs => rw [(l i).as_sum]
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun m hm => ?_
      rw [X, monomial_mul_monomial, one_mul]
      refine congrArg (fun e => monomial e ((l i).coeff m)) (Finsupp.ext fun a => ?_)
      have h1 := hsupp m hm
      by_cases ha : idx = a
      · subst ha; simp; omega
      · simp [ha]
    obtain ⟨α, _, hα⟩ := isUnit_mvPoly_eq_C (hl_prim (X idx) hdvd)
    have h0 := congrArg (MvPolynomial.eval (0 : Fin 2 → K)) hα
    have h1 := congrArg (MvPolynomial.eval (Pi.single idx (1 : K))) hα
    simp at h0 h1; exact one_ne_zero (h1.trans h0.symm)
  have hl_01 : ∃ i, MvPolynomial.eval ![0, 1] (l i) ≠ 0 := by simpa using hnot_van 0
  have hl_10 : ∃ j, MvPolynomial.eval ![1, 0] (l j) ≠ 0 := by simpa using hnot_van 1
  have hpow_side : ∀ (l' : Fin 4 → MvPolynomial (Fin 2) K),
      Primitive4 l' → (∀ i, (l' i).IsHomogeneous d) → (∃ i, MvPolynomial.eval ![0, 1] (l' i) ≠ 0) →
      ∃ (D : ℕ) (A : Fin 4 → MvPolynomial (Fin 2) K),
        (∀ i, (A i).IsHomogeneous D) ∧ ∑ i, A i * l' i = X 0 ^ (D + d) := by
    intro l' hprim hhom h01
    let dehom : MvPolynomial (Fin 2) K →+* Polynomial K :=
      MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X]
    have hdehom_eval (p : MvPolynomial (Fin 2) K) (t : K) :
        Polynomial.eval t (dehom p) = MvPolynomial.eval ![1, t] p := by
      have hcomp : (Polynomial.evalRingHom t).comp dehom = MvPolynomial.eval ![1, t] :=
        MvPolynomial.ringHom_ext (fun r => by simp [dehom]) (fun i => by fin_cases i <;> simp [dehom])
      exact congrArg (fun f => f p) hcomp
    let hom (n : ℕ) (q : Polynomial K) : MvPolynomial (Fin 2) K :=
      ∑ i ∈ Finset.range (n + 1), C (q.coeff i) * X 0 ^ (n - i) * X 1 ^ i
    have hhom_is (n : ℕ) (q : Polynomial K) : (hom n q).IsHomogeneous n := by
      refine IsWeightedHomogeneous.sum _ _ _ fun i hi => ?_
      have hi' : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
      rw [mul_assoc]
      have h := ((isHomogeneous_X_pow K (0 : Fin 2) (n - i)).mul (isHomogeneous_X_pow K (1 : Fin 2) i)).C_mul (q.coeff i)
      rwa [show (n - i) + i = n by omega] at h
    have hhom_eval (n : ℕ) (q : Polynomial K) (hq : q.natDegree ≤ n) (t : K) :
        MvPolynomial.eval ![1, t] (hom n q) = Polynomial.eval t q := by
      simp only [hom, map_sum, map_mul, map_pow, eval_C, eval_X, Matrix.cons_val_zero,
        Matrix.cons_val_one, one_pow, mul_one]
      rw [Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hq)]
    have hdehom_deg (p : MvPolynomial (Fin 2) K) (n : ℕ) (hp : p.IsHomogeneous n) :
        (dehom p).natDegree ≤ n := by
      refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun k hk => ?_
      have hpeq : dehom p = ∑ m ∈ p.support, Polynomial.C (p.coeff m) * Polynomial.X ^ m 1 := by
        conv_lhs => rw [p.as_sum, map_sum]
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
        simp [dehom, map_mul, map_pow]
      rw [hpeq]; change (Polynomial.lcoeff K k) _ = _; rw [map_sum]
      refine Finset.sum_eq_zero fun m hm => ?_
      have hw : m 0 + m 1 = n := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hm)
      change (Polynomial.C (p.coeff m) * Polynomial.X ^ m 1).coeff k = 0
      rw [Polynomial.coeff_C_mul_X_pow, ite_eq_right_iff.mpr (by omega)]
    have hhom_eq_of_1t (p q : MvPolynomial (Fin 2) K) (n : ℕ) (hp : p.IsHomogeneous n)
        (hq : q.IsHomogeneous n) (heq : ∀ t : K, MvPolynomial.eval ![1, t] p = MvPolynomial.eval ![1, t] q) :
        p = q := by
      let sw : MvPolynomial (Fin 2) K →+* MvPolynomial (Fin 2) K := eval₂Hom C ![X 1, X 0]
      have hsw_inv (f : MvPolynomial (Fin 2) K) : sw (sw f) = f := by
        have hcomp : sw.comp sw = RingHom.id _ :=
          MvPolynomial.ringHom_ext (fun r => by simp [sw]) (fun i => by fin_cases i <;> simp [sw])
        exact congrArg (fun g => g f) hcomp
      have hsw_hom (f : MvPolynomial (Fin 2) K) (hf : f.IsHomogeneous n) : (sw f).IsHomogeneous n := by
        rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
        have hw : m 0 + m 1 = n := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hf (mem_support_iff.mp hm)
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
        simp only [sw, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one]
        rw [← hw]
        exact ((isHomogeneous_X_pow K (1 : Fin 2) (m 0)).mul (isHomogeneous_X_pow K (0 : Fin 2) (m 1))).C_mul (f.coeff m)
      have hsw_ev (f : MvPolynomial (Fin 2) K) (t : K) : MvPolynomial.eval ![t, 1] (sw f) = MvPolynomial.eval ![1, t] f := by
        have hcomp : (MvPolynomial.eval ![t, 1]).comp sw = MvPolynomial.eval ![1, t] :=
          MvPolynomial.ringHom_ext (fun r => by simp [sw]) (fun i => by fin_cases i <;> simp [sw])
        exact congrArg (fun g => g f) hcomp
      have := hom_eq_of_eval_one (sw p) (sw q) n (hsw_hom p hp) (hsw_hom q hq) (fun t => by rw [hsw_ev, hsw_ev, heq t])
      rw [← hsw_inv p, ← hsw_inv q, this]
    let g : Fin 4 → Polynomial K := fun i => dehom (l' i)
    let g01 := EuclideanDomain.gcd (g 0) (g 1)
    let g23 := EuclideanDomain.gcd (g 2) (g 3)
    let gAll := EuclideanDomain.gcd g01 g23
    have hgAll_dvd (i : Fin 4) : gAll ∣ g i := by
      fin_cases i
      · exact (EuclideanDomain.gcd_dvd_left _ _).trans (EuclideanDomain.gcd_dvd_left _ _)
      · exact (EuclideanDomain.gcd_dvd_left _ _).trans (EuclideanDomain.gcd_dvd_right _ _)
      · exact (EuclideanDomain.gcd_dvd_right _ _).trans (EuclideanDomain.gcd_dvd_left _ _)
      · exact (EuclideanDomain.gcd_dvd_right _ _).trans (EuclideanDomain.gcd_dvd_right _ _)
    have hgAll_unit : IsUnit gAll := by
      obtain ⟨i₀, hi₀⟩ := h01
      have hgi0_ne : g i₀ ≠ 0 := fun h0 => hi₀ <| by
        have h1 : l' i₀ = 0 := hhom_eq_of_1t (l' i₀) 0 d (hhom i₀) (isHomogeneous_zero' K d) fun t => by
          rw [← hdehom_eval, show dehom (l' i₀) = g i₀ from rfl, h0]; simp
        simp [h1]
      have hgAll_ne : gAll ≠ 0 := fun h0 => hgi0_ne (zero_dvd_iff.mp (h0 ▸ hgAll_dvd i₀))
      by_cases hdeg0 : gAll.natDegree = 0
      · rw [Polynomial.eq_C_of_natDegree_eq_zero hdeg0]
        refine Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun h0 => hgAll_ne ?_)
        rw [Polynomial.eq_C_of_natDegree_eq_zero hdeg0, h0, map_zero]
      · exfalso
        have hP_dvd (i : Fin 4) : hom gAll.natDegree gAll ∣ l' i := by
          obtain ⟨q, hq⟩ := hgAll_dvd i
          have hq_deg : q.natDegree ≤ d - gAll.natDegree := by
            by_cases hq0 : q = 0
            · simp [hq0]
            · have h1 := hdehom_deg (l' i) d (hhom i)
              rw [show dehom (l' i) = g i from rfl, hq, Polynomial.natDegree_mul hgAll_ne hq0] at h1; omega
          have hle : gAll.natDegree ≤ d := by
            obtain ⟨q₀, hq₀⟩ := hgAll_dvd i₀
            have hq₀0 : q₀ ≠ 0 := fun hz => hgi0_ne (by rw [hq₀, hz, mul_zero])
            have h1 := hdehom_deg (l' i₀) d (hhom i₀)
            rw [show dehom (l' i₀) = g i₀ from rfl, hq₀, Polynomial.natDegree_mul hgAll_ne hq₀0] at h1; omega
          have hmul_hom : (hom gAll.natDegree gAll * hom (d - gAll.natDegree) q).IsHomogeneous d := by
            convert (hhom_is gAll.natDegree gAll).mul (hhom_is (d - gAll.natDegree) q) using 1; omega
          refine ⟨hom (d - gAll.natDegree) q, hhom_eq_of_1t (l' i) _ d (hhom i) hmul_hom
            fun t => by rw [map_mul, hhom_eval _ _ le_rfl, hhom_eval _ _ hq_deg, ← Polynomial.eval_mul, ← hq, hdehom_eval]⟩
        obtain ⟨u, hu⟩ := (hprim _ hP_dvd).exists_right_inv
        have hev := congrArg dehom hu
        rw [map_mul, map_one] at hev
        have hdg : dehom (hom gAll.natDegree gAll) = gAll := Polynomial.funext fun t => by
          rw [hdehom_eval, hhom_eval _ _ le_rfl]
        rw [hdg] at hev
        have hdu0 : dehom u ≠ 0 := fun h0 => by simp [h0] at hev
        have := congrArg Polynomial.natDegree hev
        rw [Polynomial.natDegree_mul hgAll_ne hdu0, Polynomial.natDegree_one] at this; omega
    obtain ⟨u, hu⟩ := hgAll_unit.exists_right_inv
    let a0 := u * EuclideanDomain.gcdA g01 g23 * EuclideanDomain.gcdA (g 0) (g 1)
    let a1 := u * EuclideanDomain.gcdA g01 g23 * EuclideanDomain.gcdB (g 0) (g 1)
    let a2 := u * EuclideanDomain.gcdB g01 g23 * EuclideanDomain.gcdA (g 2) (g 3)
    let a3 := u * EuclideanDomain.gcdB g01 g23 * EuclideanDomain.gcdB (g 2) (g 3)
    let a : Fin 4 → Polynomial K := ![a0, a1, a2, a3]
    have hbez : ∑ i : Fin 4, a i * g i = 1 := by
      rw [Fin.sum_univ_four]
      have h01' : g01 = g 0 * EuclideanDomain.gcdA (g 0) (g 1) + g 1 * EuclideanDomain.gcdB (g 0) (g 1) :=
        EuclideanDomain.gcd_eq_gcd_ab (g 0) (g 1)
      have h23' : g23 = g 2 * EuclideanDomain.gcdA (g 2) (g 3) + g 3 * EuclideanDomain.gcdB (g 2) (g 3) :=
        EuclideanDomain.gcd_eq_gcd_ab (g 2) (g 3)
      have hall' : gAll = g01 * EuclideanDomain.gcdA g01 g23 + g23 * EuclideanDomain.gcdB g01 g23 :=
        EuclideanDomain.gcd_eq_gcd_ab g01 g23
      dsimp [a, a0, a1, a2, a3]
      calc _ = u * (EuclideanDomain.gcdA g01 g23 * (g 0 * EuclideanDomain.gcdA (g 0) (g 1) + g 1 * EuclideanDomain.gcdB (g 0) (g 1)) +
              EuclideanDomain.gcdB g01 g23 * (g 2 * EuclideanDomain.gcdA (g 2) (g 3) + g 3 * EuclideanDomain.gcdB (g 2) (g 3))) := by ring
        _ = u * (g01 * EuclideanDomain.gcdA g01 g23 + g23 * EuclideanDomain.gcdB g01 g23) := by rw [← h01', ← h23']; ring
        _ = gAll * u := by rw [← hall']; ring
        _ = 1 := hu
    let D := (Finset.univ.sup fun i : Fin 4 => (a i).natDegree)
    refine ⟨D, fun i => hom D (a i), fun i => hhom_is D (a i), ?_⟩
    refine hhom_eq_of_1t _ _ (D + d)
      (IsWeightedHomogeneous.sum _ _ _ fun i _ => (hhom_is D (a i)).mul (hhom i))
      (by simpa using (isHomogeneous_X K (0 : Fin 2)).pow (D + d)) fun t => ?_
    simp only [map_sum, map_mul, map_pow, eval_X, Matrix.cons_val_zero, one_pow]
    have hev (i : Fin 4) : MvPolynomial.eval ![1, t] (hom D (a i)) * MvPolynomial.eval ![1, t] (l' i) =
        Polynomial.eval t (a i * g i) := by
      rw [hhom_eval D (a i) (Finset.le_sup (f := fun j : Fin 4 => (a j).natDegree) (Finset.mem_univ i)),
        ← hdehom_eval, Polynomial.eval_mul]
    simp_rw [hev]
    change ∑ i : Fin 4, Polynomial.evalRingHom t (a i * g i) = 1
    rw [← map_sum, hbez, map_one]
  obtain ⟨D, A, hA_hom, hA_sum⟩ := hpow_side l hl_prim hl_hom hl_01
  let sw : MvPolynomial (Fin 2) K →+* MvPolynomial (Fin 2) K := eval₂Hom C ![X 1, X 0]
  have hsw_inv (f : MvPolynomial (Fin 2) K) : sw (sw f) = f := by
    have hcomp : sw.comp sw = RingHom.id _ :=
      MvPolynomial.ringHom_ext (fun r => by simp [sw]) (fun i => by fin_cases i <;> simp [sw])
    exact congrArg (fun g => g f) hcomp
  have hsw_hom (n : ℕ) (f : MvPolynomial (Fin 2) K) (hf : f.IsHomogeneous n) : (sw f).IsHomogeneous n := by
    rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hf (mem_support_iff.mp hm)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
    simp only [sw, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [← hw]
    exact ((isHomogeneous_X_pow K (1 : Fin 2) (m 0)).mul (isHomogeneous_X_pow K (0 : Fin 2) (m 1))).C_mul (f.coeff m)
  have hsw_prim : Primitive4 (fun i => sw (l i)) := fun p hp => by
    have h1 : IsUnit (sw p) := hl_prim (sw p) fun i =>
      let ⟨q, hq⟩ := hp i; ⟨sw q, by rw [← map_mul, ← hq, hsw_inv]⟩
    obtain ⟨u, hu⟩ := h1.exists_right_inv
    exact isUnit_iff_exists_inv.mpr ⟨sw u, by rw [← hsw_inv p, ← map_mul, hu, map_one]⟩
  have hsw_01 : ∃ i, MvPolynomial.eval ![0, 1] (sw (l i)) ≠ 0 := by
    obtain ⟨j, hj⟩ := hl_10; refine ⟨j, ?_⟩
    have hcomp : (MvPolynomial.eval ![0, 1]).comp sw = MvPolynomial.eval ![1, 0] :=
      MvPolynomial.ringHom_ext (fun r => by simp [sw]) (fun i => by fin_cases i <;> simp [sw])
    rwa [show MvPolynomial.eval ![0, 1] (sw (l j)) = MvPolynomial.eval ![1, 0] (l j) from
      congrArg (fun g => g (l j)) hcomp]
  obtain ⟨E, B', hB'_hom, hB'_sum⟩ := hpow_side (fun i => sw (l i)) hsw_prim (fun i => hsw_hom d (l i) (hl_hom i)) hsw_01
  let B : Fin 4 → MvPolynomial (Fin 2) K := fun i => sw (B' i)
  have hB_hom (i : Fin 4) : (B i).IsHomogeneous E := hsw_hom E (B' i) (hB'_hom i)
  have hB_sum : ∑ i, B i * l i = X 1 ^ (E + d) := by
    have h := congrArg sw hB'_sum
    rw [map_sum, map_pow] at h; simp only [map_mul, hsw_inv] at h; simpa [B, sw] using h
  refine ⟨D + E + d, fun Kdeg hK p hp => ?_⟩
  have hmon (m : Fin 2 →₀ ℕ) (hm : m 0 + m 1 = Kdeg + d) (c : K) :
      ∃ f : Fin 4 → MvPolynomial (Fin 2) K, (∀ i, (f i).IsHomogeneous Kdeg) ∧ ∑ i, f i * l i = monomial m c := by
    have hmeq : monomial m c = C c * X 0 ^ m 0 * X 1 ^ m 1 := by
      rw [monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two, mul_assoc]
    by_cases h0 : D + d ≤ m 0
    · refine ⟨fun i => C c * X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1 * A i, fun i => ?_, ?_⟩
      · dsimp only
        rw [show C c * X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1 * A i =
            C c * ((X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1) * A i) by ring]
        have hdeg : (m 0 - (D + d)) + m 1 + D = Kdeg := by omega
        rw [← hdeg]
        exact (((isHomogeneous_X_pow K (0 : Fin 2) _).mul (isHomogeneous_X_pow K (1 : Fin 2) _)).mul (hA_hom i)).C_mul c
      · calc ∑ i, C c * X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1 * A i * l i
            = C c * X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1 * ∑ i, A i * l i := by
              rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring
          _ = C c * (X 0 ^ (m 0 - (D + d)) * X 0 ^ (D + d)) * X 1 ^ m 1 := by rw [hA_sum]; ring
          _ = monomial m c := by rw [← pow_add, show m 0 - (D + d) + (D + d) = m 0 by omega, ← hmeq]
    · have h1 : E + d ≤ m 1 := by omega
      refine ⟨fun i => C c * X 0 ^ m 0 * X 1 ^ (m 1 - (E + d)) * B i, fun i => ?_, ?_⟩
      · dsimp only
        rw [show C c * X 0 ^ m 0 * X 1 ^ (m 1 - (E + d)) * B i =
            C c * ((X 0 ^ m 0 * X 1 ^ (m 1 - (E + d))) * B i) by ring]
        have hdeg : m 0 + (m 1 - (E + d)) + E = Kdeg := by omega
        rw [← hdeg]
        exact (((isHomogeneous_X_pow K (0 : Fin 2) _).mul (isHomogeneous_X_pow K (1 : Fin 2) _)).mul (hB_hom i)).C_mul c
      · calc ∑ i, C c * X 0 ^ m 0 * X 1 ^ (m 1 - (E + d)) * B i * l i
            = C c * X 0 ^ m 0 * X 1 ^ (m 1 - (E + d)) * ∑ i, B i * l i := by
              rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring
          _ = C c * X 0 ^ m 0 * (X 1 ^ (m 1 - (E + d)) * X 1 ^ (E + d)) := by rw [hB_sum]; ring
          _ = monomial m c := by rw [← pow_add, show m 1 - (E + d) + (E + d) = m 1 by omega, ← hmeq]
  have hmem : ∀ s : Finset (Fin 2 →₀ ℕ), (∀ m ∈ s, m 0 + m 1 = Kdeg + d) →
      ∃ f : Fin 4 → MvPolynomial (Fin 2) K, (∀ i, (f i).IsHomogeneous Kdeg) ∧
        ∑ i, f i * l i = ∑ m ∈ s, monomial m (p.coeff m) := by
    intro s; induction s using Finset.induction_on with
    | empty => intro _; exact ⟨0, fun _ => isHomogeneous_zero' K Kdeg, by simp⟩
    | insert m s hms ih =>
      intro hs
      obtain ⟨f₁, hf₁, hsum₁⟩ := hmon m (hs m (Finset.mem_insert_self _ _)) (p.coeff m)
      obtain ⟨f₂, hf₂, hsum₂⟩ := ih fun m' hm' => hs m' (Finset.mem_insert_of_mem hm')
      refine ⟨fun i => f₁ i + f₂ i, fun i => (hf₁ i).add (hf₂ i), ?_⟩
      rw [Finset.sum_insert hms, ← hsum₁, ← hsum₂, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => by ring
  obtain ⟨f, hf, hsum⟩ := hmem p.support fun m hm => by
    simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hm)
  exact ⟨f, hf, hsum.trans p.as_sum.symm⟩

private theorem adjugate_rankOne_minor_c {R : Type*} [CommRing R]
    (A : Matrix (Fin 4) (Fin 4) R) (hdet : A.det = 0) (i₀ j₀ i j : Fin 4) :
    A.adjugate i₀ j₀ * A.adjugate i j = A.adjugate i j₀ * A.adjugate i₀ j := by
  let r : Fin 4 → R := fun a => A.adjugate a j₀
  have hr : A *ᵥ r = 0 := by
    ext m; simpa [r, Matrix.mul_apply, Matrix.mulVec, dotProduct, hdet] using
      congrFun (congrFun A.mul_adjugate m) j₀
  let B := A.updateRow j (Pi.single i₀ 1)
  have hB : B *ᵥ r = Pi.single j (r i₀) := by
    ext a; by_cases ha : a = j
    · subst a; simp [B, Matrix.mulVec, dotProduct, Pi.single_apply]
    · simpa [B, Matrix.mulVec, Matrix.updateRow_ne ha, Pi.single_apply, ha] using congrFun hr a
  have hc (a : Fin 4) : B.adjugate a j = A.adjugate a j := by
    rw [Matrix.adjugate_apply, Matrix.adjugate_apply]; congr 1
    ext u v; by_cases hu : u = j <;> simp [B, hu]
  have he := congrFun (congrArg (B.adjugate *ᵥ ·) hB) i
  rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec] at he
  simpa [r, Matrix.mulVec, dotProduct, hc, B, ← Matrix.adjugate_apply, mul_comm, Pi.single_apply] using he.symm

private def gcd4' {R : Type*} [CommRing R] [GCDMonoid R] (v : Fin 4 → R) : R :=
  gcd (gcd (v 0) (v 1)) (gcd (v 2) (v 3))

private theorem gcd4'_dvd {R : Type*} [CommRing R] [GCDMonoid R] (v : Fin 4 → R) (i : Fin 4) :
    gcd4' v ∣ v i := by
  fin_cases i
  · exact (gcd_dvd_left _ _).trans (gcd_dvd_left _ _)
  · exact (gcd_dvd_left _ _).trans (gcd_dvd_right _ _)
  · exact (gcd_dvd_right _ _).trans (gcd_dvd_left _ _)
  · exact (gcd_dvd_right _ _).trans (gcd_dvd_right _ _)

private theorem dvd_gcd4' {R : Type*} [CommRing R] [GCDMonoid R] {v : Fin 4 → R} {p : R}
    (h : ∀ i : Fin 4, p ∣ v i) : p ∣ gcd4' v :=
  dvd_gcd (dvd_gcd (h 0) (h 1)) (dvd_gcd (h 2) (h 3))

private theorem gcd4'_mul_left {R : Type*} [CommRing R] [IsDomain R] [GCDMonoid R] (a : R) (v : Fin 4 → R) :
    Associated (gcd4' (fun i => a * v i)) (a * gcd4' v) := by
  have hass {x x' y y' : R} (hx : Associated x x') (hy : Associated y y') : Associated (gcd x y) (gcd x' y') :=
    associated_of_dvd_dvd (dvd_gcd ((gcd_dvd_left x y).trans hx.dvd) ((gcd_dvd_right x y).trans hy.dvd))
      (dvd_gcd ((gcd_dvd_left x' y').trans hx.symm.dvd) ((gcd_dvd_right x' y').trans hy.symm.dvd))
  exact (hass (gcd_mul_left' a (v 0) (v 1)) (gcd_mul_left' a (v 2) (v 3))).trans (gcd_mul_left' a _ _)

private theorem factor_rankOne_adjugate_ufd' {R : Type*} [CommRing R] [IsDomain R] [GCDMonoid R]
    (A : Matrix (Fin 4) (Fin 4) R) (hdet : A.det = 0) (hadj : A.adjugate ≠ 0) :
    ∃ (c : R) (k l : Fin 4 → R), c ≠ 0 ∧ Primitive4 k ∧ Primitive4 l ∧
      (∀ i j, A.adjugate i j = c * k i * l j) ∧ l ᵥ* A = 0 := by
  obtain ⟨i₀, j₀, h0⟩ : ∃ i₀ j₀, A.adjugate i₀ j₀ ≠ 0 := by
    by_contra h; push Not at h; exact hadj (Matrix.ext h)
  set dk := gcd4' (fun i => A.adjugate i j₀); set dl := gcd4' (fun j => A.adjugate i₀ j)
  have hdk0 : dk ≠ 0 := fun hz => h0 (zero_dvd_iff.mp (hz ▸ gcd4'_dvd (fun i => A.adjugate i j₀) i₀))
  have hdl0 : dl ≠ 0 := fun hz => h0 (zero_dvd_iff.mp (hz ▸ gcd4'_dvd (fun j => A.adjugate i₀ j) j₀))
  choose k hk using fun i => gcd4'_dvd (fun a => A.adjugate a j₀) i
  choose l hl using fun j => gcd4'_dvd (fun b => A.adjugate i₀ b) j
  have hk_prim : Primitive4 k := fun p hp => by
    obtain ⟨q, hq⟩ : p * dk ∣ dk := dvd_gcd4' fun i => let ⟨q, hq⟩ := hp i; ⟨q, by rw [hk i, hq]; ring⟩
    exact isUnit_iff_exists_inv.mpr ⟨q, mul_right_cancel₀ hdk0 (by linear_combination -hq)⟩
  have hl_prim : Primitive4 l := fun p hp => by
    obtain ⟨q, hq⟩ : p * dl ∣ dl := dvd_gcd4' fun j => let ⟨q, hq⟩ := hp j; ⟨q, by rw [hl j, hq]; ring⟩
    exact isUnit_iff_exists_inv.mpr ⟨q, mul_right_cancel₀ hdl0 (by linear_combination -hq)⟩
  have hki0 : k i₀ ≠ 0 := fun hz => h0 (by rw [hk i₀, hz, mul_zero])
  have hrel (i j : Fin 4) : k i₀ * A.adjugate i j = dl * k i * l j := by
    apply mul_left_cancel₀ hdk0
    have hm := adjugate_rankOne_minor_c A hdet i₀ j₀ i j
    rw [hk i₀, hk i, hl j] at hm; linear_combination hm
  have hdvd_dl_k (i : Fin 4) : k i₀ ∣ dl * k i := by
    obtain ⟨u, hu⟩ := hl_prim (gcd4' l) (gcd4'_dvd l)
    exact (dvd_gcd4' fun j => ⟨A.adjugate i j, (hrel i j).symm⟩).trans
      ((gcd4'_mul_left (dl * k i) l).trans ⟨u⁻¹, by rw [← hu, mul_assoc, Units.mul_inv, mul_one]⟩).dvd
  have hdvd_dl : k i₀ ∣ dl := by
    obtain ⟨u, hu⟩ := hk_prim (gcd4' k) (gcd4'_dvd k)
    exact (dvd_gcd4' hdvd_dl_k).trans
      ((gcd4'_mul_left dl k).trans ⟨u⁻¹, by rw [← hu, mul_assoc, Units.mul_inv, mul_one]⟩).dvd
  obtain ⟨c, hc⟩ := hdvd_dl
  have hfac (i j : Fin 4) : A.adjugate i j = c * k i * l j := by
    apply mul_left_cancel₀ hki0; rw [hrel i j, hc]; ring
  have hc0 : c ≠ 0 := fun hz => h0 (by rw [hfac i₀ j₀, hz]; simp)
  have hlA : l ᵥ* A = 0 := by
    funext n; apply mul_left_cancel₀ (mul_ne_zero hc0 hki0)
    have hn := congrFun (congrFun A.adjugate_mul i₀) n; rw [hdet, zero_smul] at hn
    simpa [Matrix.mul_apply, Matrix.vecMul, dotProduct, hfac, Finset.mul_sum,
      mul_left_comm, mul_comm, mul_assoc] using hn
  exact ⟨c, k, l, hc0, hk_prim, hl_prim, hfac, hlA⟩

private theorem real_hom_even_degree_of_no_real_root (h : MvPolynomial (Fin 2) ℝ) (r : ℕ)
    (hh : h.IsHomogeneous r) (hnz : ∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) → MvPolynomial.eval ![s, t] h ≠ 0) :
    r % 2 = 0 := by
  by_contra hodd
  have hodd' : r % 2 = 1 := by omega
  let P : Polynomial ℝ := MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X] h
  have hP_eval (u : ℝ) : Polynomial.eval u P = MvPolynomial.eval ![1, u] h := by
    have hcomp : (Polynomial.evalRingHom u).comp (MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X]) =
        MvPolynomial.eval ![1, u] :=
      MvPolynomial.ringHom_ext (fun r => by simp) (fun i => by fin_cases i <;> simp)
    exact congrArg (fun f => f h) hcomp
  have hP_coeff (m : ℕ) : P.coeff m = ∑ d ∈ h.support, if d 1 = m then h.coeff d else 0 := by
    have hP_eq : P = ∑ d ∈ h.support, Polynomial.C (h.coeff d) * Polynomial.X ^ d 1 := by
      conv_lhs => rw [show P = MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X] h from rfl, h.as_sum, map_sum]
      refine Finset.sum_congr rfl fun d _ => ?_
      rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
      simp [map_mul, map_pow]
    rw [hP_eq]; change (Polynomial.lcoeff ℝ m) _ = _; rw [map_sum]
    refine Finset.sum_congr rfl fun d _ => by
      change (Polynomial.C (h.coeff d) * Polynomial.X ^ d 1).coeff m = _
      rw [Polynomial.coeff_C_mul_X_pow]; by_cases h' : d 1 = m <;> [simp [h']; simp [h', Ne.symm h']]
  have hP_top : P.coeff r ≠ 0 := by
    rw [hP_coeff r]
    have heq : (∑ d ∈ h.support, if d 1 = r then h.coeff d else 0) = MvPolynomial.eval ![0, 1] h := by
      conv_rhs => rw [h.as_sum, map_sum]
      refine Finset.sum_congr rfl fun d hd => ?_
      have hw : d 0 + d 1 = r := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hh (mem_support_iff.mp hd)
      rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
      by_cases h1 : d 1 = r
      · simp [h1, show d 0 = 0 by omega]
      · simp [h1, zero_pow (show d 0 ≠ 0 by omega)]
    rw [heq]; exact hnz 0 1 (Or.inr one_ne_zero)
  have hP_deg : P.natDegree = r := le_antisymm
    (Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun m hm => by
      rw [hP_coeff m]; refine Finset.sum_eq_zero fun d hd => ?_
      have hw : d 0 + d 1 = r := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hh (mem_support_iff.mp hd)
      simp [show d 1 ≠ m by omega])
    (Polynomial.le_natDegree_of_ne_zero hP_top)
  obtain ⟨u, hu⟩ := IsRealClosed.exists_isRoot_of_odd_natDegree (f := P) (by rw [hP_deg]; exact Nat.odd_iff.mpr hodd')
  exact hnz 1 u (Or.inl one_ne_zero) (by rw [← hP_eval u]; exact hu)

private theorem det_poly_coeff_one_eq_zero_of_adj_zero
    (A B : Matrix (Fin 4) (Fin 4) ℂ) (hadj : A.adjugate = 0) :
    ((A.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • B.map (Polynomial.C : ℂ →+* Polynomial ℂ)).det).coeff 1 = 0 := by
  let M : Matrix (Fin 4) (Fin 4) (Polynomial ℂ) :=
    A.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • B.map (Polynomial.C : ℂ →+* Polynomial ℂ)
  have hstep : (M.det).coeff 1 = ∑ i : Fin 4, ∑ j : Fin 4, A.adjugate j i * B i j := by
    rw [Matrix.det_apply]
    have hcoeff_sum : (∑ x : Equiv.Perm (Fin 4), Equiv.Perm.sign x • ∏ i : Fin 4, M (x i) i).coeff 1 =
        ∑ x : Equiv.Perm (Fin 4), ((Equiv.Perm.sign x : ℤ) • ∏ i : Fin 4, M (x i) i).coeff 1 := by
      simp [Units.smul_def]
    rw [hcoeff_sum]
    have hprod_c1 (π : Equiv.Perm (Fin 4)) :
        (∏ k : Fin 4, M (π k) k).coeff 1 =
          ∑ k : Fin 4, B (π k) k * ∏ j ∈ Finset.univ.erase k, A (π j) j := by
      have hlin (s : Finset (Fin 4)) :
          (∏ k ∈ s, M (π k) k).coeff 0 = ∏ k ∈ s, A (π k) k ∧
          (∏ k ∈ s, M (π k) k).coeff 1 = ∑ k ∈ s, B (π k) k * ∏ j ∈ s.erase k, A (π j) j := by
        induction s using Finset.induction_on with
        | empty => simp [Polynomial.coeff_one]
        | insert a s has ih =>
          rw [Finset.prod_insert has]
          have ha0 : (M (π a) a).coeff 0 = A (π a) a := by simp [M]
          have ha1 : (M (π a) a).coeff 1 = B (π a) a := by simp [M]
          constructor
          · rw [Polynomial.mul_coeff_zero, ha0, ih.1, Finset.prod_insert has]
          · rw [Polynomial.coeff_mul, show Finset.antidiagonal 1 = {(0, 1), (1, 0)} by decide,
              Finset.sum_pair (by decide : ((0 : ℕ), (1 : ℕ)) ≠ (1, 0)),
              ha0, ha1, ih.1, ih.2, Finset.sum_insert has, Finset.erase_insert has,
              Finset.mul_sum, add_comm]
            congr 1; refine Finset.sum_congr rfl fun k hk => ?_
            have hka : k ≠ a := fun h => has (h ▸ hk)
            rw [Finset.erase_insert_of_ne hka.symm, Finset.prod_insert (fun h => has (Finset.mem_of_mem_erase h))]; ring
      exact (hlin Finset.univ).2
    have hsum1 : ∑ π : Equiv.Perm (Fin 4), ((Equiv.Perm.sign π : ℤ) • ∏ k : Fin 4, M (π k) k).coeff 1 =
        ∑ k : Fin 4, ∑ i : Fin 4, B i k *
          ∑ π : Equiv.Perm (Fin 4), if π k = i then (Equiv.Perm.sign π : ℂ) * ∏ j ∈ Finset.univ.erase k, A (π j) j else 0 := by
      have hzcoeff (n : ℤ) (p : Polynomial ℂ) : (n • p).coeff 1 = (n : ℂ) * p.coeff 1 := by simp [zsmul_eq_mul]
      simp_rw [hzcoeff, hprod_c1, Finset.mul_sum]
      rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun k _ => ?_
      have hsplit : ∑ π : Equiv.Perm (Fin 4), (Equiv.Perm.sign π : ℂ) * (B (π k) k * ∏ j ∈ Finset.univ.erase k, A (π j) j) =
          ∑ π : Equiv.Perm (Fin 4), ∑ i : Fin 4,
            if π k = i then B i k * ((Equiv.Perm.sign π : ℂ) * ∏ j ∈ Finset.univ.erase k, A (π j) j) else 0 :=
        Finset.sum_congr rfl fun π _ => by rw [Finset.sum_ite_eq]; simp; ring
      rw [hsplit, Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun π _ => by split_ifs <;> simp
    have hadj_sum (i k : Fin 4) :
        A.adjugate k i = ∑ π : Equiv.Perm (Fin 4), if π k = i then (Equiv.Perm.sign π : ℂ) * ∏ j ∈ Finset.univ.erase k, A (π j) j else 0 := by
      rw [Matrix.adjugate_apply, Matrix.det_apply]
      refine Finset.sum_congr rfl fun π _ => ?_
      by_cases hπ : π k = i
      · rw [ite_eq_left_iff.mpr (fun h => absurd hπ h), Units.smul_def, zsmul_eq_mul]; congr 1
        rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ k), hπ, Matrix.updateRow_self, Pi.single_eq_same, one_mul]
        exact Finset.prod_congr rfl fun j hj => congrFun (Matrix.updateRow_ne
          (fun heq => Finset.ne_of_mem_erase hj (π.injective (heq.trans hπ.symm)))) j
      · rw [ite_eq_right_iff.mpr (fun h => absurd h hπ)]
        have h0 : ∏ j : Fin 4, A.updateRow i (Pi.single k 1) (π j) j = 0 :=
          Finset.prod_eq_zero (Finset.mem_univ (π.symm i)) (by
            simp only [Equiv.apply_symm_apply, Matrix.updateRow_self]
            exact Pi.single_eq_of_ne (fun heq => hπ (by rw [← heq, Equiv.apply_symm_apply])) _)
        rw [h0, smul_zero]
    rw [hsum1, Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => by rw [hadj_sum i k, mul_comm]
  rw [hstep, hadj]; simp

private theorem veronese_ker_eq_ideal (f : MvPolynomial (Fin 3) ℂ) :
    eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℂ) f = 0 ↔
      (X 0 * X 2 - X 1 ^ 2 : MvPolynomial (Fin 3) ℂ) ∣ f := by
  let φ : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℂ)
  have hφQ : φ (X 0 * X 2 - X 1 ^ 2) = 0 := by
    simp only [φ, map_sub, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring
  constructor
  · intro hf0
    have hred : ∀ (k : ℕ) (g : MvPolynomial (Fin 3) ℂ), (∀ m ∈ g.support, m 1 ≤ k) →
        ∃ q r : MvPolynomial (Fin 3) ℂ,
          g = (X 0 * X 2 - X 1 ^ 2) * q + r ∧ ∀ m ∈ r.support, m 1 ≤ 1 := by
      intro k; induction k using Nat.strong_induction_on with
      | ind k ih =>
        intro g hg
        by_cases hk : k ≤ 1
        · exact ⟨0, g, by simp, fun m hm => (hg m hm).trans hk⟩
        · let g_lo := ∑ m ∈ g.support.filter (fun m => m 1 < 2), monomial m (g.coeff m)
          let g_hi := ∑ m ∈ g.support.filter (fun m => ¬ m 1 < 2),
            monomial (m - Finsupp.single 1 2) (g.coeff m)
          have hg_eq : g = g_lo + X 1 ^ 2 * g_hi := by
            conv_lhs => rw [g.as_sum, ← Finset.sum_filter_add_sum_filter_not g.support (fun m => m 1 < 2)]
            congr 1; rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun m hm => ?_
            have hm2 : 2 ≤ m 1 := by have := (Finset.mem_filter.mp hm).2; omega
            have hX1 : (X 1 : MvPolynomial (Fin 3) ℂ) ^ 2 = monomial (Finsupp.single 1 2) 1 := by
              rw [X, monomial_pow, one_pow]; simp
            rw [hX1, monomial_mul_monomial, one_mul]
            exact congrArg (fun e => monomial e (g.coeff m)) (Finsupp.ext fun a => by
              fin_cases a <;> simp [Finsupp.add_apply, Finsupp.tsub_apply]; omega)
          let g' := g_lo + X 0 * X 2 * g_hi
          have hg'_deg : ∀ m ∈ g'.support, m 1 ≤ k - 1 := by
            intro m hm
            rcases Finset.mem_union.mp (support_add hm) with h1 | h2
            · obtain ⟨m₀, hm₀, hmm₀⟩ := Finset.mem_biUnion.mp (support_sum h1)
              have : m = m₀ := Finset.mem_singleton.mp (support_monomial_subset hmm₀)
              subst this; have := (Finset.mem_filter.mp hm₀).2; omega
            · rw [Finset.mul_sum] at h2
              obtain ⟨m₀, hm₀, hmm₀⟩ := Finset.mem_biUnion.mp (support_sum h2)
              have hX02 : (X 0 * X 2 : MvPolynomial (Fin 3) ℂ) * monomial (m₀ - Finsupp.single 1 2) (g.coeff m₀) =
                  monomial (Finsupp.single 0 1 + Finsupp.single 2 1 + (m₀ - Finsupp.single 1 2)) (g.coeff m₀) := by
                rw [X, X, monomial_mul_monomial, one_mul, monomial_mul_monomial, one_mul]
              rw [hX02] at hmm₀
              have : m = Finsupp.single 0 1 + Finsupp.single 2 1 + (m₀ - Finsupp.single 1 2) :=
                Finset.mem_singleton.mp (support_monomial_subset hmm₀)
              rw [this]; simp only [Finsupp.add_apply, Finsupp.single_apply, Finsupp.tsub_apply]
              have := hg m₀ (Finset.mem_filter.mp hm₀).1
              have := (Finset.mem_filter.mp hm₀).2; norm_num; omega
          obtain ⟨q', r, hqr, hr⟩ := ih (k - 1) (by omega) g' hg'_deg
          refine ⟨q' - g_hi, r, ?_, hr⟩
          have : g = g' - (X 0 * X 2 - X 1 ^ 2) * g_hi := by rw [hg_eq]; dsimp [g']; ring
          rw [this, hqr]; ring
    obtain ⟨q, r, hqr, hr⟩ := hred (f.support.sup (fun m => m 1)) f (fun m hm => Finset.le_sup (f := fun m : Fin 3 →₀ ℕ => m 1) hm)
    have hφr : φ r = 0 := by
      have h := congrArg φ hqr; rw [hf0, map_add, map_mul, hφQ, zero_mul, zero_add] at h; exact h.symm
    have hr0 : r = 0 := by
      apply MvPolynomial.ext; intro m; rw [AddMonoidAlgebra.coeff_zero]; by_contra hnz
      have hm_supp : m ∈ r.support := mem_support_iff.mpr hnz
      have hm1 : m 1 ≤ 1 := hr m hm_supp
      let e (d : Fin 3 →₀ ℕ) : Fin 2 →₀ ℕ :=
        Finsupp.single 0 (2 * d 0 + d 1) + Finsupp.single 1 (d 1 + 2 * d 2)
      have hφ_mon (d : Fin 3 →₀ ℕ) (c : ℂ) : φ (monomial d c) = monomial (e d) c := by
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
        simp only [φ, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        have hXp (i : Fin 2) (k : ℕ) : (X i : MvPolynomial (Fin 2) ℂ) ^ k = monomial (Finsupp.single i k) 1 := by
          rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
        rw [← pow_mul, ← pow_mul, mul_pow, hXp, hXp, hXp, hXp,
          monomial_mul_monomial, monomial_mul_monomial, monomial_mul_monomial, C_mul_monomial]
        have heq : Finsupp.single (0 : Fin 2) (2 * d 0) + (Finsupp.single 0 (d 1) + Finsupp.single 1 (d 1)) +
            Finsupp.single 1 (2 * d 2) = e d := Finsupp.ext fun a => by fin_cases a <;> simp [e]
        rw [heq]; simp
      have hc := congrArg (fun p : MvPolynomial (Fin 2) ℂ => p.coeff (e m)) hφr
      rw [r.as_sum, map_sum, coeff_sum, AddMonoidAlgebra.coeff_zero] at hc
      have hsum : ∑ d ∈ r.support, (φ (monomial d (r.coeff d))).coeff (e m) = r.coeff m := by
        rw [Finset.sum_eq_single m]
        · rw [hφ_mon, coeff_monomial]; simp
        · intro d hd hdm
          rw [hφ_mon, coeff_monomial, ite_eq_right_iff.mpr]
          intro heq; exfalso; apply hdm
          have hd1 : d 1 ≤ 1 := hr d hd
          have h0 : 2 * d 0 + d 1 = 2 * m 0 + m 1 := by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) heq; simpa [e] using this
          have h2 : d 1 + 2 * d 2 = m 1 + 2 * m 2 := by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 1) heq; simpa [e] using this
          exact Finsupp.ext fun a => by fin_cases a <;> dsimp <;> omega
        · intro hm'; exact absurd hm_supp hm'
      rw [hsum] at hc; exact hnz hc
    rw [hr0, add_zero] at hqr; exact ⟨q, hqr⟩
  · rintro ⟨q, rfl⟩; rw [map_mul, hφQ, zero_mul]

private theorem veronese_surj (m : ℕ) (p : MvPolynomial (Fin 2) ℝ) (hp : p.IsHomogeneous (2 * m)) :
    ∃ f : MvPolynomial (Fin 3) ℝ, f.IsHomogeneous m ∧
      eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℝ) f = p := by
  let liftExp (d : Fin 2 →₀ ℕ) : Fin 3 →₀ ℕ :=
    Finsupp.single 0 (d 0 / 2) + Finsupp.single 1 (d 0 % 2) + Finsupp.single 2 (d 1 / 2)
  refine ⟨∑ d ∈ p.support, monomial (liftExp d) (p.coeff d), ?_, ?_⟩
  · refine IsWeightedHomogeneous.sum _ _ _ fun d hd => isHomogeneous_monomial' (liftExp d) (p.coeff d) m (by
      have hdeg : d 0 + d 1 = 2 * m := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hd)
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_three]
      simp [liftExp]; omega)
  · rw [map_sum]; conv_rhs => rw [p.as_sum]
    refine Finset.sum_congr rfl fun d hd => ?_
    have hdeg : d 0 + d 1 = 2 * m := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hd)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
      Fin.prod_univ_three, monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
      Fin.prod_univ_two]
    simp only [liftExp, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Finsupp.add_apply, Finsupp.single_apply, Fin.reduceEq, ↓reduceIte, add_zero, zero_add]
    have h0 : 2 * (d 0 / 2) + d 0 % 2 = d 0 := by omega
    have h1 : d 0 % 2 + 2 * (d 1 / 2) = d 1 := by omega
    rw [← pow_mul, ← pow_mul, mul_pow]
    calc (C (p.coeff d) : MvPolynomial (Fin 2) ℝ) *
          (X 0 ^ (2 * (d 0 / 2)) * (X 0 ^ (d 0 % 2) * X 1 ^ (d 0 % 2)) * X 1 ^ (2 * (d 1 / 2)))
        = C (p.coeff d) * ((X 0 ^ (2 * (d 0 / 2)) * X 0 ^ (d 0 % 2)) * (X 1 ^ (d 0 % 2) * X 1 ^ (2 * (d 1 / 2)))) := by ring
      _ = C (p.coeff d) * (X 0 ^ d 0 * X 1 ^ d 1) := by rw [← pow_add, ← pow_add, h0, h1]

private theorem veronese_pts_complex (x : Fin 3 → ℂ) (hx : x 0 * x 2 - x 1 ^ 2 = 0) :
    ∃ z : Fin 2 → ℂ, z 0 ^ 2 = x 0 ∧ z 0 * z 1 = x 1 ∧ z 1 ^ 2 = x 2 := by
  by_cases h0 : x 0 = 0
  · have h1 : x 1 = 0 := sq_eq_zero_iff.mp (by linear_combination -hx + x 2 * h0)
    obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (x 2) (by norm_num : 0 < 2)
    exact ⟨![0, w], by simp [h0], by simp [h1], hw⟩
  · obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (x 0) (by norm_num : 0 < 2)
    have hw0 : w ≠ 0 := fun h => h0 (by rw [← hw, h, zero_pow (by norm_num)])
    refine ⟨![w, x 1 / w], hw, by simp [mul_div_cancel₀ _ hw0], ?_⟩
    change (x 1 / w) ^ 2 = x 2
    rw [div_pow, hw, show x 1 ^ 2 = x 0 * x 2 by linear_combination -hx]
    exact mul_div_cancel_left₀ (x 2) h0

/-- Any rank-3 plane conic `u = E *ᵥ ψ` inside `{u₀ u₃ = u₁ u₂}` factors over `ℝ[s, t]` as
`segreParam(a₀, a₁, b₀, b₁)` with linear homogeneous forms `a₀, a₁, b₀, b₁`. -/
private theorem segre_factor_of_plane_conic
    (E : Matrix (Fin 4) (Fin 3) ℝ) (hE_inj : ∀ x : Fin 3 → ℝ, E *ᵥ x = 0 → x = 0)
    (ψ : Fin 3 → MvPolynomial (Fin 2) ℝ) (hψ_hom : ∀ r, (ψ r).IsHomogeneous 2)
    (hψ_li : ∀ c : Fin 3 → ℝ, ∑ r : Fin 3, C (c r) * ψ r = 0 → c = 0)
    (hQ : (∑ r : Fin 3, C (E 0 r) * ψ r) * (∑ r : Fin 3, C (E 3 r) * ψ r) =
      (∑ r : Fin 3, C (E 1 r) * ψ r) * (∑ r : Fin 3, C (E 2 r) * ψ r)) :
    ∃ a₀ a₁ b₀ b₁ : MvPolynomial (Fin 2) ℝ,
      a₀.IsHomogeneous 1 ∧ a₁.IsHomogeneous 1 ∧ b₀.IsHomogeneous 1 ∧ b₁.IsHomogeneous 1 ∧
      (∑ r : Fin 3, C (E 0 r) * ψ r = a₀ * b₀) ∧
      (∑ r : Fin 3, C (E 1 r) * ψ r = a₀ * b₁) ∧
      (∑ r : Fin 3, C (E 2 r) * ψ r = a₁ * b₀) ∧
      (∑ r : Fin 3, C (E 3 r) * ψ r = a₁ * b₁) := by
  classical
  let _ : GCDMonoid (MvPolynomial (Fin 2) ℝ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 2) ℝ)
  let u : Fin 4 → MvPolynomial (Fin 2) ℝ := fun m => ∑ r : Fin 3, C (E m r) * ψ r
  have hu_hom (m : Fin 4) : (u m).IsHomogeneous 2 :=
    IsWeightedHomogeneous.sum _ _ _ fun r _ => (hψ_hom r).C_mul _
  -- At most one linear relation can hold among the 4 rows of E (since rank E = 3)
  have hno_two_rel : ∀ (c d : Fin 4 → ℝ),
      (∑ m : Fin 4, C (c m) * u m = 0) → (∑ m : Fin 4, C (d m) * u m = 0) →
      ¬ LinearIndependent ℝ ![c, d] := by
    intro c d hc hd hli
    have hker (v : Fin 4 → ℝ) (hv : ∑ m : Fin 4, C (v m) * u m = 0) : Eᵀ *ᵥ v = 0 := by
      have h0 : ∑ r : Fin 3, C ((Eᵀ *ᵥ v) r) * ψ r = 0 := by
        rw [← hv]
        simp only [u, Matrix.mulVec, dotProduct, Matrix.transpose_apply, Finset.mul_sum,
          map_sum, map_mul, Finset.sum_mul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun m _ => by ring
      exact hψ_li _ h0
    have hE_rk : E.rank = 3 := by
      have h := E.mulVecLin.finrank_range_add_finrank_ker
      change E.rank + _ = _ at h
      have hk : LinearMap.ker E.mulVecLin = ⊥ := eq_bot_iff.mpr fun x hx => hE_inj x hx
      rw [hk, finrank_bot, add_zero, Module.finrank_pi, Fintype.card_fin] at h; exact h
    have hEt_rk : Eᵀ.rank = 3 := by rw [Matrix.rank_transpose]; exact hE_rk
    have hEt_ker : Module.finrank ℝ (LinearMap.ker Eᵀ.mulVecLin) = 1 := by
      have h := Eᵀ.mulVecLin.finrank_range_add_finrank_ker
      change Eᵀ.rank + _ = _ at h
      rw [hEt_rk, Module.finrank_pi, Fintype.card_fin] at h; omega
    have hli' : LinearIndependent ℝ (![⟨c, hker c hc⟩, ⟨d, hker d hd⟩] : Fin 2 → LinearMap.ker Eᵀ.mulVecLin) := by
      rw [Fintype.linearIndependent_iff] at hli ⊢
      intro g hg; apply hli g
      simpa [Fin.sum_univ_two] using congrArg Subtype.val hg
    have hcard := hli'.fintype_card_le_finrank
    simp [hEt_ker] at hcard
  have hu_ne (m : Fin 4) : u m ≠ 0 := by
    intro hm0
    have hpair : ∃ m' : Fin 4, m' ≠ m ∧ u m' = 0 := by
      have hQ' : u 0 * u 3 = u 1 * u 2 := hQ
      fin_cases m
      · change u 0 = 0 at hm0; rw [hm0, zero_mul] at hQ'
        rcases mul_eq_zero.mp hQ'.symm with h1 | h2
        · exact ⟨1, by decide, h1⟩
        · exact ⟨2, by decide, h2⟩
      · change u 1 = 0 at hm0; rw [hm0, zero_mul] at hQ'
        rcases mul_eq_zero.mp hQ' with h0 | h3
        · exact ⟨0, by decide, h0⟩
        · exact ⟨3, by decide, h3⟩
      · change u 2 = 0 at hm0; rw [hm0, mul_zero] at hQ'
        rcases mul_eq_zero.mp hQ' with h0 | h3
        · exact ⟨0, by decide, h0⟩
        · exact ⟨3, by decide, h3⟩
      · change u 3 = 0 at hm0; rw [hm0, mul_zero] at hQ'
        rcases mul_eq_zero.mp hQ'.symm with h1 | h2
        · exact ⟨1, by decide, h1⟩
        · exact ⟨2, by decide, h2⟩
    obtain ⟨m', hm'ne, hm'0⟩ := hpair
    refine hno_two_rel (Pi.single m 1) (Pi.single m' 1) ?_ ?_ ?_
    · rw [Finset.sum_eq_single m]
      · simp [hm0]
      · intro j _ hjm; simp [hjm]
      · intro hm'; exact absurd (Finset.mem_univ m) hm'
    · rw [Finset.sum_eq_single m']
      · simp [hm'0]
      · intro j _ hjm; simp [hjm]
      · intro hm'; exact absurd (Finset.mem_univ m') hm'
    · rw [Fintype.linearIndependent_iff]; intro g hg i
      have h1 := congrFun hg m; have h2 := congrFun hg m'
      simp [Fin.sum_univ_two, hm'ne, hm'ne.symm] at h1 h2
      fin_cases i <;> assumption
  set g := gcd (u 0) (u 1)
  have hg0 : g ≠ 0 := fun hz => hu_ne 0 (zero_dvd_iff.mp (hz ▸ gcd_dvd_left (u 0) (u 1)))
  obtain ⟨b₀, hb₀⟩ := gcd_dvd_left (u 0) (u 1)
  obtain ⟨b₁, hb₁⟩ := gcd_dvd_right (u 0) (u 1)
  have hb₀_ne : b₀ ≠ 0 := fun h => hu_ne 0 (by rw [hb₀, h, mul_zero])
  have hb₁_ne : b₁ ≠ 0 := fun h => hu_ne 1 (by rw [hb₁, h, mul_zero])
  obtain ⟨dg, db₀, hdg0, hg_hom, hb₀_hom⟩ := isHomogeneous_of_mul' hg0 hb₀_ne (by rw [← hb₀]; exact hu_hom 0)
  obtain ⟨dg', db₁, hdg1, hg_hom', hb₁_hom⟩ := isHomogeneous_of_mul' hg0 hb₁_ne (by rw [← hb₁]; exact hu_hom 1)
  have hdg_eq : dg = dg' := isHomogeneous_unique' hg0 hg_hom hg_hom'
  have hdb_eq : db₀ = db₁ := by omega
  have hcop : ∀ p, p ∣ b₀ → p ∣ b₁ → IsUnit p := fun p hp0 hp1 => by
    obtain ⟨q, hq⟩ : p * g ∣ g := dvd_gcd (let ⟨r, hr⟩ := hp0; ⟨r, by rw [hb₀, hr]; ring⟩)
      (let ⟨r, hr⟩ := hp1; ⟨r, by rw [hb₁, hr]; ring⟩)
    exact isUnit_iff_exists_inv.mpr ⟨q, mul_right_cancel₀ hg0 (by linear_combination -hq)⟩
  have hrel_b : b₀ * u 3 = b₁ * u 2 := mul_left_cancel₀ hg0 (by
    calc g * (b₀ * u 3) = (g * b₀) * u 3 := by ring
      _ = u 0 * u 3 := by rw [← hb₀]
      _ = u 1 * u 2 := hQ
      _ = g * (b₁ * u 2) := by rw [hb₁]; ring)
  have hb₀_dvd_u2 : b₀ ∣ u 2 := by
    have hdvd : b₀ ∣ b₁ * u 2 := ⟨u 3, hrel_b.symm⟩
    have hgcd_u : IsUnit (gcd b₀ b₁) := hcop _ (gcd_dvd_left _ _) (gcd_dvd_right _ _)
    obtain ⟨w, hw⟩ := hgcd_u.exists_right_inv
    have h1 : b₀ ∣ gcd (b₀ * u 2) (b₁ * u 2) := dvd_gcd (dvd_mul_right b₀ (u 2)) hdvd
    have h2 : Associated (gcd (b₀ * u 2) (b₁ * u 2)) (gcd b₀ b₁ * u 2) := by
      rw [mul_comm b₀, mul_comm b₁, mul_comm (gcd b₀ b₁)]
      exact gcd_mul_left' (u 2) b₀ b₁
    have h3 : b₀ ∣ gcd b₀ b₁ * u 2 := h1.trans h2.dvd
    obtain ⟨q, hq⟩ := h3
    refine ⟨w * q, ?_⟩
    calc u 2 = (gcd b₀ b₁ * w) * u 2 := by rw [hw, one_mul]
      _ = w * (gcd b₀ b₁ * u 2) := by ring
      _ = b₀ * (w * q) := by rw [hq]; ring
  obtain ⟨a₁, ha₁⟩ := hb₀_dvd_u2
  have ha₁_u3 : u 3 = a₁ * b₁ := mul_left_cancel₀ hb₀_ne (by rw [hrel_b, ha₁]; ring)
  have ha₁_ne : a₁ ≠ 0 := fun h => hu_ne 2 (by rw [ha₁, h, mul_zero])
  obtain ⟨db₀', da₁, hda₁, hb₀_hom', ha₁_hom⟩ := isHomogeneous_of_mul' hb₀_ne ha₁_ne (by rw [← ha₁]; exact hu_hom 2)
  have hdb₀_eq : db₀ = db₀' := isHomogeneous_unique' hb₀_ne hb₀_hom hb₀_hom'
  have hconst_of_hom0 : ∀ p : MvPolynomial (Fin 2) ℝ, p.IsHomogeneous 0 → p = C (p.coeff 0) := fun p hp => by
    ext m; by_cases hm : m = 0
    · subst hm; simp [coeff_C]
    · simp only [coeff_C, Ne.symm hm, ↓reduceIte]; by_contra hnz
      have hdeg : m 0 + m 1 = 0 := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp hnz
      exact hm (Finsupp.ext fun i => by fin_cases i <;> simp <;> omega)
  have hdg_ne0 : dg ≠ 0 := by
    intro h0
    have hda0 : da₁ = 0 := by omega
    have hga : g = C (g.coeff 0) := hconst_of_hom0 g (h0 ▸ hg_hom)
    have haa : a₁ = C (a₁.coeff 0) := hconst_of_hom0 a₁ (hda0 ▸ ha₁_hom)
    set r0 := g.coeff 0; set r1 := a₁.coeff 0
    have hr0 : r0 ≠ 0 := fun h => hg0 (by rw [hga, h, map_zero])
    refine hno_two_rel ![r1, 0, -r0, 0] ![0, r1, 0, -r0] ?_ ?_ ?_
    · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, map_zero, zero_mul, add_zero]
      rw [hb₀, ha₁]; change C r1 * (g * b₀) + C (-r0) * (b₀ * a₁) = 0
      rw [hga, haa]; simp [map_neg]; ring
    · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, map_zero, zero_mul, add_zero, zero_add]
      rw [hb₁, ha₁_u3]; change C r1 * (g * b₁) + C (-r0) * (a₁ * b₁) = 0
      rw [hga, haa]; simp [map_neg]; ring
    · rw [Fintype.linearIndependent_iff]; intro f hf i
      have h2 := congrFun hf 2; have h3 := congrFun hf 3
      simp only [Fin.sum_univ_two, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
        Matrix.head_cons, Matrix.tail_cons, mul_zero, add_zero, zero_add, Pi.zero_apply] at h2 h3
      fin_cases i
      · exact (mul_eq_zero.mp (show f 0 * r0 = 0 by linarith)).resolve_right hr0
      · exact (mul_eq_zero.mp (show f 1 * r0 = 0 by linarith)).resolve_right hr0
  have hdg_ne2 : dg ≠ 2 := by
    intro h2
    have hdb0 : db₀ = 0 := by omega
    have hdb1 : db₁ = 0 := by omega
    have hb0C : b₀ = C (b₀.coeff 0) := hconst_of_hom0 b₀ (hdb0 ▸ hb₀_hom)
    have hb1C : b₁ = C (b₁.coeff 0) := hconst_of_hom0 b₁ (hdb1 ▸ hb₁_hom)
    set r0 := b₀.coeff 0; set r1 := b₁.coeff 0
    have hr0 : r0 ≠ 0 := fun h => hb₀_ne (by rw [hb0C, h, map_zero])
    refine hno_two_rel ![r1, -r0, 0, 0] ![0, 0, r1, -r0] ?_ ?_ ?_
    · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, map_zero, zero_mul, add_zero]
      have heq : C r1 * u 0 + C (-r0) * u 1 = C r1 * (g * b₀) + C (-r0) * (g * b₁) :=
        congrArg₂ (fun x y => C r1 * x + C (-r0) * y) hb₀ hb₁
      rw [heq, hb0C, hb1C]; simp [map_neg]; ring
    · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, map_zero, zero_mul, zero_add]
      rw [ha₁, ha₁_u3, hb0C, hb1C]; simp [map_neg]; ring
    · rw [Fintype.linearIndependent_iff]; intro f hf i
      have h1 := congrFun hf 1; have h3 := congrFun hf 3
      simp only [Fin.sum_univ_two, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_three,
        Matrix.head_cons, Matrix.tail_cons, mul_zero, add_zero, zero_add, Pi.zero_apply] at h1 h3
      fin_cases i
      · exact (mul_eq_zero.mp (show f 0 * r0 = 0 by linarith)).resolve_right hr0
      · exact (mul_eq_zero.mp (show f 1 * r0 = 0 by linarith)).resolve_right hr0
  have hdg1' : dg = 1 := by omega
  have hdb01 : db₀ = 1 := by omega
  have hdb11 : db₁ = 1 := by omega
  have hda11 : da₁ = 1 := by omega
  exact ⟨g, a₁, b₀, b₁, hdg1' ▸ hg_hom, hda11 ▸ ha₁_hom, hdb01 ▸ hb₀_hom, hdb11 ▸ hb₁_hom,
    hb₀, hb₁, by change u 2 = a₁ * b₀; rw [ha₁, mul_comm], ha₁_u3⟩

/-! ### Section 3: Complex Line `L_+ = {X₀ - i X₁ = 0}` Parametrization, Cokernel & Real Lifting -/

private def psiPlus : Fin 3 → MvPolynomial (Fin 2) ℂ :=
  ![C Complex.I * X 0, X 0, X 1]

private theorem psiPlus_phi_zero :
    eval₂Hom C psiPlus (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 3) ℂ) = 0 := by
  rw [map_add, map_pow, map_pow, eval₂Hom_X', eval₂Hom_X']
  simp only [psiPlus, Matrix.cons_val_zero, Matrix.cons_val_one, mul_pow,
    ← map_pow, Complex.I_sq, map_neg, map_one]; ring

private theorem psiPlus_isHomogeneous (r : Fin 3) : (psiPlus r).IsHomogeneous 1 := by
  fin_cases r
  · exact (isHomogeneous_X ℂ 0).C_mul Complex.I
  · exact isHomogeneous_X ℂ 0
  · exact isHomogeneous_X ℂ 1

private theorem psiPlus_ker_eq_ideal (f : MvPolynomial (Fin 3) ℂ) :
    eval₂Hom C psiPlus f = 0 ↔ (X 0 - C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) ∣ f := by
  let L : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ :=
    eval₂Hom C ![X 0 + C Complex.I * X 1, X 1, X 2]
  let Linv : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ :=
    eval₂Hom C ![X 0 - C Complex.I * X 1, X 1, X 2]
  have hLinvL : Linv.comp L = RingHom.id _ :=
    MvPolynomial.ringHom_ext (fun z => by simp [L, Linv]) fun i => by fin_cases i <;> simp [L, Linv]
  have hcomp : (eval₂Hom C (![0, X 0, X 1] : Fin 3 → MvPolynomial (Fin 2) ℂ)).comp L = eval₂Hom C psiPlus :=
    MvPolynomial.ringHom_ext (fun z => by simp [L, psiPlus]) fun i => by fin_cases i <;> simp [L, psiPlus]
  have hL_gen : L (X 0 - C Complex.I * X 1) = X 0 := by simp [L]
  constructor
  · intro hf0
    have h0 : eval₂Hom C (![0, X 0, X 1] : Fin 3 → MvPolynomial (Fin 2) ℂ) (L f) = 0 := by
      have := congrArg (fun g => g f) hcomp
      exact this.trans hf0
    have hsupp : ∀ m ∈ (L f).support, 1 ≤ m 0 := by
      intro m hm; by_contra hlt; push Not at hlt
      have hm0 : m 0 = 0 := by omega
      let e2 : Fin 2 →₀ ℕ := Finsupp.single 0 (m 1) + Finsupp.single 1 (m 2)
      have hc := congrArg (fun p : MvPolynomial (Fin 2) ℂ => p.coeff e2) h0
      rw [(L f).as_sum, map_sum, coeff_sum, AddMonoidAlgebra.coeff_zero] at hc
      have hXp (i : Fin 2) (k : ℕ) : (X i : MvPolynomial (Fin 2) ℂ) ^ k = monomial (Finsupp.single i k) 1 := by
        rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
      have hsum : ∑ d ∈ (L f).support,
          (eval₂Hom C (![0, X 0, X 1] : Fin 3 → MvPolynomial (Fin 2) ℂ) (monomial d ((L f).coeff d))).coeff e2 =
          (L f).coeff m := by
        rw [Finset.sum_eq_single m]
        · rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
          simp only [map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, hm0, pow_zero, one_mul]
          rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial]; simp [e2]
        · intro d hd hdm
          rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
          by_cases hd0 : d 0 = 0
          · simp only [map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, hd0, pow_zero, one_mul]
            rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial, ite_eq_right_iff.mpr]
            intro heq; exfalso; apply hdm; ext a; fin_cases a
            · exact hd0.trans hm0.symm
            · have := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simpa [e2] using this
            · have := congrArg (fun g : Fin 2 →₀ ℕ => g 1) heq; simpa [e2] using this
          · simp [zero_pow hd0]
        · intro hm'; exact absurd hm hm'
      rw [hsum] at hc; exact mem_support_iff.mp hm hc
    let q : MvPolynomial (Fin 3) ℂ := ∑ m ∈ (L f).support, monomial (m - Finsupp.single 0 1) ((L f).coeff m)
    have hLf : L f = X 0 * q := by
      conv_lhs => rw [(L f).as_sum]
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun m hm => ?_
      rw [X, monomial_mul_monomial, one_mul]
      refine congrArg (fun e => monomial e ((L f).coeff m)) (Finsupp.ext fun a => ?_)
      have h1 := hsupp m hm
      match a with
      | 0 => simp; omega
      | 1 => simp
      | 2 => simp
    have hback := congrArg Linv hLf
    have hLinvLf : Linv (L f) = f := congrArg (fun g => g f) hLinvL
    rw [hLinvLf, map_mul] at hback
    exact ⟨Linv q, by simpa [Linv] using hback⟩
  · rintro ⟨q, rfl⟩
    rw [map_mul]; have hgen : eval₂Hom C psiPlus (X 0 - C Complex.I * X 1) = 0 := by simp [psiPlus]
    rw [hgen, zero_mul]

/-- `π_+ : ℝ[X₀, X₁, X₂]_m → { h ∈ ℂ[u, v]_m | Im(h(0, 1)) = 0 }` is surjective. -/
private theorem psiPlus_surj_real (m : ℕ) (h : MvPolynomial (Fin 2) ℂ) (hh : h.IsHomogeneous m)
    (hreal : (MvPolynomial.eval ![0, 1] h).im = 0) :
    ∃ u : MvPolynomial (Fin 3) ℝ, u.IsHomogeneous m ∧
      eval₂Hom C psiPlus (u.map Complex.ofRealHom) = h := by
  classical
  have hmon (d : Fin 2 →₀ ℕ) (hd : d 0 + d 1 = m) (c : ℂ) (hc : d 0 = 0 → c.im = 0) :
      ∃ u : MvPolynomial (Fin 3) ℝ, u.IsHomogeneous m ∧
        eval₂Hom C psiPlus (u.map Complex.ofRealHom) = monomial d c := by
    have hmeq : monomial d c = C c * X 0 ^ d 0 * X 1 ^ d 1 := by
      rw [monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two, mul_assoc]
    by_cases hd0 : d 0 = 0
    · refine ⟨C c.re * X 2 ^ m, (isHomogeneous_X_pow ℝ (2 : Fin 3) m).C_mul _, ?_⟩
      rw [hmeq, hd0, show d 1 = m by omega, pow_zero, mul_one]
      have hcre : (c.re : ℂ) = c := Complex.ext rfl (by simp [hc hd0])
      simp [psiPlus, hcre]
    · refine ⟨(C c.im * X 0 + C c.re * X 1) * X 1 ^ (d 0 - 1) * X 2 ^ d 1, ?_, ?_⟩
      · have hlin : (C c.im * (X 0 : MvPolynomial (Fin 3) ℝ) + C c.re * X 1).IsHomogeneous 1 :=
          ((isHomogeneous_X ℝ 0).C_mul _).add ((isHomogeneous_X ℝ 1).C_mul _)
        have h := (hlin.mul (isHomogeneous_X_pow ℝ (1 : Fin 3) (d 0 - 1))).mul (isHomogeneous_X_pow ℝ (2 : Fin 3) (d 1))
        rwa [show 1 + (d 0 - 1) + d 1 = m by omega] at h
      · rw [hmeq]
        simp only [map_mul, map_add, map_pow, map_C, map_X, eval₂Hom_C, eval₂Hom_X', psiPlus,
          Complex.ofRealHom_eq_coe, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
        have hc_eq : (C (c.im : ℂ) : MvPolynomial (Fin 2) ℂ) * (C Complex.I * X 0) + C (c.re : ℂ) * X 0 = C c * X 0 := by
          have : (c.re : ℂ) + (c.im : ℂ) * Complex.I = c := Complex.re_add_im c
          calc (C (c.im : ℂ) : MvPolynomial (Fin 2) ℂ) * (C Complex.I * X 0) + C (c.re : ℂ) * X 0
              = (C (c.re : ℂ) + C (c.im : ℂ) * C Complex.I) * X 0 := by ring
            _ = C ((c.re : ℂ) + (c.im : ℂ) * Complex.I) * X 0 := by rw [← map_mul, ← map_add]
            _ = C c * X 0 := by rw [this]
        rw [hc_eq]
        calc (C c : MvPolynomial (Fin 2) ℂ) * X 0 * X 0 ^ (d 0 - 1) * X 1 ^ d 1
            = C c * (X 0 * X 0 ^ (d 0 - 1)) * X 1 ^ d 1 := by ring
          _ = C c * X 0 ^ d 0 * X 1 ^ d 1 := by rw [← pow_succ', show d 0 - 1 + 1 = d 0 by omega]
  have h01_eq : MvPolynomial.eval ![0, 1] h = h.coeff (Finsupp.single 1 m) := by
    conv_lhs => rw [h.as_sum, map_sum]
    by_cases hm : Finsupp.single (1 : Fin 2) m ∈ h.support
    · rw [Finset.sum_eq_single (Finsupp.single 1 m)]
      · rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]; simp
      · intro d hd hne
        have hdeg : d 0 + d 1 = m := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hh (mem_support_iff.mp hd)
        have hd0 : d 0 ≠ 0 := fun hz => hne (Finsupp.ext fun a => by
          match a with | 0 => simp [hz] | 1 => simp; omega)
        rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]; simp [zero_pow hd0]
      · intro h'; exact absurd hm h'
    · rw [notMem_support_iff.mp hm]
      refine Finset.sum_eq_zero fun d hd => ?_
      have hdeg : d 0 + d 1 = m := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hh (mem_support_iff.mp hd)
      have hd0 : d 0 ≠ 0 := fun hz => hm (by
        convert hd using 1; ext a; match a with | 0 => simp [hz] | 1 => simp; omega)
      rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]; simp [zero_pow hd0]
  have hmem : ∀ s : Finset (Fin 2 →₀ ℕ), (∀ d ∈ s, d 0 + d 1 = m ∧ (d 0 = 0 → (h.coeff d).im = 0)) →
      ∃ u : MvPolynomial (Fin 3) ℝ, u.IsHomogeneous m ∧
        eval₂Hom C psiPlus (u.map Complex.ofRealHom) = ∑ d ∈ s, monomial d (h.coeff d) := by
    intro s; induction s using Finset.induction_on with
    | empty => intro _; exact ⟨0, isHomogeneous_zero' ℝ m, by simp⟩
    | insert d s hds ih =>
      intro hs
      obtain ⟨hd1, hd2⟩ := hs d (Finset.mem_insert_self _ _)
      obtain ⟨u₁, hu₁, heq₁⟩ := hmon d hd1 (h.coeff d) hd2
      obtain ⟨u₂, hu₂, heq₂⟩ := ih fun d' hd' => hs d' (Finset.mem_insert_of_mem hd')
      refine ⟨u₁ + u₂, hu₁.add hu₂, ?_⟩
      rw [map_add, map_add, heq₁, heq₂, Finset.sum_insert hds]
  obtain ⟨u, hu, heq⟩ := hmem h.support fun d hd => by
    have hdeg : d 0 + d 1 = m := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hh (mem_support_iff.mp hd)
    refine ⟨hdeg, fun hd0 => ?_⟩
    have hdeq : d = Finsupp.single 1 m := Finsupp.ext fun a => by
      match a with | 0 => simp [hd0] | 1 => simp; omega
    rw [hdeq, ← h01_eq]; exact hreal
  exact ⟨u, hu, heq.trans h.as_sum.symm⟩

/-- For a real `4 × 4` matrix `M₂` with `det M₂ = 0` and `adj M₂ ≠ 0`, `ker (M₂ᵀ)` over `ℂ` is
1-dimensional and spanned by a nonzero real vector `l_p`. -/
private theorem rankThree_left_ker_unique (M₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : M₂.det = 0) (hadj : M₂.adjugate ≠ 0) :
    ∃ l_p : Fin 4 → ℝ, l_p ≠ 0 ∧ l_p ᵥ* M₂ = 0 ∧
      (∀ v : Fin 4 → ℝ, v ᵥ* M₂ = 0 → ∃ r : ℝ, v = r • l_p) ∧
      (∀ v : Fin 4 → ℂ, v ᵥ* M₂.map Complex.ofRealHom = 0 →
        ∃ α : ℂ, v = fun j => α * (l_p j : ℂ)) := by
  obtain ⟨i₀, j₀, h0⟩ : ∃ i₀ j₀, M₂.adjugate i₀ j₀ ≠ 0 := by
    by_contra h; push Not at h; exact hadj (Matrix.ext h)
  let l_p : Fin 4 → ℝ := fun j => M₂.adjugate i₀ j
  have hlp_ne : l_p ≠ 0 := fun hz => h0 (by simpa [l_p] using congrFun hz j₀)
  have hlp_ann : l_p ᵥ* M₂ = 0 := by
    funext k; simpa [l_p, Matrix.vecMul, dotProduct, Matrix.mul_apply, hdet] using
      congrFun (congrFun M₂.adjugate_mul i₀) k
  have hC : ∀ v : Fin 4 → ℂ, v ᵥ* M₂.map Complex.ofRealHom = 0 →
      ∃ α : ℂ, v = fun j => α * (l_p j : ℂ) := by
    intro v hv
    have hM₂C_det : (M₂.map Complex.ofRealHom).det = 0 := by
      rw [show (M₂.map Complex.ofRealHom) = Complex.ofRealHom.mapMatrix M₂ from rfl,
        ← RingHom.map_det, hdet, map_zero]
    have hM₂C_adj : (M₂.map Complex.ofRealHom).adjugate = M₂.adjugate.map Complex.ofRealHom :=
      (RingHom.map_adjugate Complex.ofRealHom M₂).symm
    -- Update column j₀ of M₂ᵀ with e_{i₀}, or use adjugate directly:
    -- For any j: v j * l_p j₀ = v j₀ * l_p j (from rank-1 of left kernel via adjugate of updateCol)!
    have hprop (j : Fin 4) : v j * (l_p j₀ : ℂ) = v j₀ * (l_p j : ℂ) := by
      let B₁ : Matrix (Fin 4) (Fin 4) ℂ := (M₂.map Complex.ofRealHom).updateCol i₀ (Pi.single j₀ 1)
      have hB₁_v : v ᵥ* B₁ = Pi.single i₀ (v j₀) := by
        ext k; by_cases hk : k = i₀
        · subst hk; simp [B₁, Matrix.vecMul, dotProduct, Pi.single_apply]
        · simpa [B₁, Matrix.vecMul, dotProduct, Matrix.updateCol_ne hk, Pi.single_apply, hk] using congrFun hv k
      have hB₁_det : B₁.det = (l_p j₀ : ℂ) := by
        rw [← Matrix.det_transpose]
        have hT : B₁ᵀ = (M₂.map Complex.ofRealHom)ᵀ.updateRow i₀ (Pi.single j₀ 1) := by
          ext r s; by_cases hr : r = i₀ <;> simp [B₁, hr]
        rw [hT, ← Matrix.adjugate_apply, ← Matrix.adjugate_transpose, Matrix.transpose_apply]
        simpa [l_p] using congrFun (congrFun hM₂C_adj i₀) j₀
      have hB₁_adj : B₁.adjugate i₀ j = (l_p j : ℂ) := by
        have h1 : B₁.adjugate i₀ j = B₁ᵀ.adjugate j i₀ := by rw [← Matrix.adjugate_transpose]; rfl
        rw [h1, Matrix.adjugate_apply]
        have hT : B₁ᵀ.updateRow i₀ (Pi.single j 1) = (M₂.map Complex.ofRealHom)ᵀ.updateRow i₀ (Pi.single j 1) := by
          ext r s; by_cases hr : r = i₀ <;> simp [B₁, hr]
        rw [hT, ← Matrix.adjugate_apply, ← Matrix.adjugate_transpose, Matrix.transpose_apply]
        simpa [l_p] using congrFun (congrFun hM₂C_adj i₀) j
      have he := congrFun (congrArg (· ᵥ* B₁.adjugate) hB₁_v) j
      rw [Matrix.vecMul_vecMul, Matrix.mul_adjugate, Matrix.vecMul_smul, Matrix.vecMul_one, hB₁_det] at he
      simpa [Matrix.vecMul, dotProduct, Pi.single_apply, hB₁_adj, mul_comm] using he
    refine ⟨v j₀ / (l_p j₀ : ℂ), funext fun j => ?_⟩
    have h0C : (l_p j₀ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr h0
    have := hprop j
    field_simp [h0C]; linear_combination this
  refine ⟨l_p, hlp_ne, hlp_ann, fun v hv => ?_, hC⟩
  obtain ⟨α, hα⟩ := hC (fun j => (v j : ℂ)) (by
    funext k; have hk := congrFun hv k
    simpa [Matrix.vecMul, dotProduct, Complex.ofReal_sum, Complex.ofReal_mul] using congrArg Complex.ofReal hk)
  refine ⟨α.re, funext fun j => ?_⟩
  have hj := congrArg Complex.re (congrFun hα j)
  simpa using hj

/-- Extract primitive homogeneous cokernel `l_+` on `L_+ = {X₀ - i X₁ = 0}` normalized so
`l_+(0, 1) = l_p ∈ ℝ⁴ \ {0}`. -/
private theorem extract_plus_line_cokernel
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (q_C : MvPolynomial (Fin 3) ℂ)
    (hdet_C : (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)).det =
      q_C * (X 0 ^ 2 + X 1 ^ 2))
    (hM2_adj : (M 2).adjugate ≠ 0)
    (l_p : Fin 4 → ℝ) (_ : l_p ≠ 0) (_ : l_p ᵥ* M 2 = 0)
    (hlp_uniq : ∀ v : Fin 4 → ℂ, v ᵥ* (M 2).map Complex.ofRealHom = 0 →
      ∃ α : ℂ, v = fun j => α * (l_p j : ℂ)) :
    ∃ (c_p : MvPolynomial (Fin 2) ℂ) (k_p l_p_poly : Fin 4 → MvPolynomial (Fin 2) ℂ) (d₂ : ℕ),
      Primitive4 l_p_poly ∧
      (∀ j, (l_p_poly j).IsHomogeneous d₂) ∧
      (∀ j, MvPolynomial.eval ![0, 1] (l_p_poly j) = (l_p j : ℂ)) ∧
      (∀ i j, (∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)).adjugate i j =
        c_p * k_p i * l_p_poly j) ∧
      l_p_poly ᵥ* (∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)) = 0 := by
  classical
  let _ : GCDMonoid (MvPolynomial (Fin 2) ℂ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 2) ℂ)
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let π_p : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psiPlus
  let A_p : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 2) ℂ) := π_p.mapMatrix A_C
  have hAp_eq : A_p = ∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
    ext i j; simp [A_p, π_p, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
  have hAp_det : A_p.det = 0 := by
    rw [← RingHom.map_det, hdet_C, map_mul, show π_p (X 0 ^ 2 + X 1 ^ 2) = 0 from psiPlus_phi_zero, mul_zero]
  have hAp_eval01 : (MvPolynomial.eval (![0, 1] : Fin 2 → ℂ)).mapMatrix A_p = (M 2).map Complex.ofRealHom := by
    ext i j; simp [hAp_eq, psiPlus, RingHom.mapMatrix_apply, Fin.sum_univ_three]
  have hAp_adj_ne : A_p.adjugate ≠ 0 := by
    intro hadj0
    have h1 := congrArg (MvPolynomial.eval (![0, 1] : Fin 2 → ℂ)).mapMatrix hadj0
    rw [RingHom.map_adjugate, hAp_eval01, map_zero,
      show ((M 2).map Complex.ofRealHom).adjugate = (M 2).adjugate.map Complex.ofRealHom from
        (RingHom.map_adjugate Complex.ofRealHom (M 2)).symm] at h1
    apply hM2_adj; ext i j
    exact Complex.ofReal_injective (by simpa using congrFun (congrFun h1 i) j)
  obtain ⟨c_raw, k_p, l_raw, hc0, hk_prim, hl_prim_raw, hfac_raw, hlA_raw⟩ :=
    factor_rankOne_adjugate_ufd' A_p hAp_det hAp_adj_ne
  have hAp_hom (i j : Fin 4) : (A_p i j).IsHomogeneous 1 := by
    rw [hAp_eq]; simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    refine IsWeightedHomogeneous.sum _ _ _ fun r _ => ?_
    rw [mul_comm]; exact (psiPlus_isHomogeneous r).C_mul _
  obtain ⟨i₂, hi₂⟩ : ∃ i, k_p i ≠ 0 := by
    by_contra h; push Not at h; exact not_isUnit_zero (hk_prim 0 fun i => by simp [h i])
  obtain ⟨j₂, hj₂⟩ : ∃ j, l_raw j ≠ 0 := by
    by_contra h; push Not at h; exact not_isUnit_zero (hl_prim_raw 0 fun j => by simp [h j])
  obtain ⟨e₂, ab₂, _, hc_hom, hkl₂⟩ := isHomogeneous_of_mul' hc0 (mul_ne_zero hi₂ hj₂)
    (by simpa [mul_assoc, hfac_raw i₂ j₂] using isHomogeneous_adjugate' 1 A_p hAp_hom i₂ j₂)
  obtain ⟨dk₂, d₂, _, hk_hom0, hl_hom0⟩ := isHomogeneous_of_mul' hi₂ hj₂ hkl₂
  have hl_hom_raw (j : Fin 4) : (l_raw j).IsHomogeneous d₂ := by
    by_cases hj : l_raw j = 0
    · rw [hj]; exact isHomogeneous_zero' ℂ d₂
    · obtain ⟨ea, dj, _, hea, hdj⟩ := isHomogeneous_of_mul' (mul_ne_zero hc0 hi₂) hj
        (by simpa [mul_assoc, hfac_raw i₂ j] using isHomogeneous_adjugate' 1 A_p hAp_hom i₂ j)
      have := isHomogeneous_unique' (mul_ne_zero hc0 hi₂) hea (hc_hom.mul hk_hom0)
      rwa [show d₂ = dj by omega]
  have hl_eval_ann : (fun j => MvPolynomial.eval ![0, 1] (l_raw j)) ᵥ* (M 2).map Complex.ofRealHom = 0 := by
    funext m
    have hm := congrArg (MvPolynomial.eval (![0, 1] : Fin 2 → ℂ)) (congrFun hlA_raw m)
    rw [← hAp_eval01]
    simpa [Matrix.vecMul, dotProduct, RingHom.mapMatrix_apply, map_sum, map_mul] using hm
  obtain ⟨α, hα⟩ := hlp_uniq _ hl_eval_ann
  have hα0 : α ≠ 0 := by
    intro hz
    have hvan : ∀ j, MvPolynomial.eval ![0, 1] (l_raw j) = 0 := fun j => by
      have := congrFun hα j; simp [hz] at this; exact this
    have hM2_0 : (M 2).adjugate = 0 := by
      ext i j; apply Complex.ofReal_injective
      have h1 := congrFun (congrFun (RingHom.map_adjugate (MvPolynomial.eval (![0, 1] : Fin 2 → ℂ)) A_p) i) j
      rw [hAp_eval01, show ((M 2).map Complex.ofRealHom).adjugate = (M 2).adjugate.map Complex.ofRealHom from
        (RingHom.map_adjugate Complex.ofRealHom (M 2)).symm] at h1
      change ((M 2).adjugate.map Complex.ofRealHom) i j = 0
      rw [← h1]
      change MvPolynomial.eval ![0, 1] (A_p.adjugate i j) = 0
      rw [hfac_raw i j, map_mul, map_mul, hvan j, mul_zero]
    exact hM2_adj hM2_0
  let l_p_poly : Fin 4 → MvPolynomial (Fin 2) ℂ := fun j => C α⁻¹ * l_raw j
  let c_p : MvPolynomial (Fin 2) ℂ := C α * c_raw
  have hl_prim : Primitive4 l_p_poly := fun p hp => hl_prim_raw p fun j => by
    obtain ⟨q, hq⟩ := hp j
    refine ⟨C α * q, ?_⟩
    calc l_raw j = C α * (C α⁻¹ * l_raw j) := by rw [← mul_assoc, ← map_mul, mul_inv_cancel₀ hα0, map_one, one_mul]
      _ = C α * (p * q) := by rw [← hq]
      _ = p * (C α * q) := by ring
  refine ⟨c_p, k_p, l_p_poly, d₂, hl_prim, fun j => (hl_hom_raw j).C_mul α⁻¹, fun j => ?_, fun i j => ?_, ?_⟩
  · dsimp [l_p_poly]; rw [map_mul, eval_C, congrFun hα j, ← mul_assoc, inv_mul_cancel₀ hα0, one_mul]
  · rw [← hAp_eq, hfac_raw i j]; dsimp [c_p, l_p_poly]
    calc c_raw * k_p i * l_raw j = (C α * C α⁻¹) * (c_raw * k_p i * l_raw j) := by
          rw [← map_mul, mul_inv_cancel₀ hα0, map_one, one_mul]
      _ = _ := by ring
  · rw [← hAp_eq]; funext m; have hm := congrArg (C α⁻¹ * ·) (congrFun hlA_raw m)
    simpa [l_p_poly, Matrix.vecMul, dotProduct, Finset.mul_sum, mul_assoc] using hm

/-- Real-valued Bézout lifting along `L_+`: for large `Kdeg`, any `h ∈ ℂ[u, v]_{Kdeg + d₂}`
with real value at `(0, 1)` lies in the image of `u ↦ ∑ j, π_+(u_j) l_+_j` for real `u_j ∈ S_{Kdeg}`. -/
private theorem real_bezout_plus
    (l_p : Fin 4 → ℝ) (l_p_poly : Fin 4 → MvPolynomial (Fin 2) ℂ) (d₂ : ℕ)
    (hl_prim : Primitive4 l_p_poly) (hl_hom : ∀ j, (l_p_poly j).IsHomogeneous d₂)
    (hl_eval : ∀ j, MvPolynomial.eval ![0, 1] (l_p_poly j) = (l_p j : ℂ)) :
    ∃ M : ℕ, ∀ Kdeg ≥ M, ∀ h : MvPolynomial (Fin 2) ℂ,
      h.IsHomogeneous (Kdeg + d₂) → (MvPolynomial.eval ![0, 1] h).im = 0 →
      ∃ u : Fin 4 → MvPolynomial (Fin 3) ℝ,
        (∀ j, (u j).IsHomogeneous Kdeg) ∧
        ∑ j : Fin 4, eval₂Hom C psiPlus ((u j).map Complex.ofRealHom) * l_p_poly j = h := by
  obtain ⟨M₀, hM₀⟩ := primitive4_bezout_hom l_p_poly d₂ hl_prim hl_hom
  refine ⟨M₀ + 1, fun Kdeg hK h hh hreal => ?_⟩
  obtain ⟨f, hf_hom, hf_sum⟩ := hM₀ Kdeg (by omega) h hh
  let g : Fin 4 → MvPolynomial (Fin 2) ℂ := fun j =>
    C (Complex.I * ((MvPolynomial.eval ![0, 1] (f j)).im : ℂ)) * X 1 ^ Kdeg
  have hg_hom (j : Fin 4) : (g j).IsHomogeneous Kdeg :=
    (isHomogeneous_X_pow ℂ (1 : Fin 2) Kdeg).C_mul _
  let S_g : MvPolynomial (Fin 2) ℂ := ∑ j : Fin 4, g j * l_p_poly j
  have hSg_hom : S_g.IsHomogeneous (Kdeg + d₂) :=
    IsWeightedHomogeneous.sum _ _ _ fun j _ => (hg_hom j).mul (hl_hom j)
  have hSg_ev01 : MvPolynomial.eval ![0, 1] S_g = 0 := by
    have hsum_im : ∑ j : Fin 4, (MvPolynomial.eval ![0, 1] (f j)).im * l_p j = 0 := by
      have hev := congrArg (fun p => (MvPolynomial.eval ![0, 1] p).im) hf_sum
      simp only [map_sum, map_mul, hl_eval, Complex.im_sum, Complex.mul_im, Complex.ofReal_re,
        Complex.ofReal_im, mul_zero, zero_add] at hev
      exact hev.trans hreal
    simp only [S_g, g, map_sum, map_mul, map_pow, eval_C, eval_X, Matrix.cons_val_zero,
      Matrix.cons_val_one, one_pow, mul_one, hl_eval]
    calc ∑ j : Fin 4, Complex.I * ((MvPolynomial.eval ![0, 1] (f j)).im : ℂ) * (l_p j : ℂ)
        = Complex.I * ((∑ j : Fin 4, (MvPolynomial.eval ![0, 1] (f j)).im * l_p j : ℝ) : ℂ) := by
          rw [Complex.ofReal_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by
            rw [Complex.ofReal_mul]; ring
      _ = 0 := by rw [hsum_im, Complex.ofReal_zero, mul_zero]
  -- Since S_g is homogeneous of degree Kdeg + d₂ and vanishes at (0, 1), X 0 ∣ S_g!
  have hSg_supp : ∀ m ∈ S_g.support, 1 ≤ m 0 := by
    intro m hm; by_contra h0; push Not at h0
    have hm0 : m 0 = 0 := by omega
    have hdeg : m 0 + m 1 = Kdeg + d₂ := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hSg_hom (mem_support_iff.mp hm)
    have hm_eq : m = Finsupp.single 1 (Kdeg + d₂) := Finsupp.ext fun a => by
      match a with | 0 => simp [hm0] | 1 => simp; omega
    rw [S_g.as_sum, map_sum, Finset.sum_eq_single m] at hSg_ev01
    · rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two] at hSg_ev01
      simp [hm0] at hSg_ev01; exact mem_support_iff.mp hm hSg_ev01
    · intro d hd hne
      have hd_deg : d 0 + d 1 = Kdeg + d₂ := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hSg_hom (mem_support_iff.mp hd)
      have hd0 : d 0 ≠ 0 := fun hz => hne (Finsupp.ext fun a => by
        match a with | 0 => simp [hm_eq, hz] | 1 => simp [hm_eq]; omega)
      rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]; simp [zero_pow hd0]
    · intro hm'; exact absurd hm hm'
  let R : MvPolynomial (Fin 2) ℂ := ∑ m ∈ S_g.support, monomial (m - Finsupp.single 0 1) (S_g.coeff m)
  have hR_hom : R.IsHomogeneous ((Kdeg - 1) + d₂) := by
    refine IsWeightedHomogeneous.sum _ _ _ fun m hm => isHomogeneous_monomial' _ _ _ (by
      have hdeg : m 0 + m 1 = Kdeg + d₂ := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hSg_hom (mem_support_iff.mp hm)
      have h1 := hSg_supp m hm
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_two]
      simp; omega)
  have hSg_eq : S_g = X 0 * R := by
    conv_lhs => rw [S_g.as_sum]
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun m hm => ?_
    rw [X, monomial_mul_monomial, one_mul]
    refine congrArg (fun e => monomial e (S_g.coeff m)) (Finsupp.ext fun a => ?_)
    have h1 := hSg_supp m hm
    match a with | 0 => simp; omega | 1 => simp
  obtain ⟨r, hr_hom, hr_sum⟩ := hM₀ (Kdeg - 1) (by omega) R hR_hom
  let f' : Fin 4 → MvPolynomial (Fin 2) ℂ := fun j => f j - g j + X 0 * r j
  have hf'_hom (j : Fin 4) : (f' j).IsHomogeneous Kdeg := by
    have hXr : (X 0 * r j).IsHomogeneous Kdeg := by
      have hm := (isHomogeneous_X ℂ (0 : Fin 2)).mul (hr_hom j)
      rwa [show 1 + (Kdeg - 1) = Kdeg by omega] at hm
    exact ((hf_hom j).sub (hg_hom j)).add hXr
  have hf'_real (j : Fin 4) : (MvPolynomial.eval ![0, 1] (f' j)).im = 0 := by
    simp [f', g]
  have hf'_sum : ∑ j : Fin 4, f' j * l_p_poly j = h := by
    calc ∑ j : Fin 4, (f j - g j + X 0 * r j) * l_p_poly j
        = (∑ j : Fin 4, f j * l_p_poly j) - (∑ j : Fin 4, g j * l_p_poly j) +
            X 0 * (∑ j : Fin 4, r j * l_p_poly j) := by
          rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun j _ => by ring
      _ = h - S_g + X 0 * R := by rw [hf_sum, hr_sum]
      _ = h := by rw [hSg_eq]; ring
  choose u hu_hom hu_eq using fun j => psiPlus_surj_real Kdeg (f' j) (hf'_hom j) (hf'_real j)
  exact ⟨u, hu_hom, by simp_rw [hu_eq]; exact hf'_sum⟩

/-! ### Section 4: Unified Graded Kernel & Line-Division Steps for `φ = X₀² + X₁²` -/

private theorem plane_ker_step_rank2
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (q_C : MvPolynomial (Fin 3) ℂ) (hq_hom : q_C.IsHomogeneous 2)
    (ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ)
    (hψ₁_ker : ∀ f : MvPolynomial (Fin 3) ℂ,
      eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) f = 0 ↔ q_C ∣ f)
    (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ)
    (hadj₁ : ∀ i j, (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j)
    (c_p : MvPolynomial (Fin 2) ℂ) (k_p l_p_poly : Fin 4 → MvPolynomial (Fin 2) ℂ)
    (hfac_p : ∀ i j, (∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)).adjugate i j =
      c_p * k_p i * l_p_poly j)
    (hdet_C : (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)).det =
      q_C * (X 0 ^ 2 + X 1 ^ 2))
    (hq_prime : Prime q_C) (hq_not_dvd_φ : ¬ q_C ∣ (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 3) ℂ))
    (n : ℕ) (v : Fin 4 → MvPolynomial (Fin 3) ℝ) (hv_hom : ∀ j, (v j).IsHomogeneous n)
    (hv1 : ∑ j : Fin 4, eval₂Hom C ψ₁ (v j) * l₁ j = 0)
    (hv2 : ∑ j : Fin 4, eval₂Hom C psiPlus ((v j).map Complex.ofRealHom) * l_p_poly j = 0) :
    ∃ w : Fin 4 → MvPolynomial (Fin 3) ℝ,
      (∀ j, n = 0 → w j = 0) ∧ (∀ j, 0 < n → (w j).IsHomogeneous (n - 1)) ∧
      v = (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))) *ᵥ w := by
  let A_R : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let φ_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2
  let π₁_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ψ₁
  let π₁_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom)
  let π_p : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psiPlus
  let vC : Fin 4 → MvPolynomial (Fin 3) ℂ := fun j => (v j).map Complex.ofRealHom
  have hAp_eq : π_p.mapMatrix A_C = ∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
    ext i j; simp [π_p, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
  have hp_prime : Prime (X 0 - C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) := by
    have h0 : (X 0 - C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) ≠ 0 := fun hz => by
      have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) hz; simp at this
    have hu : ¬ IsUnit (X 0 - C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) := fun h => by
      obtain ⟨α, _, hα⟩ := isUnit_mvPoly_eq_C h
      have h0' := congrArg (MvPolynomial.eval (![0, 0, 0] : Fin 3 → ℂ)) hα
      have h1' := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) hα
      simp at h0' h1'; rw [← h0'] at h1'; exact one_ne_zero h1'
    refine ⟨h0, hu, fun a b hab => ?_⟩
    have h := (psiPlus_ker_eq_ideal (a * b)).mpr hab
    rw [map_mul] at h
    rcases mul_eq_zero.mp h with ha | hb
    · exact Or.inl ((psiPlus_ker_eq_ideal a).mp ha)
    · exact Or.inr ((psiPlus_ker_eq_ideal b).mp hb)
  have hnot_dvd_pm : ¬ (X 0 - C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) ∣ (X 0 + C Complex.I * X 1) := by
    rintro ⟨q, hq⟩
    have h := congrArg (MvPolynomial.eval (![Complex.I, 1, 0] : Fin 3 → ℂ)) hq
    simp at h
  have hA_dvd (i : Fin 4) : q_C * φ_C ∣ (A_C.adjugate *ᵥ vC) i := by
    have h1 : q_C ∣ (A_C.adjugate *ᵥ vC) i := (hψ₁_ker _).mp <| by
      have hmap1 : π₁_C.mapMatrix A_C = (MvPolynomial.map Complex.ofRealHom).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) := by
        ext x y; simp [π₁_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply, map_sum, map_mul]
      have h1' : π₁_C ((A_C.adjugate *ᵥ vC) i) =
          ∑ j : Fin 4, ((c₁ * k₁ i * l₁ j).map Complex.ofRealHom) * π₁_C (vC j) := by
        simp only [Matrix.mulVec, dotProduct, map_sum, map_mul]
        refine Finset.sum_congr rfl fun j _ => ?_; congr 1
        have hadj_mat : π₁_C.mapMatrix A_C.adjugate =
            (MvPolynomial.map Complex.ofRealHom).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate := by
          rw [RingHom.map_adjugate, hmap1, ← RingHom.map_adjugate]
        simpa [RingHom.mapMatrix_apply, hadj₁ i j] using congrFun (congrFun hadj_mat i) j
      rw [h1']
      have hπ₁_c (j : Fin 4) : π₁_C (vC j) = (π₁_R (v j)).map Complex.ofRealHom := by
        have hcomp : π₁_C.comp (MvPolynomial.map Complex.ofRealHom) =
            (MvPolynomial.map Complex.ofRealHom).comp π₁_R :=
          MvPolynomial.ringHom_ext (fun r => by simp [π₁_C, π₁_R]) (fun r => by simp [π₁_C, π₁_R])
        exact congrArg (fun g => g (v j)) hcomp
      simp_rw [hπ₁_c, ← map_mul, ← map_sum]
      have hsum0 : ∑ j : Fin 4, c₁ * k₁ i * l₁ j * π₁_R (v j) = 0 := by
        calc _ = c₁ * k₁ i * ∑ j : Fin 4, π₁_R (v j) * l₁ j := by
              rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
          _ = 0 := by rw [hv1, mul_zero]
      rw [hsum0, map_zero]
    have h2p : (X 0 - C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) ∣ (A_C.adjugate *ᵥ vC) i :=
      (psiPlus_ker_eq_ideal _).mp <| by
        change π_p ((A_C.adjugate *ᵥ vC) i) = 0
        have hadj_c (j : Fin 4) : π_p (A_C.adjugate i j) = c_p * k_p i * l_p_poly j := by
          have := congrFun (congrFun (RingHom.map_adjugate π_p A_C) i) j
          rw [hAp_eq] at this; exact this.trans (hfac_p i j)
        simp only [Matrix.mulVec, dotProduct, map_sum, map_mul]
        simp_rw [hadj_c]
        calc _ = c_p * k_p i * ∑ j : Fin 4, π_p (vC j) * l_p_poly j := by
              rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
          _ = 0 := by rw [hv2, mul_zero]
    have h2m : (X 0 + C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) ∣ (A_C.adjugate *ᵥ vC) i := by
      let conj3 : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ := MvPolynomial.map (starRingEnd ℂ)
      have hconj_real (f : MvPolynomial (Fin 3) ℝ) : conj3 (f.map Complex.ofRealHom) = f.map Complex.ofRealHom := by
        have hcomp : conj3.comp (MvPolynomial.map Complex.ofRealHom) = MvPolynomial.map Complex.ofRealHom :=
          MvPolynomial.ringHom_ext (fun r => by simp [conj3]) (fun r => by simp [conj3])
        exact congrArg (fun g => g f) hcomp
      have hF_real : (A_C.adjugate *ᵥ vC) i = ((A_R.adjugate *ᵥ v) i).map Complex.ofRealHom := by
        have hmapA : (MvPolynomial.map Complex.ofRealHom).mapMatrix A_R = A_C := by
          apply Matrix.ext; intro r s; simp [A_R, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
        have hadjR : (MvPolynomial.map Complex.ofRealHom).mapMatrix A_R.adjugate = A_C.adjugate := by
          rw [RingHom.map_adjugate, hmapA]
        simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, vC]
        refine Finset.sum_congr rfl fun j _ => ?_
        congr 1; exact (congrFun (congrFun hadjR i) j).symm
      obtain ⟨g, hg⟩ := h2p
      have hcg := congrArg conj3 hg
      rw [hF_real, hconj_real, ← hF_real, map_mul] at hcg
      have hgen : conj3 (X 0 - C Complex.I * X 1) = X 0 + C Complex.I * X 1 := by
        simp [conj3, sub_eq_add_neg]
      rw [hgen] at hcg; exact ⟨conj3 g, hcg⟩
    have h2 : φ_C ∣ (A_C.adjugate *ᵥ vC) i := by
      obtain ⟨g, hg⟩ := h2m
      rw [hg] at h2p
      obtain ⟨u, hu⟩ := (hp_prime.dvd_or_dvd h2p).resolve_left hnot_dvd_pm
      refine ⟨u, ?_⟩
      rw [hg, hu]
      have hfac : (X 0 + C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) * (X 0 - C Complex.I * X 1) = φ_C := by
        dsimp [φ_C]
        calc (X 0 + C Complex.I * X 1 : MvPolynomial (Fin 3) ℂ) * (X 0 - C Complex.I * X 1)
            = X 0 ^ 2 - C Complex.I ^ 2 * X 1 ^ 2 := by ring
          _ = X 0 ^ 2 + X 1 ^ 2 := by rw [← map_pow, Complex.I_sq, map_neg, map_one]; ring
      rw [← hfac]; ring
    obtain ⟨g, hg⟩ := h2; rw [hg] at h1
    obtain ⟨u, hu⟩ := (hq_prime.dvd_or_dvd h1).resolve_left hq_not_dvd_φ
    exact ⟨u, by rw [hg, hu]; ring⟩
  choose wC hwC using hA_dvd
  have hφ_ne : φ_C ≠ 0 := fun h0 => by
    have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) h0; simp [φ_C] at this
  have hAwC : A_C *ᵥ wC = vC := by
    have hdet0 : A_C.det ≠ 0 := by rw [hdet_C]; exact mul_ne_zero hq_prime.ne_zero hφ_ne
    have hmul : A_C *ᵥ (A_C.adjugate *ᵥ vC) = A_C.det • vC := by
      rw [Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec]
    funext i; apply mul_left_cancel₀ hdet0
    have h1 := congrFun hmul i
    have h2 : (A_C *ᵥ (A_C.adjugate *ᵥ vC)) i = A_C.det * (A_C *ᵥ wC) i := by
      change ∑ j : Fin 4, A_C i j * (A_C.adjugate *ᵥ vC) j = A_C.det * ∑ j : Fin 4, A_C i j * wC j
      rw [hdet_C, Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [hwC j]; ring
    rw [h2] at h1; exact h1.trans (by simp)
  let rePoly (f : MvPolynomial (Fin 3) ℂ) : MvPolynomial (Fin 3) ℝ :=
    ∑ m ∈ f.support, monomial m (f.coeff m).re
  let w : Fin 4 → MvPolynomial (Fin 3) ℝ := fun j => rePoly (wC j)
  have hre_coeff (f : MvPolynomial (Fin 3) ℂ) (d : Fin 3 →₀ ℕ) : (rePoly f).coeff d = (f.coeff d).re := by
    simp only [rePoly, coeff_sum, coeff_monomial]
    by_cases hd : d ∈ f.support
    · rw [Finset.sum_eq_single d] <;> simp [hd]; intro b _ hbd; simp [hbd]
    · rw [Finset.sum_eq_zero (fun b hb => ite_eq_right_iff.mpr (fun h : b = d => absurd (h ▸ hb) hd)),
        notMem_support_iff.mp hd, Complex.zero_re]
  have hAw : v = A_R *ᵥ w := by
    funext i; apply MvPolynomial.ext; intro m
    have hm := congrArg (fun f : MvPolynomial (Fin 3) ℂ => (f.coeff m).re) (congrFun hAwC i)
    have hlhs : ((A_C *ᵥ wC) i).coeff m = ∑ j : Fin 4, ∑ r : Fin 3, ((M r i j : ℝ) : ℂ) * ((X r * wC j).coeff m) := by
      simp only [Matrix.mulVec, dotProduct, A_C, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.map_apply, RingHom.comp_apply, Complex.ofRealHom_eq_coe, Finset.sum_mul, coeff_sum]
      refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun r _ => by
        rw [show X r * C ((M r i j : ℝ) : ℂ) * wC j = C ((M r i j : ℝ) : ℂ) * (X r * wC j) by ring, coeff_C_mul]
    have hrhs : ((A_R *ᵥ w) i).coeff m = ∑ j : Fin 4, ∑ r : Fin 3, M r i j * ((X r * w j).coeff m) := by
      simp only [Matrix.mulVec, dotProduct, A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.map_apply, Finset.sum_mul, coeff_sum]
      refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun r _ => by
        rw [show X r * C (M r i j) * w j = C (M r i j) * (X r * w j) by ring, coeff_C_mul]
    have hreX (f : MvPolynomial (Fin 3) ℂ) (r : Fin 3) : ((X r * f).coeff m).re = (X r * rePoly f).coeff m := by
      rw [coeff_mul, coeff_mul, Complex.re_sum]
      refine Finset.sum_congr rfl fun x _ => by rw [coeff_X, coeff_X, hre_coeff]; split_ifs <;> simp
    rw [hlhs, Complex.re_sum] at hm
    simp only [Complex.re_sum, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero,
      vC, coeff_map, Complex.ofRealHom_eq_coe] at hm
    rw [hrhs]; symm; convert hm using 2 with j _; refine Finset.sum_congr rfl fun r _ => by rw [hreX]
  have hA_C_hom (i j : Fin 4) : (A_C i j).IsHomogeneous 1 := by
    simp only [A_C, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    refine IsWeightedHomogeneous.sum _ _ _ fun r _ => ?_
    rw [mul_comm]; exact (isHomogeneous_X ℂ r).C_mul _
  have hqφ_hom : (q_C * φ_C).IsHomogeneous 4 :=
    hq_hom.mul (((isHomogeneous_X ℂ (0 : Fin 3)).pow 2).add ((isHomogeneous_X ℂ (1 : Fin 3)).pow 2))
  have hvC_hom (j : Fin 4) : (vC j).IsHomogeneous n := fun d hd => by
    rw [coeff_map] at hd; exact hv_hom j (fun h0 => hd (by simp [h0]))
  have hwC_hom (j : Fin 4) : (n = 0 → wC j = 0) ∧ (0 < n → (wC j).IsHomogeneous (n - 1)) := by
    have hadj_v : ((A_C.adjugate *ᵥ vC) j).IsHomogeneous (n + 3) := by
      simp only [Matrix.mulVec, dotProduct]
      refine IsWeightedHomogeneous.sum _ _ _ fun k _ => ?_
      have h3 : (A_C.adjugate j k).IsHomogeneous 3 := by simpa using isHomogeneous_adjugate' 1 A_C hA_C_hom j k
      have hm := h3.mul (hvC_hom k); rwa [show 3 + n = n + 3 by omega] at hm
    by_cases hw0 : wC j = 0
    · exact ⟨fun _ => hw0, fun _ => by rw [hw0]; exact isHomogeneous_zero' ℂ (n - 1)⟩
    · have hqφ0 : q_C * φ_C ≠ 0 := mul_ne_zero hq_prime.ne_zero hφ_ne
      obtain ⟨da, db, hab, hda, hdb⟩ := isHomogeneous_of_mul' hqφ0 hw0 (by rw [← hwC j]; exact hadj_v)
      have hda4 : da = 4 := isHomogeneous_unique' hqφ0 hda hqφ_hom
      exact ⟨fun hn0 => by omega, fun hn => by rwa [show n - 1 = db by omega]⟩
  refine ⟨w, fun j hn0 => by simp [w, rePoly, (hwC_hom j).1 hn0], fun j hn => fun d hd => ?_, hAw⟩
  have hre_ne : ((wC j).coeff d).re ≠ 0 := by rwa [← hre_coeff (wC j) d]
  exact (hwC_hom j).2 hn (fun h0 => hre_ne (by simp [h0]))

/-- Unified line-division step for a real linear form `g₀ = X 2 - C β * X 1` (`β = 0` in Case A,
`β = 1` in Case B) meeting `C₁ ∪ L_+ ∪ L_-` in 4 distinct points `![r₀, r₁, i, -i]`. -/
private theorem plane_line_div_step_rank2
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (q_C : MvPolynomial (Fin 3) ℂ) (hq_hom : q_C.IsHomogeneous 2)
    (β : ℝ)
    (ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ)
    (hψ₁_pts : ∀ x : Fin 3 → ℂ, MvPolynomial.eval x q_C = 0 →
      ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (ψ₁ r) = x r)
    (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ)
    (hadj₁ : ∀ i j, (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j)
    (c_p : MvPolynomial (Fin 2) ℂ) (k_p l_p_poly : Fin 4 → MvPolynomial (Fin 2) ℂ)
    (hfac_p : ∀ i j, (∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)).adjugate i j =
      c_p * k_p i * l_p_poly j)
    (hdet_C : (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)).det =
      q_C * (X 0 ^ 2 + X 1 ^ 2))
    (lead : ℂ) (hlead : lead ≠ 0) (r0 r1 : ℂ)
    (hr_inj : Function.Injective (![r0, r1, Complex.I, -Complex.I] : Fin 4 → ℂ))
    (hq_res : ∀ t : ℂ, MvPolynomial.eval ![t, 1, (β : ℂ)] q_C = lead * (t - r0) * (t - r1))
    (n : ℕ) (v : Fin 4 → MvPolynomial (Fin 3) ℝ) (hv_hom : ∀ j, (v j).IsHomogeneous (n + 1))
    (w1 : MvPolynomial (Fin 2) ℝ) (w2 : MvPolynomial (Fin 2) ℂ)
    (hv1 : ∑ j : Fin 4, eval₂Hom C ψ₁ (v j) * l₁ j = eval₂Hom C ψ₁ (X 2 - C β * X 1) * w1)
    (hv2 : ∑ j : Fin 4, eval₂Hom C psiPlus ((v j).map Complex.ofRealHom) * l_p_poly j =
      eval₂Hom C psiPlus ((X 2 - C β * X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w2) :
    ∃ (uR v' : Fin 4 → MvPolynomial (Fin 3) ℝ),
      (∀ j, (uR j).IsHomogeneous n) ∧ (∀ j, (v' j).IsHomogeneous n) ∧
      ∀ j, v j - ((∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))) *ᵥ uR) j =
        (X 2 - C β * X 1) * v' j := by
  let g₀_R : MvPolynomial (Fin 3) ℝ := X 2 - C β * X 1
  let A_R : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let π₁_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ψ₁
  let π₁_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom)
  let π_p : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psiPlus
  let res2R : Fin 3 → MvPolynomial (Fin 2) ℝ := ![X 0, X 1, C β * X 1]
  let res2 : Fin 3 → MvPolynomial (Fin 2) ℂ := ![X 0, X 1, C (β : ℂ) * X 1]
  let resHom : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C res2
  let resHomR : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C res2R
  let A_L : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 2) ℂ) := resHom.mapMatrix A_C
  let v_L : Fin 4 → MvPolynomial (Fin 2) ℂ := fun j => resHom ((v j).map Complex.ofRealHom)
  have hres_comm : resHom.comp (MvPolynomial.map Complex.ofRealHom) =
      (MvPolynomial.map Complex.ofRealHom).comp resHomR :=
    MvPolynomial.ringHom_ext (fun r => by simp [resHom, resHomR]) fun i => by
      fin_cases i <;> simp [resHom, resHomR, res2, res2R]
  have hres1 (u : Fin 3) : (res2 u).IsHomogeneous 1 := by
    fin_cases u
    · exact isHomogeneous_X ℂ 0
    · exact isHomogeneous_X ℂ 1
    · exact (isHomogeneous_X ℂ 1).C_mul (β : ℂ)
  have hAL_hom (r s : Fin 4) : (A_L r s).IsHomogeneous 1 := by
    simp only [A_L, A_C, resHom, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply,
      Matrix.smul_apply, smul_eq_mul, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, RingHom.comp_apply]
    refine IsWeightedHomogeneous.sum _ _ _ fun u _ => ?_; rw [mul_comm]; exact (hres1 u).C_mul _
  have hvL_hom (j : Fin 4) : (v_L j).IsHomogeneous (n + 1) := by
    dsimp [v_L]; rw [(v j).as_sum, map_sum, map_sum]
    refine IsWeightedHomogeneous.sum _ _ _ fun d hd => ?_
    have hw : d 0 + d 1 + d 2 = n + 1 := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hv_hom j (mem_support_iff.mp hd)
    rw [map_monomial, monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [resHom, map_mul, map_pow, eval₂Hom_X']
    have h := ((((hres1 0).pow (d 0)).mul ((hres1 1).pow (d 1))).mul ((hres1 2).pow (d 2))).C_mul (((v j).coeff d : ℝ) : ℂ)
    rwa [show 1 * d 0 + 1 * d 1 + 1 * d 2 = n + 1 by omega] at h
  have hAL_det_hom : A_L.det.IsHomogeneous 4 := by
    rw [← RingHom.map_det, hdet_C, map_mul]
    have hq : (resHom q_C).IsHomogeneous 2 := by
      rw [q_C.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun d hd => ?_
      have hw : d 0 + d 1 + d 2 = 2 := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hq_hom (mem_support_iff.mp hd)
      rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
      simp only [resHom, map_mul, map_pow, eval₂Hom_X']
      have h := ((((hres1 0).pow (d 0)).mul ((hres1 1).pow (d 1))).mul ((hres1 2).pow (d 2))).C_mul (q_C.coeff d)
      rwa [show 1 * d 0 + 1 * d 1 + 1 * d 2 = 2 by omega] at h
    have hφ : (resHom (X 0 ^ 2 + X 1 ^ 2)).IsHomogeneous 2 := by
      simp only [resHom, map_add, map_pow, eval₂Hom_X']
      exact ((hres1 0).pow 2).add ((hres1 1).pow 2)
    exact hq.mul hφ
  have hAL_real (i : Fin 4) : ∃ F_R : MvPolynomial (Fin 2) ℝ,
      (A_L.adjugate *ᵥ v_L) i = F_R.map Complex.ofRealHom := by
    let A_LR := resHomR.mapMatrix A_R
    let v_LR : Fin 4 → MvPolynomial (Fin 2) ℝ := fun j => resHomR (v j)
    refine ⟨(A_LR.adjugate *ᵥ v_LR) i, ?_⟩
    have hA_eq : A_L = (MvPolynomial.map Complex.ofRealHom).mapMatrix A_LR := by
      apply Matrix.ext; intro r s
      have h1 : resHom (A_C r s) = (resHomR (A_R r s)).map Complex.ofRealHom := by
        have hmapA : A_C r s = (A_R r s).map Complex.ofRealHom := by
          simp [A_C, A_R, Matrix.sum_apply, map_sum, map_mul]
        rw [hmapA]; exact congrArg (fun g => g (A_R r s)) hres_comm
      exact h1
    have hv_eq (j : Fin 4) : v_L j = (v_LR j).map Complex.ofRealHom :=
      congrArg (fun g => g (v j)) hres_comm
    have hadj : A_L.adjugate = (MvPolynomial.map Complex.ofRealHom).mapMatrix A_LR.adjugate := by
      rw [hA_eq, ← RingHom.map_adjugate]
    simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, hadj, hv_eq, RingHom.mapMatrix_apply, Matrix.map_apply]
  have hAL_van_C1 (t : ℂ) (htq : MvPolynomial.eval ![t, 1, (β : ℂ)] q_C = 0) (i : Fin 4) :
      MvPolynomial.eval ![t, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
    let x : Fin 3 → ℂ := ![t, 1, (β : ℂ)]
    obtain ⟨z, hz⟩ := hψ₁_pts x htq
    have hcomp : (MvPolynomial.eval ![t, 1]).comp resHom = MvPolynomial.eval x :=
      MvPolynomial.ringHom_ext (fun w => by simp [resHom]) (fun r => by fin_cases r <;> simp [resHom, res2, x])
    have hmat : A_L.adjugate *ᵥ v_L = fun k => resHom ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) k) := by
      funext k; simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, A_L, v_L]
      refine Finset.sum_congr rfl fun j _ => ?_
      congr 1; exact (congrFun (congrFun (RingHom.map_adjugate resHom A_C) k) j).symm
    rw [hmat]; dsimp only
    rw [show MvPolynomial.eval ![t, 1] (resHom ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) =
        MvPolynomial.eval x ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) from
      congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp]
    have hcomp2 : (MvPolynomial.eval z).comp π₁_C = MvPolynomial.eval x :=
      MvPolynomial.ringHom_ext (fun w => by simp [π₁_C]) fun r => by
        simp only [RingHom.comp_apply, π₁_C, eval₂Hom_X', eval_X]; rw [MvPolynomial.eval_map]; exact hz r
    rw [← congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp2]
    have hmap1 : π₁_C.mapMatrix A_C = (MvPolynomial.map Complex.ofRealHom).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) := by
      apply Matrix.ext; intro r s; simp [π₁_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply, map_sum, map_mul]
    have hπ₁_c (j : Fin 4) : π₁_C ((v j).map Complex.ofRealHom) = (π₁_R (v j)).map Complex.ofRealHom := by
      have hc' : π₁_C.comp (MvPolynomial.map Complex.ofRealHom) = (MvPolynomial.map Complex.ofRealHom).comp π₁_R :=
        MvPolynomial.ringHom_ext (fun r => by simp [π₁_C, π₁_R]) (fun r => by simp [π₁_C, π₁_R])
      exact congrArg (fun g => g (v j)) hc'
    have hexp : π₁_C ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) =
        (c₁ * k₁ i * π₁_R g₀_R * w1).map Complex.ofRealHom := by
      simp only [Matrix.mulVec, dotProduct, map_sum, map_mul]
      have hadj_mat : π₁_C.mapMatrix A_C.adjugate =
          (MvPolynomial.map Complex.ofRealHom).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate := by
        rw [RingHom.map_adjugate, hmap1, ← RingHom.map_adjugate]
      have hadj_c (j : Fin 4) : π₁_C (A_C.adjugate i j) = (c₁ * k₁ i * l₁ j).map Complex.ofRealHom := by
        simpa [RingHom.mapMatrix_apply, hadj₁ i j] using congrFun (congrFun hadj_mat i) j
      simp_rw [hadj_c, hπ₁_c, ← map_mul, ← map_sum]; congr 1
      calc ∑ j : Fin 4, c₁ * k₁ i * l₁ j * π₁_R (v j)
          = c₁ * k₁ i * ∑ j : Fin 4, π₁_R (v j) * l₁ j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = c₁ * k₁ i * (π₁_R g₀_R * w1) := by rw [hv1]
        _ = _ := by ring
    change MvPolynomial.eval z (π₁_C ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) = 0
    rw [hexp, map_mul, map_mul, map_mul, map_mul, map_mul, map_mul]
    have hg0 : MvPolynomial.eval z ((π₁_R g₀_R).map Complex.ofRealHom) = 0 := by
      simp only [g₀_R, π₁_R, map_sub, map_mul, eval₂Hom_X', eval₂Hom_C, map_C, eval_C]
      rw [MvPolynomial.eval_map, MvPolynomial.eval_map]
      change MvPolynomial.aeval z (ψ₁ 2) - (β : ℂ) * MvPolynomial.aeval z (ψ₁ 1) = 0
      rw [hz 2, hz 1]; simp [x]
    rw [hg0]; simp
  have hAL_van_I (i : Fin 4) : MvPolynomial.eval ![Complex.I, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
    let x : Fin 3 → ℂ := ![Complex.I, 1, (β : ℂ)]
    have hcomp : (MvPolynomial.eval ![Complex.I, 1]).comp resHom = MvPolynomial.eval x :=
      MvPolynomial.ringHom_ext (fun w => by simp [resHom]) (fun r => by fin_cases r <;> simp [resHom, res2, x])
    have hmat : A_L.adjugate *ᵥ v_L = fun k => resHom ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) k) := by
      funext k; simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, A_L, v_L]
      refine Finset.sum_congr rfl fun j _ => ?_
      congr 1; exact (congrFun (congrFun (RingHom.map_adjugate resHom A_C) k) j).symm
    rw [hmat]; dsimp only
    rw [show MvPolynomial.eval ![Complex.I, 1] (resHom ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) =
        MvPolynomial.eval x ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) from
      congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp]
    have hcomp2 : (MvPolynomial.eval ![1, (β : ℂ)]).comp π_p = MvPolynomial.eval x :=
      MvPolynomial.ringHom_ext (fun w => by simp [π_p]) (fun r => by fin_cases r <;> simp [π_p, psiPlus, x])
    rw [← congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp2]
    have hAp_eq : π_p.mapMatrix A_C = ∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
      apply Matrix.ext; intro r s; simp [π_p, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
    have hexp : π_p ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) =
        c_p * k_p i * (π_p (g₀_R.map Complex.ofRealHom) * w2) := by
      simp only [Matrix.mulVec, dotProduct, map_sum, map_mul]
      have hadj_c (j : Fin 4) : π_p (A_C.adjugate i j) = c_p * k_p i * l_p_poly j := by
        have := congrFun (congrFun (RingHom.map_adjugate π_p A_C) i) j
        rw [hAp_eq] at this; exact this.trans (hfac_p i j)
      simp_rw [hadj_c]
      calc _ = c_p * k_p i * ∑ j : Fin 4, π_p ((v j).map Complex.ofRealHom) * l_p_poly j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = _ := by rw [hv2]
    change MvPolynomial.eval ![1, (β : ℂ)] (π_p ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) = 0
    rw [hexp, map_mul, map_mul, map_mul]
    have hg0 : MvPolynomial.eval ![1, (β : ℂ)] (π_p (g₀_R.map Complex.ofRealHom)) = 0 := by
      simp [g₀_R, π_p, psiPlus]
    rw [hg0]; simp
  have hAL_van_negI (i : Fin 4) : MvPolynomial.eval ![-Complex.I, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
    obtain ⟨F_R, hF_R⟩ := hAL_real i
    have h0 := hAL_van_I i; rw [hF_R] at h0 ⊢
    have hconj := congrArg (starRingEnd ℂ) h0
    have hcomp : (starRingEnd ℂ).comp ((MvPolynomial.eval ![Complex.I, 1]).comp (MvPolynomial.map Complex.ofRealHom)) =
        (MvPolynomial.eval ![-Complex.I, 1]).comp (MvPolynomial.map Complex.ofRealHom) :=
      MvPolynomial.ringHom_ext (fun r => by simp) fun k => by fin_cases k <;> simp
    simpa using (congrArg (fun g => g F_R) hcomp).symm.trans hconj
  let roots : Fin 4 → ℂ := ![r0, r1, Complex.I, -Complex.I]
  have hAL_div (i : Fin 4) : ∃ u : MvPolynomial (Fin 2) ℂ, u.IsHomogeneous n ∧
      (A_L.adjugate *ᵥ v_L) i = A_L.det * u := by
    have hFi_hom : ((A_L.adjugate *ᵥ v_L) i).IsHomogeneous (n + 4) := by
      simp only [Matrix.mulVec, dotProduct]
      refine IsWeightedHomogeneous.sum _ _ _ fun j _ => ?_
      have h3 : (A_L.adjugate i j).IsHomogeneous 3 := by simpa using isHomogeneous_adjugate' 1 A_L hAL_hom i j
      have hm := h3.mul (hvL_hom j); rwa [show 3 + (n + 1) = n + 4 by omega] at hm
    have hD_ev (t : ℂ) : MvPolynomial.eval ![t, 1] A_L.det = lead * ∏ k : Fin 4, (t - roots k) := by
      rw [← RingHom.map_det, hdet_C, map_mul, map_mul]
      have hcomp : (MvPolynomial.eval ![t, 1]).comp resHom = MvPolynomial.eval ![t, 1, (β : ℂ)] :=
        MvPolynomial.ringHom_ext (fun w => by simp [resHom]) (fun r => by fin_cases r <;> simp [resHom, res2])
      have hq_ev : MvPolynomial.eval ![t, 1] (resHom q_C) = lead * (t - r0) * (t - r1) :=
        (congrArg (fun g => g q_C) hcomp).trans (hq_res t)
      have hφ_ev : MvPolynomial.eval ![t, 1] (resHom (X 0 ^ 2 + X 1 ^ 2)) = (t - Complex.I) * (t - -Complex.I) := by
        simp [resHom, res2]; ring_nf; simp [Complex.I_sq]; ring
      rw [hq_ev, hφ_ev, Fin.prod_univ_four]; simp [roots]; ring
    have hF_r (k : Fin 4) : MvPolynomial.eval ![roots k, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
      fin_cases k
      · exact hAL_van_C1 r0 (by rw [hq_res]; simp) i
      · exact hAL_van_C1 r1 (by rw [hq_res]; simp) i
      · exact hAL_van_I i
      · exact hAL_van_negI i
    simpa using hom_div_of_four_distinct_roots ((A_L.adjugate *ᵥ v_L) i) A_L.det (n + 4) (by omega)
      hFi_hom hAL_det_hom lead hlead roots hr_inj hD_ev hF_r
  choose uC huC_hom huC_eq using hAL_div
  have hAL_det_ne : A_L.det ≠ 0 := by
    intro h0
    have hcomp (t : ℂ) : (MvPolynomial.eval ![t, 1]).comp resHom = MvPolynomial.eval ![t, 1, (β : ℂ)] :=
      MvPolynomial.ringHom_ext (fun w => by simp [resHom]) (fun r => by fin_cases r <;> simp [resHom, res2])
    have hev (t : ℂ) : lead * (t - r0) * (t - r1) * (t ^ 2 + 1) = 0 := by
      have h := congrArg (MvPolynomial.eval ![t, 1]) h0
      rw [← RingHom.map_det, hdet_C, map_mul, map_mul,
        show MvPolynomial.eval ![t, 1] (resHom q_C) = lead * (t - r0) * (t - r1) from
          (congrArg (fun g => g q_C) (hcomp t)).trans (hq_res t)] at h
      simpa [resHom, res2] using h
    -- Pick a real t avoiding r0 and r1
    obtain ⟨t : ℝ, ht0, ht1⟩ : ∃ t : ℝ, (t : ℂ) ≠ r0 ∧ (t : ℂ) ≠ r1 := by
      let S : Finset ℝ := {r0.re, r1.re}
      obtain ⟨t, ht⟩ := Infinite.exists_notMem_finset S
      refine ⟨t, fun h => ht (by simp [S, ← h]), fun h => ht (by simp [S, ← h])⟩
    have h1 := hev (t : ℂ)
    have hne1 : ((t : ℂ) ^ 2 + 1) ≠ 0 := fun hz => by
      have hre := congrArg Complex.re hz; simp [sq] at hre; nlinarith [sq_nonneg t]
    have := mul_ne_zero (mul_ne_zero (mul_ne_zero hlead (sub_ne_zero.mpr ht0)) (sub_ne_zero.mpr ht1)) hne1
    exact this h1
  have hAL_uC : A_L *ᵥ uC = v_L := by
    have hmul : A_L *ᵥ (A_L.adjugate *ᵥ v_L) = A_L.det • v_L := by
      rw [Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec]
    funext i; apply mul_left_cancel₀ hAL_det_ne
    have h1 := congrFun hmul i
    have h2 : (A_L *ᵥ (A_L.adjugate *ᵥ v_L)) i = A_L.det * (A_L *ᵥ uC) i := by
      change ∑ j : Fin 4, A_L i j * (A_L.adjugate *ᵥ v_L) j = A_L.det * ∑ j : Fin 4, A_L i j * uC j
      simp_rw [huC_eq]; rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
    rw [h2] at h1; exact h1.trans (by simp)
  let re2 (f : MvPolynomial (Fin 2) ℂ) : MvPolynomial (Fin 2) ℝ :=
    ∑ m ∈ f.support, monomial m (f.coeff m).re
  let liftHom : MvPolynomial (Fin 2) ℝ →+* MvPolynomial (Fin 3) ℝ := eval₂Hom C ![X 0, X 1]
  let uR : Fin 4 → MvPolynomial (Fin 3) ℝ := fun j => liftHom (re2 (uC j))
  have huR_hom (j : Fin 4) : (uR j).IsHomogeneous n := by
    dsimp [uR, re2]; rw [map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using huC_hom j (mem_support_iff.mp hm)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
    simp only [liftHom, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one]
    have h := ((isHomogeneous_X_pow ℝ (0 : Fin 3) (m 0)).mul (isHomogeneous_X_pow ℝ (1 : Fin 3) (m 1))).C_mul ((uC j).coeff m).re
    rwa [hw] at h
  have hres_diff (j : Fin 4) : resHomR (v j - (A_R *ᵥ uR) j) = 0 := by
    apply MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
    have hcomm_j : (resHomR (v j - (A_R *ᵥ uR) j)).map Complex.ofRealHom =
        resHom ((v j - (A_R *ᵥ uR) j).map Complex.ofRealHom) :=
      (congrArg (fun g : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℂ => g (v j - (A_R *ᵥ uR) j)) hres_comm).symm
    rw [map_zero, hcomm_j, map_sub, map_sub, sub_eq_zero]
    have hre_u (k : Fin 4) : resHom ((uR k).map Complex.ofRealHom) = (re2 (uC k)).map Complex.ofRealHom := by
      have hcomp : resHom.comp ((MvPolynomial.map Complex.ofRealHom).comp liftHom) = MvPolynomial.map Complex.ofRealHom :=
        MvPolynomial.ringHom_ext (fun r => by simp [resHom, liftHom]) fun l => by fin_cases l <;> simp [resHom, liftHom, res2]
      exact congrArg (fun g => g (re2 (uC k))) hcomp
    have h1 : resHom (((A_R *ᵥ uR) j).map Complex.ofRealHom) =
        (A_L *ᵥ fun k => (re2 (uC k)).map Complex.ofRealHom) j := by
      simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, hre_u]
      refine Finset.sum_congr rfl fun k _ => ?_
      congr 1; simp [A_L, A_C, A_R, resHom, RingHom.mapMatrix_apply, Matrix.sum_apply, map_sum, map_mul]
    rw [h1]; change v_L j = _
    apply MvPolynomial.ext; intro m
    have hv_real : ((v_L j).coeff m).im = 0 := by
      have h := congrArg (fun g => g (v j)) hres_comm
      change v_L j = (resHomR (v j)).map Complex.ofRealHom at h
      rw [h, coeff_map]; simp
    have hA_real (k : Fin 4) : ∃ B : MvPolynomial (Fin 2) ℝ, A_L j k = B.map Complex.ofRealHom := by
      refine ⟨resHomR (A_R j k), ?_⟩
      have h := congrArg (fun g => g (A_R j k)) hres_comm
      simpa [A_L, A_C, A_R, RingHom.mapMatrix_apply, Matrix.sum_apply] using h
    choose B hB using hA_real
    have hre_mul (p : MvPolynomial (Fin 2) ℝ) (q : MvPolynomial (Fin 2) ℂ) (d : Fin 2 →₀ ℕ) :
        ((p.map Complex.ofRealHom * (re2 q).map Complex.ofRealHom).coeff d) =
          (((p.map Complex.ofRealHom * q).coeff d).re : ℂ) := by
      rw [coeff_mul, coeff_mul, Complex.re_sum, Complex.ofReal_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [coeff_map, coeff_map]
      have hre2 : (re2 q).coeff x.2 = (q.coeff x.2).re := by
        simp only [re2, coeff_sum, coeff_monomial]
        by_cases h : x.2 ∈ q.support
        · rw [Finset.sum_eq_single x.2] <;> simp [h]; intro b _ hbd; simp [hbd]
        · rw [Finset.sum_eq_zero (fun b hb => ite_eq_right_iff.mpr (fun h' : b = x.2 => absurd (h' ▸ hb) h)),
            notMem_support_iff.mp h, Complex.zero_re]
      rw [hre2]; simp
    have hlhs_eq : ((A_L *ᵥ fun k => (re2 (uC k)).map Complex.ofRealHom) j).coeff m =
        (((A_L *ᵥ uC) j).coeff m).re := by
      simp only [Matrix.mulVec, dotProduct, hB, coeff_sum, Complex.re_sum, Complex.ofReal_sum]
      exact Finset.sum_congr rfl fun k _ => hre_mul (B k) (uC k) m
    rw [hlhs_eq, congrFun hAL_uC j]
    exact Complex.ext rfl (by simp [hv_real])
  -- Divide g = v j - (A_R *ᵥ uR) j by g₀_R = X 2 - C β * X 1 via shift τ : X 2 ↦ X 2 + C β * X 1
  let τ : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℝ := eval₂Hom C ![X 0, X 1, X 2 + C β * X 1]
  let τinv : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℝ := eval₂Hom C ![X 0, X 1, X 2 - C β * X 1]
  have hτinv_τ : τinv.comp τ = RingHom.id _ :=
    MvPolynomial.ringHom_ext (fun r => by simp [τ, τinv]) fun i => by fin_cases i <;> simp [τ, τinv]
  have hτ_hom (k : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous k) : (τ f).IsHomogeneous k := by
    rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun d hd => ?_
    have hw : d 0 + d 1 + d 2 = k := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [τ, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    have h2 : (X 2 + C β * X 1 : MvPolynomial (Fin 3) ℝ).IsHomogeneous 1 :=
      (isHomogeneous_X ℝ 2).add ((isHomogeneous_X ℝ 1).C_mul β)
    have h := ((((isHomogeneous_X ℝ 0).pow (d 0)).mul ((isHomogeneous_X ℝ 1).pow (d 1))).mul (h2.pow (d 2))).C_mul (f.coeff d)
    rwa [show 1 * d 0 + 1 * d 1 + 1 * d 2 = k by omega] at h
  have hτinv_hom (k : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous k) : (τinv f).IsHomogeneous k := by
    rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun d hd => ?_
    have hw : d 0 + d 1 + d 2 = k := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [τinv, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    have h2 : (X 2 - C β * X 1 : MvPolynomial (Fin 3) ℝ).IsHomogeneous 1 :=
      (isHomogeneous_X ℝ 2).sub ((isHomogeneous_X ℝ 1).C_mul β)
    have h := ((((isHomogeneous_X ℝ 0).pow (d 0)).mul ((isHomogeneous_X ℝ 1).pow (d 1))).mul (h2.pow (d 2))).C_mul (f.coeff d)
    rwa [show 1 * d 0 + 1 * d 1 + 1 * d 2 = k by omega] at h
  have hdiv_g0 (j : Fin 4) : ∃ v' : MvPolynomial (Fin 3) ℝ, v'.IsHomogeneous n ∧
      v j - (A_R *ᵥ uR) j = g₀_R * v' := by
    set g := v j - (A_R *ᵥ uR) j
    have hg_hom : g.IsHomogeneous (n + 1) := by
      have hAR_hom (r s : Fin 4) : (A_R r s).IsHomogeneous 1 := by
        simp only [A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
        refine IsWeightedHomogeneous.sum _ _ _ fun u _ => ?_; rw [mul_comm]; exact (isHomogeneous_X ℝ u).C_mul _
      have hAu : ((A_R *ᵥ uR) j).IsHomogeneous (n + 1) := by
        simp only [Matrix.mulVec, dotProduct]
        refine IsWeightedHomogeneous.sum _ _ _ fun k _ => ?_
        have hm := (hAR_hom j k).mul (huR_hom k); rwa [show 1 + n = n + 1 by omega] at hm
      exact (hv_hom j).sub hAu
    set g' := τ g
    have hg'_hom : g'.IsHomogeneous (n + 1) := hτ_hom (n + 1) g hg_hom
    have hres0 : eval₂Hom C (![X 0, X 1, 0] : Fin 3 → MvPolynomial (Fin 2) ℝ) g' = 0 := by
      have hcomp : (eval₂Hom C (![X 0, X 1, 0] : Fin 3 → MvPolynomial (Fin 2) ℝ)).comp τ = resHomR :=
        MvPolynomial.ringHom_ext (fun r => by simp [τ, resHomR]) fun i => by fin_cases i <;> simp [τ, resHomR, res2R]
      exact (congrArg (fun f => f g) hcomp).trans (hres_diff j)
    have hXp (i : Fin 2) (k : ℕ) : (X i : MvPolynomial (Fin 2) ℝ) ^ k = monomial (Finsupp.single i k) 1 := by
      rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
    have hg'_supp : ∀ d ∈ g'.support, 1 ≤ d 2 := by
      intro d hd; by_contra h0; push Not at h0
      have hd2 : d 2 = 0 := by omega
      let d2 : Fin 2 →₀ ℕ := Finsupp.single 0 (d 0) + Finsupp.single 1 (d 1)
      have hc := congrArg (fun f : MvPolynomial (Fin 2) ℝ => f.coeff d2) hres0
      rw [g'.as_sum, map_sum, coeff_sum, AddMonoidAlgebra.coeff_zero] at hc
      have hsum : ∑ m ∈ g'.support,
          (eval₂Hom C (![X 0, X 1, 0] : Fin 3 → MvPolynomial (Fin 2) ℝ) (monomial m (g'.coeff m))).coeff d2 = g'.coeff d := by
        rw [Finset.sum_eq_single d]
        · rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
          simp only [map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
            hd2, pow_zero, mul_one]
          rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial]; simp [d2]
        · intro m hm hmd
          rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
          by_cases hm2 : m 2 = 0
          · simp only [map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
              hm2, pow_zero, mul_one]
            rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial, ite_eq_right_iff.mpr]
            intro heq; exfalso; apply hmd; ext u; fin_cases u
            · have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) heq; simpa [d2] using this
            · have := congrArg (fun f : Fin 2 →₀ ℕ => f 1) heq; simpa [d2] using this
            · exact hm2.trans hd2.symm
          · simp [zero_pow hm2]
        · intro h'; exact absurd hd h'
      rw [hsum] at hc; exact mem_support_iff.mp hd hc
    let q' : MvPolynomial (Fin 3) ℝ := ∑ d ∈ g'.support, monomial (d - Finsupp.single 2 1) (g'.coeff d)
    have hq'_hom : q'.IsHomogeneous n :=
      IsWeightedHomogeneous.sum _ _ _ fun d hd => isHomogeneous_monomial' _ _ n (by
        have hw : d 0 + d 1 + d 2 = n + 1 := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hg'_hom (mem_support_iff.mp hd)
        have h1 := hg'_supp d hd
        rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_three]
        simp; omega)
    have hg'_eq : g' = X 2 * q' := by
      conv_lhs => rw [g'.as_sum]
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun d hd => ?_
      rw [X, monomial_mul_monomial, one_mul]
      refine congrArg (fun e => monomial e (g'.coeff d)) (Finsupp.ext fun u => ?_)
      have h1 := hg'_supp d hd
      match u with | 0 => simp | 1 => simp | 2 => simp; omega
    refine ⟨τinv q', hτinv_hom n q' hq'_hom, ?_⟩
    have hback := congrArg τinv hg'_eq
    have hinvg : τinv g' = g := congrArg (fun f => f g) hτinv_τ
    rw [hinvg, map_mul] at hback
    simpa [τinv, g₀_R] using hback
  choose v' hv'_hom hv'_eq using hdiv_g0
  exact ⟨uR, v', huR_hom, hv'_hom, hv'_eq⟩

/-! ### Section 5: Case A (`p ∉ C₁`, `δ_p = 1`) & Case B (`p ∈ C₁`, `δ_p = 3`) Parity Obstructions -/

/-- Real subspace `{ h ∈ ℂ[u, v]_{n + d₂} | Im(h(0, 1)) = 0 }` of real dimension `2n + 2d₂ + 1`. -/
private def H2RankTwoSubspace (n d₂ : ℕ) : Submodule ℝ (MvPolynomial (Fin 2) ℂ) where
  carrier := { h | h.IsHomogeneous (n + d₂) ∧ (MvPolynomial.eval ![0, 1] h).im = 0 }
  add_mem' := fun {x y} hx hy => ⟨hx.1.add hy.1, by simp [hx.2, hy.2]⟩
  zero_mem' := ⟨isHomogeneous_zero' ℂ (n + d₂), by simp⟩
  smul_mem' := fun r {x} hx => ⟨by rw [real_smul_mvPoly_complex]; exact hx.1.C_mul (r : ℂ), by
    rw [real_smul_mvPoly_complex, map_mul, eval_C, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      hx.2]; ring⟩

private theorem finrank_H2RankTwoSubspace (n d₂ : ℕ) :
    Module.finrank ℝ (H2RankTwoSubspace n d₂) = 2 * n + 2 * d₂ + 1 := by
  let V : Submodule ℝ (MvPolynomial (Fin 2) ℂ) :=
    (homogeneousSubmodule (Fin 2) ℂ (n + d₂)).restrictScalars ℝ
  have hV_fin : Module.finrank ℝ V = 2 * (n + d₂ + 1) := by
    have h1 := Module.finrank_mul_finrank ℝ ℂ (homogeneousSubmodule (Fin 2) ℂ (n + d₂))
    rw [Complex.finrank_real_complex, finrank_homSubmodule_fin2 ℂ (n + d₂)] at h1; exact h1.symm
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_pos (by omega)
  let evIm : V →ₗ[ℝ] ℝ :=
    { toFun := fun h => (MvPolynomial.eval ![0, 1] h.val).im
      map_add' := fun x y => by simp
      map_smul' := fun r x => by
        change (MvPolynomial.eval ![0, 1] (r • x.val)).im = r * (MvPolynomial.eval ![0, 1] x.val).im
        rw [real_smul_mvPoly_complex, map_mul, eval_C]; simp }
  have hsurj : Function.Surjective evIm := fun r =>
    ⟨⟨C (Complex.I * (r : ℂ)) * X 1 ^ (n + d₂), (isHomogeneous_X_pow ℂ (1 : Fin 2) (n + d₂)).C_mul _⟩,
      by simp [evIm]⟩
  have hrk := evIm.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, Module.finrank_self, hV_fin] at hrk
  let e : H2RankTwoSubspace n d₂ ≃ₗ[ℝ] LinearMap.ker evIm :=
    { toFun := fun h => ⟨⟨h.val, h.property.1⟩, h.property.2⟩
      invFun := fun h => ⟨h.val.val, h.val.property, h.property⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [e.finrank_eq]; omega

set_option maxHeartbeats 600000 in
/-- **Case A (`p ∉ C₁`):** On a real plane with `φ = X₀² + X₁²`, `q(0, 0, 1) ≠ 0`,
`q(X₀, X₁, 0) = a' X₀² + b X₁²` (`a' ≠ 0, b ≠ 0, a' ≠ b`), and `(M 2).adjugate ≠ 0`,
an odd-degree primitive real cokernel `l₁` on `C₁ = {q = 0}` is impossible. -/
private theorem plane_odd_cokernel_impossible_caseA
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (Qmat : Matrix (Fin 3) (Fin 3) ℝ) (_ : Qmat.IsSymm)
    (a' b c_p0 : ℝ) (ha' : a' ≠ 0) (hb : b ≠ 0) (hab : a' ≠ b) (hc_p0 : c_p0 ≠ 0)
    (hQmat_22 : Qmat 2 2 = c_p0)
    (hQmat_res : ∀ x y : ℝ, (![x, y, 0] : Fin 3 → ℝ) ⬝ᵥ (Qmat *ᵥ ![x, y, 0]) = a' * x ^ 2 + b * y ^ 2)
    (hdet : ∀ x : Fin 3 → ℝ,
      (∑ r : Fin 3, x r • M r).det = (x ⬝ᵥ (Qmat *ᵥ x)) * (x 0 ^ 2 + x 1 ^ 2))
    (hM2_adj : (M 2).adjugate ≠ 0)
    (ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ)
    (hψ₁_deg : ∀ r, (ψ₁ r).IsHomogeneous 2)
    (hψ₁_ker : ∀ f : MvPolynomial (Fin 3) ℂ,
      eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) f = 0 ↔
        (∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j : ℂ) * X i * X j) ∣ f)
    (hψ₁_surj : ∀ m (p : MvPolynomial (Fin 2) ℝ), p.IsHomogeneous (2 * m) →
      ∃ f : MvPolynomial (Fin 3) ℝ, f.IsHomogeneous m ∧ eval₂Hom C ψ₁ f = p)
    (hψ₁_pts : ∀ x : Fin 3 → ℂ,
      MvPolynomial.eval x (∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j : ℂ) * X i * X j) = 0 →
      ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (ψ₁ r) = x r)
    (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ) (d₁ : ℕ)
    (hd₁_odd : d₁ % 2 = 1) (hl₁_prim : Primitive4 l₁)
    (hl₁_hom : ∀ j, (l₁ j).IsHomogeneous d₁)
    (hadj₁ : ∀ i j, (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j)
    (hl₁_ann : l₁ ᵥ* (∑ r : Fin 3, ψ₁ r • (M r).map C) = 0) : False := by
  let q_R : MvPolynomial (Fin 3) ℝ := ∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j) * X i * X j
  have hq_hom : q_R.IsHomogeneous 2 := by
    refine IsWeightedHomogeneous.sum _ _ _ fun i _ => IsWeightedHomogeneous.sum _ _ _ fun j _ => ?_
    rw [mul_assoc]; exact ((isHomogeneous_X ℝ i).mul (isHomogeneous_X ℝ j)).C_mul _
  have hq_eval (x : Fin 3 → ℝ) : MvPolynomial.eval x q_R = x ⬝ᵥ (Qmat *ᵥ x) := by
    simp [q_R, dotProduct, Matrix.mulVec, Finset.mul_sum, mul_comm, mul_left_comm]
  have hq_p0 : MvPolynomial.eval ![0, 0, 1] q_R = c_p0 := by
    rw [hq_eval, ← hQmat_22]; simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three]
  have hq_res (x y : ℝ) : MvPolynomial.eval ![x, y, 0] q_R = a' * x ^ 2 + b * y ^ 2 := by
    rw [hq_eval]; exact hQmat_res x y
  let A_R : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let φ_R : MvPolynomial (Fin 3) ℝ := X 0 ^ 2 + X 1 ^ 2
  let q_C : MvPolynomial (Fin 3) ℂ := q_R.map Complex.ofRealHom
  have hqC_eq : q_C = ∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j : ℂ) * X i * X j := by
    simp [q_C, q_R, map_sum, map_mul]
  let φ_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2
  have hqC_hom : q_C.IsHomogeneous 2 := fun d hd => by
    rw [coeff_map] at hd; exact hq_hom (fun h0 => hd (by simp [h0]))
  have hdet_R : A_R.det = q_R * φ_R := MvPolynomial.funext fun x => by
    have hm : (MvPolynomial.eval x).mapMatrix A_R = ∑ r : Fin 3, x r • M r := by
      ext i j; simp [A_R, RingHom.mapMatrix_apply, Matrix.sum_apply]
    rw [RingHom.map_det, hm, hdet x]; simp [φ_R, hq_eval]
  have hdet_C : A_C.det = q_C * φ_C := by
    let emb : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℂ := MvPolynomial.map Complex.ofRealHom
    have hmap : emb.mapMatrix A_R = A_C := by
      ext i j; simp [emb, A_R, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
    have h1 := congrArg emb hdet_R; rw [RingHom.map_det, hmap] at h1
    simpa [emb, q_C, φ_R, φ_C] using h1
  have hM2_det : (M 2).det = 0 := by
    have h := hdet ![0, 0, 1]; simp [Fin.sum_univ_three] at h; exact h
  obtain ⟨l_p, hlp_ne, hlp_ann, _, hlp_uniq⟩ := rankThree_left_ker_unique (M 2) hM2_det hM2_adj
  obtain ⟨c_p, k_p, l_p_poly, d₂, hl_p_prim, hl_p_hom, hl_p_eval, hfac_p, hl_p_ann⟩ :=
    extract_plus_line_cokernel M q_C hdet_C hM2_adj l_p hlp_ne hlp_ann hlp_uniq
  let π₁_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ψ₁
  let π₁_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom)
  let π_p : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psiPlus
  let A_p : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 2) ℂ) := π_p.mapMatrix A_C
  have hAp_eq : A_p = ∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
    ext i j; simp [A_p, π_p, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
  have hψ₁_ker' : ∀ f : MvPolynomial (Fin 3) ℂ, π₁_C f = 0 ↔ q_C ∣ f := fun f => by
    rw [hqC_eq]; exact hψ₁_ker f
  have hψ₁_pts' : ∀ x : Fin 3 → ℂ, MvPolynomial.eval x q_C = 0 →
      ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (ψ₁ r) = x r := fun x hx => by
    rw [hqC_eq] at hx; exact hψ₁_pts x hx
  have hq_prime : Prime q_C := by
    have hq01 : MvPolynomial.eval (![0, 0, 1] : Fin 3 → ℂ) q_C = (c_p0 : ℂ) := by
      rw [← hq_p0]
      have hc : (MvPolynomial.eval (![0, 0, 1] : Fin 3 → ℂ)).comp (MvPolynomial.map Complex.ofRealHom) =
          Complex.ofRealHom.comp (MvPolynomial.eval (![0, 0, 1] : Fin 3 → ℝ)) :=
        MvPolynomial.ringHom_ext (fun r => by simp) fun i => by fin_cases i <;> simp
      exact congrArg (fun g => g q_R) hc
    have hq0 : q_C ≠ 0 := fun h0 => by
      have := congrArg (MvPolynomial.eval (![0, 0, 1] : Fin 3 → ℂ)) h0
      rw [hq01, map_zero] at this; exact hc_p0 (Complex.ofReal_eq_zero.mp this)
    have hqu : ¬ IsUnit q_C := fun hu => by
      obtain ⟨α, _, hα⟩ := isUnit_mvPoly_eq_C hu
      have h0 := congrArg (MvPolynomial.eval (0 : Fin 3 → ℂ)) hα
      have h1 := congrArg (MvPolynomial.eval (![0, 0, 1] : Fin 3 → ℂ)) hα
      have hq00 : MvPolynomial.eval (0 : Fin 3 → ℂ) q_C = 0 := by simp [hqC_eq]
      rw [hq00] at h0; rw [hq01] at h1
      simp at h0 h1
      exact hc_p0 (Complex.ofReal_eq_zero.mp (h1.trans h0.symm))
    refine ⟨hq0, hqu, fun u v huv => ?_⟩
    have h0 := (hψ₁_ker' (u * v)).mpr huv; rw [map_mul] at h0
    rcases mul_eq_zero.mp h0 with hu0 | hv0
    · exact Or.inl ((hψ₁_ker' u).mp hu0)
    · exact Or.inr ((hψ₁_ker' v).mp hv0)
  have hq_res_C : ∀ t : ℂ, MvPolynomial.eval ![t, 1, 0] q_C = (a' : ℂ) * t ^ 2 + (b : ℂ) := by
    have hpoly : eval₂Hom C (![X 0, X 1, 0] : Fin 3 → MvPolynomial (Fin 2) ℝ) q_R =
        C a' * X 0 ^ 2 + C b * X 1 ^ 2 := MvPolynomial.funext fun z => by
      have hc : (MvPolynomial.eval z).comp (eval₂Hom C (![X 0, X 1, 0] : Fin 3 → MvPolynomial (Fin 2) ℝ)) =
          MvPolynomial.eval ![z 0, z 1, 0] :=
        MvPolynomial.ringHom_ext (fun r => by simp) fun i => by fin_cases i <;> simp
      rw [show MvPolynomial.eval z _ = MvPolynomial.eval ![z 0, z 1, 0] q_R from congrArg (fun g => g q_R) hc, hq_res]
      simp
    intro t
    have hC := congrArg (fun p => MvPolynomial.eval ![t, 1] (p.map Complex.ofRealHom)) hpoly
    have hcomp : (MvPolynomial.eval ![t, 1]).comp ((MvPolynomial.map Complex.ofRealHom).comp
        (eval₂Hom C (![X 0, X 1, 0] : Fin 3 → MvPolynomial (Fin 2) ℝ))) =
        (MvPolynomial.eval ![t, 1, 0]).comp (MvPolynomial.map Complex.ofRealHom) :=
      MvPolynomial.ringHom_ext (fun r => by simp) fun i => by fin_cases i <;> simp
    simpa [q_C] using (congrArg (fun g => g q_R) hcomp).symm.trans hC
  obtain ⟨w, hw2⟩ := IsAlgClosed.exists_pow_nat_eq (-(b : ℂ) / (a' : ℂ)) (by norm_num : 0 < 2)
  have ha'C : (a' : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ha'
  have hbC : (b : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hb
  have hw0 : w ≠ 0 := fun hz => by
    rw [hz, zero_pow (by norm_num)] at hw2
    exact hbC (by have := (div_eq_zero_iff.mp hw2.symm).resolve_right ha'C; exact neg_eq_zero.mp this)
  have hw2_mul : w ^ 2 * (a' : ℂ) = -(b : ℂ) := by rw [hw2, div_mul_cancel₀ _ ha'C]
  have hw_ne_I : w ≠ Complex.I := fun h => hab <| Complex.ofReal_injective <| by
    have h1 := hw2_mul; rw [h, Complex.I_sq] at h1; linear_combination -h1
  have hw_ne_negI : w ≠ -Complex.I := fun h => hab <| Complex.ofReal_injective <| by
    have h1 := hw2_mul; rw [h, neg_sq, Complex.I_sq] at h1; linear_combination -h1
  have hr_inj : Function.Injective (![w, -w, Complex.I, -Complex.I] : Fin 4 → ℂ) := by
    intro i j hij
    match i, j with
    | 0, 0 | 1, 1 | 2, 2 | 3, 3 => rfl
    | 0, 1 => exfalso; exact hw0 (by simp at hij; linear_combination hij / 2)
    | 0, 2 => exfalso; exact hw_ne_I (by simpa using hij)
    | 0, 3 => exfalso; exact hw_ne_negI (by simpa using hij)
    | 1, 0 => exfalso; exact hw0 (by simp at hij; linear_combination -hij / 2)
    | 1, 2 => exfalso; exact hw_ne_negI (by change -w = Complex.I at hij; linear_combination -hij)
    | 1, 3 => exfalso; exact hw_ne_I (by simpa using hij)
    | 2, 0 => exfalso; exact hw_ne_I (by simpa using hij.symm)
    | 2, 1 => exfalso; exact hw_ne_negI (by change Complex.I = -w at hij; linear_combination hij)
    | 2, 3 => exfalso; simp at hij; have him := congrArg Complex.im hij; norm_num at him
    | 3, 0 => exfalso; exact hw_ne_negI (by simpa using hij.symm)
    | 3, 1 => exfalso; exact hw_ne_I (by simpa using hij.symm)
    | 3, 2 => exfalso; simp at hij; have him := congrArg Complex.im hij; norm_num at him
  have hq_res_fac (t : ℂ) : MvPolynomial.eval ![t, 1, 0] q_C = (a' : ℂ) * (t - w) * (t - -w) := by
    rw [hq_res_C t]; calc (a' : ℂ) * t ^ 2 + (b : ℂ) = (a' : ℂ) * (t ^ 2 - (-(b : ℂ) / (a' : ℂ))) := by field_simp [ha'C]; ring
      _ = (a' : ℂ) * (t ^ 2 - w ^ 2) := by rw [← hw2]
      _ = _ := by ring
  have hq_not_dvd_φ : ¬ q_C ∣ φ_C := by
    rintro ⟨u, hu⟩
    have h := congrArg (MvPolynomial.eval (![w, 1, 0] : Fin 3 → ℂ)) hu
    rw [map_mul, hq_res_fac w] at h
    simp only [φ_C, sub_self, mul_zero, zero_mul, map_add, map_pow, eval_X, Matrix.cons_val_zero,
      Matrix.cons_val_one, one_pow] at h
    have h1 : (w ^ 2 + 1) * (a' : ℂ) = 0 := by rw [h, zero_mul]
    exact hab (Complex.ofReal_injective (by linear_combination h1 - hw2_mul))
  let S (n : ℕ) := homogeneousSubmodule (Fin 3) ℝ n
  let H1 (n : ℕ) := homogeneousSubmodule (Fin 2) ℝ (2 * n + d₁)
  let H2 (n : ℕ) := H2RankTwoSubspace n d₂
  have hfinH1 (n : ℕ) : Module.finrank ℝ (H1 n) = 2 * n + d₁ + 1 := finrank_homSubmodule_fin2 ℝ (2 * n + d₁)
  have hfinH2 (n : ℕ) : Module.finrank ℝ (H2 n) = 2 * n + 2 * d₂ + 1 := finrank_H2RankTwoSubspace n d₂
  have hπ₁_hom (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
      (π₁_R f).IsHomogeneous (2 * n) := by
    rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 + m 2 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π₁_R, map_mul, map_pow, eval₂Hom_X']
    have h := ((((hψ₁_deg 0).pow (m 0)).mul ((hψ₁_deg 1).pow (m 1))).mul ((hψ₁_deg 2).pow (m 2))).C_mul (f.coeff m)
    rwa [show 2 * m 0 + 2 * m 1 + 2 * m 2 = 2 * n by omega] at h
  have hπp_hom (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
      (π_p (f.map Complex.ofRealHom)).IsHomogeneous n := by
    rw [f.as_sum, map_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 + m 2 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
    rw [map_monomial, monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π_p, map_mul, map_pow, eval₂Hom_X']
    have h := ((((psiPlus_isHomogeneous 0).pow (m 0)).mul ((psiPlus_isHomogeneous 1).pow (m 1))).mul
      ((psiPlus_isHomogeneous 2).pow (m 2))).C_mul ((f.coeff m : ℝ) : ℂ)
    rwa [show 1 * m 0 + 1 * m 1 + 1 * m 2 = n by omega] at h
  have hπp_eval01 (f : MvPolynomial (Fin 3) ℝ) :
      MvPolynomial.eval ![0, 1] (π_p (f.map Complex.ofRealHom)) = (MvPolynomial.eval (![0, 0, 1] : Fin 3 → ℝ) f : ℂ) := by
    have hcomp : (MvPolynomial.eval (![0, 1] : Fin 2 → ℂ)).comp (π_p.comp (MvPolynomial.map Complex.ofRealHom)) =
        Complex.ofRealHom.comp (MvPolynomial.eval (![0, 0, 1] : Fin 3 → ℝ)) :=
      MvPolynomial.ringHom_ext (fun r => by simp [π_p]) fun i => by fin_cases i <;> simp [π_p, psiPlus]
    exact congrArg (fun g : MvPolynomial (Fin 3) ℝ →+* ℂ => g f) hcomp
  let Φ (n : ℕ) : (Fin 4 → S n) →ₗ[ℝ] (H1 n × H2 n) :=
    { toFun := fun v =>
        (⟨∑ j : Fin 4, π₁_R (v j).val * l₁ j,
          IsWeightedHomogeneous.sum _ _ _ fun j _ => (hπ₁_hom n _ (v j).property).mul (hl₁_hom j)⟩,
         ⟨∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j,
          ⟨IsWeightedHomogeneous.sum _ _ _ fun j _ => (hπp_hom n _ (v j).property).mul (hl_p_hom j), by
            simp only [map_sum, map_mul, hπp_eval01, hl_p_eval, Complex.im_sum, Complex.mul_im,
              Complex.ofReal_re, Complex.ofReal_im, mul_zero, zero_mul, add_zero, Finset.sum_const_zero]⟩⟩)
      map_add' := fun u v => Prod.ext (Subtype.ext (by simp [map_add, add_mul, Finset.sum_add_distrib]))
        (Subtype.ext (by simp [map_add, add_mul, Finset.sum_add_distrib]))
      map_smul' := fun r v => Prod.ext (Subtype.ext (by
          change (∑ j : Fin 4, π₁_R ((r • v j).val) * l₁ j) = r • ∑ j : Fin 4, π₁_R (v j).val * l₁ j
          simp only [π₁_R, Submodule.coe_smul_of_tower, MvPolynomial.smul_eq_C_mul, map_mul,
            eval₂Hom_C, Finset.mul_sum, mul_assoc]))
        (Subtype.ext (by
          change (∑ j : Fin 4, π_p (((r • v j).val).map Complex.ofRealHom) * l_p_poly j) =
            r • ∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j
          simp only [π_p, Submodule.coe_smul_of_tower, MvPolynomial.smul_eq_C_mul, real_smul_mvPoly_complex,
            map_mul, map_C, Complex.ofRealHom_eq_coe, eval₂Hom_C, Finset.mul_sum, mul_assoc])) }
  have hker_step (n : ℕ) (v : Fin 4 → S n) (hv : Φ n v = 0) :
      ∃ w : Fin 4 → MvPolynomial (Fin 3) ℝ,
        (∀ j, n = 0 → w j = 0) ∧ (∀ j, 0 < n → (w j).IsHomogeneous (n - 1)) ∧
        (fun j => (v j).val) = A_R *ᵥ w :=
    plane_ker_step_rank2 M q_C hqC_hom ψ₁ hψ₁_ker' c₁ k₁ l₁ hadj₁ c_p k_p l_p_poly hfac_p hdet_C hq_prime hq_not_dvd_φ
      n (fun j => (v j).val) (fun j => (v j).property) (congrArg (fun p => p.1.val) hv) (congrArg (fun p => p.2.val) hv)
  let Q (n : ℕ) := (H1 n × H2 n) ⧸ LinearMap.range (Φ n)
  have hfin_range (n : ℕ) : Module.finrank ℝ (LinearMap.range (Φ n)) = 4 * n + 4 := by
    have hSn_fd (m : ℕ) : FiniteDimensional ℝ (S m) :=
      Module.finite_of_finrank_pos (by have := finrank_homSubmodule_fin3 ℝ m; nlinarith)
    have hrk := (Φ n).finrank_range_add_finrank_ker
    have hdom : Module.finrank ℝ (Fin 4 → S n) = 4 * Module.finrank ℝ (S n) := by
      rw [Module.finrank_pi_fintype, Finset.sum_const, Finset.card_fin, smul_eq_mul]
    cases n with
    | zero =>
      have hker0 : LinearMap.ker (Φ 0) = ⊥ := by
        rw [eq_bot_iff]; intro v hv
        obtain ⟨w, hw0, _, hAw⟩ := hker_step 0 v hv
        have hw_zero : w = 0 := funext fun k => hw0 k rfl
        rw [hw_zero, Matrix.mulVec_zero] at hAw
        funext j; apply Subtype.ext; exact congrFun hAw j
      have hS0 : Module.finrank ℝ (S 0) = 1 := by
        have h := finrank_homSubmodule_fin3 ℝ 0; norm_num at h; omega
      rw [hdom, hS0, hker0, finrank_bot, add_zero] at hrk; omega
    | succ m =>
      have hAR_hom (i j : Fin 4) : (A_R i j).IsHomogeneous 1 := by
        simp only [A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
        refine IsWeightedHomogeneous.sum _ _ _ fun r _ => ?_; rw [mul_comm]; exact (isHomogeneous_X ℝ r).C_mul _
      let Amap : (Fin 4 → S m) →ₗ[ℝ] (Fin 4 → S (m + 1)) :=
        { toFun := fun w i => ⟨(A_R *ᵥ fun j => (w j).val) i,
            IsWeightedHomogeneous.sum _ _ _ fun j _ => by
              have hm := (hAR_hom i j).mul (w j).property; rwa [show 1 + m = m + 1 by omega] at hm⟩
          map_add' := fun u v => funext fun i => Subtype.ext (by simp [Matrix.mulVec, dotProduct, mul_add, Finset.sum_add_distrib])
          map_smul' := fun r v => funext fun i => Subtype.ext (by
            change (A_R *ᵥ fun j => (r • v j).val) i = r • (A_R *ᵥ fun j => (v j).val) i
            simp only [Submodule.coe_smul_of_tower, Matrix.mulVec, dotProduct,
              MvPolynomial.smul_eq_C_mul, Finset.mul_sum, mul_left_comm]) }
      have hAmap_inj : Function.Injective Amap := by
        rw [injective_iff_map_eq_zero]; intro w hw
        have hAw0 : A_R *ᵥ (fun j => (w j).val) = 0 := funext fun i => congrArg Subtype.val (congrFun hw i)
        have hdet0 : A_R.det ≠ 0 := by
          rw [hdet_R]; intro h0
          have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℝ)) h0
          simp [φ_R, hq_res] at this; exact ha' this
        have hmul : A_R.det • (fun j => (w j).val) = 0 := by
          rw [← Matrix.one_mulVec (fun j => (w j).val), ← Matrix.smul_mulVec, ← Matrix.adjugate_mul,
            ← Matrix.mulVec_mulVec, hAw0, Matrix.mulVec_zero]
        funext j; apply Subtype.ext; exact (mul_eq_zero.mp (congrFun hmul j)).resolve_left hdet0
      have hker_eq : LinearMap.ker (Φ (m + 1)) = LinearMap.range Amap := by
        apply le_antisymm
        · intro v hv
          obtain ⟨w, _, hwhom, hAw⟩ := hker_step (m + 1) v hv
          refine ⟨fun j => ⟨w j, hwhom j (Nat.succ_pos m)⟩, funext fun i => Subtype.ext (congrFun hAw i).symm⟩
        · rintro _ ⟨w, rfl⟩; change Φ (m + 1) (Amap w) = 0
          apply Prod.ext <;> apply Subtype.ext
          · change ∑ j : Fin 4, π₁_R ((A_R *ᵥ fun k => (w k).val) j) * l₁ j = 0
            have h1 (j : Fin 4) : π₁_R ((A_R *ᵥ fun k => (w k).val) j) =
                ∑ k : Fin 4, (∑ r : Fin 3, ψ₁ r • (M r).map C) j k * π₁_R (w k).val := by
              simp only [Matrix.mulVec, dotProduct, A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
                Matrix.map_apply, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₁_R]
            simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
            have hl := congrFun hl₁_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
            calc _ = (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, ψ₁ r • (M r).map C) j k) * π₁_R (w k).val := by
                  rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
              _ = 0 := by rw [hl, zero_mul]
          · change ∑ j : Fin 4, π_p (((A_R *ᵥ fun k => (w k).val) j).map Complex.ofRealHom) * l_p_poly j = 0
            have h1 (j : Fin 4) : π_p (((A_R *ᵥ fun k => (w k).val) j).map Complex.ofRealHom) =
                ∑ k : Fin 4, A_p j k * π_p ((w k).val.map Complex.ofRealHom) := by
              simp only [Matrix.mulVec, dotProduct, A_R, hAp_eq, Matrix.sum_apply, Matrix.smul_apply,
                smul_eq_mul, map_sum, map_mul, map_X, map_C, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π_p,
                Matrix.map_apply, RingHom.comp_apply]
            simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
            have hl := congrFun hl_p_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
            calc _ = (∑ j : Fin 4, l_p_poly j * A_p j k) * π_p ((w k).val.map Complex.ofRealHom) := by
                  rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
              _ = 0 := by rw [← hAp_eq] at hl; rw [hl, zero_mul]
      have hker_dim : Module.finrank ℝ (LinearMap.ker (Φ (m + 1))) = 4 * Module.finrank ℝ (S m) := by
        rw [hker_eq, LinearMap.finrank_range_of_inj hAmap_inj, Module.finrank_pi_fintype,
          Finset.sum_const, Finset.card_fin, smul_eq_mul]
      have hS_diff := finrank_homSubmodule_fin3 ℝ (m + 1)
      have hS_prev := finrank_homSubmodule_fin3 ℝ m
      rw [hdom, hker_dim] at hrk
      have : Module.finrank ℝ (S (m + 1)) = Module.finrank ℝ (S m) + (m + 2) := by nlinarith
      omega
  have hfin_prod (n : ℕ) : Module.finrank ℝ (H1 n × H2 n) = 4 * n + d₁ + 2 * d₂ + 2 := by
    have : FiniteDimensional ℝ (H1 n) := Module.finite_of_finrank_pos (by rw [hfinH1]; omega)
    have : FiniteDimensional ℝ (H2 n) := Module.finite_of_finrank_pos (by rw [hfinH2]; omega)
    rw [Module.finrank_prod, hfinH1, hfinH2]; omega
  have hd_ge2 : 2 ≤ d₁ + 2 * d₂ := by
    have : FiniteDimensional ℝ (H1 0) := Module.finite_of_finrank_pos (by rw [hfinH1]; omega)
    have : FiniteDimensional ℝ (H2 0) := Module.finite_of_finrank_pos (by rw [hfinH2]; omega)
    have hle := Submodule.finrank_le (LinearMap.range (Φ 0))
    rw [hfin_range 0, hfin_prod 0] at hle; omega
  have hfinQ (n : ℕ) : Module.finrank ℝ (Q n) = d₁ + 2 * d₂ - 2 := by
    have : FiniteDimensional ℝ (H1 n) := Module.finite_of_finrank_pos (by rw [hfinH1]; omega)
    have : FiniteDimensional ℝ (H2 n) := Module.finite_of_finrank_pos (by rw [hfinH2]; omega)
    have hq := Submodule.finrank_quotient_add_finrank (LinearMap.range (Φ n))
    change Module.finrank ℝ (Q n) + Module.finrank ℝ (LinearMap.range (Φ n)) = Module.finrank ℝ (H1 n × H2 n) at hq
    rw [hfin_prod n, hfin_range n] at hq; omega
  let mulW (g : S 1) (n : ℕ) : (H1 n × H2 n) →ₗ[ℝ] (H1 (n + 1) × H2 (n + 1)) :=
    { toFun := fun p =>
        (⟨π₁_R g.val * p.1.val, by
          have hm := (hπ₁_hom 1 g.val g.property).mul p.1.property
          change (π₁_R g.val * p.1.val).IsHomogeneous (2 * (n + 1) + d₁)
          rwa [show 2 * 1 + (2 * n + d₁) = 2 * (n + 1) + d₁ by omega] at hm⟩,
         ⟨π_p (g.val.map Complex.ofRealHom) * p.2.val,
          ⟨by have hm := (hπp_hom 1 g.val g.property).mul p.2.property.1
              rwa [show 1 + (n + d₂) = (n + 1) + d₂ by omega] at hm,
           by rw [map_mul, hπp_eval01, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
                p.2.property.2]; ring⟩⟩)
      map_add' := fun x y => Prod.ext (Subtype.ext (by simp [mul_add])) (Subtype.ext (by simp [mul_add]))
      map_smul' := fun r x => Prod.ext (Subtype.ext (by
          change π₁_R g.val * (r • x.1.val) = r • (π₁_R g.val * x.1.val)
          rw [MvPolynomial.smul_eq_C_mul, MvPolynomial.smul_eq_C_mul]; ring))
        (Subtype.ext (by
          change π_p (g.val.map Complex.ofRealHom) * (r • x.2.val) = r • (π_p (g.val.map Complex.ofRealHom) * x.2.val)
          rw [real_smul_mvPoly_complex, real_smul_mvPoly_complex]; ring)) }
  have hmulW_range (g : S 1) (n : ℕ) :
      LinearMap.range (Φ n) ≤ Submodule.comap (mulW g n) (LinearMap.range (Φ (n + 1))) := by
    rintro _ ⟨v, rfl⟩
    refine ⟨fun j => ⟨g.val * (v j).val, by rw [show n + 1 = 1 + n by omega]; exact g.property.mul (v j).property⟩, ?_⟩
    apply Prod.ext <;> apply Subtype.ext
    · change ∑ j, π₁_R (g.val * (v j).val) * l₁ j = π₁_R g.val * ∑ j, π₁_R (v j).val * l₁ j
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, mul_assoc]
    · change ∑ j, π_p ((g.val * (v j).val).map Complex.ofRealHom) * l_p_poly j =
        π_p (g.val.map Complex.ofRealHom) * ∑ j, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, map_mul, mul_assoc]
  let μ (g : S 1) (n : ℕ) : Q n →ₗ[ℝ] Q (n + 1) :=
    Submodule.mapQ (LinearMap.range (Φ n)) (LinearMap.range (Φ (n + 1))) (mulW g n) (hmulW_range g n)
  have hμ_comm (g h : S 1) (n : ℕ) : (μ g (n + 1)).comp (μ h n) = (μ h (n + 1)).comp (μ g n) := by
    apply Submodule.linearMap_qext; ext p
    · change Submodule.Quotient.mk _ = Submodule.Quotient.mk _; congr 1; apply Prod.ext <;> apply Subtype.ext <;> simp [mulW]; ring
    · change Submodule.Quotient.mk _ = Submodule.Quotient.mk _; congr 1; apply Prod.ext <;> apply Subtype.ext <;> simp [mulW]; ring
  let coordS (r : Fin 3) : S 1 := ⟨X r, isHomogeneous_X ℝ r⟩
  have hμ2_inj (n : ℕ) : Function.Injective (μ (coordS 2) n) := by
    rw [injective_iff_map_eq_zero]; intro qx hqx
    obtain ⟨w', rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    rw [Submodule.Quotient.mk_eq_zero]
    obtain ⟨v, hv⟩ := (Submodule.Quotient.mk_eq_zero _).mp hqx
    have hv1 : ∑ j : Fin 4, π₁_R (v j).val * l₁ j = π₁_R (X 2 - C (0 : ℝ) * X 1) * w'.1.val := by
      have h1 := congrArg (fun p : H1 (n + 1) × H2 (n + 1) => p.1.val) hv
      simpa [Φ, mulW, coordS] using h1
    have hv2 : ∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j =
        π_p ((X 2 - C (0 : ℝ) * X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w'.2.val := by
      have h2 := congrArg (fun p : H1 (n + 1) × H2 (n + 1) => p.2.val) hv
      simpa [Φ, mulW, coordS] using h2
    obtain ⟨uR, v', _, hv'_hom, hv'_eq⟩ :=
      plane_line_div_step_rank2 M q_C hqC_hom 0 ψ₁ hψ₁_pts' c₁ k₁ l₁ hadj₁ c_p k_p l_p_poly hfac_p hdet_C
        (a' : ℂ) ha'C w (-w) hr_inj (by simpa using hq_res_fac) n (fun j => (v j).val) (fun j => (v j).property)
        w'.1.val w'.2.val hv1 hv2
    refine ⟨fun j => ⟨v' j, hv'_hom j⟩, ?_⟩
    have hπ₁_nz : π₁_R (X 2) ≠ 0 := fun h0 => by
      have h1 : π₁_C (X 2) = 0 := by
        have hc : π₁_C.comp (MvPolynomial.map Complex.ofRealHom) = (MvPolynomial.map Complex.ofRealHom).comp π₁_R :=
          MvPolynomial.ringHom_ext (fun r => by simp [π₁_C, π₁_R]) (fun r => by simp [π₁_C, π₁_R])
        have h2 := congrArg (fun g => g (X 2)) hc
        rw [RingHom.comp_apply, RingHom.comp_apply, map_X, h0, map_zero] at h2; exact h2
      obtain ⟨q, hq⟩ := (hψ₁_ker' (X 2)).mp h1
      have hq0 : q ≠ 0 := fun hz => X_ne_zero (2 : Fin 3) (by rw [hq, hz, mul_zero])
      obtain ⟨da, db, hab', hda, _⟩ := isHomogeneous_of_mul' hq_prime.ne_zero hq0 (by rw [← hq]; exact isHomogeneous_X ℂ 2)
      have := isHomogeneous_unique' hq_prime.ne_zero hda hqC_hom; omega
    have hπp_nz : π_p ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ≠ 0 := by
      simp [π_p, psiPlus]
    have hsum_Au1 : ∑ j : Fin 4, π₁_R ((A_R *ᵥ uR) j) * l₁ j = 0 := by
      have h1 (j : Fin 4) : π₁_R ((A_R *ᵥ uR) j) = ∑ k : Fin 4, (∑ r : Fin 3, ψ₁ r • (M r).map C) j k * π₁_R (uR k) := by
        simp only [Matrix.mulVec, dotProduct, A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
          Matrix.map_apply, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₁_R]
      simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
      have hl := congrFun hl₁_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
      calc _ = (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, ψ₁ r • (M r).map C) j k) * π₁_R (uR k) := by
            rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = 0 := by rw [hl, zero_mul]
    have hsum_Au2 : ∑ j : Fin 4, π_p (((A_R *ᵥ uR) j).map Complex.ofRealHom) * l_p_poly j = 0 := by
      have h1 (j : Fin 4) : π_p (((A_R *ᵥ uR) j).map Complex.ofRealHom) =
          ∑ k : Fin 4, A_p j k * π_p ((uR k).map Complex.ofRealHom) := by
        simp only [Matrix.mulVec, dotProduct, A_R, hAp_eq, Matrix.sum_apply, Matrix.smul_apply,
          smul_eq_mul, map_sum, map_mul, map_X, map_C, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π_p,
          Matrix.map_apply, RingHom.comp_apply]
      simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
      have hl := congrFun hl_p_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
      calc _ = (∑ j : Fin 4, l_p_poly j * A_p j k) * π_p ((uR k).map Complex.ofRealHom) := by
            rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = 0 := by rw [← hAp_eq] at hl; rw [hl, zero_mul]
    apply Prod.ext <;> apply Subtype.ext
    · apply mul_left_cancel₀ hπ₁_nz
      change π₁_R (X 2) * ∑ j : Fin 4, π₁_R (v' j) * l₁ j = π₁_R (X 2) * w'.1.val
      have hv1' : ∑ j : Fin 4, π₁_R (v j).val * l₁ j = π₁_R (X 2) * w'.1.val := by simpa using hv1
      rw [← hv1', ← sub_zero (∑ j, π₁_R (v j).val * l₁ j), ← hsum_Au1, ← Finset.sum_sub_distrib, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      have h := congrArg π₁_R (hv'_eq j); simp only [map_sub, map_mul, map_zero, zero_mul, sub_zero] at h
      linear_combination -l₁ j * h
    · apply mul_left_cancel₀ hπp_nz
      change π_p ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
          ∑ j : Fin 4, π_p ((v' j).map Complex.ofRealHom) * l_p_poly j =
        π_p ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w'.2.val
      have hv2' : ∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j =
          π_p ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w'.2.val := by simpa using hv2
      rw [← hv2', ← sub_zero (∑ j, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j), ← hsum_Au2,
        ← Finset.sum_sub_distrib, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      have h := congrArg (fun f => π_p (f.map Complex.ofRealHom)) (hv'_eq j)
      simp only [map_sub, map_mul, map_zero, zero_mul, sub_zero] at h; linear_combination -l_p_poly j * h
  have hQ_fd (n : ℕ) : FiniteDimensional ℝ (Q n) :=
    Module.finite_of_finrank_pos (by rw [hfinQ n]; omega)
  let μ2_equiv (n : ℕ) : Q n ≃ₗ[ℝ] Q (n + 1) :=
    letI : FiniteDimensional ℝ (Q n) := hQ_fd n
    letI : FiniteDimensional ℝ (Q (n + 1)) := hQ_fd (n + 1)
    LinearEquiv.ofBijective (μ (coordS 2) n)
      ⟨hμ2_inj n, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (by rw [hfinQ n, hfinQ (n + 1)])).mp (hμ2_inj n)⟩
  let e : ∀ n : ℕ, Q 0 ≃ₗ[ℝ] Q n := Nat.rec (LinearEquiv.refl ℝ (Q 0)) fun n en => en.trans (μ2_equiv n)
  let Top (r : Fin 3) : Module.End ℝ (Q 0) := (μ2_equiv 0).symm.toLinearMap.comp (μ (coordS r) 0)
  have he_Top (r : Fin 3) (n : ℕ) (x : Q 0) : e (n + 1) (Top r x) = μ (coordS r) n (e n x) := by
    induction n with
    | zero => exact (μ2_equiv 0).apply_symm_apply _
    | succ m ih =>
      change μ (coordS 2) (m + 1) (e (m + 1) (Top r x)) = μ (coordS r) (m + 1) (μ (coordS 2) m (e m x))
      rw [ih]; exact congrArg (fun L : Q m →ₗ[ℝ] Q (m + 2) => L (e m x)) (hμ_comm (coordS 2) (coordS r) m)
  have hTop2 : Top 2 = 1 := LinearMap.ext fun x => (μ2_equiv 0).symm_apply_apply x
  have hTop_comm (r s : Fin 3) : Top r ∘ₗ Top s = Top s ∘ₗ Top r := by
    apply LinearMap.ext; intro x; apply (e 2).injective
    change e (1 + 1) (Top r (Top s x)) = e (1 + 1) (Top s (Top r x))
    rw [he_Top r 1, he_Top s 1]
    change μ (coordS r) 1 (e (0 + 1) (Top s x)) = μ (coordS s) 1 (e (0 + 1) (Top r x))
    rw [he_Top s 0, he_Top r 0]
    exact congrArg (fun L : Q 0 →ₗ[ℝ] Q 2 => L x) (hμ_comm (coordS r) (coordS s) 0)
  -- Nilpotency 1: S_φ = Top 0 ^ 2 + Top 1 ^ 2 satisfies S_φ ^ N₁ = 0
  let S_φ : Module.End ℝ (Q 0) := Top 0 ^ 2 + Top 1 ^ 2
  have hφ2_R : φ_R.IsHomogeneous 2 :=
    ((isHomogeneous_X ℝ (0 : Fin 3)).pow 2).add ((isHomogeneous_X ℝ (1 : Fin 3)).pow 2)
  have hφ_pow_act : ∀ (k : ℕ) (w' : H1 0 × H2 0),
      e (2 * k) ((S_φ ^ k) (Submodule.Quotient.mk w')) =
        Submodule.Quotient.mk
          (⟨π₁_R (φ_R ^ k) * w'.1.val, by
            have hm := (hπ₁_hom (2 * k) _ (by simpa [mul_comm] using hφ2_R.pow k)).mul w'.1.property
            change (π₁_R (φ_R ^ k) * w'.1.val).IsHomogeneous (2 * (2 * k) + d₁)
            rwa [show 2 * (2 * k) + (2 * 0 + d₁) = 2 * (2 * k) + d₁ by omega] at hm⟩,
           ⟨if k = 0 then w'.2.val else 0, by
            split_ifs with hk
            · subst hk; exact w'.2.property
            · exact ⟨isHomogeneous_zero' ℂ _, by simp⟩⟩) := by
    intro k; induction k with
    | zero => intro w'; simp only [pow_zero, one_apply_eq_self, map_one, one_mul, ↓reduceIte]; rfl
    | succ k ih =>
      intro w'; rw [pow_succ', mul_apply_eq_comp]
      have hstep (x : Q 0) : e (2 * (k + 1)) (S_φ x) =
          μ (coordS 0) (2 * k + 1) (μ (coordS 0) (2 * k) (e (2 * k) x)) +
          μ (coordS 1) (2 * k + 1) (μ (coordS 1) (2 * k) (e (2 * k) x)) := by
        simp only [S_φ, LinearMap.add_apply, map_add, sq, mul_apply_eq_comp]
        change e ((2 * k + 1) + 1) (Top 0 (Top 0 x)) + e ((2 * k + 1) + 1) (Top 1 (Top 1 x)) = _
        rw [he_Top 0 (2 * k + 1), he_Top 0 (2 * k), he_Top 1 (2 * k + 1), he_Top 1 (2 * k)]
      rw [hstep, ih w']
      change Submodule.Quotient.mk _ + Submodule.Quotient.mk _ = Submodule.Quotient.mk _
      rw [← Submodule.Quotient.mk_add]; congr 1; apply Prod.ext <;> apply Subtype.ext
      · change π₁_R (X 0) * (π₁_R (X 0) * (π₁_R (φ_R ^ k) * w'.1.val)) +
            π₁_R (X 1) * (π₁_R (X 1) * (π₁_R (φ_R ^ k) * w'.1.val)) =
          π₁_R (φ_R ^ (k + 1)) * w'.1.val
        rw [pow_succ', map_mul]; simp only [φ_R, map_add, map_pow]; ring
      · have h0 : π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
            π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 = 0 := by
          simp [π_p, psiPlus, mul_pow, ← map_pow, Complex.I_sq]
        simp only [Nat.succ_ne_zero, ↓reduceIte]
        set y := if k = 0 then w'.2.val else (0 : MvPolynomial (Fin 2) ℂ)
        change π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
              (π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * y) +
            π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
              (π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * y) = 0
        calc _ = (π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
              π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2) * y := by ring
          _ = 0 := by rw [h0, zero_mul]
  obtain ⟨M₁, hM₁⟩ := primitive4_bezout_hom l₁ d₁ hl₁_prim hl₁_hom
  let N₁ := M₁ + 2
  have hnil_φ : S_φ ^ N₁ = 0 := by
    apply LinearMap.ext; intro qx; obtain ⟨w', rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    apply (e (2 * N₁)).injective
    rw [LinearMap.zero_apply, map_zero, hφ_pow_act N₁ w', Submodule.Quotient.mk_eq_zero]
    have hφ_hom : (φ_R ^ (N₁ - 1)).IsHomogeneous (2 * (N₁ - 1)) := by simpa [mul_comm] using hφ2_R.pow (N₁ - 1)
    have htarget_hom : (π₁_R (φ_R ^ (N₁ - 1)) * w'.1.val).IsHomogeneous (4 * (N₁ - 1) + d₁) := by
      have hm := (hπ₁_hom (2 * (N₁ - 1)) _ hφ_hom).mul w'.1.property
      rwa [show 2 * (2 * (N₁ - 1)) + (2 * 0 + d₁) = 4 * (N₁ - 1) + d₁ by omega] at hm
    obtain ⟨f, hf_hom, hf_sum⟩ := hM₁ (4 * (N₁ - 1)) (by omega) _ htarget_hom
    choose u hu_hom hu_eq using fun j => hψ₁_surj (2 * (N₁ - 1)) (f j)
      (by rw [show 2 * (2 * (N₁ - 1)) = 4 * (N₁ - 1) by omega]; exact hf_hom j)
    refine ⟨fun j => ⟨φ_R * u j, by have hm := hφ2_R.mul (hu_hom j); rwa [show 2 + 2 * (N₁ - 1) = 2 * N₁ by omega] at hm⟩, ?_⟩
    apply Prod.ext <;> apply Subtype.ext
    · change ∑ j : Fin 4, π₁_R (φ_R * u j) * l₁ j = π₁_R (φ_R ^ N₁) * w'.1.val
      have hu_eq' (j : Fin 4) : π₁_R (u j) = f j := hu_eq j
      simp_rw [map_mul, hu_eq', mul_assoc, ← Finset.mul_sum, hf_sum, ← mul_assoc, ← map_mul, ← pow_succ']
      rw [show N₁ - 1 + 1 = N₁ by omega]
    · simp only [show N₁ ≠ 0 by omega, ↓reduceIte]
      change ∑ j : Fin 4, π_p ((φ_R * u j).map Complex.ofRealHom) * l_p_poly j = 0
      refine Finset.sum_eq_zero fun j _ => ?_
      have h0 : π_p (φ_R.map Complex.ofRealHom) = 0 := by
        have h1 : φ_R.map Complex.ofRealHom = (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 3) ℂ) := by simp [φ_R]
        rw [h1]; exact psiPlus_phi_zero
      rw [map_mul, map_mul, h0, zero_mul, zero_mul]
  -- Nilpotency 2: S_q = ∑ i j, Qmat i j • (Top i ∘ₗ Top j) satisfies S_q ^ N₂ = 0
  let S_q : Module.End ℝ (Q 0) := ∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • (Top i ∘ₗ Top j)
  have hq_pow_act : ∀ (k : ℕ) (w' : H1 0 × H2 0),
      e (2 * k) ((S_q ^ k) (Submodule.Quotient.mk w')) =
        Submodule.Quotient.mk
          (⟨if k = 0 then w'.1.val else 0, by
            split_ifs with hk
            · subst hk; exact w'.1.property
            · exact isHomogeneous_zero' ℝ _⟩,
           ⟨π_p ((q_R ^ k).map Complex.ofRealHom) * w'.2.val,
            ⟨by have hm := (hπp_hom (2 * k) _ (by simpa [mul_comm] using hq_hom.pow k)).mul w'.2.property.1
                rwa [show 2 * k + (0 + d₂) = 2 * k + d₂ by omega] at hm,
             by rw [map_mul, hπp_eval01, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
                  w'.2.property.2]; ring⟩⟩) := by
    intro k; induction k with
    | zero => intro w'; simp only [pow_zero, one_apply_eq_self, map_one, one_mul, ↓reduceIte]; rfl
    | succ k ih =>
      intro w'; rw [pow_succ', mul_apply_eq_comp]
      have hstep (x : Q 0) : e (2 * (k + 1)) (S_q x) =
          ∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • (μ (coordS i) (2 * k + 1) (μ (coordS j) (2 * k) (e (2 * k) x))) := by
        simp only [S_q, LinearMap.sum_apply, LinearMap.smul_apply, map_sum, map_smul, LinearMap.comp_apply]
        refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
        congr 1; change e ((2 * k + 1) + 1) (Top i (Top j x)) = _
        rw [he_Top i (2 * k + 1), he_Top j (2 * k)]
      rw [hstep, ih w']
      have hq1_zero : π₁_R q_R = 0 := by
        apply MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
        rw [map_zero]
        have hc : π₁_C.comp (MvPolynomial.map Complex.ofRealHom) = (MvPolynomial.map Complex.ofRealHom).comp π₁_R :=
          MvPolynomial.ringHom_ext (fun r => by simp [π₁_C, π₁_R]) (fun r => by simp [π₁_C, π₁_R])
        have h1 : (π₁_R q_R).map Complex.ofRealHom = π₁_C q_C := (congrArg (fun g => g q_R) hc).symm
        rw [h1]; exact (hψ₁_ker' q_C).mpr dvd_rfl
      have hmk_sum : ∀ (f : Fin 3 → Fin 3 → H1 (2 * (k + 1)) × H2 (2 * (k + 1))),
          (∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • (Submodule.Quotient.mk (f i j) : Q (2 * (k + 1)))) =
            Submodule.Quotient.mk (∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • f i j) := by
        intro f
        change (∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • (LinearMap.range (Φ (2 * (k + 1)))).mkQ (f i j)) =
          (LinearMap.range (Φ (2 * (k + 1)))).mkQ (∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • f i j)
        simp only [map_sum, map_smul]
      change ∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • Submodule.Quotient.mk _ = Submodule.Quotient.mk _
      rw [hmk_sum]; congr 1; apply Prod.ext <;> apply Subtype.ext
      · simp only [Nat.succ_ne_zero, ↓reduceIte, Prod.fst_sum, Prod.smul_fst, Submodule.coe_sum,
          Submodule.coe_smul_of_tower]
        set y := if k = 0 then w'.1.val else (0 : MvPolynomial (Fin 2) ℝ)
        calc ∑ i : Fin 3, ∑ j : Fin 3, Qmat i j • (π₁_R (X i) * (π₁_R (X j) * y))
            = (∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j) * π₁_R (X i) * π₁_R (X j)) * y := by
              rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun i _ => ?_
              rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => ?_
              rw [MvPolynomial.smul_eq_C_mul]; ring
          _ = π₁_R q_R * y := by simp [q_R, π₁_R, map_sum, map_mul]
          _ = 0 := by rw [hq1_zero, zero_mul]
      · simp only [Prod.snd_sum, Prod.smul_snd, Submodule.coe_sum, Submodule.coe_smul_of_tower]
        calc ∑ i : Fin 3, ∑ j : Fin 3, Qmat i j •
              (π_p ((X i : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
                (π_p ((X j : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * (π_p ((q_R ^ k).map Complex.ofRealHom) * w'.2.val)))
            = (∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j : ℂ) * π_p (X i) * π_p (X j)) *
                (π_p ((q_R ^ k).map Complex.ofRealHom) * w'.2.val) := by
              rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun i _ => ?_
              rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => ?_
              rw [real_smul_mvPoly_complex]; simp [map_X]; ring
          _ = π_p (q_R.map Complex.ofRealHom) * (π_p ((q_R ^ k).map Complex.ofRealHom) * w'.2.val) := by
              simp [q_R, π_p, map_sum, map_mul]
          _ = π_p ((q_R ^ (k + 1)).map Complex.ofRealHom) * w'.2.val := by
              rw [pow_succ', map_mul, map_mul, mul_assoc]
  obtain ⟨M₂, hM₂⟩ := real_bezout_plus l_p l_p_poly d₂ hl_p_prim hl_p_hom hl_p_eval
  let N₂ := M₂ + 2
  have hnil_q : S_q ^ N₂ = 0 := by
    apply LinearMap.ext; intro qx; obtain ⟨w', rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    apply (e (2 * N₂)).injective
    rw [LinearMap.zero_apply, map_zero, hq_pow_act N₂ w', Submodule.Quotient.mk_eq_zero]
    have hq_pow_hom : (q_R ^ (N₂ - 1)).IsHomogeneous (2 * (N₂ - 1)) := by simpa [mul_comm] using hq_hom.pow (N₂ - 1)
    have htarget_hom : (π_p ((q_R ^ (N₂ - 1)).map Complex.ofRealHom) * w'.2.val).IsHomogeneous (2 * (N₂ - 1) + d₂) := by
      have hm := (hπp_hom (2 * (N₂ - 1)) _ hq_pow_hom).mul w'.2.property.1
      rwa [show 2 * (N₂ - 1) + (0 + d₂) = 2 * (N₂ - 1) + d₂ by omega] at hm
    have htarget_real : (MvPolynomial.eval ![0, 1] (π_p ((q_R ^ (N₂ - 1)).map Complex.ofRealHom) * w'.2.val)).im = 0 := by
      rw [map_mul, hπp_eval01, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, w'.2.property.2]; ring
    obtain ⟨u, hu_hom, hu_sum⟩ := hM₂ (2 * (N₂ - 1)) (by omega) _ htarget_hom htarget_real
    refine ⟨fun j => ⟨q_R * u j, by have hm := hq_hom.mul (hu_hom j); rwa [show 2 + 2 * (N₂ - 1) = 2 * N₂ by omega] at hm⟩, ?_⟩
    apply Prod.ext <;> apply Subtype.ext
    · simp only [show N₂ ≠ 0 by omega, ↓reduceIte]
      change ∑ j : Fin 4, π₁_R (q_R * u j) * l₁ j = 0
      have hq1_zero : π₁_R q_R = 0 := by
        apply MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective; rw [map_zero]
        have hc : π₁_C.comp (MvPolynomial.map Complex.ofRealHom) = (MvPolynomial.map Complex.ofRealHom).comp π₁_R :=
          MvPolynomial.ringHom_ext (fun r => by simp [π₁_C, π₁_R]) (fun r => by simp [π₁_C, π₁_R])
        have h1 : (π₁_R q_R).map Complex.ofRealHom = π₁_C q_C := (congrArg (fun g => g q_R) hc).symm
        rw [h1]; exact (hψ₁_ker' q_C).mpr dvd_rfl
      refine Finset.sum_eq_zero fun j _ => by rw [map_mul, hq1_zero, zero_mul, zero_mul]
    · change ∑ j : Fin 4, π_p ((q_R * u j).map Complex.ofRealHom) * l_p_poly j =
        π_p ((q_R ^ N₂).map Complex.ofRealHom) * w'.2.val
      have hu_sum' : ∑ j : Fin 4, π_p ((u j).map Complex.ofRealHom) * l_p_poly j =
          π_p ((q_R ^ (N₂ - 1)).map Complex.ofRealHom) * w'.2.val := hu_sum
      calc ∑ j : Fin 4, π_p ((q_R * u j).map Complex.ofRealHom) * l_p_poly j
          = π_p (q_R.map Complex.ofRealHom) * ∑ j : Fin 4, π_p ((u j).map Complex.ofRealHom) * l_p_poly j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, map_mul, mul_assoc]
        _ = π_p (q_R.map Complex.ofRealHom) * (π_p ((q_R ^ (N₂ - 1)).map Complex.ofRealHom) * w'.2.val) := by rw [hu_sum']
        _ = π_p ((q_R * q_R ^ (N₂ - 1)).map Complex.ofRealHom) * w'.2.val := by rw [← mul_assoc, ← map_mul, ← map_mul]
        _ = π_p ((q_R ^ N₂).map Complex.ofRealHom) * w'.2.val := by rw [← pow_succ', show N₂ - 1 + 1 = N₂ by omega]
  -- Common real eigenvector on odd-dimensional Q 0 gives immediate contradiction!
  have : FiniteDimensional ℝ (Q 0) := hQ_fd 0
  have hoddQ : Module.finrank ℝ (Q 0) % 2 = 1 := by rw [hfinQ 0]; omega
  obtain ⟨r, v, hv_ne, hv_eig⟩ := exists_common_real_eigenvector 3 hoddQ Top hTop_comm
  have hr2 : r 2 = 1 := by
    have h1 := hv_eig 2; rw [hTop2, one_apply_eq_self] at h1
    have h2 : (r 2 - 1) • v = 0 := by rw [sub_smul, one_smul, ← h1, sub_self]
    exact sub_eq_zero.mp ((smul_eq_zero.mp h2).resolve_right hv_ne)
  have hSφ_v : S_φ v = (r 0 ^ 2 + r 1 ^ 2) • v := by
    simp only [S_φ, LinearMap.add_apply, sq, mul_apply_eq_comp, hv_eig, map_smul, smul_smul, add_smul]
  have hpow_act (L : Module.End ℝ (Q 0)) (lam : ℝ) (hL : L v = lam • v) (m : ℕ) : (L ^ m) v = (lam ^ m) • v := by
    induction m with
    | zero => simp
    | succ m ih => rw [pow_succ', mul_apply_eq_comp, ih, map_smul, hL, smul_smul, ← pow_succ]
  have hφ_ev0 : r 0 ^ 2 + r 1 ^ 2 = 0 := by
    have h := hpow_act S_φ _ hSφ_v N₁; rw [hnil_φ, LinearMap.zero_apply] at h
    exact eq_zero_of_pow_eq_zero ((smul_eq_zero.mp h.symm).resolve_right hv_ne)
  have hr0 : r 0 = 0 := sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (r 0), sq_nonneg (r 1)])
  have hr1 : r 1 = 0 := sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (r 0), sq_nonneg (r 1)])
  have hSq_v : S_q v = c_p0 • v := by
    simp only [S_q, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply, hv_eig, map_smul, smul_smul]
    have hsum : ∑ i : Fin 3, ∑ j : Fin 3, Qmat i j * (r j * r i) = c_p0 := by
      simp [Fin.sum_univ_three, hr0, hr1, hr2, hQmat_22]
    calc ∑ i : Fin 3, ∑ j : Fin 3, (Qmat i j * (r j * r i)) • v
        = ∑ i : Fin 3, (∑ j : Fin 3, Qmat i j * (r j * r i)) • v :=
          Finset.sum_congr rfl fun i _ => Finset.sum_smul.symm
      _ = (∑ i : Fin 3, ∑ j : Fin 3, Qmat i j * (r j * r i)) • v := Finset.sum_smul.symm
      _ = c_p0 • v := by rw [hsum]
  have hq_ev0 : c_p0 = 0 := by
    have h := hpow_act S_q _ hSq_v N₂; rw [hnil_q, LinearMap.zero_apply] at h
    exact eq_zero_of_pow_eq_zero ((smul_eq_zero.mp h.symm).resolve_right hv_ne)
  exact hc_p0 hq_ev0

/-! #### Jet-coefficient helpers for Case B (`p ∈ C₁`, `δ_p = 3`) -/

private def jet0 {K : Type*} [Field K] (m : ℕ) (p : MvPolynomial (Fin 2) K) : K :=
  p.coeff (Finsupp.single 1 m)

private def jet1 {K : Type*} [Field K] (m : ℕ) (p : MvPolynomial (Fin 2) K) : K :=
  p.coeff (Finsupp.single 0 1 + Finsupp.single 1 (m - 1))

private theorem jet0_eq_eval01 {K : Type*} [Field K] {m : ℕ} {p : MvPolynomial (Fin 2) K}
    (hp : p.IsHomogeneous m) : jet0 m p = MvPolynomial.eval ![0, 1] p := by
  classical
  conv_rhs => rw [p.as_sum, map_sum]
  dsimp [jet0]
  by_cases hm : Finsupp.single (1 : Fin 2) m ∈ p.support
  · rw [Finset.sum_eq_single (Finsupp.single 1 m)]
    · rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]; simp
    · intro d hd hne
      have hdeg : d 0 + d 1 = m := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hd)
      have hd0 : d 0 ≠ 0 := fun hz => hne (Finsupp.ext fun a => by
        match a with | 0 => simp [hz] | 1 => simp; omega)
      rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]; simp [zero_pow hd0]
    · intro h'; exact absurd hm h'
  · rw [notMem_support_iff.mp hm]
    refine (Finset.sum_eq_zero fun d hd => ?_).symm
    have hdeg : d 0 + d 1 = m := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hd)
    have hd0 : d 0 ≠ 0 := fun hz => hm (by
      convert hd using 1; ext a; match a with | 0 => simp [hz] | 1 => simp; omega)
    rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]; simp [zero_pow hd0]

private theorem jet0_mul {K : Type*} [Field K] {a b : ℕ} {p q : MvPolynomial (Fin 2) K}
    (hp : p.IsHomogeneous a) (hq : q.IsHomogeneous b) :
    jet0 (a + b) (p * q) = jet0 a p * jet0 b q := by
  rw [jet0_eq_eval01 (hp.mul hq), jet0_eq_eval01 hp, jet0_eq_eval01 hq, map_mul]

private theorem jet1_mul {K : Type*} [Field K] {a b : ℕ} {p q : MvPolynomial (Fin 2) K}
    (hp : p.IsHomogeneous a) (hq : q.IsHomogeneous b) :
    jet1 (a + b) (p * q) =
      (if a = 0 then 0 else jet1 a p * jet0 b q) + (if b = 0 then 0 else jet0 a p * jet1 b q) := by
  classical
  by_cases hab0 : a + b = 0
  · have ha0 : a = 0 := by omega
    have hb0 : b = 0 := by omega
    subst ha0; subst hb0; simp only [↓reduceIte, add_zero, jet1]
    by_contra hnz
    have := (hp.mul hq) hnz
    simp [Finsupp.weight_apply, Finsupp.sum_fintype] at this
  · dsimp [jet1, jet0]; rw [coeff_mul]
    let eA : (Fin 2 →₀ ℕ) × (Fin 2 →₀ ℕ) := (Finsupp.single 0 1 + Finsupp.single 1 (a - 1), Finsupp.single 1 b)
    let eB : (Fin 2 →₀ ℕ) × (Fin 2 →₀ ℕ) := (Finsupp.single 1 a, Finsupp.single 0 1 + Finsupp.single 1 (b - 1))
    have hAB_ne : eA ≠ eB := fun h => by
      have := congrArg (fun x : (Fin 2 →₀ ℕ) × (Fin 2 →₀ ℕ) => x.1 0) h; simp [eA, eB] at this
    have hmemA (ha : a ≠ 0) : eA ∈ Finset.antidiagonal (Finsupp.single 0 1 + Finsupp.single 1 (a + b - 1)) := by
      rw [Finset.mem_antidiagonal]; ext i; match i with | 0 => simp [eA] | 1 => simp [eA]; omega
    have hmemB (hb : b ≠ 0) : eB ∈ Finset.antidiagonal (Finsupp.single 0 1 + Finsupp.single 1 (a + b - 1)) := by
      rw [Finset.mem_antidiagonal]; ext i; match i with | 0 => simp [eB] | 1 => simp [eB]; omega
    have hzero_other : ∀ x ∈ Finset.antidiagonal (Finsupp.single (0 : Fin 2) 1 + Finsupp.single 1 (a + b - 1)),
        x ≠ eA → x ≠ eB → p.coeff x.1 * q.coeff x.2 = 0 := by
      intro x hx hneA hneB
      by_cases hp0 : p.coeff x.1 = 0
      · simp [hp0]
      · by_cases hq0 : q.coeff x.2 = 0
        · simp [hq0]
        · exfalso
          have h1 : x.1 0 + x.1 1 = a := by
            simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp hp0
          have h2 : x.2 0 + x.2 1 = b := by
            simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hq hq0
          have hsum := Finset.mem_antidiagonal.mp hx
          have hs0 : x.1 0 + x.2 0 = 1 := by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) hsum; simpa using this
          have hs1 : x.1 1 + x.2 1 = a + b - 1 := by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 1) hsum; simpa using this
          have hcase : (x.1 0 = 1 ∧ x.2 0 = 0) ∨ (x.1 0 = 0 ∧ x.2 0 = 1) := by omega
          rcases hcase with ⟨hx1, hx2⟩ | ⟨hx1, hx2⟩
          · apply hneA; exact Prod.ext (Finsupp.ext fun i => by fin_cases i <;> simp [eA] <;> omega)
              (Finsupp.ext fun i => by fin_cases i <;> simp [eA] <;> omega)
          · apply hneB; exact Prod.ext (Finsupp.ext fun i => by fin_cases i <;> simp [eB] <;> omega)
              (Finsupp.ext fun i => by fin_cases i <;> simp [eB] <;> omega)
    by_cases ha : a = 0
    · have hb : b ≠ 0 := by omega
      rw [ite_eq_left ha, ite_eq_right hb, zero_add]
      have hpeA : p.coeff eA.1 = 0 := by
        by_contra hnz; have := hp hnz
        simp [eA, ha, Finsupp.weight_apply, Finsupp.sum_fintype] at this
      rw [Finset.sum_eq_single eB]
      · intro x hx hneB
        by_cases hA : x = eA
        · rw [hA, hpeA, zero_mul]
        · exact hzero_other x hx hA hneB
      · intro h; exact absurd (hmemB hb) h
    · by_cases hb : b = 0
      · rw [ite_eq_right ha, ite_eq_left hb, add_zero]
        have hqeB : q.coeff eB.2 = 0 := by
          by_contra hnz; have := hq hnz
          simp [eB, hb, Finsupp.weight_apply, Finsupp.sum_fintype] at this
        rw [Finset.sum_eq_single eA]
        · intro x hx hneA
          by_cases hB : x = eB
          · rw [hB, hqeB, mul_zero]
          · exact hzero_other x hx hneA hB
        · intro h; exact absurd (hmemA ha) h
      · rw [ite_eq_right ha, ite_eq_right hb]
        have hsub : ({eA, eB} : Finset _) ⊆ Finset.antidiagonal (Finsupp.single 0 1 + Finsupp.single 1 (a + b - 1)) := by
          intro x hx; rcases Finset.mem_insert.mp hx with rfl | hx
          · exact hmemA ha
          · rw [Finset.mem_singleton.mp hx]; exact hmemB hb
        rw [← Finset.sum_subset hsub (fun x hx hnot => hzero_other x hx
          (fun h => hnot (h ▸ Finset.mem_insert_self eA {eB}))
          (fun h => hnot (Finset.mem_insert_of_mem (Finset.mem_singleton.mpr h)))),
          Finset.sum_pair hAB_ne]

private def psi1B : Fin 3 → MvPolynomial (Fin 2) ℝ := ![X 0 * X 1, X 0 ^ 2, X 1 ^ 2]

private theorem psi1B_deg (r : Fin 3) : (psi1B r).IsHomogeneous 2 := by
  fin_cases r
  · exact (isHomogeneous_X ℝ 0).mul (isHomogeneous_X ℝ 1)
  · exact isHomogeneous_X_pow ℝ (0 : Fin 2) 2
  · exact isHomogeneous_X_pow ℝ (1 : Fin 2) 2

private theorem psi1B_jets (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
    jet0 (2 * n) (eval₂Hom C psi1B f) = f.coeff (Finsupp.single 2 n) ∧
    (0 < n → jet1 (2 * n) (eval₂Hom C psi1B f) = f.coeff (Finsupp.single 0 1 + Finsupp.single 2 (n - 1))) := by
  classical
  let π : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C psi1B
  have hmon (d : Fin 3 →₀ ℕ) (c : ℝ) :
      π (monomial d c) =
        monomial (Finsupp.single 0 (d 0 + 2 * d 1) + Finsupp.single 1 (d 0 + 2 * d 2)) c := by
    rw [monomial_eq, map_mul, show π (C c) = C c from eval₂Hom_C _ _ _,
      Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π, psi1B, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, mul_pow, ← pow_mul]
    have hXp (i : Fin 2) (k : ℕ) : (X i : MvPolynomial (Fin 2) ℝ) ^ k = monomial (Finsupp.single i k) 1 := by
      rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hXp, hXp, hXp, hXp, monomial_mul_monomial, monomial_mul_monomial, monomial_mul_monomial, C_mul_monomial]
    simp only [mul_one]
    refine congrArg (fun e => monomial e c) (Finsupp.ext fun a => ?_)
    fin_cases a <;> simp
  constructor
  · change (π f).coeff (Finsupp.single 1 (2 * n)) = f.coeff (Finsupp.single 2 n)
    conv_lhs => rw [f.as_sum, map_sum, coeff_sum]
    by_cases hm : Finsupp.single (2 : Fin 3) n ∈ f.support
    · rw [Finset.sum_eq_single (Finsupp.single 2 n)]
      · rw [hmon, coeff_monomial]; simp
      · intro d hd hne; rw [hmon, coeff_monomial, ite_eq_right_iff.mpr]
        intro heq; exfalso; apply hne
        have hdeg : d 0 + d 1 + d 2 = n := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
        have h0 := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simp at h0
        ext a; fin_cases a <;> simp <;> omega
      · intro h; exact absurd hm h
    · rw [notMem_support_iff.mp hm]
      refine Finset.sum_eq_zero fun d hd => ?_
      rw [hmon, coeff_monomial, ite_eq_right_iff.mpr]
      intro heq; exfalso; apply hm
      have hdeg : d 0 + d 1 + d 2 = n := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
      have h0 := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simp at h0
      convert hd using 1; ext a; fin_cases a <;> simp <;> omega
  · intro hn
    change (π f).coeff (Finsupp.single 0 1 + Finsupp.single 1 (2 * n - 1)) =
      f.coeff (Finsupp.single 0 1 + Finsupp.single 2 (n - 1))
    conv_lhs => rw [f.as_sum, map_sum, coeff_sum]
    let d₀ : Fin 3 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 2 (n - 1)
    by_cases hm : d₀ ∈ f.support
    · rw [Finset.sum_eq_single d₀]
      · rw [hmon, coeff_monomial]
        have heq : Finsupp.single (0 : Fin 2) (d₀ 0 + 2 * d₀ 1) + Finsupp.single 1 (d₀ 0 + 2 * d₀ 2) =
            Finsupp.single 0 1 + Finsupp.single 1 (2 * n - 1) := by
          ext a; match a with | 0 => simp [d₀] | 1 => simp [d₀]; omega
        rw [heq]; simp [d₀]
      · intro d hd hne; rw [hmon, coeff_monomial, ite_eq_right_iff.mpr]
        intro heq; exfalso; apply hne
        have hdeg : d 0 + d 1 + d 2 = n := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
        have h0 := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simp at h0
        ext a; fin_cases a <;> simp [d₀] <;> omega
      · intro h; exact absurd hm h
    · rw [show f.coeff (Finsupp.single 0 1 + Finsupp.single 2 (n - 1)) = 0 from notMem_support_iff.mp hm]
      refine Finset.sum_eq_zero fun d hd => ?_
      rw [hmon, coeff_monomial, ite_eq_right_iff.mpr]
      intro heq; exfalso; apply hm
      have hdeg : d 0 + d 1 + d 2 = n := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
      have h0 := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simp at h0
      convert hd using 1; ext a; fin_cases a <;> simp [d₀] <;> omega

private theorem psiPlus_jets (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
    jet0 n (eval₂Hom C psiPlus (f.map Complex.ofRealHom)) = (f.coeff (Finsupp.single 2 n) : ℂ) ∧
    (0 < n → (jet1 n (eval₂Hom C psiPlus (f.map Complex.ofRealHom))).im =
      f.coeff (Finsupp.single 0 1 + Finsupp.single 2 (n - 1))) := by
  classical
  let π : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psiPlus
  have hmon (d : Fin 3 →₀ ℕ) (c : ℝ) :
      π ((monomial d c).map Complex.ofRealHom) =
        monomial (Finsupp.single 0 (d 0 + d 1) + Finsupp.single 1 (d 2)) ((c : ℂ) * Complex.I ^ d 0) := by
    rw [map_monomial, monomial_eq, map_mul, show π (C (Complex.ofRealHom c)) = C (c : ℂ) from eval₂Hom_C _ _ _,
      Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π, psiPlus, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, mul_pow]
    have hXp (i : Fin 2) (k : ℕ) : (X i : MvPolynomial (Fin 2) ℂ) ^ k = monomial (Finsupp.single i k) 1 := by
      rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [hXp, hXp, hXp, ← map_pow]
    calc (C (c : ℂ) : MvPolynomial (Fin 2) ℂ) * (C (Complex.I ^ d 0) * monomial (Finsupp.single 0 (d 0)) 1 *
            monomial (Finsupp.single 0 (d 1)) 1 * monomial (Finsupp.single 1 (d 2)) 1)
        = (C ((c : ℂ) * Complex.I ^ d 0) : MvPolynomial (Fin 2) ℂ) *
            (monomial (Finsupp.single 0 (d 0)) 1 * monomial (Finsupp.single 0 (d 1)) 1 *
              monomial (Finsupp.single 1 (d 2)) 1) := by rw [map_mul]; ring
      _ = _ := by
          rw [monomial_mul_monomial, monomial_mul_monomial, C_mul_monomial]; simp only [mul_one]
          refine congrArg (fun e => monomial e ((c : ℂ) * Complex.I ^ d 0)) (Finsupp.ext fun a => ?_)
          fin_cases a <;> simp
  constructor
  · change (π (f.map Complex.ofRealHom)).coeff (Finsupp.single 1 n) = (f.coeff (Finsupp.single 2 n) : ℂ)
    conv_lhs => rw [f.as_sum, map_sum, map_sum, coeff_sum]
    by_cases hm : Finsupp.single (2 : Fin 3) n ∈ f.support
    · rw [Finset.sum_eq_single (Finsupp.single 2 n)]
      · rw [hmon, coeff_monomial]; simp
      · intro d hd hne; rw [hmon, coeff_monomial, ite_eq_right_iff.mpr]
        intro heq; exfalso; apply hne
        have hdeg : d 0 + d 1 + d 2 = n := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
        have h0 := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simp at h0
        ext a; fin_cases a <;> simp <;> omega
      · intro h; exact absurd hm h
    · rw [notMem_support_iff.mp hm, Complex.ofReal_zero]
      refine Finset.sum_eq_zero fun d hd => ?_
      rw [hmon, coeff_monomial, ite_eq_right_iff.mpr]
      intro heq; exfalso; apply hm
      have hdeg : d 0 + d 1 + d 2 = n := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
      have h0 := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simp at h0
      convert hd using 1; ext a; fin_cases a <;> simp <;> omega
  · intro hn
    change ((π (f.map Complex.ofRealHom)).coeff (Finsupp.single 0 1 + Finsupp.single 1 (n - 1))).im =
      f.coeff (Finsupp.single 0 1 + Finsupp.single 2 (n - 1))
    conv_lhs => rw [f.as_sum, map_sum, map_sum, coeff_sum, Complex.im_sum]
    let d₀ : Fin 3 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 2 (n - 1)
    have hterm' (d : Fin 3 →₀ ℕ) (hd : d ∈ f.support) :
        ((π ((monomial d (f.coeff d)).map Complex.ofRealHom)).coeff
          (Finsupp.single 0 1 + Finsupp.single 1 (n - 1))).im =
          if d = d₀ then f.coeff d₀ else 0 := by
      rw [hmon, coeff_monomial]
      have hdeg : d 0 + d 1 + d 2 = n := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hd)
      by_cases hdd : d = d₀
      · subst hdd
        have heq : Finsupp.single (0 : Fin 2) (d₀ 0 + d₀ 1) + Finsupp.single 1 (d₀ 2) =
            Finsupp.single 0 1 + Finsupp.single 1 (n - 1) := by ext a; fin_cases a <;> simp [d₀]
        simp [d₀]
      · simp only [hdd, ↓reduceIte]
        split_ifs with heq
        · have h0 := congrArg (fun g : Fin 2 →₀ ℕ => g 0) heq; simp at h0
          have hd0 : d 0 = 0 := by
            by_contra hnz; apply hdd; ext a; fin_cases a <;> simp [d₀] <;> omega
          simp [hd0]
        · simp
    rw [Finset.sum_congr rfl hterm']
    by_cases hm : d₀ ∈ f.support
    · rw [Finset.sum_ite_eq' _ _ (fun _ => f.coeff d₀), ite_eq_left hm]
    · rw [Finset.sum_ite_eq' _ _ (fun _ => f.coeff d₀), ite_eq_right hm, notMem_support_iff.mp hm]

/-- Top-level glued real subspace for Case B (`p ∈ C₁`, `L ⊂ Q`), imposing the 3 real matching
conditions on 0-jet and 1-jet at `p = [0 : 0 : 1]`. -/
private def CaseBSpace (n d₁ d₂ : ℕ) (lam : ℝ) :
    Submodule ℝ (MvPolynomial (Fin 2) ℝ × MvPolynomial (Fin 2) ℂ) where
  carrier := {p | p.1.IsHomogeneous (2 * n + d₁) ∧ p.2.IsHomogeneous (n + d₂) ∧
    (jet0 (n + d₂) p.2).im = 0 ∧
    jet0 (2 * n + d₁) p.1 = (jet0 (n + d₂) p.2).re ∧
    (jet1 (n + d₂) p.2).im = jet1 (2 * n + d₁) p.1 + lam * jet0 (2 * n + d₁) p.1}
  zero_mem' := ⟨isHomogeneous_zero' ℝ _, isHomogeneous_zero' ℂ _, by simp [jet0], by simp [jet0], by simp [jet0, jet1]⟩
  add_mem' := fun {x y} hx hy =>
    ⟨hx.1.add hy.1, hx.2.1.add hy.2.1,
     by change ((x.2 + y.2).coeff (Finsupp.single 1 (n + d₂))).im = 0
        have hx0 := hx.2.2.1; have hy0 := hy.2.2.1; dsimp only [jet0] at hx0 hy0
        rw [mv_coeff_add, Complex.add_im, hx0, hy0, add_zero],
     by change (x.1 + y.1).coeff (Finsupp.single 1 (2 * n + d₁)) =
          ((x.2 + y.2).coeff (Finsupp.single 1 (n + d₂))).re
        rw [mv_coeff_add, mv_coeff_add, Complex.add_re]; exact congrArg₂ (· + ·) hx.2.2.2.1 hy.2.2.2.1,
     by change ((x.2 + y.2).coeff (Finsupp.single 0 1 + Finsupp.single 1 (n + d₂ - 1))).im =
          (x.1 + y.1).coeff (Finsupp.single 0 1 + Finsupp.single 1 (2 * n + d₁ - 1)) +
          lam * (x.1 + y.1).coeff (Finsupp.single 1 (2 * n + d₁))
        rw [mv_coeff_add, mv_coeff_add, mv_coeff_add, Complex.add_im]
        have hx2 := hx.2.2.2.2; have hy2 := hy.2.2.2.2; dsimp only [jet0, jet1] at hx2 hy2
        linarith⟩
  smul_mem' := fun r {x} hx =>
    ⟨by change (r • x.1).IsHomogeneous _; rw [MvPolynomial.smul_eq_C_mul]; exact hx.1.C_mul r,
     by change (r • x.2).IsHomogeneous _; rw [real_smul_mvPoly_complex]; exact hx.2.1.C_mul (r : ℂ),
     by change ((r • x.2).coeff (Finsupp.single 1 (n + d₂))).im = 0
        have h0 := hx.2.2.1; dsimp only [jet0] at h0
        rw [real_smul_mvPoly_complex, coeff_C_mul, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, h0]; ring,
     by change (r • x.1).coeff (Finsupp.single 1 (2 * n + d₁)) =
          ((r • x.2).coeff (Finsupp.single 1 (n + d₂))).re
        have h0 := hx.2.2.1; have h1 := hx.2.2.2.1; dsimp only [jet0] at h0 h1
        rw [MvPolynomial.smul_eq_C_mul, real_smul_mvPoly_complex, coeff_C_mul, coeff_C_mul,
          Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, h0, h1]; ring,
     by change ((r • x.2).coeff (Finsupp.single 0 1 + Finsupp.single 1 (n + d₂ - 1))).im =
          (r • x.1).coeff (Finsupp.single 0 1 + Finsupp.single 1 (2 * n + d₁ - 1)) +
          lam * (r • x.1).coeff (Finsupp.single 1 (2 * n + d₁))
        have h2 := hx.2.2.2.2; dsimp only [jet0, jet1] at h2
        rw [MvPolynomial.smul_eq_C_mul, real_smul_mvPoly_complex, coeff_C_mul, coeff_C_mul, coeff_C_mul,
          Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, h2]; ring⟩

private theorem finrank_CaseBSpace (n d₁ d₂ : ℕ) (hd₁ : 0 < d₁) (lam : ℝ) :
    Module.finrank ℝ (CaseBSpace n d₁ d₂ lam) = 4 * n + d₁ + 2 * d₂ := by
  let H1 := homogeneousSubmodule (Fin 2) ℝ (2 * n + d₁)
  let V2 : Submodule ℝ (MvPolynomial (Fin 2) ℂ) :=
    (homogeneousSubmodule (Fin 2) ℂ (n + d₂)).restrictScalars ℝ
  let glueMap : (H1 × V2) →ₗ[ℝ] (Fin 3 → ℝ) :=
    { toFun := fun p =>
        ![ (jet0 (n + d₂) p.2.val).im,
           jet0 (2 * n + d₁) p.1.val - (jet0 (n + d₂) p.2.val).re,
           (jet1 (n + d₂) p.2.val).im - jet1 (2 * n + d₁) p.1.val - lam * jet0 (2 * n + d₁) p.1.val ]
      map_add' := fun x y => by ext i; fin_cases i <;> simp [jet0, jet1] <;> ring
      map_smul' := fun r x => by
        ext i; fin_cases i
        · simp [jet0, real_smul_mvPoly_complex, coeff_C_mul]
        · simp [jet0, real_smul_mvPoly_complex, coeff_C_mul]; ring
        · simp [jet0, jet1, real_smul_mvPoly_complex, coeff_C_mul]; ring }
  have hH1 : Module.finrank ℝ H1 = 2 * n + d₁ + 1 := finrank_homSubmodule_fin2 ℝ (2 * n + d₁)
  have hV2 : Module.finrank ℝ V2 = 2 * (n + d₂ + 1) := by
    have h1 := Module.finrank_mul_finrank ℝ ℂ (homogeneousSubmodule (Fin 2) ℂ (n + d₂))
    rw [Complex.finrank_real_complex, finrank_homSubmodule_fin2 ℂ (n + d₂)] at h1; exact h1.symm
  have : FiniteDimensional ℝ H1 := Module.finite_of_finrank_pos (by omega)
  have : FiniteDimensional ℝ V2 := Module.finite_of_finrank_pos (by omega)
  have hsurj : Function.Surjective glueMap := fun y => by
    let b0 : H1 × V2 :=
      (0, ⟨C Complex.I * X 1 ^ (n + d₂), (isHomogeneous_X_pow ℂ (1 : Fin 2) (n + d₂)).C_mul _⟩)
    let b1 : H1 × V2 :=
      (⟨X 1 ^ (2 * n + d₁), isHomogeneous_X_pow ℝ (1 : Fin 2) _⟩, 0)
    let b2 : H1 × V2 :=
      (⟨X 0 * X 1 ^ (2 * n + d₁ - 1), by
        have hm := (isHomogeneous_X ℝ (0 : Fin 2)).mul (isHomogeneous_X_pow ℝ (1 : Fin 2) (2 * n + d₁ - 1))
        rwa [show 1 + (2 * n + d₁ - 1) = 2 * n + d₁ by omega] at hm⟩, 0)
    have hX1C : (X 1 : MvPolynomial (Fin 2) ℂ) ^ (n + d₂) = monomial (Finsupp.single 1 (n + d₂)) 1 := by
      rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
    have hX1R : (X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * n + d₁) = monomial (Finsupp.single 1 (2 * n + d₁)) 1 := by
      rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
    have hX01 : (X 0 * X 1 ^ (2 * n + d₁ - 1) : MvPolynomial (Fin 2) ℝ) =
        monomial (Finsupp.single 0 1 + Finsupp.single 1 (2 * n + d₁ - 1)) 1 := by
      rw [X, X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one, monomial_mul_monomial, one_mul]
    have hne0 : Finsupp.single (1 : Fin 2) (n + d₂) ≠ Finsupp.single 0 1 + Finsupp.single 1 (n + d₂ - 1) := by
      intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
    have hne1 : Finsupp.single (1 : Fin 2) (2 * n + d₁) ≠ Finsupp.single 0 1 + Finsupp.single 1 (2 * n + d₁ - 1) := by
      intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
    have hczR (d : Fin 2 →₀ ℕ) : (0 : MvPolynomial (Fin 2) ℝ).coeff d = 0 := rfl
    have hczC (d : Fin 2 →₀ ℕ) : (0 : MvPolynomial (Fin 2) ℂ).coeff d = 0 := rfl
    have hb0 : glueMap b0 = ![1, 0, 0] := by
      funext i; match i with
      | 0 =>
        change ((C Complex.I * (X 1 : MvPolynomial (Fin 2) ℂ) ^ (n + d₂)).coeff (Finsupp.single 1 (n + d₂))).im = 1
        rw [hX1C, coeff_C_mul, coeff_monomial, ite_eq_left rfl, mul_one, Complex.I_im]
      | 1 =>
        change (0 : MvPolynomial (Fin 2) ℝ).coeff (Finsupp.single 1 (2 * n + d₁)) -
            ((C Complex.I * (X 1 : MvPolynomial (Fin 2) ℂ) ^ (n + d₂)).coeff (Finsupp.single 1 (n + d₂))).re = 0
        rw [hX1C, coeff_C_mul, coeff_monomial, ite_eq_left rfl, mul_one, Complex.I_re, hczR, sub_self]
      | 2 =>
        change ((C Complex.I * (X 1 : MvPolynomial (Fin 2) ℂ) ^ (n + d₂)).coeff
            (Finsupp.single 0 1 + Finsupp.single 1 (n + d₂ - 1))).im -
            (0 : MvPolynomial (Fin 2) ℝ).coeff (Finsupp.single 0 1 + Finsupp.single 1 (2 * n + d₁ - 1)) -
            lam * (0 : MvPolynomial (Fin 2) ℝ).coeff (Finsupp.single 1 (2 * n + d₁)) = 0
        rw [hX1C, coeff_C_mul, coeff_monomial, ite_eq_right hne0, mul_zero, Complex.zero_im, hczR, hczR]; ring
    have hb1 : glueMap b1 = ![0, 1, -lam] := by
      funext i; match i with
      | 0 =>
        change ((0 : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 1 (n + d₂))).im = 0
        rw [hczC, Complex.zero_im]
      | 1 =>
        change ((X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * n + d₁)).coeff (Finsupp.single 1 (2 * n + d₁)) -
            ((0 : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 1 (n + d₂))).re = 1
        rw [hX1R, coeff_monomial, ite_eq_left rfl, hczC, Complex.zero_re, sub_zero]
      | 2 =>
        change ((0 : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 0 1 + Finsupp.single 1 (n + d₂ - 1))).im -
            ((X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * n + d₁)).coeff (Finsupp.single 0 1 + Finsupp.single 1 (2 * n + d₁ - 1)) -
            lam * ((X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * n + d₁)).coeff (Finsupp.single 1 (2 * n + d₁)) = -lam
        rw [hX1R, coeff_monomial, ite_eq_right hne1, coeff_monomial, ite_eq_left rfl, hczC, Complex.zero_im]; ring
    have hb2 : glueMap b2 = ![0, 0, -1] := by
      funext i; match i with
      | 0 =>
        change ((0 : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 1 (n + d₂))).im = 0
        rw [hczC, Complex.zero_im]
      | 1 =>
        change (X 0 * (X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * n + d₁ - 1)).coeff (Finsupp.single 1 (2 * n + d₁)) -
            ((0 : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 1 (n + d₂))).re = 0
        rw [hX01, coeff_monomial, ite_eq_right hne1.symm, hczC, Complex.zero_re, sub_self]
      | 2 =>
        change ((0 : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 0 1 + Finsupp.single 1 (n + d₂ - 1))).im -
            (X 0 * (X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * n + d₁ - 1)).coeff (Finsupp.single 0 1 + Finsupp.single 1 (2 * n + d₁ - 1)) -
            lam * (X 0 * (X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * n + d₁ - 1)).coeff (Finsupp.single 1 (2 * n + d₁)) = -1
        rw [hX01, coeff_monomial, ite_eq_left rfl, coeff_monomial, ite_eq_right hne1.symm, hczC, Complex.zero_im]; ring
    refine ⟨y 0 • b0 + y 1 • b1 + (-y 2 - lam * y 1) • b2, ?_⟩
    rw [map_add, map_add, map_smul, map_smul, map_smul, hb0, hb1, hb2]
    funext i; match i with | 0 => simp | 1 => simp | 2 => simp; ring
  have hrk := glueMap.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, Module.finrank_pi, Fintype.card_fin,
    Module.finrank_prod, hH1, hV2] at hrk
  let e : CaseBSpace n d₁ d₂ lam ≃ₗ[ℝ] LinearMap.ker glueMap :=
    { toFun := fun p =>
        ⟨(⟨p.val.1, p.property.1⟩, ⟨p.val.2, p.property.2.1⟩), by
          funext i; match i with
          | 0 => exact p.property.2.2.1
          | 1 => exact sub_eq_zero.mpr p.property.2.2.2.1
          | 2 =>
            change (jet1 (n + d₂) p.val.2).im - jet1 (2 * n + d₁) p.val.1 - lam * jet0 (2 * n + d₁) p.val.1 = 0
            linarith [p.property.2.2.2.2]⟩
      invFun := fun q =>
        ⟨(q.val.1.val, q.val.2.val),
          ⟨q.val.1.property, q.val.2.property, congrFun q.property 0,
           sub_eq_zero.mp (congrFun q.property 1), by
            have h : (jet1 (n + d₂) q.val.2.val).im - jet1 (2 * n + d₁) q.val.1.val -
                lam * jet0 (2 * n + d₁) q.val.1.val = 0 := congrFun q.property 2
            linarith⟩⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  rw [e.finrank_eq]; omega

set_option maxHeartbeats 1500000 in
/-- **Case B (`p ∈ C₁`, `L ⊂ Q`):** On a real plane with `q = X₀² - X₁ X₂`, `φ = X₀² + X₁²`,
and `(M 2).adjugate ≠ 0`, an odd-degree primitive real cokernel `l₁` on `C₁` (parametrized by
`psi1B = ![s t, s², t²]`) is impossible. -/
private theorem plane_odd_cokernel_impossible_caseB
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x : Fin 3 → ℝ,
      (∑ r : Fin 3, x r • M r).det = (x 0 ^ 2 - x 1 * x 2) * (x 0 ^ 2 + x 1 ^ 2))
    (hM2_adj : (M 2).adjugate ≠ 0)
    (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ) (d₁ : ℕ)
    (hd₁_odd : d₁ % 2 = 1) (hl₁_prim : Primitive4 l₁)
    (hl₁_hom : ∀ j, (l₁ j).IsHomogeneous d₁)
    (hl₁_01 : ∃ j, MvPolynomial.eval ![0, 1] (l₁ j) ≠ 0)
    (hadj₁ : ∀ i j, (∑ r : Fin 3, psi1B r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j)
    (hl₁_ann : l₁ ᵥ* (∑ r : Fin 3, psi1B r • (M r).map C) = 0) : False := by
  let A_R : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let q_R : MvPolynomial (Fin 3) ℝ := X 0 ^ 2 - X 1 * X 2
  let φ_R : MvPolynomial (Fin 3) ℝ := X 0 ^ 2 + X 1 ^ 2
  let q_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 - X 1 * X 2
  let φ_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2
  have hqR_hom : q_R.IsHomogeneous 2 :=
    ((isHomogeneous_X ℝ (0 : Fin 3)).pow 2).sub ((isHomogeneous_X ℝ 1).mul (isHomogeneous_X ℝ 2))
  have hqC_hom : q_C.IsHomogeneous 2 :=
    ((isHomogeneous_X ℂ (0 : Fin 3)).pow 2).sub ((isHomogeneous_X ℂ 1).mul (isHomogeneous_X ℂ 2))
  have hφ2_R : φ_R.IsHomogeneous 2 :=
    ((isHomogeneous_X ℝ (0 : Fin 3)).pow 2).add ((isHomogeneous_X ℝ (1 : Fin 3)).pow 2)
  have hdet_R : A_R.det = q_R * φ_R := MvPolynomial.funext fun x => by
    have hm : (MvPolynomial.eval x).mapMatrix A_R = ∑ r : Fin 3, x r • M r := by
      ext i j; simp [A_R, RingHom.mapMatrix_apply, Matrix.sum_apply]
    rw [RingHom.map_det, hm, hdet x]; simp [q_R, φ_R]
  have hdet_C : A_C.det = q_C * φ_C := by
    let emb : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℂ := MvPolynomial.map Complex.ofRealHom
    have hmap : emb.mapMatrix A_R = A_C := by
      ext i j; simp [emb, A_R, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
    have h1 := congrArg emb hdet_R; rw [RingHom.map_det, hmap] at h1
    simpa [emb, q_R, φ_R, q_C, φ_C] using h1
  have hM2_det : (M 2).det = 0 := by
    have h := hdet ![0, 0, 1]; simp [Fin.sum_univ_three] at h; exact h
  -- Normalize l_p := l₁(0, 1) ∈ ℝ⁴ \ {0} and extract l_+ with l_+(0, 1) = l_p
  let l_p : Fin 4 → ℝ := fun j => MvPolynomial.eval ![0, 1] (l₁ j)
  have hlp_ne : l_p ≠ 0 := by
    obtain ⟨j₀, hj₀⟩ := hl₁_01; exact fun hz => hj₀ (congrFun hz j₀)
  have hlp_ann : l_p ᵥ* M 2 = 0 := by
    funext m; have hm := congrArg (MvPolynomial.eval (![0, 1] : Fin 2 → ℝ)) (congrFun hl₁_ann m)
    simpa [l_p, psi1B, Matrix.vecMul, dotProduct, map_sum, map_mul, Fin.sum_univ_three] using hm
  obtain ⟨l_p0, hlp0_ne, _, hlp0_uniqR, hlp0_uniqC⟩ := rankThree_left_ker_unique (M 2) hM2_det hM2_adj
  obtain ⟨r_sc, hr_sc⟩ := hlp0_uniqR l_p hlp_ann
  have hr_sc0 : r_sc ≠ 0 := fun hz => hlp_ne (by rw [hr_sc, hz, zero_smul])
  have hlp_uniqR : ∀ v : Fin 4 → ℝ, v ᵥ* M 2 = 0 → ∃ r : ℝ, v = r • l_p := fun v hv => by
    obtain ⟨s, hs⟩ := hlp0_uniqR v hv
    refine ⟨s / r_sc, ?_⟩; rw [hs, hr_sc, smul_smul, div_mul_cancel₀ _ hr_sc0]
  have hlp_uniqC : ∀ v : Fin 4 → ℂ, v ᵥ* (M 2).map Complex.ofRealHom = 0 →
      ∃ α : ℂ, v = fun j => α * (l_p j : ℂ) := fun v hv => by
    obtain ⟨α, hα⟩ := hlp0_uniqC v hv
    refine ⟨α / (r_sc : ℂ), funext fun j => ?_⟩
    rw [congrFun hα j, congrFun hr_sc j]; simp only [Pi.smul_apply, smul_eq_mul, Complex.ofReal_mul]
    field_simp [Complex.ofReal_ne_zero.mpr hr_sc0]
  obtain ⟨c_p, k_p, l_p_poly, d₂, hl_p_prim, hl_p_hom, hl_p_eval, hfac_p, hl_p_ann⟩ :=
    extract_plus_line_cokernel M q_C hdet_C hM2_adj l_p hlp_ne hlp_ann hlp_uniqC
  -- Compute the gluing constant lam ∈ ℝ with Im(jet1 d₂ l_+) - jet1 d₁ l₁ = lam • l_p
  let l1_j1 : Fin 4 → ℝ := fun j => jet1 d₁ (l₁ j)
  let lp_j1_im : Fin 4 → ℝ := fun j => (jet1 d₂ (l_p_poly j)).im
  have hl1_j1_eq : l1_j1 ᵥ* M 2 + l_p ᵥ* M 0 = 0 := by
    have hd1_pos : 0 < d₁ := by omega
    funext m
    have hm := congrArg (fun p => jet1 (d₁ + 2) p) (congrFun hl₁_ann m)
    simp only [Matrix.vecMul, dotProduct, Pi.zero_apply, jet1, AddMonoidAlgebra.coeff_zero] at hm
    change ∑ j : Fin 4, l1_j1 j * M 2 j m + ∑ j : Fin 4, l_p j * M 0 j m = 0
    have hcoeff : (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, psi1B r * C (M r j m))).coeff
        (Finsupp.single 0 1 + Finsupp.single 1 (d₁ + 2 - 1)) =
        ∑ j : Fin 4, (l1_j1 j * M 2 j m + l_p j * M 0 j m) := by
      rw [coeff_sum]; refine Finset.sum_congr rfl fun j _ => ?_
      have hsum_hom : (∑ r : Fin 3, psi1B r * C (M r j m)).IsHomogeneous 2 :=
        IsWeightedHomogeneous.sum _ _ _ fun r _ => by rw [mul_comm]; exact (psi1B_deg r).C_mul _
      have hj1 := jet1_mul (hl₁_hom j) hsum_hom
      have h0 : jet0 2 (∑ r : Fin 3, psi1B r * C (M r j m)) = M 2 j m := by
        rw [jet0_eq_eval01 hsum_hom]; simp [psi1B, Fin.sum_univ_three]
      have h1 : jet1 2 (∑ r : Fin 3, psi1B r * C (M r j m)) = M 0 j m := by
        dsimp [jet1]; rw [Fin.sum_univ_three, mv_coeff_add, mv_coeff_add]
        have hX0 : (psi1B 0 * C (M 0 j m)).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = M 0 j m := by
          rw [mul_comm, coeff_C_mul]; simp [psi1B, X, monomial_mul_monomial, coeff_monomial]
        have hX1 : (psi1B 1 * C (M 1 j m)).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 0 := by
          rw [mul_comm, coeff_C_mul]; simp [psi1B, X, monomial_pow, coeff_monomial]
          intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
        have hX2 : (psi1B 2 * C (M 2 j m)).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 0 := by
          rw [mul_comm, coeff_C_mul]; simp [psi1B, X, monomial_pow, coeff_monomial]
          intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
        simp [hX0, hX1, hX2]
      have hlj0 : jet0 d₁ (l₁ j) = l_p j := jet0_eq_eval01 (hl₁_hom j)
      rw [h0, h1, hlj0] at hj1
      simpa [jet1, l1_j1, show d₁ ≠ 0 by omega] using hj1
    rw [← Finset.sum_add_distrib, ← hcoeff]
    simpa [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, mul_comm] using hm
  have hlp_j1_eq : lp_j1_im ᵥ* M 2 + l_p ᵥ* M 0 = 0 := by
    funext m
    have hm := congrArg (fun p => (jet1 (d₂ + 1) p).im) (congrFun hl_p_ann m)
    simp only [Matrix.vecMul, dotProduct, Pi.zero_apply, jet1, AddMonoidAlgebra.coeff_zero] at hm
    change ∑ j : Fin 4, lp_j1_im j * M 2 j m + ∑ j : Fin 4, l_p j * M 0 j m = 0
    have hcoeff : ((∑ j : Fin 4, l_p_poly j * (∑ r : Fin 3, psiPlus r * C (M r j m : ℂ))).coeff
        (Finsupp.single 0 1 + Finsupp.single 1 (d₂ + 1 - 1))).im =
        ∑ j : Fin 4, (lp_j1_im j * M 2 j m + l_p j * M 0 j m) := by
      rw [coeff_sum, Complex.im_sum]; refine Finset.sum_congr rfl fun j _ => ?_
      have hsum_hom : (∑ r : Fin 3, psiPlus r * C (M r j m : ℂ)).IsHomogeneous 1 :=
        IsWeightedHomogeneous.sum _ _ _ fun r _ => by rw [mul_comm]; exact (psiPlus_isHomogeneous r).C_mul _
      have hj1 := jet1_mul (hl_p_hom j) hsum_hom
      have h0 : jet0 1 (∑ r : Fin 3, psiPlus r * C (M r j m : ℂ)) = (M 2 j m : ℂ) := by
        rw [jet0_eq_eval01 hsum_hom]; simp [psiPlus, Fin.sum_univ_three]
      have h1 : jet1 1 (∑ r : Fin 3, psiPlus r * C (M r j m : ℂ)) =
          Complex.I * (M 0 j m : ℂ) + (M 1 j m : ℂ) := by
        dsimp [jet1]; rw [Fin.sum_univ_three, mv_coeff_add, mv_coeff_add]
        simp only [Finsupp.single_zero, add_zero, psiPlus, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
        have hX0 : (C Complex.I * X 0 * C (M 0 j m : ℂ) : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 0 1) =
            Complex.I * (M 0 j m : ℂ) := by
          have heq : (C Complex.I * X 0 * C (M 0 j m : ℂ) : MvPolynomial (Fin 2) ℂ) =
              C (Complex.I * (M 0 j m : ℂ)) * X 0 := by rw [map_mul]; ring
          rw [heq, coeff_C_mul, coeff_X]; simp
        have hX1 : (X 0 * C (M 1 j m : ℂ) : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 0 1) = (M 1 j m : ℂ) := by
          rw [mul_comm, coeff_C_mul, coeff_X]; simp
        have hX2 : (X 1 * C (M 2 j m : ℂ) : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 0 1) = 0 := by
          have hne : Finsupp.single (1 : Fin 2) 1 ≠ Finsupp.single 0 1 := fun h => by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
          rw [mul_comm, coeff_C_mul, coeff_X]; simp [hne]
        change (C Complex.I * X 0 * C (M 0 j m : ℂ) : MvPolynomial (Fin 2) ℂ).coeff (Finsupp.single 0 1) +
            ((X (0 : Fin 2) : MvPolynomial (Fin 2) ℂ) * C (M 1 j m : ℂ)).coeff (Finsupp.single 0 1) +
            ((X (1 : Fin 2) : MvPolynomial (Fin 2) ℂ) * C (M 2 j m : ℂ)).coeff (Finsupp.single 0 1) = _
        rw [hX0, hX1, hX2, add_zero]
      have hlj0 : jet0 d₂ (l_p_poly j) = (l_p j : ℂ) := (jet0_eq_eval01 (hl_p_hom j)).trans (hl_p_eval j)
      have hj1_im := congrArg Complex.im hj1
      rw [h0, h1, hlj0] at hj1_im
      by_cases hd2 : d₂ = 0
      · have hlp0 : lp_j1_im j = 0 := by
          dsimp [lp_j1_im, jet1]; subst hd2
          have hcz : (l_p_poly j).coeff (Finsupp.single 0 1 + Finsupp.single 1 0) = 0 := by
            by_contra hnz; have := hl_p_hom j hnz
            simp [Finsupp.weight_apply, Finsupp.sum_fintype] at this
          rw [hcz, Complex.zero_im]
        simp only [hd2, ↓reduceIte, zero_add] at hj1_im
        simpa [jet1, hd2, hlp0] using hj1_im
      · simp only [hd2, ↓reduceIte, Complex.add_im, Complex.mul_im, Complex.ofReal_re,
          Complex.ofReal_im, mul_zero] at hj1_im
        simpa [jet1, lp_j1_im] using hj1_im
    rw [← Finset.sum_add_distrib, ← hcoeff]
    simpa [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, mul_comm] using hm
  have hdiff_ann : (lp_j1_im - l1_j1) ᵥ* M 2 = 0 := by
    have h1 : (lp_j1_im - l1_j1) ᵥ* M 2 = (lp_j1_im ᵥ* M 2 + l_p ᵥ* M 0) - (l1_j1 ᵥ* M 2 + l_p ᵥ* M 0) := by
      rw [Matrix.sub_vecMul]; abel
    rw [h1, hlp_j1_eq, hl1_j1_eq, sub_self]
  obtain ⟨lam, hlam⟩ := hlp_uniqR (lp_j1_im - l1_j1) hdiff_ann
  have hlam_pt (j : Fin 4) : lp_j1_im j = l1_j1 j + lam * l_p j := by
    have h := congrFun hlam j; simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul] at h; linarith
  -- Parametrization kernel/surj/pts for psi1B = ![s t, s², t²] on q = X₀² - X₁ X₂
  let π₁_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C psi1B
  let π₁_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (fun r => (psi1B r).map Complex.ofRealHom)
  let π_p : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psiPlus
  let A_p : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 2) ℂ) := π_p.mapMatrix A_C
  have hAp_eq : A_p = ∑ r : Fin 3, psiPlus r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
    ext i j; simp [A_p, π_p, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
  let swap01 : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ := eval₂Hom C ![X 1, X 0, X 2]
  have hswap_inv (f : MvPolynomial (Fin 3) ℂ) : swap01 (swap01 f) = f := by
    have hc : swap01.comp swap01 = RingHom.id _ :=
      MvPolynomial.ringHom_ext (fun z => by simp [swap01]) fun i => by fin_cases i <;> simp [swap01]
    exact congrArg (fun g => g f) hc
  have hψ₁_ker : ∀ f : MvPolynomial (Fin 3) ℂ, π₁_C f = 0 ↔ q_C ∣ f := fun f => by
    have hc : π₁_C = (eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℂ)).comp swap01 :=
      MvPolynomial.ringHom_ext (fun z => by simp [π₁_C, swap01]) fun i => by fin_cases i <;> simp [π₁_C, psi1B, swap01]
    rw [hc, RingHom.comp_apply, veronese_ker_eq_ideal]
    constructor
    · rintro ⟨q, hq⟩; refine ⟨-swap01 q, ?_⟩
      have h := congrArg swap01 hq; rw [hswap_inv, map_mul] at h
      have hs : swap01 (X 0 * X 2 - X 1 ^ 2) = -q_C := by simp [swap01, q_C]
      rw [hs] at h; linear_combination h
    · rintro ⟨q, rfl⟩; refine ⟨-swap01 q, ?_⟩
      rw [map_mul]; have hs : swap01 q_C = -(X 0 * X 2 - X 1 ^ 2) := by simp [swap01, q_C]
      rw [hs]; ring
  have hψ₁_surj (m : ℕ) (p : MvPolynomial (Fin 2) ℝ) (hp : p.IsHomogeneous (2 * m)) :
      ∃ f : MvPolynomial (Fin 3) ℝ, f.IsHomogeneous m ∧ π₁_R f = p := by
    obtain ⟨g, hg_hom, hg_eq⟩ := veronese_surj m p hp
    let swR : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℝ := eval₂Hom C ![X 1, X 0, X 2]
    refine ⟨swR g, ?_, ?_⟩
    · rw [g.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun d hd => ?_
      have hw : d 0 + d 1 + d 2 = m := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hg_hom (mem_support_iff.mp hd)
      rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
      simp only [swR, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
      have h := ((((isHomogeneous_X ℝ (1 : Fin 3)).pow (d 0)).mul ((isHomogeneous_X ℝ (0 : Fin 3)).pow (d 1))).mul
        ((isHomogeneous_X ℝ (2 : Fin 3)).pow (d 2))).C_mul (g.coeff d)
      have h' : (C (g.coeff d) * (X 1 ^ d 0 * X 0 ^ d 1 * X 2 ^ d 2) : MvPolynomial (Fin 3) ℝ).IsHomogeneous m :=
        (show 1 * d 0 + 1 * d 1 + 1 * d 2 = m by omega) ▸ h
      exact h'
    · have hc : π₁_R.comp swR = eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℝ) :=
        MvPolynomial.ringHom_ext (fun r => by simp [π₁_R, swR]) fun i => by fin_cases i <;> simp [π₁_R, psi1B, swR]
      exact (congrArg (fun h => h g) hc).trans hg_eq
  have hψ₁_pts (x : Fin 3 → ℂ) (hx : MvPolynomial.eval x q_C = 0) :
      ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (psi1B r) = x r := by
    have hx' : x 1 * x 2 - x 0 ^ 2 = 0 := by simp [q_C] at hx; linear_combination -hx
    obtain ⟨z, hz0, hz1, hz2⟩ := veronese_pts_complex ![x 1, x 0, x 2] (by simpa using hx')
    exact ⟨z, fun r => by fin_cases r <;> simp [psi1B, hz0, hz1, hz2]⟩
  have hq_prime : Prime q_C := by
    have hq0 : q_C ≠ 0 := fun h0 => by
      have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) h0; simp [q_C] at this
    have hqu : ¬ IsUnit q_C := fun hu => by
      obtain ⟨α, _, hα⟩ := isUnit_mvPoly_eq_C hu
      have h0 := congrArg (MvPolynomial.eval (0 : Fin 3 → ℂ)) hα
      have h1 := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) hα
      simp [q_C] at h0 h1; rw [← h0] at h1; exact one_ne_zero h1
    refine ⟨hq0, hqu, fun u v huv => ?_⟩
    have h0 := (hψ₁_ker (u * v)).mpr huv; rw [map_mul] at h0
    rcases mul_eq_zero.mp h0 with hu0 | hv0
    · exact Or.inl ((hψ₁_ker u).mp hu0)
    · exact Or.inr ((hψ₁_ker v).mp hv0)
  have hq_not_dvd_φ : ¬ q_C ∣ φ_C := by
    rintro ⟨u, hu⟩
    have h := congrArg (MvPolynomial.eval (![1, 1, 1] : Fin 3 → ℂ)) hu
    simp [q_C, φ_C] at h
  -- Define glued subspace W n = CaseBSpace n d₁ d₂ lam (3 real equations at p)
  let S (n : ℕ) := homogeneousSubmodule (Fin 3) ℝ n
  let W (n : ℕ) := CaseBSpace n d₁ d₂ lam
  have hfinW (n : ℕ) : Module.finrank ℝ (W n) = 4 * n + d₁ + 2 * d₂ :=
    finrank_CaseBSpace n d₁ d₂ (by omega) lam
  have hπ₁_hom (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
      (π₁_R f).IsHomogeneous (2 * n) := by
    rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 + m 2 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π₁_R, map_mul, map_pow, eval₂Hom_X']
    have h := ((((psi1B_deg 0).pow (m 0)).mul ((psi1B_deg 1).pow (m 1))).mul ((psi1B_deg 2).pow (m 2))).C_mul (f.coeff m)
    rwa [show 2 * m 0 + 2 * m 1 + 2 * m 2 = 2 * n by omega] at h
  have hπp_hom (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
      (π_p (f.map Complex.ofRealHom)).IsHomogeneous n := by
    rw [f.as_sum, map_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 + m 2 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
    rw [map_monomial, monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π_p, map_mul, map_pow, eval₂Hom_X']
    have h := ((((psiPlus_isHomogeneous 0).pow (m 0)).mul ((psiPlus_isHomogeneous 1).pow (m 1))).mul
      ((psiPlus_isHomogeneous 2).pow (m 2))).C_mul ((f.coeff m : ℝ) : ℂ)
    rwa [show 1 * m 0 + 1 * m 1 + 1 * m 2 = n by omega] at h
  -- Φ_n lands in W n!
  let Φ (n : ℕ) : (Fin 4 → S n) →ₗ[ℝ] W n :=
    { toFun := fun v =>
        ⟨(∑ j : Fin 4, π₁_R (v j).val * l₁ j,
          ∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j), by
          have h10 (j : Fin 4) : jet0 (2 * n + d₁) (π₁_R (v j).val * l₁ j) = (v j).val.coeff (Finsupp.single 2 n) * l_p j := by
            rw [jet0_mul (hπ₁_hom n _ (v j).property) (hl₁_hom j), (psi1B_jets n _ (v j).property).1, jet0_eq_eval01 (hl₁_hom j)]
          have h20 (j : Fin 4) : jet0 (n + d₂) (π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j) =
              (((v j).val.coeff (Finsupp.single 2 n) * l_p j : ℝ) : ℂ) := by
            rw [jet0_mul (hπp_hom n _ (v j).property) (hl_p_hom j), (psiPlus_jets n _ (v j).property).1,
              jet0_eq_eval01 (hl_p_hom j), hl_p_eval j, Complex.ofReal_mul]
          refine ⟨IsWeightedHomogeneous.sum _ _ _ fun j _ => (hπ₁_hom n _ (v j).property).mul (hl₁_hom j),
            IsWeightedHomogeneous.sum _ _ _ fun j _ => (hπp_hom n _ (v j).property).mul (hl_p_hom j), ?_, ?_, ?_⟩
          · simp only [jet0, coeff_sum, Complex.im_sum]
            refine Finset.sum_eq_zero fun j _ => by
              rw [show (π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j).coeff _ = _ from h20 j]; simp
          · simp only [jet0, coeff_sum, Complex.re_sum]
            refine Finset.sum_congr rfl fun j _ => ?_
            rw [show (π₁_R (v j).val * l₁ j).coeff _ = _ from h10 j,
              show (π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j).coeff _ = _ from h20 j]; simp
          · have hs0 : jet0 (2 * n + d₁) (∑ j : Fin 4, π₁_R (v j).val * l₁ j) =
                ∑ j : Fin 4, (v j).val.coeff (Finsupp.single 2 n) * l_p j := by
              simp only [jet0, coeff_sum]; exact Finset.sum_congr rfl fun j _ => h10 j
            have hs1 : jet1 (2 * n + d₁) (∑ j : Fin 4, π₁_R (v j).val * l₁ j) =
                ∑ j : Fin 4, ((if n = 0 then 0 else (v j).val.coeff (Finsupp.single 0 1 + Finsupp.single 2 (n - 1)) * l_p j) +
                  (v j).val.coeff (Finsupp.single 2 n) * l1_j1 j) := by
              simp only [jet1, coeff_sum]; refine Finset.sum_congr rfl fun j _ => ?_
              have hj := jet1_mul (hπ₁_hom n _ (v j).property) (hl₁_hom j)
              rw [jet0_eq_eval01 (hl₁_hom j), (psi1B_jets n _ (v j).property).1] at hj
              simp only [show d₁ ≠ 0 by omega, ↓reduceIte] at hj
              by_cases hn0 : n = 0
              · subst hn0; simpa [jet1, l1_j1] using hj
              · have h2n : 2 * n ≠ 0 := by omega
                have hj1v := (psi1B_jets n _ (v j).property).2 (by omega)
                rw [ite_eq_right h2n, hj1v] at hj
                simpa [jet1, l1_j1, l_p, hn0] using hj
            have hs2 : (jet1 (n + d₂) (∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j)).im =
                ∑ j : Fin 4, ((if n = 0 then 0 else (v j).val.coeff (Finsupp.single 0 1 + Finsupp.single 2 (n - 1)) * l_p j) +
                  (v j).val.coeff (Finsupp.single 2 n) * lp_j1_im j) := by
              simp only [jet1, coeff_sum, Complex.im_sum]; refine Finset.sum_congr rfl fun j _ => ?_
              have hj := congrArg Complex.im (jet1_mul (hπp_hom n _ (v j).property) (hl_p_hom j))
              rw [jet0_eq_eval01 (hl_p_hom j), hl_p_eval j, (psiPlus_jets n _ (v j).property).1] at hj
              by_cases hn0 : n = 0
              · by_cases hd2 : d₂ = 0
                · have hlp0 : lp_j1_im j = 0 := by
                    dsimp [lp_j1_im, jet1]; subst hd2
                    have hcz : (l_p_poly j).coeff (Finsupp.single 0 1 + Finsupp.single 1 0) = 0 := by
                      by_contra hnz; have := hl_p_hom j hnz
                      simp [Finsupp.weight_apply, Finsupp.sum_fintype] at this
                    rw [hcz, Complex.zero_im]
                  simpa [jet1, hn0, hd2, hlp0] using hj
                · simp only [hn0, hd2, ↓reduceIte, zero_add, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
                    zero_mul, add_zero] at hj
                  simpa [jet1, hn0, lp_j1_im] using hj
              · have hj1v := (psiPlus_jets n _ (v j).property).2 (by omega)
                by_cases hd2 : d₂ = 0
                · have hlp0 : lp_j1_im j = 0 := by
                    dsimp [lp_j1_im, jet1]; subst hd2
                    have hcz : (l_p_poly j).coeff (Finsupp.single 0 1 + Finsupp.single 1 0) = 0 := by
                      by_contra hnz; have := hl_p_hom j hnz
                      simp [Finsupp.weight_apply, Finsupp.sum_fintype] at this
                    rw [hcz, Complex.zero_im]
                  simp only [hn0, hd2, ↓reduceIte, add_zero, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
                    mul_zero, zero_add] at hj
                  rw [hj1v] at hj
                  simpa [jet1, hn0, hd2, hlp0, mul_comm] using hj
                · simp only [hn0, hd2, ↓reduceIte, Complex.add_im, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
                    mul_zero, zero_mul, add_zero, zero_add] at hj
                  rw [hj1v] at hj
                  simpa [jet1, hn0, lp_j1_im, mul_comm] using hj
            rw [hs0, hs1, hs2, Finset.mul_sum, ← Finset.sum_add_distrib]
            refine Finset.sum_congr rfl fun j _ => ?_
            rw [hlam_pt j]; ring⟩
      map_add' := fun u v => Subtype.ext (Prod.ext (by simp [map_add, add_mul, Finset.sum_add_distrib])
        (by simp [map_add, add_mul, Finset.sum_add_distrib]))
      map_smul' := fun r v => Subtype.ext (Prod.ext (by
          change (∑ j : Fin 4, π₁_R ((r • v j).val) * l₁ j) = r • ∑ j : Fin 4, π₁_R (v j).val * l₁ j
          simp only [π₁_R, Submodule.coe_smul_of_tower, MvPolynomial.smul_eq_C_mul, map_mul,
            eval₂Hom_C, Finset.mul_sum, mul_assoc])
        (by
          change (∑ j : Fin 4, π_p (((r • v j).val).map Complex.ofRealHom) * l_p_poly j) =
            r • ∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j
          simp only [π_p, Submodule.coe_smul_of_tower, MvPolynomial.smul_eq_C_mul, real_smul_mvPoly_complex,
            map_mul, map_C, Complex.ofRealHom_eq_coe, eval₂Hom_C, Finset.mul_sum, mul_assoc])) }
  have hker_step (n : ℕ) (v : Fin 4 → S n) (hv : Φ n v = 0) :
      ∃ w : Fin 4 → MvPolynomial (Fin 3) ℝ,
        (∀ j, n = 0 → w j = 0) ∧ (∀ j, 0 < n → (w j).IsHomogeneous (n - 1)) ∧
        (fun j => (v j).val) = A_R *ᵥ w :=
    plane_ker_step_rank2 M q_C hqC_hom psi1B hψ₁_ker c₁ k₁ l₁ hadj₁ c_p k_p l_p_poly hfac_p hdet_C hq_prime hq_not_dvd_φ
      n (fun j => (v j).val) (fun j => (v j).property) (congrArg (fun p => p.val.1) hv) (congrArg (fun p => p.val.2) hv)
  let Q (n : ℕ) := W n ⧸ LinearMap.range (Φ n)
  have hfin_range (n : ℕ) : Module.finrank ℝ (LinearMap.range (Φ n)) = 4 * n + 4 := by
    have hSn_fd (m : ℕ) : FiniteDimensional ℝ (S m) :=
      Module.finite_of_finrank_pos (by have := finrank_homSubmodule_fin3 ℝ m; nlinarith)
    have hrk := (Φ n).finrank_range_add_finrank_ker
    have hdom : Module.finrank ℝ (Fin 4 → S n) = 4 * Module.finrank ℝ (S n) := by
      rw [Module.finrank_pi_fintype, Finset.sum_const, Finset.card_fin, smul_eq_mul]
    cases n with
    | zero =>
      have hker0 : LinearMap.ker (Φ 0) = ⊥ := by
        rw [eq_bot_iff]; intro v hv
        obtain ⟨w, hw0, _, hAw⟩ := hker_step 0 v hv
        have hw_zero : w = 0 := funext fun k => hw0 k rfl
        rw [hw_zero, Matrix.mulVec_zero] at hAw
        funext j; apply Subtype.ext; exact congrFun hAw j
      have hS0 : Module.finrank ℝ (S 0) = 1 := by
        have h := finrank_homSubmodule_fin3 ℝ 0; norm_num at h; omega
      rw [hdom, hS0, hker0, finrank_bot, add_zero] at hrk; omega
    | succ m =>
      have hAR_hom (i j : Fin 4) : (A_R i j).IsHomogeneous 1 := by
        simp only [A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
        refine IsWeightedHomogeneous.sum _ _ _ fun r _ => ?_; rw [mul_comm]; exact (isHomogeneous_X ℝ r).C_mul _
      let Amap : (Fin 4 → S m) →ₗ[ℝ] (Fin 4 → S (m + 1)) :=
        { toFun := fun w i => ⟨(A_R *ᵥ fun j => (w j).val) i,
            IsWeightedHomogeneous.sum _ _ _ fun j _ => by
              have hm := (hAR_hom i j).mul (w j).property; rwa [show 1 + m = m + 1 by omega] at hm⟩
          map_add' := fun u v => funext fun i => Subtype.ext (by simp [Matrix.mulVec, dotProduct, mul_add, Finset.sum_add_distrib])
          map_smul' := fun r v => funext fun i => Subtype.ext (by
            change (A_R *ᵥ fun j => (r • v j).val) i = r • (A_R *ᵥ fun j => (v j).val) i
            simp only [Submodule.coe_smul_of_tower, Matrix.mulVec, dotProduct,
              MvPolynomial.smul_eq_C_mul, Finset.mul_sum, mul_left_comm]) }
      have hAmap_inj : Function.Injective Amap := by
        rw [injective_iff_map_eq_zero]; intro w hw
        have hAw0 : A_R *ᵥ (fun j => (w j).val) = 0 := funext fun i => congrArg Subtype.val (congrFun hw i)
        have hdet0 : A_R.det ≠ 0 := by
          rw [hdet_R]; intro h0
          have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℝ)) h0; simp [q_R, φ_R] at this
        have hmul : A_R.det • (fun j => (w j).val) = 0 := by
          rw [← Matrix.one_mulVec (fun j => (w j).val), ← Matrix.smul_mulVec, ← Matrix.adjugate_mul,
            ← Matrix.mulVec_mulVec, hAw0, Matrix.mulVec_zero]
        funext j; apply Subtype.ext; exact (mul_eq_zero.mp (congrFun hmul j)).resolve_left hdet0
      have hker_eq : LinearMap.ker (Φ (m + 1)) = LinearMap.range Amap := by
        apply le_antisymm
        · intro v hv
          obtain ⟨w, _, hwhom, hAw⟩ := hker_step (m + 1) v hv
          refine ⟨fun j => ⟨w j, hwhom j (Nat.succ_pos m)⟩, funext fun i => Subtype.ext (congrFun hAw i).symm⟩
        · rintro _ ⟨w, rfl⟩; change Φ (m + 1) (Amap w) = 0
          apply Subtype.ext; apply Prod.ext
          · change ∑ j : Fin 4, π₁_R ((A_R *ᵥ fun k => (w k).val) j) * l₁ j = 0
            have h1 (j : Fin 4) : π₁_R ((A_R *ᵥ fun k => (w k).val) j) =
                ∑ k : Fin 4, (∑ r : Fin 3, psi1B r • (M r).map C) j k * π₁_R (w k).val := by
              simp only [Matrix.mulVec, dotProduct, A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
                Matrix.map_apply, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₁_R]
            simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
            have hl := congrFun hl₁_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
            calc _ = (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, psi1B r • (M r).map C) j k) * π₁_R (w k).val := by
                  rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
              _ = 0 := by rw [hl, zero_mul]
          · change ∑ j : Fin 4, π_p (((A_R *ᵥ fun k => (w k).val) j).map Complex.ofRealHom) * l_p_poly j = 0
            have h1 (j : Fin 4) : π_p (((A_R *ᵥ fun k => (w k).val) j).map Complex.ofRealHom) =
                ∑ k : Fin 4, A_p j k * π_p ((w k).val.map Complex.ofRealHom) := by
              simp only [Matrix.mulVec, dotProduct, A_R, hAp_eq, Matrix.sum_apply, Matrix.smul_apply,
                smul_eq_mul, map_sum, map_mul, map_X, map_C, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π_p,
                Matrix.map_apply, RingHom.comp_apply]
            simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
            have hl := congrFun hl_p_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
            calc _ = (∑ j : Fin 4, l_p_poly j * A_p j k) * π_p ((w k).val.map Complex.ofRealHom) := by
                  rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
              _ = 0 := by rw [← hAp_eq] at hl; rw [hl, zero_mul]
      have hker_dim : Module.finrank ℝ (LinearMap.ker (Φ (m + 1))) = 4 * Module.finrank ℝ (S m) := by
        rw [hker_eq, LinearMap.finrank_range_of_inj hAmap_inj, Module.finrank_pi_fintype,
          Finset.sum_const, Finset.card_fin, smul_eq_mul]
      have hS_diff := finrank_homSubmodule_fin3 ℝ (m + 1)
      have hS_prev := finrank_homSubmodule_fin3 ℝ m
      rw [hdom, hker_dim] at hrk
      have : Module.finrank ℝ (S (m + 1)) = Module.finrank ℝ (S m) + (m + 2) := by nlinarith
      omega
  have hd_ge4 : 4 ≤ d₁ + 2 * d₂ := by
    have : FiniteDimensional ℝ (W 0) := Module.finite_of_finrank_pos (by rw [hfinW 0]; omega)
    have hle := Submodule.finrank_le (LinearMap.range (Φ 0))
    rw [hfin_range 0, hfinW 0] at hle; omega
  have hfinQ (n : ℕ) : Module.finrank ℝ (Q n) = d₁ + 2 * d₂ - 4 := by
    have : FiniteDimensional ℝ (W n) := Module.finite_of_finrank_pos (by rw [hfinW n]; omega)
    have hq := Submodule.finrank_quotient_add_finrank (LinearMap.range (Φ n))
    change Module.finrank ℝ (Q n) + Module.finrank ℝ (LinearMap.range (Φ n)) = Module.finrank ℝ (W n) at hq
    rw [hfinW n, hfin_range n] at hq; omega
  -- Multiplication by linear forms g ∈ S 1 preserves W n!
  let mulW (g : S 1) (n : ℕ) : W n →ₗ[ℝ] W (n + 1) :=
    { toFun := fun p =>
        ⟨(π₁_R g.val * p.val.1, π_p (g.val.map Complex.ofRealHom) * p.val.2), by
          have hp0 : (jet0 (n + d₂) p.val.2).im = 0 := p.property.2.2.1
          have hp1 : jet0 (2 * n + d₁) p.val.1 = (jet0 (n + d₂) p.val.2).re := p.property.2.2.2.1
          have hp2 : (jet1 (n + d₂) p.val.2).im =
              jet1 (2 * n + d₁) p.val.1 + lam * jet0 (2 * n + d₁) p.val.1 := p.property.2.2.2.2
          set g2 := g.val.coeff (Finsupp.single 2 1)
          set g0 := g.val.coeff (Finsupp.single 0 1 + Finsupp.single 2 0)
          have hg10 : jet0 (2 * 1) (π₁_R g.val) = g2 := (psi1B_jets 1 g.val g.property).1
          have hg11 : jet1 (2 * 1) (π₁_R g.val) = g0 := (psi1B_jets 1 g.val g.property).2 zero_lt_one
          have hg20 : jet0 1 (π_p (g.val.map Complex.ofRealHom)) = (g2 : ℂ) := (psiPlus_jets 1 g.val g.property).1
          have hg21 : (jet1 1 (π_p (g.val.map Complex.ofRealHom))).im = g0 := (psiPlus_jets 1 g.val g.property).2 zero_lt_one
          have h10 : jet0 (2 * (n + 1) + d₁) (π₁_R g.val * p.val.1) = g2 * jet0 (2 * n + d₁) p.val.1 := by
            rw [show 2 * (n + 1) + d₁ = 2 * 1 + (2 * n + d₁) by omega,
              jet0_mul (hπ₁_hom 1 g.val g.property) p.property.1, hg10]
          have h20 : jet0 (n + 1 + d₂) (π_p (g.val.map Complex.ofRealHom) * p.val.2) =
              (g2 : ℂ) * jet0 (n + d₂) p.val.2 := by
            rw [show n + 1 + d₂ = 1 + (n + d₂) by omega,
              jet0_mul (hπp_hom 1 g.val g.property) p.property.2.1, hg20]
          have h11 : jet1 (2 * (n + 1) + d₁) (π₁_R g.val * p.val.1) =
              g0 * jet0 (2 * n + d₁) p.val.1 + g2 * jet1 (2 * n + d₁) p.val.1 := by
            rw [show 2 * (n + 1) + d₁ = 2 * 1 + (2 * n + d₁) by omega,
              jet1_mul (hπ₁_hom 1 g.val g.property) p.property.1, hg10, hg11,
              ite_eq_right (by omega : 2 * 1 ≠ 0), ite_eq_right (by omega : 2 * n + d₁ ≠ 0)]
          have h21 : (jet1 (n + 1 + d₂) (π_p (g.val.map Complex.ofRealHom) * p.val.2)).im =
              g0 * jet0 (2 * n + d₁) p.val.1 + g2 * (jet1 (n + d₂) p.val.2).im := by
            rw [show n + 1 + d₂ = 1 + (n + d₂) by omega,
              jet1_mul (hπp_hom 1 g.val g.property) p.property.2.1, hg20]
            by_cases hnd : n + d₂ = 0
            · have hj0' : (jet1 (n + d₂) p.val.2).im = 0 := by
                dsimp [jet1]; rw [hnd]
                have hcz : p.val.2.coeff (Finsupp.single 0 1 + Finsupp.single 1 0) = 0 := by
                  by_contra hnz; have hdeg := p.property.2.1 hnz; rw [hnd] at hdeg
                  simp [Finsupp.weight_apply, Finsupp.sum_fintype] at hdeg
                rw [hcz, Complex.zero_im]
              rw [ite_eq_right Nat.one_ne_zero, ite_eq_left hnd, add_zero, Complex.mul_im, hp0, mul_zero,
                zero_add, hg21, ← hp1, hj0']; ring
            · rw [ite_eq_right Nat.one_ne_zero, ite_eq_right hnd, Complex.add_im, Complex.mul_im, Complex.mul_im,
                hp0, mul_zero, zero_add, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero,
                hg21, ← hp1]
          exact ⟨by have hm := (hπ₁_hom 1 g.val g.property).mul p.property.1
                    rwa [show 2 * 1 + (2 * n + d₁) = 2 * (n + 1) + d₁ by omega] at hm,
            by have hm := (hπp_hom 1 g.val g.property).mul p.property.2.1
               rwa [show 1 + (n + d₂) = n + 1 + d₂ by omega] at hm,
            by simp [h20, hp0],
            by simp [h10, h20, hp1],
            by rw [h10, h11, h21, hp2]; ring⟩⟩
      map_add' := fun x y => Subtype.ext (Prod.ext (by simp [mul_add]) (by simp [mul_add]))
      map_smul' := fun r x => Subtype.ext (Prod.ext (by
          change π₁_R g.val * (r • x.val.1) = r • (π₁_R g.val * x.val.1)
          rw [MvPolynomial.smul_eq_C_mul, MvPolynomial.smul_eq_C_mul]; ring)
        (by
          change π_p (g.val.map Complex.ofRealHom) * (r • x.val.2) = r • (π_p (g.val.map Complex.ofRealHom) * x.val.2)
          rw [real_smul_mvPoly_complex, real_smul_mvPoly_complex]; ring)) }
  have hmulW_range (g : S 1) (n : ℕ) :
      LinearMap.range (Φ n) ≤ Submodule.comap (mulW g n) (LinearMap.range (Φ (n + 1))) := by
    rintro _ ⟨v, rfl⟩
    refine ⟨fun j => ⟨g.val * (v j).val, by rw [show n + 1 = 1 + n by omega]; exact g.property.mul (v j).property⟩, ?_⟩
    apply Subtype.ext; apply Prod.ext
    · change ∑ j, π₁_R (g.val * (v j).val) * l₁ j = π₁_R g.val * ∑ j, π₁_R (v j).val * l₁ j
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, mul_assoc]
    · change ∑ j, π_p ((g.val * (v j).val).map Complex.ofRealHom) * l_p_poly j =
        π_p (g.val.map Complex.ofRealHom) * ∑ j, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, map_mul, mul_assoc]
  let μ (g : S 1) (n : ℕ) : Q n →ₗ[ℝ] Q (n + 1) :=
    Submodule.mapQ (LinearMap.range (Φ n)) (LinearMap.range (Φ (n + 1))) (mulW g n) (hmulW_range g n)
  have hμ_comm (g h : S 1) (n : ℕ) : (μ g (n + 1)).comp (μ h n) = (μ h (n + 1)).comp (μ g n) := by
    apply Submodule.linearMap_qext; apply LinearMap.ext; intro p
    change Submodule.Quotient.mk _ = Submodule.Quotient.mk _
    congr 1; apply Subtype.ext; apply Prod.ext <;> (simp [mulW]; ring)
  let coordS (r : Fin 3) : S 1 := ⟨X r, isHomogeneous_X ℝ r⟩
  let g0S : S 1 := ⟨X 2 - X 1, (isHomogeneous_X ℝ 2).sub (isHomogeneous_X ℝ 1)⟩
  -- Injectivity of μ g0S n (g₀ = X 2 - X 1, β = 1, 4 roots ![1, -1, I, -I])
  have hμg0_inj (n : ℕ) : Function.Injective (μ g0S n) := by
    rw [injective_iff_map_eq_zero]; intro qx hqx
    obtain ⟨w', rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    rw [Submodule.Quotient.mk_eq_zero]
    obtain ⟨v, hv⟩ := (Submodule.Quotient.mk_eq_zero _).mp hqx
    have hv1 : ∑ j : Fin 4, π₁_R (v j).val * l₁ j = π₁_R (X 2 - C (1 : ℝ) * X 1) * w'.val.1 := by
      have h1 := congrArg (fun p : W (n + 1) => p.val.1) hv
      simpa [Φ, mulW, g0S] using h1
    have hv2 : ∑ j : Fin 4, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j =
        π_p ((X 2 - C (1 : ℝ) * X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w'.val.2 := by
      have h2 := congrArg (fun p : W (n + 1) => p.val.2) hv
      simpa [Φ, mulW, g0S] using h2
    have hr_inj : Function.Injective (![1, -1, Complex.I, -Complex.I] : Fin 4 → ℂ) := by
      intro i j hij
      have hre := congrArg Complex.re hij
      have him := congrArg Complex.im hij
      match i, j with
      | 0, 0 | 1, 1 | 2, 2 | 3, 3 => rfl
      | 0, 1 | 0, 2 | 0, 3 | 1, 0 | 1, 2 | 1, 3 | 2, 0 | 2, 1 | 3, 0 | 3, 1 => norm_num at hre
      | 2, 3 | 3, 2 => norm_num at him
    obtain ⟨uR, v', _, hv'_hom, hv'_eq⟩ :=
      plane_line_div_step_rank2 M q_C hqC_hom 1 psi1B hψ₁_pts c₁ k₁ l₁ hadj₁ c_p k_p l_p_poly hfac_p hdet_C
        (1 : ℂ) one_ne_zero 1 (-1) hr_inj (fun t => by simp [q_C]; ring) n
        (fun j => (v j).val) (fun j => (v j).property) w'.val.1 w'.val.2 hv1 hv2
    refine ⟨fun j => ⟨v' j, hv'_hom j⟩, ?_⟩
    have hπ₁_nz : π₁_R (X 2 - C (1 : ℝ) * X 1) ≠ 0 := fun h0 => by
      have := congrArg (MvPolynomial.eval (![0, 1] : Fin 2 → ℝ)) h0; simp [π₁_R, psi1B] at this
    have hπp_nz : π_p ((X 2 - C (1 : ℝ) * X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ≠ 0 := fun h0 => by
      have := congrArg (MvPolynomial.eval (![0, 1] : Fin 2 → ℂ)) h0; simp [π_p, psiPlus] at this
    have hsum_Au1 : ∑ j : Fin 4, π₁_R ((A_R *ᵥ uR) j) * l₁ j = 0 := by
      have h1 (j : Fin 4) : π₁_R ((A_R *ᵥ uR) j) = ∑ k : Fin 4, (∑ r : Fin 3, psi1B r • (M r).map C) j k * π₁_R (uR k) := by
        simp only [Matrix.mulVec, dotProduct, A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
          Matrix.map_apply, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₁_R]
      simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
      have hl := congrFun hl₁_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
      calc _ = (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, psi1B r • (M r).map C) j k) * π₁_R (uR k) := by
            rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = 0 := by rw [hl, zero_mul]
    have hsum_Au2 : ∑ j : Fin 4, π_p (((A_R *ᵥ uR) j).map Complex.ofRealHom) * l_p_poly j = 0 := by
      have h1 (j : Fin 4) : π_p (((A_R *ᵥ uR) j).map Complex.ofRealHom) =
          ∑ k : Fin 4, A_p j k * π_p ((uR k).map Complex.ofRealHom) := by
        simp only [Matrix.mulVec, dotProduct, A_R, hAp_eq, Matrix.sum_apply, Matrix.smul_apply,
          smul_eq_mul, map_sum, map_mul, map_X, map_C, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π_p,
          Matrix.map_apply, RingHom.comp_apply]
      simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
      have hl := congrFun hl_p_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
      calc _ = (∑ j : Fin 4, l_p_poly j * A_p j k) * π_p ((uR k).map Complex.ofRealHom) := by
            rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = 0 := by rw [← hAp_eq] at hl; rw [hl, zero_mul]
    apply Subtype.ext; apply Prod.ext
    · apply mul_left_cancel₀ hπ₁_nz
      change π₁_R (X 2 - C (1 : ℝ) * X 1) * ∑ j : Fin 4, π₁_R (v' j) * l₁ j = π₁_R (X 2 - C (1 : ℝ) * X 1) * w'.val.1
      rw [← hv1, ← sub_zero (∑ j, π₁_R (v j).val * l₁ j), ← hsum_Au1, ← Finset.sum_sub_distrib, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      have h := congrArg π₁_R (hv'_eq j); rw [map_sub, map_mul] at h; linear_combination -l₁ j * h
    · apply mul_left_cancel₀ hπp_nz
      change π_p ((X 2 - C (1 : ℝ) * X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
          ∑ j : Fin 4, π_p ((v' j).map Complex.ofRealHom) * l_p_poly j =
        π_p ((X 2 - C (1 : ℝ) * X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w'.val.2
      rw [← hv2, ← sub_zero (∑ j, π_p ((v j).val.map Complex.ofRealHom) * l_p_poly j), ← hsum_Au2,
        ← Finset.sum_sub_distrib, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      have h := congrArg (fun f => π_p (f.map Complex.ofRealHom)) (hv'_eq j)
      rw [map_sub, map_sub, map_mul, map_mul] at h; linear_combination -l_p_poly j * h
  have hQ_fd (n : ℕ) : FiniteDimensional ℝ (Q n) :=
    Module.finite_of_finrank_pos (by rw [hfinQ n]; omega)
  let μg0_equiv (n : ℕ) : Q n ≃ₗ[ℝ] Q (n + 1) :=
    letI : FiniteDimensional ℝ (Q n) := hQ_fd n
    letI : FiniteDimensional ℝ (Q (n + 1)) := hQ_fd (n + 1)
    LinearEquiv.ofBijective (μ g0S n)
      ⟨hμg0_inj n, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (by rw [hfinQ n, hfinQ (n + 1)])).mp (hμg0_inj n)⟩
  let e : ∀ n : ℕ, Q 0 ≃ₗ[ℝ] Q n := Nat.rec (LinearEquiv.refl ℝ (Q 0)) fun n en => en.trans (μg0_equiv n)
  let Top (r : Fin 3) : Module.End ℝ (Q 0) := (μg0_equiv 0).symm.toLinearMap.comp (μ (coordS r) 0)
  have he_Top (r : Fin 3) (n : ℕ) (x : Q 0) : e (n + 1) (Top r x) = μ (coordS r) n (e n x) := by
    induction n with
    | zero => exact (μg0_equiv 0).apply_symm_apply _
    | succ m ih =>
      change μ g0S (m + 1) (e (m + 1) (Top r x)) = μ (coordS r) (m + 1) (μ g0S m (e m x))
      rw [ih]; exact congrArg (fun L : Q m →ₗ[ℝ] Q (m + 2) => L (e m x)) (hμ_comm g0S (coordS r) m)
  have hTop_diff : Top 2 - Top 1 = 1 := by
    apply LinearMap.ext; intro x; apply (e 1).injective
    change e (0 + 1) (Top 2 x - Top 1 x) = μ g0S 0 x
    rw [map_sub, he_Top 2 0, he_Top 1 0]
    obtain ⟨w', rfl⟩ := Submodule.Quotient.mk_surjective _ x
    change Submodule.Quotient.mk _ - Submodule.Quotient.mk _ = Submodule.Quotient.mk _
    rw [← Submodule.Quotient.mk_sub]; congr 1; apply Subtype.ext; apply Prod.ext
    · simp [mulW, coordS, g0S, sub_mul]
    · simp [mulW, coordS, g0S, sub_mul]
  have hTop_comm (r s : Fin 3) : Top r ∘ₗ Top s = Top s ∘ₗ Top r := by
    apply LinearMap.ext; intro x; apply (e 2).injective
    change e (1 + 1) (Top r (Top s x)) = e (1 + 1) (Top s (Top r x))
    rw [he_Top r 1, he_Top s 1]
    change μ (coordS r) 1 (e (0 + 1) (Top s x)) = μ (coordS s) 1 (e (0 + 1) (Top r x))
    rw [he_Top s 0, he_Top r 0]
    exact congrArg (fun L : Q 0 →ₗ[ℝ] Q 2 => L x) (hμ_comm (coordS r) (coordS s) 0)
  -- Nilpotency 1: S_φ = Top 0 ^ 2 + Top 1 ^ 2 satisfies S_φ ^ N₁ = 0
  let S_φ : Module.End ℝ (Q 0) := Top 0 ^ 2 + Top 1 ^ 2
  have hφ_pow_act : ∀ (k : ℕ) (w' : W 0),
      ∃ p : W (2 * k), e (2 * k) ((S_φ ^ k) (Submodule.Quotient.mk w')) = Submodule.Quotient.mk p ∧
        p.val.1 = π₁_R (φ_R ^ k) * w'.val.1 ∧
        (0 < k → p.val.2 = 0) := by
    intro k; induction k with
    | zero => intro w'; exact ⟨w', by simp [e], by simp, fun h => absurd h (lt_irrefl 0)⟩
    | succ k ih =>
      intro w'
      obtain ⟨pk, hpk_eq, hpk1, _⟩ := ih w'
      have hstep (x : Q 0) : e (2 * (k + 1)) (S_φ x) =
          μ (coordS 0) (2 * k + 1) (μ (coordS 0) (2 * k) (e (2 * k) x)) +
          μ (coordS 1) (2 * k + 1) (μ (coordS 1) (2 * k) (e (2 * k) x)) := by
        simp only [S_φ, LinearMap.add_apply, map_add, sq, mul_apply_eq_comp]
        change e ((2 * k + 1) + 1) (Top 0 (Top 0 x)) + e ((2 * k + 1) + 1) (Top 1 (Top 1 x)) = _
        rw [he_Top 0 (2 * k + 1), he_Top 0 (2 * k), he_Top 1 (2 * k + 1), he_Top 1 (2 * k)]
      refine ⟨mulW (coordS 0) (2 * k + 1) (mulW (coordS 0) (2 * k) pk) +
              mulW (coordS 1) (2 * k + 1) (mulW (coordS 1) (2 * k) pk), ?_, ?_, fun _ => ?_⟩
      · rw [pow_succ', mul_apply_eq_comp, hstep, hpk_eq]; rfl
      · change π₁_R (X 0) * (π₁_R (X 0) * pk.val.1) + π₁_R (X 1) * (π₁_R (X 1) * pk.val.1) = _
        rw [hpk1, pow_succ', map_mul]; simp only [φ_R, map_add, map_pow]; ring
      · change π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
              (π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * pk.val.2) +
            π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
              (π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * pk.val.2) = 0
        have h0 : π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
            π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 = 0 := by
          simp [π_p, psiPlus, mul_pow, ← map_pow, Complex.I_sq]
        calc _ = (π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
              π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2) * pk.val.2 := by ring
          _ = 0 := by rw [h0, zero_mul]
  obtain ⟨M₁, hM₁⟩ := primitive4_bezout_hom l₁ d₁ hl₁_prim hl₁_hom
  let N₁ := M₁ + 2
  have hnil_φ : S_φ ^ N₁ = 0 := by
    apply LinearMap.ext; intro qx; obtain ⟨w', rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    apply (e (2 * N₁)).injective
    obtain ⟨pN, hpN_eq, hpN1, hpN2⟩ := hφ_pow_act N₁ w'
    rw [LinearMap.zero_apply, map_zero, hpN_eq, Submodule.Quotient.mk_eq_zero]
    have hφ_hom : (φ_R ^ (N₁ - 1)).IsHomogeneous (2 * (N₁ - 1)) := by simpa [mul_comm] using hφ2_R.pow (N₁ - 1)
    have htarget_hom : (π₁_R (φ_R ^ (N₁ - 1)) * w'.val.1).IsHomogeneous (4 * (N₁ - 1) + d₁) := by
      have hm := (hπ₁_hom (2 * (N₁ - 1)) _ hφ_hom).mul w'.property.1
      rwa [show 2 * (2 * (N₁ - 1)) + (2 * 0 + d₁) = 4 * (N₁ - 1) + d₁ by omega] at hm
    obtain ⟨f, hf_hom, hf_sum⟩ := hM₁ (4 * (N₁ - 1)) (by omega) _ htarget_hom
    choose u hu_hom hu_eq using fun j => hψ₁_surj (2 * (N₁ - 1)) (f j)
      (by rw [show 2 * (2 * (N₁ - 1)) = 4 * (N₁ - 1) by omega]; exact hf_hom j)
    refine ⟨fun j => ⟨φ_R * u j, by have hm := hφ2_R.mul (hu_hom j); rwa [show 2 + 2 * (N₁ - 1) = 2 * N₁ by omega] at hm⟩, ?_⟩
    apply Subtype.ext; apply Prod.ext
    · rw [hpN1]; change ∑ j : Fin 4, π₁_R (φ_R * u j) * l₁ j = π₁_R (φ_R ^ N₁) * w'.val.1
      simp_rw [map_mul, hu_eq, mul_assoc, ← Finset.mul_sum, hf_sum, ← mul_assoc, ← map_mul, ← pow_succ']
      rw [show N₁ - 1 + 1 = N₁ by omega]
    · rw [hpN2 (by omega)]; change ∑ j : Fin 4, π_p ((φ_R * u j).map Complex.ofRealHom) * l_p_poly j = 0
      refine Finset.sum_eq_zero fun j _ => ?_
      have h0 : π_p (φ_R.map Complex.ofRealHom) = 0 := by
        have h1 : φ_R.map Complex.ofRealHom = (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 3) ℂ) := by simp [φ_R]
        rw [h1]; exact psiPlus_phi_zero
      rw [map_mul, map_mul, h0, zero_mul, zero_mul]
  -- Nilpotency 2: S_sum = Top 1 + Top 2 satisfies S_sum ^ N₂ = 0!
  let S_sum : Module.End ℝ (Q 0) := Top 1 + Top 2
  have hsum_pow_act : ∀ (k : ℕ) (w' : W 0),
      ∃ p : W k, e k ((S_sum ^ k) (Submodule.Quotient.mk w')) = Submodule.Quotient.mk p ∧
        p.val.1 = (X 0 ^ 2 + X 1 ^ 2) ^ k * w'.val.1 ∧
        p.val.2 = (X 0 + X 1) ^ k * w'.val.2 := by
    intro k; induction k with
    | zero => intro w'; exact ⟨w', by simp [e], by simp, by simp⟩
    | succ k ih =>
      intro w'; obtain ⟨pk, hpk_eq, hpk1, hpk2⟩ := ih w'
      have hstep (x : Q 0) : e (k + 1) (S_sum x) = μ (coordS 1) k (e k x) + μ (coordS 2) k (e k x) := by
        simp only [S_sum, LinearMap.add_apply, map_add]; rw [he_Top 1 k, he_Top 2 k]
      refine ⟨mulW (coordS 1) k pk + mulW (coordS 2) k pk, ?_, ?_, ?_⟩
      · rw [pow_succ', mul_apply_eq_comp, hstep, hpk_eq]; rfl
      · change π₁_R (X 1) * pk.val.1 + π₁_R (X 2) * pk.val.1 = _
        have h1 : π₁_R (X 1) = X 0 ^ 2 := by simp [π₁_R, psi1B]
        have h2 : π₁_R (X 2) = X 1 ^ 2 := by simp [π₁_R, psi1B]
        rw [hpk1, pow_succ', h1, h2]; ring
      · change π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * pk.val.2 +
            π_p ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * pk.val.2 = _
        have h1 : π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) = X 0 := by simp [π_p, psiPlus]
        have h2 : π_p ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) = X 1 := by simp [π_p, psiPlus]
        rw [hpk2, pow_succ', h1, h2]; ring
  obtain ⟨M₂, hM₂⟩ := real_bezout_plus l_p l_p_poly d₂ hl_p_prim hl_p_hom hl_p_eval
  let N₂ := M₁ + M₂ + 4
  have hnil_sum : S_sum ^ N₂ = 0 := by
    apply LinearMap.ext; intro qx; obtain ⟨w', rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    apply (e N₂).injective
    obtain ⟨pN, hpN_eq, hpN1, hpN2⟩ := hsum_pow_act N₂ w'
    rw [LinearMap.zero_apply, map_zero, hpN_eq, Submodule.Quotient.mk_eq_zero]
    -- Step A: match 0-jet and 1-jet at p using v0 supported on a single coordinate j₀ with l_p j₀ ≠ 0!
    obtain ⟨j₀, hj₀⟩ := hl₁_01
    have hlp_j0 : l_p j₀ ≠ 0 := hj₀
    set α : ℝ := jet0 (2 * N₂ + d₁) pN.val.1 / l_p j₀
    set β : ℝ := (jet1 (2 * N₂ + d₁) pN.val.1 - α * l1_j1 j₀) / l_p j₀
    let f0 : MvPolynomial (Fin 3) ℝ := (X 1 + X 2) * (C α * X 2 ^ (N₂ - 1) + C β * X 0 * X 2 ^ (N₂ - 2))
    have hf0_hom : f0.IsHomogeneous N₂ := by
      have h1 : (X 1 + X 2 : MvPolynomial (Fin 3) ℝ).IsHomogeneous 1 :=
        (isHomogeneous_X ℝ 1).add (isHomogeneous_X ℝ 2)
      have h2a : (C α * X 2 ^ (N₂ - 1) : MvPolynomial (Fin 3) ℝ).IsHomogeneous (N₂ - 1) :=
        (isHomogeneous_X_pow ℝ (2 : Fin 3) (N₂ - 1)).C_mul α
      have h2b : (C β * X 0 * X 2 ^ (N₂ - 2) : MvPolynomial (Fin 3) ℝ).IsHomogeneous (N₂ - 1) := by
        rw [mul_assoc]
        have hm := ((isHomogeneous_X ℝ (0 : Fin 3)).mul (isHomogeneous_X_pow ℝ (2 : Fin 3) (N₂ - 2))).C_mul β
        rwa [show 1 + (N₂ - 2) = N₂ - 1 by omega] at hm
      have hm := h1.mul (h2a.add h2b); rwa [show 1 + (N₂ - 1) = N₂ by omega] at hm
    let v0 : Fin 4 → S N₂ := fun j => if j = j₀ then ⟨f0, hf0_hom⟩ else 0
    let rem : W N₂ := pN - Φ N₂ v0
    have hrem1_fac : ∃ r1 : MvPolynomial (Fin 2) ℝ, r1.IsHomogeneous (2 * (N₂ - 1) + d₁) ∧
        rem.val.1 = (X 0 ^ 2 + X 1 ^ 2) * r1 := by
      refine ⟨(X 0 ^ 2 + X 1 ^ 2) ^ (N₂ - 1) * w'.val.1 -
          (C α * (X 1 ^ 2) ^ (N₂ - 1) + C β * (X 0 * X 1) * (X 1 ^ 2) ^ (N₂ - 2)) * l₁ j₀, ?_, ?_⟩
      · have hsq : ((X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ) ^ (N₂ - 1)).IsHomogeneous (2 * (N₂ - 1)) := by
          have h2 : (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ).IsHomogeneous 2 :=
            (isHomogeneous_X_pow ℝ (0 : Fin 2) 2).add (isHomogeneous_X_pow ℝ (1 : Fin 2) 2)
          simpa [mul_comm] using h2.pow (N₂ - 1)
        have ha : (C α * ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2) ^ (N₂ - 1)).IsHomogeneous (2 * (N₂ - 1)) := by
          simpa [mul_comm] using ((isHomogeneous_X_pow ℝ (1 : Fin 2) 2).pow (N₂ - 1)).C_mul α
        have hb : (C β * (X 0 * X 1) * ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2) ^ (N₂ - 2)).IsHomogeneous (2 * (N₂ - 1)) := by
          rw [mul_assoc]
          have hm := (((isHomogeneous_X ℝ 0).mul (isHomogeneous_X ℝ 1)).mul
            ((isHomogeneous_X_pow ℝ (1 : Fin 2) 2).pow (N₂ - 2))).C_mul β
          rwa [show 2 + 2 * (N₂ - 2) = 2 * (N₂ - 1) by omega] at hm
        have h1 := hsq.mul w'.property.1
        rw [show 2 * (N₂ - 1) + (2 * 0 + d₁) = 2 * (N₂ - 1) + d₁ by omega] at h1
        exact h1.sub ((ha.add hb).mul (hl₁_hom j₀))
      · change pN.val.1 - ∑ j : Fin 4, π₁_R (v0 j).val * l₁ j = _
        rw [hpN1, Finset.sum_eq_single j₀]
        · have hv0j : (v0 j₀).val = f0 := by simp [v0]
          have hf0_1 : π₁_R f0 = (X 0 ^ 2 + X 1 ^ 2) *
              (C α * (X 1 ^ 2) ^ (N₂ - 1) + C β * (X 0 * X 1) * (X 1 ^ 2) ^ (N₂ - 2)) := by
            simp [f0, π₁_R, psi1B]
          have hpowN : (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ) ^ N₂ =
              (X 0 ^ 2 + X 1 ^ 2) * (X 0 ^ 2 + X 1 ^ 2) ^ (N₂ - 1) := by
            conv_lhs => rw [show N₂ = (N₂ - 1) + 1 by omega]
            rw [pow_succ']
          rw [hv0j, hf0_1, hpowN]; ring
        · intro j _ hj; simp [v0, hj]
        · intro h; exact absurd (Finset.mem_univ j₀) h
    have hrem2_fac : ∃ r2 : MvPolynomial (Fin 2) ℂ, r2.IsHomogeneous ((N₂ - 1) + d₂) ∧
        rem.val.2 = (X 0 + X 1) * r2 := by
      refine ⟨(X 0 + X 1) ^ (N₂ - 1) * w'.val.2 -
          (C (α : ℂ) * X 1 ^ (N₂ - 1) + C (β : ℂ) * (C Complex.I * X 0) * X 1 ^ (N₂ - 2)) * l_p_poly j₀, ?_, ?_⟩
      · have h1 : ((X 0 + X 1 : MvPolynomial (Fin 2) ℂ) ^ (N₂ - 1)).IsHomogeneous (N₂ - 1) := by
          simpa using ((isHomogeneous_X ℂ 0).add (isHomogeneous_X ℂ 1)).pow (N₂ - 1)
        have ha : (C (α : ℂ) * (X 1 : MvPolynomial (Fin 2) ℂ) ^ (N₂ - 1)).IsHomogeneous (N₂ - 1) :=
          (isHomogeneous_X_pow ℂ (1 : Fin 2) (N₂ - 1)).C_mul _
        have hb : (C (β : ℂ) * (C Complex.I * X 0) * (X 1 : MvPolynomial (Fin 2) ℂ) ^ (N₂ - 2)).IsHomogeneous (N₂ - 1) := by
          rw [mul_assoc]
          have hm := (((isHomogeneous_X ℂ 0).C_mul Complex.I).mul
            (isHomogeneous_X_pow ℂ (1 : Fin 2) (N₂ - 2))).C_mul (β : ℂ)
          rwa [show 1 + (N₂ - 2) = N₂ - 1 by omega] at hm
        have h1w := h1.mul w'.property.2.1
        rw [show N₂ - 1 + (0 + d₂) = N₂ - 1 + d₂ by omega] at h1w
        exact h1w.sub ((ha.add hb).mul (hl_p_hom j₀))
      · change pN.val.2 - ∑ j : Fin 4, π_p ((v0 j).val.map Complex.ofRealHom) * l_p_poly j = _
        rw [hpN2, Finset.sum_eq_single j₀]
        · have hv0j : (v0 j₀).val = f0 := by simp [v0]
          have hf0_2 : π_p (f0.map Complex.ofRealHom) = (X 0 + X 1) *
              (C (α : ℂ) * X 1 ^ (N₂ - 1) + C (β : ℂ) * (C Complex.I * X 0) * X 1 ^ (N₂ - 2)) := by
            simp [f0, π_p, psiPlus]
          have hpowN : (X 0 + X 1 : MvPolynomial (Fin 2) ℂ) ^ N₂ =
              (X 0 + X 1) * (X 0 + X 1) ^ (N₂ - 1) := by
            conv_lhs => rw [show N₂ = (N₂ - 1) + 1 by omega]
            rw [pow_succ']
          rw [hv0j, hf0_2, hpowN]; ring
        · intro j _ hj; simp [v0, hj]
        · intro h; exact absurd (Finset.mem_univ j₀) h
    -- Check that rem has jet0 = 0 and jet1 = 0 on C₁, hence also jet0 = 0 and Im(jet1) = 0 on L_+!
    have hΦv0_1 : (Φ N₂ v0).val.1 = π₁_R f0 * l₁ j₀ := by
      change ∑ j : Fin 4, π₁_R (v0 j).val * l₁ j = _
      rw [Finset.sum_eq_single j₀]
      · simp [v0]
      · intro j _ hj; simp [v0, hj]
      · intro h; exact absurd (Finset.mem_univ j₀) h
    have hf0_j0 : f0.coeff (Finsupp.single 2 N₂) = α := by
      have hev := (psi1B_jets N₂ f0 hf0_hom).1
      rw [jet0_eq_eval01 (hπ₁_hom N₂ f0 hf0_hom)] at hev
      rw [← hev]; simp [f0, π₁_R, psi1B]
    have hf0_j1 : f0.coeff (Finsupp.single 0 1 + Finsupp.single 2 (N₂ - 1)) = β := by
      have h1 : jet1 (2 * N₂) (π₁_R f0) = β := by
        have hp1 : π₁_R f0 = (X 0 ^ 2 + X 1 ^ 2) * (C α * X 1 ^ (2 * (N₂ - 1)) + C β * X 0 * X 1 ^ (2 * N₂ - 3)) := by
          have hbase : π₁_R f0 = (X 0 ^ 2 + X 1 ^ 2) *
              (C α * (X 1 ^ 2) ^ (N₂ - 1) + C β * (X 0 * X 1) * (X 1 ^ 2) ^ (N₂ - 2)) := by
            simp [f0, π₁_R, psi1B]
          have hpow : X 1 * X 1 ^ (2 * (N₂ - 2)) = (X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * N₂ - 3) := by
            rw [← pow_succ']; exact congrArg ((X 1 : MvPolynomial (Fin 2) ℝ) ^ ·) (by omega)
          calc π₁_R f0 = (X 0 ^ 2 + X 1 ^ 2) *
                (C α * (X 1 ^ 2) ^ (N₂ - 1) + C β * (X 0 * X 1) * (X 1 ^ 2) ^ (N₂ - 2)) := hbase
            _ = (X 0 ^ 2 + X 1 ^ 2) *
                (C α * X 1 ^ (2 * (N₂ - 1)) + C β * X 0 * (X 1 * X 1 ^ (2 * (N₂ - 2)))) := by
                rw [← pow_mul, ← pow_mul]; ring
            _ = (X 0 ^ 2 + X 1 ^ 2) * (C α * X 1 ^ (2 * (N₂ - 1)) + C β * X 0 * X 1 ^ (2 * N₂ - 3)) := by
                rw [hpow]
        have hsq : (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ).IsHomogeneous 2 :=
          (isHomogeneous_X_pow ℝ (0 : Fin 2) 2).add (isHomogeneous_X_pow ℝ (1 : Fin 2) 2)
        have hq' : (C α * X 1 ^ (2 * (N₂ - 1)) + C β * X 0 * X 1 ^ (2 * N₂ - 3) : MvPolynomial (Fin 2) ℝ).IsHomogeneous (2 * (N₂ - 1)) := by
          refine ((isHomogeneous_X_pow ℝ (1 : Fin 2) _).C_mul α).add ?_
          rw [mul_assoc]
          have hm := ((isHomogeneous_X ℝ 0).mul (isHomogeneous_X_pow ℝ (1 : Fin 2) (2 * N₂ - 3))).C_mul β
          rwa [show 1 + (2 * N₂ - 3) = 2 * (N₂ - 1) by omega] at hm
        have hstep : jet1 (2 * N₂) (π₁_R f0) =
            jet1 (2 + 2 * (N₂ - 1)) ((X 0 ^ 2 + X 1 ^ 2) * (C α * X 1 ^ (2 * (N₂ - 1)) + C β * X 0 * X 1 ^ (2 * N₂ - 3))) := by
          rw [hp1]; exact congrArg (fun d => jet1 d _) (by omega)
        rw [hstep, jet1_mul hsq hq']
        have hs0 : jet0 2 (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ) = 1 := by
          rw [jet0_eq_eval01 hsq]; simp
        have hs1 : jet1 2 (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ) = 0 := by
          have hne0 : Finsupp.single (0 : Fin 2) 2 ≠ Finsupp.single 0 1 + Finsupp.single 1 1 := fun h => by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
          have hne1 : Finsupp.single (1 : Fin 2) 2 ≠ Finsupp.single 0 1 + Finsupp.single 1 1 := fun h => by
            have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
          have hX2 (i : Fin 2) : (X i : MvPolynomial (Fin 2) ℝ) ^ 2 = monomial (Finsupp.single i 2) 1 := by
            rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
          dsimp [jet1]
          rw [hX2 0, hX2 1, coeff_monomial, coeff_monomial, ite_eq_right hne0, ite_eq_right hne1, add_zero]
        have hq1 : jet1 (2 * (N₂ - 1)) (C α * X 1 ^ (2 * (N₂ - 1)) + C β * X 0 * X 1 ^ (2 * N₂ - 3)) = β := by
          dsimp [jet1]; rw [coeff_C_mul]
          have h1' : ((X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * (N₂ - 1))).coeff
              (Finsupp.single 0 1 + Finsupp.single 1 (2 * (N₂ - 1) - 1)) = 0 := by
            simp [X, monomial_pow, coeff_monomial]
            intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
          have h2' : (C β * X 0 * (X 1 : MvPolynomial (Fin 2) ℝ) ^ (2 * N₂ - 3)).coeff
              (Finsupp.single 0 1 + Finsupp.single 1 (2 * (N₂ - 1) - 1)) = β := by
            rw [mul_assoc, coeff_C_mul, X, X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one,
              monomial_mul_monomial, one_mul, coeff_monomial]
            have heq : Finsupp.single (0 : Fin 2) 1 + Finsupp.single 1 (2 * N₂ - 3) =
                Finsupp.single 0 1 + Finsupp.single 1 (2 * (N₂ - 1) - 1) :=
              congrArg (fun k => Finsupp.single (0 : Fin 2) 1 + Finsupp.single 1 k) (by omega)
            rw [heq, ite_eq_left rfl, mul_one]
          rw [h1', mul_zero, zero_add, h2']
        rw [ite_eq_right (by decide : (2 : ℕ) ≠ 0), ite_eq_right (by omega : 2 * (N₂ - 1) ≠ 0), hs0, hs1, hq1]; ring
      rw [← (psi1B_jets N₂ f0 hf0_hom).2 (by omega), h1]
    have hrem_j0 : jet0 (2 * N₂ + d₁) rem.val.1 = 0 := by
      have hsub : jet0 (2 * N₂ + d₁) rem.val.1 = jet0 (2 * N₂ + d₁) pN.val.1 - jet0 (2 * N₂ + d₁) (Φ N₂ v0).val.1 :=
        mv_coeff_sub pN.val.1 (Φ N₂ v0).val.1 _
      rw [hsub, hΦv0_1]
      have h := jet0_mul (hπ₁_hom N₂ f0 hf0_hom) (hl₁_hom j₀)
      rw [(psi1B_jets N₂ f0 hf0_hom).1, hf0_j0, jet0_eq_eval01 (hl₁_hom j₀)] at h
      rw [h]; dsimp [α]; rw [div_mul_cancel₀ _ hlp_j0, sub_self]
    have hrem_j1 : jet1 (2 * N₂ + d₁) rem.val.1 = 0 := by
      have hsub : jet1 (2 * N₂ + d₁) rem.val.1 = jet1 (2 * N₂ + d₁) pN.val.1 - jet1 (2 * N₂ + d₁) (Φ N₂ v0).val.1 :=
        mv_coeff_sub pN.val.1 (Φ N₂ v0).val.1 _
      rw [hsub, hΦv0_1]
      have h := jet1_mul (hπ₁_hom N₂ f0 hf0_hom) (hl₁_hom j₀)
      rw [(psi1B_jets N₂ f0 hf0_hom).1, (psi1B_jets N₂ f0 hf0_hom).2 (by omega),
        hf0_j0, hf0_j1, jet0_eq_eval01 (hl₁_hom j₀)] at h
      rw [ite_eq_right (by omega : 2 * N₂ ≠ 0), ite_eq_right (by omega : d₁ ≠ 0)] at h
      rw [h]; dsimp [β, l1_j1]; rw [div_mul_cancel₀ _ hlp_j0]; ring
    -- Since rem ∈ W N₂, we automatically get jet0 (rem.2) = 0 AND Im(jet1 (rem.2)) = 0!
    have hrem2_j0 : jet0 (N₂ + d₂) rem.val.2 = 0 :=
      Complex.ext (by rw [Complex.zero_re]; linarith [rem.property.2.2.2.1, hrem_j0])
        (by rw [Complex.zero_im]; exact rem.property.2.2.1)
    have hrem2_j1_im : (jet1 (N₂ + d₂) rem.val.2).im = 0 := by
      rw [rem.property.2.2.2.2, hrem_j0, hrem_j1]; ring
    -- Step B: Divide r1 by X 0 ^ 2 and lift via φ_R!
    obtain ⟨r1, hr1_hom, hr1_eq⟩ := hrem1_fac
    have hr1_j0 : jet0 (2 * (N₂ - 1) + d₁) r1 = 0 := by
      have h := hrem_j0; rw [hr1_eq, show 2 * N₂ + d₁ = 2 + (2 * (N₂ - 1) + d₁) by omega] at h
      have hsq : (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ).IsHomogeneous 2 :=
        (isHomogeneous_X_pow ℝ (0 : Fin 2) 2).add (isHomogeneous_X_pow ℝ (1 : Fin 2) 2)
      rw [jet0_mul hsq hr1_hom, jet0_eq_eval01 hsq] at h; simpa using h
    have hr1_j1 : jet1 (2 * (N₂ - 1) + d₁) r1 = 0 := by
      have h := hrem_j1; rw [hr1_eq, show 2 * N₂ + d₁ = 2 + (2 * (N₂ - 1) + d₁) by omega] at h
      have hsq : (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 2) ℝ).IsHomogeneous 2 :=
        (isHomogeneous_X_pow ℝ (0 : Fin 2) 2).add (isHomogeneous_X_pow ℝ (1 : Fin 2) 2)
      rw [jet1_mul hsq hr1_hom, jet0_eq_eval01 hsq, hr1_j0, ite_eq_right (show 2 * (N₂ - 1) + d₁ ≠ 0 by omega)] at h
      simpa using h
    have hr1_supp : ∀ d ∈ r1.support, 2 ≤ d 0 := by
      intro d hd; by_contra hlt; push Not at hlt
      have hdeg : d 0 + d 1 = 2 * (N₂ - 1) + d₁ := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hr1_hom (mem_support_iff.mp hd)
      have h01 : d 0 = 0 ∨ d 0 = 1 := by omega
      rcases h01 with h0 | h1
      · have hdeq : d = Finsupp.single 1 (2 * (N₂ - 1) + d₁) := Finsupp.ext fun a => by
          match a with | 0 => simp [h0] | 1 => simp; omega
        exact mem_support_iff.mp hd (hdeq ▸ hr1_j0)
      · have hdeq : d = Finsupp.single 0 1 + Finsupp.single 1 (2 * (N₂ - 1) + d₁ - 1) :=
          Finsupp.ext fun a => by match a with | 0 => simp [h1] | 1 => simp; omega
        exact mem_support_iff.mp hd (hdeq ▸ hr1_j1)
    let H1_pol : MvPolynomial (Fin 2) ℝ := ∑ d ∈ r1.support, monomial (d - Finsupp.single 0 2) (r1.coeff d)
    have hH1_hom : H1_pol.IsHomogeneous (2 * (N₂ - 2) + d₁) :=
      IsWeightedHomogeneous.sum _ _ _ fun d hd => isHomogeneous_monomial' _ _ _ (by
        have hdeg : d 0 + d 1 = 2 * (N₂ - 1) + d₁ := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hr1_hom (mem_support_iff.mp hd)
        have h2 := hr1_supp d hd
        rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_two]; simp; omega)
    have hr1_div : r1 = X 0 ^ 2 * H1_pol := by
      conv_lhs => rw [r1.as_sum]
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun d hd => ?_
      rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one, monomial_mul_monomial, one_mul]
      refine congrArg (fun e => monomial e (r1.coeff d)) (Finsupp.ext fun a => ?_)
      have h2 := hr1_supp d hd; match a with | 0 => simp; omega | 1 => simp
    obtain ⟨f1, hf1_hom, hf1_sum⟩ := hM₁ (2 * (N₂ - 2)) (by omega) H1_pol hH1_hom
    choose u1 hu1_hom hu1_eq using fun j => hψ₁_surj (N₂ - 2) (f1 j) (hf1_hom j)
    let v1 : Fin 4 → S N₂ := fun j =>
      ⟨φ_R * u1 j, by have hm := hφ2_R.mul (hu1_hom j); rwa [show 2 + (N₂ - 2) = N₂ by omega] at hm⟩
    -- Step C: Divide r2 by (-X 0) and lift via q_R!
    obtain ⟨r2, hr2_hom, hr2_eq⟩ := hrem2_fac
    have hr2_j0 : jet0 ((N₂ - 1) + d₂) r2 = 0 := by
      have h := hrem2_j0; rw [hr2_eq, show N₂ + d₂ = 1 + ((N₂ - 1) + d₂) by omega] at h
      have hlin : (X 0 + X 1 : MvPolynomial (Fin 2) ℂ).IsHomogeneous 1 :=
        (isHomogeneous_X ℂ 0).add (isHomogeneous_X ℂ 1)
      rw [jet0_mul hlin hr2_hom, jet0_eq_eval01 hlin] at h; simpa using h
    have hr2_j1_im : (jet1 ((N₂ - 1) + d₂) r2).im = 0 := by
      have h := hrem2_j1_im; rw [hr2_eq, show N₂ + d₂ = 1 + ((N₂ - 1) + d₂) by omega] at h
      have hlin : (X 0 + X 1 : MvPolynomial (Fin 2) ℂ).IsHomogeneous 1 :=
        (isHomogeneous_X ℂ 0).add (isHomogeneous_X ℂ 1)
      rw [jet1_mul hlin hr2_hom, jet0_eq_eval01 hlin, hr2_j0, ite_eq_right (show N₂ - 1 + d₂ ≠ 0 by omega)] at h
      simpa using h
    have hr2_supp : ∀ d ∈ r2.support, 1 ≤ d 0 := by
      intro d hd; by_contra hlt; push Not at hlt
      have hd0 : d 0 = 0 := by omega
      have hdeg : d 0 + d 1 = (N₂ - 1) + d₂ := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hr2_hom (mem_support_iff.mp hd)
      have hdeq : d = Finsupp.single 1 ((N₂ - 1) + d₂) := Finsupp.ext fun a => by
        match a with | 0 => simp [hd0] | 1 => simp; omega
      exact mem_support_iff.mp hd (hdeq ▸ hr2_j0)
    let H2_pol : MvPolynomial (Fin 2) ℂ := -∑ d ∈ r2.support, monomial (d - Finsupp.single 0 1) (r2.coeff d)
    have hH2_hom : H2_pol.IsHomogeneous ((N₂ - 2) + d₂) := by
      refine IsWeightedHomogeneous.neg (IsWeightedHomogeneous.sum _ _ _ fun d hd => isHomogeneous_monomial' _ _ _ ?_)
      have hdeg : d 0 + d 1 = (N₂ - 1) + d₂ := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hr2_hom (mem_support_iff.mp hd)
      have h1 := hr2_supp d hd
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_two]; simp; omega
    have hr2_div : r2 = -X 0 * H2_pol := by
      dsimp only [H2_pol]; rw [neg_mul, mul_neg, neg_neg]; conv_lhs => rw [r2.as_sum]
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun d hd => ?_
      rw [X, monomial_mul_monomial, one_mul]
      refine congrArg (fun e => monomial e (r2.coeff d)) (Finsupp.ext fun a => ?_)
      have h1 := hr2_supp d hd; match a with | 0 => simp; omega | 1 => simp
    have hH2_real : (MvPolynomial.eval ![0, 1] H2_pol).im = 0 := by
      rw [← jet0_eq_eval01 hH2_hom]
      have h1 : jet1 ((N₂ - 1) + d₂) r2 = -jet0 ((N₂ - 2) + d₂) H2_pol := by
        rw [hr2_div, neg_mul]
        dsimp only [jet1, jet0]
        rw [mv_coeff_neg, show N₂ - 1 + d₂ - 1 = N₂ - 2 + d₂ by omega, coeff_X_mul]
      have him := congrArg Complex.im h1; rw [hr2_j1_im, Complex.neg_im] at him; linarith
    obtain ⟨u2, hu2_hom, hu2_sum⟩ := hM₂ (N₂ - 2) (by omega) H2_pol hH2_hom hH2_real
    let v2 : Fin 4 → S N₂ := fun j =>
      ⟨q_R * u2 j, by have hm := hqR_hom.mul (hu2_hom j); rwa [show 2 + (N₂ - 2) = N₂ by omega] at hm⟩
    -- Step D: Combine v = v0 + v1 + v2!
    refine ⟨v0 + v1 + v2, ?_⟩
    rw [map_add, map_add]; apply sub_eq_zero.mp
    rw [show Φ N₂ v0 + Φ N₂ v1 + Φ N₂ v2 - pN = (Φ N₂ v1 + Φ N₂ v2) - rem by dsimp [rem]; abel]
    apply sub_eq_zero.mpr; apply Subtype.ext; apply Prod.ext
    · change (∑ j : Fin 4, π₁_R (φ_R * u1 j) * l₁ j) + (∑ j : Fin 4, π₁_R (q_R * u2 j) * l₁ j) = rem.val.1
      have hq1_0 : π₁_R q_R = 0 := by simp [q_R, π₁_R, psi1B]; ring
      have h2_0 : ∑ j : Fin 4, π₁_R (q_R * u2 j) * l₁ j = 0 :=
        Finset.sum_eq_zero fun j _ => by rw [map_mul, hq1_0, zero_mul, zero_mul]
      rw [h2_0, add_zero, hr1_eq, hr1_div]
      have hφ1 : π₁_R φ_R = (X 0 ^ 2 + X 1 ^ 2) * X 0 ^ 2 := by
        simp only [φ_R, π₁_R, psi1B, map_add, map_pow, eval₂Hom_X', Matrix.cons_val_zero,
          Matrix.cons_val_one]; ring
      have hu1_eq' (j : Fin 4) : π₁_R (u1 j) = f1 j := hu1_eq j
      calc ∑ j : Fin 4, π₁_R (φ_R * u1 j) * l₁ j
          = π₁_R φ_R * ∑ j : Fin 4, f1 j * l₁ j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, hu1_eq', mul_assoc]
        _ = (X 0 ^ 2 + X 1 ^ 2) * (X 0 ^ 2 * H1_pol) := by rw [hφ1, hf1_sum]; ring
    · change (∑ j : Fin 4, π_p ((φ_R * u1 j).map Complex.ofRealHom) * l_p_poly j) +
          (∑ j : Fin 4, π_p ((q_R * u2 j).map Complex.ofRealHom) * l_p_poly j) = rem.val.2
      have hφ2_0 : π_p (φ_R.map Complex.ofRealHom) = 0 := by
        have h1 : φ_R.map Complex.ofRealHom = (X 0 ^ 2 + X 1 ^ 2 : MvPolynomial (Fin 3) ℂ) := by simp [φ_R]
        rw [h1]; exact psiPlus_phi_zero
      have h1_0 : ∑ j : Fin 4, π_p ((φ_R * u1 j).map Complex.ofRealHom) * l_p_poly j = 0 :=
        Finset.sum_eq_zero fun j _ => by rw [map_mul, map_mul, hφ2_0, zero_mul, zero_mul]
      rw [h1_0, zero_add, hr2_eq, hr2_div]
      have hq2 : π_p (q_R.map Complex.ofRealHom) = (X 0 + X 1) * (-X 0) := by
        have h0 : π_p ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) = C Complex.I * X 0 := by simp [π_p, psiPlus]
        have h1 : π_p ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) = X 0 := by simp [π_p, psiPlus]
        have h2 : π_p ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) = X 1 := by simp [π_p, psiPlus]
        simp only [q_R, map_sub, map_pow, map_mul, h0, h1, h2]
        rw [mul_pow, ← map_pow, Complex.I_sq]; simp; ring
      have hu2_sum' : ∑ j : Fin 4, π_p ((u2 j).map Complex.ofRealHom) * l_p_poly j = H2_pol := hu2_sum
      calc ∑ j : Fin 4, π_p ((q_R * u2 j).map Complex.ofRealHom) * l_p_poly j
          = π_p (q_R.map Complex.ofRealHom) * ∑ j : Fin 4, π_p ((u2 j).map Complex.ofRealHom) * l_p_poly j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, map_mul, mul_assoc]
        _ = (X 0 + X 1) * (-X 0 * H2_pol) := by rw [hq2, hu2_sum']; ring
  -- Common real eigenvector on odd-dimensional Q 0 gives immediate contradiction!
  have : FiniteDimensional ℝ (Q 0) := hQ_fd 0
  have hoddQ : Module.finrank ℝ (Q 0) % 2 = 1 := by rw [hfinQ 0]; omega
  obtain ⟨r, v, hv_ne, hv_eig⟩ := exists_common_real_eigenvector 3 hoddQ Top hTop_comm
  have hpow_act (L : Module.End ℝ (Q 0)) (lam : ℝ) (hL : L v = lam • v) (m : ℕ) : (L ^ m) v = (lam ^ m) • v := by
    induction m with
    | zero => simp
    | succ m ih => rw [pow_succ', mul_apply_eq_comp, ih, map_smul, hL, smul_smul, ← pow_succ]
  have hSφ_v : S_φ v = (r 0 ^ 2 + r 1 ^ 2) • v := by
    simp only [S_φ, LinearMap.add_apply, sq, mul_apply_eq_comp, hv_eig, map_smul, smul_smul, add_smul]
  have hφ_ev0 : r 0 ^ 2 + r 1 ^ 2 = 0 := by
    have h := hpow_act S_φ _ hSφ_v N₁; rw [hnil_φ, LinearMap.zero_apply] at h
    exact eq_zero_of_pow_eq_zero ((smul_eq_zero.mp h.symm).resolve_right hv_ne)
  have hr1 : r 1 = 0 := sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (r 0), sq_nonneg (r 1)])
  have hSsum_v : S_sum v = (r 1 + r 2) • v := by
    simp only [S_sum, LinearMap.add_apply, hv_eig, add_smul]
  have hsum_ev0 : r 1 + r 2 = 0 := by
    have h := hpow_act S_sum _ hSsum_v N₂; rw [hnil_sum, LinearMap.zero_apply] at h
    exact eq_zero_of_pow_eq_zero ((smul_eq_zero.mp h.symm).resolve_right hv_ne)
  have hdiff_ev : r 2 - r 1 = 1 := by
    have h1 : (Top 2 - Top 1) v = v := by rw [hTop_diff]; rfl
    simp only [LinearMap.sub_apply, hv_eig, ← sub_smul] at h1
    have h2 : (r 2 - r 1 - 1) • v = 0 := by rw [sub_smul, one_smul, h1, sub_self]
    exact sub_eq_zero.mp ((smul_eq_zero.mp h2).resolve_right hv_ne)
  linarith

/-! ### Section 6: Plane Selection, Normal Forms, Rank-2 Parity & Unconditional Leaf R Closure -/

private theorem psd_ker_eq_zero_of_dot_zero (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hH : H.IsSymm) (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) {x : Fin 4 → ℝ} (hx : x ⬝ᵥ (H *ᵥ x) = 0) :
    H *ᵥ x = 0 := by
  have hdot (y : Fin 4 → ℝ) : y ⬝ᵥ (H *ᵥ x) = 0 := by
    set a := y ⬝ᵥ (H *ᵥ x); set b := y ⬝ᵥ (H *ᵥ y); have hb : 0 ≤ b := hpsd y
    have hxy : x ⬝ᵥ (H *ᵥ y) = a := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hH.eq, dotProduct_comm]
    have hlin (t : ℝ) : 0 ≤ 2 * a * t + b * t ^ 2 := by
      have h0 := hpsd (x + t • y)
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
        dotProduct_smul, smul_dotProduct, smul_eq_mul, hx, hxy] at h0; linarith
    by_contra ha
    have hmul := mul_nonneg (sq_nonneg (b + 1)) (hlin (-a / (b + 1)))
    have hsimp : (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) = -(a ^ 2 * (b + 2)) := by
      field_simp [ne_of_gt (show 0 < b + 1 by linarith)]; ring
    rw [hsimp] at hmul; nlinarith [sq_pos_of_ne_zero ha]
  ext i; simpa [dotProduct_single] using hdot (Pi.single i 1)

private theorem symm_orth_diag_fin3 (A : Matrix (Fin 3) (Fin 3) ℝ) (hA : A.IsSymm) :
    ∃ (U : Matrix (Fin 3) (Fin 3) ℝ) (ev : Fin 3 → ℝ),
      Uᵀ * U = 1 ∧ U.det ≠ 0 ∧ Uᵀ * A * U = Matrix.diagonal ev := by
  have hH : A.IsHermitian := by
    rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial]; exact hA.eq
  let b := hH.eigenvectorBasis; let ev := hH.eigenvalues
  let U : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j => (b j).ofLp i
  have hdot (i j : Fin 3) : (b i).ofLp ⬝ᵥ (b j).ofLp = if i = j then 1 else 0 := by
    simpa [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, mul_comm] using
      orthonormal_iff_ite.mp b.orthonormal i j
  have hUorth : Uᵀ * U = 1 := by
    ext i j; simpa [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, U, dotProduct] using hdot i j
  have hUdet : U.det ≠ 0 := fun h0 => by
    have h := congrArg Matrix.det hUorth; rw [Matrix.det_mul, Matrix.det_transpose, h0, mul_zero, Matrix.det_one] at h
    exact zero_ne_one h
  have hUdiag : Uᵀ * A * U = Matrix.diagonal ev := by
    ext i j
    have heig : A *ᵥ (b j).ofLp = ev j • (b j).ofLp := by simpa using hH.mulVec_eigenvectorBasis j
    have h1 : (Uᵀ * A * U) i j = (b i).ofLp ⬝ᵥ (A *ᵥ (b j).ofLp) := by
      simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec, dotProduct, U,
        Matrix.of_apply, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by ring
    rw [h1, heig, dotProduct_smul, smul_eq_mul, hdot i j, Matrix.diagonal_apply]
    split_ifs with hij
    · subst hij; simp
    · simp
  exact ⟨U, ev, hUorth, hUdet, hUdiag⟩

private theorem symm_orth_diag_fin2 (A : Matrix (Fin 2) (Fin 2) ℝ) (hA : A.IsSymm) :
    ∃ (U : Matrix (Fin 2) (Fin 2) ℝ) (ev : Fin 2 → ℝ),
      Uᵀ * U = 1 ∧ U.det ≠ 0 ∧ Uᵀ * A * U = Matrix.diagonal ev := by
  have hH : A.IsHermitian := by
    rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial]; exact hA.eq
  let b := hH.eigenvectorBasis; let ev := hH.eigenvalues
  let U : Matrix (Fin 2) (Fin 2) ℝ := Matrix.of fun i j => (b j).ofLp i
  have hdot (i j : Fin 2) : (b i).ofLp ⬝ᵥ (b j).ofLp = if i = j then 1 else 0 := by
    simpa [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, mul_comm] using
      orthonormal_iff_ite.mp b.orthonormal i j
  have hUorth : Uᵀ * U = 1 := by
    ext i j; simpa [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, U, dotProduct] using hdot i j
  have hUdet : U.det ≠ 0 := fun h0 => by
    have h := congrArg Matrix.det hUorth; rw [Matrix.det_mul, Matrix.det_transpose, h0, mul_zero, Matrix.det_one] at h
    exact zero_ne_one h
  have hUdiag : Uᵀ * A * U = Matrix.diagonal ev := by
    ext i j
    have heig : A *ᵥ (b j).ofLp = ev j • (b j).ofLp := by simpa using hH.mulVec_eigenvectorBasis j
    have h1 : (Uᵀ * A * U) i j = (b i).ofLp ⬝ᵥ (A *ᵥ (b j).ofLp) := by
      simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec, dotProduct, U,
        Matrix.of_apply, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by ring
    rw [h1, heig, dotProduct_smul, smul_eq_mul, hdot i j, Matrix.diagonal_apply]
    split_ifs with hij
    · subst hij; simp
    · simp
  exact ⟨U, ev, hUorth, hUdet, hUdiag⟩

/-- On a real plane with `det(∑ x r • M r) = (x ⬝ᵥ Qmat *ᵥ x) * (x 0 ^ 2 + x 1 ^ 2)` where `Qmat`
is nondegenerate symmetric, `(∑ x r • M r).adjugate ≠ 0` at every smooth point `x ∈ {q = 0}` with
`x 0 ^ 2 + x 1 ^ 2 > 0`. -/
private theorem adj_ne_zero_of_smooth_conic_pos_phi
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (Qmat : Matrix (Fin 3) (Fin 3) ℝ) (hQsym : Qmat.IsSymm) (hQdet : Qmat.det ≠ 0)
    (hM_det : ∀ x : Fin 3 → ℝ, (∑ r : Fin 3, x r • M r).det = (x ⬝ᵥ (Qmat *ᵥ x)) * (x 0 ^ 2 + x 1 ^ 2))
    (x : Fin 3 → ℝ) (hx_q : x ⬝ᵥ (Qmat *ᵥ x) = 0) (hx_φ : 0 < x 0 ^ 2 + x 1 ^ 2) :
    (∑ r : Fin 3, x r • M r).adjugate ≠ 0 := by
  have hx_ne : x ≠ 0 := fun h0 => by simp [h0] at hx_φ
  intro hadj0
  let z : Fin 3 → ℝ := Qmat *ᵥ x
  have hz_ne : z ≠ 0 := fun h0 => hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨x, hx_ne, h0⟩)
  have hxz_pos : 0 < z ⬝ᵥ z := by
    have h0 : z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2 > 0 := by
      by_contra hle; push Not at hle
      exact hz_ne (funext fun i => match i with
        | 0 => sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (z 0), sq_nonneg (z 1), sq_nonneg (z 2)])
        | 1 => sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (z 0), sq_nonneg (z 1), sq_nonneg (z 2)])
        | 2 => sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (z 0), sq_nonneg (z 1), sq_nonneg (z 2)]))
    simpa [dotProduct, Fin.sum_univ_three, sq] using h0
  let Mx : Matrix (Fin 4) (Fin 4) ℂ := (∑ r : Fin 3, x r • M r).map Complex.ofRealHom
  let Mz : Matrix (Fin 4) (Fin 4) ℂ := (∑ r : Fin 3, z r • M r).map Complex.ofRealHom
  have hMx_adj : Mx.adjugate = 0 := by
    have h := RingHom.map_adjugate Complex.ofRealHom (∑ r : Fin 3, x r • M r)
    rw [hadj0, map_zero] at h; exact h.symm
  have hc1 := det_poly_coeff_one_eq_zero_of_adj_zero Mx Mz hMx_adj
  have hR : ((∑ r : Fin 3, x r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ) +
      (Polynomial.X : Polynomial ℝ) • (∑ r : Fin 3, z r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ)).det =
      (Polynomial.C (2 * (z ⬝ᵥ z)) * Polynomial.X + Polynomial.C (z ⬝ᵥ (Qmat *ᵥ z)) * Polynomial.X ^ 2) *
      (Polynomial.C (x 0 ^ 2 + x 1 ^ 2) + Polynomial.C (2 * (x 0 * z 0 + x 1 * z 1)) * Polynomial.X +
        Polynomial.C (z 0 ^ 2 + z 1 ^ 2) * Polynomial.X ^ 2) := Polynomial.funext fun u => by
    have hmap : (Polynomial.evalRingHom u).mapMatrix
        ((∑ r : Fin 3, x r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ) +
          (Polynomial.X : Polynomial ℝ) • (∑ r : Fin 3, z r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ)) =
        ∑ r : Fin 3, (x r + u * z r) • M r := by
      ext i j
      simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.add_apply,
        Matrix.smul_apply, Matrix.sum_apply, smul_eq_mul, map_add, map_mul, map_sum]
      simp only [Polynomial.coe_evalRingHom, Polynomial.eval_C, Polynomial.eval_X,
        add_mul, Finset.sum_add_distrib, Finset.mul_sum]
      congr 1; refine Finset.sum_congr rfl fun r _ => by ring
    change (Polynomial.evalRingHom u) _ = _
    rw [RingHom.map_det, hmap, hM_det]
    have hq_exp : (x + u • z) ⬝ᵥ (Qmat *ᵥ (x + u • z)) =
        2 * (z ⬝ᵥ z) * u + (z ⬝ᵥ (Qmat *ᵥ z)) * u ^ 2 := by
      have hsym : z ⬝ᵥ (Qmat *ᵥ x) = x ⬝ᵥ (Qmat *ᵥ z) := by
        rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQsym.eq, dotProduct_comm]
      have hQx : Qmat *ᵥ x = z := rfl
      have hxz0 : x ⬝ᵥ z = 0 := hx_q
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
        dotProduct_smul, smul_dotProduct, smul_eq_mul, ← hsym, hQx, hxz0]; ring
    have hvec : (fun r : Fin 3 => x r + u * z r) = x + u • z := rfl
    rw [hvec, hq_exp]; simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C,
      Polynomial.eval_X, Polynomial.eval_pow]; ring
  have hC := congrArg (Polynomial.mapRingHom Complex.ofRealHom) hR
  have hmapC : (Polynomial.mapRingHom Complex.ofRealHom).mapMatrix
      ((∑ r : Fin 3, x r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ) +
        (Polynomial.X : Polynomial ℝ) • (∑ r : Fin 3, z r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ)) =
      Mx.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • Mz.map (Polynomial.C : ℂ →+* Polynomial ℂ) := by
    ext i j; simp [Mx, Mz, RingHom.mapMatrix_apply, Polynomial.map_sum, Polynomial.map_add, Polynomial.map_mul,
      Polynomial.map_C, Polynomial.map_X]
  rw [RingHom.map_det, hmapC] at hC; rw [hC] at hc1
  simp only [Polynomial.coe_mapRingHom, Polynomial.map_mul, Polynomial.map_add, Polynomial.map_C,
    Polynomial.map_X, Polynomial.map_pow] at hc1
  rw [Polynomial.coeff_mul, show Finset.antidiagonal 1 = {(0, 1), (1, 0)} by decide,
    Finset.sum_pair (by decide : ((0 : ℕ), (1 : ℕ)) ≠ (1, 0))] at hc1
  simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul_X, Polynomial.coeff_C_mul_X_pow,
    Polynomial.coeff_C, Nat.zero_ne_one, Nat.one_ne_zero, OfNat.zero_ne_ofNat, OfNat.one_ne_ofNat,
    ↓reduceIte, add_zero, zero_add, zero_mul] at hc1
  have hre : 2 * (z ⬝ᵥ z) * (x 0 ^ 2 + x 1 ^ 2) = 0 := by
    have := congrArg Complex.re hc1
    simpa [Complex.mul_re, sq] using this
  nlinarith

/-- Given two linearly independent vectors `p, v₁ ∈ ℝ⁴`, there exists a covector `α ∈ p^⊥`
satisfying `α ⬝ᵥ v₁ ≠ 0` and `α 0 * α 3 - α 1 * α 2 ≠ 0`. -/
private theorem exists_smooth_plane_covector_through_point
    (p v₁ : Fin 4 → ℝ) (hli : LinearIndependent ℝ ![p, v₁]) :
    ∃ α : Fin 4 → ℝ, α ⬝ᵥ p = 0 ∧ α ⬝ᵥ v₁ ≠ 0 ∧ α 0 * α 3 - α 1 * α 2 ≠ 0 := by
  classical
  let dotP : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun α => α ⬝ᵥ p
      map_add' := fun x y => add_dotProduct x y p
      map_smul' := fun r x => by simp [smul_dotProduct] }
  let P_orth : Submodule ℝ (Fin 4 → ℝ) := LinearMap.ker dotP
  have hp_ne : p ≠ 0 := fun h0 => by
    have := Fintype.linearIndependent_iff.mp hli ![1, 0] (by simp [Fin.sum_univ_two, h0]) 0
    exact one_ne_zero this
  have hsurj : Function.Surjective dotP := fun r => by
    obtain ⟨i, hi⟩ : ∃ i, p i ≠ 0 := by by_contra h; push Not at h; exact hp_ne (funext h)
    exact ⟨(r / p i) • Pi.single i 1, by simp [dotP, div_mul_cancel₀ _ hi]⟩
  have hdimP : Module.finrank ℝ P_orth = 3 := by
    have h := dotP.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, Module.finrank_self, Module.finrank_pi, Fintype.card_fin] at h
    change Module.finrank ℝ (LinearMap.ker dotP) = _; omega
  -- Exist α₁ ∈ P_orth with α₁ ⬝ᵥ v₁ ≠ 0 (since v₁ ∉ ℝ p)
  have hex1 : ∃ α₁ ∈ P_orth, α₁ ⬝ᵥ v₁ ≠ 0 := by
    by_contra h; push Not at h
    let f : (Fin 4 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ) :=
      { toFun := fun α => ![α ⬝ᵥ p, α ⬝ᵥ v₁]
        map_add' := fun x y => by ext i; fin_cases i <;> simp [add_dotProduct]
        map_smul' := fun r x => by ext i; fin_cases i <;> simp [smul_dotProduct] }
    have hker_eq : LinearMap.ker f = P_orth := by
      apply le_antisymm
      · intro α hα; exact congrFun hα 0
      · intro α hα; ext i; fin_cases i
        · exact hα
        · exact h α hα
    have hfrk := f.finrank_range_add_finrank_ker
    rw [hker_eq, hdimP, Module.finrank_pi, Fintype.card_fin] at hfrk
    -- So finrank (range f) = 1; hence ∃ c ≠ 0 with c 0 * (α · p) + c 1 * (α · v₁) = 0 for all α!
    have hnot_surj : LinearMap.range f ≠ ⊤ := fun htop => by
      rw [htop, finrank_top, Module.finrank_pi, Fintype.card_fin] at hfrk; omega
    -- Equivalently, fᵀ (evaluation on e_i) has rank ≤ 1 so p and v₁ are dependent!
    have hdep : ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ a • p + b • v₁ = 0 := by
      have hlt : Module.finrank ℝ (LinearMap.range f) < Module.finrank ℝ (Fin 2 → ℝ) := by
        rw [Module.finrank_pi, Fintype.card_fin]; omega
      let g : (Fin 2 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) :=
        { toFun := fun c => c 0 • p + c 1 • v₁
          map_add' := fun x y => by ext i; simp; ring
          map_smul' := fun r x => by ext i; simp; ring }
      have hker_g : ∀ c : Fin 2 → ℝ, c 0 • p + c 1 • v₁ = 0 → c = 0 := fun c hc => by
        ext i; exact Fintype.linearIndependent_iff.mp hli c (by simpa [Fin.sum_univ_two] using hc) i
      have hginj : Function.Injective g := (injective_iff_map_eq_zero g).mpr hker_g
      -- Transpose of g is f! Check: range f has finrank 1, so ker(f) = (range g)^⊥ has dim 2, contradiction!
      have hrg : Module.finrank ℝ (LinearMap.range g) = 2 := by
        rw [LinearMap.finrank_range_of_inj hginj, Module.finrank_pi, Fintype.card_fin]
      -- Pick a nonzero vector c in (range f)^⊥ ⊂ ℝ²!
      let Mf : Matrix (Fin 2) (Fin 4) ℝ := Matrix.of fun i j => if i = 0 then p j else v₁ j
      have hMf_mul (α : Fin 4 → ℝ) : Mf *ᵥ α = f α := by
        ext i; fin_cases i <;> simp [Mf, f, Matrix.mulVec, dotProduct, mul_comm]
      have hMf_rk : Mf.rank ≤ 1 := by
        have h1 : LinearMap.range Mf.mulVecLin = LinearMap.range f := by
          ext y; simp [LinearMap.mem_range, hMf_mul]
        change Module.finrank ℝ (LinearMap.range Mf.mulVecLin) ≤ 1; rw [h1]; omega
      have hMft_rk : Mfᵀ.rank ≤ 1 := by rw [Matrix.rank_transpose]; exact hMf_rk
      have hMft_mul (c : Fin 2 → ℝ) : Mfᵀ *ᵥ c = g c := by
        ext j; simp [Mf, g, Matrix.mulVec, dotProduct, Fin.sum_univ_two, mul_comm]
      have h2 : Module.finrank ℝ (LinearMap.range Mfᵀ.mulVecLin) = 2 := by
        have h1 : LinearMap.range Mfᵀ.mulVecLin = LinearMap.range g := by
          ext y; simp only [LinearMap.mem_range]
          exact exists_congr fun c => by rw [Matrix.mulVecLin_apply, hMft_mul]
        rw [h1]; exact hrg
      change Module.finrank ℝ (LinearMap.range Mfᵀ.mulVecLin) ≤ 1 at hMft_rk; omega
    obtain ⟨a, b, hab, hzero⟩ := hdep
    have h0 := Fintype.linearIndependent_iff.mp hli ![a, b] (by simpa [Fin.sum_univ_two] using hzero)
    rcases hab with ha | hb
    · exact ha (h0 0)
    · exact hb (h0 1)
  -- Exist α₂ ∈ P_orth with α₂ 0 * α₂ 3 - α₂ 1 * α₂ 2 ≠ 0 (since Q_dual cannot vanish on 3-plane P_orth!)
  have hex2 : ∃ α₂ ∈ P_orth, α₂ 0 * α₂ 3 - α₂ 1 * α₂ 2 ≠ 0 := by
    by_contra h; push Not at h
    let J : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 0, 1; 0, 0, -1, 0; 0, -1, 0, 0; 1, 0, 0, 0]
    have hJdet : J.det ≠ 0 := by
      have : J.det = 1 := by
        rw [Matrix.det_succ_row_zero]
        simp [J, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
        norm_num
      rw [this]; exact one_ne_zero
    have hJquad (α : Fin 4 → ℝ) : α ⬝ᵥ (J *ᵥ α) = 2 * (α 0 * α 3 - α 1 * α 2) := by
      simp [J, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
    have hbil (α β : Fin 4 → ℝ) (hα : α ∈ P_orth) (hβ : β ∈ P_orth) : β ⬝ᵥ (J *ᵥ α) = 0 := by
      have hsum : (α + β) ⬝ᵥ (J *ᵥ (α + β)) = 0 := by rw [hJquad, h (α + β) (P_orth.add_mem hα hβ), mul_zero]
      have hα0 : α ⬝ᵥ (J *ᵥ α) = 0 := by rw [hJquad, h α hα, mul_zero]
      have hβ0 : β ⬝ᵥ (J *ᵥ β) = 0 := by rw [hJquad, h β hβ, mul_zero]
      have hJsym : J.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [J]
      have hcomm : α ⬝ᵥ (J *ᵥ β) = β ⬝ᵥ (J *ᵥ α) := by
        rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hJsym.eq, dotProduct_comm]
      simp only [Matrix.mulVec_add, dotProduct_add, add_dotProduct, hα0, hβ0, hcomm] at hsum; linarith
    -- So every J *ᵥ α (for α ∈ P_orth) annihilates the 3-space P_orth, hence lies in (P_orth)^⊥ = ℝ p (dim 1)!
    let bP : Module.Basis (Fin 3) ℝ P_orth := Module.finBasisOfFinrankEq ℝ P_orth hdimP
    let MP : Matrix (Fin 3) (Fin 4) ℝ := Matrix.of fun i j => (bP i).val j
    have hMP_rk : MP.rank = 3 := by
      have hliP : LinearIndependent ℝ (fun i : Fin 3 => (bP i).val) :=
        bP.linearIndependent.map' (Submodule.subtype P_orth) (Submodule.ker_subtype P_orth)
      have hT_inj : Function.Injective MPᵀ.mulVecLin := by
        rw [injective_iff_map_eq_zero]; intro c hc
        ext i; exact Fintype.linearIndependent_iff.mp hliP c (by
          ext j; simpa [MP, Matrix.mulVec, dotProduct, mul_comm] using congrFun hc j) i
      have hTrk : MPᵀ.rank = 3 := by
        change Module.finrank ℝ (LinearMap.range MPᵀ.mulVecLin) = 3
        rw [LinearMap.finrank_range_of_inj hT_inj, Module.finrank_pi, Fintype.card_fin]
      rw [← Matrix.rank_transpose]; exact hTrk
    have hkerMP : Module.finrank ℝ (LinearMap.ker MP.mulVecLin) = 1 := by
      have h := MP.mulVecLin.finrank_range_add_finrank_ker
      change MP.rank + _ = _ at h
      rw [hMP_rk, Module.finrank_pi, Fintype.card_fin] at h; omega
    -- Yet J *ᵥ P_orth is a 3D subspace of ker MP.mulVecLin!
    let Jlin : P_orth →ₗ[ℝ] LinearMap.ker MP.mulVecLin :=
      { toFun := fun x => ⟨J *ᵥ x.val, by
          ext i; simpa [MP, Matrix.mulVec, dotProduct, mul_comm] using hbil x.val (bP i).val x.property (bP i).property⟩
        map_add' := fun x y => Subtype.ext (Matrix.mulVec_add J x.val y.val)
        map_smul' := fun r x => Subtype.ext (Matrix.mulVec_smul J r x.val) }
    have hJ_inj : Function.Injective Jlin := fun x y hxy => by
      have h0 : J *ᵥ (x.val - y.val) = 0 := by
        rw [Matrix.mulVec_sub, sub_eq_zero]; exact congrArg Subtype.val hxy
      have hxy0 : x.val - y.val = 0 := by
        by_contra hne; exact hJdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨_, hne, h0⟩)
      exact Subtype.ext (sub_eq_zero.mp hxy0)
    have hle := LinearMap.finrank_le_finrank_of_injective hJ_inj
    rw [hdimP, hkerMP] at hle; omega
  obtain ⟨α₁, hα₁P, hα₁v⟩ := hex1
  obtain ⟨α₂, hα₂P, hα₂Q⟩ := hex2
  -- Consider α(t) = α₁ + t • α₂ ∈ P_orth for t ∈ {0, 1, 2, 3}!
  -- t ↦ α(t) ⬝ᵥ v₁ is linear, nonzero at t = 0 (at most 1 root).
  -- t ↦ Q_dual(α(t)) is quadratic with leading coeff Q_dual(α₂) ≠ 0 (at most 2 roots).
  -- Among t ∈ {0, 1, 2, 3} (4 values!), at least one avoids all 3 roots!
  let f1 (t : ℝ) : ℝ := (α₁ + t • α₂) ⬝ᵥ v₁
  let f2 (t : ℝ) : ℝ := (α₁ 0 + t * α₂ 0) * (α₁ 3 + t * α₂ 3) - (α₁ 1 + t * α₂ 1) * (α₁ 2 + t * α₂ 2)
  have hex_t : ∃ t : ℝ, f1 t ≠ 0 ∧ f2 t ≠ 0 := by
    by_contra hall; push Not at hall
    have h0 : f1 0 = 0 ∨ f2 0 = 0 := by
      by_cases h : f1 0 = 0
      · exact Or.inl h
      · exact Or.inr (hall 0 h)
    have h1 : f1 1 = 0 ∨ f2 1 = 0 := by
      by_cases h : f1 1 = 0
      · exact Or.inl h
      · exact Or.inr (hall 1 h)
    have h2 : f1 2 = 0 ∨ f2 2 = 0 := by
      by_cases h : f1 2 = 0
      · exact Or.inl h
      · exact Or.inr (hall 2 h)
    have h3 : f1 3 = 0 ∨ f2 3 = 0 := by
      by_cases h : f1 3 = 0
      · exact Or.inl h
      · exact Or.inr (hall 3 h)
    have hf1_eq (t : ℝ) : f1 t = (α₁ ⬝ᵥ v₁) + t * (α₂ ⬝ᵥ v₁) := by
      simp [f1, add_dotProduct, smul_dotProduct]
    have hf2_eq (t : ℝ) : f2 t = (α₁ 0 * α₁ 3 - α₁ 1 * α₁ 2) +
        t * (α₁ 0 * α₂ 3 + α₂ 0 * α₁ 3 - α₁ 1 * α₂ 2 - α₂ 1 * α₁ 2) +
        t ^ 2 * (α₂ 0 * α₂ 3 - α₂ 1 * α₂ 2) := by dsimp [f2]; ring
    have hq_three {t₁ t₂ t₃ : ℝ} (h12 : t₁ ≠ t₂) (h13 : t₁ ≠ t₃) (h23 : t₂ ≠ t₃)
        (ht1 : f2 t₁ = 0) (ht2 : f2 t₂ = 0) (ht3 : f2 t₃ = 0) : False := by
      rw [hf2_eq] at ht1 ht2 ht3
      set A := α₂ 0 * α₂ 3 - α₂ 1 * α₂ 2
      have hmul : (t₁ - t₂) * (t₁ - t₃) * (t₂ - t₃) * A = 0 := by
        linear_combination (t₂ - t₃) * ht1 + (t₃ - t₁) * ht2 + (t₁ - t₂) * ht3
      exact mul_ne_zero (mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr h12) (sub_ne_zero.mpr h13)) (sub_ne_zero.mpr h23)) hα₂Q hmul
    have hl_two {t₁ t₂ : ℝ} (h12 : t₁ ≠ t₂) (ht1 : f1 t₁ = 0) (ht2 : f1 t₂ = 0) : False := by
      rw [hf1_eq] at ht1 ht2
      have : (t₁ - t₂) * (α₁ ⬝ᵥ v₁) = 0 := by linear_combination t₁ * ht2 - t₂ * ht1
      exact mul_ne_zero (sub_ne_zero.mpr h12) hα₁v this
    rcases h0 with h0 | h0
    · rw [hf1_eq] at h0; simp at h0; exact hα₁v h0
    · rcases h1 with h1 | h1
      · rcases h2 with h2 | h2
        · exact hl_two (by norm_num) h1 h2
        · rcases h3 with h3 | h3
          · exact hl_two (by norm_num) h1 h3
          · exact hq_three (by norm_num) (by norm_num) (by norm_num) h0 h2 h3
      · rcases h2 with h2 | h2
        · rcases h3 with h3 | h3
          · exact hl_two (by norm_num) h2 h3
          · exact hq_three (by norm_num) (by norm_num) (by norm_num) h0 h1 h3
        · exact hq_three (by norm_num) (by norm_num) (by norm_num) h0 h1 h2
  obtain ⟨t, ht1, ht2⟩ := hex_t
  refine ⟨α₁ + t • α₂, P_orth.add_mem hα₁P (P_orth.smul_mem t hα₂P), ht1, by simpa [f2] using ht2⟩

/-- Normalize a rank-2 PSD `3 × 3` symmetric matrix `HPl` (with `HPl *ᵥ pPl = 0`, `pPl ≠ 0`) to
`diag(1, 1, 0)` with `P *ᵥ ![0, 0, 1]` proportional to `pPl`. -/
private theorem diag_rankTwo_psd_fin3
    (HPl : Matrix (Fin 3) (Fin 3) ℝ) (hHsym : HPl.IsSymm)
    (hHpsd : ∀ x : Fin 3 → ℝ, 0 ≤ x ⬝ᵥ (HPl *ᵥ x))
    (pPl : Fin 3 → ℝ) (hpPl_ne : pPl ≠ 0) (hpPl_ker : HPl *ᵥ pPl = 0)
    (hH_pos_off : ∀ x : Fin 3 → ℝ, x ⬝ᵥ (HPl *ᵥ x) = 0 → ∃ r : ℝ, x = r • pPl) :
    ∃ P : Matrix (Fin 3) (Fin 3) ℝ, P.det ≠ 0 ∧
      Pᵀ * HPl * P = Matrix.diagonal ![1, 1, 0] ∧
      ∃ r : ℝ, r ≠ 0 ∧ P *ᵥ ![0, 0, 1] = r • pPl := by
  obtain ⟨U, ev, _, hUdet, hUdiag⟩ := symm_orth_diag_fin3 HPl hHsym
  have hev_nn (i : Fin 3) : 0 ≤ ev i := by
    have h1 := hHpsd (U *ᵥ Pi.single i 1)
    rw [← congr_quad_fin HPl U (Pi.single i 1), hUdiag] at h1
    simpa [dotProduct, Matrix.mulVec_diagonal, Pi.single_apply] using h1
  have hzero_count : ∃ k₀ : Fin 3, ev k₀ = 0 ∧ ∀ i : Fin 3, i ≠ k₀ → 0 < ev i := by
    have hdet0 : HPl.det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp ⟨pPl, hpPl_ne, hpPl_ker⟩
    have hprod0 : ∏ i : Fin 3, ev i = 0 := by
      have hd := congrArg Matrix.det hUdiag
      rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, hdet0, mul_zero, zero_mul, Matrix.det_diagonal] at hd
      exact hd.symm
    obtain ⟨k₀, _, hk₀⟩ := Finset.prod_eq_zero_iff.mp hprod0
    refine ⟨k₀, hk₀, fun i hik => lt_of_le_of_ne (hev_nn i) fun hi0 => ?_⟩
    have hvi : (U *ᵥ Pi.single i (1 : ℝ)) ⬝ᵥ (HPl *ᵥ (U *ᵥ Pi.single i (1 : ℝ))) = 0 := by
      rw [← congr_quad_fin HPl U (Pi.single i (1 : ℝ)), hUdiag]
      simp [dotProduct, Matrix.mulVec_diagonal, Pi.single_apply, hi0.symm]
    have hvk : (U *ᵥ Pi.single k₀ (1 : ℝ)) ⬝ᵥ (HPl *ᵥ (U *ᵥ Pi.single k₀ (1 : ℝ))) = 0 := by
      rw [← congr_quad_fin HPl U (Pi.single k₀ (1 : ℝ)), hUdiag]
      simp [dotProduct, Matrix.mulVec_diagonal, Pi.single_apply, hk₀]
    obtain ⟨ri, hri⟩ := hH_pos_off _ hvi
    obtain ⟨rk, hrk⟩ := hH_pos_off _ hvk
    have hli : U *ᵥ (rk • Pi.single i (1 : ℝ) - ri • Pi.single k₀ (1 : ℝ)) = 0 := by
      rw [Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.mulVec_smul, hri, hrk, smul_smul, smul_smul, mul_comm, sub_self]
    have hvec_ne : rk • Pi.single i (1 : ℝ) - ri • Pi.single k₀ (1 : ℝ) ≠ 0 := by
      have hrk0 : rk ≠ 0 := fun hz => by
        rw [hz, zero_smul] at hrk
        exact hUdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨Pi.single k₀ (1 : ℝ),
          fun h => by have h1 := congrFun h k₀; simp at h1, hrk⟩)
      intro hz; have := congrFun hz i; simp [hik] at this; exact hrk0 this
    exact hUdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨_, hvec_ne, hli⟩)
  obtain ⟨k₀, hk₀, hpos⟩ := hzero_count
  let σ : Equiv.Perm (Fin 3) := Equiv.swap k₀ 2
  let E : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j => if i = σ j then 1 else 0
  have hEorth : Eᵀ * E = 1 := by
    ext i j; simp only [Matrix.mul_apply, Matrix.transpose_apply, E, Matrix.of_apply, Matrix.one_apply]
    rw [Finset.sum_eq_single (σ i)]
    · by_cases hij : i = j
      · subst hij; simp
      · simp [hij, σ.injective.ne hij]
    · intro k _ hk; simp [hk]
    · intro h; exact absurd (Finset.mem_univ _) h
  have hEdet : E.det ≠ 0 := fun h0 => by
    have h := congrArg Matrix.det hEorth; rw [Matrix.det_mul, Matrix.det_transpose, h0, mul_zero, Matrix.det_one] at h
    exact zero_ne_one h
  have hσ2 : σ 2 = k₀ := Equiv.swap_apply_right k₀ 2
  have hev0 : 0 < ev (σ 0) := hpos (σ 0) (fun h => absurd (σ.injective (h.trans hσ2.symm)) (by decide))
  have hev1 : 0 < ev (σ 1) := hpos (σ 1) (fun h => absurd (σ.injective (h.trans hσ2.symm)) (by decide))
  have hev2 : ev (σ 2) = 0 := by rw [hσ2]; exact hk₀
  let D : Matrix (Fin 3) (Fin 3) ℝ := Matrix.diagonal ![(Real.sqrt (ev (σ 0)))⁻¹, (Real.sqrt (ev (σ 1)))⁻¹, 1]
  have hDdet : D.det ≠ 0 := by
    rw [Matrix.det_diagonal, Fin.prod_univ_three]
    exact mul_ne_zero (mul_ne_zero (inv_ne_zero (ne_of_gt (Real.sqrt_pos.mpr hev0)))
      (inv_ne_zero (ne_of_gt (Real.sqrt_pos.mpr hev1)))) one_ne_zero
  let P : Matrix (Fin 3) (Fin 3) ℝ := U * E * D
  have hPdet : P.det ≠ 0 := by simp [P, Matrix.det_mul, hUdet, hEdet, hDdet]
  have hPH : Pᵀ * HPl * P = Matrix.diagonal ![1, 1, 0] := by
    have h1 : (U * E)ᵀ * HPl * (U * E) = Matrix.diagonal (fun i => ev (σ i)) := by
      calc (U * E)ᵀ * HPl * (U * E) = Eᵀ * (Uᵀ * HPl * U) * E := by simp [Matrix.transpose_mul, Matrix.mul_assoc]
        _ = Eᵀ * Matrix.diagonal ev * E := by rw [hUdiag]
        _ = Matrix.diagonal (fun i => ev (σ i)) := by
          ext i j; simp only [Matrix.mul_apply, Matrix.transpose_apply, E, Matrix.of_apply, Matrix.diagonal_apply]
          rw [Finset.sum_eq_single (σ i)]
          · by_cases hij : i = j
            · subst hij; simp
            · simp [hij, σ.injective.ne hij]
          · intro k _ hk; simp [hk]
          · intro h; exact absurd (Finset.mem_univ _) h
    calc Pᵀ * HPl * P = D * ((U * E)ᵀ * HPl * (U * E)) * D := by simp [P, D, Matrix.transpose_mul, Matrix.mul_assoc]
      _ = D * Matrix.diagonal (fun i => ev (σ i)) * D := by rw [h1]
      _ = Matrix.diagonal ![1, 1, 0] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [D, Matrix.mul_diagonal, hev2]
        · have hsq : Real.sqrt (ev (σ 0)) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hev0)
          field_simp [hsq]; exact (Real.sq_sqrt (le_of_lt hev0)).symm
        · have hsq : Real.sqrt (ev (σ 1)) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hev1)
          field_simp [hsq]; exact (Real.sq_sqrt (le_of_lt hev1)).symm
  have hPe2_quad : (P *ᵥ ![0, 0, 1]) ⬝ᵥ (HPl *ᵥ (P *ᵥ ![0, 0, 1])) = 0 := by
    rw [← congr_quad_fin HPl P ![0, 0, 1], hPH]
    simp [dotProduct, Matrix.mulVec_diagonal, Fin.sum_univ_three]
  obtain ⟨r, hr⟩ := hH_pos_off _ hPe2_quad
  have hr0 : r ≠ 0 := fun hz => by
    rw [hz, zero_smul] at hr
    exact hPdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨![0, 0, 1],
      fun h => by have h1 := congrFun h 2; simp at h1, hr⟩)
  exact ⟨P, hPdet, hPH, r, hr0, hr⟩

set_option maxHeartbeats 1500000 in
/-- **R62 §5.4 Rank-2 PSD Cofactor Parity Obstruction (`not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad`):**
Whenever `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with `H` symmetric PSD of rank `2`,
if there exists a radical vector `p ∈ ker H` with `(leafMatrix T p).adjugate ≠ 0` (i.e. rank `3`),
then `Sig22OddBidegree T Q` is impossible. -/
public theorem not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 2)
    (p₀ : Fin 4 → ℝ) (hp₀_ker : H *ᵥ p₀ = 0) (hp₀_adj : (leafMatrix T p₀).adjugate ≠ 0) :
    ¬ Sig22OddBidegree T Q := by
  classical
  intro ⟨S, hSdet, hSQ, c, k, l, a₁, a₂, b₁, b₂, hc0, hk_prim, hl_prim, hodd_bi,
    hce1, hce2, hka, hlb, hfac⟩
  let _ : GCDMonoid (MvPolynomial (Fin 2) ℝ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 2) ℝ)
  have hSu : IsUnit S.det := isUnit_iff_ne_zero.mpr hSdet
  let T' : Tensor3 ℝ 4 4 4 := fun m => leafMatrix T (S *ᵥ Pi.single m 1)
  have hT'_leaf (u : Fin 4 → ℝ) : leafMatrix T' u = leafMatrix T (S *ᵥ u) := by
    have hu : u = ∑ i : Fin 4, u i • Pi.single i 1 := by ext j; simp [Finset.sum_apply, Pi.single_apply]
    have h1 : S *ᵥ u = ∑ i : Fin 4, u i • (S *ᵥ Pi.single i 1) := by
      conv_lhs => rw [hu]; simp only [Matrix.mulVec_sum, Matrix.mulVec_smul]
    simp only [h1, T', leafMatrix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      Finset.sum_smul, Finset.smul_sum, mul_smul]; rw [Finset.sum_comm]
  let H' : Matrix (Fin 4) (Fin 4) ℝ := Sᵀ * H * S
  have hH'sym : H'.IsSymm := by change H'ᵀ = H'; simp [H', Matrix.transpose_mul, hH.eq, Matrix.mul_assoc]
  have hH'quad (u : Fin 4 → ℝ) : u ⬝ᵥ (H' *ᵥ u) = (S *ᵥ u) ⬝ᵥ (H *ᵥ (S *ᵥ u)) := congr_quad_fin H S u
  have hH'psd (u : Fin 4 → ℝ) : 0 ≤ u ⬝ᵥ (H' *ᵥ u) := by rw [hH'quad]; exact hHpsd _
  have hH'det (u : Fin 4 → ℝ) : (leafMatrix T' u).det = (u 0 * u 3 - u 1 * u 2) * (u ⬝ᵥ (H' *ᵥ u)) := by
    rw [hT'_leaf, hdet, hSQ u, hH'quad]
  have hH'ker_dim : Module.finrank ℝ (LinearMap.ker H'.mulVecLin) = 2 := by
    have hStu : IsUnit Sᵀ.det := isUnit_iff_ne_zero.mpr (by rw [Matrix.det_transpose]; exact hSdet)
    have hrank' : H'.rank = H.rank := by
      apply le_antisymm
      · exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
      · have hback : H = Sᵀ⁻¹ * H' * S⁻¹ := by
          simp only [H', Matrix.mul_assoc, Matrix.mul_nonsing_inv S hSu, Matrix.mul_one]
          rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul Sᵀ hStu, Matrix.one_mul]
        rw [hback]
        exact (Matrix.rank_mul_le_left (Sᵀ⁻¹ * H') S⁻¹).trans (Matrix.rank_mul_le_right Sᵀ⁻¹ H')
    have hfin4 : Module.finrank ℝ (Fin 4 → ℝ) = 4 := by rw [Module.finrank_pi, Fintype.card_fin]
    have he := H'.mulVecLin.finrank_range_add_finrank_ker
    change H'.rank + _ = _ at he
    rw [hrank', hHrank, hfin4] at he; omega
  -- Transform p₀ to v₀ = S⁻¹ *ᵥ p₀ ∈ ker H' and pick a basis {v₀, v₁} of ker H'
  let v₀ : Fin 4 → ℝ := S⁻¹ *ᵥ p₀
  have hSv₀ : S *ᵥ v₀ = p₀ := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv S hSu, Matrix.one_mulVec]
  have hv₀_ker : H' *ᵥ v₀ = 0 := by
    dsimp [H']; rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hSv₀, hp₀_ker, Matrix.mulVec_zero]
  have hv₀_adj : (leafMatrix T' v₀).adjugate ≠ 0 := by rw [hT'_leaf, hSv₀]; exact hp₀_adj
  have hv₀_ne : v₀ ≠ 0 := fun hz => hv₀_adj (by simp [hz, leafMatrix])
  obtain ⟨v₁, hv₁_ker, hli01⟩ : ∃ v₁ ∈ LinearMap.ker H'.mulVecLin, LinearIndependent ℝ ![v₀, v₁] := by
    let bK := Module.finBasisOfFinrankEq ℝ (LinearMap.ker H'.mulVecLin) hH'ker_dim
    by_cases h0 : LinearIndependent ℝ ![v₀, (bK 0).val]
    · exact ⟨(bK 0).val, (bK 0).property, h0⟩
    · refine ⟨(bK 1).val, (bK 1).property, ?_⟩
      -- Since bK 0 is dependent with v₀, bK 0 = r • v₀ (r ≠ 0), so v₀ and bK 1 are independent!
      rw [Fintype.linearIndependent_iff]; intro g hg
      have hdep : ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ a • v₀ + b • (bK 0).val = 0 := by
        by_contra h; push Not at h; apply h0; rw [Fintype.linearIndependent_iff]; intro f hf
        have hsum : f 0 • v₀ + f 1 • (bK 0).val = 0 := by simpa [Fin.sum_univ_two] using hf
        have hf0 : f 0 = 0 := by by_contra hn; exact h (f 0) (f 1) (Or.inl hn) hsum
        have hf1 : f 1 = 0 := by by_contra hn; exact h (f 0) (f 1) (Or.inr hn) hsum
        intro i; fin_cases i <;> assumption
      obtain ⟨a, b, hab, hrel⟩ := hdep
      have hb0 : b ≠ 0 := fun hz => by
        rw [hz, zero_smul, add_zero] at hrel
        exact hab.elim (fun ha => ha ((smul_eq_zero.mp hrel).resolve_right hv₀_ne)) (fun hb => hb hz)
      have hsum : g 0 • v₀ + g 1 • (bK 1).val = 0 := by simpa [Fin.sum_univ_two] using hg
      have hcomb : (-g 0 * b) • (bK 0).val + (g 1 * a) • (bK 1).val = 0 := by
        have h1 : b • (g 0 • v₀ + g 1 • (bK 1).val) - g 0 • (a • v₀ + b • (bK 0).val) = 0 := by
          rw [hsum, hrel, smul_zero, smul_zero, sub_zero]
        -- Wait: a • (g 0 • v₀ + g 1 • (bK 1).val) - g 0 • (a • v₀ + b • (bK 0).val) = 0!
        have h2 : a • (g 0 • v₀ + g 1 • (bK 1).val) - g 0 • (a • v₀ + b • (bK 0).val) = 0 := by
          rw [hsum, hrel, smul_zero, smul_zero, sub_zero]
        ext i; have hi := congrFun h2 i; simp at hi ⊢; linarith
      have hliK : LinearIndependent ℝ (fun i : Fin 2 => (bK i).val) :=
        bK.linearIndependent.map' (Submodule.subtype _) (Submodule.ker_subtype _)
      have hc := Fintype.linearIndependent_iff.mp hliK ![-g 0 * b, g 1 * a] (by simpa [Fin.sum_univ_two] using hcomb)
      have hg0 : g 0 = 0 := (mul_eq_zero.mp (by simpa using hc 0)).resolve_right hb0 |> neg_eq_zero.mp
      have hg1 : g 1 = 0 := by
        rw [hg0, zero_smul, zero_add] at hsum
        exact (smul_eq_zero.mp hsum).resolve_right (fun hz => by
          have := bK.ne_zero 1; exact this (Subtype.ext hz))
      intro i; fin_cases i <;> assumption
  -- Choose p ∈ ker H' with adj(T'(p)) ≠ 0 AND: if L ⊄ Q', then Q'(p) ≠ 0!
  let Q22 (u : Fin 4 → ℝ) : ℝ := u 0 * u 3 - u 1 * u 2
  have hex_good_p : ∃ (p v' : Fin 4 → ℝ), H' *ᵥ p = 0 ∧ H' *ᵥ v' = 0 ∧
      LinearIndependent ℝ ![p, v'] ∧ (leafMatrix T' p).adjugate ≠ 0 ∧
      (Q22 p ≠ 0 ∨ (∀ u : Fin 4 → ℝ, H' *ᵥ u = 0 → Q22 u = 0)) := by
    by_cases hLinQ : ∀ u : Fin 4 → ℝ, H' *ᵥ u = 0 → Q22 u = 0
    · exact ⟨v₀, v₁, hv₀_ker, hv₁_ker, hli01, hv₀_adj, Or.inr hLinQ⟩
    · push Not at hLinQ
      obtain ⟨u₀, hu₀_ker, hu₀_Q⟩ := hLinQ
      -- Every u ∈ ker H' is a linear combination of v₀ and v₁; so Q22(v₀ + t v₁) is a nonzero quadratic!
      have hspanK : ∀ u : Fin 4 → ℝ, H' *ᵥ u = 0 → ∃ c₀ c₁ : ℝ, u = c₀ • v₀ + c₁ • v₁ := by
        intro u hu
        let f : (Fin 2 → ℝ) →ₗ[ℝ] LinearMap.ker H'.mulVecLin :=
          { toFun := fun c => ⟨c 0 • v₀ + c 1 • v₁, (LinearMap.ker H'.mulVecLin).add_mem
              ((LinearMap.ker H'.mulVecLin).smul_mem _ hv₀_ker) ((LinearMap.ker H'.mulVecLin).smul_mem _ hv₁_ker)⟩
            map_add' := fun x y => Subtype.ext (by ext i; simp; ring)
            map_smul' := fun r x => Subtype.ext (by ext i; simp; ring) }
        have hfinj : Function.Injective f := by
          rw [injective_iff_map_eq_zero]; intro c hc
          have hc' : c 0 • v₀ + c 1 • v₁ = 0 := congrArg Subtype.val hc
          ext i; exact Fintype.linearIndependent_iff.mp hli01 c (by simpa [Fin.sum_univ_two] using hc') i
        have hfsurj : Function.Surjective f :=
          (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
            (by rw [Module.finrank_pi, Fintype.card_fin, hH'ker_dim])).mp hfinj
        obtain ⟨c, hc⟩ := hfsurj ⟨u, hu⟩
        exact ⟨c 0, c 1, (congrArg Subtype.val hc).symm⟩
      -- Pick entry (i₀, j₀) where adj(T'(v₀)) ≠ 0; t ↦ adj(T'(v₀ + t v₁)) i₀ j₀ is a nonzero deg ≤ 3 poly,
      -- and t ↦ Q22(v₀ + t v₁) is a nonzero deg ≤ 2 poly (or v₁ works if v₀ has Q22 = 0 and cross = 0)!
      obtain ⟨i₀, j₀, hij₀⟩ : ∃ i₀ j₀, (leafMatrix T' v₀).adjugate i₀ j₀ ≠ 0 := by
        by_contra h; push Not at h; exact hv₀_adj (Matrix.ext h)
      let P_adj : Polynomial ℝ :=
        ((leafMatrix T' v₀).map Polynomial.C + (Polynomial.X : Polynomial ℝ) • (leafMatrix T' v₁).map Polynomial.C).adjugate i₀ j₀
      have hPadj_eval (t : ℝ) : Polynomial.eval t P_adj = (leafMatrix T' (v₀ + t • v₁)).adjugate i₀ j₀ := by
        have hmat : (Polynomial.evalRingHom t).mapMatrix
            ((leafMatrix T' v₀).map Polynomial.C + (Polynomial.X : Polynomial ℝ) • (leafMatrix T' v₁).map Polynomial.C) =
            leafMatrix T' (v₀ + t • v₁) := by
          ext r s
          simp only [leafMatrix, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.add_apply,
            Matrix.smul_apply, Matrix.sum_apply, smul_eq_mul, map_add, map_mul, map_sum]
          simp only [Polynomial.coe_evalRingHom, Polynomial.eval_C, Polynomial.eval_X,
            Pi.add_apply, Pi.smul_apply, add_mul, Finset.sum_add_distrib, Finset.mul_sum]
          congr 1; refine Finset.sum_congr rfl fun m _ => by ring
        have h := congrFun (congrFun (RingHom.map_adjugate (Polynomial.evalRingHom t)
          ((leafMatrix T' v₀).map Polynomial.C + (Polynomial.X : Polynomial ℝ) • (leafMatrix T' v₁).map Polynomial.C)) i₀) j₀
        rw [hmat] at h; exact h
      have hPadj_ne : P_adj ≠ 0 := fun hz => hij₀ <| by
        have := hPadj_eval 0; rw [hz, Polynomial.eval_zero, zero_smul, add_zero] at this; exact this.symm
      let P_q : Polynomial ℝ :=
        (Polynomial.C (v₀ 0) + Polynomial.C (v₁ 0) * Polynomial.X) * (Polynomial.C (v₀ 3) + Polynomial.C (v₁ 3) * Polynomial.X) -
        (Polynomial.C (v₀ 1) + Polynomial.C (v₁ 1) * Polynomial.X) * (Polynomial.C (v₀ 2) + Polynomial.C (v₁ 2) * Polynomial.X)
      have hPq_eval (t : ℝ) : Polynomial.eval t P_q = Q22 (v₀ + t • v₁) := by
        simp [P_q, Q22]; ring
      have hPq_ne : P_q ≠ 0 := by
        intro hz
        obtain ⟨c₀, c₁, hu₀_eq⟩ := hspanK u₀ hu₀_ker
        have hQ_all (t : ℝ) : Q22 (v₀ + t • v₁) = 0 := by rw [← hPq_eval t, hz, Polynomial.eval_zero]
        have h0 : Q22 v₀ = 0 := by simpa using hQ_all 0
        have h1 : Q22 (v₀ + v₁) = 0 := by simpa using hQ_all 1
        have h2 : Q22 (v₀ + (2 : ℝ) • v₁) = 0 := by simpa using hQ_all 2
        have hv1Q : Q22 v₁ = 0 := by
          simp only [Q22, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h0 h1 h2 ⊢; linarith
        have hcross : v₀ 0 * v₁ 3 + v₁ 0 * v₀ 3 - v₀ 1 * v₁ 2 - v₁ 1 * v₀ 2 = 0 := by
          simp only [Q22, Pi.add_apply] at h0 h1 hv1Q ⊢; linarith
        apply hu₀_Q; rw [hu₀_eq]; simp only [Q22, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        have : (c₀ * v₀ 0 + c₁ * v₁ 0) * (c₀ * v₀ 3 + c₁ * v₁ 3) - (c₀ * v₀ 1 + c₁ * v₁ 1) * (c₀ * v₀ 2 + c₁ * v₁ 2) =
            c₀ ^ 2 * Q22 v₀ + c₀ * c₁ * (v₀ 0 * v₁ 3 + v₁ 0 * v₀ 3 - v₀ 1 * v₁ 2 - v₁ 1 * v₀ 2) + c₁ ^ 2 * Q22 v₁ := by
          dsimp [Q22]; ring
        rw [this, h0, hcross, hv1Q]; ring
      have hprod_ne : P_adj * P_q ≠ 0 := mul_ne_zero hPadj_ne hPq_ne
      obtain ⟨t, ht⟩ : ∃ t : ℝ, Polynomial.eval t (P_adj * P_q) ≠ 0 := by
        by_contra h; push Not at h
        exact hprod_ne (Polynomial.funext fun t => by simp [h t])
      rw [Polynomial.eval_mul, hPadj_eval, hPq_eval] at ht
      have hv₁_ker' : H' *ᵥ v₁ = 0 := hv₁_ker
      refine ⟨v₀ + t • v₁, v₁, by rw [Matrix.mulVec_add, Matrix.mulVec_smul, hv₀_ker, hv₁_ker', smul_zero, add_zero],
        hv₁_ker', ?_, fun h0 => left_ne_zero_of_mul ht (by simp [h0]), Or.inl (right_ne_zero_of_mul ht)⟩
      rw [Fintype.linearIndependent_iff]; intro g hg
      have hsum : g 0 • v₀ + (g 0 * t + g 1) • v₁ = 0 := by
        ext i; have hi := congrFun hg i; simp [Fin.sum_univ_two] at hi ⊢; linarith
      have hc := Fintype.linearIndependent_iff.mp hli01 ![g 0, g 0 * t + g 1] (by simpa [Fin.sum_univ_two] using hsum)
      have hg0 : g 0 = 0 := hc 0
      have hg1 : g 1 = 0 := by have := hc 1; simp [hg0] at this; exact this
      intro i; fin_cases i <;> assumption
  obtain ⟨p, v', hp_ker, hv'_ker, hli_pv, hp_adj, hp_case⟩ := hex_good_p
  -- Pick smooth plane Π = ker α containing p and NOT containing v'
  obtain ⟨α, hαp, hαv', hαdet⟩ := exists_smooth_plane_covector_through_point p v' hli_pv
  -- Explicit basis B of ker α (identical to Sig22ParityElimination.lean)
  let B : Matrix (Fin 4) (Fin 3) ℝ :=
    !![-α 1, -α 3, 0; α 0, α 2, 0; 0, -α 1, -α 3; 0, α 0, α 2]
  have hB_ker (x : Fin 3 → ℝ) : α ⬝ᵥ (B *ᵥ x) = 0 := by
    simp [B, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]; ring
  have hB_inj (x : Fin 3 → ℝ) (hx : B *ᵥ x = 0) : x = 0 := by
    have h0 := congrFun hx 0; have h1 := congrFun hx 1; have h2 := congrFun hx 2; have h3 := congrFun hx 3
    simp [B, Matrix.mulVec, dotProduct, Fin.sum_univ_three] at h0 h1 h2 h3
    have hx0 : x 0 = 0 := mul_left_cancel₀ hαdet (by linear_combination α 3 * h1 + α 2 * h0)
    have hx1 : x 1 = 0 := mul_left_cancel₀ hαdet (by linear_combination -(α 1 * h1 + α 0 * h0))
    have hx2 : x 2 = 0 := by
      rw [hx1] at h2 h3
      have h23 : α 2 ≠ 0 ∨ α 3 ≠ 0 := by by_contra h; push Not at h; exact hαdet (by simp [h.1, h.2])
      rcases h23 with h2' | h3'
      · exact mul_left_cancel₀ h2' (by linarith)
      · exact mul_left_cancel₀ h3' (by linarith)
    ext i; fin_cases i <;> assumption
  have hBQ (x : Fin 3 → ℝ) :
      (B *ᵥ x) 0 * (B *ᵥ x) 3 - (B *ᵥ x) 1 * (B *ᵥ x) 2 = (α 0 * α 3 - α 1 * α 2) * (x 0 * x 2 - x 1 ^ 2) := by
    simp [B, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
  -- Since α ⬝ᵥ p = 0 and range B = ker α (both dim 3), p = B *ᵥ pPl!
  have hB_surj : ∀ u : Fin 4 → ℝ, α ⬝ᵥ u = 0 → ∃ x : Fin 3 → ℝ, B *ᵥ x = u := by
    let dotα : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
      { toFun := fun u => α ⬝ᵥ u
        map_add' := fun x y => dotProduct_add α x y
        map_smul' := fun r x => by simp [dotProduct_smul] }
    let kerα : Submodule ℝ (Fin 4 → ℝ) := LinearMap.ker dotα
    have hdim_kerα : Module.finrank ℝ kerα = 3 := by
      have hαne : α ≠ 0 := fun h0 => hαdet (by simp [h0])
      obtain ⟨i, hi⟩ : ∃ i, α i ≠ 0 := by by_contra h; push Not at h; exact hαne (funext h)
      have hsurj : Function.Surjective dotα :=
        fun r => ⟨(r / α i) • Pi.single i 1, by simp [dotα, dotProduct_single, div_mul_cancel₀ _ hi]⟩
      have h := dotα.finrank_range_add_finrank_ker
      rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, Module.finrank_self, Module.finrank_pi, Fintype.card_fin] at h
      change Module.finrank ℝ (LinearMap.ker dotα) = _; omega
    let fB : (Fin 3 → ℝ) →ₗ[ℝ] kerα :=
      { toFun := fun x => ⟨B *ᵥ x, hB_ker x⟩
        map_add' := fun x y => Subtype.ext (Matrix.mulVec_add B x y)
        map_smul' := fun r x => Subtype.ext (Matrix.mulVec_smul B r x) }
    have hfB_inj : Function.Injective fB := (injective_iff_map_eq_zero fB).mpr fun x hx => hB_inj x (congrArg Subtype.val hx)
    have hfB_surj : Function.Surjective fB :=
      (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
        (by rw [Module.finrank_pi, Fintype.card_fin, hdim_kerα])).mp hfB_inj
    intro u hu; obtain ⟨x, hx⟩ := hfB_surj ⟨u, hu⟩; exact ⟨x, congrArg Subtype.val hx⟩
  obtain ⟨pPl, hpPl⟩ := hB_surj p hαp
  have hpPl_ne : pPl ≠ 0 := fun hz => by
    rw [hz, Matrix.mulVec_zero] at hpPl; exact hp_adj (by simp [← hpPl, leafMatrix])
  -- Check HPl = Bᵀ * H' * B has unique radical ℝ pPl!
  let HPl : Matrix (Fin 3) (Fin 3) ℝ := Bᵀ * H' * B
  have hHPl_sym : HPl.IsSymm := by change HPlᵀ = HPl; simp [HPl, Matrix.transpose_mul, hH'sym.eq, Matrix.mul_assoc]
  have hHPl_quad (x : Fin 3 → ℝ) : x ⬝ᵥ (HPl *ᵥ x) = (B *ᵥ x) ⬝ᵥ (H' *ᵥ (B *ᵥ x)) := congr_quad_fin H' B x
  have hHPl_psd (x : Fin 3 → ℝ) : 0 ≤ x ⬝ᵥ (HPl *ᵥ x) := by rw [hHPl_quad]; exact hH'psd _
  have hHPl_pPl : HPl *ᵥ pPl = 0 := by
    dsimp [HPl]; rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hpPl, hp_ker, Matrix.mulVec_zero]
  have hHPl_rad : ∀ x : Fin 3 → ℝ, x ⬝ᵥ (HPl *ᵥ x) = 0 → ∃ r : ℝ, x = r • pPl := by
    intro x hx
    rw [hHPl_quad] at hx
    have hBx_ker : H' *ᵥ (B *ᵥ x) = 0 := psd_ker_eq_zero_of_dot_zero H' hH'sym hH'psd hx
    -- Since {p, v'} is a basis of ker H', B *ᵥ x = r • p + s • v', and α · (B *ᵥ x) = 0 forces s = 0!
    let fK : (Fin 2 → ℝ) →ₗ[ℝ] LinearMap.ker H'.mulVecLin :=
      { toFun := fun c => ⟨c 0 • p + c 1 • v', (LinearMap.ker H'.mulVecLin).add_mem
          ((LinearMap.ker H'.mulVecLin).smul_mem _ hp_ker) ((LinearMap.ker H'.mulVecLin).smul_mem _ hv'_ker)⟩
        map_add' := fun a b => Subtype.ext (by ext i; simp; ring)
        map_smul' := fun r a => Subtype.ext (by ext i; simp; ring) }
    have hfK_inj : Function.Injective fK := (injective_iff_map_eq_zero fK).mpr fun c hc => by
      have hc' : c 0 • p + c 1 • v' = 0 := congrArg Subtype.val hc
      exact funext fun i => Fintype.linearIndependent_iff.mp hli_pv c (by simpa [Fin.sum_univ_two] using hc') i
    have hfK_surj : Function.Surjective fK :=
      (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
        (by rw [Module.finrank_pi, Fintype.card_fin, hH'ker_dim])).mp hfK_inj
    obtain ⟨c, hc⟩ := hfK_surj ⟨B *ᵥ x, hBx_ker⟩
    have hBx_eq : B *ᵥ x = c 0 • p + c 1 • v' := (congrArg Subtype.val hc).symm
    have hα0 := hB_ker x; rw [hBx_eq, dotProduct_add, dotProduct_smul, dotProduct_smul, hαp, smul_zero, zero_add] at hα0
    have hc1 : c 1 = 0 := (mul_eq_zero.mp (by simpa using hα0)).resolve_right hαv'
    rw [hc1, zero_smul, add_zero, ← hpPl, ← Matrix.mulVec_smul] at hBx_eq
    exact ⟨c 0, sub_eq_zero.mp (hB_inj (x - c 0 • pPl) (by rw [Matrix.mulVec_sub, hBx_eq, sub_self]))⟩
  -- Normalize HPl to diag(1, 1, 0) via P₀!
  obtain ⟨P₀, hP₀det, hP₀H, r₀, hr₀ne, hP₀e2⟩ :=
    diag_rankTwo_psd_fin3 HPl hHPl_sym hHPl_psd pPl hpPl_ne hHPl_pPl hHPl_rad
  let QPl : Matrix (Fin 3) (Fin 3) ℝ :=
    (α 0 * α 3 - α 1 * α 2) • !![0, 0, (2 : ℝ)⁻¹; 0, -1, 0; (2 : ℝ)⁻¹, 0, 0]
  have hQPl_sym : QPl.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [QPl]
  have hQPl_quad (x : Fin 3 → ℝ) : x ⬝ᵥ (QPl *ᵥ x) = (α 0 * α 3 - α 1 * α 2) * (x 0 * x 2 - x 1 ^ 2) := by
    simp [QPl, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
  have hQPl_det : QPl.det ≠ 0 := by rw [Matrix.det_smul, Matrix.det_fin_three]; norm_num [QPl]; exact hαdet
  let Q₀ : Matrix (Fin 3) (Fin 3) ℝ := P₀ᵀ * QPl * P₀
  have hQ₀sym : Q₀.IsSymm := by change Q₀ᵀ = Q₀; simp [Q₀, Matrix.transpose_mul, hQPl_sym.eq, Matrix.mul_assoc]
  have hQ₀det : Q₀.det ≠ 0 := by
    simp [Q₀, Matrix.det_mul, Matrix.det_transpose, hP₀det, hQPl_det]
  -- Helper: given ANY invertible P : Fin 3 × Fin 3 with Pᵀ HPl P = diag(1, 1, 0) and P *ᵥ e2 = r • pPl (r ≠ 0),
  -- and any invertible Drow : Fin 4 × Fin 4 diagonal with det Drow = s_row ≠ 0,
  -- and any ψ₁ of degree 2 parametrizing C₁ = {(B*P) *ᵥ ψ₁ ⊂ Q'}, extract primitive odd-deg l₁!
  have hextract_l1 : ∀ (P : Matrix (Fin 3) (Fin 3) ℝ) (hPdet : P.det ≠ 0)
      (hPH : Pᵀ * HPl * P = Matrix.diagonal ![1, 1, 0])
      (r_p : ℝ) (hr_p : r_p ≠ 0) (hPe2 : P *ᵥ ![0, 0, 1] = r_p • pPl)
      (s_row : ℝ) (hs_row : s_row ≠ 0)
      (ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ) (hψ₁_deg : ∀ r, (ψ₁ r).IsHomogeneous 2)
      (hψ₁_li : ∀ c : Fin 3 → ℝ, ∑ r : Fin 3, C (c r) * ψ₁ r = 0 → c = 0)
      (hψ₁_on_Q : ∀ s t : ℝ, (fun r => MvPolynomial.eval ![s, t] (ψ₁ r)) ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ (fun r => MvPolynomial.eval ![s, t] (ψ₁ r))) = 0)
      (hψ₁_nz : ∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) → (fun r => MvPolynomial.eval ![s, t] (ψ₁ r)) ≠ 0),
      let Drow : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![s_row, 1, 1, 1]
      let M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ := fun r => Drow * leafMatrix T' ((B * P) *ᵥ Pi.single r 1)
      (M 2).adjugate ≠ 0 ∧
      (∀ x : Fin 3 → ℝ, (∑ r : Fin 3, x r • M r).det =
        (s_row * (x ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ x))) * (x 0 ^ 2 + x 1 ^ 2)) ∧
      ∃ (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ) (d₁ : ℕ),
        d₁ % 2 = 1 ∧ Primitive4 l₁ ∧ (∀ j, (l₁ j).IsHomogeneous d₁) ∧
        (∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) → ∃ j, MvPolynomial.eval ![s, t] (l₁ j) ≠ 0) ∧
        (∀ i j, (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j) ∧
        l₁ ᵥ* (∑ r : Fin 3, ψ₁ r • (M r).map C) = 0 := by
    intro P hPdet hPH r_p hr_p hPe2 s_row hs_row ψ₁ hψ₁_deg hψ₁_li hψ₁_on_Q hψ₁_nz
    dsimp only
    let Drow : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![s_row, 1, 1, 1]
    have hDrow_det : Drow.det = s_row := by rw [Matrix.det_diagonal]; simp [Fin.prod_univ_four]
    have hDrow_adj : Drow.adjugate = Matrix.diagonal ![1, s_row, s_row, s_row] := by
      have hDu : IsUnit Drow.det := isUnit_iff_ne_zero.mpr (by rw [hDrow_det]; exact hs_row)
      have hprod : Drow * Matrix.diagonal ![1, s_row, s_row, s_row] = Drow.det • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [Drow, hDrow_det]
      calc Drow.adjugate = Drow⁻¹ * (Drow * Drow.adjugate) := by
            rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hDu, Matrix.one_mul]
        _ = Drow⁻¹ * (Drow * Matrix.diagonal ![1, s_row, s_row, s_row]) := by rw [Drow.mul_adjugate, hprod]
        _ = Matrix.diagonal ![1, s_row, s_row, s_row] := by
            rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hDu, Matrix.one_mul]
    let M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ := fun r => Drow * leafMatrix T' ((B * P) *ᵥ Pi.single r 1)
    have hM_sum (x : Fin 3 → ℝ) : ∑ r : Fin 3, x r • M r = Drow * leafMatrix T' (B *ᵥ (P *ᵥ x)) := by
      have hx : x = ∑ r : Fin 3, x r • Pi.single r 1 := by ext i; simp [Finset.sum_apply, Pi.single_apply]
      have hBP : B *ᵥ (P *ᵥ x) = ∑ r : Fin 3, x r • ((B * P) *ᵥ Pi.single r 1) := by
        conv_lhs => rw [hx, Matrix.mulVec_mulVec]; simp only [Matrix.mulVec_sum, Matrix.mulVec_smul]
      simp only [M, hBP, leafMatrix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
        Finset.sum_smul, Finset.smul_sum, mul_smul, Matrix.mul_sum, Matrix.mul_smul]; rw [Finset.sum_comm]
    have hM2_adj : (M 2).adjugate ≠ 0 := by
      have hM2_eq : M 2 = Drow * (r_p • leafMatrix T' p) := by
        have h1 : (B * P) *ᵥ Pi.single (2 : Fin 3) 1 = r_p • p := by
          rw [← Matrix.mulVec_mulVec, show Pi.single (2 : Fin 3) (1 : ℝ) = ![0, 0, 1] by ext i; fin_cases i <;> simp,
            hPe2, Matrix.mulVec_smul, hpPl]
        simp only [M, h1, leafMatrix, Pi.smul_apply, smul_eq_mul, mul_smul, Finset.smul_sum]
      rw [hM2_eq, Matrix.adjugate_mul_distrib, Matrix.adjugate_smul]
      intro h0
      have hD_inv : (Matrix.diagonal ![1, s_row, s_row, s_row]).det ≠ 0 := by
        rw [Matrix.det_diagonal]; simp [Fin.prod_univ_four, hs_row]
      have hD_u : IsUnit Drow.adjugate.det := isUnit_iff_ne_zero.mpr (by rw [hDrow_adj]; exact hD_inv)
      have h1 : (r_p ^ (4 - 1)) • (leafMatrix T' p).adjugate = 0 := by
        have := congrArg (· * Drow.adjugate⁻¹) h0
        simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hD_u] using this
      exact hp_adj ((smul_eq_zero.mp h1).resolve_left (pow_ne_zero _ hr_p))
    have hM_det (x : Fin 3 → ℝ) : (∑ r : Fin 3, x r • M r).det =
        (s_row * (x ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ x))) * (x 0 ^ 2 + x 1 ^ 2) := by
      rw [hM_sum, Matrix.det_mul, hDrow_det, hH'det, hBQ, ← hQPl_quad, ← hHPl_quad,
        ← congr_quad_fin QPl P x, ← congr_quad_fin HPl P x, hPH]
      simp [dotProduct, Matrix.mulVec_diagonal, Fin.sum_univ_three]; ring
    have hBP_inj (x : Fin 3 → ℝ) (hx : (B * P) *ᵥ x = 0) : x = 0 := by
      rw [← Matrix.mulVec_mulVec] at hx
      have hPx : P *ᵥ x = 0 := hB_inj _ hx
      by_contra hne; exact hPdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨x, hne, hPx⟩)
    have hQ_BP : (∑ r : Fin 3, C ((B * P) 0 r) * ψ₁ r) * (∑ r : Fin 3, C ((B * P) 3 r) * ψ₁ r) =
        (∑ r : Fin 3, C ((B * P) 1 r) * ψ₁ r) * (∑ r : Fin 3, C ((B * P) 2 r) * ψ₁ r) := by
      apply MvPolynomial.funext; intro z
      let x : Fin 3 → ℝ := fun r => MvPolynomial.eval ![z 0, z 1] (ψ₁ r)
      have hz_eq : z = ![z 0, z 1] := by ext i; fin_cases i <;> rfl
      have h1 : (B *ᵥ (P *ᵥ x)) 0 * (B *ᵥ (P *ᵥ x)) 3 - (B *ᵥ (P *ᵥ x)) 1 * (B *ᵥ (P *ᵥ x)) 2 = 0 := by
        rw [hBQ, ← hQPl_quad, ← congr_quad_fin QPl P x]; exact hψ₁_on_Q (z 0) (z 1)
      have h2 (m : Fin 4) : MvPolynomial.eval z (∑ r : Fin 3, C ((B * P) m r) * ψ₁ r) = (B *ᵥ (P *ᵥ x)) m := by
        rw [Matrix.mulVec_mulVec]; simp [Matrix.mulVec, dotProduct, x, ← hz_eq]
      rw [map_mul, map_mul, h2 0, h2 1, h2 2, h2 3]; linarith
    obtain ⟨sa₀, sa₁, sb₀, sb₁, hsa₀, hsa₁, hsb₀, hsb₁, hu0, hu1, hu2, hu3⟩ :=
      segre_factor_of_plane_conic (B * P) hBP_inj ψ₁ hψ₁_deg hψ₁_li hQ_BP
    let subSeg : MvPolynomial (Fin 4) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ![sa₀, sa₁, sb₀, sb₁]
    have hsubSeg_mat : subSeg.mapMatrix (∑ m : Fin 4, segreParam m • (T' m).map C) =
        ∑ r : Fin 3, ψ₁ r • (leafMatrix T' ((B * P) *ᵥ Pi.single r 1)).map C := by
      have hseg (m : Fin 4) : subSeg (segreParam m) = ∑ r : Fin 3, C ((B * P) m r) * ψ₁ r := by
        fin_cases m <;> simp [subSeg, segreParam, hu0, hu1, hu2, hu3]
      apply Matrix.ext; intro i j
      simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply, Matrix.smul_apply,
        smul_eq_mul, map_sum, map_mul, hseg, show ∀ r : ℝ, subSeg (C r) = C r from fun r => by simp [subSeg],
        leafMatrix, Finset.sum_mul, Finset.mul_sum, Matrix.mulVec, dotProduct, Pi.single_apply,
        mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
      rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun m _ => by ring
    have hM_psi1 : ∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2)) =
        Drow.map (C (σ := Fin 2)) * ∑ r : Fin 3, ψ₁ r • (leafMatrix T' ((B * P) *ᵥ Pi.single r 1)).map (C (σ := Fin 2)) := by
      simp only [M, Matrix.map_mul, ← Matrix.mul_smul, ← Matrix.mul_sum]
    let c1_raw := subSeg c
    let k1_raw : Fin 4 → MvPolynomial (Fin 2) ℝ := fun i => subSeg (k i)
    let d_diag : Fin 4 → ℝ := ![1, s_row, s_row, s_row]
    let l1_raw : Fin 4 → MvPolynomial (Fin 2) ℝ := fun j => C (d_diag j) * subSeg (l j)
    have hsubSeg_hom {f : MvPolynomial (Fin 4) ℝ} {d₁' d₂' : ℕ}
        (h1 : IsWeightedHomogeneous bidegW1 f d₁') (h2 : IsWeightedHomogeneous bidegW2 f d₂') :
        (subSeg f).IsHomogeneous (d₁' + d₂') := by
      rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
      have w1 : m 0 + m 1 = d₁' := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW1, Fin.sum_univ_four] using h1 (mem_support_iff.mp hm)
      have w2 : m 2 + m 3 = d₂' := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW2, Fin.sum_univ_four] using h2 (mem_support_iff.mp hm)
      rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_four]
      simp only [subSeg, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      have h := ((((hsa₀.pow (m 0)).mul (hsa₁.pow (m 1))).mul (hsb₀.pow (m 2))).mul (hsb₁.pow (m 3))).C_mul (f.coeff m)
      rwa [show 1 * m 0 + 1 * m 1 + 1 * m 2 + 1 * m 3 = d₁' + d₂' by omega] at h
    have hl1_raw_deg3 (j : Fin 4) : (l1_raw j).IsHomogeneous 3 := by
      have hb3 : b₁ + b₂ = 3 := by rcases hodd_bi with ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ <;> omega
      exact (hb3 ▸ hsubSeg_hom (hlb j).1 (hlb j).2).C_mul _
    have hadj_raw (i j : Fin 4) :
        (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c1_raw * k1_raw i * l1_raw j := by
      rw [hM_psi1, Matrix.adjugate_mul_distrib, ← hsubSeg_mat, ← RingHom.map_adjugate]
      have hDadj : (Drow.map (C (σ := Fin 2))).adjugate = Matrix.diagonal (fun j => C (σ := Fin 2) (d_diag j)) := by
        have h1 := congrArg (C (σ := Fin 2)).mapMatrix hDrow_adj
        rw [RingHom.map_adjugate] at h1
        have hR : (C (σ := Fin 2)).mapMatrix (Matrix.diagonal ![1, s_row, s_row, s_row]) =
            Matrix.diagonal (fun j => C (σ := Fin 2) (d_diag j)) := by
          ext u v; fin_cases u <;> fin_cases v <;> simp [d_diag, RingHom.mapMatrix_apply]
        exact h1.trans hR
      rw [hDadj, Matrix.mul_apply, Finset.sum_eq_single j]
      · simp only [T', RingHom.mapMatrix_apply, Matrix.map_apply, hfac i j, map_mul, c1_raw, k1_raw, l1_raw,
          Matrix.diagonal_apply_eq]; ring
      · intro r _ hrj; simp [Matrix.diagonal_apply_ne _ hrj]
      · intro h; exact absurd (Finset.mem_univ j) h
    -- Nonvanishing of adj(M(ψ₁(s, t))) at EVERY nonzero real (s, t):
    -- if x 0^2 + x 1^2 > 0 use adj_ne_zero_of_smooth_conic_pos_phi; else x = x 2 • e₂ so use hM2_adj!
    have hadj_pt_ne (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) :
        (∑ r : Fin 3, MvPolynomial.eval ![s, t] (ψ₁ r) • M r).adjugate ≠ 0 := by
      let x : Fin 3 → ℝ := fun r => MvPolynomial.eval ![s, t] (ψ₁ r)
      have hx_ne : x ≠ 0 := hψ₁_nz s t hst
      by_cases hφ : 0 < x 0 ^ 2 + x 1 ^ 2
      · let Qnew : Matrix (Fin 3) (Fin 3) ℝ := s_row • (Pᵀ * QPl * P)
        have hQnew_sym : Qnew.IsSymm := by
          change Qnewᵀ = Qnew; simp [Qnew, Matrix.transpose_mul, hQPl_sym.eq, Matrix.mul_assoc]
        have hQnew_det : Qnew.det ≠ 0 := by
          rw [Matrix.det_smul, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose]
          exact mul_ne_zero (pow_ne_zero 3 hs_row) (mul_ne_zero (mul_ne_zero hPdet hQPl_det) hPdet)
        have hM_det' (y : Fin 3 → ℝ) : (∑ r : Fin 3, y r • M r).det = (y ⬝ᵥ (Qnew *ᵥ y)) * (y 0 ^ 2 + y 1 ^ 2) := by
          rw [hM_det y]; simp [Qnew, Matrix.smul_mulVec, dotProduct_smul]
        have hx_q : x ⬝ᵥ (Qnew *ᵥ x) = 0 := by
          simp [Qnew, Matrix.smul_mulVec, dotProduct_smul]; exact Or.inr (hψ₁_on_Q s t)
        exact adj_ne_zero_of_smooth_conic_pos_phi M Qnew hQnew_sym hQnew_det hM_det' x hx_q hφ
      · push Not at hφ
        have hx0 : x 0 = 0 := sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1)])
        have hx1 : x 1 = 0 := sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1)])
        have hx2 : x 2 ≠ 0 := fun hz => hx_ne (funext fun r => by fin_cases r <;> assumption)
        have hsum_eq : ∑ r : Fin 3, x r • M r = x 2 • M 2 := by simp [Fin.sum_univ_three, hx0, hx1]
        rw [hsum_eq, Matrix.adjugate_smul]
        exact fun h0 => hM2_adj ((smul_eq_zero.mp h0).resolve_left (pow_ne_zero _ hx2))
    have hl1_raw_nz (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) : ∃ j : Fin 4, MvPolynomial.eval ![s, t] (l1_raw j) ≠ 0 := by
      obtain ⟨i₀, j₀, h0⟩ : ∃ i₀ j₀, (∑ r : Fin 3, MvPolynomial.eval ![s, t] (ψ₁ r) • M r).adjugate i₀ j₀ ≠ 0 := by
        by_contra h; push Not at h; exact hadj_pt_ne s t hst (Matrix.ext h)
      refine ⟨j₀, fun hl0 => h0 ?_⟩
      have hev := congrArg (MvPolynomial.eval ![s, t]) (hadj_raw i₀ j₀)
      have hmat : (MvPolynomial.eval ![s, t]).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) =
          ∑ r : Fin 3, MvPolynomial.eval ![s, t] (ψ₁ r) • M r := by
        ext u v; simp [RingHom.mapMatrix_apply, Matrix.sum_apply]
      have h1 := congrFun (congrFun (RingHom.map_adjugate (MvPolynomial.eval ![s, t]) (∑ r : Fin 3, ψ₁ r • (M r).map C)) i₀) j₀
      rw [hmat] at h1; rw [← h1]
      change MvPolynomial.eval ![s, t] ((∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i₀ j₀) = 0
      rw [hev, map_mul, map_mul, hl0, mul_zero]
    set h₁ := gcd4' l1_raw
    have hh₁_nz (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) : MvPolynomial.eval ![s, t] h₁ ≠ 0 := fun h0 => by
      obtain ⟨j, hj⟩ := hl1_raw_nz s t hst; obtain ⟨q, hq⟩ := gcd4'_dvd l1_raw j
      exact hj (by rw [hq, map_mul, h0, zero_mul])
    have hh₁_ne0 : h₁ ≠ 0 := fun h0 => hh₁_nz 1 0 (Or.inl one_ne_zero) (by rw [h0, map_zero])
    choose l₁ hl₁_eq using fun j => gcd4'_dvd l1_raw j
    have hl₁_prim : Primitive4 l₁ := fun p hp => by
      obtain ⟨q, hq⟩ : p * h₁ ∣ h₁ := dvd_gcd4' fun j => let ⟨q, hq⟩ := hp j; ⟨q, by rw [hl₁_eq j, hq]; ring⟩
      exact isUnit_iff_exists_inv.mpr ⟨q, mul_right_cancel₀ hh₁_ne0 (by linear_combination -hq)⟩
    obtain ⟨j₁, hj₁⟩ := hl1_raw_nz 1 0 (Or.inl one_ne_zero)
    have hl₁_j1_ne : l₁ j₁ ≠ 0 := fun h0 => hj₁ (by rw [hl₁_eq j₁, h0, mul_zero, map_zero])
    obtain ⟨r₁, d₁, hr₁d₁, hh₁_hom, hl₁_hom0⟩ := isHomogeneous_of_mul' hh₁_ne0 hl₁_j1_ne
      (by rw [← hl₁_eq j₁]; exact hl1_raw_deg3 j₁)
    have hr₁_even : r₁ % 2 = 0 := real_hom_even_degree_of_no_real_root h₁ r₁ hh₁_hom hh₁_nz
    have hd₁_odd : d₁ % 2 = 1 := by omega
    have hl₁_hom (j : Fin 4) : (l₁ j).IsHomogeneous d₁ := by
      by_cases hj : l₁ j = 0
      · rw [hj]; exact isHomogeneous_zero' ℝ d₁
      · obtain ⟨ra, db, hab, hra, hdb⟩ := isHomogeneous_of_mul' hh₁_ne0 hj (by rw [← hl₁_eq j]; exact hl1_raw_deg3 j)
        have := isHomogeneous_unique' hh₁_ne0 hra hh₁_hom; rwa [show d₁ = db by omega]
    have hl₁_nz (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) : ∃ j : Fin 4, MvPolynomial.eval ![s, t] (l₁ j) ≠ 0 := by
      obtain ⟨j, hj⟩ := hl1_raw_nz s t hst
      exact ⟨j, fun h0 => hj (by rw [hl₁_eq j, map_mul, h0, mul_zero])⟩
    have hadj₁ (i j : Fin 4) : (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = (c1_raw * h₁) * k1_raw i * l₁ j := by
      rw [hadj_raw i j, hl₁_eq j]; ring
    have hM_psi1_det : (∑ r : Fin 3, ψ₁ r • (M r).map C).det = 0 := MvPolynomial.funext fun z => by
      have hmap : (MvPolynomial.eval z).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) =
          ∑ r : Fin 3, MvPolynomial.eval z (ψ₁ r) • M r := by ext u v; simp [RingHom.mapMatrix_apply, Matrix.sum_apply]
      have hz_eq : z = ![z 0, z 1] := by ext i; fin_cases i <;> rfl
      rw [RingHom.map_det, hmap, hM_det, map_zero, hz_eq, hψ₁_on_Q (z 0) (z 1)]; ring
    have hl₁_ann : l₁ ᵥ* (∑ r : Fin 3, ψ₁ r • (M r).map C) = 0 := by
      have hex_adj : ∃ i₀ j₀, (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate i₀ j₀ ≠ 0 := by
        by_contra h; push Not at h
        have hadj0 : (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate = 0 := Matrix.ext h
        have hev := congrArg (MvPolynomial.eval (![1, 0] : Fin 2 → ℝ)).mapMatrix hadj0
        have hmat : (MvPolynomial.eval (![1, 0] : Fin 2 → ℝ)).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))) =
            ∑ r : Fin 3, MvPolynomial.eval ![1, 0] (ψ₁ r) • M r := by ext u v; simp [RingHom.mapMatrix_apply, Matrix.sum_apply]
        rw [RingHom.map_adjugate, hmat, map_zero] at hev
        exact hadj_pt_ne 1 0 (Or.inl one_ne_zero) hev
      obtain ⟨i₀, j₀, h0⟩ := hex_adj
      have hck0 : c1_raw * h₁ * k1_raw i₀ ≠ 0 := fun hz => h0 (by rw [hadj₁ i₀ j₀, hz, zero_mul])
      funext m; apply mul_left_cancel₀ hck0
      have hm := congrFun (congrFun (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate_mul i₀) m
      rw [hM_psi1_det, zero_smul] at hm
      change (c1_raw * h₁ * k1_raw i₀) *
          (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))) j m) =
        (c1_raw * h₁ * k1_raw i₀) * 0
      rw [mul_zero, Finset.mul_sum]
      have hm' : ∑ j : Fin 4, (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate i₀ j *
          (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))) j m = 0 := hm
      rw [← hm']; refine Finset.sum_congr rfl fun j _ => by rw [hadj₁ i₀ j]; ring
    exact ⟨hM2_adj, hM_det, c1_raw * h₁, k1_raw, l₁, d₁, hd₁_odd, hl₁_prim, hl₁_hom, hl₁_nz, hadj₁, hl₁_ann⟩
  -- Split into Case A (Q₀ 2 2 ≠ 0) and Case B (Q₀ 2 2 = 0)!
  by_cases hQ22 : Q₀ 2 2 ≠ 0
  · -- CASE A: complete the square in x₂, diagonalize top-left 2×2 via O(2), then shift x₂ by t x₀!
    set c0 := Q₀ 2 2
    let S₁ : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; -(Q₀ 0 2 / c0), -(Q₀ 1 2 / c0), 1]
    have hS₁det : S₁.det = 1 := by simp [S₁, Matrix.det_fin_three]
    let Q₁ : Matrix (Fin 3) (Fin 3) ℝ := S₁ᵀ * Q₀ * S₁
    have hQ₁sym : Q₁.IsSymm := by change Q₁ᵀ = Q₁; simp [Q₁, Matrix.transpose_mul, hQ₀sym.eq, Matrix.mul_assoc]
    have hQ₁_02 : Q₁ 0 2 = 0 := by
      have h20 : Q₀ 2 0 = Q₀ 0 2 := hQ₀sym.apply 0 2
      simp [Q₁, S₁, Matrix.mul_apply, Fin.sum_univ_three, h20]; field_simp [hQ22]; ring
    have hQ₁_12 : Q₁ 1 2 = 0 := by
      have h21 : Q₀ 2 1 = Q₀ 1 2 := hQ₀sym.apply 1 2
      simp [Q₁, S₁, Matrix.mul_apply, Fin.sum_univ_three, h21]; field_simp [hQ22]; ring
    have hQ₁_22 : Q₁ 2 2 = c0 := by simp [Q₁, S₁, Matrix.mul_apply, Fin.sum_univ_three, c0]
    let Q1_top : Matrix (Fin 2) (Fin 2) ℝ := Matrix.of fun i j => Q₁ i.castSucc j.castSucc
    have hQ1_top_sym : Q1_top.IsSymm := by
      ext i j; exact hQ₁sym.apply i.castSucc j.castSucc
    obtain ⟨U₂, ev₂, hU₂orth, hU₂det, hU₂diag⟩ := symm_orth_diag_fin2 Q1_top hQ1_top_sym
    let S₂ : Matrix (Fin 3) (Fin 3) ℝ :=
      !![U₂ 0 0, U₂ 0 1, 0; U₂ 1 0, U₂ 1 1, 0; 0, 0, 1]
    have hS₂det : S₂.det = U₂.det := by simp [S₂, Matrix.det_fin_three, Matrix.det_fin_two]
    let Q₂ : Matrix (Fin 3) (Fin 3) ℝ := S₂ᵀ * Q₁ * S₂
    have hQ₂_diag : Q₂ = Matrix.diagonal ![ev₂ 0, ev₂ 1, c0] := by
      have h20 : Q₁ 2 0 = 0 := (hQ₁sym.apply 0 2).trans hQ₁_02
      have h21 : Q₁ 2 1 = 0 := (hQ₁sym.apply 1 2).trans hQ₁_12
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [Q₂, S₂, Matrix.mul_apply, Fin.sum_univ_three, hQ₁_02, hQ₁_12, h20, h21, hQ₁_22]
      · simpa [Q1_top, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂diag 0) 0
      · simpa [Q1_top, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂diag 0) 1
      · simpa [Q1_top, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂diag 1) 0
      · simpa [Q1_top, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂diag 1) 1
    have hev₂_ne (i : Fin 2) : ev₂ i ≠ 0 := fun h0 => by
      have hd := congrArg Matrix.det hQ₂_diag
      have hQ₂det : Q₂.det ≠ 0 := by
        simp [Q₂, Q₁, Matrix.det_mul, Matrix.det_transpose, hS₂det, hS₁det, hU₂det, hQ₀det]
      rw [Matrix.det_diagonal, Fin.prod_univ_three] at hd
      match i with
      | 0 => simp [h0] at hd; exact hQ₂det hd
      | 1 => simp [h0] at hd; exact hQ₂det hd
    -- Pick t ∈ {0, 1, 2} so a' := ev₂ 0 + c0 * t^2 ≠ 0 and a' ≠ ev₂ 1!
    obtain ⟨t, ha'0, ha'b⟩ : ∃ t : ℝ, ev₂ 0 + c0 * t ^ 2 ≠ 0 ∧ ev₂ 0 + c0 * t ^ 2 ≠ ev₂ 1 := by
      by_cases h0 : ev₂ 0 ≠ 0 ∧ ev₂ 0 ≠ ev₂ 1
      · exact ⟨0, by simpa using h0.1, by simpa using h0.2⟩
      · by_cases h1 : ev₂ 0 + c0 * 1 ^ 2 ≠ 0 ∧ ev₂ 0 + c0 * 1 ^ 2 ≠ ev₂ 1
        · exact ⟨1, h1.1, h1.2⟩
        · refine ⟨2, ?_, ?_⟩
          · intro h2; push Not at h0 h1
            have h0eq : ev₂ 0 = ev₂ 1 := h0 (hev₂_ne 0)
            have h1eq : ev₂ 0 + c0 = 0 := by
              by_contra hne; have := h1 (by simpa using hne); exact hQ22 (by linarith)
            exact hQ22 (by linarith)
          · intro h2; push Not at h0 h1
            have h0eq : ev₂ 0 = ev₂ 1 := h0 (hev₂_ne 0)
            exact hQ22 (by linarith)
    let S₃ : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; -t, 0, 1]
    have hS₃det : S₃.det = 1 := by simp [S₃, Matrix.det_fin_three]
    let P : Matrix (Fin 3) (Fin 3) ℝ := P₀ * S₁ * S₂ * S₃
    have hPdet : P.det ≠ 0 := by
      simp [P, Matrix.det_mul, hS₁det, hS₂det, hS₃det, hP₀det, hU₂det]
    have hPH : Pᵀ * HPl * P = Matrix.diagonal ![1, 1, 0] := by
      have hS1H : S₁ᵀ * Matrix.diagonal ![1, 1, 0] * S₁ = Matrix.diagonal ![1, 1, 0] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [S₁, Matrix.mul_apply, Fin.sum_univ_three]
      have hS2H : S₂ᵀ * Matrix.diagonal ![1, 1, 0] * S₂ = Matrix.diagonal ![1, 1, 0] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [S₂, Matrix.mul_apply, Fin.sum_univ_three]
        · simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂orth 0) 0
        · simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂orth 0) 1
        · simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂orth 1) 0
        · simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hU₂orth 1) 1
      have hS3H : S₃ᵀ * Matrix.diagonal ![1, 1, 0] * S₃ = Matrix.diagonal ![1, 1, 0] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [S₃, Matrix.mul_apply, Fin.sum_univ_three]
      calc Pᵀ * HPl * P = S₃ᵀ * (S₂ᵀ * (S₁ᵀ * (P₀ᵀ * HPl * P₀) * S₁) * S₂) * S₃ := by
            simp [P, Matrix.transpose_mul, Matrix.mul_assoc]
        _ = Matrix.diagonal ![1, 1, 0] := by rw [hP₀H, hS1H, hS2H, hS3H]
    have hPe2 : P *ᵥ ![0, 0, 1] = r₀ • pPl := by
      have h1 : S₃ *ᵥ ![0, 0, 1] = ![0, 0, 1] := by ext i; fin_cases i <;> simp [S₃, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      have h2 : S₂ *ᵥ ![0, 0, 1] = ![0, 0, 1] := by ext i; fin_cases i <;> simp [S₂, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      have h3 : S₁ *ᵥ ![0, 0, 1] = ![0, 0, 1] := by ext i; fin_cases i <;> simp [S₁, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      simpa [P, ← Matrix.mulVec_mulVec, h1, h2, h3] using hP₀e2
    let Qmat : Matrix (Fin 3) (Fin 3) ℝ := Pᵀ * QPl * P
    have hQmat_eq : Qmat = S₃ᵀ * Matrix.diagonal ![ev₂ 0, ev₂ 1, c0] * S₃ := by
      rw [← hQ₂_diag]; simp [Qmat, P, Q₂, Q₁, Q₀, Matrix.transpose_mul, Matrix.mul_assoc]
    have hQmat_sym : Qmat.IsSymm := by change Qmatᵀ = Qmat; simp [Qmat, Matrix.transpose_mul, hQPl_sym.eq, Matrix.mul_assoc]
    have hQmat_22 : Qmat 2 2 = c0 := by rw [hQmat_eq]; simp [S₃, Matrix.mul_apply, Fin.sum_univ_three]
    have hQmat_res (x y : ℝ) : (![x, y, 0] : Fin 3 → ℝ) ⬝ᵥ (Qmat *ᵥ ![x, y, 0]) =
        (ev₂ 0 + c0 * t ^ 2) * x ^ 2 + ev₂ 1 * y ^ 2 := by
      rw [hQmat_eq, congr_quad_fin]
      simp [S₃, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
    -- Build ψ₁ = P⁻¹ *ᵥ ![s², s t, t²]
    have hPu : IsUnit P.det := isUnit_iff_ne_zero.mpr hPdet
    let ver : Fin 3 → MvPolynomial (Fin 2) ℝ := ![X 0 ^ 2, X 0 * X 1, X 1 ^ 2]
    let ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ := fun r => ∑ j : Fin 3, C (P⁻¹ r j) * ver j
    have hψ₁_deg (r : Fin 3) : (ψ₁ r).IsHomogeneous 2 :=
      IsWeightedHomogeneous.sum _ _ _ fun j _ => by
        fin_cases j
        · exact (isHomogeneous_X_pow ℝ (0 : Fin 2) 2).C_mul _
        · exact ((isHomogeneous_X ℝ 0).mul (isHomogeneous_X ℝ 1)).C_mul _
        · exact (isHomogeneous_X_pow ℝ (1 : Fin 2) 2).C_mul _
    have hψ₁_li (c' : Fin 3 → ℝ) (hc' : ∑ r : Fin 3, C (c' r) * ψ₁ r = 0) : c' = 0 := by
      have h1 : ∑ j : Fin 3, C ((P⁻¹ᵀ *ᵥ c') j) * ver j = 0 := by
        rw [← hc']; simp only [ψ₁, Matrix.mulVec, dotProduct, Matrix.transpose_apply, Finset.mul_sum,
          map_sum, map_mul, Finset.sum_mul]
        rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun r _ => by ring
      have hv_li : ∀ d : Fin 3 → ℝ, ∑ j : Fin 3, C (d j) * ver j = 0 → d = 0 := fun d hd => by
        have h0 := congrArg (fun p : MvPolynomial (Fin 2) ℝ => p.coeff (Finsupp.single 0 2)) hd
        have h1' := congrArg (fun p : MvPolynomial (Fin 2) ℝ => p.coeff (Finsupp.single 0 1 + Finsupp.single 1 1)) hd
        have h2 := congrArg (fun p : MvPolynomial (Fin 2) ℝ => p.coeff (Finsupp.single 1 2)) hd
        simp only [Fin.sum_univ_three, ver, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, mv_coeff_add, coeff_C_mul, AddMonoidAlgebra.coeff_zero] at h0 h1' h2
        have c00 : ((X 0 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 2) = 1 := by simp [X, monomial_pow, coeff_monomial]
        have c01 : ((X 0 : MvPolynomial (Fin 2) ℝ) * X 1).coeff (Finsupp.single 0 2) = 0 := by
          simp [X, monomial_mul_monomial, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 1) h; simp at this
        have c02 : ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 2) = 0 := by
          simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
        have c10 : ((X 0 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 0 := by
          simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
        have c11 : ((X 0 : MvPolynomial (Fin 2) ℝ) * X 1).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 1 := by
          simp [X, monomial_mul_monomial, coeff_monomial]
        have c12 : ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 0 := by
          simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
        have c20 : ((X 0 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 1 2) = 0 := by
          simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
        have c21 : ((X 0 : MvPolynomial (Fin 2) ℝ) * X 1).coeff (Finsupp.single 1 2) = 0 := by
          simp [X, monomial_mul_monomial, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
        have c22 : ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 1 2) = 1 := by simp [X, monomial_pow, coeff_monomial]
        rw [c00, c01, c02] at h0; rw [c10, c11, c12] at h1'; rw [c20, c21, c22] at h2
        funext i; match i with
        | 0 => simpa using h0
        | 1 => simpa using h1'
        | 2 => simpa using h2
      have hker := hv_li _ h1
      have hPinvT_det : P⁻¹ᵀ.det ≠ 0 := by
        rw [Matrix.det_transpose, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hPdet
      by_contra hne; exact hPinvT_det (Matrix.exists_mulVec_eq_zero_iff.mp ⟨c', hne, hker⟩)
    have hP_eval (s t : ℝ) : P *ᵥ (fun r => MvPolynomial.eval ![s, t] (ψ₁ r)) = ![s ^ 2, s * t, t ^ 2] := by
      ext i; simp only [Matrix.mulVec, dotProduct, ψ₁, map_sum, map_mul, eval_C]
      calc ∑ j : Fin 3, P i j * ∑ k : Fin 3, P⁻¹ j k * MvPolynomial.eval ![s, t] (ver k)
          = ∑ k : Fin 3, (P * P⁻¹) i k * MvPolynomial.eval ![s, t] (ver k) := by
            simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun k _ => by simp [Matrix.mul_apply, Finset.sum_mul, mul_assoc]
        _ = MvPolynomial.eval ![s, t] (ver i) := by
            rw [Matrix.mul_nonsing_inv P hPu, Finset.sum_eq_single i]
            · simp
            · intro k _ hk; simp [Ne.symm hk]
            · intro h; exact absurd (Finset.mem_univ i) h
        _ = (![s ^ 2, s * t, t ^ 2] : Fin 3 → ℝ) i := by
            match i with | 0 => simp [ver] | 1 => simp [ver] | 2 => simp [ver]
    have hψ₁_on_Q (s t : ℝ) : (fun r => MvPolynomial.eval ![s, t] (ψ₁ r)) ⬝ᵥ
        ((Pᵀ * QPl * P) *ᵥ (fun r => MvPolynomial.eval ![s, t] (ψ₁ r))) = 0 := by
      rw [congr_quad_fin, hP_eval, hQPl_quad]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]; ring
    have hψ₁_nz (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) : (fun r => MvPolynomial.eval ![s, t] (ψ₁ r)) ≠ 0 := fun h0 => by
      have := hP_eval s t; rw [h0, Matrix.mulVec_zero] at this
      rcases hst with hs | ht
      · exact pow_ne_zero 2 hs (by simpa using (congrFun this 0).symm)
      · exact pow_ne_zero 2 ht (by simpa using (congrFun this 2).symm)
    obtain ⟨hM2_adj, hM_det, c₁, k₁, l₁, d₁, hd₁_odd, hl₁_prim, hl₁_hom, _, hadj₁, hl₁_ann⟩ :=
      hextract_l1 P hPdet hPH r₀ hr₀ne hPe2 1 one_ne_zero ψ₁ hψ₁_deg hψ₁_li hψ₁_on_Q hψ₁_nz
    -- Kernel, surjectivity, complex points of ψ₁
    let linP_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ :=
      eval₂Hom C (fun r => ∑ j : Fin 3, C (P⁻¹ r j : ℂ) * X j)
    let linPinv_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ :=
      eval₂Hom C (fun r => ∑ j : Fin 3, C (P r j : ℂ) * X j)
    have hlinP_inv1 : linPinv_C.comp linP_C = RingHom.id _ :=
      MvPolynomial.ringHom_ext (fun z => by simp [linP_C, linPinv_C]) fun r => by
        simp only [RingHom.comp_apply, linP_C, linPinv_C, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, RingHom.id_apply]
        calc ∑ j : Fin 3, C (P⁻¹ r j : ℂ) * ∑ k : Fin 3, C (P j k : ℂ) * X k
            = ∑ k : Fin 3, C (((P⁻¹ * P) r k : ℝ) : ℂ) * X k := by
              simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
              refine Finset.sum_congr rfl fun k _ => ?_
              simp only [Matrix.mul_apply, Complex.ofReal_sum, Complex.ofReal_mul, map_sum, map_mul, Finset.sum_mul]
              exact Finset.sum_congr rfl fun j _ => by ring
          _ = X r := by
              rw [Matrix.nonsing_inv_mul P hPu, Finset.sum_eq_single r]
              · simp
              · intro k _ hk; simp [Ne.symm hk]
              · intro h; exact absurd (Finset.mem_univ r) h
    have hψ₁_comp : eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) =
        (eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℂ)).comp linP_C :=
      MvPolynomial.ringHom_ext (fun z => by simp [linP_C]) fun r => by
        simp only [RingHom.comp_apply, linP_C, ψ₁, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C]
        exact Finset.sum_congr rfl fun j _ => by fin_cases j <;> simp [ver]
    let q_C_mat : MvPolynomial (Fin 3) ℂ := ∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j : ℂ) * X i * X j
    have hlinP_Q : linP_C q_C_mat = C ((α 0 * α 3 - α 1 * α 2 : ℝ) : ℂ) * (X 0 * X 2 - X 1 ^ 2) := by
      let linP_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℝ :=
        eval₂Hom C (fun r => ∑ j : Fin 3, C (P⁻¹ r j) * X j)
      let q_R_mat : MvPolynomial (Fin 3) ℝ := ∑ i : Fin 3, ∑ j : Fin 3, C (Qmat i j) * X i * X j
      let F : MvPolynomial (Fin 3) ℝ := linP_R q_R_mat - C (α 0 * α 3 - α 1 * α 2) * (X 0 * X 2 - X 1 ^ 2)
      have hF0 : F = 0 := MvPolynomial.funext fun x => by
        have hc : (MvPolynomial.eval x).comp linP_R = MvPolynomial.eval (P⁻¹ *ᵥ x) :=
          MvPolynomial.ringHom_ext (fun r => by simp [linP_R]) fun r => by simp [linP_R, Matrix.mulVec, dotProduct]
        have hevL : MvPolynomial.eval x (linP_R q_R_mat) = MvPolynomial.eval (P⁻¹ *ᵥ x) q_R_mat :=
          congrArg (fun g : MvPolynomial (Fin 3) ℝ →+* ℝ => g q_R_mat) hc
        change MvPolynomial.eval x (linP_R q_R_mat - C (α 0 * α 3 - α 1 * α 2) * (X 0 * X 2 - X 1 ^ 2)) = MvPolynomial.eval x 0
        rw [map_sub, map_zero, hevL, sub_eq_zero]
        have hq : MvPolynomial.eval (P⁻¹ *ᵥ x) q_R_mat = (P⁻¹ *ᵥ x) ⬝ᵥ (Qmat *ᵥ (P⁻¹ *ᵥ x)) := by
          simp only [q_R_mat, map_sum, map_mul, eval_C, eval_X]
          simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three]; ring
        rw [hq, show (P⁻¹ *ᵥ x) ⬝ᵥ (Qmat *ᵥ (P⁻¹ *ᵥ x)) = x ⬝ᵥ (QPl *ᵥ x) by
          dsimp [Qmat]; rw [congr_quad_fin, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P hPu, Matrix.one_mulVec],
          hQPl_quad]; simp
      have hFC := congrArg (MvPolynomial.map Complex.ofRealHom) hF0
      rw [map_sub, map_zero, sub_eq_zero] at hFC
      have hcomm : (MvPolynomial.map Complex.ofRealHom).comp linP_R =
          linP_C.comp (MvPolynomial.map Complex.ofRealHom) :=
        MvPolynomial.ringHom_ext (fun r => by simp [linP_C, linP_R]) fun r => by simp [linP_C, linP_R, map_sum, map_mul]
      have h1 := congrArg (fun g => g q_R_mat) hcomm
      have hmapQ : q_R_mat.map Complex.ofRealHom = q_C_mat := by
        simp [q_R_mat, q_C_mat, map_sum, map_mul]
      rw [RingHom.comp_apply, RingHom.comp_apply, hmapQ] at h1
      have hFC' : (linP_R q_R_mat).map Complex.ofRealHom =
          C ((α 0 * α 3 - α 1 * α 2 : ℝ) : ℂ) * (X 0 * X 2 - X 1 ^ 2) := by
        simpa [F, map_sub, map_mul, map_pow] using hFC
      exact h1.symm.trans hFC'
    have hψ₁_ker (f : MvPolynomial (Fin 3) ℂ) :
        eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) f = 0 ↔ q_C_mat ∣ f := by
      rw [hψ₁_comp, RingHom.comp_apply, veronese_ker_eq_ideal]
      have hsc0 : ((α 0 * α 3 - α 1 * α 2 : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hαdet
      constructor
      · rintro ⟨q, hq⟩
        have h1 := congrArg linPinv_C hq
        have hinvf : linPinv_C (linP_C f) = f := congrArg (fun g => g f) hlinP_inv1
        have hinvQ : linPinv_C (X 0 * X 2 - X 1 ^ 2) = C ((α 0 * α 3 - α 1 * α 2 : ℝ) : ℂ)⁻¹ * q_C_mat := by
          have h2 := congrArg linPinv_C hlinP_Q
          have hinvq : linPinv_C (linP_C q_C_mat) = q_C_mat := congrArg (fun g => g q_C_mat) hlinP_inv1
          rw [hinvq, map_mul, eval₂Hom_C] at h2
          have h3 := congrArg (C ((α 0 * α 3 - α 1 * α 2 : ℝ) : ℂ)⁻¹ * ·) h2
          rw [← mul_assoc, ← map_mul, inv_mul_cancel₀ hsc0, map_one, one_mul] at h3; exact h3.symm
        rw [hinvf, map_mul, hinvQ] at h1
        exact ⟨C ((α 0 * α 3 - α 1 * α 2 : ℝ) : ℂ)⁻¹ * linPinv_C q, by linear_combination h1⟩
      · rintro ⟨q, rfl⟩; rw [map_mul, hlinP_Q]; exact ⟨C ((α 0 * α 3 - α 1 * α 2 : ℝ) : ℂ) * linP_C q, by ring⟩
    have hψ₁_surj (m : ℕ) (p' : MvPolynomial (Fin 2) ℝ) (hp' : p'.IsHomogeneous (2 * m)) :
        ∃ f : MvPolynomial (Fin 3) ℝ, f.IsHomogeneous m ∧ eval₂Hom C ψ₁ f = p' := by
      obtain ⟨g, hg_hom, hg_eq⟩ := veronese_surj m p' hp'
      let linPinv_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℝ :=
        eval₂Hom C (fun r => ∑ j : Fin 3, C (P r j) * X j)
      refine ⟨linPinv_R g, ?_, ?_⟩
      · rw [g.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun d hd => ?_
        have hw : d 0 + d 1 + d 2 = m := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hg_hom (mem_support_iff.mp hd)
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
        simp only [linPinv_R, map_mul, map_pow, eval₂Hom_X']
        have hlin1 (r : Fin 3) : (∑ j : Fin 3, C (P r j) * X j).IsHomogeneous 1 :=
          IsWeightedHomogeneous.sum _ _ _ fun j _ => (isHomogeneous_X ℝ j).C_mul _
        have hh := ((((hlin1 0).pow (d 0)).mul ((hlin1 1).pow (d 1))).mul ((hlin1 2).pow (d 2))).C_mul (g.coeff d)
        rwa [show 1 * d 0 + 1 * d 1 + 1 * d 2 = m by omega] at hh
      · have hcomp : (eval₂Hom C ψ₁).comp linPinv_R = eval₂Hom C ver :=
          MvPolynomial.ringHom_ext (fun r => by simp [linPinv_R]) fun r => by
            simp only [RingHom.comp_apply, linPinv_R, ψ₁, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C]
            calc ∑ j : Fin 3, C (P r j) * ∑ k : Fin 3, C (P⁻¹ j k) * ver k
                = ∑ k : Fin 3, C ((P * P⁻¹) r k) * ver k := by
                  simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
                  refine Finset.sum_congr rfl fun k _ => ?_
                  simp only [Matrix.mul_apply, map_sum, map_mul, Finset.sum_mul]
                  exact Finset.sum_congr rfl fun j _ => by ring
              _ = ver r := by
                  rw [Matrix.mul_nonsing_inv P hPu, Finset.sum_eq_single r]
                  · simp
                  · intro k _ hk; simp [Ne.symm hk]
                  · intro h; exact absurd (Finset.mem_univ r) h
        exact (congrArg (fun h => h g) hcomp).trans hg_eq
    have hψ₁_pts (x : Fin 3 → ℂ) (hx : MvPolynomial.eval x q_C_mat = 0) :
        ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (ψ₁ r) = x r := by
      let y : Fin 3 → ℂ := fun i => ∑ j : Fin 3, (P i j : ℂ) * x j
      have hy_inv (r : Fin 3) : ∑ j : Fin 3, (P⁻¹ r j : ℂ) * y j = x r := by
        simp only [y, Finset.mul_sum]; rw [Finset.sum_comm]
        calc ∑ k : Fin 3, ∑ j : Fin 3, (P⁻¹ r j : ℂ) * ((P j k : ℂ) * x k)
            = ∑ k : Fin 3, (((P⁻¹ * P) r k : ℝ) : ℂ) * x k := by
              refine Finset.sum_congr rfl fun k _ => ?_
              simp only [Matrix.mul_apply, Complex.ofReal_sum, Complex.ofReal_mul, Finset.sum_mul]
              exact Finset.sum_congr rfl fun j _ => by ring
          _ = x r := by
              rw [Matrix.nonsing_inv_mul P hPu, Finset.sum_eq_single r]
              · simp
              · intro k _ hk; simp [Ne.symm hk]
              · intro h; exact absurd (Finset.mem_univ r) h
      have hyQ : y 0 * y 2 - y 1 ^ 2 = 0 := by
        have h1 := congrArg (MvPolynomial.eval y) hlinP_Q
        have hc : (MvPolynomial.eval y).comp linP_C = MvPolynomial.eval x :=
          MvPolynomial.ringHom_ext (fun z => by simp [linP_C]) fun r => by simp [linP_C, hy_inv r]
        rw [show MvPolynomial.eval y (linP_C q_C_mat) = MvPolynomial.eval x q_C_mat from congrArg (fun g => g q_C_mat) hc, hx] at h1
        exact (mul_eq_zero.mp (by simpa using h1.symm)).resolve_left (Complex.ofReal_ne_zero.mpr hαdet)
      obtain ⟨z, hz0, hz1, hz2⟩ := veronese_pts_complex y hyQ
      refine ⟨z, fun r => ?_⟩
      simp only [ψ₁, map_sum, map_mul, aeval_C, Complex.coe_algebraMap]
      calc ∑ j : Fin 3, (P⁻¹ r j : ℂ) * MvPolynomial.aeval z (ver j)
          = ∑ j : Fin 3, (P⁻¹ r j : ℂ) * y j := Finset.sum_congr rfl fun j _ => by fin_cases j <;> simp [ver, hz0, hz1, hz2]
        _ = x r := hy_inv r
    exact plane_odd_cokernel_impossible_caseA
      (fun r => Matrix.diagonal ![(1 : ℝ), 1, 1, 1] * leafMatrix T' ((B * P) *ᵥ Pi.single r 1))
      Qmat hQmat_sym (ev₂ 0 + c0 * t ^ 2) (ev₂ 1) c0 ha'0 (hev₂_ne 1) ha'b hQ22 hQmat_22 hQmat_res
      (by simpa [Qmat] using hM_det) hM2_adj ψ₁ hψ₁_deg hψ₁_ker hψ₁_surj hψ₁_pts
      c₁ k₁ l₁ d₁ hd₁_odd hl₁_prim hl₁_hom hadj₁ hl₁_ann
  · -- CASE B: Q₀ 2 2 = 0! Rotate (x₀, x₁) so Q₁ 0 2 = 0, shift & scale x₂ so Q = a (x₀² - x₁ x₂)!
    push Not at hQ22
    have h02_12 : Q₀ 0 2 ≠ 0 ∨ Q₀ 1 2 ≠ 0 := by
      by_contra h; push Not at h
      have h20 : Q₀ 2 0 = 0 := (hQ₀sym.apply 0 2).trans h.1
      have h21 : Q₀ 2 1 = 0 := (hQ₀sym.apply 1 2).trans h.2
      exact hQ₀det (Matrix.exists_mulVec_eq_zero_iff.mp ⟨![0, 0, 1],
        fun hz => by have h1 := congrFun hz 2; simp at h1, by
        ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three, h.1, h.2, hQ22]⟩)
    set nrm := Real.sqrt (Q₀ 0 2 ^ 2 + Q₀ 1 2 ^ 2)
    have hnrm_pos : 0 < nrm := Real.sqrt_pos.mpr (by
      rcases h02_12 with h | h <;> nlinarith [sq_pos_of_ne_zero h, sq_nonneg (Q₀ 0 2), sq_nonneg (Q₀ 1 2)])
    have hnrm_ne : nrm ≠ 0 := ne_of_gt hnrm_pos
    have hnrm_sq : nrm ^ 2 = Q₀ 0 2 ^ 2 + Q₀ 1 2 ^ 2 := Real.sq_sqrt (by nlinarith [sq_nonneg (Q₀ 0 2), sq_nonneg (Q₀ 1 2)])
    -- Rotation R ∈ O(2) putting (Q₀ 0 2, Q₀ 1 2) along e₁ = (0, 1)!
    set cR := Q₀ 1 2 / nrm
    set sR := Q₀ 0 2 / nrm
    have hcs : cR ^ 2 + sR ^ 2 = 1 := by
      dsimp [cR, sR]; rw [div_pow, div_pow, ← add_div, add_comm, ← hnrm_sq, div_self (pow_ne_zero 2 hnrm_ne)]
    let S₁ : Matrix (Fin 3) (Fin 3) ℝ := !![cR, sR, 0; -sR, cR, 0; 0, 0, 1]
    have hS₁det : S₁.det = 1 := by simp [S₁, Matrix.det_fin_three]; linear_combination hcs
    let Q₁ : Matrix (Fin 3) (Fin 3) ℝ := S₁ᵀ * Q₀ * S₁
    have hQ₁sym : Q₁.IsSymm := by change Q₁ᵀ = Q₁; simp [Q₁, Matrix.transpose_mul, hQ₀sym.eq, Matrix.mul_assoc]
    have hQ₁_22 : Q₁ 2 2 = 0 := by simp [Q₁, S₁, Matrix.mul_apply, Fin.sum_univ_three, hQ22]
    have hQ₁_02 : Q₁ 0 2 = 0 := by
      simp [Q₁, S₁, Matrix.mul_apply, Fin.sum_univ_three, cR, sR]; ring
    have hQ₁_12 : Q₁ 1 2 = nrm := by
      simp [Q₁, S₁, Matrix.mul_apply, Fin.sum_univ_three, cR, sR]
      field_simp [hnrm_ne]; linear_combination -hnrm_sq
    have hQ₁_00_ne : Q₁ 0 0 ≠ 0 := by
      intro h00
      have h20 : Q₁ 2 0 = 0 := (hQ₁sym.apply 0 2).trans hQ₁_02
      have hQ₁det : Q₁.det ≠ 0 := by
        simp [Q₁, Matrix.det_mul, Matrix.det_transpose, hS₁det, hQ₀det]
      have hd : Q₁.det = 0 := by
        rw [Matrix.det_fin_three]; simp [h00, hQ₁_02, h20, hQ₁_22]
      exact hQ₁det hd
    -- Shift and rescale x₂ to kill Q₁ 0 1 and Q₁ 1 1 and normalize Q₂ 1 2 = -Q₁ 0 0 / 2!
    set a_b := Q₁ 0 0
    let S₂ : Matrix (Fin 3) (Fin 3) ℝ :=
      !![1, 0, 0; 0, 1, 0; -(Q₁ 0 1 / nrm), -(Q₁ 1 1 / (2 * nrm)), -(a_b / (2 * nrm))]
    have hS₂det : S₂.det = -(a_b / (2 * nrm)) := by simp [S₂, Matrix.det_fin_three]
    have hS₂det_ne : S₂.det ≠ 0 := by
      rw [hS₂det]; exact neg_ne_zero.mpr (div_ne_zero hQ₁_00_ne (mul_ne_zero two_ne_zero hnrm_ne))
    let P : Matrix (Fin 3) (Fin 3) ℝ := P₀ * S₁ * S₂
    have hPdet : P.det ≠ 0 := by simp [P, Matrix.det_mul, hS₁det, hP₀det, hS₂det_ne]
    have hPH : Pᵀ * HPl * P = Matrix.diagonal ![1, 1, 0] := by
      have hS1H : S₁ᵀ * Matrix.diagonal ![1, 1, 0] * S₁ = Matrix.diagonal ![1, 1, 0] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [S₁, Matrix.mul_apply, Fin.sum_univ_three] <;>
          first | linear_combination hcs | ring
      have hS2H : S₂ᵀ * Matrix.diagonal ![1, 1, 0] * S₂ = Matrix.diagonal ![1, 1, 0] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [S₂, Matrix.mul_apply, Fin.sum_univ_three]
      calc Pᵀ * HPl * P = S₂ᵀ * (S₁ᵀ * (P₀ᵀ * HPl * P₀) * S₁) * S₂ := by
            simp [P, Matrix.transpose_mul, Matrix.mul_assoc]
        _ = Matrix.diagonal ![1, 1, 0] := by rw [hP₀H, hS1H, hS2H]
    have hPe2 : P *ᵥ ![0, 0, 1] = (-(a_b / (2 * nrm)) * r₀) • pPl := by
      have h1 : S₂ *ᵥ ![0, 0, 1] = (-(a_b / (2 * nrm))) • ![0, 0, 1] := by
        ext i; fin_cases i <;> simp [S₂, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      have h2 : S₁ *ᵥ ![0, 0, 1] = ![0, 0, 1] := by
        ext i; fin_cases i <;> simp [S₁, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      calc P *ᵥ ![0, 0, 1] = P₀ *ᵥ (S₁ *ᵥ (S₂ *ᵥ ![0, 0, 1])) := by simp [P, ← Matrix.mulVec_mulVec]
        _ = (-(a_b / (2 * nrm))) • (P₀ *ᵥ ![0, 0, 1]) := by rw [h1, Matrix.mulVec_smul, h2, Matrix.mulVec_smul]
        _ = (-(a_b / (2 * nrm)) * r₀) • pPl := by rw [hP₀e2, smul_smul]
    have hPQ_quad (x : Fin 3 → ℝ) : x ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ x) = a_b * (x 0 ^ 2 - x 1 * x 2) := by
      have hQ₁_quad : x ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ x) = (S₂ *ᵥ x) ⬝ᵥ (Q₁ *ᵥ (S₂ *ᵥ x)) := by
        rw [← congr_quad_fin Q₁ S₂ x]
        congr 1; congr 1; simp [P, Q₁, Q₀, Matrix.transpose_mul, Matrix.mul_assoc]
      have h10 : Q₁ 1 0 = Q₁ 0 1 := hQ₁sym.apply 0 1
      have h20 : Q₁ 2 0 = 0 := (hQ₁sym.apply 0 2).trans hQ₁_02
      have h21 : Q₁ 2 1 = nrm := (hQ₁sym.apply 1 2).trans hQ₁_12
      rw [hQ₁_quad]
      simp [S₂, Matrix.mulVec, dotProduct, Fin.sum_univ_three, hQ₁_02, hQ₁_12, hQ₁_22, h10, h20, h21, a_b]
      field_simp [hnrm_ne]; ring
    have hpsi1B_li (c' : Fin 3 → ℝ) (hc' : ∑ r : Fin 3, C (c' r) * psi1B r = 0) : c' = 0 := by
      have h0 := congrArg (fun p : MvPolynomial (Fin 2) ℝ => p.coeff (Finsupp.single 0 1 + Finsupp.single 1 1)) hc'
      have h1 := congrArg (fun p : MvPolynomial (Fin 2) ℝ => p.coeff (Finsupp.single 0 2)) hc'
      have h2 := congrArg (fun p : MvPolynomial (Fin 2) ℝ => p.coeff (Finsupp.single 1 2)) hc'
      simp only [Fin.sum_univ_three, psi1B, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons, mv_coeff_add, coeff_C_mul, AddMonoidAlgebra.coeff_zero] at h0 h1 h2
      have c00 : ((X 0 : MvPolynomial (Fin 2) ℝ) * X 1).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 1 := by
        simp [X, monomial_mul_monomial, coeff_monomial]
      have c01 : ((X 0 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 0 := by
        simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
      have c02 : ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 1 + Finsupp.single 1 1) = 0 := by
        simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
      have c10 : ((X 0 : MvPolynomial (Fin 2) ℝ) * X 1).coeff (Finsupp.single 0 2) = 0 := by
        simp [X, monomial_mul_monomial, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 1) h; simp at this
      have c11 : ((X 0 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 2) = 1 := by simp [X, monomial_pow, coeff_monomial]
      have c12 : ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 0 2) = 0 := by
        simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
      have c20 : ((X 0 : MvPolynomial (Fin 2) ℝ) * X 1).coeff (Finsupp.single 1 2) = 0 := by
        simp [X, monomial_mul_monomial, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
      have c21 : ((X 0 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 1 2) = 0 := by
        simp [X, monomial_pow, coeff_monomial]; intro h; have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) h; simp at this
      have c22 : ((X 1 : MvPolynomial (Fin 2) ℝ) ^ 2).coeff (Finsupp.single 1 2) = 1 := by simp [X, monomial_pow, coeff_monomial]
      rw [c00, c01, c02] at h0; rw [c10, c11, c12] at h1; rw [c20, c21, c22] at h2
      funext i; match i with
      | 0 => simpa using h0
      | 1 => simpa using h1
      | 2 => simpa using h2
    obtain ⟨hM2_adj, hM_det, c₁, k₁, l₁, d₁, hd₁_odd, hl₁_prim, hl₁_hom, hl₁_nz, hadj₁, hl₁_ann⟩ :=
      hextract_l1 P hPdet hPH (-(a_b / (2 * nrm)) * r₀)
        (mul_ne_zero (neg_ne_zero.mpr (div_ne_zero hQ₁_00_ne (mul_ne_zero two_ne_zero hnrm_ne))) hr₀ne)
        hPe2 a_b⁻¹ (inv_ne_zero hQ₁_00_ne) psi1B psi1B_deg hpsi1B_li
        (fun s t => by
          rw [hPQ_quad]
          simp only [psi1B, map_mul, map_pow, eval_X, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]; ring)
        (fun s t hst hz => by
          rcases hst with hs | ht
          · exact pow_ne_zero 2 hs (by simpa [psi1B] using congrFun hz 1)
          · exact pow_ne_zero 2 ht (by simpa [psi1B] using congrFun hz 2))
    exact plane_odd_cokernel_impossible_caseB
      (fun r => Matrix.diagonal ![a_b⁻¹, 1, 1, 1] * leafMatrix T' ((B * P) *ᵥ Pi.single r 1))
      (fun x => by rw [hM_det x, hPQ_quad x]; field_simp [hQ₁_00_ne])
      hM2_adj c₁ k₁ l₁ d₁ hd₁_odd hl₁_prim hl₁_hom (hl₁_nz 0 1 (Or.inr one_ne_zero)) hadj₁ hl₁_ann

/-- Helper: a `4 × 4` real matrix with `adjugate = 0` has `rank ≤ 2`. -/
private theorem rank_le_two_of_adjugate_eq_zero (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.adjugate = 0) :
    A.rank ≤ 2 := by
  by_contra hr
  obtain ⟨V, U, e, _, _, hnormal⟩ := Matrix.exists_rank_normal_form A
  have hadj : (V * A * U).adjugate = 0 := by
    rw [Matrix.adjugate_mul_distrib, Matrix.adjugate_mul_distrib, hA, Matrix.zero_mul, Matrix.mul_zero]
  rw [hnormal, Matrix.adjugate_submatrix_equiv_self] at hadj
  have hblock : (Matrix.fromBlocks (1 : Matrix (Fin A.rank) (Fin A.rank) ℝ)
      (0 : Matrix (Fin A.rank) (Fin (4 - A.rank)) ℝ) 0 0).adjugate = 0 :=
    Matrix.submatrix_injective e.surjective e.surjective hadj
  have hle4 : A.rank ≤ 4 := by simpa using Matrix.rank_le_width A
  have h34 : A.rank = 3 ∨ A.rank = 4 := by omega
  rcases h34 with h3 | h4
  · rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal, Matrix.adjugate_diagonal] at hblock
    have he := congrFun (congrFun hblock (Sum.inr ⟨0, by omega⟩)) (Sum.inr ⟨0, by omega⟩)
    simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
    have ho : (∏ j ∈ Finset.univ.erase (Sum.inr (⟨0, by omega⟩ : Fin (4 - A.rank))),
        Sum.elim (fun _ : Fin A.rank => (1 : ℝ)) (fun _ : Fin (4 - A.rank) => 0) j) = 1 := by
      refine Finset.prod_eq_one fun j hj => ?_
      cases j with
      | inl _ => rfl
      | inr j => exfalso; exact (Finset.ne_of_mem_erase hj) (congrArg Sum.inr (Fin.ext (by have := j.isLt; omega)))
    rw [ho] at he; exact one_ne_zero he
  · rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal, Matrix.adjugate_diagonal] at hblock
    have he := congrFun (congrFun hblock (Sum.inl ⟨0, by omega⟩)) (Sum.inl ⟨0, by omega⟩)
    simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
    have ho : (∏ j ∈ Finset.univ.erase (Sum.inl (⟨0, by omega⟩ : Fin A.rank)),
        Sum.elim (fun _ : Fin A.rank => (1 : ℝ)) (fun _ : Fin (4 - A.rank) => 0) j) = 1 := by
      refine Finset.prod_eq_one fun j _ => ?_
      cases j with
      | inl _ => rfl
      | inr j => exact absurd j.isLt (by omega)
    rw [ho] at he; exact one_ne_zero he

/-- Rank-3 formulation of `not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad`. -/
public theorem not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad'
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 2)
    (p : Fin 4 → ℝ) (hp_ker : H *ᵥ p = 0) (hp_rk : (leafMatrix T p).rank = 3) :
    ¬ Sig22OddBidegree T Q :=
  not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad T Q H hdet hH hHpsd hHrank p hp_ker
    (fun h0 => by have := rank_le_two_of_adjugate_eq_zero _ h0; omega)

/-- **Unconditional R2 Odd-Bidegree Rank-8 Closure (`sig22OddBidegree_implies_hasRankLe_eight`):**
For ALL PSD cofactors of rank `2 ≤ H.rank` (`H.rank ∈ {2, 3, 4}`), `Sig22OddBidegree T Q`
implies `HasRankLe T 8` unconditionally:
- `3 ≤ H.rank`: vacuous by `not_sig22OddBidegree_of_rank_ge_three`.
- `H.rank = 2`: every `p ∈ ker H` has `(leafMatrix T p).rank ≤ 2` (by
  `not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad`), so `ker H` yields either a
  nonzero zero slice or an infinite projective rank-≤-2 locus, closing `HasRankLe T 8` via
  `rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`. -/
public theorem sig22OddBidegree_implies_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : 2 ≤ H.rank)
    (hodd : Sig22OddBidegree T Q) : HasRankLe T 8 := by
  by_cases h3 : 3 ≤ H.rank
  · exact (not_sig22OddBidegree_of_rank_ge_three T Q H hdet hH hHpsd h3 hodd).elim
  have h2 : H.rank = 2 := by omega
  have hall_le2 : ∀ p : Fin 4 → ℝ, H *ᵥ p = 0 → (leafMatrix T p).rank ≤ 2 := fun p hp =>
    rank_le_two_of_adjugate_eq_zero _ <| by
      by_contra hadj
      exact not_sig22OddBidegree_of_rank_two_of_exists_rankThree_rad T Q H hdet hH hHpsd h2 p hp hadj hodd
  have hker_dim : Module.finrank ℝ (LinearMap.ker H.mulVecLin) = 2 := by
    have he := H.mulVecLin.finrank_range_add_finrank_ker
    change H.rank + _ = _ at he; rw [h2, Module.finrank_pi, Fintype.card_fin] at he; omega
  let bK := Module.finBasisOfFinrankEq ℝ (LinearMap.ker H.mulVecLin) hker_dim
  let u : Fin 4 → ℝ := (bK 0).val
  let v : Fin 4 → ℝ := (bK 1).val
  have hli_uv : LinearIndependent ℝ ![u, v] := by
    have h := bK.linearIndependent.map' (Submodule.subtype _) (Submodule.ker_subtype _)
    rw [Fintype.linearIndependent_iff] at h ⊢; intro g hg
    exact h g (by simpa [u, v, Fin.sum_univ_two] using hg)
  by_cases hzero : ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ leafMatrix T (a • u + b • v) = 0
  · obtain ⟨a, b, hab, hz⟩ := hzero
    have hw_ne : a • u + b • v ≠ 0 := fun h0 => by
      have hc := Fintype.linearIndependent_iff.mp hli_uv ![a, b] (by simpa [Fin.sum_univ_two] using h0)
      exact hab.elim (fun ha => ha (hc 0)) (fun hb => hb (hc 1))
    exact master_low_rank_slice T (a • u + b • v) hw_ne (by rw [hz, Matrix.rank_zero]; omega)
  · push Not at hzero
    have hmem_span (x : Fin 4 → ℝ) : leafMatrix T x ∈ Submodule.span ℝ (Set.range T) := by
      simp only [leafMatrix]
      exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
    let f : ℝ → Matrix (Fin 4) (Fin 4) ℝ := fun t => leafMatrix T (u + t • v)
    have hf_inj : Function.Injective f := fun s t hst => by
      have hdiff : leafMatrix T ((0 : ℝ) • u + (s - t) • v) = 0 := by
        have hlin : leafMatrix T (u + s • v) - leafMatrix T (u + t • v) = leafMatrix T ((s - t) • v) := by
          simp only [leafMatrix, Pi.add_apply, Pi.smul_apply, smul_eq_mul, ← Finset.sum_sub_distrib, ← sub_smul]
          refine Finset.sum_congr rfl fun k _ => congrArg (· • T k) (by ring)
        have hst' : leafMatrix T (u + s • v) = leafMatrix T (u + t • v) := hst
        rw [zero_smul, zero_add, ← hlin, hst', sub_self]
      by_contra hne
      exact hzero 0 (s - t) (Or.inr (sub_ne_zero.mpr hne)) hdiff
    apply rank_le_eight_of_infinite_rankLeTwo_locus_unconditional T
    refine ⟨Set.range f, Set.infinite_range_of_injective hf_inj, ?_, ?_⟩
    · rintro _ ⟨t, rfl⟩
      refine ⟨hmem_span _, hall_le2 (u + t • v) ?_⟩
      have huK : H *ᵥ u = 0 := (bK 0).property
      have hvK : H *ᵥ v = 0 := (bK 1).property
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, huK, hvK, smul_zero, add_zero]
    · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne ⟨c, hc⟩
      have hst : s ≠ t := fun h => hne (congrArg f h)
      have hlin : leafMatrix T ((1 - c) • u + (t - c * s) • v) = 0 := by
        have h1 : leafMatrix T (u + t • v) - c • leafMatrix T (u + s • v) =
            leafMatrix T ((1 - c) • u + (t - c * s) • v) := by
          simp only [leafMatrix, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.smul_sum, smul_smul,
            ← Finset.sum_sub_distrib, ← sub_smul]
          refine Finset.sum_congr rfl fun k _ => congrArg (· • T k) (by ring)
        have hc' : leafMatrix T (u + t • v) = c • leafMatrix T (u + s • v) := hc
        rw [← h1, hc', sub_self]
      by_cases hc1 : c = 1
      · subst hc1; simp only [sub_self, one_mul] at hlin
        exact hzero 0 (t - s) (Or.inr (sub_ne_zero.mpr hst.symm)) hlin
      · exact hzero (1 - c) (t - c * s) (Or.inl (sub_ne_zero.mpr (Ne.symm hc1))) hlin

/-- **All-Ranks R2 Dichotomy (`r2_all_ranks_no_odd_bidegree_or_rank8`):**
For every PSD cofactor `H` with `2 ≤ H.rank`, either `¬ Sig22OddBidegree T Q` or `HasRankLe T 8`. -/
public theorem r2_all_ranks_no_odd_bidegree_or_rank8
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : 2 ≤ H.rank) :
    ¬ Sig22OddBidegree T Q ∨ HasRankLe T 8 := by
  by_cases h : Sig22OddBidegree T Q
  · exact Or.inr (sig22OddBidegree_implies_hasRankLe_eight T Q H hdet hH hHpsd hHrank h)
  · exact Or.inl h

/-- **Unconditional R2 Master Closure (zero odd-bidegree premise):**
Removes the `(hodd : ¬ Sig22OddBidegree T Q)` premise from `leafR_sig22_master_hasRankLe_eight`. -/
public theorem leafR_sig22_master_hasRankLe_eight_unconditional
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : IsSignature22 Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hG : MasterLeafRTransport) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  by_cases hodd : Sig22OddBidegree T Q
  · exact sig22OddBidegree_implies_hasRankLe_eight T Q H hdet hH hp hr hodd
  · exact leafR_sig22_master_hasRankLe_eight T Q H hdet hQ hs hH hp hr hodd hG hK

/-- **Unified Leaf R Master Closure without `MasterNoOddBidegree`:**
Identical to `leafR_master_hasRankLe_eight`, with `MasterNoOddBidegree` completely discharged. -/
public theorem leafR_master_hasRankLe_eight_no_odd_premise
    (T : Tensor3 ℝ 4 4 4) (hR : IsLeafRDet T)
    (hG : MasterLeafRTransport) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  obtain ⟨Q, H, hQ, hH, hp, hr, _, hs, _, hdet⟩ := hR
  have close (U : Tensor3 ℝ 4 4 4) (hd : MasterPositiveFactorization U Q H) :
      HasRankLe U 8 := by
    rcases hs with hs | hs | hs
    · exact leafR_sig31_master_hasRankLe_eight U Q H hd hQ (hG.inertia31 Q hs) hH hp hr hG hK
    · have h22 := hG.inertia22 Q hs
      exact leafR_sig22_master_hasRankLe_eight_unconditional U Q H hd hQ h22 hH hp hr hG hK
    · exact leafR_sig210_master_hasRankLe_eight U Q H hd hQ (hG.inertia210 Q hs) hH hp hr hG hK
  rcases hdet with hd | hd
  · exact close T hd
  let sMat : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![-1, 1, 1, 1]
  have hsDet : sMat.det = -1 := by simp [sMat, Matrix.det_diagonal, Fin.prod_univ_four]
  have hsSq : sMat * sMat = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [sMat, Matrix.mul_apply, Fin.sum_univ_four]
  let U : Tensor3 ℝ 4 4 4 := fun k => sMat * T k
  have hU (x : Fin 4 → ℝ) : leafMatrix U x = sMat * leafMatrix T x := by
    simp [U, leafMatrix, Matrix.mul_sum]
  have h8 : HasRankLe U 8 := close U (fun x => by rw [hU, Matrix.det_mul, hsDet, hd]; ring)
  convert hasRankLe_mul_left sMat h8 using 1
  funext k; simp [U, ← Matrix.mul_assoc, hsSq]

end Maxrank444.Real
