module

public import Maxrank444.Real.GeneralSkewOvaloidFactorizationSealed
import Mathlib.RingTheory.MvPolynomial.Homogeneous
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# Complex-to-Real Reducibility Closure and Quaternion `SO(4)` Normal Form

Closes the remaining audited R62 §§2–3 theorems on top of
`GeneralSkewOvaloidFactorizationSealed`:

1. **Complex reducibility → Real factor data & Rank ≤ 8 (R62 §3.2, Theorem 3.2,
   Corollary 3.3):** `generalSkew_not_irreducible_imp_realFactorData`,
   `generalSkew_not_irreducible_imp_locus`, `generalSkew_not_irreducible_iff_locus`,
   and `generalSkew_reducible_hasRankLe_eight`.
2. **Quaternion definite-skew normal form & `SO(4)` diagonalization (R62 §2,
   Lemma 2.1, Lemma 3.1):** `quatR`, `quatL`, `pfaffian4_quatL_add_quatR`,
   `det_quatL_add_quatR`, `pfaffian4_congruence`, `det_fourColumns_quatR`,
   `det_quatColumnForm_symmetric`, `quatSO4_mem_SO4`, `quatSO4_conj_quatR`,
   `quatSO4_conj_quatL`, `so4_preserves_quatR`, `so4_preserves_quatL`,
   `symmetric_so4_diagonalize_preserving_quat`, and `generalSkew_hyperplane_division`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.AxisOvaloid
open Matrix MvPolynomial
open scoped BigOperators

/-! ### Part 1: Homogeneous Factor Splitting & Irreducibility of `x² + y² + z²` -/

private theorem homogeneousComponent_of_isHomogeneous {σ : Type*}
    {p : MvPolynomial σ ℂ} {n k : ℕ} (hp : p.IsHomogeneous n) :
    homogeneousComponent k p = if k = n then p else 0 := by
  ext m; rw [coeff_homogeneousComponent]
  by_cases hkn : k = n
  · subst hkn; simp only [↓reduceIte]
    split_ifs with hdeg
    · rfl
    · exact (hp.coeff_eq_zero hdeg).symm
  · simp only [hkn, ↓reduceIte, AddMonoidAlgebra.coeff_zero]
    split_ifs with hdeg
    · exact hp.coeff_eq_zero (by omega)
    · rfl

private theorem homogeneousComponent_mul {σ : Type*} (p q : MvPolynomial σ ℂ) (k : ℕ) :
    homogeneousComponent k (p * q) =
      ∑ i ∈ Finset.range (p.totalDegree + 1), ∑ j ∈ Finset.range (q.totalDegree + 1),
        if k = i + j then homogeneousComponent i p * homogeneousComponent j q else 0 := by
  have hcomp (i j : ℕ) : homogeneousComponent k (homogeneousComponent i p * homogeneousComponent j q) =
      if k = i + j then homogeneousComponent i p * homogeneousComponent j q else 0 :=
    homogeneousComponent_of_isHomogeneous
      ((homogeneousComponent_isHomogeneous i p).mul (homogeneousComponent_isHomogeneous j q))
  conv_lhs => rw [← sum_homogeneousComponent p, ← sum_homogeneousComponent q, Finset.sum_mul]
  simp_rw [Finset.mul_sum, map_sum, hcomp]

private theorem homogeneousComponent_top_ne_zero {σ : Type*}
    {p : MvPolynomial σ ℂ} (hp : p ≠ 0) : homogeneousComponent p.totalDegree p ≠ 0 := by
  intro hzero
  obtain ⟨m, hm, hmax⟩ := Finset.exists_max_image p.support Finsupp.degree (support_nonempty.mpr hp)
  have hdeg : Finsupp.degree m = p.totalDegree :=
    le_antisymm (le_totalDegree hm) (Finset.sup_le fun s hs => hmax s hs)
  have hc := congrArg (fun f : MvPolynomial σ ℂ => f.coeff m) hzero
  rw [coeff_homogeneousComponent, ite_eq_left_iff.mpr (fun h => absurd hdeg h),
    AddMonoidAlgebra.coeff_zero] at hc
  exact (mem_support_iff.mp hm) hc

private theorem isHomogeneous_factors_of_mul {σ : Type*} {f g h : MvPolynomial σ ℂ} {n : ℕ}
    (hf : f.IsHomogeneous n) (hf0 : f ≠ 0) (hmul : f = g * h) :
    g.IsHomogeneous g.totalDegree ∧ h.IsHomogeneous h.totalDegree ∧
      g.totalDegree + h.totalDegree = n := by
  classical
  have hg0 : g ≠ 0 := fun hg => hf0 (by rw [hmul, hg, zero_mul])
  have hh0 : h ≠ 0 := fun hh => hf0 (by rw [hmul, hh, mul_zero])
  have htg := homogeneousComponent_top_ne_zero hg0
  have hth := homogeneousComponent_top_ne_zero hh0
  have exg : ∃ i, homogeneousComponent i g ≠ 0 := ⟨g.totalDegree, htg⟩
  have exh : ∃ j, homogeneousComponent j h ≠ 0 := ⟨h.totalDegree, hth⟩
  let a := Nat.find exg; let b := Nat.find exh
  have ha_ne : homogeneousComponent a g ≠ 0 := Nat.find_spec exg
  have hb_ne : homogeneousComponent b h ≠ 0 := Nat.find_spec exh
  have ha_min : ∀ i < a, homogeneousComponent i g = 0 := fun i hi => not_not.mp (Nat.find_min exg hi)
  have hb_min : ∀ j < b, homogeneousComponent j h = 0 := fun j hj => not_not.mp (Nat.find_min exh hj)
  have ha_le : a ≤ g.totalDegree := Nat.find_min' exg htg
  have hb_le : b ≤ h.totalDegree := Nat.find_min' exh hth
  have hlow_prod : homogeneousComponent (a + b) (g * h) =
      homogeneousComponent a g * homogeneousComponent b h := by
    rw [homogeneousComponent_mul, Finset.sum_eq_single a]
    · rw [Finset.sum_eq_single b]; · simp
      · intro j _ hjb; exact ite_eq_right_iff.mpr (fun heq => by omega)
      · intro hbn; exact absurd (Finset.mem_range.mpr (by omega)) hbn
    · intro i _ hia; refine Finset.sum_eq_zero fun j _ => ?_
      split_ifs with heq
      · rcases lt_or_gt_of_ne hia with hlt | hgt
        · rw [ha_min i hlt, zero_mul]
        · rw [hb_min j (by omega), mul_zero]
      · rfl
    · intro han; exact absurd (Finset.mem_range.mpr (by omega)) han
  have htop_prod : homogeneousComponent (g.totalDegree + h.totalDegree) (g * h) =
      homogeneousComponent g.totalDegree g * homogeneousComponent h.totalDegree h := by
    rw [homogeneousComponent_mul, Finset.sum_eq_single g.totalDegree]
    · rw [Finset.sum_eq_single h.totalDegree]; · simp
      · intro j hj hne; rw [Finset.mem_range] at hj; exact ite_eq_right_iff.mpr (fun heq => by omega)
      · intro hm; exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self _)) hm
    · intro i hi hne; rw [Finset.mem_range] at hi; refine Finset.sum_eq_zero fun j hj => ?_
      rw [Finset.mem_range] at hj; exact ite_eq_right_iff.mpr (fun heq => by omega)
    · intro hm; exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self _)) hm
  have hlow_eq : a + b = n := by
    by_contra hne; have h1 := homogeneousComponent_of_isHomogeneous (k := a + b) hf
    rw [ite_eq_right_iff.mpr (fun h => absurd h hne), hmul, hlow_prod] at h1
    exact mul_ne_zero ha_ne hb_ne h1
  have htop_eq : g.totalDegree + h.totalDegree = n := by
    by_contra hne; have h1 := homogeneousComponent_of_isHomogeneous (k := g.totalDegree + h.totalDegree) hf
    rw [ite_eq_right_iff.mpr (fun h => absurd h hne), hmul, htop_prod] at h1
    exact mul_ne_zero htg hth h1
  have collapse : ∀ (p : MvPolynomial σ ℂ) (k : ℕ), k = p.totalDegree →
      (∀ i < k, homogeneousComponent i p = 0) → p.IsHomogeneous p.totalDegree := by
    intro p k hk hmin
    have hpe : p = homogeneousComponent p.totalDegree p := by
      conv_lhs => rw [← sum_homogeneousComponent p]
      rw [Finset.sum_eq_single p.totalDegree]
      · intro i hi hne; rw [Finset.mem_range] at hi; exact hmin i (by omega)
      · intro hm; exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self _)) hm
    have hhom := homogeneousComponent_isHomogeneous p.totalDegree p
    rwa [← hpe] at hhom
  exact ⟨collapse g a (by omega) ha_min, collapse h b (by omega) hb_min, htop_eq⟩

private theorem totalDegree_pos_of_not_isUnit {σ : Type*}
    {g : MvPolynomial σ ℂ} (hg0 : g ≠ 0) (hnu : ¬ IsUnit g) : 0 < g.totalDegree := by
  by_contra h
  have hd : g.totalDegree = 0 := by omega
  rw [totalDegree_eq_zero_iff_eq_C] at hd
  have hc0 : g.coeff 0 ≠ 0 := fun hc => hg0 (by rw [hd, hc, map_zero])
  exact hnu (by rw [hd]; exact (Ne.isUnit hc0).map C)

/-- The ternary sum-of-squares quadric `y₁² + y₂² + y₃²` over `ℂ`. -/
def sumThreeSquares : MvPolynomial (Fin 3) ℂ := X 0 ^ 2 + X 1 ^ 2 + X 2 ^ 2

private theorem sumThreeSquares_ne_zero : sumThreeSquares ≠ 0 := fun h => by
  have he := congrArg (eval ![1, 0, 0]) h; simp [sumThreeSquares] at he

private theorem sumThreeSquares_isHomogeneous : sumThreeSquares.IsHomogeneous 2 := by
  have hx (i : Fin 3) : ((X i : MvPolynomial (Fin 3) ℂ) ^ 2).IsHomogeneous 2 := by
    simpa using (isHomogeneous_X ℂ i).pow 2
  exact ((hx 0).add (hx 1)).add (hx 2)

private theorem degree_eq_sum_fin {n : ℕ} (d : Fin n →₀ ℕ) :
    Finsupp.degree d = ∑ i : Fin n, d i := by
  rw [Finsupp.degree_apply]
  exact Finset.sum_subset (Finset.subset_univ _) fun i _ hi => by
    simpa [Finsupp.mem_support_iff] using hi

private theorem fin_deg1_eq_single {n : ℕ} {d : Fin n →₀ ℕ} (hsum : ∑ i : Fin n, d i = 1) :
    ∃ i₀ : Fin n, d = Finsupp.single i₀ 1 := by
  obtain ⟨i₀, hi₀⟩ : ∃ i₀ : Fin n, d i₀ ≠ 0 := by
    by_contra hall; push Not at hall; simp [hall] at hsum
  have hge : d i₀ ≤ ∑ i : Fin n, d i :=
    Finset.single_le_sum (f := d) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i₀)
  refine ⟨i₀, ?_⟩; ext j
  by_cases hj : j = i₀
  · subst hj; simp; omega
  · have hle : d i₀ + d j ≤ ∑ i : Fin n, d i :=
      Finset.add_le_sum (f := d) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i₀)
        (Finset.mem_univ j) (Ne.symm hj)
    rw [Finsupp.single_eq_of_ne hj]; omega

private theorem homog_deg1_eq {n : ℕ} {u : MvPolynomial (Fin n) ℂ} (hu : u.IsHomogeneous 1) :
    u = ∑ i : Fin n, C (u.coeff (Finsupp.single i 1)) * X i := by
  have ht (i : Fin n) (c : ℂ) : C c * (X i : MvPolynomial (Fin n) ℂ) =
      monomial (Finsupp.single i 1) c := by rw [X, C_mul_monomial, mul_one]
  simp_rw [ht]; ext d; rw [coeff_sum]; simp_rw [coeff_monomial]
  by_cases hd : Finsupp.degree d = 1
  · obtain ⟨i₀, rfl⟩ := fin_deg1_eq_single (by rwa [← degree_eq_sum_fin] : ∑ i : Fin n, d i = 1)
    rw [Finset.sum_eq_single i₀]; · simp
    · intro i _ hne; exact ite_eq_right_iff.mpr fun heq => by
        have := congrArg (fun f => f i) heq; simp [hne] at this
    · intro h; exact absurd (Finset.mem_univ _) h
  · rw [hu.coeff_eq_zero hd]; symm
    refine Finset.sum_eq_zero fun i _ => ite_eq_right_iff.mpr fun heq => ?_
    exfalso; apply hd; rw [← heq, degree_eq_sum_fin]; simp [Finsupp.single_apply]

private theorem homog_deg2_eq {n : ℕ} {u : MvPolynomial (Fin n) ℂ} (hu : u.IsHomogeneous 2) :
    u = ∑ i : Fin n, ∑ j : Fin n,
      if i ≤ j then C (u.coeff (Finsupp.single i 1 + Finsupp.single j 1)) * X i * X j else 0 := by
  have ht (i j : Fin n) (c : ℂ) : C c * (X i : MvPolynomial (Fin n) ℂ) * X j =
      monomial (Finsupp.single i 1 + Finsupp.single j 1) c := by
    rw [X, C_mul_monomial, mul_one, X, monomial_mul_monomial, mul_one]
  simp_rw [ht]; ext d; simp_rw [coeff_sum]
  have hci (i j : Fin n) :
      (if i ≤ j then monomial (Finsupp.single i 1 + Finsupp.single j 1)
        (u.coeff (Finsupp.single i 1 + Finsupp.single j 1)) else 0).coeff d =
      if i ≤ j ∧ Finsupp.single i 1 + Finsupp.single j 1 = d then u.coeff d else 0 := by
    by_cases h1 : i ≤ j
    · by_cases h2 : Finsupp.single i 1 + Finsupp.single j 1 = d <;> simp [h1, h2, coeff_monomial]
    · simp [h1, AddMonoidAlgebra.coeff_zero]
  simp_rw [hci]
  have hp_inj : ∀ i j i' j' : Fin n, i ≤ j → i' ≤ j' →
      Finsupp.single i 1 + Finsupp.single j 1 = Finsupp.single i' 1 + Finsupp.single j' 1 →
      i = i' ∧ j = j' := by
    intro i j i' j' hij hij' heq
    have hmem : ∀ a b c e : Fin n,
        Finsupp.single a 1 + Finsupp.single b 1 = Finsupp.single c 1 + Finsupp.single e 1 →
        a = c ∨ a = e := by
      intro a b c e h; have ha := congrArg (fun f => f a) h
      simp only [Finsupp.add_apply, Finsupp.single_apply, ↓reduceIte] at ha
      by_contra hne; push Not at hne; simp only [hne.1.symm, hne.2.symm, ↓reduceIte] at ha; omega
    have single_inj : ∀ a b : Fin n, Finsupp.single a 1 = Finsupp.single b 1 → a = b := by
      intro a b h; by_contra hne; have := congrArg (fun f => f a) h; simp [Ne.symm hne] at this
    rcases hmem i j i' j' heq with rfl | rfl
    · exact ⟨rfl, single_inj j j' (add_left_cancel heq)⟩
    · have hji : j = i' := single_inj j i' (add_left_cancel
        (by rw [add_comm (Finsupp.single i 1) (Finsupp.single i' 1)]; exact heq))
      have hii' : i = i' := le_antisymm (by rw [← hji]; exact hij) hij'
      exact ⟨hii', hji.trans hii'.symm⟩
  by_cases hd : Finsupp.degree d = 2
  · have hsum : ∑ i : Fin n, d i = 2 := by rwa [← degree_eq_sum_fin]
    obtain ⟨i₀, j₀, hij₀, rfl⟩ : ∃ i₀ j₀ : Fin n, i₀ ≤ j₀ ∧
        d = Finsupp.single i₀ 1 + Finsupp.single j₀ 1 := by
      obtain ⟨a, ha⟩ : ∃ a : Fin n, d a ≠ 0 := by
        by_contra hall; push Not at hall; simp [hall] at hsum
      let d' : Fin n →₀ ℕ := d - Finsupp.single a 1
      have hd'_add : d = Finsupp.single a 1 + d' := by
        ext k; simp only [d', Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        by_cases hk : a = k
        · subst hk; simp only [↓reduceIte]; omega
        · simp only [hk, ↓reduceIte]; omega
      have hsum' : ∑ i : Fin n, d' i = 1 := by
        have := congrArg (fun f : Fin n →₀ ℕ => ∑ i : Fin n, f i) hd'_add
        simp only [Finsupp.add_apply, Finset.sum_add_distrib, Finsupp.single_apply,
          Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte] at this; omega
      obtain ⟨b, hb⟩ := fin_deg1_eq_single hsum'
      rw [hb] at hd'_add
      rcases le_total a b with hab | hba
      · exact ⟨a, b, hab, hd'_add⟩
      · exact ⟨b, a, hba, by rw [add_comm]; exact hd'_add⟩
    rw [Finset.sum_eq_single i₀]
    · rw [Finset.sum_eq_single j₀]; · simp [hij₀]
      · intro j _ hne; exact ite_eq_right_iff.mpr fun ⟨hij, heq⟩ =>
          absurd (hp_inj i₀ j i₀ j₀ hij hij₀ heq).2 hne
      · intro h; exact absurd (Finset.mem_univ _) h
    · intro i _ hne; refine Finset.sum_eq_zero fun j _ => ite_eq_right_iff.mpr fun ⟨hij, heq⟩ =>
        absurd (hp_inj i j i₀ j₀ hij hij₀ heq).1 hne
    · intro h; exact absurd (Finset.mem_univ _) h
  · rw [hu.coeff_eq_zero hd]; symm
    refine Finset.sum_eq_zero fun i _ => Finset.sum_eq_zero fun j _ =>
      ite_eq_right_iff.mpr fun ⟨_, heq⟩ => ?_
    exfalso; apply hd; rw [← heq, degree_eq_sum_fin]
    simp [Finsupp.add_apply, Finset.sum_add_distrib, Finsupp.single_apply]

private theorem linear_vanish_on_null_cone_absurd (a₀ a₁ a₂ : ℂ)
    (hne : a₀ ≠ 0 ∨ a₁ ≠ 0 ∨ a₂ ≠ 0)
    (hvan : ∀ x₀ x₁ x₂ : ℂ, a₀ * x₀ + a₁ * x₁ + a₂ * x₂ = 0 → x₀ ^ 2 + x₁ ^ 2 + x₂ ^ 2 = 0) :
    False := by
  have core : ∀ u v w : ℂ, u ≠ 0 →
      (∀ x y z : ℂ, u * x + v * y + w * z = 0 → x ^ 2 + y ^ 2 + z ^ 2 = 0) → False := by
    intro u v w hu hv
    have h1 := hv (-v) u 0 (by ring); have h2 := hv (-w) 0 u (by ring)
    have h3 := hv (-v - w) u u (by ring)
    have hvw : v = 0 ∨ w = 0 := by
      rcases mul_eq_zero.mp (by linear_combination h3 - h1 - h2 : 2 * v * w = 0) with h2v | hw
      · exact Or.inl ((mul_eq_zero.mp h2v).resolve_left (by norm_num))
      · exact Or.inr hw
    rcases hvw with rfl | rfl
    · exact hu (sq_eq_zero_iff.mp (by linear_combination h1))
    · exact hu (sq_eq_zero_iff.mp (by linear_combination h2))
  rcases hne with h0 | h1 | h2
  · exact core a₀ a₁ a₂ h0 hvan
  · exact core a₁ a₀ a₂ h1 fun x y z h => by
      have := hvan y x z (by linear_combination h); linear_combination this
  · exact core a₂ a₀ a₁ h2 fun x y z h => by
      have := hvan y z x (by linear_combination h); linear_combination this

/-- The ternary quadratic `y₁² + y₂² + y₃²` is irreducible over `ℂ`. -/
public theorem sumThreeSquares_irreducible : Irreducible sumThreeSquares := by
  rw [irreducible_iff]
  refine ⟨fun hu => by have hz := hu.map (eval (0 : Fin 3 → ℂ)); simp [sumThreeSquares] at hz, ?_⟩
  intro g h hmul; by_contra hnu; push Not at hnu; obtain ⟨hng, hnh⟩ := hnu
  have hg0 : g ≠ 0 := fun hg => sumThreeSquares_ne_zero (by rw [hmul, hg, zero_mul])
  have hh0 : h ≠ 0 := fun hh => sumThreeSquares_ne_zero (by rw [hmul, hh, mul_zero])
  obtain ⟨hgh, _, hdeg⟩ := isHomogeneous_factors_of_mul
    sumThreeSquares_isHomogeneous sumThreeSquares_ne_zero hmul
  have hdg := totalDegree_pos_of_not_isUnit hg0 hng
  have hdh := totalDegree_pos_of_not_isUnit hh0 hnh
  have hg1 : g.totalDegree = 1 := by omega
  rw [hg1] at hgh
  have hge := homog_deg1_eq hgh; simp only [Fin.sum_univ_three] at hge
  set a₀ := g.coeff (Finsupp.single 0 1); set a₁ := g.coeff (Finsupp.single 1 1)
  set a₂ := g.coeff (Finsupp.single 2 1)
  have hne : a₀ ≠ 0 ∨ a₁ ≠ 0 ∨ a₂ ≠ 0 := by
    by_contra hall; push Not at hall; rcases hall with ⟨h0, h1, h2⟩
    exact hg0 (by rw [hge, h0, h1, h2]; simp)
  refine linear_vanish_on_null_cone_absurd a₀ a₁ a₂ hne fun x₀ x₁ x₂ hlin => ?_
  have he := congrArg (eval ![x₀, x₁, x₂]) hmul; rw [hge] at he
  simp only [sumThreeSquares, map_add, map_mul, map_pow, eval_X, eval_C,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at he
  rw [hlin, zero_mul] at he; exact he

private theorem null_cone_quadric_is_multiple {u : MvPolynomial (Fin 3) ℂ} (hu : u.IsHomogeneous 2)
    (hvan : ∀ t : ℂ, eval ![1 - t ^ 2, 2 * t, Complex.I * (1 + t ^ 2)] u = 0) :
    ∃ c : ℂ, u = C c * sumThreeSquares := by
  have hue := homog_deg2_eq hu; simp only [Fin.sum_univ_three] at hue
  norm_num only [Fin.le_iff_val_le_val, Fin.val_zero, Fin.val_one, Fin.val_two,
    ↓reduceIte, add_zero, zero_add] at hue
  set c₀₀ := u.coeff (Finsupp.single 0 1 + Finsupp.single 0 1)
  set c₀₁ := u.coeff (Finsupp.single 0 1 + Finsupp.single 1 1)
  set c₀₂ := u.coeff (Finsupp.single 0 1 + Finsupp.single 2 1)
  set c₁₁ := u.coeff (Finsupp.single 1 1 + Finsupp.single 1 1)
  set c₁₂ := u.coeff (Finsupp.single 1 1 + Finsupp.single 2 1)
  set c₂₂ := u.coeff (Finsupp.single 2 1 + Finsupp.single 2 1)
  have he (t : ℂ) :
      c₀₀ * (1 - t ^ 2) ^ 2 + c₁₁ * (2 * t) ^ 2 + c₂₂ * (Complex.I * (1 + t ^ 2)) ^ 2 +
      c₀₁ * (1 - t ^ 2) * (2 * t) + c₀₂ * (1 - t ^ 2) * (Complex.I * (1 + t ^ 2)) +
      c₁₂ * (2 * t) * (Complex.I * (1 + t ^ 2)) = 0 := by
    have h := hvan t; rw [hue] at h
    simp only [map_add, map_mul, eval_X, eval_C, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val] at h; linear_combination h
  have h0 := he 0; have h1 := he 1; have hm1 := he (-1)
  have h2 := he 2; have hm2 := he (-2); have hI2 : Complex.I ^ 2 = -1 := Complex.I_sq
  have h0' : c₀₀ - c₂₂ + Complex.I * c₀₂ = 0 := by linear_combination h0 - c₂₂ * hI2
  have hsum1 : -2 * c₀₀ + 4 * c₁₁ - 2 * c₂₂ + (c₀₀ - c₂₂ - Complex.I * c₀₂) = 0 := by
    linear_combination (h1 + hm1) / 2 - h0' - 4 * c₂₂ * hI2
  have hsum2 : 4 * (-2 * c₀₀ + 4 * c₁₁ - 2 * c₂₂) + 16 * (c₀₀ - c₂₂ - Complex.I * c₀₂) = 0 := by
    linear_combination (h2 + hm2) / 2 - h0' - 25 * c₂₂ * hI2
  have hA4 : c₀₀ - c₂₂ - Complex.I * c₀₂ = 0 := by linear_combination (hsum2 - 4 * hsum1) / 12
  have hA2 : -2 * c₀₀ + 4 * c₁₁ - 2 * c₂₂ = 0 := by linear_combination hsum1 - hA4
  have hdif1 : (2 * c₀₁ + 2 * Complex.I * c₁₂) + (-2 * c₀₁ + 2 * Complex.I * c₁₂) = 0 := by
    linear_combination (h1 - hm1) / 2
  have hdif2 : 2 * (2 * c₀₁ + 2 * Complex.I * c₁₂) + 8 * (-2 * c₀₁ + 2 * Complex.I * c₁₂) = 0 := by
    linear_combination (h2 - hm2) / 2
  have hc22 : c₂₂ = c₀₀ := by linear_combination -(h0' + hA4) / 2
  have hc11 : c₁₁ = c₀₀ := by linear_combination (hA2 + 2 * hc22) / 4
  have hc02 : c₀₂ = 0 := (mul_eq_zero.mp (by linear_combination h0' - hA4 :
    (2 * Complex.I) * c₀₂ = 0)).resolve_left (mul_ne_zero (by norm_num) Complex.I_ne_zero)
  have hc12 : c₁₂ = 0 := (mul_eq_zero.mp (by linear_combination hdif1 :
    (4 * Complex.I) * c₁₂ = 0)).resolve_left (mul_ne_zero (by norm_num) Complex.I_ne_zero)
  have hc01 : c₀₁ = 0 := by linear_combination -(hdif2 - 5 * hdif1) / 12
  refine ⟨c₀₀, ?_⟩; rw [hue, hc11, hc22, hc01, hc02, hc12]
  simp only [sumThreeSquares, map_zero, zero_mul, add_zero]; ring

private theorem sumThreeSquares_sq_factors {u v : MvPolynomial (Fin 3) ℂ}
    (hu : u.IsHomogeneous u.totalDegree) (hv : v.IsHomogeneous v.totalDegree)
    (hdu : 0 < u.totalDegree) (hdv : 0 < v.totalDegree)
    (hmul : u * v = sumThreeSquares ^ 2) :
    u.totalDegree = 2 ∧ v.totalDegree = 2 ∧
      ∃ c₁ c₂ : ℂ, c₁ * c₂ = 1 ∧ u = C c₁ * sumThreeSquares ∧ v = C c₂ * sumThreeSquares := by
  have hsq_ne : sumThreeSquares ^ 2 ≠ 0 := pow_ne_zero 2 sumThreeSquares_ne_zero
  have hdeg : u.totalDegree + v.totalDegree = 4 :=
    (isHomogeneous_factors_of_mul (by simpa using sumThreeSquares_isHomogeneous.pow 2)
      hsq_ne hmul.symm).2.2
  have hno_lin : ∀ w z : MvPolynomial (Fin 3) ℂ, w.IsHomogeneous 1 →
      w * z = sumThreeSquares ^ 2 → False := by
    intro w z hw1 hwz
    have hw0 : w ≠ 0 := fun h => hsq_ne (by rw [← hwz, h, zero_mul])
    have hwe := homog_deg1_eq hw1; simp only [Fin.sum_univ_three] at hwe
    set a₀ := w.coeff (Finsupp.single 0 1); set a₁ := w.coeff (Finsupp.single 1 1)
    set a₂ := w.coeff (Finsupp.single 2 1)
    have hne : a₀ ≠ 0 ∨ a₁ ≠ 0 ∨ a₂ ≠ 0 := by
      by_contra hall; push Not at hall; rcases hall with ⟨h0, h1, h2⟩
      exact hw0 (by rw [hwe, h0, h1, h2]; simp)
    refine linear_vanish_on_null_cone_absurd a₀ a₁ a₂ hne fun x₀ x₁ x₂ hlin => ?_
    have he := congrArg (eval ![x₀, x₁, x₂]) hwz; rw [hwe] at he
    simp only [sumThreeSquares, map_add, map_mul, map_pow, eval_X, eval_C,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at he
    rw [hlin, zero_mul] at he; exact sq_eq_zero_iff.mp he.symm
  have hu2 : u.totalDegree = 2 := by
    by_contra hne
    rcases (by omega : u.totalDegree = 1 ∨ v.totalDegree = 1) with h1 | h1
    · rw [h1] at hu; exact hno_lin u v hu hmul
    · rw [h1] at hv; exact hno_lin v u hv (by rw [mul_comm]; exact hmul)
  have hv2 : v.totalDegree = 2 := by omega
  rw [hu2] at hu; rw [hv2] at hv
  let γ : Fin 3 → Polynomial ℂ :=
    ![1 - Polynomial.X ^ 2, 2 * Polynomial.X, Polynomial.C Complex.I * (1 + Polynomial.X ^ 2)]
  let φ : MvPolynomial (Fin 3) ℂ →+* Polynomial ℂ := eval₂Hom Polynomial.C γ
  have hφ_r2 : φ sumThreeSquares = 0 := by
    simp only [φ, sumThreeSquares, γ, map_add, map_pow, eval₂Hom_X',
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    have hCI : (Polynomial.C Complex.I : Polynomial ℂ) ^ 2 = -1 := by
      rw [← map_pow, Complex.I_sq, map_neg, map_one]
    linear_combination (1 + Polynomial.X ^ 2) ^ 2 * hCI
  have hφ_mul : φ u * φ v = 0 := by rw [← map_mul, hmul, map_pow, hφ_r2]; norm_num
  have hφ_eval (p : MvPolynomial (Fin 3) ℂ) (t : ℂ) :
      Polynomial.eval t (φ p) = eval ![1 - t ^ 2, 2 * t, Complex.I * (1 + t ^ 2)] p := by
    induction p using MvPolynomial.induction_on with
    | C a => simp [φ]
    | add p q hp hq => simp [hp, hq]
    | mul_X p i hp =>
      rw [map_mul, Polynomial.eval_mul, hp, map_mul, eval_X]; congr 1
      fin_cases i <;> simp [φ, γ]
  have cancel_other : ∀ p q : MvPolynomial (Fin 3) ℂ, ∀ c : ℂ,
      p * q = sumThreeSquares ^ 2 → p = C c * sumThreeSquares →
      c ≠ 0 ∧ q = C c⁻¹ * sumThreeSquares := by
    intro p q c hpq hpc
    have hc : c ≠ 0 := fun h => hsq_ne (by rw [← hpq, hpc, h, map_zero, zero_mul, zero_mul])
    have h2 := mul_left_cancel₀ sumThreeSquares_ne_zero
      (by linear_combination hpq - hpc * q :
        sumThreeSquares * (C c * q) = sumThreeSquares * sumThreeSquares)
    refine ⟨hc, ?_⟩
    calc q = C c⁻¹ * (C c * q) := by
          rw [← mul_assoc, ← map_mul, inv_mul_cancel₀ hc, map_one, one_mul]
      _ = C c⁻¹ * sumThreeSquares := by rw [h2]
  refine ⟨hu2, hv2, ?_⟩
  rcases mul_eq_zero.mp hφ_mul with h0 | h0
  · obtain ⟨c₁, huc⟩ := null_cone_quadric_is_multiple hu fun t => by
      rw [← hφ_eval, h0, Polynomial.eval_zero]
    obtain ⟨hc1, hvc⟩ := cancel_other u v c₁ hmul huc
    exact ⟨c₁, c₁⁻¹, mul_inv_cancel₀ hc1, huc, hvc⟩
  · obtain ⟨c₂, hvc⟩ := null_cone_quadric_is_multiple hv fun t => by
      rw [← hφ_eval, h0, Polynomial.eval_zero]
    obtain ⟨hc2, huc⟩ := cancel_other v u c₂ (by rw [mul_comm]; exact hmul) hvc
    exact ⟨c₂⁻¹, c₂, inv_mul_cancel₀ hc2, huc, hvc⟩

/-! ### Part 2: Complex Reducibility of `generalSkewPoly` → `GeneralSkewRealFactorData` -/

private def restrictT0 : MvPolynomial (Fin 4) ℂ →+* MvPolynomial (Fin 3) ℂ :=
  eval₂Hom C ![0, X 0, X 1, X 2]

private theorem restrictT0_isHomogeneous {Q : MvPolynomial (Fin 4) ℂ} {d : ℕ}
    (hQ : Q.IsHomogeneous d) : (restrictT0 Q).IsHomogeneous d := by
  let g : Fin 4 → MvPolynomial (Fin 3) ℂ := ![0, X 0, X 1, X 2]
  have hg : ∀ i : Fin 4, (g i).IsHomogeneous 1 := fun i => by
    fin_cases i
    · exact isHomogeneous_zero (Fin 3) ℂ 1
    · exact isHomogeneous_X ℂ 0
    · exact isHomogeneous_X ℂ 1
    · exact isHomogeneous_X ℂ 2
  simpa [restrictT0, g, aeval_def, one_mul] using hQ.aeval g hg

private theorem restrictT0_eval (Q : MvPolynomial (Fin 4) ℂ) (x y z : ℂ) :
    eval ![x, y, z] (restrictT0 Q) = eval ![0, x, y, z] Q := by
  induction Q using MvPolynomial.induction_on with
  | C a => simp [restrictT0]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, hp, map_mul, eval_X]; congr 1; fin_cases i <;> simp [restrictT0]

private theorem generalSkewPoly_isHomogeneous (a b c d : ℝ) (p : Fin 3 → ℝ) :
    (generalSkewPoly a b c d p).IsHomogeneous 4 := by
  have hform : generalSkewPoly a b c d p =
      (X 1 ^ 2 + X 2 ^ 2 + X 3 ^ 2) ^ 2 +
      X 0 ^ 2 * (C (generalSkewH a b c d p 0 : ℂ) * X 1 ^ 2 +
        C (generalSkewH a b c d p 1 : ℂ) * X 2 ^ 2 + C (generalSkewH a b c d p 2 : ℂ) * X 3 ^ 2) +
      X 0 ^ 3 * (C (generalSkewEll a b c d p 0 : ℂ) * X 1 +
        C (generalSkewEll a b c d p 1 : ℂ) * X 2 + C (generalSkewEll a b c d p 2 : ℂ) * X 3) +
      C (generalSkewC a b c d p : ℂ) * X 0 ^ 4 := by
    simp only [generalSkewPoly, generalSkewExpression, generalSkewH, generalSkewEll,
      generalSkewC, generalSkewNorm, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    push_cast; simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_ofNat]; ring
  rw [hform]
  have hX (i : Fin 4) : (X i : MvPolynomial (Fin 4) ℂ).IsHomogeneous 1 := isHomogeneous_X ℂ i
  have hX2 (i : Fin 4) : ((X i : MvPolynomial (Fin 4) ℂ) ^ 2).IsHomogeneous 2 := by
    simpa using (hX i).pow 2
  have hCX (r : ℂ) (i : Fin 4) : (C r * (X i : MvPolynomial (Fin 4) ℂ)).IsHomogeneous 1 := by
    simpa using (isHomogeneous_C (Fin 4) r).mul (hX i)
  have hCX2 (r : ℂ) (i : Fin 4) : (C r * (X i : MvPolynomial (Fin 4) ℂ) ^ 2).IsHomogeneous 2 := by
    simpa using (isHomogeneous_C (Fin 4) r).mul (hX2 i)
  have ht1 : ((X 1 ^ 2 + X 2 ^ 2 + X 3 ^ 2 : MvPolynomial (Fin 4) ℂ) ^ 2).IsHomogeneous 4 := by
    simpa using (((hX2 1).add (hX2 2)).add (hX2 3)).pow 2
  have ht2 : ((X 0 : MvPolynomial (Fin 4) ℂ) ^ 2 *
      (C (generalSkewH a b c d p 0 : ℂ) * X 1 ^ 2 + C (generalSkewH a b c d p 1 : ℂ) * X 2 ^ 2 +
       C (generalSkewH a b c d p 2 : ℂ) * X 3 ^ 2)).IsHomogeneous 4 :=
    (hX2 0).mul (((hCX2 _ 1).add (hCX2 _ 2)).add (hCX2 _ 3))
  have ht3 : ((X 0 : MvPolynomial (Fin 4) ℂ) ^ 3 *
      (C (generalSkewEll a b c d p 0 : ℂ) * X 1 + C (generalSkewEll a b c d p 1 : ℂ) * X 2 +
       C (generalSkewEll a b c d p 2 : ℂ) * X 3)).IsHomogeneous 4 :=
    (by simpa using (hX 0).pow 3 : ((X 0 : MvPolynomial (Fin 4) ℂ) ^ 3).IsHomogeneous 3).mul
      (((hCX _ 1).add (hCX _ 2)).add (hCX _ 3))
  have ht4 : (C (generalSkewC a b c d p : ℂ) * (X 0 : MvPolynomial (Fin 4) ℂ) ^ 4).IsHomogeneous 4 := by
    simpa using (isHomogeneous_C (Fin 4) _).mul ((hX 0).pow 4)
  exact ((ht1.add ht2).add ht3).add ht4

private theorem homog_fin4_deg2_with_r2 {Q : MvPolynomial (Fin 4) ℂ}
    (hQ : Q.IsHomogeneous 2) (hr : restrictT0 Q = sumThreeSquares) :
    ∃ (u : Fin 3 → ℂ) (α : ℂ),
      Q = X 1 ^ 2 + X 2 ^ 2 + X 3 ^ 2 +
          X 0 * (C (u 0) * X 1 + C (u 1) * X 2 + C (u 2) * X 3) + C α * X 0 ^ 2 := by
  have hQe := homog_deg2_eq hQ; have h3 : ((3 : Fin 4) : ℕ) = 3 := rfl
  simp only [Fin.sum_univ_four] at hQe
  norm_num only [Fin.le_iff_val_le_val, Fin.val_zero, Fin.val_one, Fin.val_two, h3,
    ↓reduceIte, add_zero, zero_add] at hQe
  set α := Q.coeff (Finsupp.single 0 1 + Finsupp.single 0 1)
  set u₀ := Q.coeff (Finsupp.single 0 1 + Finsupp.single 1 1)
  set u₁ := Q.coeff (Finsupp.single 0 1 + Finsupp.single 2 1)
  set u₂ := Q.coeff (Finsupp.single 0 1 + Finsupp.single 3 1)
  set c₁₁ := Q.coeff (Finsupp.single 1 1 + Finsupp.single 1 1)
  set c₁₂ := Q.coeff (Finsupp.single 1 1 + Finsupp.single 2 1)
  set c₁₃ := Q.coeff (Finsupp.single 1 1 + Finsupp.single 3 1)
  set c₂₂ := Q.coeff (Finsupp.single 2 1 + Finsupp.single 2 1)
  set c₂₃ := Q.coeff (Finsupp.single 2 1 + Finsupp.single 3 1)
  set c₃₃ := Q.coeff (Finsupp.single 3 1 + Finsupp.single 3 1)
  have hev (x y z : ℂ) : c₁₁ * x ^ 2 + c₂₂ * y ^ 2 + c₃₃ * z ^ 2 +
      c₁₂ * x * y + c₁₃ * x * z + c₂₃ * y * z = x ^ 2 + y ^ 2 + z ^ 2 := by
    have h := congrArg (eval ![x, y, z]) hr; rw [restrictT0_eval, hQe] at h
    simp only [sumThreeSquares, map_add, map_mul, map_pow, eval_X, eval_C,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h; linear_combination h
  have hc11 : c₁₁ = 1 := by simpa using hev 1 0 0
  have hc22 : c₂₂ = 1 := by simpa using hev 0 1 0
  have hc33 : c₃₃ = 1 := by simpa using hev 0 0 1
  have hc12 : c₁₂ = 0 := by have h := hev 1 1 0; linear_combination h - hc11 - hc22
  have hc13 : c₁₃ = 0 := by have h := hev 1 0 1; linear_combination h - hc11 - hc33
  have hc23 : c₂₃ = 0 := by have h := hev 0 1 1; linear_combination h - hc22 - hc33
  refine ⟨![u₀, u₁, u₂], α, ?_⟩; rw [hQe, hc11, hc22, hc33, hc12, hc13, hc23]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
    map_one, map_zero, one_mul, zero_mul, add_zero]; ring

private theorem generalSkew_complex_factor_equations
    (a b c d : ℝ) (p : Fin 3 → ℝ) (u w : Fin 3 → ℂ) (α β : ℂ)
    (heq : ∀ t x y z : ℂ,
      generalSkewExpression (a : ℂ) (b : ℂ) (c : ℂ) (d : ℂ)
        (p 0 : ℂ) (p 1 : ℂ) (p 2 : ℂ) t x y z =
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (u 0 * x + u 1 * y + u 2 * z) + α * t ^ 2) *
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (w 0 * x + w 1 * y + w 2 * z) + β * t ^ 2)) :
    (∀ i, w i = -u i) ∧ (∀ i, (generalSkewH a b c d p i : ℂ) = α + β - u i ^ 2) ∧
    (∀ i j, i ≠ j → u i * u j = 0) ∧
    (∀ i, (generalSkewEll a b c d p i : ℂ) = (β - α) * u i) ∧
    (generalSkewC a b c d p : ℂ) = α * β := by
  have hC : (generalSkewC a b c d p : ℂ) = α * β := by
    have h := heq 1 0 0 0; simp only [generalSkewExpression, generalSkewC, generalSkewNorm] at h ⊢
    push_cast; linear_combination h
  have axis_ex (H E uᵢ wᵢ : ℂ)
      (haxis : ∀ t : ℂ, 1 + t ^ 2 * H + t ^ 3 * E + (α * β) * t ^ 4 =
        (1 + t * uᵢ + α * t ^ 2) * (1 + t * wᵢ + β * t ^ 2)) :
      wᵢ = -uᵢ ∧ H = α + β - uᵢ ^ 2 ∧ E = (β - α) * uᵢ := by
    have h1 := haxis 1; have hm1 := haxis (-1); have h2 := haxis 2; have hm2 := haxis (-2)
    have hwu : wᵢ = -uᵢ := by
      have : -12 * (uᵢ + wᵢ) = 0 := by linear_combination 8 * (h1 - hm1) - (h2 - hm2)
      linear_combination -this / 12
    exact ⟨hwu, by linear_combination (h1 + hm1) / 2 + uᵢ * hwu,
      by linear_combination (h1 - hm1) / 2 + (1 + α) * hwu⟩
  have hax : ∀ i : Fin 3, w i = -u i ∧ (generalSkewH a b c d p i : ℂ) = α + β - u i ^ 2 ∧
      (generalSkewEll a b c d p i : ℂ) = (β - α) * u i := by
    intro i; refine axis_ex _ _ (u i) (w i) fun t => ?_
    fin_cases i
    · have h := heq t 1 0 0
      simp only [generalSkewExpression, generalSkewH, generalSkewEll, generalSkewC,
        generalSkewNorm] at h hC ⊢; push_cast at hC ⊢; linear_combination h - t ^ 4 * hC
    · have h := heq t 0 1 0
      simp only [generalSkewExpression, generalSkewH, generalSkewEll, generalSkewC,
        generalSkewNorm] at h hC ⊢; push_cast at hC ⊢; linear_combination h - t ^ 4 * hC
    · have h := heq t 0 0 1
      simp only [generalSkewExpression, generalSkewH, generalSkewEll, generalSkewC,
        generalSkewNorm] at h hC ⊢; push_cast at hC ⊢; linear_combination h - t ^ 4 * hC
  have h01 : u 0 * u 1 = 0 := by
    have hpp := heq 1 1 1 0; have hmp := heq (-1) 1 1 0
    have hpm := heq 1 1 (-1) 0; have hmm := heq (-1) 1 (-1) 0
    rw [(hax 0).1, (hax 1).1] at hpp hmp hpm hmm
    simp only [generalSkewExpression] at hpp hmp hpm hmm
    linear_combination ((hpp + hmp) - (hpm + hmm)) / 8
  have h02 : u 0 * u 2 = 0 := by
    have hpp := heq 1 1 0 1; have hmp := heq (-1) 1 0 1
    have hpm := heq 1 1 0 (-1); have hmm := heq (-1) 1 0 (-1)
    rw [(hax 0).1, (hax 2).1] at hpp hmp hpm hmm
    simp only [generalSkewExpression] at hpp hmp hpm hmm
    linear_combination ((hpp + hmp) - (hpm + hmm)) / 8
  have h12 : u 1 * u 2 = 0 := by
    have hpp := heq 1 0 1 1; have hmp := heq (-1) 0 1 1
    have hpm := heq 1 0 1 (-1); have hmm := heq (-1) 0 1 (-1)
    rw [(hax 1).1, (hax 2).1] at hpp hmp hpm hmm
    simp only [generalSkewExpression] at hpp hmp hpm hmm
    linear_combination ((hpp + hmp) - (hpm + hmm)) / 8
  refine ⟨fun i => (hax i).1, fun i => (hax i).2.1, ?_, fun i => (hax i).2.2, hC⟩
  intro i j hij; fin_cases i <;> fin_cases j
  · exact absurd rfl hij
  · exact h01
  · exact h02
  · rw [mul_comm]; exact h01
  · exact absurd rfl hij
  · exact h12
  · rw [mul_comm]; exact h02
  · rw [mul_comm]; exact h12
  · exact absurd rfl hij

/-- Reducibility of `generalSkewPoly` is equivalent to having two non-unit factors. -/
public theorem generalSkew_not_irreducible_iff_exists_factors (a b c d : ℝ) (p : Fin 3 → ℝ) :
    ¬ Irreducible (generalSkewPoly a b c d p) ↔
      ∃ g h : MvPolynomial (Fin 4) ℂ,
        ¬ IsUnit g ∧ ¬ IsUnit h ∧ generalSkewPoly a b c d p = g * h := by
  have hnuF : ¬ IsUnit (generalSkewPoly a b c d p) := fun hu => by
    have hz := hu.map (eval (0 : Fin 4 → ℂ))
    simp [generalSkewPoly, generalSkewExpression] at hz
  rw [irreducible_iff]; constructor
  · intro h; by_contra hex; push Not at hex; apply h
    refine ⟨hnuF, fun g h hmul => ?_⟩
    by_contra hnu; push Not at hnu; exact hex g h hnu.1 hnu.2 hmul
  · rintro ⟨g, h, hng, hnh, hmul⟩ hi
    rcases hi.2 hmul with hg | hh
    · exact hng hg
    · exact hnh hh

/-- **R62 §3.2 (Complex Reducibility → Real Factor Data):**
Any complex reducibility of `generalSkewPoly a b c d p` (for `a, b, c, d > 0`)
yields real quadratic factor data satisfying `GeneralSkewRealFactorData`. -/
public theorem generalSkew_not_irreducible_imp_realFactorData
    (a b c d : ℝ) (p : Fin 3 → ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hred : ¬ Irreducible (generalSkewPoly a b c d p)) :
    ∃ (v : Fin 3 → ℝ) (α β : ℝ), GeneralSkewRealFactorData a b c d p v α β := by
  obtain ⟨g, h, hng, hnh, hmul⟩ :=
    (generalSkew_not_irreducible_iff_exists_factors a b c d p).mp hred
  have hF0 : generalSkewPoly a b c d p ≠ 0 := fun h0 => by
    have he := congrArg (eval ![((0 : ℝ) : ℂ), ((1 : ℝ) : ℂ), ((0 : ℝ) : ℂ), ((0 : ℝ) : ℂ)]) h0
    rw [generalSkewPoly_eval, generalSkew_positive_value] at he; norm_num at he
  have hg0 : g ≠ 0 := fun hg => hF0 (by rw [hmul, hg, zero_mul])
  have hh0 : h ≠ 0 := fun hh => hF0 (by rw [hmul, hh, mul_zero])
  obtain ⟨hgh, hhh, hdeg4⟩ := isHomogeneous_factors_of_mul
    (generalSkewPoly_isHomogeneous a b c d p) hF0 hmul
  have hdg := totalDegree_pos_of_not_isUnit hg0 hng
  have hdh := totalDegree_pos_of_not_isUnit hh0 hnh
  have hrt_mul : restrictT0 g * restrictT0 h = sumThreeSquares ^ 2 := by
    rw [← map_mul, ← hmul]
    simp [restrictT0, generalSkewPoly, generalSkewExpression, sumThreeSquares]
  have hsq_ne : sumThreeSquares ^ 2 ≠ 0 := pow_ne_zero 2 sumThreeSquares_ne_zero
  have hrg0 : restrictT0 g ≠ 0 := fun h0 => hsq_ne (by rw [← hrt_mul, h0, zero_mul])
  have hrh0 : restrictT0 h ≠ 0 := fun h0 => hsq_ne (by rw [← hrt_mul, h0, mul_zero])
  have hrgh := restrictT0_isHomogeneous hgh; have hrhh := restrictT0_isHomogeneous hhh
  have hrg_deg := hrgh.totalDegree hrg0; have hrh_deg := hrhh.totalDegree hrh0
  rw [← hrg_deg] at hrgh hdg; rw [← hrh_deg] at hrhh hdh
  obtain ⟨hrg2, hrh2, c₁, c₂, hc12, hrg_eq, hrh_eq⟩ :=
    sumThreeSquares_sq_factors hrgh hrhh hdg hdh hrt_mul
  have hc1 : c₁ ≠ 0 := left_ne_zero_of_mul_eq_one hc12
  have hc2 : c₂ ≠ 0 := right_ne_zero_of_mul_eq_one hc12
  let g' : MvPolynomial (Fin 4) ℂ := C c₁⁻¹ * g
  let h' : MvPolynomial (Fin 4) ℂ := C c₂⁻¹ * h
  have hg'h : g'.IsHomogeneous 2 := by
    rw [show g.totalDegree = 2 by omega] at hgh
    simpa [g'] using (isHomogeneous_C (Fin 4) c₁⁻¹).mul hgh
  have hh'h : h'.IsHomogeneous 2 := by
    rw [show h.totalDegree = 2 by omega] at hhh
    simpa [h'] using (isHomogeneous_C (Fin 4) c₂⁻¹).mul hhh
  have hg'_rt : restrictT0 g' = sumThreeSquares := by
    rw [show restrictT0 g' = C c₁⁻¹ * restrictT0 g by simp [g', restrictT0],
      hrg_eq, ← mul_assoc, ← map_mul, inv_mul_cancel₀ hc1, map_one, one_mul]
  have hh'_rt : restrictT0 h' = sumThreeSquares := by
    rw [show restrictT0 h' = C c₂⁻¹ * restrictT0 h by simp [h', restrictT0],
      hrh_eq, ← mul_assoc, ← map_mul, inv_mul_cancel₀ hc2, map_one, one_mul]
  have hmul' : generalSkewPoly a b c d p = g' * h' := by
    have hinv : c₁⁻¹ * c₂⁻¹ = 1 := by rw [← mul_inv, hc12, inv_one]
    calc generalSkewPoly a b c d p = g * h := hmul
      _ = C (c₁⁻¹ * c₂⁻¹) * (g * h) := by rw [hinv, map_one, one_mul]
      _ = g' * h' := by rw [map_mul]; dsimp [g', h']; ring
  obtain ⟨u, α, hg'_eq⟩ := homog_fin4_deg2_with_r2 hg'h hg'_rt
  obtain ⟨w, β, hh'_eq⟩ := homog_fin4_deg2_with_r2 hh'h hh'_rt
  have hev : ∀ t x y z : ℂ,
      generalSkewExpression (a : ℂ) (b : ℂ) (c : ℂ) (d : ℂ)
        (p 0 : ℂ) (p 1 : ℂ) (p 2 : ℂ) t x y z =
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (u 0 * x + u 1 * y + u 2 * z) + α * t ^ 2) *
        (x ^ 2 + y ^ 2 + z ^ 2 + t * (w 0 * x + w 1 * y + w 2 * z) + β * t ^ 2) := by
    intro t x y z
    have he := congrArg (eval ![t, x, y, z]) hmul'
    rw [hg'_eq, hh'_eq] at he; simpa [generalSkewPoly, generalSkewExpression] using he
  obtain ⟨hwu, hH, huv, hEll, hC⟩ := generalSkew_complex_factor_equations a b c d p u w α β hev
  have hsum_im : (α + β).im = 0 := by
    by_cases hu0 : u 0 = 0
    · have h0 := hH 0; rw [hu0] at h0; simpa using (congrArg Complex.im h0).symm
    · have hu1 : u 1 = 0 := (mul_eq_zero.mp (huv 0 1 (by decide))).resolve_left hu0
      have h1 := hH 1; rw [hu1] at h1; simpa using (congrArg Complex.im h1).symm
  have hprod_im : (α * β).im = 0 := by simpa using (congrArg Complex.im hC).symm
  have hβim : β.im = -α.im := by simp only [Complex.add_im] at hsum_im; linarith
  have hαim : α.im = 0 := by
    by_contra hne
    have hre : β.re = α.re := by
      simp only [Complex.mul_im, hβim] at hprod_im
      linarith [(mul_eq_zero.mp (by linarith : α.im * (β.re - α.re) = 0)).resolve_left hne]
    have hure (i : Fin 3) : (u i).re = 0 := by
      have hi := congrArg Complex.im (hEll i)
      simp only [Complex.ofReal_im, Complex.mul_im, Complex.sub_re, Complex.sub_im,
        hre, hβim, sub_self, zero_mul, zero_add] at hi
      exact (mul_eq_zero.mp (by linarith : (-2 * α.im) * (u i).re = 0)).resolve_left
        (mul_ne_zero (by norm_num) hne)
    obtain ⟨_, t, x, y, z, hneg⟩ := generalSkew_signChanging a b c d p ha hb hc hd
    have he := hev (t : ℂ) (x : ℂ) (y : ℂ) (z : ℂ); rw [hwu 0, hwu 1, hwu 2] at he
    let z₀ : ℂ := (x : ℂ) ^ 2 + (y : ℂ) ^ 2 + (z : ℂ) ^ 2 +
      (t : ℂ) * (u 0 * (x : ℂ) + u 1 * (y : ℂ) + u 2 * (z : ℂ)) + α * (t : ℂ) ^ 2
    have hconj : (x : ℂ) ^ 2 + (y : ℂ) ^ 2 + (z : ℂ) ^ 2 +
        (t : ℂ) * (-u 0 * (x : ℂ) + -u 1 * (y : ℂ) + -u 2 * (z : ℂ)) + β * (t : ℂ) ^ 2 =
        starRingEnd ℂ z₀ := by
      have hβc : β = starRingEnd ℂ α := Complex.ext hre hβim
      have huc (i : Fin 3) : -u i = starRingEnd ℂ (u i) := Complex.ext (by simp [hure i]) (by simp)
      simp only [z₀, map_add, map_mul, map_pow, Complex.conj_ofReal, hβc, ← huc]
    have hdet_eq : ((generalSkewPencil a b c d p t x y z).det : ℂ) = z₀ * starRingEnd ℂ z₀ := by
      rw [← generalSkewPoly_eval, ← hconj, ← he]; simp [generalSkewPoly, generalSkewExpression]
    have hre_det := congrArg Complex.re hdet_eq
    simp only [Complex.ofReal_re, Complex.mul_conj] at hre_det
    linarith [Complex.normSq_nonneg z₀]
  have hαeq : α = (α.re : ℂ) := Complex.ext rfl (by simp [hαim])
  have hβeq : β = (β.re : ℂ) := Complex.ext rfl (by simp [show β.im = 0 by linarith])
  have hne_ab : β.re ≠ α.re := by
    intro heq_ab; have hβ_eq_α : β = α := Complex.ext heq_ab (by linarith)
    have hp0 (i : Fin 3) : p i = 0 := by
      have hi := hEll i; rw [hβ_eq_α, sub_self, zero_mul, Complex.ofReal_eq_zero] at hi
      fin_cases i
      · exact (mul_eq_zero.mp hi).resolve_left (by
          change -2 * (a * b + c * d) ≠ 0
          have : 0 < a * b + c * d := by positivity
          intro h; linarith)
      · exact (mul_eq_zero.mp hi).resolve_left (by
          change -2 * (a * c + b * d) ≠ 0
          have : 0 < a * c + b * d := by positivity
          intro h; linarith)
      · exact (mul_eq_zero.mp hi).resolve_left (by change 2 * (a * d + b * c) ≠ 0; positivity)
    have hCre := congrArg Complex.re hC; rw [hβ_eq_α, hαeq] at hCre
    simp [generalSkewC, generalSkewNorm, hp0 0, hp0 1, hp0 2] at hCre
    have hpos : 0 < a * b * c * d := by positivity
    nlinarith [sq_nonneg α.re]
  have hueq (i : Fin 3) : u i = ((u i).re : ℂ) := by
    have hi := congrArg Complex.im (hEll i); rw [hαeq, hβeq] at hi
    simp only [Complex.ofReal_im, ← Complex.ofReal_sub, Complex.mul_im, Complex.ofReal_re,
      zero_mul, add_zero] at hi
    exact Complex.ext rfl (by simp [(mul_eq_zero.mp hi.symm).resolve_left (sub_ne_zero.mpr hne_ab)])
  refine ⟨fun i => (u i).re, α.re, β.re, ?_, ?_, ?_, ?_⟩
  · intro i; have hi := congrArg Complex.re (hH i); rw [hαeq, hβeq, hueq i] at hi; simpa [sq] using hi
  · intro i j hij; have h' := congrArg Complex.re (huv i j hij); rw [hueq i, hueq j] at h'; simpa using h'
  · intro i; have hi := congrArg Complex.re (hEll i); rw [hαeq, hβeq, hueq i] at hi; simpa using hi
  · have hc' := congrArg Complex.re hC; rw [hαeq, hβeq] at hc'; simpa using hc'

/-- **R62 Theorem 3.2 (Necessity):** Complex reducibility forces one of the four
explicit strata of `GeneralSkewReducibleLocus`. -/
public theorem generalSkew_not_irreducible_imp_locus
    (a b c d : ℝ) (p : Fin 3 → ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hred : ¬ Irreducible (generalSkewPoly a b c d p)) :
    GeneralSkewReducibleLocus a b c d p := by
  obtain ⟨v, α, β, hdata⟩ :=
    generalSkew_not_irreducible_imp_realFactorData a b c d p ha hb hc hd hred
  exact generalSkew_realFactorData_imp_locus a b c d p v α β ha hb hc hd hdata

/-- **R62 Theorem 3.2 (Exact Characterization):** For positive diagonal parameters,
`generalSkewPoly a b c d p` is reducible over `ℂ` iff it lies in `GeneralSkewReducibleLocus`. -/
public theorem generalSkew_not_irreducible_iff_locus
    (a b c d : ℝ) (p : Fin 3 → ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) :
    ¬ Irreducible (generalSkewPoly a b c d p) ↔ GeneralSkewReducibleLocus a b c d p :=
  ⟨generalSkew_not_irreducible_imp_locus a b c d p ha hb hc hd,
   generalSkew_locus_not_irreducible a b c d p⟩

/-- **R62 Corollary 3.3 (Reducible Branch):** Every complex-reducible
general-skew quaternion ovaloid has real tensor rank at most 8. -/
public theorem generalSkew_reducible_hasRankLe_eight
    (a b c d : ℝ) (p : Fin 3 → ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
    (hred : ¬ Irreducible (generalSkewPoly a b c d p)) :
    HasRankLe (generalSkewTensor a b c d p) 8 :=
  generalSkew_locus_hasRankLe_eight a b c d p ha hb hc hd
    (generalSkew_not_irreducible_imp_locus a b c d p ha hb hc hd hred)

/-! ### Part 3: Quaternion Normal Form, Pfaffian & `SO(4)` Diagonalization (R62 §2) -/

/-- Right imaginary quaternion multiplication matrix `R_w` on `ℝ⁴`. -/
def quatR (w : Fin 3 → ℝ) : Mat := rightQuat (w 0) (w 1) (w 2)

/-- Left imaginary quaternion multiplication matrix `L_p` on `ℝ⁴`. -/
def quatL (p : Fin 3 → ℝ) : Mat := leftQuat (p 0) (p 1) (p 2)

/-- Full left quaternion multiplication matrix `L_q` on `ℝ⁴`. -/
def quatLeft (q : Fin 4 → ℝ) : Mat := q 0 • (1 : Mat) + leftQuat (q 1) (q 2) (q 3)

/-- Full right quaternion multiplication matrix `R_u` on `ℝ⁴`. -/
def quatRight (u : Fin 4 → ℝ) : Mat := u 0 • (1 : Mat) + rightQuat (u 1) (u 2) (u 3)

/-- Euclidean squared norm on `ℝ⁴` (quaternion norm squared). -/
def quatNormSq (q : Fin 4 → ℝ) : ℝ := q 0 ^ 2 + q 1 ^ 2 + q 2 ^ 2 + q 3 ^ 2

/-- Quaternion conjugation `q ↦ q̄`. -/
def quatConj (q : Fin 4 → ℝ) : Vec := ![q 0, -q 1, -q 2, -q 3]

/-- Imaginary part of the quaternion conjugation `u * (0, w) * ū`. -/
def quatImagConj (u : Fin 4 → ℝ) (w : Fin 3 → ℝ) : Fin 3 → ℝ :=
  fun i => (quatRight (quatConj u) *ᵥ (quatLeft u *ᵥ ![0, w 0, w 1, w 2])) i.succ

/-- The `SO(4)` double-cover matrix `O = L_q R_u`. -/
def quatSO4 (q u : Fin 4 → ℝ) : Mat := quatLeft q * quatRight u

/-- The Pfaffian of a `4 × 4` real matrix. -/
def pfaffian4 (M : Mat) : ℝ := M 0 1 * M 2 3 - M 0 2 * M 1 3 + M 0 3 * M 1 2

/-- **R62 (2.1):** `Pf(L_p + R_w) = |p|² - |w|²`. -/
public theorem pfaffian4_quatL_add_quatR (p w : Fin 3 → ℝ) :
    pfaffian4 (quatL p + quatR w) = generalSkewNorm p - generalSkewNorm w := by
  simp [pfaffian4, quatL, quatR, leftQuat, rightQuat, quaternionRi,
    quaternionRj, quaternionRk, generalSkewNorm]; ring

/-- Determinant of `L_p + R_w` is `(|p|² - |w|²)²`. -/
public theorem det_quatL_add_quatR (p w : Fin 3 → ℝ) :
    (quatL p + quatR w).det = (generalSkewNorm p - generalSkewNorm w) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  simp [quatL, quatR, leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk,
    generalSkewNorm, Matrix.det_fin_three, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]; ring

/-- Congruence covariance of the `4 × 4` Pfaffian: `Pf(Oᵀ K O) = det(O) · Pf(K)`
for every skew-symmetric `4 × 4` matrix `K`. -/
public theorem pfaffian4_congruence (O K : Mat) (hK : Kᵀ = -K) :
    pfaffian4 (Oᵀ * K * O) = O.det * pfaffian4 K := by
  obtain ⟨u, v, w, p, q, r, rfl⟩ := skew_eq_rightQuat_add_leftQuat K hK
  rw [Matrix.det_succ_row_zero]
  simp [pfaffian4, leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk,
    Matrix.mul_apply, Matrix.det_fin_three, Fin.sum_univ_four,
    Matrix.submatrix, Fin.succAbove]; ring

/-- **R62 §2 (Column Determinant Identity):**
`det [v, R_i x, R_j x, R_k x] = (v ⬝ᵥ x) · |x|²`. -/
public theorem det_fourColumns_quatR (v x : Vec) :
    (fourColumns v (quatR ![1, 0, 0] *ᵥ x)
      (quatR ![0, 1, 0] *ᵥ x) (quatR ![0, 0, 1] *ᵥ x)).det =
      (v ⬝ᵥ x) * quatNormSq x := by
  rw [Matrix.det_succ_row_zero]
  simp [fourColumns, quatR, rightQuat, quaternionRi, quaternionRj, quaternionRk,
    quatNormSq, Matrix.det_fin_three, dotProduct,
    Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]; ring

/-- Mode-one column determinant for `B = B_s + K` with skew `K`:
`det [B x, R_i x, R_j x, R_k x] = |x|² · (xᵀ B_s x)`. -/
public theorem det_quatColumnForm_symmetric (B_s K : Mat) (hK : Kᵀ = -K) (x : Vec) :
    (fourColumns ((B_s + K) *ᵥ x) (quatR ![1, 0, 0] *ᵥ x)
      (quatR ![0, 1, 0] *ᵥ x) (quatR ![0, 0, 1] *ᵥ x)).det =
      quatNormSq x * (x ⬝ᵥ (B_s *ᵥ x)) := by
  rw [det_fourColumns_quatR, Matrix.add_mulVec, add_dotProduct]
  have hKx : (K *ᵥ x) ⬝ᵥ x = 0 := by
    have h1 : (K *ᵥ x) ⬝ᵥ x = x ⬝ᵥ (Kᵀ *ᵥ x) := by
      simp only [dotProduct, Matrix.mulVec, Matrix.transpose_apply, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    rw [hK, Matrix.neg_mulVec, dotProduct_neg, dotProduct_comm] at h1
    rw [dotProduct_comm]; linarith
  rw [hKx, add_zero, mul_comm, dotProduct_comm]

private theorem quatLeft_transpose_mul (q : Vec) :
    (quatLeft q)ᵀ * quatLeft q = quatNormSq q • 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [quatLeft, leftQuat, quatNormSq, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

private theorem quatRight_transpose_mul (u : Vec) :
    (quatRight u)ᵀ * quatRight u = quatNormSq u • 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [quatRight, rightQuat, quaternionRi, quaternionRj, quaternionRk,
      quatNormSq, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- For unit quaternions `q, u`, `O = L_q R_u` lies in `SO(4)`. -/
public theorem quatSO4_mem_SO4 (q u : Vec)
    (hq : quatNormSq q = 1) (hu : quatNormSq u = 1) :
    (quatSO4 q u)ᵀ * quatSO4 q u = 1 ∧ quatSO4 q u * (quatSO4 q u)ᵀ = 1 ∧ (quatSO4 q u).det = 1 := by
  have hOorth : (quatSO4 q u)ᵀ * quatSO4 q u = 1 := by
    calc (quatLeft q * quatRight u)ᵀ * (quatLeft q * quatRight u)
        = (quatRight u)ᵀ * ((quatLeft q)ᵀ * quatLeft q) * quatRight u := by
          rw [Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
      _ = (quatRight u)ᵀ * quatRight u := by
          rw [quatLeft_transpose_mul, hq, one_smul, Matrix.mul_one]
      _ = 1 := by rw [quatRight_transpose_mul, hu, one_smul]
  have hLd : (quatLeft q).det = quatNormSq q ^ 2 := by
    rw [Matrix.det_succ_row_zero]
    simp [quatLeft, leftQuat, quatNormSq, Matrix.det_fin_three,
      Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove, Matrix.one_apply]; ring
  have hRd : (quatRight u).det = quatNormSq u ^ 2 := by
    rw [Matrix.det_succ_row_zero]
    simp [quatRight, rightQuat, quaternionRi, quaternionRj, quaternionRk, quatNormSq,
      Matrix.det_fin_three, Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove, Matrix.one_apply]; ring
  exact ⟨hOorth, mul_eq_one_comm.mp hOorth, by rw [quatSO4, Matrix.det_mul, hLd, hRd, hq, hu]; norm_num⟩

/-- **R62 §2:** Conjugation of `R_w` by `O = L_q R_u`: `Oᵀ R_w O = |q|² · R_{u w ū}`. -/
public theorem quatSO4_conj_quatR (q u : Vec) (w : Fin 3 → ℝ) :
    (quatSO4 q u)ᵀ * quatR w * quatSO4 q u = quatNormSq q • quatR (quatImagConj u w) := by
  have hcomm : quatLeft q * quatR w = quatR w * quatLeft q := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [quatLeft, quatR, leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk,
        Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have hRconj : (quatRight u)ᵀ * quatR w * quatRight u = quatR (quatImagConj u w) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [quatRight, quatLeft, quatR, quatConj, quatImagConj, leftQuat, rightQuat,
        quaternionRi, quaternionRj, quaternionRk, Matrix.mul_apply, Matrix.mulVec,
        dotProduct, Fin.sum_univ_four] <;> ring
  calc (quatSO4 q u)ᵀ * quatR w * quatSO4 q u
      = (quatRight u)ᵀ * ((quatLeft q)ᵀ * (quatR w * quatLeft q)) * quatRight u := by
        simp only [quatSO4, Matrix.transpose_mul, Matrix.mul_assoc]
    _ = (quatRight u)ᵀ * (((quatLeft q)ᵀ * quatLeft q) * quatR w) * quatRight u := by
        rw [← hcomm]; simp only [Matrix.mul_assoc]
    _ = quatNormSq q • ((quatRight u)ᵀ * quatR w * quatRight u) := by
        rw [quatLeft_transpose_mul, smul_mul_assoc, one_mul, Matrix.mul_smul, Matrix.smul_mul]
    _ = quatNormSq q • quatR (quatImagConj u w) := by rw [hRconj]

/-- Unit-quaternion specialization: `Oᵀ R_w O = R_{u w ū}` for `|q|² = 1`. -/
public theorem quatSO4_conj_quatR_unit (q u : Vec) (w : Fin 3 → ℝ) (hq : quatNormSq q = 1) :
    (quatSO4 q u)ᵀ * quatR w * quatSO4 q u = quatR (quatImagConj u w) := by
  rw [quatSO4_conj_quatR, hq, one_smul]

/-- **R62 §2:** Conjugation of `L_p` by `O = L_q R_u`: `Oᵀ L_p O = |u|² · L_{q̄ p q}`. -/
public theorem quatSO4_conj_quatL (q u : Vec) (p : Fin 3 → ℝ) :
    (quatSO4 q u)ᵀ * quatL p * quatSO4 q u =
      quatNormSq u • quatL (quatImagConj (quatConj q) p) := by
  have hLR : quatLeft q * quatRight u = quatRight u * quatLeft q := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [quatLeft, quatRight, leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk,
        Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have hcomm : quatRight u * quatL p = quatL p * quatRight u := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [quatRight, quatL, leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk,
        Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have hLconj : (quatLeft q)ᵀ * quatL p * quatLeft q = quatL (quatImagConj (quatConj q) p) := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [quatLeft, quatRight, quatL, quatConj, quatImagConj, leftQuat, rightQuat,
        quaternionRi, quaternionRj, quaternionRk, Matrix.mul_apply, Matrix.mulVec,
        dotProduct, Fin.sum_univ_four] <;> ring
  calc (quatSO4 q u)ᵀ * quatL p * quatSO4 q u
      = (quatLeft q)ᵀ * ((quatRight u)ᵀ * (quatL p * quatRight u)) * quatLeft q := by
        rw [quatSO4, hLR]; simp only [Matrix.transpose_mul, Matrix.mul_assoc]
    _ = (quatLeft q)ᵀ * (((quatRight u)ᵀ * quatRight u) * quatL p) * quatLeft q := by
        rw [← hcomm]; simp only [Matrix.mul_assoc]
    _ = quatNormSq u • ((quatLeft q)ᵀ * quatL p * quatLeft q) := by
        rw [quatRight_transpose_mul, smul_mul_assoc, one_mul, Matrix.mul_smul, Matrix.smul_mul]
    _ = quatNormSq u • quatL (quatImagConj (quatConj q) p) := by rw [hLconj]

/-- Unit-quaternion specialization: `Oᵀ L_p O = L_{q̄ p q}` for `|u|² = 1`. -/
public theorem quatSO4_conj_quatL_unit (q u : Vec) (p : Fin 3 → ℝ) (hu : quatNormSq u = 1) :
    (quatSO4 q u)ᵀ * quatL p * quatSO4 q u = quatL (quatImagConj (quatConj q) p) := by
  rw [quatSO4_conj_quatL, hu, one_smul]

private theorem so4_preserves_quat_norms (O : Mat) (hO : Oᵀ * O = 1) (hdet : O.det = 1)
    (p w : Fin 3 → ℝ) :
    ∃ p' w' : Fin 3 → ℝ, Oᵀ * (quatL p + quatR w) * O = quatL p' + quatR w' ∧
      generalSkewNorm p' = generalSkewNorm p ∧ generalSkewNorm w' = generalSkewNorm w := by
  let K := quatL p + quatR w
  have hKskew : Kᵀ = -K := by simp [K, quatL, quatR, leftQuat_skew, rightQuat_skew, add_comm]
  have hK'skew : (Oᵀ * K * O)ᵀ = -(Oᵀ * K * O) := by
    rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose, hKskew]
    simp [Matrix.mul_assoc]
  obtain ⟨u', v', w'', p', q', r', hrepr⟩ := skew_eq_rightQuat_add_leftQuat (Oᵀ * K * O) hK'skew
  let P' : Fin 3 → ℝ := ![p', q', r']; let W' : Fin 3 → ℝ := ![u', v', w'']
  have heq : Oᵀ * K * O = quatL P' + quatR W' := by
    simpa [P', W', quatL, quatR, add_comm] using hrepr
  have hpf : generalSkewNorm P' - generalSkewNorm W' = generalSkewNorm p - generalSkewNorm w := by
    have h1 := pfaffian4_congruence O K hKskew
    rwa [heq, hdet, one_mul, pfaffian4_quatL_add_quatR, pfaffian4_quatL_add_quatR] at h1
  have htr_eq (a b : Fin 3 → ℝ) :
      ((quatL a + quatR b)ᵀ * (quatL a + quatR b)).trace =
        4 * (generalSkewNorm a + generalSkewNorm b) := by
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four,
      quatL, quatR, leftQuat, rightQuat, quaternionRi, quaternionRj, quaternionRk,
      generalSkewNorm]; ring
  have hOO : O * Oᵀ = 1 := mul_eq_one_comm.mp hO
  have htr : generalSkewNorm P' + generalSkewNorm W' = generalSkewNorm p + generalSkewNorm w := by
    have h1 : ((Oᵀ * K * O)ᵀ * (Oᵀ * K * O)).trace = (Kᵀ * K).trace := by
      have hmul : (Oᵀ * K * O)ᵀ * (Oᵀ * K * O) = Oᵀ * (Kᵀ * K) * O := by
        calc (Oᵀ * K * O)ᵀ * (Oᵀ * K * O) = Oᵀ * Kᵀ * (O * Oᵀ) * K * O := by
              rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose]
              simp only [Matrix.mul_assoc]
          _ = Oᵀ * (Kᵀ * K) * O := by rw [hOO, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      rw [hmul, Matrix.trace_mul_cycle, hOO, Matrix.one_mul]
    rw [heq, htr_eq, htr_eq] at h1; linarith
  exact ⟨P', W', heq, by linarith, by linarith⟩

private theorem norm_eq_zero_imp {v : Fin 3 → ℝ} (hv : generalSkewNorm v = 0) : v = 0 := by
  simp [generalSkewNorm] at hv
  ext i; fin_cases i <;> simp
  · nlinarith [sq_nonneg (v 1), sq_nonneg (v 2)]
  · nlinarith [sq_nonneg (v 0), sq_nonneg (v 2)]
  · nlinarith [sq_nonneg (v 0), sq_nonneg (v 1)]

/-- Every `O ∈ SO(4)` preserves the right-quaternion skew 3-space `span(R_i, R_j, R_k)`. -/
public theorem so4_preserves_quatR (O : Mat) (hO : Oᵀ * O = 1) (hdet : O.det = 1) (w : Fin 3 → ℝ) :
    ∃ w' : Fin 3 → ℝ, Oᵀ * quatR w * O = quatR w' ∧ generalSkewNorm w' = generalSkewNorm w := by
  obtain ⟨p', w', heq, hp', hw'⟩ := so4_preserves_quat_norms O hO hdet 0 w
  have hp0 : p' = 0 := norm_eq_zero_imp (by simpa [generalSkewNorm] using hp')
  have hL0 : quatL 0 = 0 := by ext i j; fin_cases i <;> fin_cases j <;> simp [quatL, leftQuat]
  rw [hp0, hL0, zero_add, zero_add] at heq; exact ⟨w', heq, hw'⟩

/-- Every `O ∈ SO(4)` preserves the left-quaternion skew 3-space `span(L_i, L_j, L_k)`. -/
public theorem so4_preserves_quatL (O : Mat) (hO : Oᵀ * O = 1) (hdet : O.det = 1) (p : Fin 3 → ℝ) :
    ∃ p' : Fin 3 → ℝ, Oᵀ * quatL p * O = quatL p' ∧ generalSkewNorm p' = generalSkewNorm p := by
  obtain ⟨p', w', heq, hp', hw'⟩ := so4_preserves_quat_norms O hO hdet p 0
  have hw0 : w' = 0 := norm_eq_zero_imp (by simpa [generalSkewNorm] using hw')
  have hR0 : quatR 0 = 0 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [quatR, rightQuat, quaternionRi, quaternionRj, quaternionRk]
  rw [hw0, hR0, add_zero, add_zero] at heq; exact ⟨p', heq, hp'⟩

/-- **R62 §2 (Simultaneous `SO(4)` Diagonalization):** Every real symmetric
`4 × 4` matrix `B_s` can be diagonalized by some `O ∈ SO(4)` that preserves
both `span(R_i, R_j, R_k)` and `span(L_i, L_j, L_k)`. -/
public theorem symmetric_so4_diagonalize_preserving_quat (B_s : Mat) (hB : B_sᵀ = B_s) :
    ∃ (O : Mat) (d : Fin 4 → ℝ),
      Oᵀ * O = 1 ∧ O.det = 1 ∧ Oᵀ * B_s * O = Matrix.diagonal d ∧
      (∀ w : Fin 3 → ℝ, ∃ w' : Fin 3 → ℝ, Oᵀ * quatR w * O = quatR w') ∧
      (∀ p : Fin 3 → ℝ, ∃ p' : Fin 3 → ℝ, Oᵀ * quatL p * O = quatL p') := by
  have hH : B_s.IsHermitian := by
    rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial]; exact hB
  let b := hH.eigenvectorBasis; let ev : Fin 4 → ℝ := hH.eigenvalues
  let U : Mat := Matrix.of fun i j => (b j).ofLp i
  have hdot (i j : Fin 4) : (b i).ofLp ⬝ᵥ (b j).ofLp = if i = j then 1 else 0 := by
    simpa [EuclideanSpace.inner_eq_star_dotProduct, dotProduct, mul_comm] using
      orthonormal_iff_ite.mp b.orthonormal i j
  have hUorth : Uᵀ * U = 1 := by
    ext i j; simpa [Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, U, dotProduct] using hdot i j
  have hUdiag : Uᵀ * B_s * U = Matrix.diagonal ev := by
    ext i j
    have heig : B_s *ᵥ (b j).ofLp = ev j • (b j).ofLp := by simpa using hH.mulVec_eigenvectorBasis j
    have h1 : (Uᵀ * B_s * U) i j = (b i).ofLp ⬝ᵥ (B_s *ᵥ (b j).ofLp) := by
      simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec, dotProduct, U,
        Matrix.of_apply, Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by ring
    rw [h1, heig, dotProduct_smul, smul_eq_mul, hdot i j, Matrix.diagonal_apply]
    split_ifs with hij
    · subst hij; simp
    · simp
  have hUdet_sq : U.det ^ 2 = 1 := by
    have h := congrArg Matrix.det hUorth; rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at h
    linarith [sq U.det]
  let S : Mat := if U.det = 1 then 1 else Matrix.diagonal ![-1, 1, 1, 1]
  let O : Mat := U * S
  have hSorth : Sᵀ * S = 1 := by
    dsimp [S]; split_ifs
    · simp
    · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
  have hSdet : S.det = if U.det = 1 then 1 else -1 := by
    dsimp [S]; split_ifs
    · simp
    · rw [Matrix.det_diagonal]; simp [Fin.prod_univ_four]
  have hOorth : Oᵀ * O = 1 := by
    calc Oᵀ * O = (U * S)ᵀ * (U * S) := rfl
      _ = Sᵀ * (Uᵀ * U) * S := by rw [Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
      _ = Sᵀ * S := by rw [hUorth, Matrix.mul_one]
      _ = 1 := hSorth
  have hOdet : O.det = 1 := by
    rw [show O.det = U.det * S.det from Matrix.det_mul U S, hSdet]
    rcases sq_eq_one_iff.mp hUdet_sq with h1 | hm1
    · simp [h1]
    · rw [ite_eq_right_iff.mpr (fun h => absurd h (by linarith)), hm1]; norm_num
  have hOdiag : Oᵀ * B_s * O = Matrix.diagonal ev := by
    calc Oᵀ * B_s * O = (U * S)ᵀ * B_s * (U * S) := rfl
      _ = Sᵀ * (Uᵀ * B_s * U) * S := by rw [Matrix.transpose_mul]; simp only [Matrix.mul_assoc]
      _ = Sᵀ * Matrix.diagonal ev * S := by rw [hUdiag]
      _ = Matrix.diagonal ev := by
          dsimp [S]; split_ifs; · simp
          · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
  refine ⟨O, ev, hOorth, hOdet, hOdiag, ?_, ?_⟩
  · intro w; obtain ⟨w', hw', _⟩ := so4_preserves_quatR O hOorth hOdet w; exact ⟨w', hw'⟩
  · intro p; obtain ⟨p', hp', _⟩ := so4_preserves_quatL O hOorth hOdet p; exact ⟨p', hp'⟩

/-- **R62 Lemma 3.1 (Division Hyperplane):** The hyperplane `{t = 0}` is a
strictly positive division 3-space for `generalSkewTensor a b c d p`. -/
public theorem generalSkew_hyperplane_division (a b c d : ℝ) (p : Fin 3 → ℝ)
    (y : Fin 3 → ℝ) (hy : y ≠ 0) :
    0 < (generalSkewPencil a b c d p 0 (y 0) (y 1) (y 2)).det :=
  generalSkew_division_positive a b c d p y hy

/-- Equivalent right-quaternion form of the division 3-space `{t = 0}`. -/
public theorem quatR_division_positive (y : Fin 3 → ℝ) (hy : y ≠ 0) :
    0 < (quatR y).det := by
  rw [show quatR y = generalSkewPencil 1 1 1 1 0 0 (y 0) (y 1) (y 2) by
    simp [quatR, rightQuat, generalSkewPencil, zero_smul, zero_add]]
  exact generalSkew_division_positive 1 1 1 1 0 y hy

end Maxrank444.Real.AxisOvaloid
