module

public import Maxrank444.Real.UniversalSimpleRootRank8
import Maxrank444.Real.DivisionDeltaDichotomy
import Maxrank444.Real.DivisionEverywhereRepeatedRank8
import Maxrank444.Real.DivisionTripleLemma
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import Mathlib.Tactic

/-!
# Unconditional Real Division 4-Space Rank-8 Theorem

Combines the two sealed halves of the real division 4-space rank bound:
1. Simple-spectrum branch (`Maxrank444.Real.DivisionDeltaDichotomy`):
   `simple_division_fourSpace_hasRankLe_eight_of_conj`
2. Everywhere-repeated branch (`Maxrank444.Real.DivisionEverywhereRepeatedRank8`):
   `everywhere_repeated_division_fourSpace_hasRankLe_eight`

via the real quartic spectral dichotomy and eigenpair block-diagonalization
(`realBasisOfEigenpairs_spec` from `Maxrank444.Real.DivisionTripleLemma`) to prove:

- `isDivisionFourSpace_hasRankLe_eight`: every normalized real division 4-space
  `⟨1, M, A, D⟩` has real tensor rank at most 8.
- `real_division_fourSpace_hasRankLe_eight`: basis-free theorem — every
  `T : Tensor3 ℝ 4 4 4` whose nonzero slice combinations are all nonsingular
  satisfies `HasRankLe T 8`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix

/-! ### Part 1: Real Quartic Spectral Dichotomy and Block Conjugation -/

private theorem scalar_eq_smul_one {K : Type*} [CommRing K] (t : K) :
    Matrix.scalar (Fin 4) t = t • (1 : Matrix (Fin 4) (Fin 4) K) := by
  ext i j
  by_cases h : i = j
  · subst h; simp [Matrix.scalar_apply]
  · simp [Matrix.scalar_apply, h]

private theorem eval_map_ofReal_star (p : Polynomial ℝ) (z : ℂ) :
    (p.map Complex.ofRealHom).eval (star z) =
      star ((p.map Complex.ofRealHom).eval z) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [Polynomial.map_add, Polynomial.eval_add, star_add, hp, hq]
  | monomial n a => simp [Polynomial.map_monomial]

private theorem quadPoly_map_ofReal (m : ℂ) :
    (Polynomial.X ^ 2 - Polynomial.C (2 * m.re) * Polynomial.X +
      Polynomial.C (Complex.normSq m)).map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) := by
  apply Polynomial.funext; intro z
  have hsq : m * star m = (Complex.normSq m : ℂ) := Complex.mul_conj m
  have hsum : m + star m = ((2 * m.re : ℝ) : ℂ) := by
    apply Complex.ext
    · simp; ring
    · simp
  simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_sub,
    Polynomial.eval₂_mul, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
    Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
    Complex.ofRealHom_eq_coe]
  linear_combination z * hsum - hsq

private theorem real_charpoly_factor_two_quadratics (M : Mat)
    (hno : ∀ r : ℝ, (r • (1 : Mat) - M).det ≠ 0) :
    ∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧
      M.charpoly =
        (Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X +
          Polynomial.C (Complex.normSq m₁)) *
        (Polynomial.X ^ 2 - Polynomial.C (2 * m₂.re) * Polynomial.X +
          Polynomial.C (Complex.normSq m₂)) := by
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
    simp [cMat, Matrix.charpoly_map]
  have hmon : M.charpoly.Monic := Matrix.charpoly_monic M
  have hdeg : M.charpoly.natDegree = 4 := by simp
  have hno_real_root (r : ℝ) : M.charpoly.eval r ≠ 0 := by
    rw [Matrix.eval_charpoly, scalar_eq_smul_one]
    exact hno r
  have hno_real_croot (z : ℂ) (hz : (cMat M).charpoly.eval z = 0) : z.im ≠ 0 := by
    intro him
    have hzr : z = Complex.ofRealHom z.re := Complex.ext rfl (by simpa using him)
    rw [hzr, hmap, Polynomial.eval_map_apply] at hz
    exact hno_real_root z.re (Complex.ofReal_eq_zero.mp hz)
  have hdeg_c : (cMat M).charpoly.degree ≠ 0 := by
    rw [hmap, Polynomial.degree_map_eq_of_injective Complex.ofReal_injective,
      Polynomial.degree_eq_natDegree hmon.ne_zero, hdeg]
    decide
  obtain ⟨z₁, hz₁⟩ := IsAlgClosed.exists_root (cMat M).charpoly hdeg_c
  have hz₁_im : z₁.im ≠ 0 := hno_real_croot z₁ hz₁
  let m₁ : ℂ := if 0 < z₁.im then z₁ else star z₁
  have hm₁_pos : 0 < m₁.im := by
    dsimp [m₁]; split_ifs with h
    · exact h
    · simp; exact lt_of_le_of_ne (le_of_not_gt h) hz₁_im
  have hm₁_root : (cMat M).charpoly.eval m₁ = 0 := by
    dsimp [m₁]; split_ifs with h
    · exact hz₁
    · rw [hmap]
      change (M.charpoly.map Complex.ofRealHom).eval (star z₁) = 0
      rw [eval_map_ofReal_star, ← hmap, hz₁, star_zero]
  let q₁ : Polynomial ℝ :=
    Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X +
      Polynomial.C (Complex.normSq m₁)
  have hq₁_map : q₁.map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) :=
    quadPoly_map_ofReal m₁
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁_map
    rw [Polynomial.natDegree_map_eq_of_injective Complex.ofReal_injective] at this
    rw [this, Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
      Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
  have hq₁_monic : q₁.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hq₁_deg]
    have h1 : (q₁.map Complex.ofRealHom).coeff 2 = 1 := by
      rw [hq₁_map]
      have hdeg2 :
          ((Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁))).natDegree = 2 := by
        rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
          Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
      rw [← hdeg2]
      exact ((Polynomial.monic_X_sub_C m₁).mul (Polynomial.monic_X_sub_C (star m₁))).coeff_natDegree
    rw [Polynomial.coeff_map] at h1
    exact Complex.ofReal_injective (by simpa using h1)
  have hq₁_dvd : q₁ ∣ M.charpoly := by
    have hdvd_c : q₁.map Complex.ofRealHom ∣ M.charpoly.map Complex.ofRealHom := by
      rw [hq₁_map]
      have h1 : (Polynomial.X - Polynomial.C m₁) ∣ M.charpoly.map Complex.ofRealHom :=
        Polynomial.dvd_iff_isRoot.mpr (by rwa [← hmap])
      have h2 : (Polynomial.X - Polynomial.C (star m₁)) ∣ M.charpoly.map Complex.ofRealHom := by
        apply Polynomial.dvd_iff_isRoot.mpr
        rw [Polynomial.IsRoot, eval_map_ofReal_star, ← hmap, hm₁_root, star_zero]
      have hcop : IsCoprime (Polynomial.X - Polynomial.C m₁)
          (Polynomial.X - Polynomial.C (star m₁)) := by
        have hne_c : m₁ ≠ star m₁ := fun h => by
          have := congrArg Complex.im h; simp at this; linarith
        exact Polynomial.isCoprime_X_sub_C_of_isUnit_sub
          (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne_c))
      exact hcop.mul_dvd h1 h2
    have hmod_c : (M.charpoly %ₘ q₁).map Complex.ofRealHom = 0 := by
      rw [Polynomial.map_modByMonic _ hq₁_monic,
        Polynomial.modByMonic_eq_zero_iff_dvd (hq₁_monic.map _)]
      exact hdvd_c
    have hmod : M.charpoly %ₘ q₁ = 0 :=
      Polynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa using hmod_c)
    exact (Polynomial.modByMonic_eq_zero_iff_dvd hq₁_monic).mp hmod
  obtain ⟨q₂, hq₂_eq⟩ := hq₁_dvd
  have hq₂_monic : q₂.Monic := hq₁_monic.of_mul_monic_left (hq₂_eq ▸ hmon)
  have hq₂_deg : q₂.natDegree = 2 := by
    have h := congrArg Polynomial.natDegree hq₂_eq
    rw [hdeg, Polynomial.natDegree_mul hq₁_monic.ne_zero hq₂_monic.ne_zero, hq₁_deg] at h
    omega
  let b₂ : ℝ := q₂.coeff 1
  let c₂ : ℝ := q₂.coeff 0
  have hq₂_form : q₂ = Polynomial.X ^ 2 + Polynomial.C b₂ * Polynomial.X + Polynomial.C c₂ := by
    apply Polynomial.funext; intro r
    rw [Polynomial.eval_eq_sum_range' (n := 3) (by omega)]
    have hlc : q₂.coeff 2 = 1 := by rw [← hq₂_deg]; exact hq₂_monic.coeff_natDegree
    simp [Finset.sum_range_succ, b₂, c₂, hlc]; ring
  have hdisc_pos : 0 < 4 * c₂ - b₂ ^ 2 := by
    by_contra hle
    have hge : 0 ≤ b₂ ^ 2 - 4 * c₂ := by linarith
    let r : ℝ := (-b₂ + Real.sqrt (b₂ ^ 2 - 4 * c₂)) / 2
    have hqr : q₂.eval r = 0 := by
      rw [hq₂_form]; simp [r]
      have hsq : Real.sqrt (b₂ ^ 2 - 4 * c₂) ^ 2 = b₂ ^ 2 - 4 * c₂ := Real.sq_sqrt hge
      linear_combination hsq / 4
    exact hno_real_root r (by rw [hq₂_eq, Polynomial.eval_mul, hqr, mul_zero])
  let m₂ : ℂ := ⟨-b₂ / 2, Real.sqrt (4 * c₂ - b₂ ^ 2) / 2⟩
  have hm₂_pos : 0 < m₂.im := div_pos (Real.sqrt_pos.mpr hdisc_pos) two_pos
  have hq₂_m₂ : q₂ = Polynomial.X ^ 2 - Polynomial.C (2 * m₂.re) * Polynomial.X +
      Polynomial.C (Complex.normSq m₂) := by
    have hm₂_re : 2 * m₂.re = -b₂ := by simp [m₂]; ring
    have hm₂_ns : Complex.normSq m₂ = c₂ := by
      have hsq : Real.sqrt (4 * c₂ - b₂ ^ 2) ^ 2 = 4 * c₂ - b₂ ^ 2 := Real.sq_sqrt hdisc_pos.le
      simp [m₂, Complex.normSq_apply]
      linear_combination hsq / 4
    rw [hq₂_form, hm₂_re, hm₂_ns, map_neg, neg_mul, sub_neg_eq_add]
  refine ⟨m₁, m₂, hm₁_pos, hm₂_pos, ?_⟩
  rw [hq₂_eq, hq₂_m₂]

private theorem exists_spectralBlocks_conj_of_not_repeated (M : Mat)
    (hno : ∀ r : ℝ, (r • (1 : Mat) - M).det ≠ 0)
    (hnotrep : ¬ ∃ α β : ℝ, M.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    ∃ (a b c d : ℝ) (P : Mat),
      0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
      P⁻¹ * M * P = spectralBlocks a b c d := by
  obtain ⟨m₁, m₂, hm₁, hm₂, hcp⟩ := real_charpoly_factor_two_quadratics M hno
  have hne : m₁ ≠ m₂ := by
    intro heq
    subst heq
    exact hnotrep ⟨m₁.re, Complex.normSq m₁, by simpa [pow_two] using hcp⟩
  have hne_ab : m₁.re ≠ m₂.re ∨ m₁.im ≠ m₂.im := by
    by_contra! h
    exact hne (Complex.ext h.1 h.2)
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
    simp [cMat, Matrix.charpoly_map]
  have hdet₁ : (m₁ • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det = 0 := by
    rw [← scalar_eq_smul_one, ← Matrix.eval_charpoly, hmap, hcp,
      Polynomial.map_mul, Polynomial.eval_mul, quadPoly_map_ofReal m₁]
    simp
  have hdet₂ : (m₂ • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det = 0 := by
    rw [← scalar_eq_smul_one, ← Matrix.eval_charpoly, hmap, hcp,
      Polynomial.map_mul, Polynomial.eval_mul, quadPoly_map_ofReal m₂]
    simp
  obtain ⟨f₁, hf₁, hker₁⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet₁
  obtain ⟨f₂, hf₂, hker₂⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet₂
  have he₁ : cMat M *ᵥ f₁ = m₁ • f₁ := by
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hker₁
    exact hker₁.symm
  have he₂ : cMat M *ᵥ f₂ = m₂ • f₂ := by
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hker₂
    exact hker₂.symm
  obtain ⟨hPdet, hPMP⟩ :=
    realBasisOfEigenpairs_spec M m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
  exact ⟨m₁.re, m₁.im, m₂.re, m₂.im, realBasisOfEigenpairs f₁ f₂, hm₁, hm₂, hne_ab, hPdet, hPMP⟩

private theorem smul_one_charpoly_repeated (r : ℝ) :
    (r • (1 : Mat)).charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * r) * Polynomial.X + Polynomial.C (r ^ 2)) ^ 2 := by
  apply Polynomial.funext; intro t
  rw [Matrix.eval_charpoly, scalar_eq_smul_one]
  have hdiag : t • (1 : Mat) - r • (1 : Mat) = Matrix.diagonal (fun _ : Fin 4 => t - r) := by
    ext i j
    by_cases h : i = j
    · subst h; simp
    · simp [h]
  rw [hdiag, Matrix.det_diagonal]
  simp
  ring

/-! ### Part 2: Slice-Basis Change for Real Division 4-Spaces -/

private theorem exists_divisionFourSpace_replace_first
    (M A D : Mat) (hdiv : IsDivisionFourSpace M A D)
    (r x y z : ℝ) (hxyz : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) :
    let X := r • (1 : Mat) + x • M + y • A + z • D
    ∃ A' D' : Mat, IsDivisionFourSpace X A' D' ∧
      (HasRankLe (fun i : Fin 4 => ![1, X, A', D'] i) 8 →
        HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8) := by
  dsimp only
  set X : Mat := r • (1 : Mat) + x • M + y • A + z • D
  by_cases hx : x ≠ 0
  · refine ⟨A, D, ?_, ?_⟩
    · intro r₀ s₀ t₀ u₀ hne
      have hcomb : r₀ • (1 : Mat) + s₀ • X + t₀ • A + u₀ • D =
          (r₀ + s₀ * r) • (1 : Mat) + (s₀ * x) • M + (s₀ * y + t₀) • A + (s₀ * z + u₀) • D := by
        dsimp only [X]; module
      rw [hcomb]; apply hdiv
      by_contra! hz
      have hs0 : s₀ = 0 := (mul_eq_zero.mp hz.2.1).resolve_right hx
      subst hs0; simp at hz
      rcases hne with h | h | h | h <;> tauto
    · intro hrank
      let Rinv : Mat := !![1, 0, 0, 0; -r / x, 1 / x, -y / x, -z / x; 0, 0, 1, 0; 0, 0, 0, 1]
      convert hasRankLe_slice_map Rinv hrank using 1
      ext k i j
      fin_cases k
      · simp [Fin.sum_univ_four, Rinv]
      · simp [Fin.sum_univ_four, Rinv, X]; field_simp [hx]; ring
      · simp [Fin.sum_univ_four, Rinv]
      · simp [Fin.sum_univ_four, Rinv]
  · by_cases hy : y ≠ 0
    · refine ⟨M, D, ?_, ?_⟩
      · intro r₀ s₀ t₀ u₀ hne
        have hcomb : r₀ • (1 : Mat) + s₀ • X + t₀ • M + u₀ • D =
            (r₀ + s₀ * r) • (1 : Mat) + (s₀ * x + t₀) • M + (s₀ * y) • A + (s₀ * z + u₀) • D := by
          dsimp only [X]; module
        rw [hcomb]; apply hdiv
        by_contra! hz
        have hs0 : s₀ = 0 := (mul_eq_zero.mp hz.2.2.1).resolve_right hy
        subst hs0; simp at hz
        rcases hne with h | h | h | h <;> tauto
      · intro hrank
        let Rinv : Mat := !![1, 0, 0, 0; 0, 0, 1, 0; -r / y, 1 / y, -x / y, -z / y; 0, 0, 0, 1]
        convert hasRankLe_slice_map Rinv hrank using 1
        ext k i j
        fin_cases k
        · simp [Fin.sum_univ_four, Rinv]
        · simp [Fin.sum_univ_four, Rinv]
        · simp [Fin.sum_univ_four, Rinv, X]; field_simp [hy]; ring
        · simp [Fin.sum_univ_four, Rinv]
    · have hz : z ≠ 0 := by tauto
      refine ⟨M, A, ?_, ?_⟩
      · intro r₀ s₀ t₀ u₀ hne
        have hcomb : r₀ • (1 : Mat) + s₀ • X + t₀ • M + u₀ • A =
            (r₀ + s₀ * r) • (1 : Mat) + (s₀ * x + t₀) • M + (s₀ * y + u₀) • A + (s₀ * z) • D := by
          dsimp only [X]; module
        rw [hcomb]; apply hdiv
        by_contra! hzero
        have hs0 : s₀ = 0 := (mul_eq_zero.mp hzero.2.2.2).resolve_right hz
        subst hs0; simp at hzero
        rcases hne with h | h | h | h <;> tauto
      · intro hrank
        let Rinv : Mat := !![1, 0, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1; -r / z, 1 / z, -x / z, -y / z]
        convert hasRankLe_slice_map Rinv hrank using 1
        ext k i j
        fin_cases k
        · simp [Fin.sum_univ_four, Rinv]
        · simp [Fin.sum_univ_four, Rinv]
        · simp [Fin.sum_univ_four, Rinv]
        · simp [Fin.sum_univ_four, Rinv, X]; field_simp [hz]; ring

/-! ### Part 3: Unconditional Real Division 4-Space Rank-8 Theorems -/

/-- **Unconditional Normalized Real Division 4-Space Rank-8 Theorem**:
every 4-dimensional real division space `⟨1, M, A, D⟩` has real tensor rank at most 8. -/
public theorem isDivisionFourSpace_hasRankLe_eight
    (M A D : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : IsDivisionFourSpace M A D) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  by_cases hrep : ∀ r x y z : ℝ,
      let X := r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + x • M + y • A + z • D
      ∃ α β : ℝ, X.charpoly =
        (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2
  · exact everywhere_repeated_division_fourSpace_hasRankLe_eight M A D hdiv hrep
  · push Not at hrep
    obtain ⟨r, x, y, z, hnotrep⟩ := hrep
    set X : Mat := r • (1 : Mat) + x • M + y • A + z • D
    have hxyz : x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0 := by
      by_contra! h0
      rcases h0 with ⟨hx, hy, hz⟩
      have hXr : X = r • (1 : Mat) := by simp [X, hx, hy, hz]
      exact hnotrep ⟨r, r ^ 2, by rw [hXr]; exact smul_one_charpoly_repeated r⟩
    have hno : ∀ t : ℝ, (t • (1 : Mat) - X).det ≠ 0 := by
      intro t
      have hcomb : t • (1 : Mat) - X =
          (t - r) • (1 : Mat) + (-x) • M + (-y) • A + (-z) • D := by
        dsimp only [X]; module
      rw [hcomb]; apply hdiv
      rcases hxyz with hx | hy | hz
      · exact Or.inr (Or.inl (neg_ne_zero.mpr hx))
      · exact Or.inr (Or.inr (Or.inl (neg_ne_zero.mpr hy)))
      · exact Or.inr (Or.inr (Or.inr (neg_ne_zero.mpr hz)))
    obtain ⟨a, b, c, d, P, hb, hd, hne, hP, hconj⟩ :=
      exists_spectralBlocks_conj_of_not_repeated X hno hnotrep
    obtain ⟨A', D', hdiv', hback⟩ :=
      exists_divisionFourSpace_replace_first M A D hdiv r x y z hxyz
    exact hback (simple_division_fourSpace_hasRankLe_eight_of_conj
      a b c d hb hd hne X A' D' P hP hconj hdiv')

/-- **Unconditional, Basis-Free Real Division 4-Space Rank-8 Theorem**:
every real `4 × 4 × 4` tensor whose nonzero frontal-slice combinations are all
nonsingular has real tensor rank at most 8. -/
public theorem real_division_fourSpace_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hdiv : ∀ c : Fin 4 → ℝ, c ≠ 0 → (∑ k, c k • T k).det ≠ 0) :
    HasRankLe T 8 := by
  have hT0 : (T 0).det ≠ 0 := by
    have hc : (Pi.single 0 (1 : ℝ) : Fin 4 → ℝ) ≠ 0 := by
      intro h; have := congrFun h 0; norm_num at this
    simpa using hdiv (Pi.single 0 1) hc
  let L : Mat := (T 0)⁻¹
  have hL : L.det ≠ 0 := by
    dsimp [L]; rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hT0
  have hdivL : IsDivisionFourSpace (L * T 1) (L * T 2) (L * T 3) := by
    intro r s t u hne
    let c : Fin 4 → ℝ := ![r, s, t, u]
    have hc : c ≠ 0 := by
      intro h
      have h0 := congrFun h 0; have h1 := congrFun h 1
      have h2 := congrFun h 2; have h3 := congrFun h 3
      simp [c] at h0 h1 h2 h3
      rcases hne with h' | h' | h' | h' <;> tauto
    have hcomb : r • (1 : Mat) + s • (L * T 1) + t • (L * T 2) + u • (L * T 3) =
        L * (∑ k : Fin 4, c k • T k) := by
      rw [Fin.sum_univ_four, Matrix.mul_add, Matrix.mul_add, Matrix.mul_add,
        Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_smul]
      simp only [c, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        L, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hT0)]
    rw [hcomb, Matrix.det_mul]
    exact mul_ne_zero hL (hdiv c hc)
  have hrank := isDivisionFourSpace_hasRankLe_eight (L * T 1) (L * T 2) (L * T 3) hdivL
  convert hasRankLe_mul_left (T 0) hrank using 1
  funext k
  fin_cases k <;>
    simp [L, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hT0)]


end Maxrank444.Real.Div443
