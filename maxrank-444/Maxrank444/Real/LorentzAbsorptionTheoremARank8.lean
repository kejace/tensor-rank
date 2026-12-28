module

public import Maxrank444.Real.LorentzAbsorptionCriterionRank8
import Mathlib.Tactic

/-!
Analytic bridge for the Lorentz absorption criterion. The residual cubic may
have a zero root: the four sign tests below are chosen away from zero, while
the three root intervals are allowed to contain it.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Lorentz
open Matrix Polynomial Filter
open scoped Topology

private theorem residual_cubic_monic_degree (T : Mat) (hdet : T.det = 0) :
    (T.charpoly / X).Monic ∧ (T.charpoly / X).natDegree = 3 := by
  have h0 : T.charpoly.coeff 0 = 0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero, Matrix.eval_charpoly]
    have hz : Matrix.scalar (Fin 4) (0 : ℝ) - T = -T := by
      ext i j
      simp [Matrix.scalar_apply]
    rw [hz, Matrix.det_neg, hdet, mul_zero]
  have he : T.charpoly = X * (T.charpoly / X) :=
    (EuclideanDomain.mul_div_cancel' Polynomial.X_ne_zero
      (Polynomial.X_dvd_iff.mpr h0)).symm
  have hn : T.charpoly / X ≠ 0 := by
    intro hz
    rw [hz, mul_zero] at he
    exact (Matrix.charpoly_monic T).ne_zero he
  constructor
  · have hc := congrArg Polynomial.leadingCoeff he
    rw [(Matrix.charpoly_monic T).leadingCoeff, Polynomial.leadingCoeff_mul,
      Polynomial.leadingCoeff_X, one_mul] at hc
    exact hc.symm
  · have hd := congrArg Polynomial.natDegree he
    rw [Matrix.charpoly_natDegree_eq_dim, Polynomial.natDegree_mul
      Polynomial.X_ne_zero hn, Polynomial.natDegree_X] at hd
    simp only [Fintype.card_fin] at hd
    omega

private theorem residual_cubic_eval (T : Mat) (hdet : T.det = 0)
    (x : ℝ) (hx : x ≠ 0) :
    (T.charpoly / X).eval x = (Matrix.scalar (Fin 4) x - T).det / x := by
  have h0 : T.charpoly.coeff 0 = 0 := by
    rw [Polynomial.coeff_zero_eq_eval_zero, Matrix.eval_charpoly]
    have hz : Matrix.scalar (Fin 4) (0 : ℝ) - T = -T := by
      ext i j
      simp [Matrix.scalar_apply]
    rw [hz, Matrix.det_neg, hdet, mul_zero]
  have he : T.charpoly = X * (T.charpoly / X) :=
    (EuclideanDomain.mul_div_cancel' Polynomial.X_ne_zero
      (Polynomial.X_dvd_iff.mpr h0)).symm
  have hh := congrArg (fun p : Polynomial ℝ => p.eval x) he
  simp only [Polynomial.eval_mul, Polynomial.eval_X, Matrix.eval_charpoly] at hh
  exact (eq_div_iff hx).mpr (by linarith)

private theorem cubic_factor_of_roots (p : Polynomial ℝ) (hm : p.Monic)
    (hd : p.natDegree = 3) (r₀ r₁ r₂ : ℝ) (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (h₀ : p.eval r₀ = 0) (h₁ : p.eval r₁ = 0) (h₂ : p.eval r₂ = 0) :
    p = (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  classical
  let r : Fin 3 → ℝ := ![r₀, r₁, r₂]
  have hi : Function.Injective r := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all [r] <;> linarith
  have he : ∀ i, p.eval (r i) = 0 := by
    intro i
    fin_cases i <;> assumption
  have hs := (FourSlice.cubic_split_separable_of_three_roots p hd hm.ne_zero r hi he).1
  have hr : p.roots = (Finset.univ.image r).val := by
    apply Polynomial.roots_eq_of_natDegree_le_card_of_ne_zero _ _ hm.ne_zero
    · intro x hx
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
      exact he i
    · simp [Finset.card_image_of_injective _ hi, hd]
  rw [hs.eq_prod_roots_of_monic hm, hr]
  simp [r, Fin.univ_succ, Finset.image_insert, Finset.image_singleton,
    h01.ne, h12.ne, (h01.trans h12).ne, mul_assoc]

/-- Three distinct real roots of the residual cubic persist near a continuous
singular matrix. Zero is permitted among both the limiting and nearby roots.
The proof uses three disjoint intervals and four nonzero sign-test points. -/
public theorem eventually_residual_cubic_real_roots
    (T : ℝ → Mat) (hT : ContinuousAt T 0) (hd : ∀ ε, (T ε).det = 0)
    (r₀ r₁ r₂ : ℝ) (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (hf : (T 0).charpoly / X =
      (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    ∀ᶠ ε : ℝ in 𝓝 0, ∃ x₀ x₁ x₂ : ℝ, x₀ < x₁ ∧ x₁ < x₂ ∧
      (T ε).charpoly / X = (X - C x₀) * (X - C x₁) * (X - C x₂) := by
  let c₀ := r₀ - (|r₀| + 1)
  let c₁ := if r₀ + r₁ = 0 then (2*r₀+r₁)/3 else (r₀+r₁)/2
  let c₂ := if r₁ + r₂ = 0 then (2*r₁+r₂)/3 else (r₁+r₂)/2
  let c₃ := r₂ + (|r₂| + 1)
  have hc₀ : c₀ < r₀ ∧ c₀ ≠ 0 := by
    dsimp [c₀]
    constructor <;> linarith [abs_nonneg r₀, le_abs_self r₀]
  have hc₁ : r₀ < c₁ ∧ c₁ < r₁ ∧ c₁ ≠ 0 := by
    dsimp [c₁]
    split_ifs with hz
    · constructor
      · linarith
      · constructor <;> linarith
    · constructor
      · linarith
      · constructor
        · linarith
        · exact div_ne_zero hz (by norm_num)
  have hc₂ : r₁ < c₂ ∧ c₂ < r₂ ∧ c₂ ≠ 0 := by
    dsimp [c₂]
    split_ifs with hz
    · constructor
      · linarith
      · constructor <;> linarith
    · constructor
      · linarith
      · constructor
        · linarith
        · exact div_ne_zero hz (by norm_num)
  have hc₃ : r₂ < c₃ ∧ c₃ ≠ 0 := by
    dsimp [c₃]
    constructor <;> linarith [abs_nonneg r₂, neg_abs_le r₂]
  let p := fun ε => (T ε).charpoly / X
  let a : Fin 3 → ℝ := ![c₀, c₁, c₂]
  let b : Fin 3 → ℝ := ![c₁, c₂, c₃]
  have he (x : ℝ) : (p 0).eval x = (x-r₀)*(x-r₁)*(x-r₂) := by
    simp [p, hf]
  have h₀ : (p 0).eval c₀ < 0 := by
    rw [he]
    exact mul_neg_of_pos_of_neg
      (mul_pos_of_neg_of_neg (by linarith [hc₀.1]) (by linarith [hc₀.1]))
      (by linarith [hc₀.1])
  have h₁ : 0 < (p 0).eval c₁ := by
    rw [he]
    exact mul_pos_of_neg_of_neg
      (mul_neg_of_pos_of_neg (by linarith [hc₁.1]) (by linarith [hc₁.2.1]))
      (by linarith [hc₁.2.1])
  have h₂ : (p 0).eval c₂ < 0 := by
    rw [he]
    exact mul_neg_of_pos_of_neg
      (mul_pos (by linarith [hc₂.1]) (by linarith [hc₂.1]))
      (by linarith [hc₂.2.1])
  have h₃ : 0 < (p 0).eval c₃ := by
    rw [he]
    exact mul_pos (mul_pos (by linarith [hc₃.1]) (by linarith [hc₃.1]))
      (by linarith [hc₃.1])
  have hc (x : ℝ) (hx : x ≠ 0) : ContinuousAt (fun ε => (p ε).eval x) 0 := by
    simp only [p, residual_cubic_eval _ (hd _) x hx]
    exact (continuous_id.matrix_det.continuousAt.comp
      (continuousAt_const.sub hT)).div_const x
  have hab : ∀ i, a i < b i := by
    intro i
    fin_cases i <;> simp [a, b] <;> linarith [hc₀.1, hc₁.1, hc₁.2.1, hc₂.1, hc₂.2.1, hc₃.1]
  have hdis : ∀ i j, i < j → b i ≤ a j := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> norm_num at hij <;>
      simp [a, b]; linarith [hc₁.2.1, hc₂.1]
  have ha : ∀ i, ContinuousAt (fun ε => (p ε).eval (a i)) 0 := by
    intro i
    apply hc
    fin_cases i
    · exact hc₀.2
    · exact hc₁.2.2
    · exact hc₂.2.2
  have hb : ∀ i, ContinuousAt (fun ε => (p ε).eval (b i)) 0 := by
    intro i
    apply hc
    fin_cases i
    · exact hc₁.2.2
    · exact hc₂.2.2
    · exact hc₃.2
  have hs : ∀ i, ((p 0).eval (a i) < 0 ∧ 0 < (p 0).eval (b i)) ∨
      ((p 0).eval (b i) < 0 ∧ 0 < (p 0).eval (a i)) := by
    intro i
    fin_cases i
    · exact Or.inl ⟨h₀, h₁⟩
    · exact Or.inr ⟨h₂, h₁⟩
    · exact Or.inl ⟨h₂, h₃⟩
  filter_upwards [FourSlice.eventually_three_real_roots p a b hab hdis ha hb hs]
    with ε hε
  obtain ⟨r, _, hr⟩ := hε
  have horder₀ : r 0 < r 1 := (hr 0).2.1.trans (hr 1).1
  have horder₁ : r 1 < r 2 := (hr 1).2.1.trans (hr 2).1
  obtain ⟨hm, hdeg⟩ := residual_cubic_monic_degree (T ε) (hd ε)
  exact ⟨r 0, r 1, r 2, horder₀, horder₁,
    cubic_factor_of_roots _ hm hdeg _ _ _ horder₀ horder₁
      (hr 0).2.2 (hr 1).2.2 (hr 2).2.2⟩

private theorem order_three_factors (a b c : ℝ) (hab : a ≠ b)
    (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      (X - C a) * (X - C b) * (X - C c) =
        (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  rcases lt_or_gt_of_ne hab with hab | hba
  · rcases lt_or_gt_of_ne hbc with hbc | hcb
    · exact ⟨a,b,c,hab,hbc,rfl⟩
    · rcases lt_or_gt_of_ne hac with hac | hca
      · exact ⟨a,c,b,hac,hcb,by ring⟩
      · exact ⟨c,a,b,hca,hab,by ring⟩
  · rcases lt_or_gt_of_ne hac with hac | hca
    · exact ⟨b,a,c,hba,hac,by ring⟩
    · rcases lt_or_gt_of_ne hbc with hbc | hcb
      · exact ⟨b,c,a,hbc,hca,by ring⟩
      · exact ⟨c,b,a,hcb,hba,by ring⟩

set_option backward.isDefEq.respectTransparency false in
/-- Transport of the triangular-limit and Vandermonde identities from a
normalized eigenbasis. No limiting root is required to be nonzero. -/
public theorem residual_cubic_of_normalized_eigenbasis
    (F Y : Mat) (S : Matˣ) (ev u s : Vec) (σ : ℝ)
    (hu : (Div443.realKrylov F u).det ≠ 0)
    (hF : F = S.val * diagonal ev * S.inv)
    (hucoord : S.inv *ᵥ u = fun _ => 1)
    (hscoord : S.inv *ᵥ s = Pi.single 0 σ)
    (h6 : Matrix.det (![u, Y *ᵥ s,
      Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s), s] : Mat) ≠ 0) :
    ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      (Div443.krylovOperator F u s * Y -
        Div443.krylovOperator F u (Y *ᵥ s)).charpoly / X =
        (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  let B : Mat := S.inv * Y * S.val
  let p : Vec := Pi.single 0 σ
  have hdiag (y : Vec) : Div443.krylovOperator F u y =
      S.val * diagonal (S.inv *ᵥ y) * S.inv := by
    simpa using FourSlice.krylovOperator_spectral_coordinates F S ev (fun _ => 1)
      u y hu (by simp) hF (by simpa using hucoord)
  have hYs : S.inv *ᵥ (Y *ᵥ s) = B *ᵥ p := by
    change S.inv *ᵥ (Y *ᵥ s) = B *ᵥ Pi.single 0 σ
    rw [← hscoord]
    simp only [B, Matrix.mulVec_mulVec, Matrix.mul_assoc, S.val_inv, Matrix.mul_one]
  have hGy : S.inv *ᵥ (Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s)) =
      diagonal (B *ᵥ p) *ᵥ (B *ᵥ p) := by
    have hj : S.inv * Div443.krylovOperator F u (Y *ᵥ s) =
        diagonal (S.inv *ᵥ (Y *ᵥ s)) * S.inv := by
      rw [hdiag]
      simp only [Matrix.mul_assoc, ← Matrix.mul_assoc S.inv S.val,
        S.inv_val, Matrix.one_mul]
    rw [Matrix.mulVec_mulVec, hj, ← Matrix.mulVec_mulVec, hYs]
  have heframe : (![ (fun _ => 1), B *ᵥ p,
      diagonal (B *ᵥ p) *ᵥ (B *ᵥ p), p] : Mat) =
      (Matrix.of ![u, Y *ᵥ s, Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s), s] : Mat) *
        S.inv.transpose := by
    have hrow (x : Vec) : x ᵥ* S.inv.transpose = S.inv *ᵥ x := by
      ext j
      simp [Matrix.vecMul, Matrix.mulVec, dotProduct, mul_comm]
    ext i j
    fin_cases i
    · change 1 = (u ᵥ* S.inv.transpose) j
      rw [hrow, hucoord]
    · change (B *ᵥ p) j = ((Y *ᵥ s) ᵥ* S.inv.transpose) j
      rw [hrow, hYs]
    · change (diagonal (B *ᵥ p) *ᵥ (B *ᵥ p)) j =
        ((Div443.krylovOperator F u (Y *ᵥ s) *ᵥ (Y *ᵥ s)) ᵥ* S.inv.transpose) j
      rw [hrow, hGy]
    · change p j = (s ᵥ* S.inv.transpose) j
      rw [hrow, hscoord]

  have hvan : σ^4 * (B 1 0-B 2 0) * (B 1 0-B 3 0) * (B 2 0-B 3 0) ≠ 0 := by
    rw [← triangular_limit_vandermonde B σ]
    change Matrix.det (![ (fun _ => 1), B *ᵥ p,
      diagonal (B *ᵥ p) *ᵥ (B *ᵥ p), p] : Mat) ≠ 0
    rw [heframe, Matrix.det_mul, Matrix.det_transpose]
    exact mul_ne_zero h6 (Matrix.isUnits_det_units S⁻¹).ne_zero
  have hσ : σ ≠ 0 := by
    intro hz
    simp [hz] at hvan
  have hab : B 1 0 ≠ B 2 0 := by
    intro hz
    simp [hz] at hvan
  have hac : B 1 0 ≠ B 3 0 := by
    intro hz
    simp [hz] at hvan
  have hbc : B 2 0 ≠ B 3 0 := by
    intro hz
    simp [hz] at hvan
  have hres : S.inv * (Div443.krylovOperator F u s * Y -
      Div443.krylovOperator F u (Y *ᵥ s)) * S.val =
        diagonal p * B - diagonal (B *ᵥ p) := by
    rw [hdiag s, hdiag (Y *ᵥ s), hscoord, hYs]
    simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc,
      ← Matrix.mul_assoc S.inv S.val, S.inv_val, Matrix.one_mul,
      Matrix.mul_one]
    simp only [Matrix.mul_assoc, B, p]
  have hchar : (Div443.krylovOperator F u s * Y -
      Div443.krylovOperator F u (Y *ᵥ s)).charpoly / X =
      (X-C (-σ*B 1 0)) * (X-C (-σ*B 2 0)) * (X-C (-σ*B 3 0)) := by
    have hc := Matrix.charpoly_units_conj' S
      (Div443.krylovOperator F u s * Y - Div443.krylovOperator F u (Y *ᵥ s))
    rw [← Matrix.coe_units_inv] at hc
    exact (congrArg (fun q : Polynomial ℝ => q / X) hc.symm).trans
      ((congrArg (fun A : Mat => A.charpoly / X) hres).trans
        (triangular_limit_charpoly B σ))
  rw [hchar]
  exact order_three_factors _ _ _
    (fun hh => hab (mul_left_cancel₀ (neg_ne_zero.mpr hσ) hh))
    (fun hh => hac (mul_left_cancel₀ (neg_ne_zero.mpr hσ) hh))
    (fun hh => hbc (mul_left_cancel₀ (neg_ne_zero.mpr hσ) hh))

/-- The Krylov residual is singular for every vector, including zero. -/
public theorem krylov_residual_det_zero (F Y : Mat) (u y : Vec)
    (hu : (Div443.realKrylov F u).det ≠ 0) :
    (Div443.krylovOperator F u y * Y -
      Div443.krylovOperator F u (Y *ᵥ y)).det = 0 := by
  by_cases hy : y = 0
  · subst y
    simp [Div443.krylovOperator]
  · have he := Div443.residual_kills_vector _ _ _ y
      (Div443.krylovOperator_exchange F u y (Y *ᵥ y) hu)
    by_contra hd
    apply hy
    exact Matrix.mulVec_injective_of_det_ne_zero hd (by simpa using he)

/-- Assembly of the Lorentz spectral and geometric data with a supplied
ordered factorization of the limiting normalized residual. The remaining A6
bridge must derive this factorization from the Vandermonde determinant. -/
public theorem lorentzian_absorption_of_limit_hasRankLe_eight
    (Ω M Y Z : Mat) (μ : ℝ) (s k : Vec)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M)
    (hLor : LorentzDirection (shiftForm Ω M μ) s)
    (hs : pairing Ω s s ≠ 0)
    (hYs : (Ω * Y - Y.transpose * Ω) *ᵥ s = 0)
    (hYne : Ω * Y - Y.transpose * Ω ≠ 0)
    (hYk : (Ω * Y - Y.transpose * Ω) *ᵥ k = 0)
    (hu : (Div443.realKrylov
      (M - vecMulVec (normalizedDirection Ω M μ s)
        (Ω *ᵥ normalizedDirection Ω M μ s))
      (normalizedDirection Ω M μ s)).det ≠ 0)
    (hkcyc : (Div443.realKrylov
      (M - vecMulVec (normalizedDirection Ω M μ s)
        (Ω *ᵥ normalizedDirection Ω M μ s)) k).det ≠ 0)
    (ht : k ⬝ᵥ ((Ω * Z - Z.transpose * Ω) *ᵥ s) ≠ 0)
    (hlimit : ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      let u := normalizedDirection Ω M μ s
      let F := M - vecMulVec u (Ω *ᵥ u)
      let w := normalizedPerturbation (Ω *ᵥ u) s k 0
      (Div443.krylovOperator F u w * Y -
        Div443.krylovOperator F u (Y *ᵥ w)).charpoly / X =
        (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    HasRankLe (fun i : Fin 4 => ![1, M, Y, Z] i) 8 := by
  let u := normalizedDirection Ω M μ s
  let F := M - vecMulVec u (Ω *ᵥ u)
  let l := Ω *ᵥ u
  let Q := Ω * Y - Y.transpose * Ω
  let R := Ω * Z - Z.transpose * Ω
  have henergy : 0 < pairing Ω s (feedbackDirection M μ s) := by
    rw [← shiftForm_energy]
    exact hLor.positive
  have hn : l ⬝ᵥ s ≠ 0 := by
    rw [show l = Ω *ᵥ normalizedDirection Ω M μ s from rfl,
      normalizedDirection_pairing Ω M μ s henergy]
    exact Real.sqrt_ne_zero'.mpr henergy
  obtain ⟨⟨b, ev, hb⟩, _⟩ :=
    lorentz_feedback_real_diagonalizable Ω M μ s hΩ hΩ0 hM hLor hs
  have hevi := simple_spectrum_of_cyclic_eigenbasis F u hu b ev hb
  let b₀ := Pi.basisFun ℝ (Fin 4)
  let S := b₀.toMatrix b
  let V := b.toMatrix b₀
  have hSV : S * V = 1 := b₀.toMatrix_mul_toMatrix_flip b
  have hcol (i j : Fin 4) : S i j = b j i := by
    simp [S, b₀, Module.Basis.toMatrix_apply]
  have hFS : F * S = S * diagonal ev := by
    ext i j
    rw [Matrix.mul_diagonal]
    simpa [F, u, Matrix.mul_apply, Matrix.mulVec, dotProduct, hcol, mul_comm]
      using congrFun (hb j) i
  have hF : F = S * diagonal ev * V := by
    rw [← hFS, Matrix.mul_assoc, hSV, Matrix.mul_one]
  have hskew (A : Mat) : (Ω * A - A.transpose * Ω).transpose =
      -(Ω * A - A.transpose * Ω) := by
    simp [Matrix.transpose_sub, Matrix.transpose_mul, hΩ, neg_sub]
  have hg := eventually_normalized_absorption_geometry F S V Q R ev l s k
    hSV hF hkcyc hn (hskew Y) hYne hYs hYk (hskew Z) ht
  let w := normalizedPerturbation l s k
  let T : ℝ → Mat := fun ε => Div443.krylovOperator F u (w ε) * Y -
    Div443.krylovOperator F u (Y *ᵥ w ε)
  have hwcont : ContinuousAt w 0 := by
    unfold w normalizedPerturbation
    have hc : ContinuousAt (fun ε : ℝ => s + ε • k) 0 := by fun_prop
    have hl : ContinuousAt (fun ε : ℝ => l ⬝ᵥ (s + ε • k)) 0 := by fun_prop
    exact (hl.inv₀ (by simpa using hn)).smul hc
  have hTcont : ContinuousAt T 0 := by
    exact (show Continuous (fun y : Vec => Div443.krylovOperator F u y * Y -
      Div443.krylovOperator F u (Y *ᵥ y)) by
      unfold Div443.krylovOperator
      fun_prop).continuousAt.comp hwcont
  obtain ⟨r₀, r₁, r₂, h01, h12, hfactor⟩ := hlimit
  have hc := eventually_residual_cubic_real_roots T hTcont
    (fun ε => krylov_residual_det_zero F Y u (w ε) hu) r₀ r₁ r₂ h01 h12 hfactor
  have hall := hg.and (hc.filter_mono nhdsWithin_le_nhds)
  obtain ⟨ε, hgeom, hcubic⟩ := hall.exists
  exact FourSlice.fourSlice_real_absorption_hasRankLe_eight Ω M Y Z u (w ε) k ev b
    hΩ hΩ0 hM hevi hb b.ne_zero hu hgeom.1 hgeom.2.1 hgeom.2.2.1
    hYk hgeom.2.2.2.1 hgeom.2.2.2.2 hcubic

end Maxrank444.Real.Lorentz
