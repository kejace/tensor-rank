module

public import Maxrank444.Real.Div443CyclicComplete
public import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic

/-!
The universal U factor, with no localization at the second moment.
The recurrence uses columns in the Krylov basis; the polynomial lemma below
allows its four Hankel moments to be independent.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology

abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ
abbrev Vec := Fin 4 → ℝ

public theorem uForm_transpose (M Ω B : Mat) (hΩ : Ω.transpose = Ω)
    (hM : M.transpose * Ω = Ω * M) (hB : B.transpose = -B) :
    (Ω * M * B * Ω).transpose = -(Ω * B * Ω * M) := by
  simp only [Matrix.transpose_mul, hΩ, hB]
  simp only [Matrix.neg_mul, Matrix.mul_neg, Matrix.mul_assoc]
  rw [hM]

public theorem uForm_symm_commutator (M Ω B : Mat) (hΩ : Ω.transpose = Ω)
    (hM : M.transpose * Ω = Ω * M) (hB : B.transpose = -B) :
    Ω * M * B * Ω + (Ω * M * B * Ω).transpose =
      Ω * (M * (B * Ω) - (B * Ω) * M) := by
  rw [uForm_transpose M Ω B hΩ hM hB]
  simp only [Matrix.mul_assoc, sub_eq_add_neg, Matrix.mul_add, Matrix.mul_neg]

public theorem uForm_invOmega_trace_zero (M Ω B : Mat) :
    Matrix.trace (M * (B * Ω) - (B * Ω) * M) = 0 := by
  rw [Matrix.trace_sub, Matrix.trace_mul_comm M, sub_self]

/-- Companion convention for z⁴+c₃z³+c₂z²+c₁z+c₀. -/
def companionMatrix (c₀ c₁ c₂ c₃ : ℝ) : Mat :=
  !![0,0,0,-c₀; 1,0,0,-c₁; 0,1,0,-c₂; 0,0,1,-c₃]

/-- The Hankel form, including the zero second-moment locus. -/
def hankelMatrix (c₀ c₁ c₂ c₃ m n : ℝ) : Mat :=
  let p := -c₂*m-c₃*n
  let q := -c₁*m-c₂*n-c₃*p
  !![0,0,m,n; 0,m,n,p; m,n,p,q; n,p,q,-c₀*m-c₁*n-c₂*p-c₃*q]

def e₀ : Vec := ![1,0,0,0]

/-- Columns of R20 (13), before multiplication by the inverse Krylov matrix. -/
def recurrenceColumns (M Ω : Mat) (w y : Vec) : Mat :=
  let h := Ω *ᵥ w
  let m := h ⬝ᵥ ((M^2) *ᵥ w)
  Matrix.of ![0, -(h ⬝ᵥ y) • w,
    -(h ⬝ᵥ (M *ᵥ y)) • w - (h ⬝ᵥ y) • (M *ᵥ w),
    m • y - (h ⬝ᵥ ((M^2) *ᵥ y)) • w -
      (h ⬝ᵥ (M *ᵥ y)) • (M *ᵥ w) - (h ⬝ᵥ y) • ((M^2) *ᵥ w)] |>.transpose

def Rw (M Ω : Mat) (w y : Vec) : Mat :=
  recurrenceColumns M Ω w y * (Div443.realKrylov M w)⁻¹

def TInfinity (M Ω A : Mat) (w x : Vec) : Mat :=
  Rw M Ω w x * A - Rw M Ω w (A *ᵥ x)

def etaInfinity (M Ω A : Mat) (w x : Vec) : ℝ :=
  ((TInfinity M Ω A w x).trace^2 -
    (TInfinity M Ω A w x * TInfinity M Ω A w x).trace) / 2

def uFactor (M Ω : Mat) (w x : Vec) : ℝ := (Ω *ᵥ w) ⬝ᵥ (M *ᵥ x)

def qFactor (M Ω A : Mat) (w x : Vec) : ℝ :=
  let D := (Div443.realKrylov M w)⁻¹
  ((D * A) *ᵥ w) 3 * ((Ω *ᵥ w) ⬝ᵥ (A *ᵥ x)) +
    uFactor M Ω w x * (((D * A) *ᵥ w) 2 * ((D * A * M) *ᵥ w) 3 -
      ((D * A) *ᵥ w) 3 * ((D * A * M) *ᵥ w) 2)

/-- Canonical recurrence with independent moments μ₂ through μ₅. -/
def canonicalR (m n p q : ℝ) (y : Vec) : Mat :=
  !![0, -(m*y 2+n*y 3), -(m*y 1+n*y 2+p*y 3),
      -(n*y 1+p*y 2+q*y 3);
     0, 0, -(m*y 2+n*y 3), m*y 1-(m*y 1+n*y 2+p*y 3);
     0, 0, 0, m*y 2-(m*y 2+n*y 3);
     0, 0, 0, m*y 3]

set_option maxRecDepth 4000 in
set_option maxHeartbeats 2000000 in
private theorem canonical_factor (m n p q : ℝ) (A : Mat) (x : Vec)
    (hx : m*x 2+n*x 3 = 0) :
    let T := canonicalR m n p q x * A - canonicalR m n p q (A *ᵥ x)
    (T.trace^2 - (T*T).trace)/2 =
      (m*x 1+n*x 2+p*x 3) *
        (A 3 0 * (m*(A *ᵥ x) 2+n*(A *ᵥ x) 3) +
          (m*x 1+n*x 2+p*x 3)*(A 2 0*A 3 1-A 3 0*A 2 1)) := by
  dsimp
  simp only [canonicalR, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Matrix.sub_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.cons_val_succ, Matrix.vecHead, Matrix.vecTail, Function.comp_def]
  linear_combination ((A 1 0)*(A 2 1)*n*(x 3) + (A 1 0)*(A 3 0)*m*(x 0) + (A 1 0)*(A 3 1)*m*(x 1)
    + (A 1 0)*(A 3 1)*p*(x 3) + (A 1 0)*(A 3 2)*n*(x 3) - (A 1 1)*(A 2 0)*n*(x 3) - (A 1 1)*(A 3
    0)*p*(x 3) - (A 1 2)*(A 3 0)*n*(x 3) + (A 1 3)*(A 3 0)*m*(x 3) + (A 2 0)^2*m*(x 0) + (A 2
    0)*(A 2 1)*m*(x 1) + (A 2 0)*(A 2 3)*m*(x 3) + 2*(A 2 0)*(A 3 0)*n*(x 0) - (A 2 0)*(A 3
    1)*q*(x 3) + (A 2 0)*(A 3 2)*m*(x 1) + (A 2 0)*(A 3 2)*p*(x 3) + (A 2 0)*(A 3 3)*n*(x 3) + (A
    2 1)*(A 3 0)*m*(x 0) + 2*(A 2 1)*(A 3 0)*n*(x 1) + (A 2 1)*(A 3 0)*q*(x 3) + (A 2 1)*(A 3
    1)*m*(x 1) + (A 2 1)*(A 3 2)*n*(x 3) - (A 2 2)*(A 3 0)*m*(x 1) - (A 2 2)*(A 3 0)*p*(x 3) - (A
    2 2)*(A 3 1)*n*(x 3) + (A 2 3)*(A 3 0)*n*(x 3) + (A 2 3)*(A 3 1)*m*(x 3) + (A 3 0)^2*p*(x 0) +
    (A 3 0)*(A 3 1)*n*(x 0) + (A 3 0)*(A 3 1)*p*(x 1) + (A 3 0)*(A 3 3)*p*(x 3) + (A 3 1)^2*n*(x
    1) + (A 3 1)*(A 3 3)*n*(x 3) + (x 2)*((A 1 0)*(A 2 1)*m + (A 1 0)*(A 3 1)*n + (A 1 0)*(A 3
    2)*m - (A 1 1)*(A 2 0)*m - (A 1 1)*(A 3 0)*n + (A 2 0)*(A 2 2)*m - (A 2 0)*(A 3 1)*p + 2*(A 2
    0)*(A 3 2)*n + (A 2 1)*(A 3 0)*p + (A 2 1)*(A 3 2)*m + (A 3 0)*(A 3 2)*p + (A 3 1)*(A 3 2)*n))
    * hx

private theorem moment_coordinates (M : Mat) (h w y : Vec)
    (hc : (Div443.realKrylov M w).det ≠ 0) (r : ℕ) :
    h ⬝ᵥ ((M^r) *ᵥ y) =
      (fun j : Fin 4 => h ⬝ᵥ ((M^(r+j.val)) *ᵥ w)) ⬝ᵥ
        ((Div443.realKrylov M w)⁻¹ *ᵥ y) := by
  let C := Div443.realKrylov M w
  have hi : C * C⁻¹ = 1 := Matrix.mul_nonsing_inv C (isUnit_iff_ne_zero.mpr hc)
  have hy : y = C *ᵥ (C⁻¹ *ᵥ y) := by
    rw [Matrix.mulVec_mulVec, hi, Matrix.one_mulVec]
  calc
    _ = h ⬝ᵥ ((M^r * C) *ᵥ (C⁻¹ *ᵥ y)) := by
      rw [← Matrix.mulVec_mulVec, ← hy]
    _ = (h ᵥ* (M^r * C)) ⬝ᵥ (C⁻¹ *ᵥ y) := Matrix.dotProduct_mulVec _ _ _
    _ = _ := by
      congr 1
      ext j
      change h ⬝ᵥ ((M^r * C).col j) = _
      have hj : (M^r * C).col j = (M^(r+j.val)) *ᵥ w := by
        rw [pow_add, ← Matrix.mulVec_mulVec]
        rfl
      rw [hj]

private theorem transport_columns (M Ω : Mat) (w y : Vec)
    (hc : (Div443.realKrylov M w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0) :
    let h := Ω *ᵥ w
    recurrenceColumns M Ω w y = Div443.realKrylov M w *
      canonicalR (h ⬝ᵥ ((M^2) *ᵥ w)) (h ⬝ᵥ ((M^3) *ᵥ w))
        (h ⬝ᵥ ((M^4) *ᵥ w)) (h ⬝ᵥ ((M^5) *ᵥ w))
        ((Div443.realKrylov M w)⁻¹ *ᵥ y) := by
  dsimp only
  have H0 := moment_coordinates M (Ω *ᵥ w) w y hc 0
  have H1 := moment_coordinates M (Ω *ᵥ w) w y hc 1
  have H2 := moment_coordinates M (Ω *ᵥ w) w y hc 2
  simp only [dotProduct, Fin.sum_univ_four] at h0 h1
  simp [dotProduct, Fin.sum_univ_four, h0, h1] at H0 H1 H2
  have hy : Div443.realKrylov M w *ᵥ ((Div443.realKrylov M w)⁻¹ *ᵥ y) = y := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc),
      Matrix.one_mulVec]
  ext i j
  have hyi := congrFun hy i
  change (fun j : Fin 4 => ((M^j.val) *ᵥ w) i) ⬝ᵥ
    ((Div443.realKrylov M w)⁻¹ *ᵥ y) = y i at hyi
  unfold dotProduct at hyi
  rw [Fin.sum_univ_four] at hyi
  change ((M^0) *ᵥ w) i * ((Div443.realKrylov M w)⁻¹ *ᵥ y) 0 +
    ((M^1) *ᵥ w) i * ((Div443.realKrylov M w)⁻¹ *ᵥ y) 1 +
    ((M^2) *ᵥ w) i * ((Div443.realKrylov M w)⁻¹ *ᵥ y) 2 +
    ((M^3) *ᵥ w) i * ((Div443.realKrylov M w)⁻¹ *ᵥ y) 3 = y i at hyi
  simp only [pow_zero, Matrix.one_mulVec, pow_one] at hyi
  fin_cases j <;>
    simp [recurrenceColumns, canonicalR, Matrix.mul_apply,
      dotProduct, Fin.sum_univ_four, Div443.realKrylov, H0, H1, H2] <;> ring_nf
  linear_combination -((Ω *ᵥ w) 0 * ((M^2) *ᵥ w) 0 +
    (Ω *ᵥ w) 1 * ((M^2) *ᵥ w) 1 + (Ω *ᵥ w) 2 * ((M^2) *ᵥ w) 2 +
    (Ω *ᵥ w) 3 * ((M^2) *ᵥ w) 3) * hyi


/-- The universal identity in a cyclic basis. Symmetry and self-adjointness
are unnecessary for this algebraic recurrence once the first two moments vanish. -/
public theorem universal_eta_factor (M Ω A : Mat) (w x : Vec)
    (hc : (Div443.realKrylov M w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0)
    (hx : (Ω *ᵥ w) ⬝ᵥ x = 0) :
    etaInfinity M Ω A w x = uFactor M Ω w x * qFactor M Ω A w x := by
  let C := Div443.realKrylov M w
  let D := C⁻¹
  let h := Ω *ᵥ w
  let m := h ⬝ᵥ ((M^2) *ᵥ w)
  let n := h ⬝ᵥ ((M^3) *ᵥ w)
  let p := h ⬝ᵥ ((M^4) *ᵥ w)
  let q := h ⬝ᵥ ((M^5) *ᵥ w)
  let E := D * A * C
  let z := D *ᵥ x
  have hCD : C * D = 1 := Matrix.mul_nonsing_inv C (isUnit_iff_ne_zero.mpr hc)
  have hDC : D * C = 1 := Matrix.nonsing_inv_mul C (isUnit_iff_ne_zero.mpr hc)
  have H (y : Vec) (r : ℕ) := moment_coordinates M h w y hc r
  have H0 (y : Vec) : h ⬝ᵥ y = m*(D *ᵥ y) 2+n*(D *ᵥ y) 3 := by
    have hh := H y 0
    conv at hh => rhs; rw [dotProduct, Fin.sum_univ_four]
    simpa [h, h0, h1, m, n, D, C] using hh
  have H1 (y : Vec) : h ⬝ᵥ (M *ᵥ y) =
      m*(D *ᵥ y) 1+n*(D *ᵥ y) 2+p*(D *ᵥ y) 3 := by
    have hh := H y 1
    conv at hh => rhs; rw [dotProduct, Fin.sum_univ_four]
    simpa [h, h1, m, n, p, D, C, add_assoc] using hh
  have hz : E *ᵥ z = D *ᵥ (A *ᵥ x) := by
    simp only [E, z, Matrix.mulVec_mulVec, Matrix.mul_assoc, hCD, Matrix.mul_one]
  have HR (y : Vec) : Rw M Ω w y = C * canonicalR m n p q (D *ᵥ y) * D := by
    rw [Rw, transport_columns M Ω w y hc h0 h1]
  let K := canonicalR m n p q z * E - canonicalR m n p q (E *ᵥ z)
  have HT : TInfinity M Ω A w x = C * K * D := by
    rw [TInfinity, HR, HR]
    dsimp only [K]
    rw [hz]
    simp only [E, z, Matrix.mul_sub, Matrix.sub_mul,
      Matrix.mul_assoc, hCD, Matrix.mul_one]
  have tr (Z : Mat) : (C * Z * D).trace = Z.trace := by
    rw [Matrix.trace_mul_cycle, hDC, Matrix.one_mul]
  have hs : (C*K*D)*(C*K*D) = C*(K*K)*D := by
    calc
      _ = C*K*(D*C)*K*D := by noncomm_ring
      _ = _ := by rw [hDC]; simp only [Matrix.mul_one, Matrix.mul_assoc]
  have he : etaInfinity M Ω A w x = (K.trace^2-(K*K).trace)/2 := by
    rw [etaInfinity, HT, hs, tr, tr]
  have hx' : m*z 2+n*z 3 = 0 := (H0 x).symm.trans hx
  have hf := canonical_factor m n p q E z hx'
  have col0 (i : Fin 4) : E i 0 = ((D*A) *ᵥ w) i := by
    change ((D*A) *ᵥ ((M^0) *ᵥ w)) i = _
    simp
  have col1 (i : Fin 4) : E i 1 = ((D*A*M) *ᵥ w) i := by
    change ((D*A) *ᵥ ((M^1) *ᵥ w)) i = _
    simp only [pow_one, Matrix.mulVec_mulVec]
  rw [he]
  change (K.trace^2-(K*K).trace)/2 = _
  rw [show (K.trace^2-(K*K).trace)/2 = _ from hf]
  rw [← H1 x, hz, ← H0 (A *ᵥ x)]
  simp only [col0, col1]
  rfl

/-- Denominator-free companion-Hankel specialization, valid also at m = 0. -/
public theorem universal_eta_factor_companion (c₀ c₁ c₂ c₃ m n : ℝ)
    (A : Mat) (x : Vec)
    (hx : (hankelMatrix c₀ c₁ c₂ c₃ m n *ᵥ e₀) ⬝ᵥ x = 0) :
    let M := companionMatrix c₀ c₁ c₂ c₃
    let Ω := hankelMatrix c₀ c₁ c₂ c₃ m n
    let U := (Ω *ᵥ e₀) ⬝ᵥ (M *ᵥ x)
    etaInfinity M Ω A e₀ x = U *
      (A 3 0 * ((Ω *ᵥ e₀) ⬝ᵥ (A *ᵥ x)) +
        U * (A 2 0 * A 3 1 - A 3 0 * A 2 1)) := by
  let M := companionMatrix c₀ c₁ c₂ c₃
  let Ω := hankelMatrix c₀ c₁ c₂ c₃ m n
  have hC : Div443.realKrylov M e₀ = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [M, companionMatrix, e₀, Div443.realKrylov, pow_succ,
        Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.one_apply]
  have h0 : (Ω *ᵥ e₀) ⬝ᵥ e₀ = 0 := by
    simp [Ω, hankelMatrix, e₀, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have h1 : (Ω *ᵥ e₀) ⬝ᵥ (M *ᵥ e₀) = 0 := by
    simp [Ω, M, hankelMatrix, companionMatrix, e₀, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four]
  have hf := universal_eta_factor M Ω A e₀ x (by rw [hC]; simp) h0 h1 hx
  simp only [qFactor, hC, inv_one, Matrix.one_mul] at hf
  simpa [uFactor, e₀, M, Ω, companionMatrix,
    Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hf

public theorem exists_neg_eta_of_simple_U_zero
    (U Q : Vec → ℝ) (w : ℝ → Vec) (d : ℝ)
    (hU : U (w 0) = 0) (hd : HasDerivAt (U ∘ w) d 0) (hd0 : d ≠ 0)
    (hQ : Q (w 0) ≠ 0) (hc : ContinuousAt (Q ∘ w) 0) :
    ∃ t : ℝ, U (w t) * Q (w t) < 0 := by
  by_contra! hn
  rcases hQ.lt_or_gt with hq | hq
  · have he : ∀ᶠ t in 𝓝 (0 : ℝ), Q (w t) < 0 :=
      hc.eventually (isOpen_Iio.mem_nhds hq)
    have hm : IsLocalMax (U ∘ w) 0 := by
      filter_upwards [he] with t ht
      change U (w t) ≤ U (w 0)
      rw [hU]
      nlinarith [hn t]
    exact hd0 (hm.hasDerivAt_eq_zero hd)
  · have he : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < Q (w t) :=
      hc.eventually (isOpen_Ioi.mem_nhds hq)
    have hm : IsLocalMin (U ∘ w) 0 := by
      filter_upwards [he] with t ht
      change U (w 0) ≤ U (w t)
      rw [hU]
      nlinarith [hn t]
    exact hd0 (hm.hasDerivAt_eq_zero hd)


end Maxrank444.Real
