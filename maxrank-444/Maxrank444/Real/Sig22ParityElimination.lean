module

public import Maxrank444.Real.QuadricCokernelExtraction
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
# Parity Obstruction Eliminating `Sig22OddBidegree` (R47 Lemma P / Audit #70 §4.4 / R62 §5.2)

Purely algebraic, finite-dimensional linear-algebra and polynomial-ring proof of the
R47 Lemma P / Audit #70 §4.4 parity obstruction eliminating `Sig22OddBidegree`, closing
R2 with rank-3 PSD cofactor unconditionally at `HasRankLe T 8`.

1. **Commuting real operators (`even_finrank_of_comm_sq_add_one_nilpotent`):**
   If `T₁, T₂ : V →ₗ[ℝ] V` commute and `(T₁² + T₂² + 1)^N = 0`, then `finrank ℝ V` is even.
2. **Anisotropic conic antipodal involution (`d₂` even):**
   On a real plane `Π ≅ ℝ³` with `H|_Π > 0` and `Q|_Π` smooth, simultaneous diagonalization
   puts `φ = X² + Y² + Z²` and `q = a X² + b Y² - c Z²` (`a, b, c > 0`). Parametrizing
   `{φ = 0}` by `ψ₂(u, v) = (u² - v², 2 u v, i(u² + v²))`, the semilinear automorphism
   `Σ : (c, u, v) ↦ (c̄, v, -u)` satisfies `Σ(ψ₂) = -ψ₂` and `Σ² = (-1)^d` on degree-`d`
   polynomials, forcing `(-1)^{d₂} = |α|² > 0`, hence `d₂` even and `Σ(l₂) = l₂`.
3. **Graded cokernel injection & coordinate-shift isomorphism (`d₁ + d₂` even):**
   `Φ_n : (Fin 4 → S_n) →ₗ[ℝ] H1_n × H2_n` has `ker Φ_n = range A_n`, giving constant
   `finrank ℝ Q_n = d₁ + d₂ - 2`. Multiplication by `g₀ ∈ {Z, X}` gives isomorphisms
   `Q_n ≃ₗ[ℝ] Q_{n+1}` and commuting `T₁, T₂ : Q_0 →ₗ[ℝ] Q_0` with `(T₁² + T₂² + 1)^N = 0`
   via binary Bézout on primitive `l₁`, forcing `d₁ + d₂ - 2` even — contradiction.
4. **Unconditional R2 `rank Φ = 3` closure (`not_sig22OddBidegree_of_rank_ge_three`,
   `r2_rankThree_cofactor_unconditional_hasRankLe_eight`).**
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix MvPolynomial
open scoped BigOperators

set_option autoImplicit false

/-! ### Section 1: Commuting Real Operators with `(T₁² + T₂² + 1)^N = 0` -/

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

private theorem even_finrank_of_comm_sq_add_one_nilpotent_aux :
    ∀ (d : ℕ) {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V],
      Module.finrank ℝ V = d →
      ∀ (T₁ T₂ : Module.End ℝ V), T₁ ∘ₗ T₂ = T₂ ∘ₗ T₁ →
      ∀ (N : ℕ), (T₁ ^ 2 + T₂ ^ 2 + 1) ^ N = 0 → d % 2 = 0 := by
  intro d
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    intro V _ _ _ hd T₁ T₂ hcomm N hnil
    classical
    by_contra hne
    have hodd : d % 2 = 1 := by omega
    obtain ⟨r₁, v₀, hv₀, hT₁v₀⟩ := exists_real_eigenvalue_of_odd_finrank T₁ (hd.symm ▸ hodd)
    let f : Module.End ℝ V := T₁ - r₁ • (1 : Module.End ℝ V)
    have hfT₁ : f ∘ₗ T₁ = T₁ ∘ₗ f := by ext x; simp [f]
    have hfT₂ : f ∘ₗ T₂ = T₂ ∘ₗ f := by
      ext x; simp only [f, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.smul_apply,
        one_apply_eq_self, map_sub, map_smul]
      rw [show T₁ (T₂ x) = T₂ (T₁ x) from congrArg (fun L : Module.End ℝ V => L x) hcomm]
    have hpow_comm (g : Module.End ℝ V) (hfg : f ∘ₗ g = g ∘ₗ f) (m : ℕ) : (f ^ m) ∘ₗ g = g ∘ₗ (f ^ m) := by
      induction m with
      | zero => ext x; simp
      | succ m ihm =>
        ext x; change (f ^ m) (f (g x)) = g ((f ^ m) (f x))
        rw [show f (g x) = g (f x) from congrArg (fun L : Module.End ℝ V => L x) hfg]
        exact congrArg (fun L : Module.End ℝ V => L (f x)) ihm
    let K : Submodule ℝ V := LinearMap.ker (f ^ d)
    let R : Submodule ℝ V := LinearMap.range (f ^ d)
    have hsum : Module.finrank ℝ R + Module.finrank ℝ K = d := by
      simpa [R, K, hd] using (f ^ d).finrank_range_add_finrank_ker
    have hK_pos : 0 < Module.finrank ℝ K := by
      have hvK : v₀ ∈ K := by
        have hfv : f v₀ = 0 := by simp [f, hT₁v₀]
        change (f ^ d) v₀ = 0
        rw [show d = (d - 1) + 1 by omega, pow_succ, mul_apply_eq_comp, hfv, map_zero]
      exact Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨v₀, hvK⟩, fun h => hv₀ (congrArg Subtype.val h)⟩
    have hpresK (g : Module.End ℝ V) (hfg : f ∘ₗ g = g ∘ₗ f) : ∀ x ∈ K, g x ∈ K := fun x hx => by
      change (f ^ d) (g x) = 0
      rw [show (f ^ d) (g x) = g ((f ^ d) x) from congrArg (fun L : Module.End ℝ V => L x) (hpow_comm g hfg d),
        show (f ^ d) x = 0 from hx, map_zero]
    have hpresR (g : Module.End ℝ V) (hfg : f ∘ₗ g = g ∘ₗ f) : ∀ x ∈ R, g x ∈ R := by
      rintro _ ⟨y, rfl⟩; refine ⟨g y, ?_⟩
      exact congrArg (fun L : Module.End ℝ V => L y) (hpow_comm g hfg d)
    by_cases hRodd : Module.finrank ℝ R % 2 = 1
    · let T₁R : Module.End ℝ R := T₁.restrict (hpresR T₁ hfT₁)
      let T₂R : Module.End ℝ R := T₂.restrict (hpresR T₂ hfT₂)
      have hcommR : T₁R ∘ₗ T₂R = T₂R ∘ₗ T₁R := by
        ext ⟨x, hx⟩; exact congrArg (fun L : Module.End ℝ V => L x) hcomm
      have hnilR : (T₁R ^ 2 + T₂R ^ 2 + 1) ^ N = 0 := by
        let PR : Module.End ℝ R := T₁R ^ 2 + T₂R ^ 2 + 1
        let P : Module.End ℝ V := T₁ ^ 2 + T₂ ^ 2 + 1
        have hval (k : ℕ) (x : R) : ((PR ^ k) x).val = (P ^ k) x.val := by
          induction k with
          | zero => rfl
          | succ k ihk =>
            rw [pow_succ', mul_apply_eq_comp, pow_succ', mul_apply_eq_comp]
            change P ((PR ^ k) x).val = P ((P ^ k) x.val)
            rw [ihk]
        ext x; change ((PR ^ N) x).val = 0; rw [hval N x]; exact congrArg (fun L : Module.End ℝ V => L x.val) hnil
      have := ih (Module.finrank ℝ R) (by omega) rfl T₁R T₂R hcommR N hnilR
      omega
    · have hKodd : Module.finrank ℝ K % 2 = 1 := by omega
      let T₂K : Module.End ℝ K := T₂.restrict (hpresK T₂ hfT₂)
      obtain ⟨r₂, ⟨w, hwK⟩, hwne, hT₂w⟩ := exists_real_eigenvalue_of_odd_finrank T₂K hKodd
      have hw0 : w ≠ 0 := fun h => hwne (Subtype.ext h)
      have hT₂w' : T₂ w = r₂ • w := congrArg Subtype.val hT₂w
      have hf_eig : ∀ m, T₂ ((f ^ m) w) = r₂ • (f ^ m) w := fun m => by
        rw [show T₂ ((f ^ m) w) = (f ^ m) (T₂ w) from
          (congrArg (fun L : Module.End ℝ V => L w) (hpow_comm T₂ hfT₂ m)).symm, hT₂w', map_smul]
      have hex_k : ∃ k, (f ^ k) w = 0 := ⟨d, hwK⟩
      set k := Nat.find hex_k
      have hk0 : (f ^ k) w = 0 := Nat.find_spec hex_k
      have hk_pos : 0 < k := by
        by_contra h0; push Not at h0
        have hk' : k = 0 := by omega
        rw [hk'] at hk0; exact hw0 (by simpa using hk0)
      let v : V := (f ^ (k - 1)) w
      have hv_ne : v ≠ 0 := Nat.find_min hex_k (by omega : k - 1 < k)
      have hfv : f v = 0 := by
        have hk_eq : k - 1 + 1 = k := by omega
        have h1 : f ((f ^ (k - 1)) w) = (f ^ (k - 1 + 1)) w := by rw [pow_succ', mul_apply_eq_comp]
        rw [hk_eq] at h1; exact h1.trans hk0
      have hT₁v : T₁ v = r₁ • v := sub_eq_zero.mp hfv
      have hT₂v : T₂ v = r₂ • v := hf_eig (k - 1)
      let P : Module.End ℝ V := T₁ ^ 2 + T₂ ^ 2 + 1
      have hact (m : ℕ) : (P ^ m) v = ((r₁ ^ 2 + r₂ ^ 2 + 1) ^ m) • v := by
        induction m with
        | zero => simp
        | succ m ihm =>
          rw [pow_succ', mul_apply_eq_comp, ihm, map_smul]
          have h1 : P v = (r₁ ^ 2 + r₂ ^ 2 + 1) • v := by
            simp only [P, LinearMap.add_apply, one_apply_eq_self, sq, mul_apply_eq_comp,
              hT₁v, hT₂v, map_smul, smul_smul, add_smul, one_smul]
          rw [h1, smul_smul, ← pow_succ]
      have hz := hact N; dsimp only [P] at hz
      rw [hnil, LinearMap.zero_apply] at hz
      have hpos : (r₁ ^ 2 + r₂ ^ 2 + 1) ^ N ≠ 0 := pow_ne_zero N (by nlinarith [sq_nonneg r₁, sq_nonneg r₂])
      exact hv_ne ((smul_eq_zero.mp hz.symm).resolve_left hpos)

private theorem even_finrank_of_comm_sq_add_one_nilpotent
    {V : Type*} [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
    (T₁ T₂ : Module.End ℝ V) (hcomm : T₁ ∘ₗ T₂ = T₂ ∘ₗ T₁)
    (N : ℕ) (hnil : (T₁ ^ 2 + T₂ ^ 2 + 1) ^ N = 0) :
    Module.finrank ℝ V % 2 = 0 :=
  even_finrank_of_comm_sq_add_one_nilpotent_aux (Module.finrank ℝ V) rfl T₁ T₂ hcomm N hnil

/-! ### Section 2: Homogeneous Polynomials, Veronese Kernel, and Binary Bézout -/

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
  let b := Module.Basis.mk hv_li hv_span
  simpa using Module.finrank_eq_card_basis b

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
            · have hm' := Finset.mem_biUnion.mp (support_sum h1)
              obtain ⟨m₀, hm₀, hmm₀⟩ := hm'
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
      apply MvPolynomial.ext; intro m
      rw [AddMonoidAlgebra.coeff_zero]; by_contra hnz
      have hm_supp : m ∈ r.support := mem_support_iff.mpr hnz
      have hm1 : m 1 ≤ 1 := hr m hm_supp
      let e (d : Fin 3 →₀ ℕ) : Fin 2 →₀ ℕ :=
        Finsupp.single 0 (2 * d 0 + d 1) + Finsupp.single 1 (d 1 + 2 * d 2)
      have hφ_mon (d : Fin 3 →₀ ℕ) (c : ℂ) : φ (monomial d c) = monomial (e d) c := by
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
          Fin.prod_univ_three]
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
  let φ : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ :=
    eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℝ)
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
      Finsupp.add_apply, Finsupp.single_apply]
    simp only [Fin.reduceEq, ↓reduceIte, add_zero, zero_add]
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
  · have h1 : x 1 = 0 := by
      have : x 1 ^ 2 = 0 := by rw [h0, zero_mul, zero_sub, neg_eq_zero] at hx; exact hx
      exact sq_eq_zero_iff.mp this
    obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (x 2) (by norm_num : 0 < 2)
    exact ⟨![0, w], by simp [h0], by simp [h1], hw⟩
  · obtain ⟨w, hw⟩ := IsAlgClosed.exists_pow_nat_eq (x 0) (by norm_num : 0 < 2)
    have hw0 : w ≠ 0 := fun h => h0 (by rw [← hw, h, zero_pow (by norm_num)])
    refine ⟨![w, x 1 / w], hw, by simp [mul_div_cancel₀ _ hw0], ?_⟩
    change (x 1 / w) ^ 2 = x 2
    rw [div_pow, hw, show x 1 ^ 2 = x 0 * x 2 by linear_combination -hx]
    exact mul_div_cancel_left₀ (x 2) h0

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
    · have hD0 : dehom D ≠ 0 := by
        intro h0; rw [h0] at hD_deg; simp at hD_deg
      have h1 := hdehom_deg F m hF
      rw [hFq, Polynomial.natDegree_mul hD0 hq0, hD_deg] at h1; omega
  let Q : MvPolynomial (Fin 2) ℂ :=
    ∑ i ∈ Finset.range (m - 4 + 1), C (q.coeff i) * X 0 ^ i * X 1 ^ (m - 4 - i)
  have hQ_hom : Q.IsHomogeneous (m - 4) := by
    refine IsWeightedHomogeneous.sum _ _ _ fun i hi => ?_
    have hi' : i ≤ m - 4 := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    have h0 := isHomogeneous_X_pow ℂ (0 : Fin 2) i
    have h1 := isHomogeneous_X_pow ℂ (1 : Fin 2) (m - 4 - i)
    rw [mul_assoc]
    have h := (h0.mul h1).C_mul (q.coeff i)
    rwa [show i + (m - 4 - i) = m - 4 by omega] at h
  refine ⟨Q, hQ_hom, hom_eq_of_eval_one F (D * Q) m hF (by rw [show m = 4 + (m - 4) by omega]; exact hD.mul hQ_hom) fun t => ?_⟩
  have hQ_eval : MvPolynomial.eval ![t, 1] Q = Polynomial.eval t q := by
    simp only [Q, map_sum, map_mul, map_pow, eval_C, eval_X, Matrix.cons_val_zero,
      Matrix.cons_val_one, one_pow, mul_one]
    rw [Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hq_deg)]
  rw [map_mul, hQ_eval, ← hdehom_eval, ← hdehom_eval, hFq, Polynomial.eval_mul]

private theorem primitive4_bezout_hom (l : Fin 4 → MvPolynomial (Fin 2) ℝ) (d : ℕ)
    (hl_prim : Primitive4 l) (hl_hom : ∀ i, (l i).IsHomogeneous d)
    (hl_01 : ∃ i, MvPolynomial.eval ![0, 1] (l i) ≠ 0)
    (hl_10 : ∃ j, MvPolynomial.eval ![1, 0] (l j) ≠ 0) :
    ∃ M : ℕ, ∀ K ≥ M, ∀ p : MvPolynomial (Fin 2) ℝ, p.IsHomogeneous (K + d) →
      ∃ f : Fin 4 → MvPolynomial (Fin 2) ℝ, (∀ i, (f i).IsHomogeneous K) ∧ ∑ i, f i * l i = p := by
  have hpow_side : ∀ (l' : Fin 4 → MvPolynomial (Fin 2) ℝ),
      Primitive4 l' → (∀ i, (l' i).IsHomogeneous d) → (∃ i, MvPolynomial.eval ![0, 1] (l' i) ≠ 0) →
      ∃ (D : ℕ) (A : Fin 4 → MvPolynomial (Fin 2) ℝ),
        (∀ i, (A i).IsHomogeneous D) ∧ ∑ i, A i * l' i = X 0 ^ (D + d) := by
    intro l' hprim hhom h01
    let dehom : MvPolynomial (Fin 2) ℝ →+* Polynomial ℝ :=
      MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X]
    have hdehom_eval (p : MvPolynomial (Fin 2) ℝ) (t : ℝ) :
        Polynomial.eval t (dehom p) = MvPolynomial.eval ![1, t] p := by
      have hcomp : (Polynomial.evalRingHom t).comp dehom = MvPolynomial.eval ![1, t] :=
        MvPolynomial.ringHom_ext (fun r => by simp [dehom]) (fun i => by fin_cases i <;> simp [dehom])
      exact congrArg (fun f => f p) hcomp
    let hom (n : ℕ) (q : Polynomial ℝ) : MvPolynomial (Fin 2) ℝ :=
      ∑ i ∈ Finset.range (n + 1), C (q.coeff i) * X 0 ^ (n - i) * X 1 ^ i
    have hhom_is (n : ℕ) (q : Polynomial ℝ) : (hom n q).IsHomogeneous n := by
      refine IsWeightedHomogeneous.sum _ _ _ fun i hi => ?_
      have hi' : i ≤ n := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
      rw [mul_assoc]
      have h := ((isHomogeneous_X_pow ℝ (0 : Fin 2) (n - i)).mul (isHomogeneous_X_pow ℝ (1 : Fin 2) i)).C_mul (q.coeff i)
      rwa [show (n - i) + i = n by omega] at h
    have hhom_eval (n : ℕ) (q : Polynomial ℝ) (hq : q.natDegree ≤ n) (t : ℝ) :
        MvPolynomial.eval ![1, t] (hom n q) = Polynomial.eval t q := by
      simp only [hom, map_sum, map_mul, map_pow, eval_C, eval_X, Matrix.cons_val_zero,
        Matrix.cons_val_one, one_pow, mul_one]
      rw [Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hq)]
    have hdehom_deg (p : MvPolynomial (Fin 2) ℝ) (n : ℕ) (hp : p.IsHomogeneous n) :
        (dehom p).natDegree ≤ n := by
      refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun k hk => ?_
      have hpeq : dehom p = ∑ m ∈ p.support, Polynomial.C (p.coeff m) * Polynomial.X ^ m 1 := by
        conv_lhs => rw [p.as_sum, map_sum]
        refine Finset.sum_congr rfl fun m _ => ?_
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
        simp [dehom, map_mul, map_pow]
      rw [hpeq]; change (Polynomial.lcoeff ℝ k) _ = _; rw [map_sum]
      refine Finset.sum_eq_zero fun m hm => ?_
      have hw : m 0 + m 1 = n := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hp (mem_support_iff.mp hm)
      change (Polynomial.C (p.coeff m) * Polynomial.X ^ m 1).coeff k = 0
      rw [Polynomial.coeff_C_mul_X_pow, ite_eq_right_iff.mpr (by omega)]
    have hhom_eq_of_1t (p q : MvPolynomial (Fin 2) ℝ) (n : ℕ) (hp : p.IsHomogeneous n)
        (hq : q.IsHomogeneous n) (heq : ∀ t : ℝ, MvPolynomial.eval ![1, t] p = MvPolynomial.eval ![1, t] q) :
        p = q := by
      let sw : MvPolynomial (Fin 2) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ![X 1, X 0]
      have hsw_inv (f : MvPolynomial (Fin 2) ℝ) : sw (sw f) = f := by
        have hcomp : sw.comp sw = RingHom.id _ :=
          MvPolynomial.ringHom_ext (fun r => by simp [sw]) (fun i => by fin_cases i <;> simp [sw])
        exact congrArg (fun g => g f) hcomp
      have hsw_hom (f : MvPolynomial (Fin 2) ℝ) (hf : f.IsHomogeneous n) : (sw f).IsHomogeneous n := by
        rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
        have hw : m 0 + m 1 = n := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hf (mem_support_iff.mp hm)
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
        simp only [sw, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one]
        rw [← hw]
        exact ((isHomogeneous_X_pow ℝ (1 : Fin 2) (m 0)).mul (isHomogeneous_X_pow ℝ (0 : Fin 2) (m 1))).C_mul (f.coeff m)
      have hsw_ev (f : MvPolynomial (Fin 2) ℝ) (t : ℝ) : MvPolynomial.eval ![t, 1] (sw f) = MvPolynomial.eval ![1, t] f := by
        have hcomp : (MvPolynomial.eval ![t, 1]).comp sw = MvPolynomial.eval ![1, t] :=
          MvPolynomial.ringHom_ext (fun r => by simp [sw]) (fun i => by fin_cases i <;> simp [sw])
        exact congrArg (fun g => g f) hcomp
      have := hom_eq_of_eval_one (sw p) (sw q) n (hsw_hom p hp) (hsw_hom q hq) (fun t => by rw [hsw_ev, hsw_ev, heq t])
      rw [← hsw_inv p, ← hsw_inv q, this]
    let g : Fin 4 → Polynomial ℝ := fun i => dehom (l' i)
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
        have h1 : l' i₀ = 0 := hhom_eq_of_1t (l' i₀) 0 d (hhom i₀) (isHomogeneous_zero' ℝ d) fun t => by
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
    let a : Fin 4 → Polynomial ℝ := ![a0, a1, a2, a3]
    have hbez : ∑ i : Fin 4, a i * g i = 1 := by
      rw [Fin.sum_univ_four]
      have h01' : g01 = g 0 * EuclideanDomain.gcdA (g 0) (g 1) + g 1 * EuclideanDomain.gcdB (g 0) (g 1) :=
        EuclideanDomain.gcd_eq_gcd_ab (g 0) (g 1)
      have h23' : g23 = g 2 * EuclideanDomain.gcdA (g 2) (g 3) + g 3 * EuclideanDomain.gcdB (g 2) (g 3) :=
        EuclideanDomain.gcd_eq_gcd_ab (g 2) (g 3)
      have hall' : gAll = g01 * EuclideanDomain.gcdA g01 g23 + g23 * EuclideanDomain.gcdB g01 g23 :=
        EuclideanDomain.gcd_eq_gcd_ab g01 g23
      dsimp [a, a0, a1, a2, a3]
      calc _ = u * (g01 * EuclideanDomain.gcdA g01 g23 + g23 * EuclideanDomain.gcdB g01 g23) := by
              rw [h01', h23']; ring
        _ = u * gAll := by rw [← hall']
        _ = 1 := by rw [mul_comm]; exact hu
    let D := (Finset.univ.sup fun i : Fin 4 => (a i).natDegree)
    refine ⟨D, fun i => hom D (a i), fun i => hhom_is D (a i), ?_⟩
    refine hhom_eq_of_1t _ _ (D + d)
      (IsWeightedHomogeneous.sum _ _ _ fun i _ => (hhom_is D (a i)).mul (hhom i))
      (by simpa using (isHomogeneous_X ℝ (0 : Fin 2)).pow (D + d)) fun t => ?_
    simp only [map_sum, map_mul, map_pow, eval_X, Matrix.cons_val_zero, one_pow]
    have hev (i : Fin 4) : MvPolynomial.eval ![1, t] (hom D (a i)) * MvPolynomial.eval ![1, t] (l' i) =
        Polynomial.eval t (a i * g i) := by
      rw [hhom_eval D (a i) (Finset.le_sup (f := fun j : Fin 4 => (a j).natDegree) (Finset.mem_univ i)),
        ← hdehom_eval, Polynomial.eval_mul]
    simp_rw [hev]
    change ∑ i : Fin 4, Polynomial.evalRingHom t (a i * g i) = 1
    rw [← map_sum, hbez, map_one]
  obtain ⟨D, A, hA_hom, hA_sum⟩ := hpow_side l hl_prim hl_hom hl_01
  let sw : MvPolynomial (Fin 2) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ![X 1, X 0]
  have hsw_inv (f : MvPolynomial (Fin 2) ℝ) : sw (sw f) = f := by
    have hcomp : sw.comp sw = RingHom.id _ :=
      MvPolynomial.ringHom_ext (fun r => by simp [sw]) (fun i => by fin_cases i <;> simp [sw])
    exact congrArg (fun g => g f) hcomp
  have hsw_hom (n : ℕ) (f : MvPolynomial (Fin 2) ℝ) (hf : f.IsHomogeneous n) : (sw f).IsHomogeneous n := by
    rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hf (mem_support_iff.mp hm)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
    simp only [sw, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one]
    rw [← hw]
    exact ((isHomogeneous_X_pow ℝ (1 : Fin 2) (m 0)).mul (isHomogeneous_X_pow ℝ (0 : Fin 2) (m 1))).C_mul (f.coeff m)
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
  let B : Fin 4 → MvPolynomial (Fin 2) ℝ := fun i => sw (B' i)
  have hB_hom (i : Fin 4) : (B i).IsHomogeneous E := hsw_hom E (B' i) (hB'_hom i)
  have hB_sum : ∑ i, B i * l i = X 1 ^ (E + d) := by
    have h := congrArg sw hB'_sum
    rw [map_sum, map_pow] at h
    simp only [map_mul, hsw_inv] at h
    simpa [B, sw] using h
  refine ⟨D + E + d, fun K hK p hp => ?_⟩
  have hmon (m : Fin 2 →₀ ℕ) (hm : m 0 + m 1 = K + d) (c : ℝ) :
      ∃ f : Fin 4 → MvPolynomial (Fin 2) ℝ, (∀ i, (f i).IsHomogeneous K) ∧ ∑ i, f i * l i = monomial m c := by
    have hmeq : monomial m c = C c * X 0 ^ m 0 * X 1 ^ m 1 := by
      rw [monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two, mul_assoc]
    by_cases h0 : D + d ≤ m 0
    · refine ⟨fun i => C c * X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1 * A i, fun i => ?_, ?_⟩
      · dsimp only
        rw [show C c * X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1 * A i =
            C c * ((X 0 ^ (m 0 - (D + d)) * X 1 ^ m 1) * A i) by ring]
        have hdeg : (m 0 - (D + d)) + m 1 + D = K := by omega
        rw [← hdeg]
        exact (((isHomogeneous_X_pow ℝ (0 : Fin 2) _).mul (isHomogeneous_X_pow ℝ (1 : Fin 2) _)).mul (hA_hom i)).C_mul c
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
        have hdeg : m 0 + (m 1 - (E + d)) + E = K := by omega
        rw [← hdeg]
        exact (((isHomogeneous_X_pow ℝ (0 : Fin 2) _).mul (isHomogeneous_X_pow ℝ (1 : Fin 2) _)).mul (hB_hom i)).C_mul c
      · calc ∑ i, C c * X 0 ^ m 0 * X 1 ^ (m 1 - (E + d)) * B i * l i
            = C c * X 0 ^ m 0 * X 1 ^ (m 1 - (E + d)) * ∑ i, B i * l i := by
              rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring
          _ = C c * X 0 ^ m 0 * (X 1 ^ (m 1 - (E + d)) * X 1 ^ (E + d)) := by rw [hB_sum]; ring
          _ = monomial m c := by rw [← pow_add, show m 1 - (E + d) + (E + d) = m 1 by omega, ← hmeq]
  have hmem : ∀ s : Finset (Fin 2 →₀ ℕ), (∀ m ∈ s, m 0 + m 1 = K + d) →
      ∃ f : Fin 4 → MvPolynomial (Fin 2) ℝ, (∀ i, (f i).IsHomogeneous K) ∧
        ∑ i, f i * l i = ∑ m ∈ s, monomial m (p.coeff m) := by
    intro s; induction s using Finset.induction_on with
    | empty => intro _; exact ⟨0, fun _ => isHomogeneous_zero' ℝ K, by simp⟩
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

/-! ### Section 3: Compact UFD Adjugate Factorization & Homogeneous Factor Helpers -/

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
    rw [hsmul]
    exact h.C_mul ((Equiv.Perm.sign π : ℤ) : K)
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

/-! ### Section 4: Plane Parity Obstruction (`plane_odd_cokernel_impossible`) -/

private def sigmaC : MvPolynomial (Fin 2) ℂ →+* MvPolynomial (Fin 2) ℂ :=
  MvPolynomial.eval₂Hom ((C (σ := Fin 2)).comp (starRingEnd ℂ)) ![X 1, -X 0]

private def psi2 : Fin 3 → MvPolynomial (Fin 2) ℂ :=
  ![X 0 ^ 2 - X 1 ^ 2, 2 * X 0 * X 1, C Complex.I * (X 0 ^ 2 + X 1 ^ 2)]

private theorem sigmaC_psi2 (r : Fin 3) : sigmaC (psi2 r) = -psi2 r := by
  fin_cases r <;> simp [sigmaC, psi2] <;> ring

private theorem sigmaC_isHomogeneous {f : MvPolynomial (Fin 2) ℂ} {d : ℕ} (hf : f.IsHomogeneous d) :
    (sigmaC f).IsHomogeneous d := by
  rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
  have hw : m 0 + m 1 = d := by
    simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hf (mem_support_iff.mp hm)
  rw [monomial_eq, map_mul, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
  simp only [sigmaC, eval₂Hom_C, RingHom.comp_apply, map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero,
    Matrix.cons_val_one]
  have hneg1 : (-X 0 : MvPolynomial (Fin 2) ℂ) ^ m 1 = C ((-1 : ℂ) ^ m 1) * X 0 ^ m 1 := by
    rw [show (-X 0 : MvPolynomial (Fin 2) ℂ) = C (-1 : ℂ) * X 0 by simp, mul_pow, map_pow]
  have hring : (C ((starRingEnd ℂ) (f.coeff m)) : MvPolynomial (Fin 2) ℂ) *
        (X 1 ^ m 0 * (C ((-1 : ℂ) ^ m 1) * X 0 ^ m 1)) =
      C ((starRingEnd ℂ) (f.coeff m) * (-1 : ℂ) ^ m 1) * (X 1 ^ m 0 * X 0 ^ m 1) := by
    simp [map_mul]; ring
  rw [hneg1, hring, ← hw]
  exact ((isHomogeneous_X_pow ℂ (1 : Fin 2) (m 0)).mul (isHomogeneous_X_pow ℂ (0 : Fin 2) (m 1))).C_mul _

private theorem sigmaC_invol_hom {f : MvPolynomial (Fin 2) ℂ} {d : ℕ} (hf : f.IsHomogeneous d) :
    sigmaC (sigmaC f) = C ((-1 : ℂ) ^ d) * f := by
  have hcomp : sigmaC.comp sigmaC = MvPolynomial.eval₂Hom C ![-X 0, -X 1] :=
    MvPolynomial.ringHom_ext (fun z => by simp [sigmaC]) (fun i => by fin_cases i <;> simp [sigmaC])
  change (sigmaC.comp sigmaC) f = _
  rw [hcomp, f.as_sum, map_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun m hm => ?_
  have hw : m 0 + m 1 = d := by
    simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using hf (mem_support_iff.mp hm)
  rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
  simp only [map_mul, map_pow, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one]
  have hneg0 : (-X 0 : MvPolynomial (Fin 2) ℂ) ^ m 0 = C ((-1 : ℂ) ^ m 0) * X 0 ^ m 0 := by
    rw [show (-X 0 : MvPolynomial (Fin 2) ℂ) = C (-1 : ℂ) * X 0 by simp, mul_pow, map_pow]
  have hneg1 : (-X 1 : MvPolynomial (Fin 2) ℂ) ^ m 1 = C ((-1 : ℂ) ^ m 1) * X 1 ^ m 1 := by
    rw [show (-X 1 : MvPolynomial (Fin 2) ℂ) = C (-1 : ℂ) * X 1 by simp, mul_pow, map_pow]
  rw [hneg0, hneg1]
  calc (C (f.coeff m) : MvPolynomial (Fin 2) ℂ) * (C ((-1 : ℂ) ^ m 0) * X 0 ^ m 0 * (C ((-1 : ℂ) ^ m 1) * X 1 ^ m 1))
      = C ((-1 : ℂ) ^ m 0 * (-1 : ℂ) ^ m 1) * (C (f.coeff m) * (X 0 ^ m 0 * X 1 ^ m 1)) := by simp [map_mul]; ring
    _ = C ((-1 : ℂ) ^ d) * (C (f.coeff m) * (X 0 ^ m 0 * X 1 ^ m 1)) := by rw [← pow_add, hw]
    _ = C (-1 : ℂ) ^ d * (C (f.coeff m) * (X 0 ^ m 0 * X 1 ^ m 1)) := by rw [map_pow]

private theorem psi2_ker_eq_ideal (f : MvPolynomial (Fin 3) ℂ) :
    eval₂Hom C psi2 f = 0 ↔ (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2 : MvPolynomial (Fin 3) ℂ) ∣ f := by
  let L : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ :=
    eval₂Hom C ![X 2 - X 0, C 2 * X 1, C Complex.I * (X 2 + X 0)]
  let Linv : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ :=
    eval₂Hom C ![C (-(2 : ℂ)⁻¹) * (X 0 + C Complex.I * X 2), C (2 : ℂ)⁻¹ * X 1,
      C (2 : ℂ)⁻¹ * (X 0 - C Complex.I * X 2)]
  have hLinvL : Linv.comp L = RingHom.id _ := MvPolynomial.ringHom_ext (fun z => by simp [L, Linv]) fun i => by
    apply MvPolynomial.funext; intro x
    fin_cases i
    · simp [L, Linv]; ring_nf
    · simp [L, Linv]
    · simp [L, Linv]; ring_nf; simp [Complex.I_sq]
  have hcomp : (eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℂ)).comp L =
      (eval₂Hom C (![X 1, X 0] : Fin 2 → MvPolynomial (Fin 2) ℂ)).comp (eval₂Hom C psi2) :=
    MvPolynomial.ringHom_ext (fun z => by simp [L, psi2]) fun i => by
      apply MvPolynomial.funext; intro x
      fin_cases i
      · simp [L, psi2]
      · simp [L, psi2, map_ofNat]; ring
      · simp [L, psi2]
  have hLQ : L (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2) = C (-4 : ℂ) * (X 0 * X 2 - X 1 ^ 2) := by
    apply MvPolynomial.funext; intro x; simp [L]; ring_nf; simp [Complex.I_sq]; ring
  constructor
  · intro hf0
    have h1 : eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℂ) (L f) = 0 := by
      have := congrArg (fun h => h f) hcomp
      change eval₂Hom C ![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] (L f) = eval₂Hom C ![X 1, X 0] (eval₂Hom C psi2 f) at this
      rw [this, hf0, map_zero]
    obtain ⟨q, hq⟩ := (veronese_ker_eq_ideal (L f)).mp h1
    refine ⟨C (-(4 : ℂ)⁻¹) * Linv q, ?_⟩
    have h2 := congrArg Linv hq
    have hLf : Linv (L f) = f := congrArg (fun h : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 3) ℂ => h f) hLinvL
    have hQ : Linv (X 0 * X 2 - X 1 ^ 2) = C (-(4 : ℂ)⁻¹) * (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2) := by
      apply MvPolynomial.funext; intro x; simp [Linv]; ring_nf; simp [Complex.I_sq]; ring
    rw [hLf, map_mul, hQ] at h2; linear_combination h2
  · rintro ⟨q, rfl⟩
    have hphi : eval₂Hom C psi2 (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2) = 0 := by
      apply MvPolynomial.funext; intro x; simp [psi2]; ring_nf; simp [Complex.I_sq]
    rw [map_mul, hphi, zero_mul]

private theorem det_poly_coeff_one_eq_zero_of_adj_zero
    (A B : Matrix (Fin 4) (Fin 4) ℂ) (hadj : A.adjugate = 0) :
    ((A.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • B.map (Polynomial.C : ℂ →+* Polynomial ℂ)).det).coeff 1 = 0 := by
  let M : Matrix (Fin 4) (Fin 4) (Polynomial ℂ) :=
    A.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • B.map (Polynomial.C : ℂ →+* Polynomial ℂ)
  have hstep : (M.det).coeff 1 = ∑ i : Fin 4, ∑ j : Fin 4, A.adjugate j i * B i j := by
    -- Use multilinearity of det in the 4 rows via Leibniz expansion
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
      have hzcoeff (n : ℤ) (p : Polynomial ℂ) : (n • p).coeff 1 = (n : ℂ) * p.coeff 1 := by
        simp [zsmul_eq_mul]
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

private theorem psi2_isHomogeneous (r : Fin 3) : (psi2 r).IsHomogeneous 2 := by
  fin_cases r
  · change ((X 0 : MvPolynomial (Fin 2) ℂ) ^ 2 - X 1 ^ 2).IsHomogeneous 2
    rw [sub_eq_add_neg, ← neg_one_mul, ← map_one C, ← map_neg C]
    exact ((isHomogeneous_X ℂ 0).pow 2).add (((isHomogeneous_X ℂ 1).pow 2).C_mul (-1))
  · change (2 * (X 0 : MvPolynomial (Fin 2) ℂ) * X 1).IsHomogeneous 2
    rw [← map_ofNat C 2, mul_assoc]
    exact ((isHomogeneous_X ℂ 0).mul (isHomogeneous_X ℂ 1)).C_mul 2
  · change (C Complex.I * ((X 0 : MvPolynomial (Fin 2) ℂ) ^ 2 + X 1 ^ 2)).IsHomogeneous 2
    exact (((isHomogeneous_X ℂ 0).pow 2).add ((isHomogeneous_X ℂ 1).pow 2)).C_mul Complex.I

private theorem real_smul_mvPoly_complex {σ : Type*} (r : ℝ) (f : MvPolynomial σ ℂ) :
    r • f = C (r : ℂ) * f := by
  ext m; simp [coeff_C_mul, Complex.real_smul]

private def H2Subspace (n d₂ : ℕ) : Submodule ℝ (MvPolynomial (Fin 2) ℂ) where
  carrier := { h | h.IsHomogeneous (2 * n + d₂) ∧ C ((-1 : ℂ) ^ n) * sigmaC h = h }
  add_mem' := fun {x y} hx hy => ⟨hx.1.add hy.1, by rw [map_add, mul_add, hx.2, hy.2]⟩
  zero_mem' := ⟨isHomogeneous_zero' ℂ (2 * n + d₂), by simp⟩
  smul_mem' := fun r {x} hx => ⟨by rw [real_smul_mvPoly_complex]; exact hx.1.C_mul (r : ℂ), by
    rw [real_smul_mvPoly_complex, map_mul, show sigmaC (C (r : ℂ)) = C (r : ℂ) by simp [sigmaC], mul_left_comm, hx.2]⟩

private theorem finrank_H2Subspace (n d₂ : ℕ) (hd₂_even : d₂ % 2 = 0) :
    Module.finrank ℝ (H2Subspace n d₂) = 2 * n + d₂ + 1 := by
  let V2 : Submodule ℝ (MvPolynomial (Fin 2) ℂ) :=
    (homogeneousSubmodule (Fin 2) ℂ (2 * n + d₂)).restrictScalars ℝ
  have hV2_fin : Module.finrank ℝ V2 = 2 * (2 * n + d₂ + 1) := by
    have h1 := Module.finrank_mul_finrank ℝ ℂ (homogeneousSubmodule (Fin 2) ℂ (2 * n + d₂))
    rw [Complex.finrank_real_complex, finrank_homSubmodule_fin2 ℂ (2 * n + d₂)] at h1
    exact h1.symm
  have : FiniteDimensional ℝ V2 := Module.finite_of_finrank_pos (by omega)
  let J : V2 →ₗ[ℝ] V2 :=
    { toFun := fun h => ⟨C ((-1 : ℂ) ^ n) * sigmaC h.val, (sigmaC_isHomogeneous h.property).C_mul _⟩
      map_add' := fun x y => Subtype.ext (by simp [map_add, mul_add])
      map_smul' := fun r x => Subtype.ext (by
        change C ((-1 : ℂ) ^ n) * sigmaC (r • x.val) = r • (C ((-1 : ℂ) ^ n) * sigmaC x.val)
        rw [real_smul_mvPoly_complex, real_smul_mvPoly_complex, map_mul,
          show sigmaC (C (r : ℂ)) = C (r : ℂ) by simp [sigmaC]]; ring) }
  have hJ2 (h : V2) : J (J h) = h := Subtype.ext <| by
    change C ((-1 : ℂ) ^ n) * sigmaC (C ((-1 : ℂ) ^ n) * sigmaC h.val) = h.val
    rw [map_mul, show sigmaC (C ((-1 : ℂ) ^ n)) = C ((-1 : ℂ) ^ n) by
      rw [show ((-1 : ℂ) ^ n) = (((-1 : ℝ) ^ n : ℝ) : ℂ) by push_cast; rfl]; simp [sigmaC],
      sigmaC_invol_hom h.property, ← mul_assoc, ← map_mul, ← pow_add, ← mul_assoc, ← map_mul, ← pow_add]
    have hev : Even (n + n + (2 * n + d₂)) := Nat.even_iff.mpr (by omega)
    rw [hev.neg_one_pow, map_one, one_mul]
  let Kp : Submodule ℝ V2 := LinearMap.ker (J - 1)
  let Km : Submodule ℝ V2 := LinearMap.ker (J + 1)
  have hinf : Kp ⊓ Km = ⊥ := by
    rw [eq_bot_iff]; intro h ⟨hp, hm⟩
    have h1 : J h = h := sub_eq_zero.mp hp
    have h2 : J h = -h := eq_neg_of_add_eq_zero_left hm
    have h3 : (2 : ℝ) • h = 0 := by
      rw [two_smul]
      calc h + h = h + (-h) := by congr 1; exact h1.symm.trans h2
        _ = 0 := add_neg_cancel _
    exact (smul_eq_zero.mp h3).resolve_left two_ne_zero
  have hsup : Kp ⊔ Km = ⊤ := by
    rw [eq_top_iff]; intro h _
    have h1 : (2 : ℝ)⁻¹ • (h + J h) ∈ Kp := by
      change J ((2 : ℝ)⁻¹ • (h + J h)) - (2 : ℝ)⁻¹ • (h + J h) = 0
      rw [map_smul, map_add, hJ2, add_comm, sub_self]
    have h2 : (2 : ℝ)⁻¹ • (h - J h) ∈ Km := by
      change J ((2 : ℝ)⁻¹ • (h - J h)) + (2 : ℝ)⁻¹ • (h - J h) = 0
      rw [map_smul, map_sub, hJ2, ← smul_add]; simp
    have hsum : h = (2 : ℝ)⁻¹ • (h + J h) + (2 : ℝ)⁻¹ • (h - J h) := by
      rw [← smul_add, show h + J h + (h - J h) = (2 : ℝ) • h by rw [two_smul]; abel, smul_smul]; norm_num
    rw [hsum]; exact Submodule.add_mem_sup h1 h2
  let mulI : Kp ≃ₗ[ℝ] Km :=
    { toFun := fun h => ⟨⟨C Complex.I * h.val.val, h.val.property.C_mul _⟩, by
        have hh : J h.val = h.val := sub_eq_zero.mp h.property
        change J ⟨C Complex.I * h.val.val, _⟩ + ⟨C Complex.I * h.val.val, _⟩ = 0
        apply Subtype.ext
        change C ((-1 : ℂ) ^ n) * sigmaC (C Complex.I * h.val.val) + C Complex.I * h.val.val = 0
        rw [map_mul, show sigmaC (C Complex.I) = -C Complex.I by simp [sigmaC]]
        have hh' : C ((-1 : ℂ) ^ n) * sigmaC h.val.val = h.val.val := congrArg Subtype.val hh
        linear_combination C Complex.I * (-hh')⟩
      invFun := fun h => ⟨⟨C (-Complex.I) * h.val.val, h.val.property.C_mul _⟩, by
        have hh : J h.val = -h.val := eq_neg_of_add_eq_zero_left h.property
        change J ⟨C (-Complex.I) * h.val.val, _⟩ - ⟨C (-Complex.I) * h.val.val, _⟩ = 0
        apply Subtype.ext
        change C ((-1 : ℂ) ^ n) * sigmaC (C (-Complex.I) * h.val.val) - C (-Complex.I) * h.val.val = 0
        rw [map_mul, show sigmaC (C (-Complex.I)) = C Complex.I by simp [sigmaC]]
        have hh' : C ((-1 : ℂ) ^ n) * sigmaC h.val.val = -h.val.val := congrArg Subtype.val hh
        rw [map_neg]; linear_combination C Complex.I * hh'⟩
      map_add' := fun _ _ => Subtype.ext (Subtype.ext (by simp [mul_add]))
      map_smul' := fun r x => Subtype.ext (Subtype.ext (by
        change C Complex.I * (r • x.val.val) = r • (C Complex.I * x.val.val)
        rw [real_smul_mvPoly_complex, real_smul_mvPoly_complex]; ring))
      left_inv := fun x => Subtype.ext (Subtype.ext (by
        change C (-Complex.I) * (C Complex.I * x.val.val) = x.val.val
        rw [← mul_assoc, ← map_mul]; simp))
      right_inv := fun x => Subtype.ext (Subtype.ext (by
        change C Complex.I * (C (-Complex.I) * x.val.val) = x.val.val
        rw [← mul_assoc, ← map_mul]; simp)) }
  let eH2 : H2Subspace n d₂ ≃ₗ[ℝ] Kp :=
    { toFun := fun h => ⟨⟨h.val, h.property.1⟩, Subtype.ext (by
        change C ((-1 : ℂ) ^ n) * sigmaC h.val - h.val = 0; rw [h.property.2, sub_self])⟩
      invFun := fun h => ⟨h.val.val, h.val.property, sub_eq_zero.mp (congrArg Subtype.val h.property)⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq Kp Km
  rw [hsup, hinf, finrank_top, finrank_bot, add_zero, hV2_fin, ← mulI.finrank_eq] at hdim
  rw [eH2.finrank_eq]; omega

private theorem extract_complex_conic_cokernel
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (a b c : ℝ) (ha : 0 < a) (hc : 0 < c)
    (hdet_C : (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)).det =
      (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2) * (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2)) :
    ∃ (c₂' : MvPolynomial (Fin 2) ℂ) (k₂ l₂ : Fin 4 → MvPolynomial (Fin 2) ℂ) (d₂ : ℕ),
      d₂ % 2 = 0 ∧
      (∀ j, sigmaC (l₂ j) = l₂ j) ∧
      (∀ j, (l₂ j).IsHomogeneous d₂) ∧
      (∀ i j, (∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)).adjugate i j =
        c₂' * k₂ i * l₂ j) ∧
      l₂ ᵥ* (∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)) = 0 := by
  let _ : GCDMonoid (MvPolynomial (Fin 2) ℂ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 2) ℂ)
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let q_C : MvPolynomial (Fin 3) ℂ := C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2
  let φ_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2
  let π₂_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psi2
  let A₂ : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 2) ℂ) := π₂_C.mapMatrix A_C
  have hA₂_eq : A₂ = ∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
    ext i j; simp [A₂, π₂_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
  have hA₂_det : A₂.det = 0 := by
    rw [← RingHom.map_det, hdet_C, map_mul]
    have hφ0 : π₂_C φ_C = 0 := (psi2_ker_eq_ideal φ_C).mpr dvd_rfl
    rw [hφ0, mul_zero]
  have hA₂_adj_ne : A₂.adjugate ≠ 0 := by
    intro hadj0
    let p : Fin 3 → ℂ := ![1, 0, Complex.I]
    let e0 : Fin 3 → ℂ := ![1, 0, 0]
    let Mp : Matrix (Fin 4) (Fin 4) ℂ := ∑ r : Fin 3, p r • (M r).map Complex.ofRealHom
    let Me : Matrix (Fin 4) (Fin 4) ℂ := ∑ r : Fin 3, e0 r • (M r).map Complex.ofRealHom
    have hMp_adj : Mp.adjugate = 0 := by
      have hev := congrArg (MvPolynomial.eval (![1, 0] : Fin 2 → ℂ)).mapMatrix hadj0
      rw [RingHom.map_adjugate, map_zero] at hev
      have hmat : (MvPolynomial.eval (![1, 0] : Fin 2 → ℂ)).mapMatrix A₂ = Mp := by
        ext i j; simp [hA₂_eq, Mp, p, psi2, RingHom.mapMatrix_apply, Fin.sum_univ_three]
      rwa [hmat] at hev
    have hpoly : (Mp.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • Me.map (Polynomial.C : ℂ →+* Polynomial ℂ)).det =
        (Polynomial.C (a : ℂ) * (1 + Polynomial.X) ^ 2 - Polynomial.C (c : ℂ) * (-1)) *
        ((1 + Polynomial.X) ^ 2 - 1) := by
      let evT : MvPolynomial (Fin 3) ℂ →+* Polynomial ℂ :=
        eval₂Hom (Polynomial.C : ℂ →+* Polynomial ℂ) ![1 + (Polynomial.X : Polynomial ℂ), 0, Polynomial.C Complex.I]
      have hmat : evT.mapMatrix A_C = Mp.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • Me.map (Polynomial.C : ℂ →+* Polynomial ℂ) := by
        apply Matrix.ext; intro i j
        simp only [evT, A_C, Mp, Me, p, e0, RingHom.mapMatrix_apply, Matrix.map_apply,
          Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_three,
          map_add, map_mul, eval₂Hom_X', eval₂Hom_C, RingHom.comp_apply, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, zero_mul,
          add_zero, map_one]
        ring
      have h := congrArg evT hdet_C
      rw [RingHom.map_det, hmat] at h; rw [h]
      simp only [map_mul, map_add, map_sub, map_pow]
      simp only [evT, eval₂Hom_C, eval₂Hom_X', Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, zero_pow (by norm_num : (2 : ℕ) ≠ 0),
        mul_zero, add_zero, ← map_pow, Complex.I_sq, map_neg, map_one]
      ring
    have hc1 := det_poly_coeff_one_eq_zero_of_adj_zero Mp Me hMp_adj
    rw [hpoly] at hc1
    have hval : ((Polynomial.C (a : ℂ) * (1 + Polynomial.X) ^ 2 - Polynomial.C (c : ℂ) * (-1)) *
        ((1 + Polynomial.X) ^ 2 - 1)).coeff 1 = 2 * ((a : ℂ) + (c : ℂ)) := by
      have hexp : (Polynomial.C (a : ℂ) * (1 + Polynomial.X) ^ 2 - Polynomial.C (c : ℂ) * (-1)) *
          ((1 + Polynomial.X) ^ 2 - 1) =
          Polynomial.C (2 * ((a : ℂ) + (c : ℂ))) * Polynomial.X +
          Polynomial.C (5 * (a : ℂ) + (c : ℂ)) * Polynomial.X ^ 2 +
          Polynomial.C (4 * (a : ℂ)) * Polynomial.X ^ 3 +
          Polynomial.C (a : ℂ) * Polynomial.X ^ 4 := by
        simp only [map_add, map_mul, map_ofNat]; ring
      rw [hexp]; simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul_X, Polynomial.coeff_C_mul_X_pow]
      norm_num
    rw [hval] at hc1
    have hre := congrArg Complex.re hc1; simp at hre; linarith
  obtain ⟨c₂, k₂, l₂_raw, hc₂0, hk₂_prim, hl₂_prim_raw, hfac₂_raw, hl₂A_raw⟩ :=
    factor_rankOne_adjugate_ufd' A₂ hA₂_det hA₂_adj_ne
  have hA₂_hom (i j : Fin 4) : (A₂ i j).IsHomogeneous 2 := by
    rw [hA₂_eq]; simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    refine IsWeightedHomogeneous.sum _ _ _ fun r _ => ?_
    rw [mul_comm]; exact (psi2_isHomogeneous r).C_mul _
  obtain ⟨i₂, hi₂⟩ : ∃ i, k₂ i ≠ 0 := by
    by_contra h; push Not at h; exact not_isUnit_zero (hk₂_prim 0 fun i => by simp [h i])
  obtain ⟨j₂, hj₂⟩ : ∃ j, l₂_raw j ≠ 0 := by
    by_contra h; push Not at h; exact not_isUnit_zero (hl₂_prim_raw 0 fun j => by simp [h j])
  obtain ⟨e₂, ab₂, _, hc₂_hom, hkl₂⟩ := isHomogeneous_of_mul' hc₂0 (mul_ne_zero hi₂ hj₂)
    (by simpa [mul_assoc, hfac₂_raw i₂ j₂] using isHomogeneous_adjugate' 2 A₂ hA₂_hom i₂ j₂)
  obtain ⟨dk₂, d₂, _, hk₂_hom0, hl₂_hom0⟩ := isHomogeneous_of_mul' hi₂ hj₂ hkl₂
  have hl₂_hom_raw (j : Fin 4) : (l₂_raw j).IsHomogeneous d₂ := by
    by_cases hj : l₂_raw j = 0
    · rw [hj]; exact isHomogeneous_zero' ℂ d₂
    · obtain ⟨ea, dj, _, hea, hdj⟩ := isHomogeneous_of_mul' (mul_ne_zero hc₂0 hi₂) hj
        (by simpa [mul_assoc, hfac₂_raw i₂ j] using isHomogeneous_adjugate' 2 A₂ hA₂_hom i₂ j)
      have := isHomogeneous_unique' (mul_ne_zero hc₂0 hi₂) hea (hc₂_hom.mul hk₂_hom0)
      rwa [show d₂ = dj by omega]
  have hsig_A₂ : sigmaC.mapMatrix A₂ = -A₂ := by
    apply Matrix.ext; intro i j; rw [hA₂_eq]
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply, Matrix.smul_apply,
      Matrix.neg_apply, smul_eq_mul, map_sum, map_mul, sigmaC_psi2, neg_mul, Finset.sum_neg_distrib]
    rw [neg_inj]; refine Finset.sum_congr rfl fun r _ => by simp [sigmaC]
  have hsig_adj (i j : Fin 4) : sigmaC (A₂.adjugate i j) = -A₂.adjugate i j := by
    have h := congrArg Matrix.adjugate hsig_A₂
    rw [← RingHom.map_adjugate, show (-A₂).adjugate = -A₂.adjugate by
      rw [show -A₂ = (-1 : MvPolynomial (Fin 2) ℂ) • A₂ by simp, Matrix.adjugate_smul]
      simp [show (-1 : MvPolynomial (Fin 2) ℂ) ^ 3 = -1 by norm_num]] at h
    exact congrFun (congrFun h i) j
  have hsig_prop : ∃ α : ℂ, α ≠ 0 ∧ ∀ j, sigmaC (l₂_raw j) = C α * l₂_raw j := by
    have hsig_prim : Primitive4 (fun j => sigmaC (l₂_raw j)) := fun p hp => by
      let negHom : MvPolynomial (Fin 2) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C ![-X 0, -X 1]
      have h2 (f : MvPolynomial (Fin 2) ℂ) : sigmaC (sigmaC f) = negHom f := by
        have hcomp : sigmaC.comp sigmaC = negHom :=
          MvPolynomial.ringHom_ext (fun z => by simp [sigmaC, negHom]) (fun i => by fin_cases i <;> simp [sigmaC, negHom])
        exact congrArg (fun g => g f) hcomp
      have hneg_inv (f : MvPolynomial (Fin 2) ℂ) : negHom (negHom f) = f := by
        have hcomp : negHom.comp negHom = RingHom.id _ :=
          MvPolynomial.ringHom_ext (fun z => by simp [negHom]) (fun i => by fin_cases i <;> simp [negHom])
        exact congrArg (fun g => g f) hcomp
      have h1 : IsUnit (sigmaC p) := hl₂_prim_raw (sigmaC p) fun j => by
        obtain ⟨q, hq⟩ := hp j
        have hq' := congrArg sigmaC hq; rw [map_mul, sigmaC_invol_hom (hl₂_hom_raw j)] at hq'
        refine ⟨C ((-1 : ℂ) ^ d₂)⁻¹ * sigmaC q, ?_⟩
        calc l₂_raw j = C ((-1 : ℂ) ^ d₂)⁻¹ * (C ((-1 : ℂ) ^ d₂) * l₂_raw j) := by
              rw [← mul_assoc, ← map_mul, inv_mul_cancel₀ (pow_ne_zero _ (by norm_num)), map_one, one_mul]
          _ = C ((-1 : ℂ) ^ d₂)⁻¹ * (sigmaC p * sigmaC q) := by rw [← hq']
          _ = sigmaC p * (C ((-1 : ℂ) ^ d₂)⁻¹ * sigmaC q) := by ring
      obtain ⟨u, hu⟩ := h1.exists_right_inv
      have h2' := congrArg sigmaC hu; rw [map_mul, map_one, h2 p] at h2'
      have h3 := congrArg negHom h2'
      rw [map_mul, map_one, hneg_inv p] at h3
      exact isUnit_iff_exists_inv.mpr ⟨_, h3⟩
    set s := c₂ * k₂ i₂
    have hs0 : s ≠ 0 := mul_ne_zero hc₂0 hi₂
    have heq (j : Fin 4) : s * l₂_raw j = (-sigmaC s) * sigmaC (l₂_raw j) := by
      have h := hsig_adj i₂ j; rw [hfac₂_raw i₂ j, map_mul, map_mul] at h
      simp only [s, map_mul]; linear_combination -h.symm
    obtain ⟨u1, hu1⟩ := hl₂_prim_raw (gcd4' l₂_raw) (gcd4'_dvd l₂_raw)
    obtain ⟨u2, hu2⟩ := hsig_prim (gcd4' (fun j => sigmaC (l₂_raw j))) (gcd4'_dvd _)
    have hge : gcd4' (fun j => s * l₂_raw j) = gcd4' (fun j => (-sigmaC s) * sigmaC (l₂_raw j)) := by
      congr 1; funext j; exact heq j
    have ha1 : Associated s (s * gcd4' l₂_raw) := ⟨u1, by rw [← hu1]⟩
    have ha2 : Associated (s * gcd4' l₂_raw) (gcd4' (fun j => s * l₂_raw j)) := (gcd4'_mul_left s l₂_raw).symm
    have ha3 : Associated (gcd4' (fun j => (-sigmaC s) * sigmaC (l₂_raw j))) (-sigmaC s * gcd4' (fun j => sigmaC (l₂_raw j))) :=
      gcd4'_mul_left (-sigmaC s) _
    have ha4 : Associated (-sigmaC s * gcd4' (fun j => sigmaC (l₂_raw j))) (-sigmaC s) :=
      ⟨u2⁻¹, by rw [← hu2, mul_assoc, Units.mul_inv, mul_one]⟩
    have hass : Associated s (-sigmaC s) := ha1.trans (ha2.trans (hge ▸ ha3.trans ha4))
    obtain ⟨u, hu⟩ := hass; obtain ⟨α, hα0, hαC⟩ := isUnit_mvPoly_eq_C u.isUnit
    have hcs0 : -sigmaC s ≠ 0 := by rw [← hu]; exact mul_ne_zero hs0 u.ne_zero
    refine ⟨α⁻¹, inv_ne_zero hα0, fun j => ?_⟩
    apply mul_left_cancel₀ hcs0; have h := heq j
    calc (-sigmaC s) * sigmaC (l₂_raw j) = s * l₂_raw j := h.symm
      _ = s * (C α * (C α⁻¹ * l₂_raw j)) := by
            rw [← mul_assoc (C α), ← map_mul, mul_inv_cancel₀ hα0, map_one, one_mul]
      _ = (s * C α) * (C α⁻¹ * l₂_raw j) := by ring
      _ = (-sigmaC s) * (C α⁻¹ * l₂_raw j) := by rw [← hαC, hu]
  obtain ⟨α, hα0, hαl⟩ := hsig_prop
  have hα_norm : (starRingEnd ℂ) α * α = (-1 : ℂ) ^ d₂ := by
    have h1 := congrArg sigmaC (hαl j₂)
    rw [sigmaC_invol_hom (hl₂_hom_raw j₂), map_mul, show sigmaC (C α) = C ((starRingEnd ℂ) α) by simp [sigmaC],
      hαl j₂, ← mul_assoc, ← map_mul] at h1
    have h2 : (C ((-1 : ℂ) ^ d₂) - C ((starRingEnd ℂ) α * α)) * l₂_raw j₂ = 0 := by linear_combination h1
    have h3 : C ((-1 : ℂ) ^ d₂) = C ((starRingEnd ℂ) α * α) := sub_eq_zero.mp ((mul_eq_zero.mp h2).resolve_right hj₂)
    exact (C_injective _ _ h3).symm
  have hd₂_even : d₂ % 2 = 0 := by
    have hre := congrArg Complex.re hα_norm
    have hlhs : ((starRingEnd ℂ) α * α).re = α.re ^ 2 + α.im ^ 2 := by simp; ring
    have hrhs : ((-1 : ℂ) ^ d₂).re = (-1 : ℝ) ^ d₂ := by
      have : ((-1 : ℂ) ^ d₂) = (((-1 : ℝ) ^ d₂ : ℝ) : ℂ) := by push_cast; rfl
      rw [this, Complex.ofReal_re]
    rw [hlhs, hrhs] at hre
    have hpos : 0 < (-1 : ℝ) ^ d₂ := by
      rw [← hre]; by_contra hle; push Not at hle
      have h1 : α.re = 0 := by nlinarith [sq_nonneg α.re, sq_nonneg α.im]
      have h2 : α.im = 0 := by nlinarith [sq_nonneg α.re, sq_nonneg α.im]
      exact hα0 (Complex.ext h1 h2)
    by_contra hodd; have hodd' : d₂ % 2 = 1 := by omega
    rw [Nat.odd_iff.mpr hodd' |>.neg_one_pow] at hpos; linarith
  have hα_abs : (starRingEnd ℂ) α * α = 1 := by
    rw [hα_norm, Nat.even_iff.mpr hd₂_even |>.neg_one_pow]
  let γ : ℂ := if α = -1 then Complex.I else 1 + α
  have hγ0 : γ ≠ 0 := by
    dsimp [γ]; split_ifs with h
    · exact Complex.I_ne_zero
    · intro h0; exact h (by linear_combination h0)
  have hγ_rel : (starRingEnd ℂ) γ * α = γ := by
    dsimp [γ]; split_ifs with h
    · rw [h]; simp
    · rw [map_add, map_one, add_mul, one_mul, hα_abs, add_comm]
  let l₂ : Fin 4 → MvPolynomial (Fin 2) ℂ := fun j => C γ * l₂_raw j
  let c₂' : MvPolynomial (Fin 2) ℂ := C γ⁻¹ * c₂
  refine ⟨c₂', k₂, l₂, d₂, hd₂_even, fun j => ?_, fun j => (hl₂_hom_raw j).C_mul γ, fun i j => ?_, ?_⟩
  · dsimp only [l₂]
    rw [map_mul, show sigmaC (C γ) = C ((starRingEnd ℂ) γ) by simp [sigmaC], hαl j, ← mul_assoc, ← map_mul, hγ_rel]
  · rw [← hA₂_eq, hfac₂_raw i j]; dsimp [c₂', l₂]
    calc c₂ * k₂ i * l₂_raw j = (C γ⁻¹ * C γ) * (c₂ * k₂ i * l₂_raw j) := by
          rw [← map_mul, inv_mul_cancel₀ hγ0, map_one, one_mul]
      _ = _ := by ring
  · rw [← hA₂_eq]; funext m; have hm := congrArg (C γ * ·) (congrFun hl₂A_raw m)
    simpa [l₂, Matrix.vecMul, dotProduct, Finset.mul_sum, mul_assoc] using hm

private theorem plane_line_div_step
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ)
    (hψ₁_pts : ∀ x : Fin 3 → ℂ,
      (a : ℂ) * x 0 ^ 2 + (b : ℂ) * x 1 ^ 2 - (c : ℂ) * x 2 ^ 2 = 0 →
      ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (ψ₁ r) = x r)
    (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ)
    (hadj₁ : ∀ i j, (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j)
    (c₂' : MvPolynomial (Fin 2) ℂ) (k₂ l₂ : Fin 4 → MvPolynomial (Fin 2) ℂ)
    (hfac₂ : ∀ i j, (∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)).adjugate i j =
      c₂' * k₂ i * l₂ j)
    (hdet_C : (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)).det =
      (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2) * (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2))
    (n : ℕ) (v : Fin 4 → MvPolynomial (Fin 3) ℝ) (hv_hom : ∀ j, (v j).IsHomogeneous (n + 1))
    (w1 : MvPolynomial (Fin 2) ℝ) (w2 : MvPolynomial (Fin 2) ℂ)
    (hv1 : ∑ j : Fin 4, eval₂Hom C ψ₁ (v j) * l₁ j = eval₂Hom C ψ₁ (X (if a = b then (0 : Fin 3) else 2)) * w1)
    (hv2 : ∑ j : Fin 4, eval₂Hom C psi2 ((v j).map Complex.ofRealHom) * l₂ j =
      eval₂Hom C psi2 ((X (if a = b then (0 : Fin 3) else 2) : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w2) :
    ∃ (uR v' : Fin 4 → MvPolynomial (Fin 3) ℝ),
      (∀ j, (uR j).IsHomogeneous n) ∧ (∀ j, (v' j).IsHomogeneous n) ∧
      ∀ j, v j - ((∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))) *ᵥ uR) j =
        X (if a = b then (0 : Fin 3) else 2) * v' j := by
  let idx0 : Fin 3 := if a = b then 0 else 2
  let A_R : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let q_C : MvPolynomial (Fin 3) ℂ := C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2
  let φ_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2
  let π₁_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ψ₁
  let π₁_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom)
  let π₂_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psi2
  let res2 : Fin 3 → MvPolynomial (Fin 2) ℂ :=
    if a = b then ![0, X 0, X 1] else ![X 0, X 1, 0]
  let lift3 : Fin 2 → MvPolynomial (Fin 3) ℝ :=
    if a = b then ![X 1, X 2] else ![X 0, X 1]
  let resHom : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C res2
  let A_L : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 2) ℂ) := resHom.mapMatrix A_C
  let v_L : Fin 4 → MvPolynomial (Fin 2) ℂ := fun j => resHom ((v j).map Complex.ofRealHom)
  have hAL_van_C1 (t : ℂ) (x : Fin 3 → ℂ) (hx : ∀ r, MvPolynomial.eval ![t, 1] (res2 r) = x r)
      (hx0 : x idx0 = 0) (hxq : (a : ℂ) * x 0 ^ 2 + (b : ℂ) * x 1 ^ 2 - (c : ℂ) * x 2 ^ 2 = 0) (i : Fin 4) :
      MvPolynomial.eval ![t, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
    obtain ⟨z, hz⟩ := hψ₁_pts x hxq
    have h1 : MvPolynomial.eval ![t, 1] ((A_L.adjugate *ᵥ v_L) i) =
        MvPolynomial.eval x ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) := by
      have hcomp : (MvPolynomial.eval ![t, 1]).comp resHom = MvPolynomial.eval x :=
        MvPolynomial.ringHom_ext (fun w => by simp [resHom]) (fun r => by simp [resHom, hx r])
      have hmat : A_L.adjugate *ᵥ v_L = fun k => resHom ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) k) := by
        funext k; simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, A_L, v_L]
        refine Finset.sum_congr rfl fun j _ => ?_
        congr 1; exact (congrFun (congrFun (RingHom.map_adjugate resHom A_C) k) j).symm
      rw [hmat]
      exact congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp
    rw [h1]
    have hcomp2 : (MvPolynomial.eval z).comp π₁_C = MvPolynomial.eval x :=
      MvPolynomial.ringHom_ext (fun w => by simp [π₁_C]) fun r => by
        simp only [RingHom.comp_apply, π₁_C, eval₂Hom_X', eval_X]
        rw [MvPolynomial.eval_map]; exact hz r
    rw [← congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp2]
    have hmap1 : π₁_C.mapMatrix A_C = (MvPolynomial.map Complex.ofRealHom).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) := by
      apply Matrix.ext; intro r s; simp [π₁_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply, map_sum, map_mul]
    have hπ₁_c (j : Fin 4) : π₁_C ((v j).map Complex.ofRealHom) = (π₁_R (v j)).map Complex.ofRealHom := by
      have hc' : π₁_C.comp (MvPolynomial.map Complex.ofRealHom) = (MvPolynomial.map Complex.ofRealHom).comp π₁_R :=
        MvPolynomial.ringHom_ext (fun r => by simp [π₁_C, π₁_R]) (fun r => by simp [π₁_C, π₁_R])
      exact congrArg (fun g => g (v j)) hc'
    have hexp : π₁_C ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) =
        (c₁ * k₁ i * π₁_R (X idx0) * w1).map Complex.ofRealHom := by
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
        _ = c₁ * k₁ i * (π₁_R (X idx0) * w1) := by rw [hv1]
        _ = _ := by ring
    change MvPolynomial.eval z (π₁_C ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) = 0
    rw [hexp, map_mul, map_mul, map_mul, map_mul, map_mul, map_mul]
    have hx0' : MvPolynomial.eval z ((π₁_R (X idx0)).map Complex.ofRealHom) = x idx0 := by
      simp only [π₁_R, eval₂Hom_X']; rw [MvPolynomial.eval_map]; exact hz idx0
    rw [hx0', hx0]; simp
  have hAL_van_C2 (t : ℂ) (x : Fin 3 → ℂ) (z : Fin 2 → ℂ) (lam : ℂ) (hlam : lam ≠ 0)
      (hx : ∀ r, MvPolynomial.eval ![t, 1] (res2 r) = x r)
      (hz : ∀ r, MvPolynomial.eval z (psi2 r) = lam * x r) (hx0 : x idx0 = 0) (i : Fin 4) :
      MvPolynomial.eval ![t, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
    have hcomp : (MvPolynomial.eval ![t, 1]).comp resHom = MvPolynomial.eval x :=
      MvPolynomial.ringHom_ext (fun w => by simp [resHom]) (fun r => by simp [resHom, hx r])
    have hmat : A_L.adjugate *ᵥ v_L = fun k => resHom ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) k) := by
      funext k; simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, A_L, v_L]
      refine Finset.sum_congr rfl fun j _ => ?_
      congr 1; exact (congrFun (congrFun (RingHom.map_adjugate resHom A_C) k) j).symm
    rw [hmat]; dsimp only
    rw [show MvPolynomial.eval ![t, 1] (resHom ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) =
        MvPolynomial.eval x ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) from
      congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp]
    have hcomp2 : (MvPolynomial.eval z).comp π₂_C = MvPolynomial.eval (fun r => lam * x r) :=
      MvPolynomial.ringHom_ext (fun w => by simp [π₂_C]) (fun r => by simp [π₂_C, hz r])
    have hA₂_eq : π₂_C.mapMatrix A_C = ∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
      apply Matrix.ext; intro r s; simp [π₂_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
    have hexp : π₂_C ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) =
        c₂' * k₂ i * (π₂_C ((X idx0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w2) := by
      simp only [Matrix.mulVec, dotProduct, map_sum, map_mul]
      have hadj_c (j : Fin 4) : π₂_C (A_C.adjugate i j) = c₂' * k₂ i * l₂ j := by
        have := congrFun (congrFun (RingHom.map_adjugate π₂_C A_C) i) j
        rw [hA₂_eq] at this; exact this.trans (hfac₂ i j)
      simp_rw [hadj_c]
      calc _ = c₂' * k₂ i * ∑ j : Fin 4, π₂_C ((v j).map Complex.ofRealHom) * l₂ j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = _ := by rw [hv2]
    have hev_z : MvPolynomial.eval (fun r => lam * x r) ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) = 0 := by
      rw [← congrArg (fun g : MvPolynomial (Fin 3) ℂ →+* ℂ => g ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) hcomp2]
      change MvPolynomial.eval z (π₂_C ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i)) = 0
      rw [hexp, map_mul, map_mul, map_mul]
      have hx0' : MvPolynomial.eval z (π₂_C ((X idx0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom)) = 0 := by
        simp [π₂_C, hz idx0, hx0]
      rw [hx0', zero_mul, mul_zero]
    have hhom_av : ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i).IsHomogeneous (n + 4) := by
      have hA_C_hom (r s : Fin 4) : (A_C r s).IsHomogeneous 1 := by
        simp only [A_C, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
        refine IsWeightedHomogeneous.sum _ _ _ fun u _ => ?_
        rw [mul_comm]; exact (isHomogeneous_X ℂ u).C_mul _
      simp only [Matrix.mulVec, dotProduct]
      refine IsWeightedHomogeneous.sum _ _ _ fun j _ => ?_
      have h3 : (A_C.adjugate i j).IsHomogeneous 3 := by simpa using isHomogeneous_adjugate' 1 A_C hA_C_hom i j
      have hvC : ((v j).map Complex.ofRealHom).IsHomogeneous (n + 1) := fun d hd => by
        rw [coeff_map] at hd; exact hv_hom j (fun h0 => hd (by simp [h0]))
      have hm := h3.mul hvC
      rwa [show 3 + (n + 1) = n + 4 by omega] at hm
    have hsc : MvPolynomial.eval (fun r => lam * x r) ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) =
        lam ^ (n + 4) * MvPolynomial.eval x ((A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i) := by
      set F := (A_C.adjugate *ᵥ fun j => (v j).map Complex.ofRealHom) i
      conv_lhs => rw [F.as_sum, map_sum]
      conv_rhs => rw [F.as_sum, map_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun d hd => ?_
      have hw : d 0 + d 1 + d 2 = n + 4 := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hhom_av (mem_support_iff.mp hd)
      simp only [eval_monomial]
      rw [Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
        Fin.prod_univ_three, Fin.prod_univ_three]
      simp only [mul_pow]; rw [← hw, pow_add, pow_add]; ring
    rw [hsc] at hev_z
    exact (mul_eq_zero.mp hev_z).resolve_left (pow_ne_zero _ hlam)
  have hres1 (u : Fin 3) : (res2 u).IsHomogeneous 1 := by
    dsimp [res2]; split_ifs <;> fin_cases u <;>
      first | exact isHomogeneous_zero' ℂ 1 | exact isHomogeneous_X ℂ _
  have hAL_hom (r s : Fin 4) : (A_L r s).IsHomogeneous 1 := by
    simp only [A_L, A_C, resHom, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply,
      Matrix.smul_apply, smul_eq_mul, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, RingHom.comp_apply]
    refine IsWeightedHomogeneous.sum _ _ _ fun u _ => ?_
    rw [mul_comm]; exact (hres1 u).C_mul _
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
      simp only [q_C, resHom, map_sub, map_add, map_mul, map_pow, eval₂Hom_C, eval₂Hom_X']
      rw [sub_eq_add_neg, ← neg_mul, ← map_neg C]
      exact ((((hres1 0).pow 2).C_mul _).add (((hres1 1).pow 2).C_mul _)).add (((hres1 2).pow 2).C_mul _)
    have hφ : (resHom φ_C).IsHomogeneous 2 := by
      simp only [φ_C, resHom, map_add, map_pow, eval₂Hom_X']
      exact (((hres1 0).pow 2).add ((hres1 1).pow 2)).add ((hres1 2).pow 2)
    exact hq.mul hφ
  have hAL_div (i : Fin 4) : ∃ u : MvPolynomial (Fin 2) ℂ, u.IsHomogeneous n ∧
      (A_L.adjugate *ᵥ v_L) i = A_L.det * u := by
    have hFi_hom : ((A_L.adjugate *ᵥ v_L) i).IsHomogeneous (n + 4) := by
      simp only [Matrix.mulVec, dotProduct]
      refine IsWeightedHomogeneous.sum _ _ _ fun j _ => ?_
      have h3 : (A_L.adjugate i j).IsHomogeneous 3 := by simpa using isHomogeneous_adjugate' 1 A_L hAL_hom i j
      have hm := h3.mul (hvL_hom j)
      rwa [show 3 + (n + 1) = n + 4 by omega] at hm
    have haC : (a : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt ha)
    have hbC : (b : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt hb)
    by_cases hab : a = b
    · let s : ℂ := Real.sqrt (c / a)
      have hs2 : s ^ 2 = (c : ℂ) / (a : ℂ) := by
        dsimp [s]; rw [← Complex.ofReal_pow, Real.sq_sqrt (div_nonneg (le_of_lt hc) (le_of_lt ha))]; push_cast; rfl
      have hs_pos : 0 < Real.sqrt (c / a) := Real.sqrt_pos.mpr (div_pos hc ha)
      let r : Fin 4 → ℂ := ![s, -s, Complex.I, -Complex.I]
      have hr_inj : Function.Injective r := by
        intro j k hjk; fin_cases j <;> fin_cases k <;> simp [r, s] at hjk ⊢
        · have hre := congrArg Complex.re hjk; simp at hre; linarith
        · have him := congrArg Complex.im hjk; simp at him
        · have him := congrArg Complex.im hjk; simp at him
        · have hre := congrArg Complex.re hjk; simp at hre; linarith
        · have him := congrArg Complex.im hjk; simp at him
        · have him := congrArg Complex.im hjk; simp at him
        · have him := congrArg Complex.im hjk; simp at him
        · have him := congrArg Complex.im hjk; simp at him
        · have him := congrArg Complex.im hjk; norm_num at him
        · have him := congrArg Complex.im hjk; simp at him
        · have him := congrArg Complex.im hjk; simp at him
        · have him := congrArg Complex.im hjk; norm_num at him
      have hD_ev (t : ℂ) : MvPolynomial.eval ![t, 1] A_L.det = (a : ℂ) * ∏ k : Fin 4, (t - r k) := by
        rw [← RingHom.map_det, hdet_C, map_mul]
        simp only [resHom, res2, hab, ↓reduceIte, map_mul, map_add, map_sub, map_pow,
          eval₂Hom_C, eval₂Hom_X', eval_C, eval_X, Fin.prod_univ_four, r,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, zero_pow (by norm_num : (2 : ℕ) ≠ 0), mul_zero, zero_add, one_pow, mul_one]
        have h1 : (t - s) * (t - -s) = t ^ 2 - (c : ℂ) / (a : ℂ) := by rw [← hs2]; ring
        have h2 : (t - Complex.I) * (t - -Complex.I) = t ^ 2 + 1 := by ring_nf; simp [Complex.I_sq]; ring
        calc ((b : ℂ) * t ^ 2 - (c : ℂ)) * (t ^ 2 + 1) = (a : ℂ) * (t ^ 2 - (c : ℂ) / (a : ℂ)) * (t ^ 2 + 1) := by
              rw [hab]; field_simp [hbC]
          _ = (a : ℂ) * ((t - s) * (t - -s) * ((t - Complex.I) * (t - -Complex.I))) := by rw [h1, h2]; ring
          _ = _ := by rw [hab]; ring
      have hF_r (k : Fin 4) : MvPolynomial.eval ![r k, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
        fin_cases k
        · exact hAL_van_C1 s ![0, s, 1] (fun u => by fin_cases u <;> simp [res2, hab]) (by simp [idx0, hab])
            (by simp [hab, hs2]; field_simp [hbC]; ring) i
        · exact hAL_van_C1 (-s) ![0, -s, 1] (fun u => by fin_cases u <;> simp [res2, hab]) (by simp [idx0, hab])
            (by simp [hab, hs2]; field_simp [hbC]; ring) i
        · exact hAL_van_C2 Complex.I ![0, Complex.I, 1] ![1, -1] (2 * Complex.I) (by simp)
            (fun u => by fin_cases u <;> simp [res2, hab])
            (fun u => by
              fin_cases u
              · simp [psi2]
              · simp [psi2]; ring_nf; simp [Complex.I_sq]
              · simp [psi2]; ring)
            (by simp [idx0, hab]) i
        · exact hAL_van_C2 (-Complex.I) ![0, -Complex.I, 1] ![1, 1] (2 * Complex.I) (by simp)
            (fun u => by fin_cases u <;> simp [res2, hab])
            (fun u => by
              fin_cases u
              · simp [psi2]
              · simp [psi2]; ring_nf; simp [Complex.I_sq]
              · simp [psi2]; ring)
            (by simp [idx0, hab]) i
      simpa using hom_div_of_four_distinct_roots ((A_L.adjugate *ᵥ v_L) i) A_L.det (n + 4) (by omega)
        hFi_hom hAL_det_hom (a : ℂ) haC r hr_inj hD_ev hF_r
    · let s : ℂ := Real.sqrt (b / a)
      have hs2 : s ^ 2 = (b : ℂ) / (a : ℂ) := by
        dsimp [s]; rw [← Complex.ofReal_pow, Real.sq_sqrt (div_nonneg (le_of_lt hb) (le_of_lt ha))]; push_cast; rfl
      have hs_pos : 0 < Real.sqrt (b / a) := Real.sqrt_pos.mpr (div_pos hb ha)
      have hba_ne1 : b / a ≠ 1 := fun h => hab ((div_eq_one_iff_eq (ne_of_gt ha)).mp h |>.symm)
      let r : Fin 4 → ℂ := ![s * Complex.I, -s * Complex.I, Complex.I, -Complex.I]
      have hr_inj : Function.Injective r := by
        intro j k hjk; fin_cases j <;> fin_cases k <;> simp [r, s] at hjk ⊢
        · have him := congrArg Complex.im hjk; simp at him; linarith
        · exact hba_ne1 hjk
        · have him := congrArg Complex.im hjk; simp at him; linarith
        · have him := congrArg Complex.im hjk; simp at him; linarith
        · have him := congrArg Complex.im hjk; simp at him; linarith
        · exact hba_ne1 hjk
        · exact hba_ne1 hjk
        · have him := congrArg Complex.im hjk; simp at him; linarith
        · have him := congrArg Complex.im hjk; norm_num at him
        · have him := congrArg Complex.im hjk; simp at him; linarith
        · exact hba_ne1 hjk
        · have him := congrArg Complex.im hjk; norm_num at him
      have hD_ev (t : ℂ) : MvPolynomial.eval ![t, 1] A_L.det = (a : ℂ) * ∏ k : Fin 4, (t - r k) := by
        rw [← RingHom.map_det, hdet_C, map_mul]
        simp only [resHom, res2, hab, ↓reduceIte, map_mul, map_add, map_sub, map_pow,
          eval₂Hom_C, eval₂Hom_X', eval_C, eval_X, Fin.prod_univ_four, r,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
          Matrix.head_cons, Matrix.tail_cons, zero_pow (by norm_num : (2 : ℕ) ≠ 0), mul_zero, add_zero, sub_zero, one_pow, mul_one]
        have h1 : (t - s * Complex.I) * (t - -s * Complex.I) = t ^ 2 + (b : ℂ) / (a : ℂ) := by
          calc _ = t ^ 2 - s ^ 2 * Complex.I ^ 2 := by ring
            _ = t ^ 2 + (b : ℂ) / (a : ℂ) := by rw [Complex.I_sq, hs2]; ring
        have h2 : (t - Complex.I) * (t - -Complex.I) = t ^ 2 + 1 := by ring_nf; simp [Complex.I_sq]; ring
        calc ((a : ℂ) * t ^ 2 + (b : ℂ)) * (t ^ 2 + 1) = (a : ℂ) * (t ^ 2 + (b : ℂ) / (a : ℂ)) * (t ^ 2 + 1) := by
              field_simp [haC]
          _ = (a : ℂ) * ((t - s * Complex.I) * (t - -s * Complex.I) * ((t - Complex.I) * (t - -Complex.I))) := by rw [h1, h2]; ring
          _ = _ := by ring
      have hF_r (k : Fin 4) : MvPolynomial.eval ![r k, 1] ((A_L.adjugate *ᵥ v_L) i) = 0 := by
        fin_cases k
        · exact hAL_van_C1 (s * Complex.I) ![s * Complex.I, 1, 0] (fun u => by fin_cases u <;> simp [res2, hab])
            (by simp [idx0, hab]) (by simp [mul_pow, Complex.I_sq, hs2]; field_simp [haC]; ring) i
        · exact hAL_van_C1 (-s * Complex.I) ![-s * Complex.I, 1, 0] (fun u => by fin_cases u <;> simp [res2, hab])
            (by simp [idx0, hab]) (by simp [mul_pow, Complex.I_sq, hs2]; field_simp [haC]; ring) i
        · exact hAL_van_C2 Complex.I ![Complex.I, 1, 0] ![Complex.I, 1] (2 * Complex.I) (by simp)
            (fun u => by fin_cases u <;> simp [res2, hab])
            (fun u => by
              fin_cases u
              · simp [psi2]; ring_nf; simp [Complex.I_sq]
              · simp [psi2]
              · simp [psi2])
            (by simp [idx0, hab]) i
        · exact hAL_van_C2 (-Complex.I) ![-Complex.I, 1, 0] ![-Complex.I, 1] (-2 * Complex.I) (by simp)
            (fun u => by fin_cases u <;> simp [res2, hab])
            (fun u => by
              fin_cases u
              · simp [psi2]; ring_nf; simp [Complex.I_sq]
              · simp [psi2]
              · simp [psi2])
            (by simp [idx0, hab]) i
      simpa using hom_div_of_four_distinct_roots ((A_L.adjugate *ᵥ v_L) i) A_L.det (n + 4) (by omega)
        hFi_hom hAL_det_hom (a : ℂ) haC r hr_inj hD_ev hF_r
  choose uC huC_hom huC_eq using hAL_div
  have hAL_det_ne : A_L.det ≠ 0 := by
    intro h0
    have h1 := congrArg (MvPolynomial.eval (![1, 0] : Fin 2 → ℂ)) h0
    rw [← RingHom.map_det, hdet_C, map_mul] at h1
    simp only [resHom, res2, map_mul, map_add, map_sub, map_pow, eval₂Hom_C, eval₂Hom_X',
      eval_C, map_zero] at h1
    split_ifs at h1 with hab
    · simp at h1; exact ne_of_gt hb h1
    · simp at h1; exact ne_of_gt ha h1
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
  let liftHom : MvPolynomial (Fin 2) ℝ →+* MvPolynomial (Fin 3) ℝ := eval₂Hom C lift3
  let uR : Fin 4 → MvPolynomial (Fin 3) ℝ := fun j => liftHom (re2 (uC j))
  have huR_hom (j : Fin 4) : (uR j).IsHomogeneous n := by
    dsimp [uR, re2]; rw [map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_two] using huC_hom j (mem_support_iff.mp hm)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_two]
    simp only [liftHom, map_mul, map_pow, eval₂Hom_X']
    have hlift1 (k : Fin 2) : (lift3 k).IsHomogeneous 1 := by
      dsimp [lift3]; split_ifs <;> fin_cases k <;> exact isHomogeneous_X ℝ _
    have h := (((hlift1 0).pow (m 0)).mul ((hlift1 1).pow (m 1))).C_mul ((uC j).coeff m).re
    rwa [show 1 * m 0 + 1 * m 1 = n by omega] at h
  have hres_diff (j : Fin 4) : resHom ((v j - (A_R *ᵥ uR) j).map Complex.ofRealHom) = 0 := by
    have hre_u (k : Fin 4) : resHom ((uR k).map Complex.ofRealHom) = (re2 (uC k)).map Complex.ofRealHom := by
      have hcomp : resHom.comp ((MvPolynomial.map Complex.ofRealHom).comp liftHom) =
          MvPolynomial.map Complex.ofRealHom :=
        MvPolynomial.ringHom_ext (fun r => by simp [resHom, liftHom]) fun l => by
          dsimp [liftHom, lift3, resHom, res2]; split_ifs <;> fin_cases l <;> simp
      exact congrArg (fun g => g (re2 (uC k))) hcomp
    rw [map_sub, map_sub]
    apply sub_eq_zero.mpr
    have h1 : resHom (((A_R *ᵥ uR) j).map Complex.ofRealHom) =
        (A_L *ᵥ fun k => (re2 (uC k)).map Complex.ofRealHom) j := by
      simp only [Matrix.mulVec, dotProduct, map_sum, map_mul, hre_u]
      refine Finset.sum_congr rfl fun k _ => ?_
      congr 1; simp [A_L, A_C, A_R, resHom, RingHom.mapMatrix_apply, Matrix.sum_apply, map_sum, map_mul]
    rw [h1]; change v_L j = _
    rw [← congrFun hAL_uC j]
    apply MvPolynomial.ext; intro m
    have hv_real : ∀ d, ((v_L j).coeff d).im = 0 := by
      intro d; dsimp [v_L]
      have hcomp : resHom.comp (MvPolynomial.map Complex.ofRealHom) =
          (MvPolynomial.map Complex.ofRealHom).comp (eval₂Hom C (if a = b then ![0, X 0, X 1] else ![X 0, X 1, 0])) :=
        MvPolynomial.ringHom_ext (fun r => by simp [resHom]) fun r => by
          dsimp [resHom, res2]; split_ifs <;> fin_cases r <;> simp
      rw [show resHom ((v j).map Complex.ofRealHom) = _ from congrArg (fun g => g (v j)) hcomp,
        RingHom.comp_apply, coeff_map]
      simp
    have hA_real (k : Fin 4) : ∃ B : MvPolynomial (Fin 2) ℝ, A_L j k = B.map Complex.ofRealHom := by
      refine ⟨∑ r : Fin 3, (if a = b then (![0, X 0, X 1] : Fin 3 → MvPolynomial (Fin 2) ℝ) else ![X 0, X 1, 0]) r * C (M r j k), ?_⟩
      simp only [A_L, A_C, resHom, res2, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply,
        Matrix.smul_apply, smul_eq_mul, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, RingHom.comp_apply]
      refine Finset.sum_congr rfl fun r _ => ?_
      split_ifs <;> fin_cases r <;> simp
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
    exact Complex.ext rfl (by simp [hv_real m])
  have hdiv_idx0 (j : Fin 4) : ∃ v' : MvPolynomial (Fin 3) ℝ, v'.IsHomogeneous n ∧
      v j - (A_R *ᵥ uR) j = X idx0 * v' := by
    set g := v j - (A_R *ᵥ uR) j
    have hg_hom : g.IsHomogeneous (n + 1) := by
      have hAR_hom (r s : Fin 4) : (A_R r s).IsHomogeneous 1 := by
        simp only [A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
        refine IsWeightedHomogeneous.sum _ _ _ fun u _ => ?_
        rw [mul_comm]; exact (isHomogeneous_X ℝ u).C_mul _
      have hAu : ((A_R *ᵥ uR) j).IsHomogeneous (n + 1) := by
        simp only [Matrix.mulVec, dotProduct]
        refine IsWeightedHomogeneous.sum _ _ _ fun k _ => ?_
        have hm := (hAR_hom j k).mul (huR_hom k)
        rwa [show 1 + n = n + 1 by omega] at hm
      exact (hv_hom j).sub hAu
    have hXp (i : Fin 2) (k : ℕ) : (X i : MvPolynomial (Fin 2) ℂ) ^ k = monomial (Finsupp.single i k) 1 := by
      rw [X, monomial_pow, one_pow, Finsupp.smul_single, smul_eq_mul, mul_one]
    have hg_coeff0 : ∀ d ∈ g.support, 1 ≤ d idx0 := by
      intro d hd; by_contra h0; push Not at h0
      have hd0 : d idx0 = 0 := by omega
      let d2 : Fin 2 →₀ ℕ := if a = b then Finsupp.single 0 (d 1) + Finsupp.single 1 (d 2)
        else Finsupp.single 0 (d 0) + Finsupp.single 1 (d 1)
      have hc := congrArg (fun f : MvPolynomial (Fin 2) ℂ => f.coeff d2) (hres_diff j)
      change (resHom (g.map Complex.ofRealHom)).coeff d2 = (0 : MvPolynomial (Fin 2) ℂ).coeff d2 at hc
      rw [g.as_sum, map_sum, map_sum, coeff_sum, AddMonoidAlgebra.coeff_zero] at hc
      have hsum : ∑ m ∈ g.support, (resHom ((monomial m (g.coeff m)).map Complex.ofRealHom)).coeff d2 = (g.coeff d : ℂ) := by
        rw [Finset.sum_eq_single d]
        · rw [map_monomial, monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
          by_cases hab : a = b
          · simp only [idx0, hab, ↓reduceIte] at hd0
            simp only [resHom, res2, d2, hab, ↓reduceIte, map_mul, map_pow, eval₂Hom_X',
              Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
              hd0, pow_zero, one_mul]
            rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial]; simp
          · simp only [idx0, hab, ↓reduceIte] at hd0
            simp only [resHom, res2, d2, hab, ↓reduceIte, map_mul, map_pow, eval₂Hom_X',
              Matrix.cons_val_zero, Matrix.cons_val_one, hd0, pow_zero, mul_one]
            rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial]; simp
        · intro m hm hmd
          rw [map_monomial, monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
          by_cases hab : a = b
          · simp only [idx0, hab, ↓reduceIte] at hd0
            by_cases hm0 : m 0 = 0
            · simp only [resHom, res2, d2, hab, ↓reduceIte, map_mul, map_pow, eval₂Hom_X',
                Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
                hm0, pow_zero, one_mul]
              rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial, ite_eq_right_iff.mpr]
              intro heq; exfalso; apply hmd; apply Finsupp.ext; intro u; fin_cases u
              · exact hm0.trans hd0.symm
              · have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) heq; simpa using this
              · have := congrArg (fun f : Fin 2 →₀ ℕ => f 1) heq; simpa using this
            · simp [resHom, res2, hab, zero_pow hm0]
          · simp only [idx0, hab, ↓reduceIte] at hd0
            by_cases hm2 : m 2 = 0
            · simp only [resHom, res2, d2, hab, ↓reduceIte, map_mul, map_pow, eval₂Hom_X',
                Matrix.cons_val_zero, Matrix.cons_val_one, hm2, pow_zero, mul_one]
              rw [hXp, hXp, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one, coeff_monomial, ite_eq_right_iff.mpr]
              intro heq; exfalso; apply hmd; apply Finsupp.ext; intro u; fin_cases u
              · have := congrArg (fun f : Fin 2 →₀ ℕ => f 0) heq; simpa using this
              · have := congrArg (fun f : Fin 2 →₀ ℕ => f 1) heq; simpa using this
              · exact hm2.trans hd0.symm
            · simp [resHom, res2, hab, zero_pow hm2]
        · intro h'; exact absurd hd h'
      rw [hsum] at hc; exact (mem_support_iff.mp hd) (Complex.ofReal_injective (by simpa using hc))
    refine ⟨∑ d ∈ g.support, monomial (d - Finsupp.single idx0 1) (g.coeff d), ?_, ?_⟩
    · refine IsWeightedHomogeneous.sum _ _ _ fun d hd => isHomogeneous_monomial' _ _ n (by
        have hw : d 0 + d 1 + d 2 = n + 1 := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hg_hom (mem_support_iff.mp hd)
        have h1 := hg_coeff0 d hd
        rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_three]
        dsimp [idx0] at h1 ⊢; split_ifs at h1 ⊢ <;> simp at h1 ⊢ <;> omega)
    · conv_lhs => rw [g.as_sum]
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun d hd => ?_
      rw [X, monomial_mul_monomial, one_mul]
      refine congrArg (fun e => monomial e (g.coeff d)) (Finsupp.ext fun u => ?_)
      have h1 := hg_coeff0 d hd
      simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
      by_cases hu : idx0 = u
      · subst hu; simp; omega
      · simp [hu]
  choose v' hv'_hom hv'_eq using hdiv_idx0
  exact ⟨uR, v', huR_hom, hv'_hom, hv'_eq⟩

private theorem plane_ker_step
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (a b c : ℝ) (ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ)
    (hψ₁_ker : ∀ f : MvPolynomial (Fin 3) ℂ,
      eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) f = 0 ↔
        (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2) ∣ f)
    (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ)
    (hadj₁ : ∀ i j, (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j)
    (c₂' : MvPolynomial (Fin 2) ℂ) (k₂ l₂ : Fin 4 → MvPolynomial (Fin 2) ℂ)
    (hfac₂ : ∀ i j, (∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom)).adjugate i j =
      c₂' * k₂ i * l₂ j)
    (hdet_C : (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)).det =
      (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2) * (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2))
    (hq_prime : Prime (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2 : MvPolynomial (Fin 3) ℂ))
    (hq_not_dvd_φ : ¬ (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2 : MvPolynomial (Fin 3) ℂ) ∣
      (X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2))
    (n : ℕ) (v : Fin 4 → MvPolynomial (Fin 3) ℝ) (hv_hom : ∀ j, (v j).IsHomogeneous n)
    (hv1 : ∑ j : Fin 4, eval₂Hom C ψ₁ (v j) * l₁ j = 0)
    (hv2 : ∑ j : Fin 4, eval₂Hom C psi2 ((v j).map Complex.ofRealHom) * l₂ j = 0) :
    ∃ w : Fin 4 → MvPolynomial (Fin 3) ℝ,
      (∀ j, n = 0 → w j = 0) ∧ (∀ j, 0 < n → (w j).IsHomogeneous (n - 1)) ∧
      v = (∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))) *ᵥ w := by
  let A_R : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let q_C : MvPolynomial (Fin 3) ℂ := C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2
  let φ_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2
  let π₁_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ψ₁
  let π₁_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom)
  let π₂_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psi2
  let vC : Fin 4 → MvPolynomial (Fin 3) ℂ := fun j => (v j).map Complex.ofRealHom
  have hA₂_eq : π₂_C.mapMatrix A_C = ∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
    apply Matrix.ext; intro i j; simp [π₂_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
  have hA_dvd (i : Fin 4) : q_C * φ_C ∣ (A_C.adjugate *ᵥ vC) i := by
    have h1 : q_C ∣ (A_C.adjugate *ᵥ vC) i := (hψ₁_ker _).mp <| by
      have hmap1 : π₁_C.mapMatrix A_C = (MvPolynomial.map Complex.ofRealHom).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) := by
        apply Matrix.ext; intro x y; simp [π₁_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply, map_sum, map_mul]
      have h1' : π₁_C ((A_C.adjugate *ᵥ vC) i) =
          ∑ j : Fin 4, ((c₁ * k₁ i * l₁ j).map Complex.ofRealHom) * π₁_C (vC j) := by
        simp only [Matrix.mulVec, dotProduct, map_sum, map_mul]
        refine Finset.sum_congr rfl fun j _ => ?_
        congr 1
        have hadj_mat : π₁_C.mapMatrix A_C.adjugate =
            (MvPolynomial.map Complex.ofRealHom).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate := by
          rw [RingHom.map_adjugate, hmap1, ← RingHom.map_adjugate]
        have hadj_c := congrFun (congrFun hadj_mat i) j
        simpa [RingHom.mapMatrix_apply, hadj₁ i j] using hadj_c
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
    have h2 : φ_C ∣ (A_C.adjugate *ᵥ vC) i := (psi2_ker_eq_ideal _).mp <| by
      simp only [Matrix.mulVec, dotProduct, map_sum, map_mul]
      have hadj_c (j : Fin 4) : π₂_C (A_C.adjugate i j) = c₂' * k₂ i * l₂ j := by
        have := congrFun (congrFun (RingHom.map_adjugate π₂_C A_C) i) j
        rw [hA₂_eq] at this; exact this.trans (hfac₂ i j)
      have hsum : ∑ j : Fin 4, π₂_C (A_C.adjugate i j) * π₂_C (vC j) =
          ∑ j : Fin 4, c₂' * k₂ i * l₂ j * π₂_C (vC j) :=
        Finset.sum_congr rfl fun j _ => by rw [hadj_c j]
      rw [hsum]
      calc _ = c₂' * k₂ i * ∑ j : Fin 4, π₂_C (vC j) * l₂ j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = 0 := by rw [hv2, mul_zero]
    obtain ⟨g, hg⟩ := h2
    rw [hg] at h1
    obtain ⟨u, hu⟩ := (hq_prime.dvd_or_dvd h1).resolve_left hq_not_dvd_φ
    exact ⟨u, by rw [hg, hu]; ring⟩
  choose wC hwC using hA_dvd
  have hAwC : A_C *ᵥ wC = vC := by
    have hdet0 : A_C.det ≠ 0 := by
      rw [hdet_C]; exact mul_ne_zero hq_prime.ne_zero (fun h0 => by
        have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) h0; simp at this)
    have hmul : A_C *ᵥ (A_C.adjugate *ᵥ vC) = A_C.det • vC := by
      rw [Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec]
    funext i; apply mul_left_cancel₀ hdet0
    have h1 := congrFun hmul i
    have h2 : (A_C *ᵥ (A_C.adjugate *ᵥ vC)) i = A_C.det * (A_C *ᵥ wC) i := by
      change ∑ j : Fin 4, A_C i j * (A_C.adjugate *ᵥ vC) j = A_C.det * ∑ j : Fin 4, A_C i j * wC j
      rw [hdet_C, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => by rw [hwC j]; ring
    rw [h2] at h1; exact h1.trans (by simp)
  let rePoly (f : MvPolynomial (Fin 3) ℂ) : MvPolynomial (Fin 3) ℝ :=
    ∑ m ∈ f.support, monomial m (f.coeff m).re
  let w : Fin 4 → MvPolynomial (Fin 3) ℝ := fun j => rePoly (wC j)
  have hre_coeff (f : MvPolynomial (Fin 3) ℂ) (d : Fin 3 →₀ ℕ) : (rePoly f).coeff d = (f.coeff d).re := by
    simp only [rePoly, coeff_sum, coeff_monomial]
    by_cases hd : d ∈ f.support
    · rw [Finset.sum_eq_single d] <;> simp [hd]
      intro b _ hbd; simp [hbd]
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
      refine Finset.sum_congr rfl fun x _ => by
        rw [coeff_X, coeff_X, hre_coeff]; split_ifs <;> simp
    rw [hlhs, Complex.re_sum] at hm
    simp only [Complex.re_sum, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero,
      vC, coeff_map, Complex.ofRealHom_eq_coe] at hm
    rw [hrhs]; symm; convert hm using 2 with j _; refine Finset.sum_congr rfl fun r _ => by rw [hreX]
  have hA_C_hom (i j : Fin 4) : (A_C i j).IsHomogeneous 1 := by
    simp only [A_C, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    refine IsWeightedHomogeneous.sum _ _ _ fun r _ => ?_
    rw [mul_comm]; exact (isHomogeneous_X ℂ r).C_mul _
  have hqφ_hom : (q_C * φ_C).IsHomogeneous 4 := by
    have hq2 : q_C.IsHomogeneous 2 := by
      have h0 := ((isHomogeneous_X ℂ (0 : Fin 3)).pow 2).C_mul (a : ℂ)
      have h1 := ((isHomogeneous_X ℂ (1 : Fin 3)).pow 2).C_mul (b : ℂ)
      have h2 := ((isHomogeneous_X ℂ (2 : Fin 3)).pow 2).C_mul (-(c : ℂ))
      simpa [q_C, sub_eq_add_neg, map_neg, neg_mul] using (h0.add h1).add h2
    have hφ2 : φ_C.IsHomogeneous 2 :=
      (((isHomogeneous_X ℂ (0 : Fin 3)).pow 2).add ((isHomogeneous_X ℂ (1 : Fin 3)).pow 2)).add
        ((isHomogeneous_X ℂ (2 : Fin 3)).pow 2)
    exact hq2.mul hφ2
  have hvC_hom (j : Fin 4) : (vC j).IsHomogeneous n := fun d hd => by
    rw [coeff_map] at hd; exact hv_hom j (fun h0 => hd (by simp [h0]))
  have hwC_hom (j : Fin 4) : (n = 0 → wC j = 0) ∧ (0 < n → (wC j).IsHomogeneous (n - 1)) := by
    have hadj_v : ((A_C.adjugate *ᵥ vC) j).IsHomogeneous (n + 3) := by
      simp only [Matrix.mulVec, dotProduct]
      refine IsWeightedHomogeneous.sum _ _ _ fun k _ => ?_
      have h3 : (A_C.adjugate j k).IsHomogeneous 3 := by simpa using isHomogeneous_adjugate' 1 A_C hA_C_hom j k
      have hm := h3.mul (hvC_hom k)
      rwa [show 3 + n = n + 3 by omega] at hm
    by_cases hw0 : wC j = 0
    · exact ⟨fun _ => hw0, fun _ => by rw [hw0]; exact isHomogeneous_zero' ℂ (n - 1)⟩
    · have hqφ0 : q_C * φ_C ≠ 0 := by rw [← hdet_C]; intro h0; rw [h0] at hdet_C; exact hq_prime.ne_zero (by
        rcases mul_eq_zero.mp hdet_C.symm with h | h; · exact h
        · exfalso; have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) h; simp at this)
      obtain ⟨da, db, hab, hda, hdb⟩ := isHomogeneous_of_mul' hqφ0 hw0 (by rw [← hwC j]; exact hadj_v)
      have hda4 : da = 4 := isHomogeneous_unique' hqφ0 hda hqφ_hom
      exact ⟨fun hn0 => by omega, fun hn => by rwa [show n - 1 = db by omega]⟩
  refine ⟨w, fun j hn0 => by simp [w, rePoly, (hwC_hom j).1 hn0], fun j hn => fun d hd => ?_, hAw⟩
  have hre_ne : ((wC j).coeff d).re ≠ 0 := by rwa [← hre_coeff (wC j) d]
  exact (hwC_hom j).2 hn (fun h0 => hre_ne (by simp [h0]))

set_option maxHeartbeats 600000 in
private theorem plane_odd_cokernel_impossible
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hdet : ∀ x : Fin 3 → ℝ,
      (∑ r : Fin 3, x r • M r).det =
        (a * x 0 ^ 2 + b * x 1 ^ 2 - c * x 2 ^ 2) * (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2))
    (ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ)
    (hψ₁_deg : ∀ r, (ψ₁ r).IsHomogeneous 2)
    (hψ₁_ker : ∀ f : MvPolynomial (Fin 3) ℂ,
      eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) f = 0 ↔
        (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2) ∣ f)
    (hψ₁_surj : ∀ m (p : MvPolynomial (Fin 2) ℝ), p.IsHomogeneous (2 * m) →
      ∃ f : MvPolynomial (Fin 3) ℝ, f.IsHomogeneous m ∧ eval₂Hom C ψ₁ f = p)
    (hψ₁_pts : ∀ x : Fin 3 → ℂ,
      (a : ℂ) * x 0 ^ 2 + (b : ℂ) * x 1 ^ 2 - (c : ℂ) * x 2 ^ 2 = 0 →
      ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (ψ₁ r) = x r)
    (c₁ : MvPolynomial (Fin 2) ℝ) (k₁ l₁ : Fin 4 → MvPolynomial (Fin 2) ℝ) (d₁ : ℕ)
    (hd₁_odd : d₁ % 2 = 1) (hl₁_prim : Primitive4 l₁)
    (hl₁_hom : ∀ j, (l₁ j).IsHomogeneous d₁)
    (hl₁_nz : ∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) → ∃ j, MvPolynomial.eval ![s, t] (l₁ j) ≠ 0)
    (hadj₁ : ∀ i j, (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = c₁ * k₁ i * l₁ j)
    (hl₁_ann : l₁ ᵥ* (∑ r : Fin 3, ψ₁ r • (M r).map C) = 0) : False := by
  let A_R : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℝ) • (M r).map (C (σ := Fin 3))
  let A_C : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℂ) :=
    ∑ r : Fin 3, (X r : MvPolynomial (Fin 3) ℂ) • (M r).map ((C (σ := Fin 3)).comp Complex.ofRealHom)
  let q_R : MvPolynomial (Fin 3) ℝ := C a * X 0 ^ 2 + C b * X 1 ^ 2 - C c * X 2 ^ 2
  let φ_R : MvPolynomial (Fin 3) ℝ := X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2
  let q_C : MvPolynomial (Fin 3) ℂ := C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c : ℂ) * X 2 ^ 2
  let φ_C : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2
  have hdet_R : A_R.det = q_R * φ_R := MvPolynomial.funext fun x => by
    have hm : (MvPolynomial.eval x).mapMatrix A_R = ∑ r : Fin 3, x r • M r := by
      ext i j; simp [A_R, RingHom.mapMatrix_apply, Matrix.sum_apply]
    rw [RingHom.map_det, hm, hdet x]; simp [q_R, φ_R]
  have hdet_C : A_C.det = q_C * φ_C := by
    let emb : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 3) ℂ := MvPolynomial.map Complex.ofRealHom
    have hmap : emb.mapMatrix A_R = A_C := by
      ext i j; simp [emb, A_R, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
    have h1 := congrArg emb hdet_R
    rw [RingHom.map_det, hmap] at h1
    simpa [emb, q_R, φ_R, q_C, φ_C] using h1
  let π₁_R : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℝ := eval₂Hom C ψ₁
  let π₁_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ :=
    eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom)
  let π₂_C : MvPolynomial (Fin 3) ℂ →+* MvPolynomial (Fin 2) ℂ := eval₂Hom C psi2
  let A₂ : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 2) ℂ) := π₂_C.mapMatrix A_C
  have hA₂_eq : A₂ = ∑ r : Fin 3, psi2 r • (M r).map ((C (σ := Fin 2)).comp Complex.ofRealHom) := by
    ext i j; simp [A₂, π₂_C, A_C, RingHom.mapMatrix_apply, Matrix.sum_apply]
  obtain ⟨c₂', k₂, l₂, d₂, hd₂_even, hl₂_sig, hl₂_hom, hfac₂_raw, hl₂A_raw⟩ :=
    extract_complex_conic_cokernel M a b c ha hc hdet_C
  have hfac₂ (i j : Fin 4) : A₂.adjugate i j = c₂' * k₂ i * l₂ j := by rw [hA₂_eq]; exact hfac₂_raw i j
  have hl₂A : l₂ ᵥ* A₂ = 0 := by rw [hA₂_eq]; exact hl₂A_raw
  -- Step 2: Graded spaces S_n, H1_n, H2_n, map Φ_n, and quotients Q_n
  let S (n : ℕ) := homogeneousSubmodule (Fin 3) ℝ n
  let H1 (n : ℕ) := homogeneousSubmodule (Fin 2) ℝ (2 * n + d₁)
  let H2 (n : ℕ) := H2Subspace n d₂
  have hfinH1 (n : ℕ) : Module.finrank ℝ (H1 n) = 2 * n + d₁ + 1 := finrank_homSubmodule_fin2 ℝ (2 * n + d₁)
  have hfinH2 (n : ℕ) : Module.finrank ℝ (H2 n) = 2 * n + d₂ + 1 := finrank_H2Subspace n d₂ hd₂_even
  -- Helper lemmas for π₁_R and π₂_C on homogeneous polynomials
  have hπ₁_hom (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
      (π₁_R f).IsHomogeneous (2 * n) := by
    rw [f.as_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 + m 2 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
    rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π₁_R, map_mul, map_pow, eval₂Hom_X']
    have h := ((((hψ₁_deg 0).pow (m 0)).mul ((hψ₁_deg 1).pow (m 1))).mul ((hψ₁_deg 2).pow (m 2))).C_mul (f.coeff m)
    rwa [show 2 * m 0 + 2 * m 1 + 2 * m 2 = 2 * n by omega] at h
  have hπ₂_hom (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
      (π₂_C (f.map Complex.ofRealHom)).IsHomogeneous (2 * n) := by
    rw [f.as_sum, map_sum, map_sum]; refine IsWeightedHomogeneous.sum _ _ _ fun m hm => ?_
    have hw : m 0 + m 1 + m 2 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
    rw [map_monomial, monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π₂_C, map_mul, map_pow, eval₂Hom_X']
    have h := ((((psi2_isHomogeneous 0).pow (m 0)).mul ((psi2_isHomogeneous 1).pow (m 1))).mul
      ((psi2_isHomogeneous 2).pow (m 2))).C_mul ((f.coeff m : ℝ) : ℂ)
    rwa [show 2 * m 0 + 2 * m 1 + 2 * m 2 = 2 * n by omega] at h
  have hπ₂_sig (n : ℕ) (f : MvPolynomial (Fin 3) ℝ) (hf : f.IsHomogeneous n) :
      sigmaC (π₂_C (f.map Complex.ofRealHom)) = C ((-1 : ℂ) ^ n) * π₂_C (f.map Complex.ofRealHom) := by
    have hnegpow (k : ℕ) (p : MvPolynomial (Fin 2) ℂ) : (-p) ^ k = C ((-1 : ℂ) ^ k) * p ^ k := by
      rw [show -p = C (-1 : ℂ) * p by simp, mul_pow, map_pow]
    rw [f.as_sum, map_sum, map_sum, map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    have hw : m 0 + m 1 + m 2 = n := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
    rw [map_monomial, monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three]
    simp only [π₂_C, map_mul, map_pow, eval₂Hom_X', sigmaC_psi2, Complex.ofRealHom_eq_coe, hnegpow]
    rw [show sigmaC (C ((f.coeff m : ℝ) : ℂ)) = C ((f.coeff m : ℝ) : ℂ) by simp [sigmaC]]
    calc C ((f.coeff m : ℝ) : ℂ) * (C (-1 : ℂ) ^ m 0 * psi2 0 ^ m 0 * (C (-1 : ℂ) ^ m 1 * psi2 1 ^ m 1) *
            (C (-1 : ℂ) ^ m 2 * psi2 2 ^ m 2))
        = (C (-1 : ℂ) ^ m 0 * C (-1 : ℂ) ^ m 1 * C (-1 : ℂ) ^ m 2) *
            (C ((f.coeff m : ℝ) : ℂ) * (psi2 0 ^ m 0 * psi2 1 ^ m 1 * psi2 2 ^ m 2)) := by ring
      _ = C (-1 : ℂ) ^ n * (C ((f.coeff m : ℝ) : ℂ) * (psi2 0 ^ m 0 * psi2 1 ^ m 1 * psi2 2 ^ m 2)) := by
            rw [← pow_add, ← pow_add, hw]
  -- Define Φ_n : (Fin 4 → S n) →ₗ[ℝ] (H1 n × H2 n)
  let Φ (n : ℕ) : (Fin 4 → S n) →ₗ[ℝ] (H1 n × H2 n) :=
    { toFun := fun v =>
        (⟨∑ j : Fin 4, π₁_R (v j).val * l₁ j,
          IsWeightedHomogeneous.sum _ _ _ fun j _ => (hπ₁_hom n _ (v j).property).mul (hl₁_hom j)⟩,
         ⟨∑ j : Fin 4, π₂_C ((v j).val.map Complex.ofRealHom) * l₂ j,
          ⟨IsWeightedHomogeneous.sum _ _ _ fun j _ => (hπ₂_hom n _ (v j).property).mul (hl₂_hom j), by
            rw [map_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => ?_
            rw [map_mul, hπ₂_sig n _ (v j).property, hl₂_sig j, ← mul_assoc, ← mul_assoc,
              ← map_mul, ← pow_add, (Even.add_self n).neg_one_pow, map_one, one_mul]⟩⟩)
      map_add' := fun u v => Prod.ext (Subtype.ext (by simp [map_add, add_mul, Finset.sum_add_distrib]))
        (Subtype.ext (by simp [map_add, add_mul, Finset.sum_add_distrib]))
      map_smul' := fun r v => Prod.ext (Subtype.ext (by
          change (∑ j : Fin 4, π₁_R ((r • v j).val) * l₁ j) = r • ∑ j : Fin 4, π₁_R (v j).val * l₁ j
          simp only [π₁_R, Submodule.coe_smul_of_tower, MvPolynomial.smul_eq_C_mul, map_mul,
            eval₂Hom_C, Finset.mul_sum, mul_assoc]))
        (Subtype.ext (by
          change (∑ j : Fin 4, π₂_C (((r • v j).val).map Complex.ofRealHom) * l₂ j) =
            r • ∑ j : Fin 4, π₂_C ((v j).val.map Complex.ofRealHom) * l₂ j
          simp only [π₂_C, Submodule.coe_smul_of_tower, MvPolynomial.smul_eq_C_mul, real_smul_mvPoly_complex,
            map_mul, map_C, Complex.ofRealHom_eq_coe, eval₂Hom_C, Finset.mul_sum, mul_assoc])) }
  -- Exactness of ker (Φ n)
  have hq_not_dvd_φ : ¬ (q_C ∣ φ_C) := by
    intro hdvd
    have h1 : π₁_C φ_C = 0 := (hψ₁_ker φ_C).mpr hdvd
    obtain ⟨z, hz⟩ := hψ₁_pts ![Complex.ofReal (Real.sqrt c), 0, Complex.ofReal (Real.sqrt a)] (by
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, zero_pow (by norm_num : (2 : ℕ) ≠ 0), mul_zero, add_zero, ← Complex.ofReal_pow,
        Real.sq_sqrt (le_of_lt hc), Real.sq_sqrt (le_of_lt ha)]
      ring)
    have h2 := congrArg (MvPolynomial.eval z) h1
    have hcomp : (MvPolynomial.eval z).comp π₁_C =
        MvPolynomial.eval ![Complex.ofReal (Real.sqrt c), 0, Complex.ofReal (Real.sqrt a)] :=
      MvPolynomial.ringHom_ext (fun w => by simp [π₁_C]) fun r => by
        simp only [RingHom.comp_apply, π₁_C, eval₂Hom_X', eval_X]
        have h3 := hz r
        have heq : MvPolynomial.eval z ((ψ₁ r).map Complex.ofRealHom) = MvPolynomial.aeval z (ψ₁ r) := by
          rw [MvPolynomial.aeval_def, MvPolynomial.eval_map]; rfl
        rw [heq, h3]
    rw [show MvPolynomial.eval z (π₁_C φ_C) =
        MvPolynomial.eval ![Complex.ofReal (Real.sqrt c), 0, Complex.ofReal (Real.sqrt a)] φ_C from
        congrArg (fun g => g φ_C) hcomp] at h2
    simp only [φ_C, map_add, map_pow, eval_X, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, zero_pow (by norm_num : (2 : ℕ) ≠ 0),
      add_zero, map_zero] at h2
    have hre := congrArg Complex.re h2
    simp [← Complex.ofReal_pow, Real.sq_sqrt (le_of_lt hc), Real.sq_sqrt (le_of_lt ha)] at hre
    linarith
  have hq_prime : Prime q_C := by
    have hq0 : q_C ≠ 0 := fun h0 => by
      have := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) h0
      simp [q_C] at this; exact ne_of_gt ha this
    have hqu : ¬ IsUnit q_C := fun hu => by
      obtain ⟨α, _, hα⟩ := isUnit_mvPoly_eq_C hu
      have h0 := congrArg (MvPolynomial.eval (![0, 0, 0] : Fin 3 → ℂ)) hα
      have h1 := congrArg (MvPolynomial.eval (![1, 0, 0] : Fin 3 → ℂ)) hα
      simp [q_C] at h0 h1; rw [← h0] at h1; exact ne_of_gt ha (Complex.ofReal_eq_zero.mp h1)
    refine ⟨hq0, hqu, fun u v huv => ?_⟩
    have h0 : π₁_C (u * v) = 0 := (hψ₁_ker (u * v)).mpr huv
    rw [map_mul] at h0
    rcases mul_eq_zero.mp h0 with hu0 | hv0
    · exact Or.inl ((hψ₁_ker u).mp hu0)
    · exact Or.inr ((hψ₁_ker v).mp hv0)
  have hker_step (n : ℕ) (v : Fin 4 → S n) (hv : Φ n v = 0) :
      ∃ w : Fin 4 → MvPolynomial (Fin 3) ℝ,
        (∀ j, n = 0 → w j = 0) ∧ (∀ j, 0 < n → (w j).IsHomogeneous (n - 1)) ∧
        (fun j => (v j).val) = A_R *ᵥ w :=
    plane_ker_step M a b c ψ₁ hψ₁_ker c₁ k₁ l₁ hadj₁ c₂' k₂ l₂ hfac₂_raw hdet_C hq_prime hq_not_dvd_φ
      n (fun j => (v j).val) (fun j => (v j).property) (congrArg (fun p => p.1.val) hv) (congrArg (fun p => p.2.val) hv)
  -- Compute finrank ℝ (range (Φ n)) = 4 * n + 4 and finrank ℝ (Q n) = d₁ + d₂ - 2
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
        refine IsWeightedHomogeneous.sum _ _ _ fun r _ => ?_
        rw [mul_comm]; exact (isHomogeneous_X ℝ r).C_mul _
      let Amap : (Fin 4 → S m) →ₗ[ℝ] (Fin 4 → S (m + 1)) :=
        { toFun := fun w i => ⟨(A_R *ᵥ fun j => (w j).val) i,
            IsWeightedHomogeneous.sum _ _ _ fun j _ => by
              have hm := (hAR_hom i j).mul (w j).property
              rwa [show 1 + m = m + 1 by omega] at hm⟩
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
          simp [q_R, φ_R] at this; linarith
        have hmul : A_R.det • (fun j => (w j).val) = 0 := by
          rw [← Matrix.one_mulVec (fun j => (w j).val), ← Matrix.smul_mulVec, ← Matrix.adjugate_mul,
            ← Matrix.mulVec_mulVec, hAw0, Matrix.mulVec_zero]
        funext j; apply Subtype.ext
        exact (mul_eq_zero.mp (congrFun hmul j)).resolve_left hdet0
      have hker_eq : LinearMap.ker (Φ (m + 1)) = LinearMap.range Amap := by
        apply le_antisymm
        · intro v hv
          obtain ⟨w, _, hwhom, hAw⟩ := hker_step (m + 1) v hv
          refine ⟨fun j => ⟨w j, hwhom j (Nat.succ_pos m)⟩, funext fun i => Subtype.ext (congrFun hAw i).symm⟩
        · rintro _ ⟨w, rfl⟩
          change Φ (m + 1) (Amap w) = 0
          apply Prod.ext <;> apply Subtype.ext
          · change ∑ j : Fin 4, π₁_R ((A_R *ᵥ fun k => (w k).val) j) * l₁ j = 0
            have h1 : ∀ j, π₁_R ((A_R *ᵥ fun k => (w k).val) j) =
                ∑ k : Fin 4, (∑ r : Fin 3, ψ₁ r • (M r).map C) j k * π₁_R (w k).val := fun j => by
              simp only [Matrix.mulVec, dotProduct, A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
                Matrix.map_apply, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₁_R]
            simp_rw [h1, Finset.sum_mul]
            rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
            have hl := congrFun hl₁_ann k
            simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
            calc ∑ j : Fin 4, (∑ r : Fin 3, ψ₁ r • (M r).map C) j k * π₁_R (w k).val * l₁ j
                = (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, ψ₁ r • (M r).map C) j k) * π₁_R (w k).val := by
                  rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
              _ = 0 := by rw [hl, zero_mul]
          · change ∑ j : Fin 4, π₂_C (((A_R *ᵥ fun k => (w k).val) j).map Complex.ofRealHom) * l₂ j = 0
            have h1 : ∀ j, π₂_C (((A_R *ᵥ fun k => (w k).val) j).map Complex.ofRealHom) =
                ∑ k : Fin 4, A₂ j k * π₂_C ((w k).val.map Complex.ofRealHom) := fun j => by
              simp only [Matrix.mulVec, dotProduct, A_R, hA₂_eq, Matrix.sum_apply, Matrix.smul_apply,
                smul_eq_mul, map_sum, map_mul, map_X, map_C, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₂_C,
                Matrix.map_apply, RingHom.comp_apply]
            simp_rw [h1, Finset.sum_mul]
            rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
            have hl := congrFun hl₂A k
            simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
            calc ∑ j : Fin 4, A₂ j k * π₂_C ((w k).val.map Complex.ofRealHom) * l₂ j
                = (∑ j : Fin 4, l₂ j * A₂ j k) * π₂_C ((w k).val.map Complex.ofRealHom) := by
                  rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
              _ = 0 := by rw [hl, zero_mul]
      have hker_dim : Module.finrank ℝ (LinearMap.ker (Φ (m + 1))) = 4 * Module.finrank ℝ (S m) := by
        rw [hker_eq, LinearMap.finrank_range_of_inj hAmap_inj, Module.finrank_pi_fintype,
          Finset.sum_const, Finset.card_fin, smul_eq_mul]
      have hS_diff := finrank_homSubmodule_fin3 ℝ (m + 1)
      have hS_prev := finrank_homSubmodule_fin3 ℝ m
      rw [hdom, hker_dim] at hrk
      have : Module.finrank ℝ (S (m + 1)) = Module.finrank ℝ (S m) + (m + 2) := by nlinarith
      omega
  have hfin_prod (n : ℕ) : Module.finrank ℝ (H1 n × H2 n) = 4 * n + d₁ + d₂ + 2 := by
    have : FiniteDimensional ℝ (H1 n) := Module.finite_of_finrank_pos (by rw [hfinH1]; omega)
    have : FiniteDimensional ℝ (H2 n) := Module.finite_of_finrank_pos (by rw [hfinH2]; omega)
    rw [Module.finrank_prod, hfinH1, hfinH2]; omega
  have hd12_ge2 : 2 ≤ d₁ + d₂ := by
    have : FiniteDimensional ℝ (H1 0) := Module.finite_of_finrank_pos (by rw [hfinH1]; omega)
    have : FiniteDimensional ℝ (H2 0) := Module.finite_of_finrank_pos (by rw [hfinH2]; omega)
    have hle := Submodule.finrank_le (LinearMap.range (Φ 0))
    rw [hfin_range 0, hfin_prod 0] at hle; omega
  have hfinQ (n : ℕ) : Module.finrank ℝ (Q n) = d₁ + d₂ - 2 := by
    have : FiniteDimensional ℝ (H1 n) := Module.finite_of_finrank_pos (by rw [hfinH1]; omega)
    have : FiniteDimensional ℝ (H2 n) := Module.finite_of_finrank_pos (by rw [hfinH2]; omega)
    have hq : Module.finrank ℝ (Q n) + Module.finrank ℝ (LinearMap.range (Φ n)) = Module.finrank ℝ (H1 n × H2 n) :=
      Submodule.finrank_quotient_add_finrank (LinearMap.range (Φ n))
    rw [hfin_prod n, hfin_range n] at hq; omega
  -- Step 3: Multiplication maps μ_g : Q n →ₗ[ℝ] Q (n + 1) for linear forms g ∈ S 1
  let mulW (g : S 1) (n : ℕ) : (H1 n × H2 n) →ₗ[ℝ] (H1 (n + 1) × H2 (n + 1)) :=
    { toFun := fun p =>
        (⟨π₁_R g.val * p.1.val, by
          have hm := (hπ₁_hom 1 g.val g.property).mul p.1.property
          change (π₁_R g.val * p.1.val).IsHomogeneous (2 * (n + 1) + d₁)
          rwa [show 2 * 1 + (2 * n + d₁) = 2 * (n + 1) + d₁ by omega] at hm⟩,
         ⟨π₂_C (g.val.map Complex.ofRealHom) * p.2.val,
          ⟨by have hm := (hπ₂_hom 1 g.val g.property).mul p.2.property.1
              rwa [show 2 * 1 + (2 * n + d₂) = 2 * (n + 1) + d₂ by omega] at hm,
           by calc C ((-1 : ℂ) ^ (n + 1)) * sigmaC (π₂_C (g.val.map Complex.ofRealHom) * p.2.val)
                  = C ((-1 : ℂ) ^ (n + 1)) * (C (-1 : ℂ) * π₂_C (g.val.map Complex.ofRealHom) * sigmaC p.2.val) := by
                    rw [map_mul, hπ₂_sig 1 g.val g.property, pow_one]
                _ = (C ((-1 : ℂ) ^ (n + 1)) * C (-1 : ℂ)) * (π₂_C (g.val.map Complex.ofRealHom) * sigmaC p.2.val) := by ring
                _ = C ((-1 : ℂ) ^ n) * (π₂_C (g.val.map Complex.ofRealHom) * sigmaC p.2.val) := by
                    rw [← map_mul, pow_succ]; congr 1; congr 1; ring
                _ = π₂_C (g.val.map Complex.ofRealHom) * (C ((-1 : ℂ) ^ n) * sigmaC p.2.val) := by ring
                _ = π₂_C (g.val.map Complex.ofRealHom) * p.2.val := by rw [p.2.property.2]⟩⟩)
      map_add' := fun x y => Prod.ext (Subtype.ext (by simp [mul_add])) (Subtype.ext (by simp [mul_add]))
      map_smul' := fun r x => Prod.ext (Subtype.ext (by
          change π₁_R g.val * (r • x.1.val) = r • (π₁_R g.val * x.1.val)
          rw [MvPolynomial.smul_eq_C_mul, MvPolynomial.smul_eq_C_mul]; ring))
        (Subtype.ext (by
          change π₂_C (g.val.map Complex.ofRealHom) * (r • x.2.val) =
            r • (π₂_C (g.val.map Complex.ofRealHom) * x.2.val)
          rw [real_smul_mvPoly_complex, real_smul_mvPoly_complex]; ring)) }
  have hmulW_range (g : S 1) (n : ℕ) :
      LinearMap.range (Φ n) ≤ Submodule.comap (mulW g n) (LinearMap.range (Φ (n + 1))) := by
    rintro _ ⟨v, rfl⟩
    refine ⟨fun j => ⟨g.val * (v j).val, by rw [show n + 1 = 1 + n by omega]; exact g.property.mul (v j).property⟩, ?_⟩
    apply Prod.ext <;> apply Subtype.ext
    · change ∑ j, π₁_R (g.val * (v j).val) * l₁ j = π₁_R g.val * ∑ j, π₁_R (v j).val * l₁ j
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, mul_assoc]
    · change ∑ j, π₂_C ((g.val * (v j).val).map Complex.ofRealHom) * l₂ j =
        π₂_C (g.val.map Complex.ofRealHom) * ∑ j, π₂_C ((v j).val.map Complex.ofRealHom) * l₂ j
      rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by rw [map_mul, map_mul, mul_assoc]
  let μ (g : S 1) (n : ℕ) : Q n →ₗ[ℝ] Q (n + 1) :=
    Submodule.mapQ (LinearMap.range (Φ n)) (LinearMap.range (Φ (n + 1))) (mulW g n) (hmulW_range g n)
  have hμ_comm (g h : S 1) (n : ℕ) : (μ g (n + 1)).comp (μ h n) = (μ h (n + 1)).comp (μ g n) := by
    apply Submodule.linearMap_qext; ext p
    · change Submodule.Quotient.mk _ = Submodule.Quotient.mk _
      congr 1; apply Prod.ext <;> apply Subtype.ext <;> simp [mulW]; ring
    · change Submodule.Quotient.mk _ = Submodule.Quotient.mk _
      congr 1; apply Prod.ext <;> apply Subtype.ext <;> simp [mulW]; ring
  -- Choose coordinate index idx0 ∈ {2, 0} whose line meets C₁ ∪ C₂ in 4 distinct points
  let idx0 : Fin 3 := if a = b then 0 else 2
  let idx1 : Fin 3 := if a = b then 1 else 0
  let idx2 : Fin 3 := if a = b then 2 else 1
  let coordS (r : Fin 3) : S 1 := ⟨X r, isHomogeneous_X ℝ r⟩
  -- Injectivity of μ (coordS idx0) n for every n : ℕ
  have hμ0_inj (n : ℕ) : Function.Injective (μ (coordS idx0) n) := by
    rw [injective_iff_map_eq_zero]; intro qx hqx
    obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    rw [Submodule.Quotient.mk_eq_zero]
    have hmem : mulW (coordS idx0) n w ∈ LinearMap.range (Φ (n + 1)) :=
      (Submodule.Quotient.mk_eq_zero _).mp hqx
    obtain ⟨v, hv⟩ := hmem
    have hv1 : ∑ j : Fin 4, π₁_R (v j).val * l₁ j = π₁_R (X idx0) * w.1.val := congrArg (fun p => p.1.val) hv
    have hv2 : ∑ j : Fin 4, π₂_C ((v j).val.map Complex.ofRealHom) * l₂ j =
        π₂_C ((X idx0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w.2.val := congrArg (fun p => p.2.val) hv
    obtain ⟨uR, v', _, hv'_hom, hv'_eq⟩ :=
      plane_line_div_step M a b c ha hb hc ψ₁ hψ₁_pts c₁ k₁ l₁ hadj₁ c₂' k₂ l₂ hfac₂_raw hdet_C
        n (fun j => (v j).val) (fun j => (v j).property) w.1.val w.2.val hv1 hv2
    refine ⟨fun j => ⟨v' j, hv'_hom j⟩, ?_⟩
    -- Cancel π₁_R (X idx0) ≠ 0 and π₂_C (X idx0) ≠ 0
    have hπ₁_nz : π₁_R (X idx0) ≠ 0 := fun h0 => by
      have h1 : π₁_C (X idx0) = 0 := by
        have hcomp : π₁_C.comp (MvPolynomial.map Complex.ofRealHom) = (MvPolynomial.map Complex.ofRealHom).comp π₁_R :=
          MvPolynomial.ringHom_ext (fun r => by simp [π₁_C, π₁_R]) (fun r => by simp [π₁_C, π₁_R])
        have h2 := congrArg (fun g : MvPolynomial (Fin 3) ℝ →+* MvPolynomial (Fin 2) ℂ => g (X idx0)) hcomp
        rw [RingHom.comp_apply, RingHom.comp_apply, map_X, h0, map_zero] at h2; exact h2
      obtain ⟨q, hq⟩ := (hψ₁_ker (X idx0)).mp h1
      have hq0 : q ≠ 0 := fun hz => X_ne_zero idx0 (by rw [hq, hz, mul_zero])
      have hq2 : q_C.IsHomogeneous 2 := by
        have h0 := ((isHomogeneous_X ℂ (0 : Fin 3)).pow 2).C_mul (a : ℂ)
        have h1 := ((isHomogeneous_X ℂ (1 : Fin 3)).pow 2).C_mul (b : ℂ)
        have h2 := ((isHomogeneous_X ℂ (2 : Fin 3)).pow 2).C_mul (-(c : ℂ))
        simpa [q_C, sub_eq_add_neg, map_neg, neg_mul] using (h0.add h1).add h2
      obtain ⟨da, db, hab, hda, _⟩ := isHomogeneous_of_mul' hq_prime.ne_zero hq0 (by rw [← hq]; exact isHomogeneous_X ℂ idx0)
      have := isHomogeneous_unique' hq_prime.ne_zero hda hq2; omega
    have hπ₂_nz : π₂_C ((X idx0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ≠ 0 := by
      intro h0; dsimp [idx0] at h0; split_ifs at h0
      · have := congrArg (MvPolynomial.eval (![1, 0] : Fin 2 → ℂ)) h0; simp [π₂_C, psi2] at this
      · have := congrArg (MvPolynomial.eval (![1, 0] : Fin 2 → ℂ)) h0; simp [π₂_C, psi2] at this
    have hsum_Au1 : ∑ j : Fin 4, π₁_R ((A_R *ᵥ uR) j) * l₁ j = 0 := by
      have h1 : ∀ j, π₁_R ((A_R *ᵥ uR) j) = ∑ k : Fin 4, (∑ r : Fin 3, ψ₁ r • (M r).map C) j k * π₁_R (uR k) := fun j => by
        simp only [Matrix.mulVec, dotProduct, A_R, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
          Matrix.map_apply, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₁_R]
      simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
      have hl := congrFun hl₁_ann k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
      calc _ = (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, ψ₁ r • (M r).map C) j k) * π₁_R (uR k) := by
            rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = 0 := by rw [hl, zero_mul]
    have hsum_Au2 : ∑ j : Fin 4, π₂_C (((A_R *ᵥ uR) j).map Complex.ofRealHom) * l₂ j = 0 := by
      have h1 : ∀ j, π₂_C (((A_R *ᵥ uR) j).map Complex.ofRealHom) =
          ∑ k : Fin 4, A₂ j k * π₂_C ((uR k).map Complex.ofRealHom) := fun j => by
        simp only [Matrix.mulVec, dotProduct, A_R, hA₂_eq, Matrix.sum_apply, Matrix.smul_apply,
          smul_eq_mul, map_sum, map_mul, map_X, map_C, eval₂Hom_X', eval₂Hom_C, Finset.sum_mul, π₂_C,
          Matrix.map_apply, RingHom.comp_apply]
      simp_rw [h1, Finset.sum_mul]; rw [Finset.sum_comm]; refine Finset.sum_eq_zero fun k _ => ?_
      have hl := congrFun hl₂A k; simp only [Matrix.vecMul, dotProduct, Pi.zero_apply] at hl
      calc _ = (∑ j : Fin 4, l₂ j * A₂ j k) * π₂_C ((uR k).map Complex.ofRealHom) := by
            rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = 0 := by rw [hl, zero_mul]
    apply Prod.ext <;> apply Subtype.ext
    · apply mul_left_cancel₀ hπ₁_nz
      change π₁_R (X idx0) * ∑ j : Fin 4, π₁_R (v' j) * l₁ j = π₁_R (X idx0) * w.1.val
      rw [← hv1, ← sub_zero (∑ j, π₁_R (v j).val * l₁ j), ← hsum_Au1, ← Finset.sum_sub_distrib, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      have h := congrArg π₁_R (hv'_eq j); rw [map_sub, map_mul] at h; linear_combination -l₁ j * h
    · apply mul_left_cancel₀ hπ₂_nz
      change π₂_C ((X idx0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
          ∑ j : Fin 4, π₂_C ((v' j).map Complex.ofRealHom) * l₂ j =
        π₂_C ((X idx0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * w.2.val
      rw [← hv2, ← sub_zero (∑ j, π₂_C ((v j).val.map Complex.ofRealHom) * l₂ j), ← hsum_Au2,
        ← Finset.sum_sub_distrib, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      have h := congrArg (fun f => π₂_C (f.map Complex.ofRealHom)) (hv'_eq j)
      rw [map_sub, map_sub, map_mul, map_mul] at h; linear_combination -l₂ j * h
  -- Build isomorphisms e_n : Q 0 ≃ₗ[ℝ] Q n and commuting operators T₁, T₂ : Module.End ℝ (Q 0)
  have hQ_fd (n : ℕ) : FiniteDimensional ℝ (Q n) :=
    Module.finite_of_finrank_pos (by rw [hfinQ n]; omega)
  let μ0_equiv (n : ℕ) : Q n ≃ₗ[ℝ] Q (n + 1) :=
    letI : FiniteDimensional ℝ (Q n) := hQ_fd n
    letI : FiniteDimensional ℝ (Q (n + 1)) := hQ_fd (n + 1)
    LinearEquiv.ofBijective (μ (coordS idx0) n)
      ⟨hμ0_inj n, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (by rw [hfinQ n, hfinQ (n + 1)])).mp (hμ0_inj n)⟩
  let e : ∀ n : ℕ, Q 0 ≃ₗ[ℝ] Q n := Nat.rec (LinearEquiv.refl ℝ (Q 0)) fun n en => en.trans (μ0_equiv n)
  let Top (r : Fin 3) : Module.End ℝ (Q 0) := (μ0_equiv 0).symm.toLinearMap.comp (μ (coordS r) 0)
  have he_Top (r : Fin 3) (n : ℕ) (x : Q 0) : e (n + 1) (Top r x) = μ (coordS r) n (e n x) := by
    induction n with
    | zero =>
      change μ0_equiv 0 ((μ0_equiv 0).symm (μ (coordS r) 0 x)) = μ (coordS r) 0 x
      exact (μ0_equiv 0).apply_symm_apply _
    | succ m ih =>
      change μ (coordS idx0) (m + 1) (e (m + 1) (Top r x)) = μ (coordS r) (m + 1) (μ (coordS idx0) m (e m x))
      rw [ih]; exact congrArg (fun L : Q m →ₗ[ℝ] Q (m + 2) => L (e m x)) (hμ_comm (coordS idx0) (coordS r) m)
  have hTop_idx0 : Top idx0 = 1 := by
    apply LinearMap.ext; intro x; exact (μ0_equiv 0).symm_apply_apply x
  have hTop_comm (r s : Fin 3) : Top r ∘ₗ Top s = Top s ∘ₗ Top r := by
    apply LinearMap.ext; intro x; apply (e 2).injective
    change e (1 + 1) (Top r (Top s x)) = e (1 + 1) (Top s (Top r x))
    rw [he_Top r 1, he_Top s 1]
    change μ (coordS r) 1 (e (0 + 1) (Top s x)) = μ (coordS s) 1 (e (0 + 1) (Top r x))
    rw [he_Top s 0, he_Top r 0]
    exact congrArg (fun L : Q 0 →ₗ[ℝ] Q 2 => L x) (hμ_comm (coordS r) (coordS s) 0)
  -- Action of (Top idx1 ^ 2 + Top idx2 ^ 2 + 1)^N equals multiplication by φ_R^N
  let T₁ : Module.End ℝ (Q 0) := Top idx1
  let T₂ : Module.End ℝ (Q 0) := Top idx2
  let S_op : Module.End ℝ (Q 0) := T₁ ^ 2 + T₂ ^ 2 + 1
  have hT_sum_eq : S_op = Top 0 ^ 2 + Top 1 ^ 2 + Top 2 ^ 2 := by
    dsimp [S_op, T₁, T₂, idx1, idx2]
    by_cases hab : a = b
    · simp only [hab, ↓reduceIte]
      have h0 : Top 0 = 1 := by simpa [idx0, hab] using hTop_idx0
      rw [h0, one_pow]; abel
    · simp only [hab, ↓reduceIte]
      have h2 : Top 2 = 1 := by simpa [idx0, hab] using hTop_idx0
      rw [h2, one_pow]
  have hφ_pow_act : ∀ (k : ℕ) (w : H1 0 × H2 0),
      e (2 * k) ((S_op ^ k) (Submodule.Quotient.mk w)) =
        Submodule.Quotient.mk
          (⟨π₁_R (φ_R ^ k) * w.1.val, by
            have hφ_hom : (φ_R ^ k).IsHomogeneous (2 * k) := by
              have hφ2 : φ_R.IsHomogeneous 2 :=
                (((isHomogeneous_X ℝ (0 : Fin 3)).pow 2).add ((isHomogeneous_X ℝ (1 : Fin 3)).pow 2)).add
                  ((isHomogeneous_X ℝ (2 : Fin 3)).pow 2)
              simpa [mul_comm] using hφ2.pow k
            have hm := (hπ₁_hom (2 * k) _ hφ_hom).mul w.1.property
            change (π₁_R (φ_R ^ k) * w.1.val).IsHomogeneous (2 * (2 * k) + d₁)
            rwa [show 2 * (2 * k) + (2 * 0 + d₁) = 2 * (2 * k) + d₁ by omega] at hm⟩,
           ⟨if k = 0 then w.2.val else 0, by
            split_ifs with hk
            · subst hk; exact w.2.property
            · exact ⟨isHomogeneous_zero' ℂ _, by simp⟩⟩) := by
    intro k; induction k with
    | zero =>
      intro w; simp only [pow_zero, one_apply_eq_self, map_one, one_mul, ↓reduceIte]; rfl
    | succ k ih =>
      intro w
      rw [pow_succ', mul_apply_eq_comp]
      have hstep (x : Q 0) : e (2 * (k + 1)) (S_op x) =
          μ (coordS 0) (2 * k + 1) (μ (coordS 0) (2 * k) (e (2 * k) x)) +
          μ (coordS 1) (2 * k + 1) (μ (coordS 1) (2 * k) (e (2 * k) x)) +
          μ (coordS 2) (2 * k + 1) (μ (coordS 2) (2 * k) (e (2 * k) x)) := by
        rw [hT_sum_eq]
        simp only [LinearMap.add_apply, map_add, sq, mul_apply_eq_comp]
        change e ((2 * k + 1) + 1) (Top 0 (Top 0 x)) +
            e ((2 * k + 1) + 1) (Top 1 (Top 1 x)) +
            e ((2 * k + 1) + 1) (Top 2 (Top 2 x)) = _
        rw [he_Top 0 (2 * k + 1), he_Top 0 (2 * k), he_Top 1 (2 * k + 1), he_Top 1 (2 * k),
            he_Top 2 (2 * k + 1), he_Top 2 (2 * k)]
      rw [hstep, ih w]
      have hφ2_zero : π₂_C (φ_R.map Complex.ofRealHom) = 0 := by
        have : φ_R.map Complex.ofRealHom = φ_C := by simp [φ_R, φ_C]
        rw [this]; exact (psi2_ker_eq_ideal φ_C).mpr dvd_rfl
      change Submodule.Quotient.mk _ + Submodule.Quotient.mk _ + Submodule.Quotient.mk _ = Submodule.Quotient.mk _
      rw [← Submodule.Quotient.mk_add, ← Submodule.Quotient.mk_add]
      congr 1; apply Prod.ext <;> apply Subtype.ext
      · change π₁_R (X 0) * (π₁_R (X 0) * (π₁_R (φ_R ^ k) * w.1.val)) +
            π₁_R (X 1) * (π₁_R (X 1) * (π₁_R (φ_R ^ k) * w.1.val)) +
            π₁_R (X 2) * (π₁_R (X 2) * (π₁_R (φ_R ^ k) * w.1.val)) =
          π₁_R (φ_R ^ (k + 1)) * w.1.val
        rw [pow_succ', map_mul]; simp only [φ_R, map_add, map_pow]; ring
      · have h0 : π₂_C ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
            π₂_C ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
            π₂_C ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 = 0 := by
          simpa [φ_R, map_add, map_pow] using hφ2_zero
        simp only [Nat.succ_ne_zero, ↓reduceIte]
        set y := if k = 0 then w.2.val else (0 : MvPolynomial (Fin 2) ℂ)
        change π₂_C ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
              (π₂_C ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * y) +
            π₂_C ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
              (π₂_C ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * y) +
            π₂_C ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) *
              (π₂_C ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) * y) = 0
        calc _ = (π₂_C ((X 0 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
              π₂_C ((X 1 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2 +
              π₂_C ((X 2 : MvPolynomial (Fin 3) ℝ).map Complex.ofRealHom) ^ 2) * y := by ring
          _ = 0 := by rw [h0, zero_mul]
  -- Step 4: Nilpotency via binary Bézout on primitive l₁
  obtain ⟨M_bez, hM_bez⟩ := primitive4_bezout_hom l₁ d₁ hl₁_prim hl₁_hom
    (hl₁_nz 0 1 (Or.inr one_ne_zero)) (hl₁_nz 1 0 (Or.inl one_ne_zero))
  let N := M_bez + 2
  have hnil : S_op ^ N = 0 := by
    apply LinearMap.ext; intro qx; obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ qx
    apply (e (2 * N)).injective
    rw [LinearMap.zero_apply, map_zero, hφ_pow_act N w, Submodule.Quotient.mk_eq_zero]
    have hK_ge : M_bez ≤ 4 * (N - 1) := by omega
    have hφ_hom : (φ_R ^ (N - 1)).IsHomogeneous (2 * (N - 1)) := by
      have hφ2 : φ_R.IsHomogeneous 2 :=
        (((isHomogeneous_X ℝ (0 : Fin 3)).pow 2).add ((isHomogeneous_X ℝ (1 : Fin 3)).pow 2)).add
          ((isHomogeneous_X ℝ (2 : Fin 3)).pow 2)
      simpa [mul_comm] using hφ2.pow (N - 1)
    have htarget_hom : (π₁_R (φ_R ^ (N - 1)) * w.1.val).IsHomogeneous (4 * (N - 1) + d₁) := by
      have hm := (hπ₁_hom (2 * (N - 1)) _ hφ_hom).mul w.1.property
      rwa [show 2 * (2 * (N - 1)) + (2 * 0 + d₁) = 4 * (N - 1) + d₁ by omega] at hm
    obtain ⟨f, hf_hom, hf_sum⟩ := hM_bez (4 * (N - 1)) hK_ge (π₁_R (φ_R ^ (N - 1)) * w.1.val) htarget_hom
    have hlift (j : Fin 4) : ∃ u : MvPolynomial (Fin 3) ℝ, u.IsHomogeneous (2 * (N - 1)) ∧ π₁_R u = f j :=
      hψ₁_surj (2 * (N - 1)) (f j) (by rw [show 2 * (2 * (N - 1)) = 4 * (N - 1) by omega]; exact hf_hom j)
    choose u hu_hom hu_eq using hlift
    have hφ2_R : φ_R.IsHomogeneous 2 :=
      (((isHomogeneous_X ℝ (0 : Fin 3)).pow 2).add ((isHomogeneous_X ℝ (1 : Fin 3)).pow 2)).add
        ((isHomogeneous_X ℝ (2 : Fin 3)).pow 2)
    refine ⟨fun j => ⟨φ_R * u j, by
      have hm := hφ2_R.mul (hu_hom j)
      change (φ_R * u j).IsHomogeneous (2 * N)
      rwa [show 2 + 2 * (N - 1) = 2 * N by omega] at hm⟩, ?_⟩
    apply Prod.ext <;> apply Subtype.ext
    · change ∑ j, π₁_R (φ_R * u j) * l₁ j = π₁_R (φ_R ^ N) * w.1.val
      simp_rw [map_mul, hu_eq]
      calc ∑ j, π₁_R φ_R * f j * l₁ j = π₁_R φ_R * ∑ j, f j * l₁ j := by
            rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring
        _ = π₁_R φ_R * (π₁_R (φ_R ^ (N - 1)) * w.1.val) := by rw [hf_sum]
        _ = π₁_R (φ_R ^ N) * w.1.val := by
            rw [← mul_assoc, ← map_mul, ← pow_succ', show N - 1 + 1 = N by omega]
    · have hN0 : N ≠ 0 := by omega
      simp only [hN0, ↓reduceIte]
      change ∑ j, π₂_C ((φ_R * u j).map Complex.ofRealHom) * l₂ j = 0
      refine Finset.sum_eq_zero fun j _ => ?_
      have hφ0 : π₂_C (φ_R.map Complex.ofRealHom) = 0 := by
        have : φ_R.map Complex.ofRealHom = φ_C := by simp [φ_R, φ_C]
        rw [this]; exact (psi2_ker_eq_ideal φ_C).mpr dvd_rfl
      rw [map_mul, map_mul, hφ0, zero_mul, zero_mul]
  -- Step 5: Contradiction from even_finrank_of_comm_sq_add_one_nilpotent!
  have : FiniteDimensional ℝ (Q 0) := hQ_fd 0
  have heven := even_finrank_of_comm_sq_add_one_nilpotent T₁ T₂ (hTop_comm idx1 idx2) N hnil
  rw [hfinQ 0] at heven; omega

/-! ### Section 5: Simultaneous Diagonalization & Elimination of `Sig22OddBidegree` -/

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

private theorem simultaneous_diag_posDef_indef_fin3
    (H Q : Matrix (Fin 3) (Fin 3) ℝ) (hH : H.IsSymm) (hQ : Q.IsSymm)
    (hHpos : ∀ x : Fin 3 → ℝ, x ≠ 0 → 0 < x ⬝ᵥ (H *ᵥ x))
    (hQdet : Q.det ≠ 0) (hQpos : ∃ x, 0 < x ⬝ᵥ (Q *ᵥ x)) (hQneg : ∃ x, x ⬝ᵥ (Q *ᵥ x) < 0) :
    ∃ (P : Matrix (Fin 3) (Fin 3) ℝ) (s a b c : ℝ),
      P.det ≠ 0 ∧ (s = 1 ∨ s = -1) ∧ 0 < a ∧ 0 < b ∧ 0 < c ∧
      Pᵀ * H * P = 1 ∧ Pᵀ * Q * P = s • Matrix.diagonal ![a, b, -c] := by
  obtain ⟨U₁, μ, _, hU₁det, hU₁diag⟩ := symm_orth_diag_fin3 H hH
  have hμpos (i : Fin 3) : 0 < μ i := by
    have hv_ne : U₁ *ᵥ Pi.single i 1 ≠ 0 := fun h0 =>
      hU₁det (Matrix.exists_mulVec_eq_zero_iff.mp ⟨Pi.single i 1, fun h => (one_ne_zero (α := ℝ)) (by simpa using congrFun h i), h0⟩)
    have h1 := hHpos (U₁ *ᵥ Pi.single i 1) hv_ne
    have h2 : (U₁ *ᵥ Pi.single i 1) ⬝ᵥ (H *ᵥ (U₁ *ᵥ Pi.single i 1)) = μ i := by
      rw [← congr_quad_fin H U₁ (Pi.single i 1), hU₁diag]
      simp [dotProduct, Matrix.mulVec_diagonal, Pi.single_apply]
    rwa [h2] at h1
  let D : Matrix (Fin 3) (Fin 3) ℝ := Matrix.diagonal (fun i => (Real.sqrt (μ i))⁻¹)
  have hDdet : D.det ≠ 0 := by
    rw [Matrix.det_diagonal]; exact Finset.prod_ne_zero_iff.mpr fun i _ => inv_ne_zero (ne_of_gt (Real.sqrt_pos.mpr (hμpos i)))
  have hUDH : (U₁ * D)ᵀ * H * (U₁ * D) = 1 := by
    calc (U₁ * D)ᵀ * H * (U₁ * D) = D * (U₁ᵀ * H * U₁) * D := by simp [Matrix.transpose_mul, D, Matrix.mul_assoc]
      _ = D * Matrix.diagonal μ * D := by rw [hU₁diag]
      _ = 1 := by
        ext i j; simp only [D, Matrix.mul_diagonal, Matrix.diagonal_apply, Matrix.one_apply]
        split_ifs with hij
        · subst hij
          have hsq : Real.sqrt (μ i) ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (hμpos i))
          field_simp [hsq]; exact (Real.sq_sqrt (le_of_lt (hμpos i))).symm
        · simp
  let Q₁ := (U₁ * D)ᵀ * Q * (U₁ * D)
  have hQ₁sym : Q₁.IsSymm := by change Q₁ᵀ = Q₁; simp [Q₁, Matrix.transpose_mul, hQ.eq, Matrix.mul_assoc]
  obtain ⟨U₂, lam, hU₂orth, hU₂det, hU₂diag⟩ := symm_orth_diag_fin3 Q₁ hQ₁sym
  let P₀ := U₁ * D * U₂
  have hP₀det : P₀.det ≠ 0 := by simp [P₀, Matrix.det_mul, hU₁det, hDdet, hU₂det]
  have hP₀H : P₀ᵀ * H * P₀ = 1 := by
    calc P₀ᵀ * H * P₀ = U₂ᵀ * ((U₁ * D)ᵀ * H * (U₁ * D)) * U₂ := by simp [P₀, Matrix.transpose_mul, Matrix.mul_assoc]
      _ = U₂ᵀ * 1 * U₂ := by rw [hUDH]
      _ = 1 := by rw [Matrix.mul_one, hU₂orth]
  have hP₀Q : P₀ᵀ * Q * P₀ = Matrix.diagonal lam := by
    simpa [P₀, Q₁, Matrix.transpose_mul, Matrix.mul_assoc] using hU₂diag
  have hlam_ne (i : Fin 3) : lam i ≠ 0 := fun h0 => by
    have hd := congrArg Matrix.det hP₀Q
    rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal,
      Finset.prod_eq_zero (Finset.mem_univ i) h0] at hd
    exact mul_ne_zero (mul_ne_zero hP₀det hQdet) hP₀det hd
  have hnot_all_pos : ¬ ∀ i, 0 < lam i := fun hall => by
    obtain ⟨x, hx⟩ := hQneg
    let y := P₀⁻¹ *ᵥ x
    have hy : x = P₀ *ᵥ y := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hP₀det), Matrix.one_mulVec]
    have hq : x ⬝ᵥ (Q *ᵥ x) = y ⬝ᵥ ((P₀ᵀ * Q * P₀) *ᵥ y) := by rw [hy, congr_quad_fin]
    rw [hq, hP₀Q] at hx
    have hnonneg : 0 ≤ y ⬝ᵥ (Matrix.diagonal lam *ᵥ y) := by
      simp only [dotProduct, Matrix.mulVec_diagonal]
      exact Finset.sum_nonneg fun i _ => by nlinarith [hall i, sq_nonneg (y i)]
    linarith
  have hnot_all_neg : ¬ ∀ i, lam i < 0 := fun hall => by
    obtain ⟨x, hx⟩ := hQpos
    let y := P₀⁻¹ *ᵥ x
    have hy : x = P₀ *ᵥ y := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hP₀det), Matrix.one_mulVec]
    have hq : x ⬝ᵥ (Q *ᵥ x) = y ⬝ᵥ ((P₀ᵀ * Q * P₀) *ᵥ y) := by rw [hy, congr_quad_fin]
    rw [hq, hP₀Q] at hx
    have hnonpos : y ⬝ᵥ (Matrix.diagonal lam *ᵥ y) ≤ 0 := by
      simp only [dotProduct, Matrix.mulVec_diagonal]
      exact Finset.sum_nonpos fun i _ => by nlinarith [hall i, sq_nonneg (y i)]
    linarith
  -- Permute coordinates so lam ∘ σ has signs (+, +, -) or (-, -, +)
  have hex_perm : ∃ (σ : Equiv.Perm (Fin 3)) (s : ℝ), (s = 1 ∨ s = -1) ∧
      0 < s * lam (σ 0) ∧ 0 < s * lam (σ 1) ∧ s * lam (σ 2) < 0 := by
    have h0 := lt_or_gt_of_ne (hlam_ne 0); have h1 := lt_or_gt_of_ne (hlam_ne 1); have h2 := lt_or_gt_of_ne (hlam_ne 2)
    rcases h0 with h0 | h0 <;> rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
    · exact absurd (fun i => by fin_cases i <;> assumption) hnot_all_neg
    · exact ⟨Equiv.refl _, -1, Or.inr rfl, by simp; linarith, by simp; linarith, by simp; linarith⟩
    · exact ⟨Equiv.swap 1 2, -1, Or.inr rfl, by simp [Equiv.swap_apply_def]; linarith, by simp; linarith, by simp; linarith⟩
    · exact ⟨Equiv.swap 0 2, 1, Or.inl rfl, by simp; linarith, by simp [Equiv.swap_apply_def]; linarith, by simp; linarith⟩
    · exact ⟨Equiv.swap 0 2, -1, Or.inr rfl, by simp; linarith, by simp [Equiv.swap_apply_def]; linarith, by simp; linarith⟩
    · exact ⟨Equiv.swap 1 2, 1, Or.inl rfl, by simp [Equiv.swap_apply_def]; linarith, by simp; linarith, by simp; linarith⟩
    · exact ⟨Equiv.refl _, 1, Or.inl rfl, by simp; linarith, by simp; linarith, by simp; linarith⟩
    · exact absurd (fun i => by fin_cases i <;> assumption) hnot_all_pos
  obtain ⟨σ, s, hs, ha, hb, hc⟩ := hex_perm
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
  refine ⟨P₀ * E, s, s * lam (σ 0), s * lam (σ 1), -(s * lam (σ 2)),
    by rw [Matrix.det_mul]; exact mul_ne_zero hP₀det hEdet, hs, ha, hb, by linarith, ?_, ?_⟩
  · calc (P₀ * E)ᵀ * H * (P₀ * E) = Eᵀ * (P₀ᵀ * H * P₀) * E := by simp [Matrix.transpose_mul, Matrix.mul_assoc]
      _ = 1 := by rw [hP₀H, Matrix.mul_one, hEorth]
  · calc (P₀ * E)ᵀ * Q * (P₀ * E) = Eᵀ * (P₀ᵀ * Q * P₀) * E := by simp [Matrix.transpose_mul, Matrix.mul_assoc]
      _ = Eᵀ * Matrix.diagonal lam * E := by rw [hP₀Q]
      _ = s • Matrix.diagonal ![s * lam (σ 0), s * lam (σ 1), -(-(s * lam (σ 2)))] := by
        ext i j; simp only [Matrix.mul_apply, Matrix.transpose_apply, E,
          Matrix.of_apply, Matrix.smul_apply, Matrix.diagonal_apply, smul_eq_mul]
        rw [Finset.sum_eq_single (σ i)]
        · have hs2 : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
          by_cases hij : i = j
          · subst hij; fin_cases i <;> simp <;> linear_combination lam _ * hs2.symm
          · simp [hij, σ.injective.ne hij]
        · intro k _ hk; simp [hk]
        · intro h; exact absurd (Finset.mem_univ _) h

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

private theorem adj_ne_zero_on_plane_conic
    (M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (a b c_q : ℝ) (ha : 0 < a) (hb : 0 < b) (hc_q : 0 < c_q)
    (hM_det : ∀ x : Fin 3 → ℝ,
      (∑ r : Fin 3, x r • M r).det =
        (a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2) * (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2))
    (x : Fin 3 → ℝ) (hx_ne : x ≠ 0) (hx_q : a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2 = 0) :
    (∑ r : Fin 3, x r • M r).adjugate ≠ 0 := by
  have hx_φ : 0 < x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
    by_contra hle; push Not at hle
    exact hx_ne (funext fun i => by
      fin_cases i
      · exact show x 0 = 0 from sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)])
      · exact show x 1 = 0 from sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)])
      · exact show x 2 = 0 from sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2)]))
  intro hadj0
  let z : Fin 3 → ℝ := ![a * x 0, b * x 1, -c_q * x 2]
  let Mx : Matrix (Fin 4) (Fin 4) ℂ := (∑ r : Fin 3, x r • M r).map Complex.ofRealHom
  let Mz : Matrix (Fin 4) (Fin 4) ℂ := (∑ r : Fin 3, z r • M r).map Complex.ofRealHom
  have hMx_adj : Mx.adjugate = 0 := by
    have h := RingHom.map_adjugate Complex.ofRealHom (∑ r : Fin 3, x r • M r)
    rw [hadj0, map_zero] at h; exact h.symm
  have hc1 := det_poly_coeff_one_eq_zero_of_adj_zero Mx Mz hMx_adj
  have hR : ((∑ r : Fin 3, x r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ) +
      (Polynomial.X : Polynomial ℝ) • (∑ r : Fin 3, z r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ)).det =
      (Polynomial.C (2 * (a ^ 2 * x 0 ^ 2 + b ^ 2 * x 1 ^ 2 + c_q ^ 2 * x 2 ^ 2)) * Polynomial.X +
        Polynomial.C (a * z 0 ^ 2 + b * z 1 ^ 2 - c_q * z 2 ^ 2) * Polynomial.X ^ 2) *
      (Polynomial.C (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) +
        Polynomial.C (2 * (x 0 * z 0 + x 1 * z 1 + x 2 * z 2)) * Polynomial.X +
        Polynomial.C (z 0 ^ 2 + z 1 ^ 2 + z 2 ^ 2) * Polynomial.X ^ 2) := Polynomial.funext fun u => by
    have hmap : (Polynomial.evalRingHom u).mapMatrix
        ((∑ r : Fin 3, x r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ) +
          (Polynomial.X : Polynomial ℝ) • (∑ r : Fin 3, z r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ)) =
        ∑ r : Fin 3, (x r + u * z r) • M r := by
      apply Matrix.ext; intro i j
      simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.add_apply,
        Matrix.smul_apply, Matrix.sum_apply, smul_eq_mul, map_add, map_mul, map_sum]
      simp only [Polynomial.coe_evalRingHom, Polynomial.eval_C, Polynomial.eval_X,
        add_mul, Finset.sum_add_distrib, Finset.mul_sum]
      congr 1; refine Finset.sum_congr rfl fun r _ => by ring
    change (Polynomial.evalRingHom u) _ = _
    rw [RingHom.map_det, hmap, hM_det]
    simp only [z, Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C,
      Polynomial.eval_X, Polynomial.eval_pow, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]
    linear_combination ((x 0 + u * (a * x 0)) ^ 2 + (x 1 + u * (b * x 1)) ^ 2 + (x 2 + u * (-(c_q * x 2))) ^ 2) * hx_q
  have hC := congrArg (Polynomial.mapRingHom Complex.ofRealHom) hR
  have hmapC : (Polynomial.mapRingHom Complex.ofRealHom).mapMatrix
      ((∑ r : Fin 3, x r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ) +
        (Polynomial.X : Polynomial ℝ) • (∑ r : Fin 3, z r • M r).map (Polynomial.C : ℝ →+* Polynomial ℝ)) =
      Mx.map (Polynomial.C : ℂ →+* Polynomial ℂ) + (Polynomial.X : Polynomial ℂ) • Mz.map (Polynomial.C : ℂ →+* Polynomial ℂ) := by
    apply Matrix.ext; intro i j
    simp [Mx, Mz, z, RingHom.mapMatrix_apply, Polynomial.map_sum, Polynomial.map_add, Polynomial.map_mul,
      Polynomial.map_C, Polynomial.map_X]
  rw [RingHom.map_det, hmapC] at hC
  rw [hC] at hc1
  simp only [Polynomial.coe_mapRingHom, Polynomial.map_mul, Polynomial.map_add, Polynomial.map_C,
    Polynomial.map_X, Polynomial.map_pow] at hc1
  rw [Polynomial.coeff_mul, show Finset.antidiagonal 1 = {(0, 1), (1, 0)} by decide,
    Finset.sum_pair (by decide : ((0 : ℕ), (1 : ℕ)) ≠ (1, 0))] at hc1
  simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul_X, Polynomial.coeff_C_mul_X_pow,
    Polynomial.coeff_C, Nat.zero_ne_one, Nat.one_ne_zero, OfNat.zero_ne_ofNat, OfNat.one_ne_ofNat,
    ↓reduceIte, add_zero, zero_add, zero_mul] at hc1
  have hre := congrArg Complex.re hc1
  simp only [Complex.ofRealHom_eq_coe, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
    mul_zero, sub_zero, Complex.zero_re, mul_eq_zero, OfNat.ofNat_ne_zero, false_or] at hre
  rcases hre with hsq | hφ0
  · exact hx_ne (funext fun i => by
      fin_cases i
      · exact show x 0 = 0 from (mul_eq_zero.mp (sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (a * x 0), sq_nonneg (b * x 1), sq_nonneg (c_q * x 2)]))).resolve_left (ne_of_gt ha)
      · exact show x 1 = 0 from (mul_eq_zero.mp (sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (a * x 0), sq_nonneg (b * x 1), sq_nonneg (c_q * x 2)]))).resolve_left (ne_of_gt hb)
      · exact show x 2 = 0 from (mul_eq_zero.mp (sq_eq_zero_iff.mp (by nlinarith [sq_nonneg (a * x 0), sq_nonneg (b * x 1), sq_nonneg (c_q * x 2)]))).resolve_left (ne_of_gt hc_q))
  · linarith

set_option maxHeartbeats 600000 in
/-- **R47 Lemma P / Audit #70 §4.4 / R62 §5.2 Parity Obstruction (`not_sig22OddBidegree_of_rank_ge_three`):**
Whenever `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with `H` symmetric PSD of
rank at least `3` (`H.rank = 3` or `H.rank = 4`), `Sig22OddBidegree T Q` is impossible. -/
theorem not_sig22OddBidegree_of_rank_ge_three
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : 3 ≤ H.rank) :
    ¬ Sig22OddBidegree T Q := by
  intro ⟨S, hSdet, hSQ, c, k, l, a₁, a₂, b₁, b₂, hc0, hk_prim, hl_prim, hodd_bi,
    hce1, hce2, hka, hlb, hfac⟩
  let _ : GCDMonoid (MvPolynomial (Fin 2) ℝ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 2) ℝ)
  let T' : Tensor3 ℝ 4 4 4 := fun m => leafMatrix T (S *ᵥ Pi.single m 1)
  have hT'_leaf (u : Fin 4 → ℝ) : leafMatrix T' u = leafMatrix T (S *ᵥ u) := by
    have hu : u = ∑ i : Fin 4, u i • Pi.single i 1 := by ext j; simp [Finset.sum_apply, Pi.single_apply]
    have h1 : S *ᵥ u = ∑ i : Fin 4, u i • (S *ᵥ Pi.single i 1) := by
      conv_lhs => rw [hu]; simp only [Matrix.mulVec_sum, Matrix.mulVec_smul]
    simp only [h1, T', leafMatrix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      Finset.sum_smul, Finset.smul_sum, mul_smul]
    rw [Finset.sum_comm]
  let H' : Matrix (Fin 4) (Fin 4) ℝ := Sᵀ * H * S
  have hH'sym : H'.IsSymm := by change H'ᵀ = H'; simp [H', Matrix.transpose_mul, hH.eq, Matrix.mul_assoc]
  have hH'quad (u : Fin 4 → ℝ) : u ⬝ᵥ (H' *ᵥ u) = (S *ᵥ u) ⬝ᵥ (H *ᵥ (S *ᵥ u)) := by
    dsimp [H']; rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
      Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
  have hH'psd (u : Fin 4 → ℝ) : 0 ≤ u ⬝ᵥ (H' *ᵥ u) := by rw [hH'quad]; exact hHpsd _
  have hH'det (u : Fin 4 → ℝ) : (leafMatrix T' u).det = (u 0 * u 3 - u 1 * u 2) * (u ⬝ᵥ (H' *ᵥ u)) := by
    rw [hT'_leaf, hdet, hSQ u, hH'quad]
  have hH'ker_le : Module.finrank ℝ (LinearMap.ker H'.mulVecLin) ≤ 1 := by
    have hrank' : H'.rank = H.rank := by
      have hSu : IsUnit S.det := isUnit_iff_ne_zero.mpr hSdet
      have hStu : IsUnit Sᵀ.det := isUnit_iff_ne_zero.mpr (by rw [Matrix.det_transpose]; exact hSdet)
      apply le_antisymm
      · exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
      · have hback : H = Sᵀ⁻¹ * H' * S⁻¹ := by
          simp only [H', Matrix.mul_assoc, Matrix.mul_nonsing_inv S hSu, Matrix.mul_one]
          rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul Sᵀ hStu, Matrix.one_mul]
        conv_lhs => rw [hback]
        exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
    have he := H'.mulVecLin.finrank_range_add_finrank_ker
    change H'.rank + _ = _ at he; simp only [hrank', Module.finrank_pi, Fintype.card_fin] at he; omega
  -- Pick one of 4 explicit covectors α with α₀ α₃ - α₁ α₂ ≠ 0 avoiding ker H'
  have hex_α : ∃ α : Fin 4 → ℝ, α 0 * α 3 - α 1 * α 2 ≠ 0 ∧
      ∀ u : Fin 4 → ℝ, u ≠ 0 → α ⬝ᵥ u = 0 → 0 < u ⬝ᵥ (H' *ᵥ u) := by
    by_cases hker0 : LinearMap.ker H'.mulVecLin = ⊥
    · refine ⟨![1, 0, 0, 1], by norm_num, fun u hu _ => lt_of_le_of_ne (hH'psd u) fun h0 => ?_⟩
      have hmem : u ∈ LinearMap.ker H'.mulVecLin := psd_ker_eq_zero_of_dot_zero H' hH'sym hH'psd h0.symm
      rw [hker0, Submodule.mem_bot] at hmem; exact hu hmem
    · obtain ⟨v₀, hv₀_mem, hv₀_ne⟩ : ∃ v₀ ∈ LinearMap.ker H'.mulVecLin, v₀ ≠ 0 := by
        by_contra h; push Not at h; exact hker0 (eq_bot_iff.mpr fun x hx => h x hx)
      have hker_span (u : Fin 4 → ℝ) (hu : u ∈ LinearMap.ker H'.mulVecLin) : ∃ r : ℝ, u = r • v₀ := by
        by_contra hnot
        have hli2 : LinearIndependent ℝ (![⟨v₀, hv₀_mem⟩, ⟨u, hu⟩] : Fin 2 → LinearMap.ker H'.mulVecLin) := by
          rw [Fintype.linearIndependent_iff]; intro g hg
          have hg' : g 0 • v₀ + g 1 • u = 0 := by simpa [Fin.sum_univ_two] using congrArg Subtype.val hg
          have hg1 : g 1 = 0 := by
            by_contra h1; apply hnot; refine ⟨-(g 0 / g 1), ?_⟩
            ext i; have hi := congrFun hg' i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hi ⊢
            field_simp [h1]; linarith
          have hg0 : g 0 = 0 := by
            rw [hg1, zero_smul, add_zero] at hg'; exact (smul_eq_zero.mp hg').resolve_right hv₀_ne
          intro i; fin_cases i <;> assumption
        have hdim := hli2.fintype_card_le_finrank; simp at hdim; omega
      have hα_exists : ∃ α : Fin 4 → ℝ, α 0 * α 3 - α 1 * α 2 ≠ 0 ∧ α ⬝ᵥ v₀ ≠ 0 := by
        by_contra hall; push Not at hall
        have h1 : (![1, 0, 0, 1] : Fin 4 → ℝ) ⬝ᵥ v₀ = 0 := hall ![1, 0, 0, 1] (by norm_num)
        have h2 : (![1, 0, 0, -1] : Fin 4 → ℝ) ⬝ᵥ v₀ = 0 := hall ![1, 0, 0, -1] (by norm_num)
        have h3 : (![0, 1, 1, 0] : Fin 4 → ℝ) ⬝ᵥ v₀ = 0 := hall ![0, 1, 1, 0] (by norm_num)
        have h4 : (![0, 1, -1, 0] : Fin 4 → ℝ) ⬝ᵥ v₀ = 0 := hall ![0, 1, -1, 0] (by norm_num)
        simp [dotProduct, Fin.sum_univ_four] at h1 h2 h3 h4
        exact hv₀_ne (by ext i; fin_cases i <;> simp <;> linarith)
      obtain ⟨α, hαdet, hαv₀⟩ := hα_exists
      refine ⟨α, hαdet, fun u hu hαu => lt_of_le_of_ne (hH'psd u) fun h0 => ?_⟩
      obtain ⟨r, rfl⟩ := hker_span u (psd_ker_eq_zero_of_dot_zero H' hH'sym hH'psd h0.symm)
      have hr0 : r ≠ 0 := fun hr => hu (by simp [hr])
      rw [dotProduct_smul, smul_eq_mul] at hαu
      exact mul_ne_zero hr0 hαv₀ hαu
  obtain ⟨α, hαdet, hαpos⟩ := hex_α
  -- Explicit basis B : Fin 4 × Fin 3 of Π = ker α where Q22Std|_Π = (α₀ α₃ - α₁ α₂)(x₀ x₂ - x₁²)
  let B : Matrix (Fin 4) (Fin 3) ℝ :=
    !![-α 1, -α 3, 0; α 0, α 2, 0; 0, -α 1, -α 3; 0, α 0, α 2]
  have hB_ker (x : Fin 3 → ℝ) : α ⬝ᵥ (B *ᵥ x) = 0 := by
    simp [B, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]; ring
  have hB_inj (x : Fin 3 → ℝ) (hx : B *ᵥ x = 0) : x = 0 := by
    have h0 := congrFun hx 0; have h1 := congrFun hx 1
    have h2 := congrFun hx 2; have h3 := congrFun hx 3
    simp [B, Matrix.mulVec, dotProduct, Fin.sum_univ_three] at h0 h1 h2 h3
    have hx0 : x 0 = 0 := by
      apply mul_left_cancel₀ hαdet
      linear_combination α 3 * h1 + α 2 * h0
    have hx1 : x 1 = 0 := by
      apply mul_left_cancel₀ hαdet
      linear_combination -(α 1 * h1 + α 0 * h0)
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
  let HPl : Matrix (Fin 3) (Fin 3) ℝ := Bᵀ * H' * B
  have hHPl_sym : HPl.IsSymm := by change HPlᵀ = HPl; simp [HPl, Matrix.transpose_mul, hH'sym.eq, Matrix.mul_assoc]
  have hHPl_quad (x : Fin 3 → ℝ) : x ⬝ᵥ (HPl *ᵥ x) = (B *ᵥ x) ⬝ᵥ (H' *ᵥ (B *ᵥ x)) :=
    congr_quad_fin H' B x
  have hHPl_pos (x : Fin 3 → ℝ) (hx : x ≠ 0) : 0 < x ⬝ᵥ (HPl *ᵥ x) := by
    rw [hHPl_quad]; exact hαpos (B *ᵥ x) (fun h0 => hx (hB_inj x h0)) (hB_ker x)
  let QPl : Matrix (Fin 3) (Fin 3) ℝ :=
    (α 0 * α 3 - α 1 * α 2) • !![0, 0, (2 : ℝ)⁻¹; 0, -1, 0; (2 : ℝ)⁻¹, 0, 0]
  have hQPl_sym : QPl.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [QPl]
  have hQPl_quad (x : Fin 3 → ℝ) : x ⬝ᵥ (QPl *ᵥ x) = (α 0 * α 3 - α 1 * α 2) * (x 0 * x 2 - x 1 ^ 2) := by
    simp [QPl, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
  have hQPl_det : QPl.det ≠ 0 := by
    rw [Matrix.det_smul, Matrix.det_fin_three]; norm_num [QPl]; exact hαdet
  have hQPl_pos : ∃ x : Fin 3 → ℝ, 0 < x ⬝ᵥ (QPl *ᵥ x) := by
    rcases lt_or_gt_of_ne hαdet with hlt | hgt
    · exact ⟨![0, 1, 0], by rw [hQPl_quad]; norm_num; linarith⟩
    · exact ⟨![1, 0, 1], by rw [hQPl_quad]; norm_num; linarith⟩
  have hQPl_neg : ∃ x : Fin 3 → ℝ, x ⬝ᵥ (QPl *ᵥ x) < 0 := by
    rcases lt_or_gt_of_ne hαdet with hlt | hgt
    · exact ⟨![1, 0, 1], by rw [hQPl_quad]; norm_num; linarith⟩
    · exact ⟨![0, 1, 0], by rw [hQPl_quad]; norm_num; linarith⟩
  -- Simultaneous diagonalization of HPl and QPl
  obtain ⟨P, sgn, a, b, c_q, hPdet, hsgn, ha, hb, hc_q, hPH, hPQ⟩ :=
    simultaneous_diag_posDef_indef_fin3 HPl QPl hHPl_sym hQPl_sym hHPl_pos hQPl_det hQPl_pos hQPl_neg
  let Dsgn : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![sgn, 1, 1, 1]
  have hDsgn_det : Dsgn.det = sgn := by rw [Matrix.det_diagonal]; simp [Fin.prod_univ_four]
  have hDsgn_sq : Dsgn * Dsgn = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Dsgn, Matrix.mul_apply, Fin.sum_univ_four]
    rcases hsgn with rfl | rfl <;> norm_num
  have hDsgn_adj : Dsgn.adjugate = sgn • Dsgn := by
    have h1 := Dsgn.mul_adjugate
    have h2 : Dsgn * (sgn • Dsgn) = Dsgn.det • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
      rw [Matrix.mul_smul, hDsgn_sq, hDsgn_det]
    have hDu : IsUnit Dsgn.det := isUnit_iff_ne_zero.mpr (by rw [hDsgn_det]; rcases hsgn with rfl | rfl <;> norm_num)
    calc Dsgn.adjugate = Dsgn⁻¹ * (Dsgn * Dsgn.adjugate) := by rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hDu, Matrix.one_mul]
      _ = Dsgn⁻¹ * (Dsgn * (sgn • Dsgn)) := by rw [h1, h2]
      _ = sgn • Dsgn := by rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hDu, Matrix.one_mul]
  let M : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ := fun r => Dsgn * leafMatrix T' ((B * P) *ᵥ Pi.single r 1)
  have hM_sum (x : Fin 3 → ℝ) : ∑ r : Fin 3, x r • M r = Dsgn * leafMatrix T' (B *ᵥ (P *ᵥ x)) := by
    have hx : x = ∑ r : Fin 3, x r • Pi.single r 1 := by ext i; simp [Finset.sum_apply, Pi.single_apply]
    have hBP : B *ᵥ (P *ᵥ x) = ∑ r : Fin 3, x r • ((B * P) *ᵥ Pi.single r 1) := by
      conv_lhs => rw [hx, Matrix.mulVec_mulVec]; simp only [Matrix.mulVec_sum, Matrix.mulVec_smul]
    simp only [M, hBP, leafMatrix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      Finset.sum_smul, Finset.smul_sum, mul_smul, Matrix.mul_sum, Matrix.mul_smul]
    rw [Finset.sum_comm]
  have hM_det (x : Fin 3 → ℝ) :
      (∑ r : Fin 3, x r • M r).det =
        (a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2) * (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2) := by
    rw [hM_sum, Matrix.det_mul, hDsgn_det, hH'det, hBQ, ← hQPl_quad, ← hHPl_quad]
    have h1 : (P *ᵥ x) ⬝ᵥ (QPl *ᵥ (P *ᵥ x)) = sgn * (a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2) := by
      rw [← congr_quad_fin QPl P x, hPQ]
      simp [Matrix.smul_mulVec, Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_three]; ring
    have h2 : (P *ᵥ x) ⬝ᵥ (HPl *ᵥ (P *ᵥ x)) = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 := by
      rw [← congr_quad_fin HPl P x, hPH, Matrix.one_mulVec]
      simp [dotProduct, Fin.sum_univ_three]; ring
    rw [h1, h2]
    have hs2 : sgn * sgn = 1 := by rcases hsgn with rfl | rfl <;> norm_num
    linear_combination ((a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2) * (x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2)) * hs2
  -- Define ψ₁ = P⁻¹ *ᵥ ![s², s t, t²]
  have hPu : IsUnit P.det := isUnit_iff_ne_zero.mpr hPdet
  let ver : Fin 3 → MvPolynomial (Fin 2) ℝ := ![X 0 ^ 2, X 0 * X 1, X 1 ^ 2]
  let ψ₁ : Fin 3 → MvPolynomial (Fin 2) ℝ := fun r => ∑ j : Fin 3, C (P⁻¹ r j) * ver j
  have hψ₁_deg (r : Fin 3) : (ψ₁ r).IsHomogeneous 2 := by
    refine IsWeightedHomogeneous.sum _ _ _ fun j _ => ?_
    have hv : (ver j).IsHomogeneous 2 := by
      fin_cases j
      · exact isHomogeneous_X_pow ℝ (0 : Fin 2) 2
      · exact (isHomogeneous_X ℝ (0 : Fin 2)).mul (isHomogeneous_X ℝ (1 : Fin 2))
      · exact isHomogeneous_X_pow ℝ (1 : Fin 2) 2
    exact hv.C_mul _
  -- Check kernel, surjectivity, and complex points of ψ₁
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
            refine Finset.sum_congr rfl fun j _ => by ring
        _ = X r := by
            rw [Matrix.nonsing_inv_mul P hPu, Finset.sum_eq_single r]
            · simp
            · intro k _ hkr; simp [Ne.symm hkr]
            · intro h; exact absurd (Finset.mem_univ r) h
  have hlinP_inv2 : linP_C.comp linPinv_C = RingHom.id _ :=
    MvPolynomial.ringHom_ext (fun z => by simp [linP_C, linPinv_C]) fun r => by
      simp only [RingHom.comp_apply, linP_C, linPinv_C, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C, RingHom.id_apply]
      calc ∑ j : Fin 3, C (P r j : ℂ) * ∑ k : Fin 3, C (P⁻¹ j k : ℂ) * X k
          = ∑ k : Fin 3, C (((P * P⁻¹) r k : ℝ) : ℂ) * X k := by
            simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun k _ => ?_
            simp only [Matrix.mul_apply, Complex.ofReal_sum, Complex.ofReal_mul, map_sum, map_mul, Finset.sum_mul]
            refine Finset.sum_congr rfl fun j _ => by ring
        _ = X r := by
            rw [Matrix.mul_nonsing_inv P hPu, Finset.sum_eq_single r]
            · simp
            · intro k _ hkr; simp [Ne.symm hkr]
            · intro h; exact absurd (Finset.mem_univ r) h
  have hψ₁_comp : eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) =
      (eval₂Hom C (![X 0 ^ 2, X 0 * X 1, X 1 ^ 2] : Fin 3 → MvPolynomial (Fin 2) ℂ)).comp linP_C :=
    MvPolynomial.ringHom_ext (fun z => by simp [linP_C]) fun r => by
      simp only [RingHom.comp_apply, linP_C, ψ₁, map_sum, map_mul, eval₂Hom_X', eval₂Hom_C]
      refine Finset.sum_congr rfl fun j _ => ?_
      fin_cases j <;> simp [ver]
  have hlinP_Q : linP_C (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2) =
      C ((sgn * (α 0 * α 3 - α 1 * α 2) : ℝ) : ℂ) * (X 0 * X 2 - X 1 ^ 2) := by
    apply MvPolynomial.funext; intro y
    have hcomp : (MvPolynomial.eval y).comp linP_C = MvPolynomial.eval (fun r => ∑ j : Fin 3, (P⁻¹ r j : ℂ) * y j) :=
      MvPolynomial.ringHom_ext (fun z => by simp [linP_C]) (fun r => by simp [linP_C])
    have hev_lin : MvPolynomial.eval y (linP_C (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2)) =
        MvPolynomial.eval (fun r => ∑ j : Fin 3, (P⁻¹ r j : ℂ) * y j)
          (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2) :=
      congrArg (fun g => g (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2)) hcomp
    rw [hev_lin]
    let F : MvPolynomial (Fin 3) ℝ :=
      eval₂Hom C (fun r => ∑ j : Fin 3, C (P⁻¹ r j) * X j) (C a * X 0 ^ 2 + C b * X 1 ^ 2 - C c_q * X 2 ^ 2) -
      C (sgn * (α 0 * α 3 - α 1 * α 2)) * (X 0 * X 2 - X 1 ^ 2)
    have hF0 : F = 0 := MvPolynomial.funext fun x => by
      have hPx : (P⁻¹ *ᵥ x) ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ (P⁻¹ *ᵥ x)) = x ⬝ᵥ (QPl *ᵥ x) := by
        rw [congr_quad_fin QPl P (P⁻¹ *ᵥ x), Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P hPu, Matrix.one_mulVec]
      rw [hPQ] at hPx
      set y := P⁻¹ *ᵥ x
      have h1 : y ⬝ᵥ ((sgn • Matrix.diagonal ![a, b, -c_q]) *ᵥ y) =
          sgn * (a * y 0 ^ 2 + b * y 1 ^ 2 - c_q * y 2 ^ 2) := by
        simp only [Matrix.smul_mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, Matrix.mulVec_diagonal,
          Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons]
        ring
      rw [h1, hQPl_quad] at hPx
      have hs2 : sgn * sgn = 1 := by rcases hsgn with rfl | rfl <;> norm_num
      have hPx' : a * y 0 ^ 2 + b * y 1 ^ 2 - c_q * y 2 ^ 2 =
          sgn * (α 0 * α 3 - α 1 * α 2) * (x 0 * x 2 - x 1 ^ 2) := by
        linear_combination sgn * hPx - (a * y 0 ^ 2 + b * y 1 ^ 2 - c_q * y 2 ^ 2) * hs2
      have hcompR : (MvPolynomial.eval x).comp (eval₂Hom C (fun r => ∑ j : Fin 3, C (P⁻¹ r j) * X j)) =
          MvPolynomial.eval y :=
        MvPolynomial.ringHom_ext (fun r => by simp) (fun r => by simp [y, Matrix.mulVec, dotProduct])
      have hevR : MvPolynomial.eval x (eval₂Hom C (fun r => ∑ j : Fin 3, C (P⁻¹ r j) * X j)
            (C a * X 0 ^ 2 + C b * X 1 ^ 2 - C c_q * X 2 ^ 2)) =
          MvPolynomial.eval y (C a * X 0 ^ 2 + C b * X 1 ^ 2 - C c_q * X 2 ^ 2) :=
        congrArg (fun g => g (C a * X 0 ^ 2 + C b * X 1 ^ 2 - C c_q * X 2 ^ 2)) hcompR
      dsimp only [F]; rw [map_sub, hevR]
      simp only [map_sub, map_add, map_mul, map_pow, eval_C, eval_X, map_zero]
      linarith
    have hFC := congrArg (MvPolynomial.aeval y) hF0
    simp only [F, map_sub, map_zero, sub_eq_zero] at hFC
    have hcompC : (MvPolynomial.aeval y).toRingHom.comp (eval₂Hom C (fun r => ∑ j : Fin 3, C (P⁻¹ r j) * X j)) =
        (MvPolynomial.eval (fun r => ∑ j : Fin 3, (P⁻¹ r j : ℂ) * y j)).comp (MvPolynomial.map Complex.ofRealHom) :=
      MvPolynomial.ringHom_ext (fun r => by simp) (fun r => by simp)
    have h1 := congrArg (fun g => g (C a * X 0 ^ 2 + C b * X 1 ^ 2 - C c_q * X 2 ^ 2)) hcompC
    simp only [RingHom.comp_apply, AlgHom.toRingHom_eq_coe, RingHom.coe_coe, map_sub, map_add, map_mul, map_pow,
      map_C, map_X, Complex.ofRealHom_eq_coe] at h1 hFC ⊢
    rw [← h1, hFC]; simp
  have hψ₁_ker (f : MvPolynomial (Fin 3) ℂ) :
      eval₂Hom C (fun r => (ψ₁ r).map Complex.ofRealHom) f = 0 ↔
        (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2) ∣ f := by
    rw [hψ₁_comp, RingHom.comp_apply, veronese_ker_eq_ideal]
    have hsc0 : ((sgn * (α 0 * α 3 - α 1 * α 2) : ℝ) : ℂ) ≠ 0 := by
      apply Complex.ofReal_ne_zero.mpr; apply mul_ne_zero _ hαdet; rcases hsgn with rfl | rfl <;> norm_num
    constructor
    · rintro ⟨q, hq⟩
      have h1 := congrArg linPinv_C hq
      have hinvf : linPinv_C (linP_C f) = f := congrArg (fun g => g f) hlinP_inv1
      have hinvQ : linPinv_C (X 0 * X 2 - X 1 ^ 2) =
          C ((sgn * (α 0 * α 3 - α 1 * α 2) : ℝ) : ℂ)⁻¹ * (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2) := by
        have h2 := congrArg linPinv_C hlinP_Q
        have h2' : linPinv_C (linP_C (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2)) =
            C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2 :=
          congrArg (fun g => g (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2)) hlinP_inv1
        rw [h2', map_mul, eval₂Hom_C] at h2
        have h3 := congrArg (C ((sgn * (α 0 * α 3 - α 1 * α 2) : ℝ) : ℂ)⁻¹ * ·) h2
        rw [← mul_assoc, ← map_mul, inv_mul_cancel₀ hsc0, map_one, one_mul] at h3; exact h3.symm
      rw [hinvf, map_mul, hinvQ] at h1
      exact ⟨C ((sgn * (α 0 * α 3 - α 1 * α 2) : ℝ) : ℂ)⁻¹ * linPinv_C q, by linear_combination h1⟩
    · rintro ⟨q, rfl⟩
      rw [map_mul, hlinP_Q]; exact ⟨C ((sgn * (α 0 * α 3 - α 1 * α 2) : ℝ) : ℂ) * linP_C q, by ring⟩
  have hψ₁_surj (m : ℕ) (p : MvPolynomial (Fin 2) ℝ) (hp : p.IsHomogeneous (2 * m)) :
      ∃ f : MvPolynomial (Fin 3) ℝ, f.IsHomogeneous m ∧ eval₂Hom C ψ₁ f = p := by
    obtain ⟨g, hg_hom, hg_eq⟩ := veronese_surj m p hp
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
                refine Finset.sum_congr rfl fun j _ => by ring
            _ = ver r := by
                rw [Matrix.mul_nonsing_inv P hPu, Finset.sum_eq_single r]
                · simp
                · intro k _ hkr; simp [Ne.symm hkr]
                · intro h; exact absurd (Finset.mem_univ r) h
      rw [show eval₂Hom C ψ₁ (linPinv_R g) = eval₂Hom C ver g from congrArg (fun h => h g) hcomp, hg_eq]
  have hψ₁_pts (x : Fin 3 → ℂ) (hx : (a : ℂ) * x 0 ^ 2 + (b : ℂ) * x 1 ^ 2 - (c_q : ℂ) * x 2 ^ 2 = 0) :
      ∃ z : Fin 2 → ℂ, ∀ r, MvPolynomial.aeval z (ψ₁ r) = x r := by
    let y : Fin 3 → ℂ := fun i => ∑ j : Fin 3, (P i j : ℂ) * x j
    have hy_inv (r : Fin 3) : ∑ j : Fin 3, (P⁻¹ r j : ℂ) * y j = x r := by
      simp only [y, Finset.mul_sum]; rw [Finset.sum_comm]
      calc ∑ k : Fin 3, ∑ j : Fin 3, (P⁻¹ r j : ℂ) * ((P j k : ℂ) * x k)
          = ∑ k : Fin 3, (((P⁻¹ * P) r k : ℝ) : ℂ) * x k := by
            refine Finset.sum_congr rfl fun k _ => ?_
            simp only [Matrix.mul_apply, Complex.ofReal_sum, Complex.ofReal_mul, Finset.sum_mul]
            refine Finset.sum_congr rfl fun j _ => by ring
        _ = x r := by
            rw [Matrix.nonsing_inv_mul P hPu, Finset.sum_eq_single r]
            · simp
            · intro k _ hkr; simp [Ne.symm hkr]
            · intro h; exact absurd (Finset.mem_univ r) h
    have hyQ : y 0 * y 2 - y 1 ^ 2 = 0 := by
      have h1 := congrArg (MvPolynomial.eval y) hlinP_Q
      have hcomp : (MvPolynomial.eval y).comp linP_C = MvPolynomial.eval x :=
        MvPolynomial.ringHom_ext (fun z => by simp [linP_C]) (fun r => by simp [linP_C, hy_inv r])
      have h1' := congrArg (fun g => g (C (a : ℂ) * X 0 ^ 2 + C (b : ℂ) * X 1 ^ 2 - C (c_q : ℂ) * X 2 ^ 2)) hcomp
      rw [RingHom.comp_apply] at h1'; rw [h1'] at h1
      simp only [map_sub, map_add, map_mul, map_pow, eval_C, eval_X, hx] at h1
      have hsc0 : ((sgn * (α 0 * α 3 - α 1 * α 2) : ℝ) : ℂ) ≠ 0 :=
        Complex.ofReal_ne_zero.mpr (mul_ne_zero (by rcases hsgn with rfl | rfl <;> norm_num) hαdet)
      exact (mul_eq_zero.mp h1.symm).resolve_left hsc0
    obtain ⟨z, hz0, hz1, hz2⟩ := veronese_pts_complex y hyQ
    refine ⟨z, fun r => ?_⟩
    simp only [ψ₁, map_sum, map_mul, aeval_C, Complex.coe_algebraMap]
    calc ∑ j : Fin 3, (P⁻¹ r j : ℂ) * MvPolynomial.aeval z (ver j)
        = ∑ j : Fin 3, (P⁻¹ r j : ℂ) * y j := by
          refine Finset.sum_congr rfl fun j _ => ?_; fin_cases j <;> simp [ver, hz0, hz1, hz2]
      _ = x r := hy_inv r
  -- Pull back the odd-bidegree factorization to the conic C₁ = Π ∩ Q
  let subSeg : MvPolynomial (Fin 4) ℝ →+* MvPolynomial (Fin 2) ℝ :=
    eval₂Hom C ![X 0, X 1, -(C (α 1) * X 0 + C (α 3) * X 1), C (α 0) * X 0 + C (α 2) * X 1]
  have hsubSeg_mat : subSeg.mapMatrix (∑ m : Fin 4, segreParam m • (T' m).map C) =
      ∑ r : Fin 3, ver r • (leafMatrix T' (B *ᵥ Pi.single r 1)).map C := by
    have hseg (m : Fin 4) : subSeg (segreParam m) = ∑ r : Fin 3, C (B m r) * ver r := by
      fin_cases m <;> simp [subSeg, segreParam, B, ver, Fin.sum_univ_three] <;> ring
    apply Matrix.ext; intro i j
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply, Matrix.smul_apply,
      smul_eq_mul, map_sum, map_mul, hseg, show ∀ r : ℝ, subSeg (C r) = C r from fun r => by simp [subSeg],
      leafMatrix, Finset.sum_mul, Finset.mul_sum, Matrix.mulVec, dotProduct, Pi.single_apply,
      mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun m _ => by ring
  have hM_psi1 : ∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2)) =
      Dsgn.map (C (σ := Fin 2)) * ∑ r : Fin 3, ver r • (leafMatrix T' (B *ᵥ Pi.single r 1)).map (C (σ := Fin 2)) := by
    have hM_def (r : Fin 3) : (M r).map (C (σ := Fin 2)) =
        Dsgn.map (C (σ := Fin 2)) * (leafMatrix T' ((B * P) *ᵥ Pi.single r 1)).map (C (σ := Fin 2)) := by
      simp [M, Matrix.map_mul]
    simp_rw [hM_def, ← Matrix.mul_smul, ← Matrix.mul_sum]; congr 1
    apply Matrix.ext; intro i j
    simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Matrix.map_apply, leafMatrix,
      Matrix.mulVec, dotProduct, Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
      Finset.mem_univ, ↓reduceIte, Matrix.mul_apply, ψ₁, map_sum, map_mul, Finset.sum_mul, Finset.mul_sum]
    calc ∑ r : Fin 3, ∑ x : Fin 4, ∑ y : Fin 3, ∑ k : Fin 3,
            C (P⁻¹ r k) * ver k * (C (B x y) * C (P y r) * C (T' x i j))
        = ∑ x : Fin 4, ∑ y : Fin 3, ∑ k : Fin 3, (ver k * C (B x y) * C (T' x i j)) *
            (∑ r : Fin 3, C (P y r) * C (P⁻¹ r k)) := by
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun x _ => ?_
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun y _ => ?_
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun k _ => ?_
          rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun r _ => by ring
      _ = ∑ x : Fin 4, ∑ y : Fin 3, ∑ k : Fin 3, (ver k * C (B x y) * C (T' x i j)) * C ((P * P⁻¹) y k) := by
          refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ =>
            Finset.sum_congr rfl fun k _ => by simp [Matrix.mul_apply, map_sum, map_mul]
      _ = ∑ x : Fin 4, ∑ k : Fin 3, ver k * (C (B x k) * C (T' x i j)) := by
          rw [Matrix.mul_nonsing_inv P hPu]
          refine Finset.sum_congr rfl fun x _ => ?_
          rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun k _ => ?_
          rw [Finset.sum_eq_single k]
          · simp; ring
          · intro y _ hyk; simp [hyk]
          · intro h; exact absurd (Finset.mem_univ k) h
      _ = ∑ k : Fin 3, ∑ x : Fin 4, ver k * (C (B x k) * C (T' x i j)) := Finset.sum_comm
  let c1_raw := subSeg c
  let k1_raw : Fin 4 → MvPolynomial (Fin 2) ℝ := fun i => subSeg (k i)
  let l1_raw : Fin 4 → MvPolynomial (Fin 2) ℝ := fun j => C (Dsgn j j) * subSeg (l j)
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
    have hlin2 : (-(C (α 1) * X 0 + C (α 3) * X 1) : MvPolynomial (Fin 2) ℝ).IsHomogeneous 1 := by
      rw [neg_add, ← neg_mul, ← neg_mul, ← map_neg C, ← map_neg C]
      exact ((isHomogeneous_X ℝ 0).C_mul _).add ((isHomogeneous_X ℝ 1).C_mul _)
    have hlin3 : (C (α 0) * X 0 + C (α 2) * X 1 : MvPolynomial (Fin 2) ℝ).IsHomogeneous 1 :=
      ((isHomogeneous_X ℝ 0).C_mul _).add ((isHomogeneous_X ℝ 1).C_mul _)
    have h := (((((isHomogeneous_X ℝ 0).pow (m 0)).mul ((isHomogeneous_X ℝ 1).pow (m 1))).mul
      (hlin2.pow (m 2))).mul (hlin3.pow (m 3))).C_mul (f.coeff m)
    rwa [show 1 * m 0 + 1 * m 1 + 1 * m 2 + 1 * m 3 = d₁' + d₂' by omega] at h
  have hl1_raw_deg3 (j : Fin 4) : (l1_raw j).IsHomogeneous 3 := by
    have hb3 : b₁ + b₂ = 3 := by rcases hodd_bi with ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ <;> omega
    exact (hb3 ▸ hsubSeg_hom (hlb j).1 (hlb j).2).C_mul _
  have hadj_raw (i j : Fin 4) :
      (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = (C sgn * c1_raw) * k1_raw i * l1_raw j := by
    rw [hM_psi1, Matrix.adjugate_mul_distrib, ← hsubSeg_mat, ← RingHom.map_adjugate]
    have hDadj : (Dsgn.map (C (σ := Fin 2))).adjugate = C (σ := Fin 2) sgn • Dsgn.map (C (σ := Fin 2)) := by
      have h1 := congrArg (C (σ := Fin 2)).mapMatrix hDsgn_adj
      rw [RingHom.map_adjugate] at h1
      have hL : (C (σ := Fin 2)).mapMatrix Dsgn = Dsgn.map (C (σ := Fin 2)) := rfl
      have hR : (C (σ := Fin 2)).mapMatrix (sgn • Dsgn) = C (σ := Fin 2) sgn • Dsgn.map (C (σ := Fin 2)) := by
        apply Matrix.ext; intro u v; simp [RingHom.mapMatrix_apply, map_mul]
      rw [hL, hR] at h1; exact h1
    rw [hDadj, Matrix.mul_smul, Matrix.smul_apply, Matrix.mul_apply]
    rw [Finset.sum_eq_single j]
    · simp only [T', RingHom.mapMatrix_apply, Matrix.map_apply, hfac i j, map_mul, c1_raw, k1_raw, l1_raw,
        smul_eq_mul]; ring
    · intro r _ hrj; simp [Dsgn, hrj]
    · intro h; exact absurd (Finset.mem_univ j) h
  -- On ℝ² \ {0}, l1_raw never vanishes (because adj(M(ψ₁(s, t))) ≠ 0!)
  have hl1_raw_nz (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) : ∃ j : Fin 4, MvPolynomial.eval ![s, t] (l1_raw j) ≠ 0 := by
    let x : Fin 3 → ℝ := fun r => MvPolynomial.eval ![s, t] (ψ₁ r)
    have hx_ver : P *ᵥ x = ![s ^ 2, s * t, t ^ 2] := by
      ext i; simp only [Matrix.mulVec, dotProduct, x, ψ₁, map_sum, map_mul, eval_C]
      calc ∑ j : Fin 3, P i j * ∑ k : Fin 3, P⁻¹ j k * MvPolynomial.eval ![s, t] (ver k)
          = ∑ k : Fin 3, (P * P⁻¹) i k * MvPolynomial.eval ![s, t] (ver k) := by
            simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun k _ => by simp [Matrix.mul_apply, Finset.sum_mul, mul_assoc]
        _ = MvPolynomial.eval ![s, t] (ver i) := by rw [Matrix.mul_nonsing_inv P hPu]; simp [Matrix.one_apply]
        _ = (![s ^ 2, s * t, t ^ 2] : Fin 3 → ℝ) i := by fin_cases i <;> simp [ver]
    have hx_ne : x ≠ 0 := fun h0 => by
      rw [h0, Matrix.mulVec_zero] at hx_ver
      rcases hst with hs | ht
      · exact pow_ne_zero 2 hs (by simpa using (congrFun hx_ver 0).symm)
      · exact pow_ne_zero 2 ht (by simpa using (congrFun hx_ver 2).symm)
    have hx_q : a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2 = 0 := by
      have h1 : x ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ x) = (P *ᵥ x) ⬝ᵥ (QPl *ᵥ (P *ᵥ x)) := by
        rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
      rw [hPQ, hQPl_quad, hx_ver] at h1
      simp only [Matrix.smul_mulVec, Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_three,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
        Pi.smul_apply, smul_eq_mul] at h1
      have h0 : sgn * (a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2) = 0 := by linear_combination h1
      exact (mul_eq_zero.mp h0).resolve_left (by rcases hsgn with rfl | rfl <;> norm_num)
    have hadj_ne : (∑ r : Fin 3, x r • M r).adjugate ≠ 0 :=
      adj_ne_zero_on_plane_conic M a b c_q ha hb hc_q hM_det x hx_ne hx_q
    obtain ⟨i₀, j₀, h0⟩ : ∃ i₀ j₀, (∑ r : Fin 3, x r • M r).adjugate i₀ j₀ ≠ 0 := by
      classical
      by_contra h; push Not at h; exact hadj_ne (Matrix.ext h)
    refine ⟨j₀, fun hl0 => h0 ?_⟩
    have hev := congrArg (MvPolynomial.eval ![s, t]) (hadj_raw i₀ j₀)
    have hmat : (MvPolynomial.eval ![s, t]).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) = ∑ r : Fin 3, x r • M r := by
      apply Matrix.ext; intro u v; simp [x, RingHom.mapMatrix_apply, Matrix.sum_apply]
    have h1 := congrFun (congrFun (RingHom.map_adjugate (MvPolynomial.eval ![s, t]) (∑ r : Fin 3, ψ₁ r • (M r).map C)) i₀) j₀
    rw [hmat] at h1
    rw [← h1, show ((MvPolynomial.eval ![s, t]).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate) i₀ j₀ =
      MvPolynomial.eval ![s, t] ((∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i₀ j₀) from rfl, hev, map_mul, map_mul, hl0, mul_zero]
  -- Extract gcd of l1_raw: its degree is even since it has no nonzero real root, leaving primitive l₁ of odd degree!
  set h₁ := gcd4' l1_raw
  have hh₁_nz (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) : MvPolynomial.eval ![s, t] h₁ ≠ 0 := fun h0 => by
    obtain ⟨j, hj⟩ := hl1_raw_nz s t hst
    obtain ⟨q, hq⟩ := gcd4'_dvd l1_raw j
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
      have := isHomogeneous_unique' hh₁_ne0 hra hh₁_hom
      rwa [show d₁ = db by omega]
  have hl₁_nz (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) : ∃ j : Fin 4, MvPolynomial.eval ![s, t] (l₁ j) ≠ 0 := by
    obtain ⟨j, hj⟩ := hl1_raw_nz s t hst
    exact ⟨j, fun h0 => hj (by rw [hl₁_eq j, map_mul, h0, mul_zero])⟩
  have hadj₁ (i j : Fin 4) :
      (∑ r : Fin 3, ψ₁ r • (M r).map C).adjugate i j = (C sgn * c1_raw * h₁) * k1_raw i * l₁ j := by
    rw [hadj_raw i j, hl₁_eq j]; ring
  have hM_psi1_det : (∑ r : Fin 3, ψ₁ r • (M r).map C).det = 0 := MvPolynomial.funext fun z => by
    have hmap : (MvPolynomial.eval z).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map C) =
        ∑ r : Fin 3, MvPolynomial.eval z (ψ₁ r) • M r := by
      apply Matrix.ext; intro u v; simp [RingHom.mapMatrix_apply, Matrix.sum_apply]
    rw [RingHom.map_det, hmap, hM_det, map_zero]
    let x : Fin 3 → ℝ := fun r => MvPolynomial.eval z (ψ₁ r)
    have hx_ver : P *ᵥ x = ![z 0 ^ 2, z 0 * z 1, z 1 ^ 2] := by
      ext i; simp only [Matrix.mulVec, dotProduct, x, ψ₁, map_sum, map_mul, eval_C]
      calc ∑ j : Fin 3, P i j * ∑ k : Fin 3, P⁻¹ j k * MvPolynomial.eval z (ver k)
          = ∑ k : Fin 3, (P * P⁻¹) i k * MvPolynomial.eval z (ver k) := by
            simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun k _ => by simp [Matrix.mul_apply, Finset.sum_mul, mul_assoc]
        _ = MvPolynomial.eval z (ver i) := by rw [Matrix.mul_nonsing_inv P hPu]; simp [Matrix.one_apply]
        _ = (![z 0 ^ 2, z 0 * z 1, z 1 ^ 2] : Fin 3 → ℝ) i := by fin_cases i <;> simp [ver]
    have h1 : x ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ x) = (P *ᵥ x) ⬝ᵥ (QPl *ᵥ (P *ᵥ x)) := by
      rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
    rw [hPQ, hQPl_quad, hx_ver] at h1
    simp only [Matrix.smul_mulVec, Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_three,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
      Pi.smul_apply, smul_eq_mul] at h1
    have h0 : a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2 = 0 :=
      (mul_eq_zero.mp (show sgn * (a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2) = 0 by linear_combination h1)).resolve_left
        (by rcases hsgn with rfl | rfl <;> norm_num)
    simp [x, h0]
  have hl₁_ann : l₁ ᵥ* (∑ r : Fin 3, ψ₁ r • (M r).map C) = 0 := by
    have hex_adj : ∃ i₀ j₀, (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate i₀ j₀ ≠ 0 := by
      apply Classical.byContradiction
      intro h; push Not at h
      have hadj0 : (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate = 0 := Matrix.ext h
      let x : Fin 3 → ℝ := fun r => MvPolynomial.eval ![1, 0] (ψ₁ r)
      have hx_ver : P *ᵥ x = ![1, 0, 0] := by
        ext i; simp only [Matrix.mulVec, dotProduct, x, ψ₁, map_sum, map_mul, eval_C]
        calc ∑ j : Fin 3, P i j * ∑ k : Fin 3, P⁻¹ j k * MvPolynomial.eval ![1, 0] (ver k)
            = ∑ k : Fin 3, (P * P⁻¹) i k * MvPolynomial.eval ![1, 0] (ver k) := by
              simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
              refine Finset.sum_congr rfl fun k _ => by simp [Matrix.mul_apply, Finset.sum_mul, mul_assoc]
          _ = MvPolynomial.eval ![1, 0] (ver i) := by rw [Matrix.mul_nonsing_inv P hPu]; simp [Matrix.one_apply]
          _ = (![1, 0, 0] : Fin 3 → ℝ) i := by fin_cases i <;> simp [ver]
      have hx_ne : x ≠ 0 := fun h0 => by
        rw [h0, Matrix.mulVec_zero] at hx_ver; have := congrFun hx_ver 0; norm_num at this
      have hx_q : a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2 = 0 := by
        have h1 : x ⬝ᵥ ((Pᵀ * QPl * P) *ᵥ x) = (P *ᵥ x) ⬝ᵥ (QPl *ᵥ (P *ᵥ x)) := by
          rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
        rw [hPQ, hQPl_quad, hx_ver] at h1
        simp only [Matrix.smul_mulVec, Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
          Pi.smul_apply, smul_eq_mul] at h1
        exact (mul_eq_zero.mp (show sgn * (a * x 0 ^ 2 + b * x 1 ^ 2 - c_q * x 2 ^ 2) = 0 by linear_combination h1)).resolve_left
          (by rcases hsgn with rfl | rfl <;> norm_num)
      have hev := congrArg (MvPolynomial.eval (![1, 0] : Fin 2 → ℝ)).mapMatrix hadj0
      have hmat : (MvPolynomial.eval (![1, 0] : Fin 2 → ℝ)).mapMatrix (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))) = ∑ r : Fin 3, x r • M r := by
        apply Matrix.ext; intro u v; simp [x, RingHom.mapMatrix_apply, Matrix.sum_apply]
      rw [RingHom.map_adjugate, hmat, map_zero] at hev
      exact adj_ne_zero_on_plane_conic M a b c_q ha hb hc_q hM_det x hx_ne hx_q hev
    obtain ⟨i₀, j₀, h0⟩ := hex_adj
    have hck0 : C sgn * c1_raw * h₁ * k1_raw i₀ ≠ 0 := by
      intro hz; apply h0; rw [hadj₁ i₀ j₀, hz, zero_mul]
    funext m; apply mul_left_cancel₀ hck0
    have hm := congrFun (congrFun (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate_mul i₀) m
    rw [hM_psi1_det, zero_smul] at hm
    change (C sgn * c1_raw * h₁ * k1_raw i₀) *
        (∑ j : Fin 4, l₁ j * (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))) j m) =
      (C sgn * c1_raw * h₁ * k1_raw i₀) * 0
    rw [mul_zero, Finset.mul_sum]
    have hm' : ∑ j : Fin 4, (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))).adjugate i₀ j *
        (∑ r : Fin 3, ψ₁ r • (M r).map (C (σ := Fin 2))) j m = 0 := hm
    rw [← hm']
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hadj₁ i₀ j]; ring
  exact plane_odd_cokernel_impossible M a b c_q ha hb hc_q hM_det ψ₁ hψ₁_deg hψ₁_ker hψ₁_surj hψ₁_pts
    (C sgn * c1_raw * h₁) k1_raw l₁ d₁ hd₁_odd hl₁_prim hl₁_hom hl₁_nz hadj₁ hl₁_ann

/-- **Unconditional R2 `rank Φ = 3` Closure (`r2_rankThree_cofactor_unconditional_hasRankLe_eight`):**
Whenever `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with `Q` symmetric of
split signature `(2, 2)`, `H` symmetric PSD of rank `3`, and no real rank-2 point on `Q`,
**`HasRankLe T 8`** holds unconditionally with zero `Sig22OddBidegree` caveat. -/
theorem r2_rankThree_cofactor_unconditional_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h22 : IsSignature22 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hno_r2 : ∀ p : Fin 4 → ℝ, p ≠ 0 → p ⬝ᵥ (Q *ᵥ p) = 0 → (leafMatrix T p).rank ≠ 2) :
    HasRankLe T 8 :=
  r2_rankThree_cofactor_of_no_odd_bidegree_hasRankLe_eight T Q H hdet hQ h22 hH hHpsd hHrank hno_r2
    (not_sig22OddBidegree_of_rank_ge_three T Q H hdet hH hHpsd (by omega))

/-- **Unconditional R2 `rank Φ = 3` Closure relative to R43 Theorem 1:**
Discharges both real rank-2 points on `Q` (via R62 Lemma 5.1 + R43 Theorem 1) and
`Sig22OddBidegree` (via `not_sig22OddBidegree_of_rank_ge_three`). -/
theorem r2_rankThree_cofactor_of_r43Thm1_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h22 : IsSignature22 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hR43Thm1 : ∀ (U : Tensor3 ℝ 4 4 4) (P : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ),
      P ∈ Submodule.span ℝ (Set.range U) → P.rank = 2 → k ≠ 0 → P *ᵥ k = 0 →
      (∀ X ∈ Submodule.span ℝ (Set.range U), X *ᵥ k ∈ LinearMap.range P.mulVecLin) →
      HasRankLe U 8) : HasRankLe T 8 := by
  have hQdet : Q.det ≠ 0 := by
    obtain ⟨P, _, hPQ⟩ := h22; intro h0
    have h1 := congrArg Matrix.det hPQ
    simp [Matrix.det_mul, Matrix.det_transpose, h0, Matrix.det_diagonal, Fin.prod_univ_four] at h1
  by_cases hr2 : ∃ p : Fin 4 → ℝ, p ≠ 0 ∧ p ⬝ᵥ (Q *ᵥ p) = 0 ∧ (leafMatrix T p).rank = 2
  · obtain ⟨p, hp0, hpQ, hprk⟩ := hr2
    rcases r2_lemma51_of_det_ne_zero T Q H p hdet hQ hQdet hp0 hpQ hH hHpsd hprk with
      ⟨hmem, hrk, k, hk0, hPk, hVk⟩ | ⟨hmem, hrk, l, hl0, hPl, hVl⟩
    · exact hR43Thm1 T (leafMatrix T p) k hmem hrk hk0 hPk hVk
    · exact hasRankLe_transpose
        (hR43Thm1 (fun k => (T k)ᵀ) (leafMatrix T p)ᵀ l hmem hrk hl0 hPl hVl)
  · push Not at hr2
    exact r2_rankThree_cofactor_unconditional_hasRankLe_eight T Q H hdet hQ h22 hH hHpsd hHrank hr2

end Maxrank444.Real
