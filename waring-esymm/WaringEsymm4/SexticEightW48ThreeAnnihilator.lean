module

public import WaringEsymm4.SexticEightFourLayerShadow
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.RingTheory.Ideal.Quotient.Defs
public import Mathlib.Data.Matrix.Basic
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.Data.Finset.Powerset
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RingTheory.MvPolynomial.IrreducibleQuadratic
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

@[expose] public section

/-!
# W48 Three-Annihilator Theorem, Six-Variable Instantiation, and Hyperplane Colon Bound

Formalizes the audited Astra W48 Three-Annihilator Theorem (REPORT.md §§1–4):
1. **General Three-Annihilator Lemma (§2.1)** over any field `K`: under `(H1)` (`NoLinearSyzygies`)
   and `(H2)` (`KoszulQuadraticSyzygies`), every homogeneous quadric `q ∉ span K (Set.range g)` has
   `Module.finrank K (linearAnnihilator g q) ≤ 2` and `n - 2 ≤ Module.finrank K (range (mulByQ g q))`.
2. **Concrete Six-Variable Instantiation (§2.2)** over any `[Field K] [CharZero K]` (`ℚ`, `ℂ`, …):
   `(X₀², …, X₅², H)` satisfies `(H1)` and `(H2)` by direct monomial-coefficient elimination, yielding
   `dim Ann₁(q) ≤ 2` and `4 ≤ dim (S₁ · q)` with exact sharpness at `q = X₀ X₁`.
3. **Dualized Hyperplane Colon Bound & Full Shadow (§1, §2.3, §4.1)**: in the six-variable
   squarefree algebra with 14-dimensional kernels `W₆ = ker(Z² : D₃ → D₅)` and `V₆ = ker(Z² : D₄ → D₆)`,
   every nonzero `ψ : V₆ →ₗ[K] K` has `dim colonW6 ψ ≤ 10`, hence every `U ≤ W₆` with `dim U ≥ 11`
   has full shadow `shadowW6 U = V₆` (`s_W^K(k) = 14` for `11 ≤ k ≤ 14`).
4. **Connection to `WaringEsymm4.SexticEightFourLayerShadow` (§3, §6)**: replacing `sW 11 = 13`
   and `sW 12 = 13` with `14` raises `L` to `≥ 45` for all tuples with `p₀ + p₁ + d ≥ 35`, excluding
   `(31, 35, 43)`, `(31, 35, 44)`, and `(32, 36, 44)`.
-/

namespace WaringEsymm4.SexticEightW48ThreeAnnihilator

open MvPolynomial Finset
open scoped BigOperators

/-! ### Section 1: General Three-Annihilator Lemma (§2.1) -/

section General

variable {K : Type*} [Field K] {n m : ℕ}

/-- Hypothesis (H1): `g` admits no nonzero syzygies with homogeneous linear coefficients. -/
def NoLinearSyzygies (g : Fin m → MvPolynomial (Fin n) K) : Prop :=
  ∀ A : Fin m → MvPolynomial (Fin n) K,
    (∀ i, (A i).IsHomogeneous 1) → (∑ i, A i * g i = 0) → A = 0

/-- Hypothesis (H2): every homogeneous quadratic syzygy of `g` is a skew-symmetric constant
linear combination of the generators (i.e., of Koszul relations `g j • e_i - g i • e_j`). -/
def KoszulQuadraticSyzygies (g : Fin m → MvPolynomial (Fin n) K) : Prop :=
  ∀ B : Fin m → MvPolynomial (Fin n) K,
    (∀ i, (B i).IsHomogeneous 2) → (∑ i, B i * g i = 0) →
      ∃ Kmat : Matrix (Fin m) (Fin m) K,
        Kmat.transpose = -Kmat ∧ ∀ i, B i = ∑ j, C (Kmat i j) * g j

/-- The `K`-subspace `{ℓ ∈ S₁ | ℓ * q ∈ Ideal.span (Set.range g)}`. -/
def linearAnnihilator (g : Fin m → MvPolynomial (Fin n) K) (q : MvPolynomial (Fin n) K) :
    Submodule K (MvPolynomial (Fin n) K) where
  carrier := {ℓ | ℓ.IsHomogeneous 1 ∧ ℓ * q ∈ Ideal.span (Set.range g)}
  zero_mem' := ⟨isHomogeneous_zero _ _ 1, by simp⟩
  add_mem' := by rintro _ _ ⟨ha1, ha2⟩ ⟨hb1, hb2⟩; exact ⟨ha1.add hb1, by rw [add_mul]; exact Ideal.add_mem _ ha2 hb2⟩
  smul_mem' := by
    rintro c _ ⟨ha1, ha2⟩
    exact ⟨(homogeneousSubmodule (Fin n) K 1).smul_mem c ha1,
      by rw [smul_eq_C_mul, mul_assoc]; exact Ideal.mul_mem_left _ (C c) ha2⟩

/-- Multiplication by `q` from `S₁` into `S / Ideal.span (Set.range g)`. -/
noncomputable def mulByQ (g : Fin m → MvPolynomial (Fin n) K) (q : MvPolynomial (Fin n) K) :
    homogeneousSubmodule (Fin n) K 1 →ₗ[K] MvPolynomial (Fin n) K ⧸ Ideal.span (Set.range g) where
  toFun ℓ := Ideal.Quotient.mk (Ideal.span (Set.range g)) (ℓ.1 * q)
  map_add' a b := by change Ideal.Quotient.mk _ ((a.1 + b.1) * q) = _; rw [add_mul, map_add]
  map_smul' c a := by
    change Ideal.Quotient.mk _ ((c • a.1) * q) = c • Ideal.Quotient.mk _ (a.1 * q)
    rw [smul_mul_assoc]
    exact map_smul (Ideal.Quotient.mkₐ K (Ideal.span (Set.range g))) c (a.1 * q)

private lemma homogeneousComponent_mul_of_isHomogeneous {d k : ℕ} (hdk : d ≤ k)
    (f g : MvPolynomial (Fin n) K) (hg : g.IsHomogeneous d) :
    homogeneousComponent k (f * g) = homogeneousComponent (k - d) f * g := by
  ext e; rw [coeff_homogeneousComponent]
  by_cases he : Finsupp.degree e = k
  · simp only [he, ↓reduceIte, coeff_mul]
    refine Finset.sum_congr rfl fun ⟨a, b⟩ hab => ?_
    rw [coeff_homogeneousComponent]
    by_cases hgb : g.coeff b = 0
    · simp [hgb]
    · have hb : Finsupp.degree b = d := by by_contra hne; exact hgb (hg.coeff_eq_zero hne)
      have hsum : Finsupp.degree a + Finsupp.degree b = Finsupp.degree e := by
        rw [← map_add, Finset.mem_antidiagonal.mp hab]
      have ha : Finsupp.degree a = k - d := by omega
      simp [ha]
  · simp only [he, ↓reduceIte]
    have hh : (homogeneousComponent (k - d) f * g).IsHomogeneous k := by
      have := (homogeneousComponent_isHomogeneous (k - d) f).mul hg; rwa [Nat.sub_add_cancel hdk] at this
    exact (hh.coeff_eq_zero he).symm

/-- Homogeneous lift of a degree-`k` element of `Ideal.span (Set.range g)`. -/
theorem homogeneous_ideal_span_lift {d k : ℕ} (hdk : d ≤ k)
    {g : Fin m → MvPolynomial (Fin n) K} (hg : ∀ i, (g i).IsHomogeneous d)
    {p : MvPolynomial (Fin n) K} (hp : p.IsHomogeneous k)
    (hmem : p ∈ Ideal.span (Set.range g)) :
    ∃ A : Fin m → MvPolynomial (Fin n) K, (∀ i, (A i).IsHomogeneous (k - d)) ∧ p = ∑ i, A i * g i := by
  rw [Ideal.mem_span_range_iff_exists_fun] at hmem
  obtain ⟨f, hf⟩ := hmem
  refine ⟨fun i => homogeneousComponent (k - d) (f i),
    fun i => homogeneousComponent_isHomogeneous (k - d) (f i), ?_⟩
  rw [← homogeneousComponent_eq_self hp, ← hf, map_sum]
  exact Finset.sum_congr rfl fun i _ => homogeneousComponent_mul_of_isHomogeneous hdk (f i) (g i) (hg i)

/-- A homogeneous quadric lies in `Ideal.span (Set.range g)` iff it lies in `Submodule.span K (Set.range g)`. -/
theorem homogeneous_quadric_mem_ideal_iff_mem_span
    {g : Fin m → MvPolynomial (Fin n) K} (hg : ∀ i, (g i).IsHomogeneous 2)
    {q : MvPolynomial (Fin n) K} (hq : q.IsHomogeneous 2) :
    q ∈ Ideal.span (Set.range g) ↔ q ∈ Submodule.span K (Set.range g) := by
  constructor
  · intro hmem
    obtain ⟨A, hA, hqeq⟩ := homogeneous_ideal_span_lift (le_refl 2) hg hq hmem
    rw [hqeq]
    refine Submodule.sum_mem _ fun i _ => ?_
    rw [totalDegree_eq_zero_iff_eq_C.mp (Nat.eq_zero_of_le_zero (hA i).totalDegree_le), ← smul_eq_C_mul]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  · intro hspan
    exact Submodule.span_induction (fun _ hx => Ideal.subset_span hx) (Ideal.zero_mem _)
      (fun _ _ _ _ ha hb => Ideal.add_mem _ ha hb)
      (fun c _ _ hx => by rw [smul_eq_C_mul]; exact Ideal.mul_mem_left _ (C c) hx) hspan

private lemma linear_dvd_linear {f a : MvPolynomial (Fin n) K}
    (hf : f.IsHomogeneous 1) (hf0 : f ≠ 0) (ha : a.IsHomogeneous 1)
    (h : f ∣ a) : ∃ c : K, a = C c * f := by
  obtain ⟨r, rfl⟩ := h
  by_cases hr : r = 0
  · exact ⟨0, by simp [hr]⟩
  have hd := totalDegree_mul_of_isDomain hf0 hr
  have hl := ha.totalDegree_le
  have hfdeg := hf.totalDegree hf0
  refine ⟨r.coeff 0, ?_⟩
  conv_lhs => rw [totalDegree_eq_zero_iff_eq_C.mp (by omega : r.totalDegree = 0)]
  ring

/-- Two linearly independent homogeneous linear forms are coprime in `MvPolynomial (Fin n) K`. -/
theorem independent_linear_dvd {r : ℕ}
    {l : Fin r → MvPolynomial (Fin n) K} (hl : LinearIndependent K l)
    (hh : ∀ i, (l i).IsHomogeneous 1) {a b : Fin r} (hab : a ≠ b)
    {u v : MvPolynomial (Fin n) K} (hu : u.IsHomogeneous 1)
    (h : l b * u = l a * v) : ∃ c : K, u = C c * l a := by
  have hi : Irreducible (l a) := by
    apply irreducible_of_totalDegree_eq_one ((hh a).totalDegree (hl.ne_zero a))
    intro x hx; by_contra hn
    have hx0 : x = 0 := by simpa only [isUnit_iff_ne_zero, not_not] using hn
    exact hl.ne_zero a (by ext d; simpa [hx0] using hx d)
  rcases hi.prime.dvd_or_dvd ⟨v, h⟩ with hb | hu'
  · obtain ⟨c, hc⟩ := linear_dvd_linear (hh a) (hl.ne_zero a) (hh b) hb
    have hcz : c = 0 := by
      by_contra hne
      exact hab (hl.eq_of_smul_apply_eq_smul_apply c 1 a b hne (by simpa [smul_eq_C_mul] using hc.symm))
    exact (hl.ne_zero b (by simpa [hcz] using hc)).elim
  · exact linear_dvd_linear (hh a) (hl.ne_zero a) hu hu'

/-- Basis isomorphism `(Fin n → K) ≃ₗ[K] homogeneousSubmodule (Fin n) K 1`. -/
noncomputable def linearFormEquiv (n : ℕ) (K : Type*) [Field K] :
    (Fin n → K) ≃ₗ[K] homogeneousSubmodule (Fin n) K 1 where
  toFun a := ⟨∑ i : Fin n, C (a i) * X i,
    Submodule.sum_mem _ fun i _ => by
      rw [← smul_eq_C_mul]; exact (homogeneousSubmodule (Fin n) K 1).smul_mem (a i) (isHomogeneous_X K i)⟩
  invFun f i := f.1.coeff (Finsupp.single i 1)
  map_add' _ _ := by ext e; simp [map_add, add_mul, Finset.sum_add_distrib]
  map_smul' _ _ := by ext e; simp [map_mul, Finset.mul_sum, smul_eq_C_mul, mul_assoc]
  left_inv a := by ext i; simp [coeff_C_mul, coeff_X, Finsupp.single_left_inj (by decide : (1 : ℕ) ≠ 0)]
  right_inv f := by
    ext e
    change (∑ i : Fin n, C (f.1.coeff (Finsupp.single i 1)) * X i).coeff e = f.1.coeff e
    rw [coeff_sum]; simp only [coeff_C_mul, coeff_X]
    by_cases he : Finsupp.degree e = 1
    · have hne : e.support.Nonempty := by
        by_contra h; rw [Finset.not_nonempty_iff_eq_empty] at h
        have h0 : Finsupp.degree e = 0 := by rw [Finsupp.degree_apply, h, Finset.sum_empty]
        omega
      obtain ⟨j, hj⟩ := hne
      have hj1 : e j = 1 := by
        have hpos : 1 ≤ e j := Nat.one_le_iff_ne_zero.mpr (Finsupp.mem_support_iff.mp hj)
        have hle : e j ≤ Finsupp.degree e := by
          rw [Finsupp.degree_apply]; exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) hj
        omega
      have heq : e = Finsupp.single j 1 := by
        ext k; by_cases hkj : k = j
        · subst hkj; simp [hj1]
        · rw [Finsupp.single_eq_of_ne hkj]; by_contra hk0
          have h2 : e k + e j ≤ Finsupp.degree e := by
            rw [Finsupp.degree_apply]
            have := Finset.sum_le_sum_of_subset (f := fun x => e x)
              (show ({k, j} : Finset (Fin n)) ⊆ e.support by
                intro x hx; rcases Finset.mem_insert.mp hx with rfl | hx'
                · exact Finsupp.mem_support_iff.mpr hk0
                · exact Finset.mem_singleton.mp hx' ▸ hj)
            simpa [Finset.sum_pair hkj] using this
          have : 1 ≤ e k := Nat.one_le_iff_ne_zero.mpr hk0; omega
      subst heq; simp [Finsupp.single_left_inj (by decide : (1 : ℕ) ≠ 0)]
    · rw [Finset.sum_eq_zero]
      · exact (f.2.coeff_eq_zero he).symm
      · intro i _; split_ifs with h
        · exfalso; apply he; rw [← h, Finsupp.degree_single]
        · ring

theorem finrank_homogeneousSubmodule_one (n : ℕ) (K : Type*) [Field K] :
    Module.finrank K (homogeneousSubmodule (Fin n) K 1) = n := by
  rw [← (linearFormEquiv n K).finrank_eq, Module.finrank_pi, Fintype.card_fin]

private lemma finiteDimensional_linearAnnihilator (g : Fin m → MvPolynomial (Fin n) K)
    (q : MvPolynomial (Fin n) K) : FiniteDimensional K (linearAnnihilator g q) := by
  have := (linearFormEquiv n K).finiteDimensional
  have hle : linearAnnihilator g q ≤ homogeneousSubmodule (Fin n) K 1 := fun _ h => h.1
  exact FiniteDimensional.of_injective (Submodule.inclusion hle) (Submodule.inclusion_injective hle)

/-- Core Three-Annihilator Lemma: three linearly independent linear annihilators of a homogeneous
quadric `q` force `q ∈ Submodule.span K (Set.range g)`. -/
theorem three_annihilator_mem_span
    {g : Fin m → MvPolynomial (Fin n) K} (hg : ∀ i, (g i).IsHomogeneous 2)
    (h1 : NoLinearSyzygies g) (h2 : KoszulQuadraticSyzygies g)
    {q : MvPolynomial (Fin n) K} (hq : q.IsHomogeneous 2)
    {l : Fin 3 → MvPolynomial (Fin n) K} (hl : LinearIndependent K l)
    (hmem : ∀ k, l k ∈ linearAnnihilator g q) :
    q ∈ Submodule.span K (Set.range g) := by
  have hh : ∀ k, (l k).IsHomogeneous 1 := fun k => (hmem k).1
  choose A hA he using fun k =>
    homogeneous_ideal_span_lift (by decide : 2 ≤ 3) hg ((hh k).mul hq) (hmem k).2
  have hC : ∀ a b : Fin 3, ∃ Kmat : Matrix (Fin m) (Fin m) K,
      ∀ i, l b * A a i - l a * A b i = ∑ j, C (Kmat i j) * g j := fun a b => by
    have hsyz : ∑ i, (l b * A a i - l a * A b i) * g i = 0 := by
      simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum]
      rw [← he a, ← he b]; ring
    obtain ⟨Kmat, _, hK⟩ := h2 _ (fun i => ((hh b).mul (hA a i)).sub ((hh a).mul (hA b i))) hsyz
    exact ⟨Kmat, hK⟩
  obtain ⟨U, hU⟩ := hC 0 1; obtain ⟨V, hV⟩ := hC 0 2; obtain ⟨T, hT⟩ := hC 1 2
  have hz : ∀ i j, C (U i j) * l 2 - C (V i j) * l 1 + C (T i j) * l 0 = 0 := fun i => by
    have hlin : (fun j => C (U i j) * l 2 - C (V i j) * l 1 + C (T i j) * l 0) = 0 := by
      apply h1
      · intro j
        have hs : ∀ (c : K) (k : Fin 3), (C c * l k).IsHomogeneous 1 := fun c k => by
          rw [← smul_eq_C_mul]; exact (homogeneousSubmodule (Fin n) K 1).smul_mem c (hh k)
        exact ((hs _ 2).sub (hs _ 1)).add (hs _ 0)
      · have hrow : (∑ j, (C (U i j) * l 2 - C (V i j) * l 1 + C (T i j) * l 0) * g j) =
            l 2 * (∑ j, C (U i j) * g j) - l 1 * (∑ j, C (V i j) * g j) + l 0 * (∑ j, C (T i j) * g j) := by
          simp only [add_mul, sub_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum]
          congr 1 <;> [congr 1; skip] <;> exact Finset.sum_congr rfl fun _ _ => by ring
        rw [hrow, ← hU i, ← hV i, ← hT i]; ring
    exact fun j => congr_fun hlin j
  have hU0 : ∀ i j, U i j = 0 := fun i j =>
    (Fintype.linearIndependent_iff.mp hl ![T i j, -V i j, U i j] (by
      have hzj := hz i j
      simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, smul_eq_C_mul, map_neg]
      linear_combination hzj)) 2
  choose c hc using fun i => independent_linear_dvd hl hh (by decide : (0 : Fin 3) ≠ 1) (hA 0 i)
    (sub_eq_zero.mp (by simpa [hU0] using hU i))
  have hqeq : q = ∑ i, C (c i) * g i :=
    mul_left_cancel₀ (hl.ne_zero 0) (by rw [he 0, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by rw [hc i]; ring)
  rw [hqeq]
  exact Submodule.sum_mem _ fun i _ => by rw [← smul_eq_C_mul]; exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)

/-- **General Three-Annihilator Theorem (§2.1)**: Under (H1) and (H2), any homogeneous quadric
`q ∉ Submodule.span K (Set.range g)` has `Module.finrank K (linearAnnihilator g q) ≤ 2`. -/
theorem three_annihilator_finrank_le_two
    {g : Fin m → MvPolynomial (Fin n) K} (hg : ∀ i, (g i).IsHomogeneous 2)
    (h1 : NoLinearSyzygies g) (h2 : KoszulQuadraticSyzygies g)
    {q : MvPolynomial (Fin n) K} (hq : q.IsHomogeneous 2)
    (hq_not : q ∉ Submodule.span K (Set.range g)) :
    Module.finrank K (linearAnnihilator g q) ≤ 2 := by
  have := finiteDimensional_linearAnnihilator g q
  by_contra hgt
  have h3 : 3 ≤ Module.finrank K (linearAnnihilator g q) := by omega
  let b := Module.finBasis K (linearAnnihilator g q)
  have hl : LinearIndependent K (fun k : Fin 3 => (b (Fin.castLE h3 k)).1) :=
    (b.linearIndependent.comp (Fin.castLE h3) (Fin.castLE_injective h3)).map'
      (linearAnnihilator g q).subtype (Submodule.ker_subtype _)
  exact hq_not (three_annihilator_mem_span hg h1 h2 hq hl fun k => (b (Fin.castLE h3 k)).2)

/-- Rank-nullity identity linking `mulByQ` and `linearAnnihilator`. -/
theorem finrank_range_mulByQ_add_annihilator
    (g : Fin m → MvPolynomial (Fin n) K) (q : MvPolynomial (Fin n) K) :
    Module.finrank K (LinearMap.range (mulByQ g q)) + Module.finrank K (linearAnnihilator g q) = n := by
  have := (linearFormEquiv n K).finiteDimensional
  have hrn := LinearMap.finrank_range_add_finrank_ker (mulByQ g q)
  rw [finrank_homogeneousSubmodule_one] at hrn
  have hker : Module.finrank K (LinearMap.ker (mulByQ g q)) = Module.finrank K (linearAnnihilator g q) :=
    LinearEquiv.finrank_eq
      { toFun := fun x => ⟨x.1.1, x.1.2, (Ideal.Quotient.eq_zero_iff_mem).mp x.2⟩
        invFun := fun y => ⟨⟨y.1, y.2.1⟩, (Ideal.Quotient.eq_zero_iff_mem).mpr y.2.2⟩
        map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl
        left_inv := fun _ => rfl, right_inv := fun _ => rfl }
  omega

/-- Multiplication by a nonzero quadric class `q` has rank `≥ n - 2`. -/
theorem three_annihilator_mulByQ_rank_ge
    {g : Fin m → MvPolynomial (Fin n) K} (hg : ∀ i, (g i).IsHomogeneous 2)
    (h1 : NoLinearSyzygies g) (h2 : KoszulQuadraticSyzygies g)
    {q : MvPolynomial (Fin n) K} (hq : q.IsHomogeneous 2)
    (hq_not : q ∉ Submodule.span K (Set.range g)) :
    n - 2 ≤ Module.finrank K (LinearMap.range (mulByQ g q)) := by
  have hle := three_annihilator_finrank_le_two hg h1 h2 hq hq_not
  have hrn := finrank_range_mulByQ_add_annihilator g q
  omega

end General

/-! ### Section 2: Concrete Six-Variable Instantiation (§2.2) -/

section SixVariable

variable {K : Type*} [Field K]

/-- Exponent vector of the squarefree monomial `∏ w ∈ S, X w`. -/
noncomputable def sqMon (S : Finset (Fin 6)) : Fin 6 →₀ ℕ := ∑ w ∈ S, Finsupp.single w 1

/-- The elementary symmetric quadric `H = ∑_{i < j} Xᵢ Xⱼ` in six variables. -/
noncomputable def sixVarH : MvPolynomial (Fin 6) K :=
  ∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, monomial (sqMon P) 1

/-- The seven quadrics `(X₀², …, X₅², H)` generating `(X₀², …, X₅², Z²)`. -/
noncomputable def sixVarQuadrics : Fin 7 → MvPolynomial (Fin 6) K :=
  Fin.lastCases sixVarH (fun i => (X i : MvPolynomial (Fin 6) K) ^ 2)

@[simp] lemma sixVarQuadrics_castSucc (i : Fin 6) :
    sixVarQuadrics (K := K) i.castSucc = (X i) ^ 2 := by simp [sixVarQuadrics]

@[simp] lemma sixVarQuadrics_last :
    sixVarQuadrics (K := K) (Fin.last 6) = sixVarH := by
  unfold sixVarQuadrics; exact Fin.lastCases_last

lemma sqMon_apply (S : Finset (Fin 6)) (i : Fin 6) : sqMon S i = if i ∈ S then 1 else 0 := by
  simp [sqMon, Finsupp.single_apply]

lemma sqMon_degree (S : Finset (Fin 6)) : Finsupp.degree (sqMon S) = S.card := by
  simp [sqMon, map_sum, Finsupp.degree_single]

lemma sqMon_le_iff {P S : Finset (Fin 6)} : sqMon P ≤ sqMon S ↔ P ⊆ S :=
  ⟨fun h x hx => by have hx' := h x; simp only [sqMon_apply, hx, ↓reduceIte] at hx'; by_contra hnot; simp [hnot] at hx',
   fun h x => by simp only [sqMon_apply]; split_ifs with h1 h2; exacts [le_rfl, absurd (h h1) h2, Nat.zero_le _, le_rfl]⟩

lemma sqMon_tsub {P S : Finset (Fin 6)} : sqMon S - sqMon P = sqMon (S \ P) := by
  ext x; simp only [Finsupp.tsub_apply, sqMon_apply, Finset.mem_sdiff]
  by_cases hxS : x ∈ S <;> by_cases hxP : x ∈ P <;> simp [hxS, hxP]

lemma sqMon_singleton (i : Fin 6) : sqMon {i} = Finsupp.single i 1 := by simp [sqMon]

lemma sqMon_inj {S T : Finset (Fin 6)} (h : sqMon S = sqMon T) : S = T := by
  ext x; have hx := congr_arg (fun f : Fin 6 →₀ ℕ => f x) h
  simp only [sqMon_apply] at hx; by_cases hS : x ∈ S <;> by_cases hT : x ∈ T <;> simp [hS, hT] at hx ⊢

lemma sqMon_injective : Function.Injective sqMon := fun _ _ h => sqMon_inj h

lemma sixVarH_isHomogeneous : (sixVarH (K := K)).IsHomogeneous 2 :=
  Submodule.sum_mem (homogeneousSubmodule (Fin 6) K 2) fun P hP =>
    isHomogeneous_monomial (1 : K) (by rw [sqMon_degree, (Finset.mem_powersetCard.mp hP).2])

lemma sixVarQuadrics_isHomogeneous (i : Fin 7) : (sixVarQuadrics (K := K) i).IsHomogeneous 2 :=
  Fin.lastCases (by rw [sixVarQuadrics_last]; exact sixVarH_isHomogeneous)
    (fun j => by rw [sixVarQuadrics_castSucc, sq]; exact (isHomogeneous_X K j).mul (isHomogeneous_X K j)) i

private lemma coeff_mul_monomial_one (f : MvPolynomial (Fin 6) K) (d m : Fin 6 →₀ ℕ) :
    (f * monomial d 1).coeff m = if d ≤ m then f.coeff (m - d) else 0 := by
  by_cases h : d ≤ m
  · simp only [h, ↓reduceIte]
    conv_lhs => rw [← tsub_add_cancel_of_le h]
    rw [coeff_mul_monomial, mul_one]
  · simp only [h, ↓reduceIte, coeff_mul]
    refine Finset.sum_eq_zero fun ⟨a, b⟩ hab => ?_
    rw [coeff_monomial]; split_ifs with hbd
    · exfalso; apply h; subst hbd; rw [← Finset.mem_antidiagonal.mp hab]; exact le_add_self
    · ring

private lemma X_sq_eq_monomial (i : Fin 6) :
    (X i : MvPolynomial (Fin 6) K) ^ 2 = monomial (Finsupp.single i 2) 1 := by
  rw [sq, MvPolynomial.X, monomial_mul_monomial, one_mul, ← Finsupp.single_add]

private lemma coeff_mul_X_sq (f : MvPolynomial (Fin 6) K) (i : Fin 6) (m : Fin 6 →₀ ℕ) :
    (f * X i ^ 2).coeff m = if 2 ≤ m i then f.coeff (m - Finsupp.single i 2) else 0 := by
  rw [X_sq_eq_monomial, coeff_mul_monomial_one]
  have hle : Finsupp.single i 2 ≤ m ↔ 2 ≤ m i :=
    ⟨fun h => by simpa using h i, fun h j => by by_cases hj : j = i; (subst hj; simpa using h); simp [Finsupp.single_eq_of_ne hj]⟩
  simp only [hle]

private lemma coeff_sqMon_mul_X_sq (f : MvPolynomial (Fin 6) K) (i : Fin 6) (S : Finset (Fin 6)) :
    (f * X i ^ 2).coeff (sqMon S) = 0 := by
  rw [coeff_mul_X_sq]; have h : ¬ 2 ≤ sqMon S i := by rw [sqMon_apply]; split_ifs <;> omega
  simp [h]

private lemma coeff_sqMon_mul_sixVarH (f : MvPolynomial (Fin 6) K) (S : Finset (Fin 6)) :
    (f * sixVarH).coeff (sqMon S) = ∑ P ∈ S.powersetCard 2, f.coeff (sqMon (S \ P)) := by
  rw [sixVarH, Finset.mul_sum, coeff_sum]; simp only [coeff_mul_monomial_one, sqMon_le_iff, sqMon_tsub]
  rw [← Finset.sum_filter]
  congr 1; ext P
  simp only [Finset.mem_filter, Finset.mem_powersetCard, Finset.subset_univ, true_and, and_comm]

private lemma coeff_sqMon_card_mul_sixVarH (f : MvPolynomial (Fin 6) K) {S : Finset (Fin 6)} {k : ℕ}
    (hS : S.card = k + 2) :
    (f * sixVarH).coeff (sqMon S) = ∑ Q ∈ S.powersetCard k, f.coeff (sqMon Q) := by
  rw [coeff_sqMon_mul_sixVarH]
  exact Finset.sum_bij (fun P _ => S \ P)
    (fun P hP => Finset.mem_powersetCard.mpr ⟨Finset.sdiff_subset,
      by rw [Finset.card_sdiff_of_subset (Finset.mem_powersetCard.mp hP).1, hS, (Finset.mem_powersetCard.mp hP).2]; omega⟩)
    (fun P₁ hP₁ P₂ hP₂ heq => by
      rw [← Finset.sdiff_sdiff_eq_self (Finset.mem_powersetCard.mp hP₁).1,
          ← Finset.sdiff_sdiff_eq_self (Finset.mem_powersetCard.mp hP₂).1, heq])
    (fun Q hQ => ⟨S \ Q, Finset.mem_powersetCard.mpr ⟨Finset.sdiff_subset,
      by rw [Finset.card_sdiff_of_subset (Finset.mem_powersetCard.mp hQ).1, hS, (Finset.mem_powersetCard.mp hQ).2]; omega⟩,
      Finset.sdiff_sdiff_eq_self (Finset.mem_powersetCard.mp hQ).1⟩)
    (fun _ _ => rfl)

private lemma triple_sum_zero_imp_zero [CharZero K] (c : Fin 6 → K)
    (h : ∀ S ∈ (Finset.univ : Finset (Fin 6)).powersetCard 3, ∑ w ∈ S, c w = 0) :
    ∀ i : Fin 6, c i = 0 := by
  have heq : ∀ i j : Fin 6, c i = c j := fun i j => by
    by_cases hij : i = j
    · rw [hij]
    · have hcard : ((Finset.univ : Finset (Fin 6)) \ {i, j}).card = 4 := by
        rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, Finset.card_pair hij]
      obtain ⟨P, hP⟩ := Finset.powersetCard_nonempty.mpr (by omega : 2 ≤ ((Finset.univ : Finset (Fin 6)) \ {i, j}).card)
      obtain ⟨hPsub, hPcard⟩ := Finset.mem_powersetCard.mp hP
      have hiP : i ∉ P := fun hi => by have := Finset.mem_sdiff.mp (hPsub hi); simp at this
      have hjP : j ∉ P := fun hj => by have := Finset.mem_sdiff.mp (hPsub hj); simp at this
      have h1 := h (insert i P) (Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, by rw [Finset.card_insert_of_notMem hiP, hPcard]⟩)
      have h2 := h (insert j P) (Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, by rw [Finset.card_insert_of_notMem hjP, hPcard]⟩)
      rw [Finset.sum_insert hiP] at h1; rw [Finset.sum_insert hjP] at h2; linear_combination h1 - h2
  have hsum : c 0 + c 1 + c 2 = 0 := by simpa [Finset.sum_insert, add_assoc] using h {0, 1, 2} (by decide)
  have hc0 : c 0 = 0 := (mul_eq_zero.mp (show (3 : K) * c 0 = 0 by linear_combination hsum - heq 1 0 - heq 2 0)).resolve_left (by norm_num)
  exact fun i => by rw [heq i 0, hc0]

private lemma quad_pair_sum_zero_imp_zero [CharZero K] (f : Finset (Fin 6) → K)
    (h : ∀ S ∈ (Finset.univ : Finset (Fin 6)).powersetCard 4, ∑ P ∈ S.powersetCard 2, f P = 0) :
    ∀ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, f P = 0 := by
  let U2 := (Finset.univ : Finset (Fin 6)).powersetCard 2
  let T : K := ∑ P ∈ U2, f P
  let s : Fin 6 → K := fun x => ∑ P ∈ U2.filter (x ∈ ·), f P
  have hpair : ∀ p q : Fin 6, p ≠ q → f {p, q} = s p + s q - T := fun p q hpq => by
    let S := (Finset.univ : Finset (Fin 6)) \ {p, q}
    have hSzero : ∑ P ∈ S.powersetCard 2, f P = 0 :=
      h S (Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, by
        rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, Finset.card_pair hpq]⟩)
    have hpoint : ∀ P ∈ U2, f P = (if P ⊆ S then f P else 0) + (if p ∈ P then f P else 0) +
        (if q ∈ P then f P else 0) - (if P = {p, q} then f P else 0) := fun P hP => by
      have hPcard : P.card = 2 := (Finset.mem_powersetCard.mp hP).2
      by_cases hp : p ∈ P <;> by_cases hq : q ∈ P
      · have hPeq : P = {p, q} := symm (Finset.eq_of_subset_of_card_le
          (fun x hx => by
            rcases Finset.mem_insert.mp hx with rfl | hx'
            · exact hp
            · exact Finset.mem_singleton.mp hx' ▸ hq)
          (by rw [hPcard, Finset.card_pair hpq]))
        have hnotS : ¬ ({p, q} : Finset (Fin 6)) ⊆ S := fun hsub => by
          have := Finset.mem_sdiff.mp (hsub (Finset.mem_insert_self p {q})); simp at this
        subst hPeq; simp [hnotS]
      · have hnotS : ¬ P ⊆ S := fun hsub => by have := Finset.mem_sdiff.mp (hsub hp); simp at this
        have hne : P ≠ {p, q} := fun heq => hq (by rw [heq]; simp)
        simp [hp, hq, hnotS, hne]
      · have hnotS : ¬ P ⊆ S := fun hsub => by have := Finset.mem_sdiff.mp (hsub hq); simp at this
        have hne : P ≠ {p, q} := fun heq => hp (by rw [heq]; simp)
        simp [hp, hq, hnotS, hne]
      · have hsubS : P ⊆ S := fun x hx => Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, by
          simp only [mem_insert, mem_singleton, not_or]; exact ⟨fun hxp => hp (hxp ▸ hx), fun hxq => hq (hxq ▸ hx)⟩⟩
        have hne : P ≠ {p, q} := fun heq => hp (by rw [heq]; simp)
        simp [hp, hq, hsubS, hne]
    have hsum : T = (∑ P ∈ U2.filter (· ⊆ S), f P) + s p + s q - (∑ P ∈ U2.filter (· = {p, q}), f P) := by
      calc T = ∑ P ∈ U2, ((if P ⊆ S then f P else 0) + (if p ∈ P then f P else 0) +
              (if q ∈ P then f P else 0) - (if P = {p, q} then f P else 0)) := Finset.sum_congr rfl hpoint
        _ = _ := by simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_filter, s]
    have hfiltS : U2.filter (· ⊆ S) = S.powersetCard 2 := by
      ext P; simp only [Finset.mem_filter, U2, Finset.mem_powersetCard, Finset.subset_univ, true_and, and_comm]
    have hfiltPQ : U2.filter (· = {p, q}) = {{p, q}} := by
      ext P; simp only [Finset.mem_filter, Finset.mem_singleton, U2, Finset.mem_powersetCard, and_iff_right_iff_imp]
      rintro rfl; exact ⟨Finset.subset_univ _, Finset.card_pair hpq⟩
    rw [hfiltS, hSzero, hfiltPQ, Finset.sum_singleton] at hsum; linear_combination hsum
  have hsum_s : ∑ x : Fin 6, s x = 2 * T := by
    simp only [s, T]
    trans (∑ P ∈ U2, ∑ _ ∈ P, f P)
    · simp only [Finset.sum_filter]; rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun P _ => by rw [← Finset.sum_filter]; congr 1; ext x; simp
    · rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun P hP => by
        rw [Finset.sum_const, (Finset.mem_powersetCard.mp hP).2, nsmul_eq_mul]; norm_num
  have hs_eq_T : ∀ p : Fin 6, s p = T := fun p => by
    have himg : U2.filter (p ∈ ·) = (Finset.univ.erase p).image (fun q => ({p, q} : Finset (Fin 6))) := by
      ext P; simp only [Finset.mem_filter, Finset.mem_image, Finset.mem_erase, Finset.mem_univ, and_true,
        U2, Finset.mem_powersetCard, Finset.subset_univ, true_and]
      constructor
      · rintro ⟨hcard, hp⟩
        obtain ⟨q, hq⟩ := Finset.card_eq_one.mp (by rw [Finset.card_erase_of_mem hp, hcard] : (P.erase p).card = 1)
        have hqp : q ≠ p := (Finset.mem_erase.mp (by rw [hq]; simp : q ∈ P.erase p)).1
        refine ⟨q, hqp, ?_⟩
        ext x; have hx : x ∈ P.erase p ↔ x = q := by rw [hq]; simp
        by_cases hxp : x = p; (subst hxp; simp [hp]); simpa [hxp] using hx.symm
      · rintro ⟨q, hqp, rfl⟩; exact ⟨Finset.card_pair hqp.symm, by simp⟩
    have hinj : Set.InjOn (fun q : Fin 6 => ({p, q} : Finset (Fin 6))) (Finset.univ.erase p : Set (Fin 6)) := by
      intro q₁ hq₁ q₂ _ heq
      dsimp only at heq
      have hmem : q₁ ∈ ({p, q₂} : Finset (Fin 6)) := by rw [← heq]; simp
      exact Finset.mem_singleton.mp ((Finset.mem_insert.mp hmem).resolve_left (Finset.mem_erase.mp hq₁).1)
    have hsp : s p = ∑ q ∈ Finset.univ.erase p, (s p + s q - T) := by
      calc s p = ∑ P ∈ (Finset.univ.erase p).image (fun q => ({p, q} : Finset (Fin 6))), f P := by simp only [s, himg]
        _ = ∑ q ∈ Finset.univ.erase p, f {p, q} := Finset.sum_image hinj
        _ = ∑ q ∈ Finset.univ.erase p, (s p + s q - T) := Finset.sum_congr rfl fun q hq => hpair p q (Finset.mem_erase.mp hq).1.symm
    have hcard5 : (Finset.univ.erase p).card = 5 := by rw [Finset.card_erase_of_mem (Finset.mem_univ p), Finset.card_univ, Fintype.card_fin]
    have herase_s : ∑ q ∈ Finset.univ.erase p, s q = 2 * T - s p := by
      have := Finset.add_sum_erase Finset.univ s (Finset.mem_univ p); linear_combination this + hsum_s
    simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, hcard5, nsmul_eq_mul] at hsp
    rw [herase_s] at hsp
    exact sub_eq_zero.mp ((mul_eq_zero.mp (show (3 : K) * (s p - T) = 0 by linear_combination -hsp)).resolve_left (by norm_num))
  have hT0 : T = 0 := (mul_eq_zero.mp (show (4 : K) * T = 0 by
    have h6 : ∑ x : Fin 6, s x = 6 * T := by simp [hs_eq_T]
    linear_combination hsum_s - h6)).resolve_left (by norm_num)
  intro P hP; obtain ⟨p, q, hpq, rfl⟩ := Finset.card_eq_two.mp (Finset.mem_powersetCard.mp hP).2
  rw [hpair p q hpq, hs_eq_T p, hs_eq_T q, hT0]; ring

private lemma homogeneous_deg2_decomp {f : MvPolynomial (Fin 6) K} (hf : f.IsHomogeneous 2) :
    f = (∑ i : Fin 6, C (f.coeff (Finsupp.single i 2)) * X i ^ 2) +
        ∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, C (f.coeff (sqMon P)) * monomial (sqMon P) 1 := by
  ext m
  simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_sum, coeff_C_mul, X_sq_eq_monomial, coeff_monomial]
  by_cases hm : Finsupp.degree m = 2
  · by_cases hge2 : ∃ i : Fin 6, 2 ≤ m i
    · obtain ⟨i, hi⟩ := hge2
      have hmeq : m = Finsupp.single i 2 := by
        have hi2 : m i = 2 := by
          have : m i ≤ Finsupp.degree m := by
            rw [Finsupp.degree_apply]
            exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finsupp.mem_support_iff.mpr (by omega))
          omega
        ext j; by_cases hji : j = i
        · subst hji; simp [hi2]
        · rw [Finsupp.single_eq_of_ne hji]
          by_contra hmj
          have hpair : m i + m j ≤ Finsupp.degree m := by
            rw [Finsupp.degree_apply]
            have hsub : ({i, j} : Finset (Fin 6)) ⊆ m.support := fun x hx => by
              rcases Finset.mem_insert.mp hx with rfl | hx'
              · exact Finsupp.mem_support_iff.mpr (by omega)
              · exact Finsupp.mem_support_iff.mpr (Finset.mem_singleton.mp hx' ▸ hmj)
            simpa [Finset.sum_pair (Ne.symm hji)] using Finset.sum_le_sum_of_subset (f := fun x => m x) hsub
          have : 1 ≤ m j := Nat.one_le_iff_ne_zero.mpr hmj; omega
      subst hmeq
      have h1 : (∑ j : Fin 6, f.coeff (Finsupp.single j 2) * if Finsupp.single j 2 = Finsupp.single i 2 then (1 : K) else 0) =
          f.coeff (Finsupp.single i 2) := by simp [Finsupp.single_left_inj (by decide : (2 : ℕ) ≠ 0)]
      have h2 : (∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, f.coeff (sqMon P) * if sqMon P = Finsupp.single i 2 then (1 : K) else 0) = 0 :=
        Finset.sum_eq_zero fun P _ => by
          have hne : sqMon P ≠ Finsupp.single i 2 := fun heq => by
            have := congr_arg (fun g : Fin 6 →₀ ℕ => g i) heq
            simp only [sqMon_apply, Finsupp.single_eq_same] at this
            by_cases hiP : i ∈ P <;> simp [hiP] at this
          simp [hne]
      rw [h1, h2, add_zero]
    · push Not at hge2
      have hmeq : m = sqMon m.support := by
        ext j; rw [sqMon_apply]; by_cases hj : j ∈ m.support
        · have hpos : 1 ≤ m j := Nat.one_le_iff_ne_zero.mpr (Finsupp.mem_support_iff.mp hj); have := hge2 j; simp [hj]; omega
        · simp [hj, Finsupp.notMem_support_iff.mp hj]
      have hmem : m.support ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2 :=
        Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, by rw [← sqMon_degree, ← hmeq, hm]⟩
      have h1 : (∑ j : Fin 6, f.coeff (Finsupp.single j 2) * if Finsupp.single j 2 = m then (1 : K) else 0) = 0 :=
        Finset.sum_eq_zero fun j _ => by
          have hne : Finsupp.single j 2 ≠ m := fun heq => by
            have := congr_arg (fun g : Fin 6 →₀ ℕ => g j) heq
            have hj2 : m j < 2 := hge2 j
            simp at this; omega
          simp [hne]
      have h2 : (∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, f.coeff (sqMon P) * if sqMon P = m then (1 : K) else 0) = f.coeff m := by
        rw [hmeq]; simp [sqMon_injective.eq_iff, hmem]
      rw [h1, h2, zero_add]
  · rw [hf.coeff_eq_zero hm]
    have h1 : (∑ j : Fin 6, f.coeff (Finsupp.single j 2) * if Finsupp.single j 2 = m then (1 : K) else 0) = 0 :=
      Finset.sum_eq_zero fun j _ => by
        have hne : Finsupp.single j 2 ≠ m := by rintro rfl; exact hm (Finsupp.degree_single j 2)
        simp [hne]
    have h2 : (∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, f.coeff (sqMon P) * if sqMon P = m then (1 : K) else 0) = 0 :=
      Finset.sum_eq_zero fun P hP => by
        have hne : sqMon P ≠ m := by rintro rfl; exact hm (by rw [sqMon_degree, (Finset.mem_powersetCard.mp hP).2])
        simp [hne]
    rw [h1, h2, add_zero]

/-- **Concrete Six-Variable (H1) (§2.2)**: `(X₀², …, X₅², H)` has no nonzero linear syzygies. -/
theorem sixVarQuadrics_noLinearSyzygies [CharZero K] :
    NoLinearSyzygies (sixVarQuadrics (K := K)) := by
  intro A hA hsum
  rw [Fin.sum_univ_castSucc] at hsum; simp only [sixVarQuadrics_castSucc, sixVarQuadrics_last] at hsum
  have hc6 : ∀ i : Fin 6, (A (Fin.last 6)).coeff (Finsupp.single i 1) = 0 :=
    triple_sum_zero_imp_zero _ fun S hS => by
      have hcoeff := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff (sqMon S)) hsum
      simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_sum, AddMonoidAlgebra.coeff_zero,
        Finsupp.zero_apply, Finset.sum_eq_zero (fun i _ => coeff_sqMon_mul_X_sq _ i S), zero_add] at hcoeff
      rw [coeff_sqMon_card_mul_sixVarH _ (by rw [(Finset.mem_powersetCard.mp hS).2] : S.card = 1 + 2),
        Finset.powersetCard_one, Finset.sum_map] at hcoeff
      simpa [sqMon_singleton] using hcoeff
  have hA6 : A (Fin.last 6) = 0 := by
    have hval := congr_arg Subtype.val ((linearFormEquiv 6 K).right_inv ⟨A (Fin.last 6), hA (Fin.last 6)⟩)
    calc A (Fin.last 6) = (linearFormEquiv 6 K ((linearFormEquiv 6 K).symm ⟨A (Fin.last 6), hA (Fin.last 6)⟩)).1 := hval.symm
      _ = ∑ i : Fin 6, C ((A (Fin.last 6)).coeff (Finsupp.single i 1)) * X i := rfl
      _ = 0 := by simp only [hc6, map_zero, zero_mul, Finset.sum_const_zero]
  rw [hA6, zero_mul, add_zero] at hsum
  have hAi : ∀ i : Fin 6, A i.castSucc = 0 := fun i => by
    have hci : ∀ j : Fin 6, (A i.castSucc).coeff (Finsupp.single j 1) = 0 := fun j => by
      let m : Fin 6 →₀ ℕ := Finsupp.single i 2 + Finsupp.single j 1
      have hcoeff := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff m) hsum
      simp only [coeff_sum, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at hcoeff
      have hterm : ∀ k : Fin 6, (A k.castSucc * X k ^ 2).coeff m =
          if k = i then (A i.castSucc).coeff (Finsupp.single j 1) else 0 := fun k => by
        rw [coeff_mul_X_sq]; by_cases hki : k = i
        · subst hki; have hsub : m - Finsupp.single k 2 = Finsupp.single j 1 := by ext x; simp [m, Finsupp.single_apply]
          simp [m, hsub]
        · have hnot : ¬ 2 ≤ m k := by simp [m, Finsupp.single_eq_of_ne hki, Finsupp.single_apply]; split_ifs <;> omega
          simp [hki, hnot]
      simpa [hterm] using hcoeff
    have hval := congr_arg Subtype.val ((linearFormEquiv 6 K).right_inv ⟨A i.castSucc, hA i.castSucc⟩)
    calc A i.castSucc = (linearFormEquiv 6 K ((linearFormEquiv 6 K).symm ⟨A i.castSucc, hA i.castSucc⟩)).1 := hval.symm
      _ = ∑ j : Fin 6, C ((A i.castSucc).coeff (Finsupp.single j 1)) * X j := rfl
      _ = 0 := by simp [hci]
  funext r; exact Fin.lastCases hA6 hAi r

/-- **Concrete Six-Variable (H2) (§2.2)**: Every quadratic syzygy of `(X₀², …, X₅², H)` is a
skew-symmetric constant linear combination of the generators (the 21 Koszul relations). -/
theorem sixVarQuadrics_koszulQuadraticSyzygies [CharZero K] :
    KoszulQuadraticSyzygies (sixVarQuadrics (K := K)) := by
  intro B hB hsum
  rw [Fin.sum_univ_castSucc] at hsum; simp only [sixVarQuadrics_castSucc, sixVarQuadrics_last] at hsum
  have hB6_sq : ∀ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, (B (Fin.last 6)).coeff (sqMon P) = 0 :=
    quad_pair_sum_zero_imp_zero _ fun S hS => by
      have hcoeff := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff (sqMon S)) hsum
      simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_sum, AddMonoidAlgebra.coeff_zero,
        Finsupp.zero_apply, Finset.sum_eq_zero (fun i _ => coeff_sqMon_mul_X_sq _ i S), zero_add] at hcoeff
      rwa [coeff_sqMon_card_mul_sixVarH _ (by rw [(Finset.mem_powersetCard.mp hS).2] : S.card = 2 + 2)] at hcoeff
  let d6 : Fin 6 → K := fun a => (B (Fin.last 6)).coeff (Finsupp.single a 2)
  have hB6_eq : B (Fin.last 6) = ∑ a : Fin 6, C (d6 a) * X a ^ 2 := by
    have hz : ∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, C ((B (Fin.last 6)).coeff (sqMon P)) * monomial (sqMon P) 1 = 0 :=
      Finset.sum_eq_zero fun P hP => by rw [hB6_sq P hP, map_zero, zero_mul]
    rw [homogeneous_deg2_decomp (hB (Fin.last 6)), hz, add_zero]
  let Bt : Fin 6 → MvPolynomial (Fin 6) K := fun i => B i.castSucc + C (d6 i) * sixVarH
  have hBt_hom : ∀ i : Fin 6, (Bt i).IsHomogeneous 2 := fun i =>
    (hB i.castSucc).add (by rw [← smul_eq_C_mul]; exact (homogeneousSubmodule (Fin 6) K 2).smul_mem _ sixVarH_isHomogeneous)
  have hBt_sum : ∑ i : Fin 6, Bt i * X i ^ 2 = 0 := by
    calc ∑ i : Fin 6, (B i.castSucc + C (d6 i) * sixVarH) * X i ^ 2
        = (∑ i : Fin 6, B i.castSucc * X i ^ 2) + (∑ i : Fin 6, C (d6 i) * X i ^ 2) * sixVarH := by
          simp only [add_mul, Finset.sum_add_distrib, Finset.sum_mul]; congr 1; exact Finset.sum_congr rfl fun _ _ => by ring
      _ = (∑ i : Fin 6, B i.castSucc * X i ^ 2) + B (Fin.last 6) * sixVarH := by rw [← hB6_eq]
      _ = 0 := hsum
  have hdiag : ∀ a : Fin 6, (Bt a).coeff (Finsupp.single a 2) = 0 := fun a => by
    have hcoeff := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff (Finsupp.single a 4)) hBt_sum
    simp only [coeff_sum, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at hcoeff
    have hterm : ∀ i : Fin 6, (Bt i * X i ^ 2).coeff (Finsupp.single a 4) =
        if i = a then (Bt a).coeff (Finsupp.single a 2) else 0 := fun i => by
      rw [coeff_mul_X_sq]; by_cases hia : i = a
      · subst hia; have hsub : Finsupp.single i 4 - Finsupp.single i 2 = Finsupp.single i 2 := by ext x; simp [Finsupp.single_apply]; split_ifs <;> omega
        simp [hsub]
      · simp [hia, Finsupp.single_eq_of_ne hia]
    simpa [hterm] using hcoeff
  have hskew : ∀ a b : Fin 6, a ≠ b → (Bt a).coeff (Finsupp.single b 2) + (Bt b).coeff (Finsupp.single a 2) = 0 := fun a b hab => by
    let m : Fin 6 →₀ ℕ := Finsupp.single a 2 + Finsupp.single b 2
    have hcoeff := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff m) hBt_sum
    simp only [coeff_sum, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at hcoeff
    have hterm : ∀ i : Fin 6, (Bt i * X i ^ 2).coeff m =
        (if i = a then (Bt a).coeff (Finsupp.single b 2) else 0) + (if i = b then (Bt b).coeff (Finsupp.single a 2) else 0) := fun i => by
      rw [coeff_mul_X_sq]; by_cases hia : i = a
      · subst hia; have hsub : m - Finsupp.single i 2 = Finsupp.single b 2 := by ext x; simp [m, Finsupp.single_apply]
        simp [m, hab, hsub]
      · by_cases hib : i = b
        · subst hib; have hsub : m - Finsupp.single i 2 = Finsupp.single a 2 := by ext x; simp [m, Finsupp.single_apply]
          simp [m, hia, hsub]
        · simp [m, hia, hib, Finsupp.single_eq_of_ne hia, Finsupp.single_eq_of_ne hib]
    simp only [hterm, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at hcoeff; exact hcoeff
  have hsq : ∀ (a : Fin 6) (P : Finset (Fin 6)), P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2 →
      (Bt a).coeff (sqMon P) = 0 := fun a P _ => by
    let m : Fin 6 →₀ ℕ := Finsupp.single a 2 + sqMon P
    have hcoeff := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff m) hBt_sum
    simp only [coeff_sum, AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at hcoeff
    have hterm : ∀ i : Fin 6, (Bt i * X i ^ 2).coeff m = if i = a then (Bt a).coeff (sqMon P) else 0 := fun i => by
      rw [coeff_mul_X_sq]; by_cases hia : i = a
      · subst hia; have hsub : m - Finsupp.single i 2 = sqMon P := by ext x; simp [m]
        simp [m, hsub]
      · have hnot : ¬ 2 ≤ m i := by simp [m, Finsupp.single_eq_of_ne hia, sqMon_apply]; split_ifs <;> omega
        simp [hia, hnot]
    simpa [hterm] using hcoeff
  have hBt_eq : ∀ a : Fin 6, Bt a = ∑ j : Fin 6, C ((Bt a).coeff (Finsupp.single j 2)) * X j ^ 2 := fun a => by
    have hz : ∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, C ((Bt a).coeff (sqMon P)) * monomial (sqMon P) 1 = 0 :=
      Finset.sum_eq_zero fun P hP => by rw [hsq a P hP, map_zero, zero_mul]
    simpa [hz] using homogeneous_deg2_decomp (hBt_hom a)
  let Kmat : Matrix (Fin 7) (Fin 7) K := fun r s =>
    Fin.lastCases (Fin.lastCases 0 d6 s)
      (fun i => Fin.lastCases (-d6 i) (fun j => (Bt i).coeff (Finsupp.single j 2)) s) r
  refine ⟨Kmat, ?_, ?_⟩
  · ext r s; simp only [Matrix.transpose_apply, Matrix.neg_apply]
    refine Fin.lastCases ?_ ?_ r <;> refine Fin.lastCases ?_ ?_ s
    · dsimp only [Kmat]; rw [Fin.lastCases_last, Fin.lastCases_last]; simp
    · intro j; dsimp only [Kmat]; rw [Fin.lastCases_castSucc, Fin.lastCases_last, Fin.lastCases_last, Fin.lastCases_castSucc]
    · intro i; dsimp only [Kmat]; rw [Fin.lastCases_last, Fin.lastCases_castSucc, Fin.lastCases_castSucc, Fin.lastCases_last, neg_neg]
    · intro i j; dsimp only [Kmat]; rw [Fin.lastCases_castSucc, Fin.lastCases_castSucc, Fin.lastCases_castSucc, Fin.lastCases_castSucc]
      by_cases hij : i = j
      · subst hij; simp [hdiag]
      · exact eq_neg_of_add_eq_zero_left (hskew i j hij)
  · intro r; refine Fin.lastCases ?_ ?_ r
    · rw [Fin.sum_univ_castSucc]
      have hsum_eq : ∑ j : Fin 6, C (Kmat (Fin.last 6) j.castSucc) * sixVarQuadrics j.castSucc =
          ∑ j : Fin 6, C (d6 j) * X j ^ 2 :=
        Finset.sum_congr rfl fun j _ => by
          dsimp only [Kmat]; rw [Fin.lastCases_last, Fin.lastCases_castSucc, sixVarQuadrics_castSucc]
      rw [hsum_eq]; dsimp only [Kmat]
      rw [Fin.lastCases_last, Fin.lastCases_last, map_zero, zero_mul, add_zero]
      exact hB6_eq
    · intro i; rw [Fin.sum_univ_castSucc]
      have hsum_eq : ∑ j : Fin 6, C (Kmat i.castSucc j.castSucc) * sixVarQuadrics j.castSucc =
          ∑ j : Fin 6, C ((Bt i).coeff (Finsupp.single j 2)) * X j ^ 2 :=
        Finset.sum_congr rfl fun j _ => by
          dsimp only [Kmat]; rw [Fin.lastCases_castSucc, Fin.lastCases_castSucc, sixVarQuadrics_castSucc]
      rw [hsum_eq]; dsimp only [Kmat]
      rw [Fin.lastCases_castSucc, Fin.lastCases_last, sixVarQuadrics_last, map_neg, neg_mul]
      conv_lhs => rw [show B i.castSucc = Bt i - C (d6 i) * sixVarH by simp [Bt], hBt_eq i, sub_eq_add_neg]

/-- **Six-Variable Three-Annihilator Bound (§2.2–§2.3)**: `dim Ann₁(q) ≤ 2` for every nonzero
quadric class `q ∈ (S / I_g)₂`. -/
theorem sixVar_annihilator_finrank_le_two [CharZero K]
    {q : MvPolynomial (Fin 6) K} (hq : q.IsHomogeneous 2)
    (hq_not : q ∉ Submodule.span K (Set.range (sixVarQuadrics (K := K)))) :
    Module.finrank K (linearAnnihilator (sixVarQuadrics (K := K)) q) ≤ 2 :=
  three_annihilator_finrank_le_two sixVarQuadrics_isHomogeneous
    sixVarQuadrics_noLinearSyzygies sixVarQuadrics_koszulQuadraticSyzygies hq hq_not

/-- **Six-Variable Multiplication Rank Bound (§2.3)**: `4 ≤ dim (S₁ · q)` in `(S / I_g)₃`. -/
theorem sixVar_mulByQ_rank_ge_four [CharZero K]
    {q : MvPolynomial (Fin 6) K} (hq : q.IsHomogeneous 2)
    (hq_not : q ∉ Submodule.span K (Set.range (sixVarQuadrics (K := K)))) :
    4 ≤ Module.finrank K (LinearMap.range (mulByQ (sixVarQuadrics (K := K)) q)) :=
  three_annihilator_mulByQ_rank_ge sixVarQuadrics_isHomogeneous
    sixVarQuadrics_noLinearSyzygies sixVarQuadrics_koszulQuadraticSyzygies hq hq_not

/-- **Sharpness (§2.3)**: `q = X₀ X₁` attains `dim Ann₁(X₀ X₁) = 2` and `dim (S₁ · X₀ X₁) = 4`. -/
theorem sixVar_annihilator_finrank_sharp [CharZero K] :
    Module.finrank K (linearAnnihilator (sixVarQuadrics (K := K)) (X 0 * X 1)) = 2 ∧
    Module.finrank K (LinearMap.range (mulByQ (sixVarQuadrics (K := K)) (X 0 * X 1))) = 4 := by
  have hq : ((X 0 : MvPolynomial (Fin 6) K) * X 1).IsHomogeneous 2 :=
    (isHomogeneous_X K 0).mul (isHomogeneous_X K 1)
  have hq_not : (X 0 * X 1 : MvPolynomial (Fin 6) K) ∉ Submodule.span K (Set.range (sixVarQuadrics (K := K))) := by
    intro hmem; rw [Submodule.mem_span_range_iff_exists_fun] at hmem; obtain ⟨c, hc⟩ := hmem
    rw [Fin.sum_univ_castSucc] at hc; simp only [sixVarQuadrics_castSucc, sixVarQuadrics_last, smul_eq_C_mul] at hc
    have hcoeff_sum : ∀ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2,
        ((∑ i : Fin 6, C (c i.castSucc) * X i ^ 2) + C (c (Fin.last 6)) * sixVarH).coeff (sqMon P) = c (Fin.last 6) :=
      fun P hP => by
        simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_sum, coeff_C_mul]
        have hX : ∑ i : Fin 6, c i.castSucc * (X i ^ 2 : MvPolynomial (Fin 6) K).coeff (sqMon P) = 0 :=
          Finset.sum_eq_zero fun i _ => by
            have := coeff_sqMon_mul_X_sq (1 : MvPolynomial (Fin 6) K) i P
            rw [one_mul] at this; rw [this, mul_zero]
        have hH : (sixVarH (K := K)).coeff (sqMon P) = 1 := by
          rw [sixVarH, coeff_sum]; simp [coeff_monomial, sqMon_injective.eq_iff, hP]
        rw [hX, zero_add, hH, mul_one]
    have h01 := hcoeff_sum {0, 1} (by decide); have h23 := hcoeff_sum {2, 3} (by decide)
    rw [hc] at h01 h23
    have hm01 : (X 0 * X 1 : MvPolynomial (Fin 6) K) = monomial (sqMon {0, 1}) 1 := by
      rw [MvPolynomial.X, MvPolynomial.X, monomial_mul_monomial, one_mul]; congr 1
      simp [sqMon, Finset.sum_pair (by decide : (0 : Fin 6) ≠ 1)]
    rw [hm01, coeff_monomial] at h01 h23
    have hne : sqMon {0, 1} ≠ sqMon {2, 3} := fun h => (by decide : ({0, 1} : Finset (Fin 6)) ≠ {2, 3}) (sqMon_inj h)
    simp only [↓reduceIte] at h01; simp only [hne, ↓reduceIte] at h23
    exact zero_ne_one (h23.trans h01.symm)
  have hle := sixVar_annihilator_finrank_le_two hq hq_not
  have h0mem : (X 0 : MvPolynomial (Fin 6) K) ∈ linearAnnihilator (sixVarQuadrics (K := K)) (X 0 * X 1) :=
    ⟨isHomogeneous_X K 0, by
      rw [show (X 0 : MvPolynomial (Fin 6) K) * (X 0 * X 1) = X 1 * sixVarQuadrics (0 : Fin 6).castSucc by
        rw [sixVarQuadrics_castSucc]; ring]
      exact Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨(0 : Fin 6).castSucc, rfl⟩)⟩
  have h1mem : (X 1 : MvPolynomial (Fin 6) K) ∈ linearAnnihilator (sixVarQuadrics (K := K)) (X 0 * X 1) :=
    ⟨isHomogeneous_X K 1, by
      rw [show (X 1 : MvPolynomial (Fin 6) K) * (X 0 * X 1) = X 0 * sixVarQuadrics (1 : Fin 6).castSucc by
        rw [sixVarQuadrics_castSucc]; ring]
      exact Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨(1 : Fin 6).castSucc, rfl⟩)⟩
  have hv : LinearIndependent K (![⟨X 0, h0mem⟩, ⟨X 1, h1mem⟩] :
      Fin 2 → linearAnnihilator (sixVarQuadrics (K := K)) (X 0 * X 1)) := by
    rw [Fintype.linearIndependent_iff]; intro g hg i
    have hval := congr_arg Subtype.val hg
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Submodule.coe_add,
      SetLike.val_smul, ZeroMemClass.coe_zero, smul_eq_C_mul] at hval
    match i with
    | ⟨0, _⟩ =>
      have := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff (Finsupp.single 0 1)) hval
      simpa [coeff_C_mul, coeff_X, Finsupp.single_left_inj (by decide : (1 : ℕ) ≠ 0)] using this
    | ⟨1, _⟩ =>
      have := congr_arg (fun p : MvPolynomial (Fin 6) K => p.coeff (Finsupp.single 1 1)) hval
      simpa [coeff_C_mul, coeff_X, Finsupp.single_left_inj (by decide : (1 : ℕ) ≠ 0)] using this
  have := finiteDimensional_linearAnnihilator (sixVarQuadrics (K := K)) (X 0 * X 1)
  have hge : 2 ≤ Module.finrank K (linearAnnihilator (sixVarQuadrics (K := K)) (X 0 * X 1)) := by
    simpa [Fintype.card_fin] using hv.fintype_card_le_finrank
  have hrn := finrank_range_mulByQ_add_annihilator (sixVarQuadrics (K := K)) (X 0 * X 1)
  exact ⟨by omega, by omega⟩

end SixVariable

/-! ### Section 3: Dualized Hyperplane Colon Bound & Full Shadow for `W₆` (§1, §2.3, §4.1) -/

section SquarefreeDuality

variable {K : Type*} [Field K]

/-- Squarefree monomials of degree `k` in six variables, and homogeneous degree-`k` forms. -/
abbrev Mon6 (k : ℕ) := {S : Finset (Fin 6) // S.card = k}
abbrev SqFree6 (K : Type*) (k : ℕ) := Mon6 k → K

/-- Multiplication by the `j`-th variable in `D = K[z₀,…,z₅]/(z₀²,…,z₅²)`. -/
def mulVar6 {k : ℕ} (j : Fin 6) : SqFree6 K k →ₗ[K] SqFree6 K (k + 1) where
  toFun f S := if h : j ∈ S.1 then f ⟨S.1.erase j, by rw [Finset.card_erase_of_mem h, S.2]; omega⟩ else 0
  map_add' _ _ := by ext S; dsimp; split_ifs <;> simp
  map_smul' _ _ := by ext S; dsimp; split_ifs <;> simp

/-- Lefschetz operator `Z = ∑ j, z_j`, its square `Z²`, and the 14-dimensional kernels `W₆`, `V₆`. -/
def Z6 {k : ℕ} : SqFree6 K k →ₗ[K] SqFree6 K (k + 1) := ∑ j : Fin 6, mulVar6 j
def Z6sq {k : ℕ} : SqFree6 K k →ₗ[K] SqFree6 K (k + 2) := Z6.comp Z6
def W6 (K : Type*) [Field K] : Submodule K (SqFree6 K 3) := LinearMap.ker Z6sq
def V6 (K : Type*) [Field K] : Submodule K (SqFree6 K 4) := LinearMap.ker Z6sq

/-- Multiplication shadow `D₁ U = ∑ j, z_j U ⊂ D₄` of a cubic subspace `U`. -/
def shadowW6 (U : Submodule K (SqFree6 K 3)) : Submodule K (SqFree6 K 4) := ⨆ j : Fin 6, U.map (mulVar6 j)

lemma mulVar6_comm {k : ℕ} (i j : Fin 6) (f : SqFree6 K k) :
    mulVar6 i (mulVar6 j f) = mulVar6 j (mulVar6 i f) := by
  ext S; simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases hi : i ∈ S.1 <;> by_cases hj : j ∈ S.1 <;> by_cases hij : i = j <;>
    simp_all only [Finset.mem_erase, ne_eq, and_true, and_false, dite_false, dite_true,
      not_true_eq_false, not_false_eq_true]
  simp only [Ne.symm hij]; exact congrArg f (Subtype.ext Finset.erase_right_comm)

lemma Z6sq_mulVar6 {k : ℕ} (j : Fin 6) (f : SqFree6 K k) : Z6sq (mulVar6 j f) = mulVar6 j (Z6sq f) := by
  have hZ : ∀ {r : ℕ} (g : SqFree6 K r), Z6 (mulVar6 j g) = mulVar6 j (Z6 g) := fun g => by
    simp only [Z6, LinearMap.sum_apply, map_sum]; exact Finset.sum_congr rfl fun i _ => mulVar6_comm i j g
  simp only [Z6sq, LinearMap.comp_apply, hZ]

/-- Multiplication by `z_j` restricted to `W₆ → V₆`, and the colon `(ker ψ : D₁)_W`. -/
def mulVar6W (j : Fin 6) : W6 K →ₗ[K] V6 K where
  toFun p := ⟨mulVar6 j p.1, by change Z6sq (mulVar6 j p.1) = 0; rw [Z6sq_mulVar6, show Z6sq p.1 = 0 from p.2, map_zero]⟩
  map_add' _ _ := Subtype.ext (map_add _ _ _)
  map_smul' _ _ := Subtype.ext (map_smul _ _ _)

def colonW6 (ψ : V6 K →ₗ[K] K) : Submodule K (W6 K) := ⨅ j : Fin 6, LinearMap.ker (ψ.comp (mulVar6W j))

theorem shadowW6_le_V6 {U : Submodule K (SqFree6 K 3)} (hU : U ≤ W6 K) : shadowW6 U ≤ V6 K :=
  iSup_le fun j _ ⟨p, hp, hpeq⟩ => hpeq ▸ by change Z6sq (mulVar6 j p) = 0; rw [Z6sq_mulVar6, show Z6sq p = 0 from hU hp, map_zero]

lemma finrank_SqFree6 (k : ℕ) : Module.finrank K (SqFree6 K k) = Nat.choose 6 k := by
  rw [Module.finrank_pi]
  have heq : Fintype.card (Mon6 k) = ((Finset.univ : Finset (Fin 6)).powersetCard k).card := by
    rw [← Fintype.card_coe]
    exact Fintype.card_congr
      { toFun := fun S => ⟨S.1, Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, S.2⟩⟩
        invFun := fun S => ⟨S.1, (Finset.mem_powersetCard.mp S.2).2⟩
        left_inv := fun _ => rfl, right_inv := fun _ => rfl }
  rw [heq, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]

private lemma exists_dual_vanishing_of_lt_top {E : Type*} [AddCommGroup E] [Module K E]
    {U : Submodule K E} (hU : U < ⊤) : ∃ ψ : E →ₗ[K] K, ψ ≠ 0 ∧ ∀ u ∈ U, ψ u = 0 := by
  obtain ⟨v₀, _, hv₀⟩ := IsConcreteLE.exists_of_lt hU
  have hqne : U.mkQ v₀ ≠ 0 := by rwa [ne_eq, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero]
  let b := Module.Basis.ofVectorSpace K (E ⧸ U)
  have hrep : b.repr (U.mkQ v₀) ≠ 0 := fun h => hqne (b.repr.injective (by rw [h, map_zero]))
  obtain ⟨i, hi⟩ := Finsupp.ne_iff.mp hrep
  refine ⟨(b.coord i).comp U.mkQ, fun h0 => hi ?_, fun u hu => ?_⟩
  · have := LinearMap.congr_fun h0 v₀; simpa [Module.Basis.coord_apply] using this
  · simp [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero U).mpr hu]

private def compl5 (x : Fin 6) : Mon6 5 :=
  ⟨Finset.univ.erase x, by rw [Finset.card_erase_of_mem (Finset.mem_univ x), Finset.card_univ, Fintype.card_fin]⟩

private noncomputable def compl5Equiv : Fin 6 ≃ Mon6 5 where
  toFun := compl5
  invFun S := (Finset.card_eq_one.mp (by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, S.2] :
      (Finset.univ \ S.1).card = 1)).choose
  left_inv x := by
    have hcard : (Finset.univ \ (compl5 x).1).card = 1 := by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, (compl5 x).2]
    have hx : x ∈ Finset.univ \ (compl5 x).1 := by simp [compl5]
    rw [(Finset.card_eq_one.mp hcard).choose_spec, Finset.mem_singleton] at hx; exact hx.symm
  right_inv S := by
    have hcard : (Finset.univ \ S.1).card = 1 := by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, S.2]
    let x : Fin 6 := (Finset.card_eq_one.mp hcard).choose
    have hspec : Finset.univ \ S.1 = {x} := (Finset.card_eq_one.mp hcard).choose_spec
    apply Subtype.ext; ext y
    change y ∈ Finset.univ.erase x ↔ y ∈ S.1
    have hy : y ∈ Finset.univ \ S.1 ↔ y = x := by rw [hspec, Finset.mem_singleton]
    simp only [Finset.mem_erase, Finset.mem_univ, and_true]; rw [ne_eq, ← hy, Finset.mem_sdiff]; simp

private lemma mulVar6_single {k : ℕ} (j : Fin 6) (T : Mon6 k) :
    mulVar6 j (Pi.single T (1 : K)) =
      if h : j ∉ T.1 then Pi.single ⟨insert j T.1, by rw [Finset.card_insert_of_notMem h, T.2]⟩ (1 : K) else 0 := by
  ext S; simp only [mulVar6, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases hjT : j ∉ T.1
  · rw [dite_eq_left_of_eq_true (eq_true hjT)]
    by_cases hjS : j ∈ S.1
    · rw [dite_eq_left_of_eq_true (eq_true hjS), Pi.single_apply, Pi.single_apply]
      have hiff : (⟨S.1.erase j, by rw [Finset.card_erase_of_mem hjS, S.2]; omega⟩ : Mon6 k) = T ↔
          S = ⟨insert j T.1, by rw [Finset.card_insert_of_notMem hjT, T.2]⟩ := by
        simp only [Subtype.ext_iff]
        exact ⟨fun h => by rw [← h, Finset.insert_erase hjS], fun h => by rw [h, Finset.erase_insert hjT]⟩
      simp only [hiff]
    · rw [dite_eq_right_of_eq_false (eq_false hjS), Pi.single_apply]
      have hne : S ≠ ⟨insert j T.1, by rw [Finset.card_insert_of_notMem hjT, T.2]⟩ := fun h => hjS (by rw [h]; simp)
      exact (ite_eq_right_iff.mpr fun hc => absurd hc hne).symm
  · rw [dite_eq_right_of_eq_false (eq_false hjT), Pi.zero_apply]; push Not at hjT
    by_cases hjS : j ∈ S.1
    · rw [dite_eq_left_of_eq_true (eq_true hjS), Pi.single_apply]
      have hne : (⟨S.1.erase j, by rw [Finset.card_erase_of_mem hjS, S.2]; omega⟩ : Mon6 k) ≠ T := fun h =>
        (Finset.mem_erase.mp (by rw [show S.1.erase j = T.1 from congr_arg Subtype.val h]; exact hjT)).1 rfl
      exact ite_eq_right_iff.mpr fun hc => absurd hc hne
    · exact dite_eq_right_of_eq_false (eq_false hjS)

private lemma Z6sq_single {k : ℕ} (T : Mon6 k) (S : Mon6 (k + 2)) :
    Z6sq (Pi.single T (1 : K)) S = if T.1 ⊆ S.1 then 2 else 0 := by
  simp only [Z6sq, Z6, LinearMap.comp_apply, LinearMap.sum_apply, map_sum, Finset.sum_apply]
  have hterm : ∀ i j : Fin 6, mulVar6 i (mulVar6 j (Pi.single T (1 : K))) S =
      if (i ∈ S.1 \ T.1 ∧ j ∈ S.1 \ T.1 ∧ i ≠ j ∧ T.1 ⊆ S.1) then 1 else 0 := fun i j => by
    rw [mulVar6_single j T]
    by_cases hjT : j ∉ T.1
    · rw [dite_eq_left_of_eq_true (eq_true hjT), mulVar6_single i]
      by_cases hiTj : i ∉ insert j T.1
      · rw [dite_eq_left_of_eq_true (eq_true hiTj), Pi.single_apply]
        have hiT : i ∉ T.1 := fun h => hiTj (Finset.mem_insert_of_mem h)
        have hij : i ≠ j := fun h => hiTj (h ▸ Finset.mem_insert_self j T.1)
        have hiff : S = ⟨insert i (insert j T.1), by rw [Finset.card_insert_of_notMem hiTj, Finset.card_insert_of_notMem hjT, T.2]⟩ ↔
            (i ∈ S.1 \ T.1 ∧ j ∈ S.1 \ T.1 ∧ i ≠ j ∧ T.1 ⊆ S.1) :=
          ⟨fun hS => by
            have hS' : S.1 = insert i (insert j T.1) := congr_arg Subtype.val hS
            exact ⟨Finset.mem_sdiff.mpr ⟨by rw [hS']; simp, hiT⟩, Finset.mem_sdiff.mpr ⟨by rw [hS']; simp, hjT⟩, hij, fun x hx => by rw [hS']; simp [hx]⟩,
           fun ⟨hiS, hjS, _, hsub⟩ => Subtype.ext (symm (Finset.eq_of_subset_of_card_le
            (fun x hx => by rcases Finset.mem_insert.mp hx with rfl | hx'; exact (Finset.mem_sdiff.mp hiS).1; rcases Finset.mem_insert.mp hx' with rfl | hxT; exact (Finset.mem_sdiff.mp hjS).1; exact hsub hxT)
            (by rw [S.2, Finset.card_insert_of_notMem hiTj, Finset.card_insert_of_notMem hjT, T.2])))⟩
        simp only [hiff]
      · rw [dite_eq_right_of_eq_false (eq_false hiTj), Pi.zero_apply]
        have hnot : ¬ (i ∈ S.1 \ T.1 ∧ j ∈ S.1 \ T.1 ∧ i ≠ j ∧ T.1 ⊆ S.1) := by
          rintro ⟨hiS, _, hij, _⟩; rcases Finset.mem_insert.mp (not_not.mp hiTj) with rfl | hiT
          · exact hij rfl
          · exact (Finset.mem_sdiff.mp hiS).2 hiT
        exact (ite_eq_right_iff.mpr fun hc => absurd hc hnot).symm
    · rw [dite_eq_right_of_eq_false (eq_false hjT), map_zero, Pi.zero_apply]
      have hnot : ¬ (i ∈ S.1 \ T.1 ∧ j ∈ S.1 \ T.1 ∧ i ≠ j ∧ T.1 ⊆ S.1) := by
        rintro ⟨_, hjS, _, _⟩; exact (Finset.mem_sdiff.mp hjS).2 (not_not.mp hjT)
      exact (ite_eq_right_iff.mpr fun hc => absurd hc hnot).symm
  simp only [hterm]
  rw [Finset.sum_comm]
  by_cases hsub : T.1 ⊆ S.1
  · simp only [hsub, and_true, ↓reduceIte]
    obtain ⟨a, b, hab, hdiff⟩ := Finset.card_eq_two.mp (by rw [Finset.card_sdiff_of_subset hsub, S.2, T.2]; omega : (S.1 \ T.1).card = 2)
    simp only [hdiff, Finset.mem_insert, Finset.mem_singleton]
    have hsum : ∀ i : Fin 6, (∑ j : Fin 6, if (i = a ∨ i = b) ∧ (j = a ∨ j = b) ∧ i ≠ j then (1 : K) else 0) =
        if i = a ∨ i = b then 1 else 0 := fun i => by
      by_cases hia : i = a
      · subst hia
        rw [Finset.sum_congr rfl fun j _ => show (if (i = i ∨ i = b) ∧ (j = i ∨ j = b) ∧ i ≠ j then (1 : K) else 0) = if j = b then 1 else 0 by
          by_cases hjb : j = b <;> by_cases hji : j = i <;> simp [hjb, hji, hab, Ne.symm hab]]
        simp
      · by_cases hib : i = b
        · subst hib
          rw [Finset.sum_congr rfl fun j _ => show (if (i = a ∨ i = i) ∧ (j = a ∨ j = i) ∧ i ≠ j then (1 : K) else 0) = if j = a then 1 else 0 by
            by_cases hja : j = a <;> by_cases hji : j = i <;> simp [hja, hji, hab, Ne.symm hab]]
          simp
        · simp [hia, hib]
    simp only [hsum, ← Finset.sum_filter]
    have hf : Finset.univ.filter (fun i : Fin 6 => i = a ∨ i = b) = {a, b} := by ext i; simp
    rw [hf, Finset.sum_pair hab]; norm_num
  · simp [hsub]

private lemma Z6sq_apply_deg4 (f : SqFree6 K 4) (S : Mon6 6) : Z6sq f S = 2 * ∑ T : Mon6 4, f T := by
  have hf : f = ∑ T : Mon6 4, f T • Pi.single T (1 : K) := by ext U; simp [Pi.single_apply]
  conv_lhs => rw [hf]
  simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Z6sq_single]
  have hS : S.1 = Finset.univ := Finset.eq_univ_of_card S.1 (by rw [S.2, Fintype.card_fin])
  simp only [hS, Finset.subset_univ, ↓reduceIte, Finset.mul_sum]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- `dim V₆ = 14`. -/
theorem finrank_V6 [CharZero K] : Module.finrank K (V6 K) = 14 := by
  have hsurj : Function.Surjective (Z6sq (K := K) (k := 4)) := fun g => by
    refine ⟨(g ⟨Finset.univ, by decide⟩ / 2) • Pi.single ⟨{0, 1, 2, 3}, by decide⟩ (1 : K), ?_⟩
    ext S; have hSU : S = ⟨Finset.univ, by decide⟩ := Subtype.ext (Finset.eq_univ_of_card S.1 (by rw [S.2, Fintype.card_fin]))
    subst hSU; rw [map_smul, Pi.smul_apply, Z6sq_single, smul_eq_mul]; simp only [Finset.subset_univ, ↓reduceIte]; field_simp
  have hrn := LinearMap.finrank_range_add_finrank_ker (Z6sq (K := K) (k := 4))
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, finrank_SqFree6, finrank_SqFree6] at hrn
  change Module.finrank K (LinearMap.ker (Z6sq (K := K) (k := 4))) = 14
  norm_num [Nat.choose] at hrn ⊢; omega

private lemma Z6sq_single_deg3_apply (β : SqFree6 K 5 →ₗ[K] K) {R : Finset (Fin 6)} (hR : R.card = 3) :
    β (Z6sq (Pi.single ⟨Finset.univ \ R, by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, hR]⟩ (1 : K))) =
      ∑ x ∈ R, 2 * β (Pi.single (compl5 x) 1) := by
  let T : Mon6 3 := ⟨Finset.univ \ R, by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, hR]⟩
  have hexp : Z6sq (Pi.single T (1 : K)) = ∑ S : Mon6 5, (if T.1 ⊆ S.1 then (2 : K) else 0) • Pi.single S (1 : K) := by
    ext U
    rw [Z6sq_single, Finset.sum_apply]
    simp only [Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]
  rw [hexp, map_sum, ← Equiv.sum_comp compl5Equiv]
  have hsub : ∀ x : Fin 6, T.1 ⊆ (compl5Equiv x).1 ↔ x ∈ R := fun x => by
    simp only [compl5Equiv, compl5, Equiv.coe_fn_mk, T, Finset.subset_iff, Finset.mem_sdiff, Finset.mem_univ, true_and, Finset.mem_erase, and_true]
    exact ⟨fun h => by by_contra hxR; exact h hxR rfl, fun hxR y hyR hyx => hyR (hyx ▸ hxR)⟩
  simp only [map_smul, smul_eq_mul, hsub, ite_mul, zero_mul, ← Finset.sum_filter]
  congr 1; ext x; simp

private lemma Z6sq_deg3_surjective [CharZero K] : Function.Surjective (Z6sq (K := K) (k := 3)) := by
  rw [← LinearMap.range_eq_top]; by_contra hne
  obtain ⟨α, hαne, hα0⟩ := exists_dual_vanishing_of_lt_top (lt_top_iff_ne_top.mpr hne)
  have hc0 : ∀ x : Fin 6, α (Pi.single (compl5 x) 1) = 0 := triple_sum_zero_imp_zero _ fun R hR => by
    have h0 := hα0 _ ⟨Pi.single ⟨Finset.univ \ R, by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, (Finset.mem_powersetCard.mp hR).2]⟩ (1 : K), rfl⟩
    rw [Z6sq_single_deg3_apply α (Finset.mem_powersetCard.mp hR).2, ← Finset.mul_sum] at h0
    exact (mul_eq_zero.mp h0).resolve_left (by norm_num)
  apply hαne; refine LinearMap.ext fun f => ?_
  have hf : f = ∑ S : Mon6 5, f S • Pi.single S (1 : K) := by ext U; simp [Pi.single_apply]
  rw [hf, map_sum, LinearMap.zero_apply]
  refine Finset.sum_eq_zero fun S _ => ?_
  rw [map_smul, smul_eq_mul, ← compl5Equiv.apply_symm_apply S]
  change f _ * α (Pi.single (compl5 _) 1) = 0; rw [hc0, mul_zero]

/-- `dim W₆ = 14`. -/
theorem finrank_W6 [CharZero K] : Module.finrank K (W6 K) = 14 := by
  have hrn := LinearMap.finrank_range_add_finrank_ker (Z6sq (K := K) (k := 3))
  rw [LinearMap.range_eq_top.mpr Z6sq_deg3_surjective, finrank_top, finrank_SqFree6, finrank_SqFree6] at hrn
  change Module.finrank K (LinearMap.ker (Z6sq (K := K) (k := 3))) = 14
  norm_num [Nat.choose] at hrn ⊢; omega

private lemma mem_squaresIdeal_of_sqFree_coeff_eq_zero {k : ℕ}
    {p : MvPolynomial (Fin 6) K} (hp : p.IsHomogeneous k)
    (hsq : ∀ S ∈ (Finset.univ : Finset (Fin 6)).powersetCard k, p.coeff (sqMon S) = 0) :
    p ∈ Ideal.span (Set.range (sixVarQuadrics (K := K))) := by
  rw [p.as_sum]; refine Ideal.sum_mem _ fun m hm => ?_
  have hne : p.coeff m ≠ 0 := Finsupp.mem_support_iff.mp hm
  have hdeg : Finsupp.degree m = k := by by_contra hne'; exact hne (hp.coeff_eq_zero hne')
  have hge2 : ∃ i : Fin 6, 2 ≤ m i := by
    by_contra hlt; push Not at hlt
    have hmeq : m = sqMon m.support := by
      ext j; rw [sqMon_apply]; by_cases hj : j ∈ m.support
      · have hpos : 1 ≤ m j := Nat.one_le_iff_ne_zero.mpr (Finsupp.mem_support_iff.mp hj); have := hlt j; simp [hj]; omega
      · simp [hj, Finsupp.notMem_support_iff.mp hj]
    exact hne (hmeq ▸ hsq m.support (Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, by rw [← sqMon_degree, ← hmeq, hdeg]⟩))
  obtain ⟨i, hi⟩ := hge2
  have hle : Finsupp.single i 2 ≤ m := fun j => by by_cases hji : j = i; (subst hji; simpa using hi); simp [Finsupp.single_eq_of_ne hji]
  rw [show monomial m (p.coeff m) = monomial (m - Finsupp.single i 2) (p.coeff m) * sixVarQuadrics i.castSucc by
    rw [sixVarQuadrics_castSucc, X_sq_eq_monomial, monomial_mul_monomial, mul_one, tsub_add_cancel_of_le hle]]
  exact Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨i.castSucc, rfl⟩)

private lemma coeff_sqMon_mul_linear (a : Fin 6 → K) (f : MvPolynomial (Fin 6) K) (R : Finset (Fin 6)) :
    ((∑ j : Fin 6, C (a j) * X j) * f).coeff (sqMon R) = ∑ j ∈ R, a j * f.coeff (sqMon (R.erase j)) := by
  rw [Finset.sum_mul, coeff_sum]
  have hterm : ∀ j : Fin 6, (C (a j) * X j * f).coeff (sqMon R) =
      if j ∈ R then a j * f.coeff (sqMon (R.erase j)) else 0 := fun j => by
    rw [mul_assoc, coeff_C_mul, mul_comm (X j) f, MvPolynomial.X, coeff_mul_monomial_one]
    have hle : Finsupp.single j 1 ≤ sqMon R ↔ j ∈ R := by rw [← sqMon_singleton, sqMon_le_iff, Finset.singleton_subset_iff]
    simp only [hle]; split_ifs with hj
    · rw [← sqMon_singleton, sqMon_tsub, Finset.sdiff_singleton_eq_erase]
    · ring
  simp only [hterm, ← Finset.sum_filter]; congr 1; ext x; simp

/-- **Dualized Hyperplane Colon Bound (§1, §2.3)**: Every nonzero `ψ : V₆ →ₗ[K] K` satisfies
`Module.finrank K (colonW6 ψ) ≤ 10`. -/
theorem hyperplane_colonW6_finrank_le_ten [CharZero K]
    {ψ : V6 K →ₗ[K] K} (hψ : ψ ≠ 0) :
    Module.finrank K (colonW6 ψ) ≤ 10 := by
  obtain ⟨r, hr⟩ := LinearMap.exists_leftInverse_of_injective (V6 K).subtype (Submodule.ker_subtype (V6 K))
  let ψe : SqFree6 K 4 →ₗ[K] K := ψ.comp r
  have hψe : ∀ v : V6 K, ψe v.1 = ψ v := fun v => congrArg ψ (LinearMap.congr_fun hr v)
  let compl4 : ∀ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2, Mon6 4 := fun P hP =>
    ⟨Finset.univ \ P, by rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, (Finset.mem_powersetCard.mp hP).2]⟩
  let q : MvPolynomial (Fin 6) K :=
    ∑ P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2,
      C (if hP : P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2 then ψe (Pi.single (compl4 P hP) 1) else 0) * monomial (sqMon P) 1
  have hq_hom : q.IsHomogeneous 2 :=
    Submodule.sum_mem (homogeneousSubmodule (Fin 6) K 2) fun P hP => by
      rw [← smul_eq_C_mul]
      exact (homogeneousSubmodule (Fin 6) K 2).smul_mem _ (isHomogeneous_monomial (1 : K) (by rw [sqMon_degree, (Finset.mem_powersetCard.mp hP).2]))
  have hq_coeff : ∀ P (hP : P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2),
      q.coeff (sqMon P) = ψe (Pi.single (compl4 P hP) 1) := fun P hP => by
    simp only [q, coeff_sum, coeff_C_mul, coeff_monomial, sqMon_injective.eq_iff, mul_ite, mul_one,
      mul_zero, Finset.sum_ite_eq', hP, ↓reduceIte, ↓reduceDIte]
  have hq_not : q ∉ Submodule.span K (Set.range (sixVarQuadrics (K := K))) := by
    intro hmem; rw [Submodule.mem_span_range_iff_exists_fun] at hmem; obtain ⟨c, hc⟩ := hmem
    rw [Fin.sum_univ_castSucc] at hc; simp only [sixVarQuadrics_castSucc, sixVarQuadrics_last, smul_eq_C_mul] at hc
    have hconst : ∀ S : Mon6 4, ψe (Pi.single S 1) = c (Fin.last 6) := fun S => by
      let P : Finset (Fin 6) := Finset.univ \ S.1
      have hP : P ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2 := Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, by
        rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, S.2]⟩
      have hcompl : compl4 P hP = S := Subtype.ext (Finset.sdiff_sdiff_eq_self (Finset.subset_univ S.1))
      rw [← hcompl, ← hq_coeff P hP, ← hc]
      simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, coeff_sum, coeff_C_mul]
      have hX : ∑ i : Fin 6, c i.castSucc * (X i ^ 2 : MvPolynomial (Fin 6) K).coeff (sqMon P) = 0 :=
        Finset.sum_eq_zero fun i _ => by
          have := coeff_sqMon_mul_X_sq (1 : MvPolynomial (Fin 6) K) i P
          rw [one_mul] at this; rw [this, mul_zero]
      have hH : (sixVarH (K := K)).coeff (sqMon P) = 1 := by rw [sixVarH, coeff_sum]; simp [coeff_monomial, sqMon_injective.eq_iff, hP]
      rw [hX, zero_add, hH, mul_one]
    apply hψ; ext v; rw [LinearMap.zero_apply, ← hψe v]
    have hv_exp : v.1 = ∑ S : Mon6 4, v.1 S • Pi.single S (1 : K) := by ext U; simp [Pi.single_apply]
    rw [hv_exp, map_sum]; simp only [map_smul, smul_eq_mul, hconst, ← Finset.sum_mul]
    have hv0 : Z6sq v.1 ⟨Finset.univ, by decide⟩ = 0 := by rw [show Z6sq v.1 = 0 from v.2]; rfl
    rw [Z6sq_apply_deg4] at hv0; rw [(mul_eq_zero.mp hv0).resolve_left (by norm_num), zero_mul]
  let Mψ : W6 K →ₗ[K] (Fin 6 → K) :=
    { toFun := fun p j => ψ (mulVar6W j p), map_add' := fun _ _ => by ext j; simp, map_smul' := fun _ _ => by ext j; simp }
  have hker_eq : LinearMap.ker Mψ = colonW6 ψ := by ext p; simp [colonW6, Mψ, funext_iff]
  let ev : (Fin 6 → K) →ₗ[K] Module.Dual K (LinearMap.range Mψ) :=
    { toFun := fun a =>
        { toFun := fun v => ∑ j : Fin 6, a j * v.1 j
          map_add' := fun _ _ => by simp [mul_add, Finset.sum_add_distrib]
          map_smul' := fun c v => by simp only [RingHom.id_apply, SetLike.val_smul, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring }
      map_add' := fun _ _ => by ext v; simp [add_mul, Finset.sum_add_distrib]
      map_smul' := fun c a => by ext v; simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, RingHom.id_apply]; exact Finset.sum_congr rfl fun _ _ => by ring }
  have hker_ev_map : ∀ a ∈ LinearMap.ker ev,
      (linearFormEquiv 6 K a).1 ∈ linearAnnihilator (sixVarQuadrics (K := K)) q := fun a ha => by
    refine ⟨(linearFormEquiv 6 K a).2, ?_⟩
    let φ : SqFree6 K 3 →ₗ[K] K := ∑ j : Fin 6, a j • (ψe.comp (mulVar6 j))
    have hφ_ker : LinearMap.ker (Z6sq (K := K) (k := 3)) ≤ LinearMap.ker φ := fun p hp => by
      change φ p = 0
      have ha0 : ∑ j : Fin 6, a j * ψ (mulVar6W j ⟨p, hp⟩) = 0 := by
        have h1 : ev a ⟨Mψ ⟨p, hp⟩, ⟨⟨p, hp⟩, rfl⟩⟩ = 0 := by rw [ha]; rfl
        exact h1
      simpa only [φ, mulVar6W, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply,
        LinearMap.coe_mk, AddHom.coe_mk, smul_eq_mul, ← hψe] using ha0
    let e := (Z6sq (K := K) (k := 3)).quotKerEquivOfSurjective Z6sq_deg3_surjective
    let β : SqFree6 K 5 →ₗ[K] K := ((LinearMap.ker (Z6sq (K := K) (k := 3))).liftQ φ hφ_ker).comp e.symm.toLinearMap
    have hφ_eq : ∀ p : SqFree6 K 3, φ p = β (Z6sq p) := fun p => by
      simp only [β, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap]
      rw [show e.symm (Z6sq p) = Submodule.Quotient.mk p from e.injective (by simp [e]), Submodule.liftQ_apply]
    let b : Fin 6 → K := fun x => 2 * β (Pi.single (compl5 x) 1)
    let B6 : MvPolynomial (Fin 6) K := (linearFormEquiv 6 K b).1
    have hdiff_mem : (linearFormEquiv 6 K a).1 * q - B6 * sixVarH ∈ Ideal.span (Set.range (sixVarQuadrics (K := K))) := by
      apply mem_squaresIdeal_of_sqFree_coeff_eq_zero
        (((linearFormEquiv 6 K a).2.mul hq_hom).sub ((linearFormEquiv 6 K b).2.mul sixVarH_isHomogeneous))
      intro R hR
      have hRcard : R.card = 3 := (Finset.mem_powersetCard.mp hR).2
      simp only [AddMonoidAlgebra.coeff_sub, Finsupp.sub_apply]
      rw [coeff_sqMon_card_mul_sixVarH _ (by rw [hRcard] : R.card = 1 + 2),
        Finset.powersetCard_one, Finset.sum_map]
      have hB6_coeff : ∀ w : Fin 6, (linearFormEquiv 6 K b).1.coeff (sqMon {w}) = b w := fun w => by
        rw [sqMon_singleton]; exact congr_fun ((linearFormEquiv 6 K).left_inv b) w
      simp only [Function.Embedding.coeFn_mk, hB6_coeff]
      let T : Mon6 3 := ⟨Finset.univ \ R, by rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin, hRcard]⟩
      have hLHS : ((linearFormEquiv 6 K a).1 * q).coeff (sqMon R) = φ (Pi.single T 1) := by
        change ((∑ j : Fin 6, C (a j) * X j) * q).coeff (sqMon R) = _
        rw [coeff_sqMon_mul_linear]
        simp only [φ, LinearMap.sum_apply, LinearMap.smul_apply, LinearMap.comp_apply, smul_eq_mul, mulVar6_single]
        have hterm : ∀ j : Fin 6, a j * ψe (if h : j ∉ T.1 then Pi.single ⟨insert j T.1, by rw [Finset.card_insert_of_notMem h, T.2]⟩ (1 : K) else 0) =
            if j ∈ R then a j * q.coeff (sqMon (R.erase j)) else 0 := fun j => by
          by_cases hjR : j ∈ R
          · have hjT : j ∉ T.1 := by simp [T, hjR]
            rw [dite_eq_left_of_eq_true (eq_true hjT)]; simp only [hjR, ↓reduceIte]
            have hP : R.erase j ∈ (Finset.univ : Finset (Fin 6)).powersetCard 2 :=
              Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, by rw [Finset.card_erase_of_mem hjR, hRcard]⟩
            rw [hq_coeff (R.erase j) hP]; congr 3; apply Subtype.ext; ext x
            simp only [compl4, T, Finset.mem_insert, Finset.mem_sdiff, Finset.mem_univ, true_and, Finset.mem_erase, not_and]
            by_cases hxj : x = j <;> simp [hxj]
          · have hjT : ¬ j ∉ T.1 := by simp [T, hjR]
            rw [dite_eq_right_of_eq_false (eq_false hjT)]; simp [hjR]
        simp only [hterm, ← Finset.sum_filter]; congr 1; ext x; simp
      rw [hLHS, hφ_eq, Z6sq_single_deg3_apply β hRcard, sub_self]
    simpa using Ideal.add_mem _ hdiff_mem (Ideal.mul_mem_left _ B6 (Ideal.subset_span ⟨Fin.last 6, sixVarQuadrics_last⟩))
  have := finiteDimensional_linearAnnihilator (sixVarQuadrics (K := K)) q
  let injMap : LinearMap.ker ev →ₗ[K] linearAnnihilator (sixVarQuadrics (K := K)) q :=
    { toFun := fun x => ⟨(linearFormEquiv 6 K x.1).1, hker_ev_map x.1 x.2⟩
      map_add' := fun _ _ => Subtype.ext (by simp), map_smul' := fun _ _ => Subtype.ext (by simp) }
  have hinj : Function.Injective injMap := fun x y hxy => by
    have h1 : (injMap x).1 = (injMap y).1 := congrArg Subtype.val hxy
    exact Subtype.ext ((linearFormEquiv 6 K).injective (Subtype.ext h1))
  have hker_ev_le : Module.finrank K (LinearMap.ker ev) ≤ 2 :=
    (LinearMap.finrank_le_finrank_of_injective hinj).trans
      (sixVar_annihilator_finrank_le_two hq_hom hq_not)
  have hrn_ev := LinearMap.finrank_range_add_finrank_ker ev
  rw [Module.finrank_pi, Fintype.card_fin] at hrn_ev
  have hrange_le : Module.finrank K (LinearMap.range ev) ≤ Module.finrank K (LinearMap.range Mψ) :=
    (Submodule.finrank_le _).trans Subspace.dual_finrank_eq.le
  have hrn_M := LinearMap.finrank_range_add_finrank_ker Mψ
  rw [finrank_W6, hker_eq] at hrn_M
  omega

/-- **Full Shadow for `W₆` (§4.1)**: Every `U ≤ W₆` of dimension `≥ 11` has `shadowW6 U = V₆`. -/
theorem shadowW6_eq_V6_of_finrank_ge_eleven [CharZero K]
    {U : Submodule K (SqFree6 K 3)} (hU : U ≤ W6 K) (hdim : 11 ≤ Module.finrank K U) :
    shadowW6 U = V6 K := by
  apply le_antisymm (shadowW6_le_V6 hU)
  by_contra hnotle
  have hlt : (shadowW6 U).comap (V6 K).subtype < ⊤ := by
    rw [lt_top_iff_ne_top]; intro htop; apply hnotle; intro v hv
    exact (show (⟨v, hv⟩ : V6 K) ∈ (shadowW6 U).comap (V6 K).subtype by rw [htop]; trivial)
  obtain ⟨ψ, hψne, hψ0⟩ := exists_dual_vanishing_of_lt_top hlt
  have hU_sub : U.comap (W6 K).subtype ≤ colonW6 ψ := fun p hp => by
    rw [colonW6, Submodule.mem_iInf]; intro j; exact hψ0 (mulVar6W j p) (Submodule.mem_iSup_of_mem j ⟨p.1, hp, rfl⟩)
  have hfin_eq : Module.finrank K (U.comap (W6 K).subtype) = Module.finrank K U :=
    LinearEquiv.finrank_eq
      { toFun := fun x => ⟨x.1.1, x.2⟩, invFun := fun y => ⟨⟨y.1, hU y.2⟩, y.2⟩
        map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl
        left_inv := fun _ => rfl, right_inv := fun _ => rfl }
  have hle10 := hyperplane_colonW6_finrank_le_ten hψne
  have hle_colon := Submodule.finrank_mono hU_sub
  omega

/-- Dimension form: `s_W^K(k) = 14` for `11 ≤ k ≤ 14` over any `[Field K] [CharZero K]` (`ℚ`, `ℂ`). -/
theorem finrank_shadowW6_eq_14_of_finrank_ge_eleven [CharZero K]
    {U : Submodule K (SqFree6 K 3)} (hU : U ≤ W6 K) (hdim : 11 ≤ Module.finrank K U) :
    Module.finrank K (shadowW6 U) = 14 := by
  rw [shadowW6_eq_V6_of_finrank_ge_eleven hU hdim, finrank_V6]

end SquarefreeDuality

/-! ### Section 4: Connection to `WaringEsymm4.SexticEightFourLayerShadow` (§3, §4, §6) -/

section FourLayerShadowConnection

open SexticEightFourLayerShadow

/-- Strengthened W48 cubic shadow table: replaces `sW 11 = 13` and `sW 12 = 13` with `14`. -/
def sW_w48 (p : ℕ) : ℕ := if 11 ≤ p then 14 else sW p

/-- Four-layer lower bound with `sW` replaced by `sW_w48`. -/
def L_w48 (p0 p1 d : ℕ) : ℕ := max p0 p1 + max d (sW_w48 p0) + max d (sW_w48 p1) + sV d

/-- Admissibility under the inherited W46 Q-bound and the strengthened W48 four-layer bound. -/
def admissible_w48 (M b5 p0 p1 d : ℕ) : Prop :=
  p0 ≤ 14 ∧ p1 ≤ 14 ∧ d ≤ 14 ∧ p0 + p1 + d = M + 4 ∧
    p0 + delta (32 - M) + 2 * (32 - M) ≤ 58 - b5 ∧ L_w48 p0 p1 d ≤ b5

instance (M b5 p0 p1 d : ℕ) : Decidable (admissible_w48 M b5 p0 p1 d) := by
  unfold admissible_w48; infer_instance

/-- Finite existential feasibility under `admissible_w48`. -/
def numericallySurvives_w48 (M b5 : ℕ) : Prop :=
  ∃ p0 p1 : Fin 15, admissible_w48 M b5 p0 p1 (M + 4 - p0 - p1)

instance (M b5 : ℕ) : Decidable (numericallySurvives_w48 M b5) := by
  unfold numericallySurvives_w48; infer_instance

/-- `sW_w48` strictly improves `sW` precisely at `p = 11` and `p = 12` (from `13` to `14`). -/
theorem sW_w48_agrees_except_11_12 :
    sW 11 = 13 ∧ sW_w48 11 = 14 ∧ sW 12 = 13 ∧ sW_w48 12 = 14 ∧
    ∀ p : Fin 15, p.val ≠ 11 → p.val ≠ 12 → sW_w48 p.val = sW p.val := by
  decide +kernel

/-- Replacing `sW 11 = 13, sW 12 = 13` with `14` forces `L_w48 p0 p1 d ≥ 45` whenever `p0 + p1 + d ≥ 35`. -/
theorem L_w48_ge_45_of_sum_ge_35 {p0 p1 d : ℕ}
    (hp0 : p0 ≤ 14) (hp1 : p1 ≤ 14) (hd : d ≤ 14) (hsum : 35 ≤ p0 + p1 + d) :
    45 ≤ L_w48 p0 p1 d := by
  have hfin : ∀ a b c : Fin 15, 35 ≤ a.val + b.val + c.val → 45 ≤ L_w48 a.val b.val c.val := by
    decide +kernel
  exact hfin ⟨p0, by omega⟩ ⟨p1, by omega⟩ ⟨d, by omega⟩ hsum

/-- Both W47 surviving `M₄ = 31` triples `(31, 35, 43)` and `(31, 35, 44)` have `L_w48 ≥ 45`. -/
theorem w48_excludes_w47_31_survivors {p0 p1 d : ℕ} :
    (admissible 31 43 p0 p1 d → 45 ≤ L_w48 p0 p1 d) ∧
    (admissible 31 44 p0 p1 d → 45 ≤ L_w48 p0 p1 d) :=
  ⟨fun h => by obtain ⟨rfl, rfl, rfl⟩ := unique_dimensions_31_43 h; decide,
   fun h => by obtain ⟨rfl, rfl, rfl⟩ := unique_dimensions_31_44 h; decide⟩

/-- All three triples `(31, 35, 43)`, `(31, 35, 44)`, and `(32, 36, 44)` are excluded. -/
theorem w48_excludes_31_43_and_31_44_and_32_44 (p0 p1 d : ℕ) :
    ¬ admissible_w48 31 43 p0 p1 d ∧
    ¬ admissible_w48 31 44 p0 p1 d ∧
    ¬ admissible_w48 32 44 p0 p1 d :=
  ⟨fun h => by have hs := h.2.2.2.1; have := L_w48_ge_45_of_sum_ge_35 h.1 h.2.1 h.2.2.1 (by omega); have := h.2.2.2.2.2; omega,
   fun h => by have hs := h.2.2.2.1; have := L_w48_ge_45_of_sum_ge_35 h.1 h.2.1 h.2.2.1 (by omega); have := h.2.2.2.2.2; omega,
   fun h => by have hs := h.2.2.2.1; have := L_w48_ge_45_of_sum_ge_35 h.1 h.2.1 h.2.2.1 (by omega); have := h.2.2.2.2.2; omega⟩

/-- Filtering `SexticEightFourLayerShadow.frontier` leaves exactly the four `M₄ = 32, b₅ ≥ 45` triples. -/
theorem w48_frontier_filter_eq :
    frontier.filter (fun t => numericallySurvives_w48 t.1 t.2.2) =
      [(32, 36, 45), (32, 36, 46), (32, 36, 47), (32, 36, 48)] := by
  decide +kernel

end FourLayerShadowConnection

end WaringEsymm4.SexticEightW48ThreeAnnihilator
