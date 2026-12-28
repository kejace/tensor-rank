module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.FiniteSingularLocusComplete
import Maxrank444.Real.DivisionTripleLemma
import Maxrank444.Real.DivisionDeltaDichotomy
import Maxrank444.Real.M2CDivisionRank8
import Maxrank444.Real.OvaloidCorollaryDSealed
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic

/-!
# Finite real singular locus

The finite singular rays can be avoided by planes through the identity.
The resulting division triple permits the sealed Pfaffian dichotomy.
-/

noncomputable section
namespace Maxrank444.Real
namespace FiniteZerosClosure

open Matrix Polynomial Set Filter Topology
open Div443

private abbrev Vec := Fin 4 → ℝ
private abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

private theorem leaf_add (T : Tensor3 ℝ 4 4 4) (x y : Vec) :
    leafMatrix T (x + y) = leafMatrix T x + leafMatrix T y := by
  simp [leafMatrix, add_smul, Finset.sum_add_distrib]

private theorem leaf_smul (T : Tensor3 ℝ 4 4 4) (r : ℝ) (x : Vec) :
    leafMatrix T (r • x) = r • leafMatrix T x := by
  simp [leafMatrix, smul_smul, Finset.smul_sum]

private theorem continuous_leaf (T : Tensor3 ℝ 4 4 4) :
    Continuous (leafMatrix T) := by
  unfold leafMatrix
  fun_prop

private theorem charpoly_eval (M : Mat) (r : ℝ) :
    M.charpoly.eval r = (r • (1 : Mat) - M).det := by
  rw [Matrix.eval_charpoly]
  congr 1
  ext i j
  by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem continuous_coeff (k : Fin 4) :
    Continuous (fun M : Mat => M.charpoly.coeff k) := by
  have hev (r : ℝ) : Continuous (fun M : Mat => M.charpoly.eval r) := by
    simp_rw [charpoly_eval]
    exact Continuous.matrix_det (by fun_prop)
  have hexp (M : Mat) (r : ℝ) :
      M.charpoly.eval r = r ^ 4 + M.charpoly.coeff 3 * r ^ 3 +
        M.charpoly.coeff 2 * r ^ 2 + M.charpoly.coeff 1 * r + M.charpoly.coeff 0 := by
    have hdeg : M.charpoly.natDegree = 4 := by simp
    have hlc : M.charpoly.coeff 4 = 1 := by
      simpa [hdeg] using (Matrix.charpoly_monic M).coeff_natDegree
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]
    simp [Finset.sum_range_succ, hlc]
    ring
  fin_cases k
  · change Continuous (fun M : Mat => M.charpoly.coeff 0)
    have h : (fun M : Mat => M.charpoly.coeff 0) = fun M => M.charpoly.eval 0 := by
      funext M
      linarith [hexp M 0]
    rw [h]
    exact hev 0
  · change Continuous (fun M : Mat => M.charpoly.coeff 1)
    have h : (fun M : Mat => M.charpoly.coeff 1) = fun M =>
        (8 * (M.charpoly.eval 1 - M.charpoly.eval (-1)) -
          (M.charpoly.eval 2 - M.charpoly.eval (-2))) / 12 := by
      funext M
      linarith [hexp M 1, hexp M (-1), hexp M 2, hexp M (-2)]
    rw [h]
    fun_prop
  · change Continuous (fun M : Mat => M.charpoly.coeff 2)
    have h : (fun M : Mat => M.charpoly.coeff 2) = fun M =>
        (M.charpoly.eval 1 + M.charpoly.eval (-1)) / 2 - 1 - M.charpoly.eval 0 := by
      funext M
      linarith [hexp M 0, hexp M 1, hexp M (-1)]
    rw [h]
    fun_prop
  · change Continuous (fun M : Mat => M.charpoly.coeff 3)
    have h : (fun M : Mat => M.charpoly.coeff 3) = fun M =>
        ((M.charpoly.eval 2 - M.charpoly.eval (-2)) -
          2 * (M.charpoly.eval 1 - M.charpoly.eval (-1))) / 12 := by
      funext M
      linarith [hexp M 1, hexp M (-1), hexp M 2, hexp M (-2)]
    rw [h]
    fun_prop

private def squareModel (M : Mat) : ℝ[X] :=
  (X ^ 2 + C (M.charpoly.coeff 3 / 2) * X +
    C ((M.charpoly.coeff 2 - (M.charpoly.coeff 3 / 2) ^ 2) / 2)) ^ 2

private theorem squareModel_eq (M : Mat) (α β : ℝ)
    (h : M.charpoly = (X ^ 2 + C α * X + C β) ^ 2) :
    M.charpoly = squareModel M := by
  have h3 := congrArg (fun p : ℝ[X] => p.coeff 3) h
  have h2 := congrArg (fun p : ℝ[X] => p.coeff 2) h
  norm_num [pow_two, Polynomial.coeff_mul, Finset.Nat.antidiagonal_succ,
    Finset.Nat.antidiagonal_zero, Polynomial.coeff_X] at h3 h2
  have hα : M.charpoly.coeff 3 / 2 = α := by linarith
  have hβ : (M.charpoly.coeff 2 - (M.charpoly.coeff 3 / 2) ^ 2) / 2 = β := by
    rw [hα]
    nlinarith
  unfold squareModel
  rw [hβ, hα]
  exact h

private theorem isOpen_nonsquare (T : Tensor3 ℝ 4 4 4) :
    IsOpen {x : Vec | (leafMatrix T x).charpoly ≠ squareModel (leafMatrix T x)} := by
  have hc (r : ℝ) : IsClosed {x : Vec |
      (leafMatrix T x).charpoly.eval r = (squareModel (leafMatrix T x)).eval r} := by
    apply isClosed_eq
    · simp_rw [charpoly_eval]
      exact (Continuous.matrix_det (continuous_const.sub (continuous_leaf T)))
    · have hc2 := (continuous_coeff 2).comp (continuous_leaf T)
      have hc3 := (continuous_coeff 3).comp (continuous_leaf T)
      simp only [squareModel, Polynomial.eval_pow, Polynomial.eval_add,
        Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C]
      exact ((continuous_const.add ((hc3.div_const 2).mul continuous_const)).add
        ((hc2.sub ((hc3.div_const 2).pow 2)).div_const 2)).pow 2
  have heq : {x : Vec | (leafMatrix T x).charpoly = squareModel (leafMatrix T x)} =
      ⋂ r : ℝ, {x | (leafMatrix T x).charpoly.eval r =
        (squareModel (leafMatrix T x)).eval r} := by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_iInter]
    exact ⟨fun h r => congrArg (fun p : ℝ[X] => p.eval r) h, Polynomial.funext⟩
  exact (heq ▸ isClosed_iInter hc).isOpen_compl

private theorem span_small_ne_top (s : Finset Vec) (hs : s.card < 4) :
    Submodule.span ℝ (s : Set Vec) ≠ ⊤ := by
  intro h
  have hd := finrank_span_finset_le_card (R := ℝ) s
  change Module.finrank ℝ (Submodule.span ℝ (s : Set Vec)) ≤ s.card at hd
  rw [h, finrank_top] at hd
  have hdim : Module.finrank ℝ Vec = 4 := by simp
  omega

private theorem dense_avoid_subspace (p : Submodule ℝ Vec) (hp : p ≠ ⊤) :
    Dense (p : Set Vec)ᶜ := by
  rw [← interior_eq_empty_iff_dense_compl]
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  exact hp (p.eq_top_of_nonempty_interior' ⟨x, hx⟩)

private theorem dense_avoid_planes (e : Vec) (S : Finset Vec) :
    Dense {x : Vec | ∀ s ∈ S, x ∉ Submodule.span ℝ ({e, s} : Set Vec)} := by
  classical
  have hd (s : Vec) : Dense (Submodule.span ℝ ({e, s} : Set Vec) : Set Vec)ᶜ := by
    apply dense_avoid_subspace
    have hcard := Finset.card_insert_le e ({s} : Finset Vec)
    simp only [Finset.card_singleton] at hcard
    simpa using span_small_ne_top ({e, s} : Finset Vec) (by omega)
  have hopen (s : Vec) : IsOpen (Submodule.span ℝ ({e, s} : Set Vec) : Set Vec)ᶜ :=
    (Submodule.isClosed_of_finiteDimensional _).isOpen_compl
  have hh := dense_biInter_of_isOpen (fun s _ => hopen s) S.finite_toSet.countable (fun s _ => hd s)
  have heq : (⋂ s ∈ (S : Set Vec), (Submodule.span ℝ ({e, s} : Set Vec) : Set Vec)ᶜ) =
      {x : Vec | ∀ s ∈ S, x ∉ Submodule.span ℝ ({e, s} : Set Vec)} := by
    ext x
    simp
  rwa [heq] at hh

private theorem no_real_root_of_avoid (T : Tensor3 ℝ 4 4 4) (e x : Vec)
    (he : leafMatrix T e = 1) (S : Finset Vec)
    (hfin : ∀ z : Vec, z ≠ 0 → (leafMatrix T z).det = 0 →
      ∃ s ∈ S, ∃ c : ℝ, z = c • s)
    (hx : ∀ s ∈ S, x ∉ Submodule.span ℝ ({e, s} : Set Vec))
    (hSne : S.Nonempty) : ∀ r : ℝ, (leafMatrix T x).charpoly.eval r ≠ 0 := by
  intro r hr
  have hxspan : x ∉ Submodule.span ℝ ({e} : Set Vec) := by
    obtain ⟨s, hs⟩ := hSne
    exact fun h => hx s hs (Submodule.span_mono (by simp) h)
  have hne : r • e - x ≠ 0 := by
    intro h
    apply hxspan
    exact Submodule.mem_span_singleton.mpr ⟨r, sub_eq_zero.mp h⟩
  have hz : (leafMatrix T (r • e - x)).det = 0 := by
    have hh : leafMatrix T (r • e - x) = r • (1 : Mat) - leafMatrix T x := by
      simp [leafMatrix, sub_smul, smul_smul, Finset.sum_sub_distrib, Finset.smul_sum, ← he]
    rw [hh, ← charpoly_eval]
    exact hr
  obtain ⟨s, hs, c, hc⟩ := hfin _ hne hz
  apply hx s hs
  apply Submodule.mem_span_pair.mpr
  refine ⟨r, -c, ?_⟩
  have hxx : x = r • e - c • s := by
    rw [← hc]
    module
  rw [hxx]
  module

private theorem simple_conj_of_nonsquare_no_real (M : Mat)
    (hnn : ∀ r : ℝ, 0 ≤ M.charpoly.eval r)
    (hno : ∀ r : ℝ, M.charpoly.eval r ≠ 0)
    (hns : M.charpoly ≠ squareModel M) :
    ∃ (a b c d : ℝ) (P : Mat), 0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧
      P.det ≠ 0 ∧ P⁻¹ * M * P = spectralBlocks a b c d := by
  rcases nonneg_monic_quartic_trichotomy M.charpoly (by simp)
      (Matrix.charpoly_monic _) hnn with hsq | ⟨r, q, _, _, _, hcp⟩ |
      ⟨m₁, m₂, hm₁, hm₂, hne, hcp⟩
  · obtain ⟨α, β, h⟩ := hsq
    exact False.elim (hns (squareModel_eq M α β h))
  · exact False.elim (hno r (by rw [hcp]; simp))
  · have heval (N : Matrix (Fin 4) (Fin 4) ℂ) (z : ℂ) :
        N.charpoly.eval z = (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - N).det := by
      rw [Matrix.eval_charpoly]
      congr 1
      ext i j
      by_cases h : i = j <;> simp [Matrix.scalar_apply, h]
    have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
      simp [cMat, Matrix.charpoly_map]
    obtain ⟨f₁, hf₁, hker₁⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (by rw [← heval (cMat M) m₁, hmap, hcp]; simp)
    obtain ⟨f₂, hf₂, hker₂⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (by rw [← heval (cMat M) m₂, hmap, hcp]; simp)
    have he₁ : cMat M *ᵥ f₁ = m₁ • f₁ :=
      (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec,
        Matrix.one_mulVec] using hker₁)).symm
    have he₂ : cMat M *ᵥ f₂ = m₂ • f₂ :=
      (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec,
        Matrix.one_mulVec] using hker₂)).symm
    obtain ⟨hPdet, hPMP⟩ :=
      realBasisOfEigenpairs_spec M m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
    refine ⟨m₁.re, m₁.im, m₂.re, m₂.im, realBasisOfEigenpairs f₁ f₂,
      hm₁, hm₂, ?_, hPdet, hPMP⟩
    by_contra! h
    exact hne (Complex.ext h.1 h.2)

private theorem exists_simple_avoiding (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Vec, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Mat) ∈ Submodule.span ℝ (Set.range T))
    (hner : ¬ IsEverywhereRepeatedNormalized T) (e : Vec) (he : leafMatrix T e = 1)
    (S : Finset Vec) (hSne : S.Nonempty)
    (hfin : ∀ z : Vec, z ≠ 0 → (leafMatrix T z).det = 0 →
      ∃ s ∈ S, ∃ c : ℝ, z = c • s) :
    ∃ (x : Vec) (a b c d : ℝ) (P : Mat),
      (leafMatrix T x).charpoly ≠ squareModel (leafMatrix T x) ∧
      (∀ s ∈ S, x ∉ Submodule.span ℝ ({e, s} : Set Vec)) ∧
      0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
      P⁻¹ * leafMatrix T x * P = spectralBlocks a b c d := by
  have hex : ∃ w : Vec, (leafMatrix T w).charpoly ≠ squareModel (leafMatrix T w) := by
    by_contra! hall
    exact hner ⟨h1, fun w => ⟨(leafMatrix T w).charpoly.coeff 3 / 2,
      ((leafMatrix T w).charpoly.coeff 2 -
        ((leafMatrix T w).charpoly.coeff 3 / 2) ^ 2) / 2, hall w⟩⟩
  obtain ⟨x, hns, hx⟩ := (dense_avoid_planes e S).inter_open_nonempty
    _ (isOpen_nonsquare T) hex
  have hno := no_real_root_of_avoid T e x he S hfin hx hSne
  have hnn' (r : ℝ) : 0 ≤ (leafMatrix T x).charpoly.eval r := by
    rw [charpoly_eval]
    have hh : leafMatrix T (r • e - x) = r • (1 : Mat) - leafMatrix T x := by
      simp [leafMatrix, sub_smul, smul_smul, Finset.sum_sub_distrib, Finset.smul_sum, ← he]
    rw [← hh]
    exact hnn _
  obtain ⟨a, b, c, d, P, hb, hd, hne, hP, hconj⟩ :=
    simple_conj_of_nonsquare_no_real _ hnn' hno hns
  exact ⟨x, a, b, c, d, P, hns, hx, hb, hd, hne, hP, hconj⟩

private theorem exists_avoid_three (e x : Vec) (S : Finset Vec) :
    ∃ y : Vec, ∀ s ∈ S, y ∉ Submodule.span ℝ ({e, x, s} : Set Vec) := by
  classical
  have hp (s : Vec) : Submodule.span ℝ ({e, x, s} : Set Vec) ≠ ⊤ := by
    have h1 := Finset.card_insert_le e ({x, s} : Finset Vec)
    have h2 := Finset.card_insert_le x ({s} : Finset Vec)
    simp only [Finset.card_singleton] at h2
    simpa using span_small_ne_top ({e, x, s} : Finset Vec) (by omega)
  have hd := dense_biInter_of_isOpen
    (fun s (_ : s ∈ (S : Set Vec)) =>
      (Submodule.isClosed_of_finiteDimensional (Submodule.span ℝ ({e, x, s} : Set Vec))).isOpen_compl)
    S.finite_toSet.countable (fun s _ => dense_avoid_subspace _ (hp s))
  obtain ⟨y, hy⟩ := hd.nonempty
  exact ⟨y, by simpa using hy⟩

private theorem divisionTriple_of_avoid (T : Tensor3 ℝ 4 4 4) (e x y : Vec)
    (he : leafMatrix T e = 1) (S : Finset Vec) (hSne : S.Nonempty)
    (hfin : ∀ z : Vec, z ≠ 0 → (leafMatrix T z).det = 0 →
      ∃ s ∈ S, ∃ c : ℝ, z = c • s)
    (hx : ∀ s ∈ S, x ∉ Submodule.span ℝ ({e, s} : Set Vec))
    (hy : ∀ s ∈ S, y ∉ Submodule.span ℝ ({e, x, s} : Set Vec)) :
    IsDivisionTriple (leafMatrix T x) (leafMatrix T y) := by
  intro r u t hne hzero
  have hl : leafMatrix T (r • e + u • x + t • y) =
      r • (1 : Mat) + u • leafMatrix T x + t • leafMatrix T y := by
    simp only [leaf_add, leaf_smul, he]
  have hfin' : ∃ s ∈ S, ∃ c : ℝ, r • e + u • x + t • y = c • s := by
    by_cases hz : r • e + u • x + t • y = 0
    · obtain ⟨s, hs⟩ := hSne
      exact ⟨s, hs, 0, by simpa using hz⟩
    · exact hfin _ hz (by rwa [hl])
  obtain ⟨s, hs, c, hc⟩ := hfin'
  have ht : t = 0 := by
    by_contra ht
    apply hy s hs
    let p := Submodule.span ℝ ({e, x, s} : Set Vec)
    have he' : e ∈ p := Submodule.subset_span (by simp)
    have hx' : x ∈ p := Submodule.subset_span (by simp)
    have hs' : s ∈ p := Submodule.subset_span (by simp)
    have hty : t • y ∈ p := by
      have hh := p.sub_mem (p.smul_mem c hs')
        (p.add_mem (p.smul_mem r he') (p.smul_mem u hx'))
      have heq : c • s - (r • e + u • x) = t • y := by rw [← hc]; module
      rwa [heq] at hh
    simpa [smul_smul, inv_mul_cancel₀ ht] using p.smul_mem t⁻¹ hty
  have hu : u = 0 := by
    by_contra hu
    apply hx s hs
    let p := Submodule.span ℝ ({e, s} : Set Vec)
    have he' : e ∈ p := Submodule.subset_span (by simp)
    have hs' : s ∈ p := Submodule.subset_span (by simp)
    have hux : u • x ∈ p := by
      have hh := p.sub_mem (p.smul_mem c hs') (p.smul_mem r he')
      have heq : c • s - r • e = u • x := by rw [← hc, ht]; module
      rwa [heq] at hh
    simpa [smul_smul, inv_mul_cancel₀ hu] using p.smul_mem u⁻¹ hux
  have hr : r = 0 := by
    simp only [ht, hu, zero_smul, add_zero, Matrix.det_smul, Matrix.det_one,
      Fintype.card_fin, mul_one] at hzero
    exact (pow_eq_zero_iff (by decide : (4 : ℕ) ≠ 0)).mp hzero
  rcases hne with h | h | h
  · exact h hr
  · exact h hu
  · exact h ht

private theorem exists_completion (T : Tensor3 ℝ 4 4 4) (e x y : Vec)
    (he : leafMatrix T e = 1)
    (hdiv : IsDivisionTriple (leafMatrix T x) (leafMatrix T y)) :
    ∃ z : Vec, Matrix.det (![e, x, y, z] : Mat) ≠ 0 := by
  classical
  have hind : LinearIndependent ℝ (![e, x, y] : Fin 3 → Vec) := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg i
    have hsum : g 0 • (1 : Mat) + g 1 • leafMatrix T x + g 2 • leafMatrix T y = 0 := by
      have hh := congrArg (leafMatrix T) hg
      have hz : leafMatrix T (0 : Vec) = 0 := by simp [leafMatrix]
      simpa only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, leaf_add, leaf_smul, he, hz] using hh
    have hz : g 0 = 0 ∧ g 1 = 0 ∧ g 2 = 0 := by
      by_contra! h
      have hne : g 0 ≠ 0 ∨ g 1 ≠ 0 ∨ g 2 ≠ 0 := by tauto
      have hh := hdiv (g 0) (g 1) (g 2) hne
      rw [hsum] at hh
      simp at hh
    fin_cases i <;> tauto
  have hp : Submodule.span ℝ (Set.range (![e, x, y] : Fin 3 → Vec)) ≠ ⊤ := by
    have hh := span_small_ne_top ({e, x, y} : Finset Vec) (by
      have h1 := Finset.card_insert_le e ({x, y} : Finset Vec)
      have h2 := Finset.card_insert_le x ({y} : Finset Vec)
      simp only [Finset.card_singleton] at h2
      omega)
    have heq : Set.range (![e, x, y] : Fin 3 → Vec) =
        (({e, x, y} : Finset Vec) : Set Vec) := by
      ext v
      simp [Matrix.range_cons, Matrix.range_empty, or_comm, or_left_comm]
    rwa [heq]
  obtain ⟨z, hz⟩ : ∃ z : Vec, z ∉ Submodule.span ℝ (Set.range (![e, x, y] : Fin 3 → Vec)) := by
    by_contra! hall
    exact hp (Submodule.eq_top_iff'.mpr hall)
  have hind4 : LinearIndependent ℝ (![e, x, y, z] : Mat) := by
    simpa [Fin.snoc] using hind.finSnoc hz
  exact ⟨z, isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det _).mp
    (Matrix.linearIndependent_row_iff_isUnit.mp hind4))⟩

private theorem det_conj (P N : Mat) (hP : P.det ≠ 0) :
    (P⁻¹ * N * P).det = N.det := by
  rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
  field_simp

private theorem charpoly_conj (P N : Mat) (hP : P.det ≠ 0) :
    (P⁻¹ * N * P).charpoly = N.charpoly := by
  rw [Matrix.mul_assoc, Matrix.charpoly_mul_comm, Matrix.mul_assoc,
    Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP), Matrix.mul_one]

private theorem divisionTriple_conj (P M A : Mat) (hP : P.det ≠ 0)
    (hdiv : IsDivisionTriple M A) : IsDivisionTriple (P⁻¹ * M * P) (P⁻¹ * A * P) := by
  intro r s t hne
  have heq : r • (1 : Mat) + s • (P⁻¹ * M * P) + t • (P⁻¹ * A * P) =
      P⁻¹ * (r • (1 : Mat) + s • M + t • A) * P := by
    simp [Matrix.mul_add, Matrix.add_mul,
      Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)]
  rw [heq, det_conj P _ hP]
  exact hdiv r s t hne

private theorem slice_inverse (T T' : Tensor3 ℝ 4 4 4) (R : Mat) (hR : R.det ≠ 0)
    (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j) (k : Fin 4) :
    ∑ j, R⁻¹ k j • T' j = T k := by
  have hinv : R⁻¹ * R = 1 := Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)
  simp_rw [hrel, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  have hrow (l : Fin 4) : ∑ j, (R⁻¹ k j * R j l) • T l = (R⁻¹ * R) k l • T l := by
    rw [← Finset.sum_smul, Matrix.mul_apply]
  simp [hrow, hinv, Matrix.one_apply]

private theorem leaf_slice_map (T : Tensor3 ℝ 4 4 4) (R : Mat) (t : Vec) :
    leafMatrix (fun k => leafMatrix T (R k)) t = leafMatrix T (t ᵥ* R) := by
  simp only [leafMatrix, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  rw [← Finset.sum_smul]
  rfl

private theorem persistent_of_ovaloid (T : Tensor3 ℝ 4 4 4)
    (h : OvaloidCorollaryD.PfaffianNetRankLeOneOnBox T) :
    PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T := by
  obtain ⟨t₀, ε, hε, hnet⟩ := h
  refine ⟨t₀, ε, hε, ?_⟩
  intro t ht Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
  have hh := hnet t ht Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
  unfold PersistentPfaffianNet.pfaffianMinorEq PersistentPfaffianNet.pfaffianBilin
  unfold pfaffianBilinear at hh
  change _ = _ at hh
  dsimp only [skewForm] at hh
  linear_combination 4 * hh

end FiniteZerosClosure

open FiniteZerosClosure Matrix in
/-- Finite projective real determinant zeros reduce to a simple division triple,
whose sealed Pfaffian dichotomy closes using the supplied open-box bound. -/
public theorem semidefinite_finiteZeros_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (hfin : ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 →
      (leafMatrix T x).det = 0 → ∃ s ∈ S, ∃ c : ℝ, x = c • s)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8) :
    HasRankLe T 8 := by
  classical
  by_cases hnetT : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T
  · exact hBox T hnn h1 hnd hner hnetT
  obtain ⟨S, hS⟩ := hfin
  rcases S.eq_empty_or_nonempty with rfl | hSne
  · apply semidefiniteDet_no_real_zeros_hasRankLe_eight
    intro x hx hz
    obtain ⟨s, hs, _⟩ := hS x hx hz
    simp at hs
  obtain ⟨e, he⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp h1
  change leafMatrix T e = 1 at he
  obtain ⟨x, a, b, c, d, P, hns, hx, hb, hd, hne, hP, hconj⟩ :=
    exists_simple_avoiding T hnn h1 hner e he S hSne hS
  obtain ⟨y, hy⟩ := exists_avoid_three e x S
  have hdiv := divisionTriple_of_avoid T e x y he S hSne hS hx hy
  obtain ⟨z, hz⟩ := exists_completion T e x y he hdiv
  let R : Matrix (Fin 4) (Fin 4) ℝ := ![e, x, y, z]
  have hR : R.det ≠ 0 := hz
  let U : Tensor3 ℝ 4 4 4 := fun k => P⁻¹ * leafMatrix T (R k) * P
  have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hPinv : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have hleaf (t : Fin 4 → ℝ) : leafMatrix U t = P⁻¹ * leafMatrix T (t ᵥ* R) * P := by
    rw [← leaf_slice_map]
    simp only [leafMatrix, U, Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
  have hback : HasRankLe U 8 → HasRankLe T 8 := by
    intro hU
    have h0 : HasRankLe (fun k => leafMatrix T (R k)) 8 := by
      convert hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P hU) using 1
      funext k
      simp only [U, Matrix.mul_assoc, hPP, Matrix.mul_one]
      rw [← Matrix.mul_assoc P P⁻¹, hPP, Matrix.one_mul]
    convert hasRankLe_slice_map R⁻¹ h0 using 1
    funext k
    exact (slice_inverse T _ R hR (fun _ => rfl) k).symm
  have hnnU : ∀ t : Fin 4 → ℝ, 0 ≤ (leafMatrix U t).det := by
    intro t
    rw [hleaf, det_conj P _ hP]
    exact hnn _
  have h1U : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) := by
    apply Submodule.subset_span
    exact ⟨0, by simp [U, R, he, hPinv]⟩
  have hnerU : ¬ IsEverywhereRepeatedNormalized U := by
    intro hER
    obtain ⟨α, β, hq⟩ := hER.2 (Pi.single 1 1)
    have ht : leafMatrix U (Pi.single 1 1) = U 1 := by simp [leafMatrix]
    rw [ht] at hq
    change (P⁻¹ * leafMatrix T x * P).charpoly = _ at hq
    rw [charpoly_conj P _ hP] at hq
    exact hns (squareModel_eq _ α β hq)
  by_cases hndU : IsDegenerateSemidefinite U
  · exact hback (degenerate_semidefinite_hasRankLe_eight U hndU)
  have hdiv' := divisionTriple_conj P _ _ hP hdiv
  rw [hconj] at hdiv'
  have hcanon : U = (fun i : Fin 4 =>
      ![1, Div443.spectralBlocks a b c d, P⁻¹ * leafMatrix T y * P,
        P⁻¹ * leafMatrix T z * P] i) := by
    funext k
    fin_cases k <;> simp [U, R, he, hPinv, hconj]
  rcases OvaloidCorollaryD.simple_divisionTriple_dichotomy a b c d hb hd hne
      (P⁻¹ * leafMatrix T y * P) (P⁻¹ * leafMatrix T z * P) hdiv' with h8 | hnet
  · exact hback (hcanon.symm ▸ h8)
  · have hnetU : OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U := hcanon.symm ▸ hnet
    exact hback (hBox U hnnU h1U hndU hnerU (persistent_of_ovaloid U hnetU))

end Maxrank444.Real
