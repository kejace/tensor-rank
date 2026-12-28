module

public import Maxrank444.Real.DivisionQuadricGeometry
public import Mathlib.Analysis.Complex.CoveringMap
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Tactic

/-!
# R26: universal division cross-block orientation

The angle engine uses the exponential covering of the punctured complex plane.
For the main theorem, the scaled Schur map is
`ε² Du - (r I + s M₂ + ε G) B⁻¹ (r I + s M₁ + ε E)u`.
At positive scale division excludes zeros. At scale zero its boundary winds twice
if `det B > 0`. At scale one it extends without zeros across the entire plane,
so its winding is zero. This homogeneous rescaling avoids quantitative estimates
at infinity. Block permutation and coordinate reflections give both signed signs.

The final algebraic results establish R26 §2's interpolation orientation,
§3's companion projective-line identity (8), and §4's Krylov determinant (9).
-/

@[expose] public section
set_option maxRecDepth 2048
set_option maxHeartbeats 1600000

noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex

private instance : ContractibleSpace unitInterval :=
  (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩

private instance : LocallyPathConnectedSpace unitInterval :=
  (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

/-- A logarithm on a simply connected parameter space supplies an angle lift. -/
theorem continuous_angle_lift {X : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [LocallyPathConnectedSpace X]
    (γ : X → ℂ) (hγ : Continuous γ) (hne : ∀ x, γ x ≠ 0) (x₀ : X) :
    ∃ θ : X → ℝ, Continuous θ ∧
      ∀ x, γ x = (‖γ x‖ : ℂ) * Complex.exp ((θ x : ℂ) * I) := by
  obtain ⟨L, ⟨_, hL⟩, _⟩ :=
    Complex.isCoveringMapOn_exp.existsUnique_continuousMap_lifts
      ⟨γ, hγ⟩ (a₀ := x₀) (Complex.exp_log (hne x₀)) (by simpa using hne)
  refine ⟨fun x => (L x).im, Complex.continuous_im.comp L.continuous, ?_⟩
  intro x
  have hx : Complex.exp (L x) = γ x := congrFun hL x
  rw [← hx, Complex.norm_exp]
  rw [Complex.exp_eq_exp_re_mul_sin_add_cos, ← Complex.ofReal_exp]
  congr 1
  rw [Complex.exp_mul_I]

/-- Every nonvanishing path on the unit interval has a continuous angle. -/
theorem continuous_angle_lift_of_nonvanishing (γ : unitInterval → ℂ)
    (hγ : Continuous γ) (hne : ∀ t, γ t ≠ 0) :
    ∃ θ : unitInterval → ℝ, Continuous θ ∧
      ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I) :=
  continuous_angle_lift γ hγ hne 0

/-- Equality of two exponential angles is an integral number of turns. -/
theorem angle_difference_integer {a b : ℝ}
    (h : Complex.exp ((a : ℂ) * I) = Complex.exp ((b : ℂ) * I)) :
    ∃ n : ℤ, a - b = n * (2 * Real.pi) := by
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.mp h
  refine ⟨n, ?_⟩
  have hi := congrArg Complex.im hn
  simp at hi
  linarith

private theorem integer_valued_constant {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] (f : X → ℝ) (hf : Continuous f)
    (hi : ∀ x, ∃ n : ℤ, f x = n) (x y : X) : f x = f y := by
  choose n hn using hi
  have hc : Continuous n := Real.isClosedEmbedding_intCast.isEmbedding.continuous_iff.mpr
    (by simpa only [Function.comp_def, ← hn] using hf)
  rw [hn x, hn y, TotallyDisconnectedSpace.eq_of_continuous n hc x y]

/-- The change of angle on a closed nonvanishing path is an integral turn. -/
theorem angle_increment_integer (γ : unitInterval → ℂ) (θ : unitInterval → ℝ)
    (hne : γ 0 ≠ 0) (hloop : γ 0 = γ 1)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I)) :
    ∃ n : ℤ, (θ 1 - θ 0) / (2 * Real.pi) = n := by
  have hn : (‖γ 0‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_ne_zero_iff.mpr hne)
  have he : Complex.exp ((θ 1 : ℂ) * I) = Complex.exp ((θ 0 : ℂ) * I) := by
    apply mul_left_cancel₀ hn
    rw [← hθ 0, hloop, ← hθ 1]
  obtain ⟨n, hn⟩ := angle_difference_integer he
  exact ⟨n, by rw [hn]; field_simp⟩

/-- Two continuous angles for the same path have the same endpoint increment. -/
theorem angle_increment_unique (γ : unitInterval → ℂ) (hne : ∀ t, γ t ≠ 0)
    (θ ψ : unitInterval → ℝ) (hθc : Continuous θ) (hψc : Continuous ψ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((θ t : ℂ) * I))
    (hψ : ∀ t, γ t = (‖γ t‖ : ℂ) * Complex.exp ((ψ t : ℂ) * I)) :
    θ 1 - θ 0 = ψ 1 - ψ 0 := by
  have hi : ∀ t, ∃ n : ℤ, (θ t - ψ t) / (2 * Real.pi) = n := by
    intro t
    have hn : (‖γ t‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_ne_zero_iff.mpr (hne t))
    obtain ⟨n, h⟩ := angle_difference_integer (mul_left_cancel₀ hn ((hθ t).symm.trans (hψ t)))
    exact ⟨n, by rw [h]; field_simp⟩
  have he := integer_valued_constant _ ((hθc.sub hψc).div_const _) hi 0 1
  have hp : 2 * Real.pi ≠ 0 := by positivity
  have he' := (div_left_inj₀ hp).mp he
  dsimp at he'
  linarith

/-- A nonvanishing periodic homotopy preserves the endpoint angle increment. -/
theorem winding_eq_of_homotopy (H : unitInterval × unitInterval → ℂ)
    (hH : Continuous H) (hne : ∀ x, H x ≠ 0)
    (hloop : ∀ s, H (s, 0) = H (s, 1))
    (θ₀ θ₁ : unitInterval → ℝ) (hc₀ : Continuous θ₀) (hc₁ : Continuous θ₁)
    (h₀ : ∀ t, H (0, t) = (‖H (0, t)‖ : ℂ) * Complex.exp ((θ₀ t : ℂ) * I))
    (h₁ : ∀ t, H (1, t) = (‖H (1, t)‖ : ℂ) * Complex.exp ((θ₁ t : ℂ) * I)) :
    (θ₀ 1 - θ₀ 0) / (2 * Real.pi) = (θ₁ 1 - θ₁ 0) / (2 * Real.pi) := by
  obtain ⟨θ, hc, hθ⟩ := continuous_angle_lift H hH hne (0, 0)
  have hi : ∀ s, ∃ n : ℤ, (θ (s, 1) - θ (s, 0)) / (2 * Real.pi) = n := by
    intro s
    exact angle_increment_integer (fun t => H (s, t)) (fun t => θ (s, t))
      (hne _) (hloop s) (fun t => hθ (s, t))
  have he := integer_valued_constant _ (by fun_prop) hi 0 1
  have he₀ := angle_increment_unique (fun t => H (0, t)) (fun t => hne _)
    θ₀ (fun t => θ (0, t)) hc₀ (by fun_prop) h₀ (fun t => hθ (0, t))
  have he₁ := angle_increment_unique (fun t => H (1, t)) (fun t => hne _)
    θ₁ (fun t => θ (1, t)) hc₁ (by fun_prop) h₁ (fun t => hθ (1, t))
  simpa only [he₀, he₁] using he

/-- A nonzero boundary angle increment forces a zero in the closed disk. -/
theorem exists_zero_of_winding_ne_zero (F : ℂ → ℂ) (hF : Continuous F)
    (R : ℝ) (hR : 0 ≤ R) (θ : unitInterval → ℝ) (hc : Continuous θ)
    (hθ : ∀ t : unitInterval, F ((R : ℂ) * Complex.exp ((2 * Real.pi * (t : ℝ) : ℂ) * I)) =
      (‖F ((R : ℂ) * Complex.exp ((2 * Real.pi * (t : ℝ) : ℂ) * I))‖ : ℂ) *
        Complex.exp ((θ t : ℂ) * I))
    (hw : θ 1 - θ 0 ≠ 0) : ∃ z : ℂ, ‖z‖ ≤ R ∧ F z = 0 := by
  by_contra hn
  push Not at hn
  let H : unitInterval × unitInterval → ℂ := fun x =>
    F (((x.1 : ℝ) : ℂ) * (R : ℂ) *
      Complex.exp ((2 * Real.pi * (x.2 : ℝ) : ℂ) * I))
  have hH : Continuous H := by dsimp [H]; fun_prop
  have hne : ∀ x, H x ≠ 0 := by
    intro x
    apply hn
    simp [Complex.norm_exp]
    rw [abs_of_nonneg x.1.property.1, abs_of_nonneg hR]
    exact mul_le_of_le_one_left hR x.1.property.2
  have hl : ∀ s, H (s, 0) = H (s, 1) := by
    intro s
    simp [H]
  obtain ⟨ψ, hψc, hψ⟩ := continuous_angle_lift_of_nonvanishing
    (fun _ : unitInterval => F 0) continuous_const (fun _ => by simpa [H] using hne (0, 0))
  have hp := angle_increment_unique (fun _ : unitInterval => F 0)
    (fun _ => by simpa [H] using hne (0, 0)) ψ (fun _ => ψ 0)
    hψc continuous_const hψ (fun _ => hψ 0)
  have he := winding_eq_of_homotopy H hH hne hl ψ θ hψc hc
    (by simpa [H] using hψ) (by simpa [H] using hθ)
  have he' : (θ 1 - θ 0) / (2 * Real.pi) = 0 := by simpa [hp] using he.symm
  exact hw ((div_eq_zero_iff).mp he' |>.resolve_right (by positivity))

/-- A positively oriented spectral ellipse, parametrized once around the circle. -/
def spectralEllipse (a b : ℝ) (t : unitInterval) : ℂ :=
  (Real.cos (2*Real.pi*(t : ℝ)) : ℂ) +
    (Real.sin (2*Real.pi*(t : ℝ)) : ℂ)*((a : ℂ)+(b : ℂ)*I)

private theorem spectralEllipse_ne_zero (a b : ℝ) (hb : 0 < b) (t : unitInterval) :
    spectralEllipse a b t ≠ 0 := by
  intro h
  have hi := congrArg Complex.im h
  have hr := congrArg Complex.re h
  simp only [spectralEllipse, Complex.add_im, Complex.add_re, Complex.mul_im,
    Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im,
    zero_add, add_zero, mul_one, mul_zero, zero_mul, sub_zero] at hi hr
  have hs : Real.sin (2*Real.pi*(t : ℝ)) = 0 := (mul_eq_zero.mp hi).resolve_right hb.ne'
  rw [hs] at hr
  have hh := Real.sin_sq_add_cos_sq (2*Real.pi*(t : ℝ))
  simp_all

/-- The negative product of two upper half-plane spectral ellipses winds twice.
The statement uses the endpoint formula for winding and supplies its angle lift. -/
theorem winding_quadratic_complex (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) :
    ∃ θ : unitInterval → ℝ, Continuous θ ∧
      (∀ t, -(spectralEllipse a b t * spectralEllipse c d t) =
        (‖-(spectralEllipse a b t * spectralEllipse c d t)‖ : ℂ) *
          Complex.exp ((θ t : ℂ)*I)) ∧
      (θ 1-θ 0)/(2*Real.pi) = 2 := by
  let H : unitInterval × unitInterval → ℂ := fun x =>
    -(spectralEllipse ((1-(x.1 : ℝ))*a) ((1-(x.1 : ℝ))*b+(x.1 : ℝ)) x.2 *
      spectralEllipse ((1-(x.1 : ℝ))*c) ((1-(x.1 : ℝ))*d+(x.1 : ℝ)) x.2)
  have hH : Continuous H := by dsimp [H, spectralEllipse]; fun_prop
  have hb' (s : unitInterval) : 0 < (1-(s : ℝ))*b+(s : ℝ) := by
    by_cases hs : (s : ℝ) = 1
    · simp [hs]
    · have hl : 0 < 1-(s : ℝ) := sub_pos.mpr (lt_of_le_of_ne s.property.2 hs)
      exact add_pos_of_pos_of_nonneg (mul_pos hl hb) s.property.1
  have hd' (s : unitInterval) : 0 < (1-(s : ℝ))*d+(s : ℝ) := by
    by_cases hs : (s : ℝ) = 1
    · simp [hs]
    · have hl : 0 < 1-(s : ℝ) := sub_pos.mpr (lt_of_le_of_ne s.property.2 hs)
      exact add_pos_of_pos_of_nonneg (mul_pos hl hd) s.property.1
  have hn : ∀ x, H x ≠ 0 := fun x => neg_ne_zero.mpr
    (mul_ne_zero (spectralEllipse_ne_zero _ _ (hb' x.1) x.2)
      (spectralEllipse_ne_zero _ _ (hd' x.1) x.2))
  have hl : ∀ s, H (s, 0) = H (s, 1) := by intro s; simp [H, spectralEllipse]
  obtain ⟨θ, hc, hθ⟩ := continuous_angle_lift_of_nonvanishing
    (fun t => H (0, t)) (by fun_prop) (fun t => hn _)
  let ψ : unitInterval → ℝ := fun t => Real.pi+2*(2*Real.pi*(t : ℝ))
  have hψ (t : unitInterval) : H (1, t) = (‖H (1, t)‖ : ℂ)*Complex.exp ((ψ t : ℂ)*I) := by
    have he : spectralEllipse 0 1 t = Complex.exp ((2*Real.pi*(t : ℝ) : ℂ)*I) := by
      simp [spectralEllipse, Complex.exp_mul_I]
    have hh : H (1, t) = -(Complex.exp ((2*Real.pi*(t : ℝ) : ℂ)*I) *
        Complex.exp ((2*Real.pi*(t : ℝ) : ℂ)*I)) := by simp [H, he]
    rw [hh]
    have hnorm : ‖-(Complex.exp ((2*Real.pi*(t : ℝ) : ℂ)*I) *
        Complex.exp ((2*Real.pi*(t : ℝ) : ℂ)*I))‖ = 1 := by
      simp [Complex.norm_exp]
    rw [hnorm, Complex.ofReal_one, one_mul]
    have ha : (ψ t : ℂ)*I = (Real.pi : ℂ)*I +
        ((2*Real.pi*(t : ℝ) : ℂ)*I + (2*Real.pi*(t : ℝ) : ℂ)*I) := by
      dsimp [ψ]; push_cast; ring
    rw [ha, Complex.exp_add, Complex.exp_add]
    simp [Complex.exp_ofReal_mul_I]
  have hw := winding_eq_of_homotopy H hH hn hl θ ψ hc (by dsimp [ψ]; fun_prop) hθ hψ
  refine ⟨θ, hc, by simpa [H] using hθ, ?_⟩
  rw [hw]
  dsimp [ψ]
  simp


/-- Complex-linear coefficient of a real two by two matrix. -/
def planarLinear (P : Matrix (Fin 2) (Fin 2) ℝ) : ℂ :=
  ((P 0 0+P 1 1)/2 : ℝ) + (((P 1 0-P 0 1)/2 : ℝ) : ℂ)*I

/-- Antilinear coefficient of a real two by two matrix. -/
def planarAntilinear (P : Matrix (Fin 2) (Fin 2) ℝ) : ℂ :=
  ((P 0 0-P 1 1)/2 : ℝ) + (((P 1 0+P 0 1)/2 : ℝ) : ℂ)*I

/-- Real planar action in complex coordinates. -/
def planarAction (P : Matrix (Fin 2) (Fin 2) ℝ) (z : ℂ) : ℂ :=
  ((P 0 0*z.re+P 0 1*z.im : ℝ) : ℂ) +
    ((P 1 0*z.re+P 1 1*z.im : ℝ) : ℂ)*I

/-- The real-linear/antilinear decomposition is exact for every real matrix. -/
theorem planarAction_decomposition (P : Matrix (Fin 2) (Fin 2) ℝ) (z : ℂ) :
    planarAction P z = planarLinear P*z+planarAntilinear P*star z := by
  apply Complex.ext <;> simp [planarAction, planarLinear, planarAntilinear] <;> ring

/-- The determinant is the difference of the squared complex norms. -/
theorem planar_det (P : Matrix (Fin 2) (Fin 2) ℝ) :
    P.det = ‖planarLinear P‖^2-‖planarAntilinear P‖^2 := by
  simp only [← Complex.normSq_eq_norm_sq]
  simp [planarLinear, planarAntilinear, Complex.normSq_apply, Matrix.det_fin_two]
  ring

/-- Positive determinant gives the strict inequality used in the leading homotopy. -/
theorem planar_norm_lt (P : Matrix (Fin 2) (Fin 2) ℝ) (hP : 0 < P.det) :
    ‖planarAntilinear P‖ < ‖planarLinear P‖ := by
  rw [planar_det] at hP
  nlinarith [norm_nonneg (planarLinear P), norm_nonneg (planarAntilinear P)]

/-- Removing the antilinear term never creates a zero when the determinant is positive. -/
theorem planar_deformation_ne_zero (P : Matrix (Fin 2) (Fin 2) ℝ)
    (hP : 0 < P.det) (s : unitInterval) (z : ℂ) (hz : z ≠ 0) :
    planarLinear P*z+(1-(s : ℝ) : ℂ)*planarAntilinear P*star z ≠ 0 := by
  intro h
  have hn := congrArg norm (eq_neg_of_add_eq_zero_left h)
  have he : ‖(1 : ℂ)-(s : ℝ)‖ = 1-(s : ℝ) := by
    rw [← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr s.property.2)]
  simp only [norm_mul, norm_neg, norm_star, he] at hn
  have hlt := planar_norm_lt P hP
  have hpos := norm_pos_iff.mpr hz
  have hb : (1-(s : ℝ))*‖planarAntilinear P‖ ≤ ‖planarAntilinear P‖ :=
    mul_le_of_le_one_left (norm_nonneg _) (by linarith [s.property.1])
  nlinarith

/-- Multiplication by a fixed nonzero complex number only shifts an angle lift. -/
theorem angle_lift_mul_const (γ : unitInterval → ℂ) (θ : unitInterval → ℝ)
    (hθ : ∀ t, γ t = (‖γ t‖ : ℂ)*Complex.exp ((θ t : ℂ)*I)) (k : ℂ) :
    ∀ t, k*γ t = (‖k*γ t‖ : ℂ)*Complex.exp (((k.arg+θ t : ℝ) : ℂ)*I) := by
  intro t
  rw [norm_mul, Complex.ofReal_mul, Complex.ofReal_add, add_mul, Complex.exp_add]
  calc
    k*γ t = ((‖k‖ : ℂ)*Complex.exp ((k.arg : ℂ)*I))*
        ((‖γ t‖ : ℂ)*Complex.exp ((θ t : ℂ)*I)) := by
      rw [Complex.norm_mul_exp_arg_mul_I, ← hθ t]
    _ = _ := by ring

/-- The leading quadratic loop retains winding two under any positive determinant map. -/
theorem winding_leading_complex (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (P : Matrix (Fin 2) (Fin 2) ℝ) (hP : 0 < P.det) :
    ∃ θ : unitInterval → ℝ, Continuous θ ∧
      (∀ t, -(spectralEllipse c d t*planarAction P (spectralEllipse a b t)) =
        (‖-(spectralEllipse c d t*planarAction P (spectralEllipse a b t))‖ : ℂ)*
          Complex.exp ((θ t : ℂ)*I)) ∧
      (θ 1-θ 0)/(2*Real.pi) = 2 := by
  let H : unitInterval × unitInterval → ℂ := fun x =>
    -(spectralEllipse c d x.2*(planarLinear P*spectralEllipse a b x.2+
      (1-(x.1 : ℝ) : ℂ)*planarAntilinear P*star (spectralEllipse a b x.2)))
  have hc : Continuous H := by dsimp [H, spectralEllipse]; fun_prop
  have hn : ∀ x, H x ≠ 0 := fun x => neg_ne_zero.mpr (mul_ne_zero
    (spectralEllipse_ne_zero c d hd x.2)
    (planar_deformation_ne_zero P hP x.1 _ (spectralEllipse_ne_zero a b hb x.2)))
  have hl : ∀ s, H (s, 0) = H (s, 1) := by intro s; simp [H, spectralEllipse]
  obtain ⟨θ, hθc, hθ⟩ := continuous_angle_lift_of_nonvanishing
    (fun t => H (0, t)) (by fun_prop) (fun t => hn _)
  obtain ⟨ψ, hψc, hψ, hw⟩ := winding_quadratic_complex a b c d hb hd
  have hm := angle_lift_mul_const _ ψ hψ (planarLinear P)
  have he (t : unitInterval) : H (1, t) = planarLinear P*
      -(spectralEllipse a b t*spectralEllipse c d t) := by dsimp [H]; simp; ring
  have hψ' : ∀ t, H (1, t) = (‖H (1, t)‖ : ℂ)*
      Complex.exp ((((planarLinear P).arg+ψ t : ℝ) : ℂ)*I) := by
    intro t; rw [he]; exact hm t
  have hi := winding_eq_of_homotopy H hc hn hl θ
    (fun t => (planarLinear P).arg+ψ t) hθc (by fun_prop) hθ hψ'
  refine ⟨θ, hθc, ?_, ?_⟩
  · intro t
    simpa [H, planarAction_decomposition] using hθ t
  · rw [hi]
    convert hw using 1; ring

def diagonal11 (A : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![A 0 0,A 0 1; A 1 0,A 1 1]
def diagonal22 (A : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![A 2 2,A 2 3; A 3 2,A 3 3]
private def complexVector (z w : ℂ) : Fin 4 → ℝ := ![z.re,z.im,w.re,w.im]

private theorem planarAction_mul (P Q : Matrix (Fin 2) (Fin 2) ℝ) (z : ℂ) :
    planarAction (P*Q) z = planarAction P (planarAction Q z) := by
  apply Complex.ext <;>
    simp [planarAction, Matrix.mul_apply, Fin.sum_univ_succ] <;> ring
private theorem planarAction_one (z : ℂ) : planarAction 1 z = z := by
  apply Complex.ext <;> simp [planarAction]
private theorem planarAction_neg (P : Matrix (Fin 2) (Fin 2) ℝ) (z : ℂ) :
    planarAction P (-z) = -planarAction P z := by
  apply Complex.ext <;> simp [planarAction] <;> ring
private theorem planarAction_real (P : Matrix (Fin 2) (Fin 2) ℝ) (t : ℝ) :
    planarAction P (t : ℂ) = (t : ℂ)*planarAction P 1 := by
  apply Complex.ext <;> simp [planarAction] <;> ring

private theorem spectralPencil_action (a b c d r s t : ℝ)
    (A : Matrix (Fin 4) (Fin 4) ℝ) (z w : ℂ) :
    (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a b c d+t • A) *ᵥ
      complexVector z w = complexVector
        (((r : ℂ)+(s : ℂ)*((a : ℂ)+(b : ℂ)*I))*z+
          (t : ℂ)*(planarAction (diagonal11 A) z+planarAction (cross12 A) w))
        (((r : ℂ)+(s : ℂ)*((c : ℂ)+(d : ℂ)*I))*w+
          (t : ℂ)*(planarAction (cross21 A) z+planarAction (diagonal22 A) w)) := by
  ext i
  fin_cases i <;> simp [complexVector, spectralBlocks, diagonal11, diagonal22,
    cross12, cross21, planarAction, Matrix.mulVec, dotProduct, Fin.sum_univ_succ,
    Matrix.one_apply] <;> ring

/-- The scaled Schur elimination map. At scale zero this is its homogeneous part. -/
def orientationSchur (a b c d : ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ)
    (ε r s : ℝ) : ℂ :=
  let v := planarAction (cross12 A)⁻¹
    ((r : ℂ)+(s : ℂ)*((a : ℂ)+(b : ℂ)*I)+(ε : ℂ)*planarAction (diagonal11 A) 1)
  (ε : ℂ)^2*planarAction (cross21 A) 1-
    (((r : ℂ)+(s : ℂ)*((c : ℂ)+(d : ℂ)*I))*v+
      (ε : ℂ)*planarAction (diagonal22 A) v)

/-- Division excludes zeros of the Schur map at every nonzero scale. -/
theorem division_orientationSchur_ne_zero (a b c d : ℝ)
    (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a b c d+t • A).det ≠ 0)
    (ε r s : ℝ) (hε : ε ≠ 0) : orientationSchur a b c d A ε r s ≠ 0 := by
  have hB := (division_crossBlocks_det_ne_zero a b c d A hdiv).1
  let v := planarAction (cross12 A)⁻¹
    ((r : ℂ)+(s : ℂ)*((a : ℂ)+(b : ℂ)*I)+(ε : ℂ)*planarAction (diagonal11 A) 1)
  have hv : planarAction (cross12 A) v =
      (r : ℂ)+(s : ℂ)*((a : ℂ)+(b : ℂ)*I)+(ε : ℂ)*planarAction (diagonal11 A) 1 := by
    dsimp [v]
    rw [← planarAction_mul, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hB),
      planarAction_one]
  intro hz
  have hz' : (ε : ℂ)^2*planarAction (cross21 A) 1-
      (((r : ℂ)+(s : ℂ)*((c : ℂ)+(d : ℂ)*I))*v+
        (ε : ℂ)*planarAction (diagonal22 A) v) = 0 := by simpa only [orientationSchur, v] using hz
  have hk : (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a b c d+ε • A) *ᵥ
      complexVector (ε : ℂ) (-v) = 0 := by
    rw [spectralPencil_action, planarAction_neg, planarAction_neg,
      planarAction_real, planarAction_real, hv]
    have h00 : complexVector 0 0 = 0 := by ext i; fin_cases i <;> simp [complexVector]
    rw [← h00]
    congr 1
    · ring
    · linear_combination hz'
  have hu := Matrix.mulVec_injective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det _).mpr
      (isUnit_iff_ne_zero.mpr (hdiv r s ε (Or.inr (Or.inr hε)))))
  have he : complexVector (ε : ℂ) (-v) = 0 := hu (by simpa using hk)
  have he₀ := congrFun he 0
  exact hε (by simpa [complexVector] using he₀)

/-- The upper cross block reverses orientation in positive frequency coordinates. -/
theorem division_cross12_det_neg (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a b c d+t • A).det ≠ 0) :
    (cross12 A).det < 0 := by
  have hB := (division_crossBlocks_det_ne_zero a b c d A hdiv).1
  by_contra hnB
  have hpos : 0 < (cross12 A).det := lt_of_le_of_ne (le_of_not_gt hnB) (Ne.symm hB)
  have hP : 0 < ((cross12 A)⁻¹).det := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv]; exact inv_pos.mpr hpos
  let H : unitInterval × unitInterval → ℂ := fun x =>
    orientationSchur a b c d A (x.1 : ℝ)
      (Real.cos (2*Real.pi*(x.2 : ℝ))) (Real.sin (2*Real.pi*(x.2 : ℝ)))
  have hc : Continuous H := by dsimp [H, orientationSchur, planarAction]; fun_prop
  have hzero (t : unitInterval) : H (0, t) =
      -(spectralEllipse c d t*planarAction (cross12 A)⁻¹ (spectralEllipse a b t)) := by
    simp [H, orientationSchur, spectralEllipse]
  have hne : ∀ x, H x ≠ 0 := by
    intro x
    by_cases he : (x.1 : ℝ) = 0
    · have he' : x.1 = 0 := Subtype.ext he
      change H (x.1, x.2) ≠ 0
      rw [he', hzero]
      apply neg_ne_zero.mpr
      apply mul_ne_zero (spectralEllipse_ne_zero c d hd x.2)
      have hv := planar_deformation_ne_zero (cross12 A)⁻¹ hP 0
        (spectralEllipse a b x.2) (spectralEllipse_ne_zero a b hb x.2)
      simpa [planarAction_decomposition] using hv
    · exact division_orientationSchur_ne_zero a b c d A hdiv _ _ _ he
  have hl : ∀ s, H (s, 0) = H (s, 1) := by intro s; simp [H]
  obtain ⟨θ, hθc, hθ, hw⟩ := winding_leading_complex a b c d hb hd (cross12 A)⁻¹ hP
  let F : ℂ → ℂ := fun z => orientationSchur a b c d A 1 z.re z.im
  have hFc : Continuous F := by dsimp [F, orientationSchur, planarAction]; fun_prop
  have hFn : ∀ z, F z ≠ 0 := fun z => division_orientationSchur_ne_zero
    a b c d A hdiv 1 z.re z.im one_ne_zero
  obtain ⟨φ, hφc, hφ⟩ := continuous_angle_lift F hFc hFn 0
  let e : unitInterval → ℂ := fun t => Complex.exp (((2*Real.pi*(t : ℝ) : ℝ) : ℂ)*I)
  let ψ : unitInterval → ℝ := fun t => φ (e t)
  have he (t : unitInterval) : H (1, t) = F (e t) := by
    dsimp only [H, F, e]
    rw [Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
    rfl
  have hψ : ∀ t, H (1, t) = (‖H (1, t)‖ : ℂ)*Complex.exp ((ψ t : ℂ)*I) := by
    intro t; rw [he]; exact hφ (e t)
  have hi := winding_eq_of_homotopy H hc hne hl θ ψ hθc
    (by dsimp [ψ, e]; fun_prop) (by intro t; rw [hzero]; exact hθ t) hψ
  have hz : ψ 1-ψ 0 = 0 := by simp [ψ, e]
  rw [hw, hz, zero_div] at hi
  norm_num at hi

private def orientationBlockSwap : Fin 4 ≃ Fin 4 where
  toFun := ![2,3,0,1]
  invFun := ![2,3,0,1]
  left_inv i := by fin_cases i <;> rfl
  right_inv i := by fin_cases i <;> rfl

/-- R26 Theorem 1: both cross blocks reverse orientation in positive frequencies. -/
theorem division_crossBlocks_det_neg (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a b c d+t • A).det ≠ 0) :
    (cross12 A).det < 0 ∧ (cross21 A).det < 0 := by
  refine ⟨division_cross12_det_neg a b c d hb hd A hdiv, ?_⟩
  let A' := A.submatrix orientationBlockSwap orientationBlockSwap
  have hdiv' : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks c d a b+t • A').det ≠ 0 := by
    intro r s t h
    have he : r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks c d a b+t • A' =
        (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a b c d+t • A).submatrix
          orientationBlockSwap orientationBlockSwap := by
      ext i j
      fin_cases i <;> fin_cases j <;> rfl
    rw [he, Matrix.det_submatrix_equiv_self]
    exact hdiv r s t h
  have he : cross12 A' = cross21 A := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  simpa only [he] using division_cross12_det_neg c d a b hd hb A' hdiv'

/-- Reflect the two imaginary coordinate axes independently. -/
def orientationReflection (e f : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![1,e,1,f]

/-- Block diagonal reflection conjugation. -/
def orientationConjugate (e f : ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ := orientationReflection e f*A*orientationReflection e f

private theorem orientationConjugate_det (e f : ℝ) (he : e^2 = 1) (hf : f^2 = 1)
    (A : Matrix (Fin 4) (Fin 4) ℝ) : (orientationConjugate e f A).det = A.det := by
  have hK : (orientationReflection e f).det = e*f := by
    simp [orientationReflection, Matrix.det_diagonal, Fin.prod_univ_succ]
  simp only [orientationConjugate, Matrix.det_mul, hK]
  calc
    e*f*A.det*(e*f) = e^2*f^2*A.det := by ring
    _ = A.det := by rw [he, hf]; ring

private theorem orientationConjugate_cross (e f : ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ) :
    (cross12 (orientationConjugate e f A)).det = e*f*(cross12 A).det ∧
    (cross21 (orientationConjugate e f A)).det = e*f*(cross21 A).det := by
  constructor <;>
    simp [cross12, cross21, orientationConjugate, orientationReflection,
      Matrix.mul_apply, Matrix.det_fin_two, Matrix.diagonal_apply] <;> ring

/-- R26 (3): the orientation statement for arbitrary nonzero signed frequencies. -/
theorem division_crossBlocks_signed_det_neg (a b c d : ℝ) (hb : b ≠ 0) (hd : d ≠ 0)
    (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a b c d+t • A).det ≠ 0) :
    b*d*(cross12 A).det < 0 ∧ b*d*(cross21 A).det < 0 := by
  let e : ℝ := if 0 < b then 1 else -1
  let f : ℝ := if 0 < d then 1 else -1
  have he : e^2 = 1 := by dsimp [e]; split_ifs <;> norm_num
  have hf : f^2 = 1 := by dsimp [f]; split_ifs <;> norm_num
  have heb : 0 < e*b := by
    dsimp [e]; split_ifs with h
    · simpa using h
    · have hneg : b < 0 := lt_of_le_of_ne (le_of_not_gt h) hb
      simpa using neg_pos.mpr hneg
  have hfd : 0 < f*d := by
    dsimp [f]; split_ifs with h
    · simpa using h
    · have hneg : d < 0 := lt_of_le_of_ne (le_of_not_gt h) hd
      simpa using neg_pos.mpr hneg
  have hdiv' : ∀ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) →
      (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a (e*b) c (f*d)+
        t • orientationConjugate e f A).det ≠ 0 := by
    intro r s t h
    have hmat : r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+s • spectralBlocks a (e*b) c (f*d)+
        t • orientationConjugate e f A =
        orientationConjugate e f (r • (1 : Matrix (Fin 4) (Fin 4) ℝ)+
          s • spectralBlocks a b c d+t • A) := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [orientationConjugate, orientationReflection, spectralBlocks,
          Matrix.mul_apply, Matrix.one_apply, Matrix.diagonal_apply] <;>
        ring_nf <;> simp [he, hf]
    rw [hmat, orientationConjugate_det e f he hf]
    exact hdiv r s t h
  obtain ⟨hB, hD⟩ := division_crossBlocks_det_neg a (e*b) c (f*d) heb hfd
    (orientationConjugate e f A) hdiv'
  rw [(orientationConjugate_cross e f A).1] at hB
  rw [(orientationConjugate_cross e f A).2] at hD
  have hsign (x : ℝ) : b*d*x = (e*b)*(f*d)*(e*f*x) := by
    symm
    calc
      (e*b)*(f*d)*(e*f*x) = e^2*f^2*(b*d*x) := by ring
      _ = b*d*x := by rw [he, hf]; ring
  constructor
  · rw [hsign]; exact mul_neg_of_pos_of_neg (mul_pos heb hfd) hB
  · rw [hsign]; exact mul_neg_of_pos_of_neg (mul_pos heb hfd) hD

/-- The resultant of the two real quadratic spectral factors. -/
def spectralDiscriminant (a b c d : ℝ) : ℝ :=
  ((a-c)^2+(b-d)^2)*((a-c)^2+(b+d)^2)

/-- The complex value `q₁(λ₂)` has squared norm equal to the resultant. -/
theorem spectralDiscriminant_eq (a b c d : ℝ) :
    ((c-a)^2-d^2+b^2)^2 + (2*(c-a)*d)^2 = spectralDiscriminant a b c d := by
  unfold spectralDiscriminant
  ring

/-- Distinct upper half-plane eigenvalues give a strictly positive resultant. -/
theorem spectralDiscriminant_pos (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) : 0 < spectralDiscriminant a b c d := by
  unfold spectralDiscriminant
  apply mul_pos
  · rcases hne with h | h
    · nlinarith [sq_pos_of_ne_zero (sub_ne_zero.mpr h), sq_nonneg (b-d)]
    · nlinarith [sq_pos_of_ne_zero (sub_ne_zero.mpr h), sq_nonneg (a-c)]
  · nlinarith [sq_nonneg (a-c), sq_pos_of_pos (show 0 < b+d by linarith)]

/-- The real matrix of `(c₀,d₀) ↦ q₁(λ₂)(c₀+d₀ λ₂)`. -/
def interpolationEvaluation (c d x y : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![x,c*x-d*y; y,d*x+c*y]

/-- The evaluation map has positive determinant for an upper half-plane node. -/
theorem interpolationEvaluation_det (c d x y : ℝ) :
    (interpolationEvaluation c d x y).det = d*(x^2+y^2) := by
  simp [interpolationEvaluation, Matrix.det_fin_two]
  ring

/-- R26 §2: the map from the second interpolation value to `(p₂,p₃)`. -/
def interpolationL2 (a c d x y : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![1,-2*a; 0,1] * (interpolationEvaluation c d x y)⁻¹

/-- Exact determinant of `L₂`, without any spectral normalization assumption. -/
theorem interpolationL2_det (a c d x y : ℝ) :
    (interpolationL2 a c d x y).det = (d*(x^2+y^2))⁻¹ := by
  rw [interpolationL2, Matrix.det_mul, Matrix.det_nonsing_inv,
    interpolationEvaluation_det]
  norm_num [Matrix.det_fin_two]

/-- The coefficient interpolation map preserves orientation. -/
theorem interpolationL2_orientation (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (hne : a ≠ c ∨ b ≠ d) :
    0 < (interpolationL2 a c d ((c-a)^2-d^2+b^2) (2*(c-a)*d)).det := by
  rw [interpolationL2_det, spectralDiscriminant_eq]
  exact inv_pos.mpr (mul_pos hd (spectralDiscriminant_pos a b c d hb hd hne))

/-- R26 (9), with the actual Krylov matrix used throughout the division modules. -/
theorem spectral_realKrylov_det (a b c d : ℝ) (w : Fin 4 → ℝ) :
    (realKrylov (spectralBlocks a b c d) w).det =
      b*d*((w 0)^2+(w 1)^2)*((w 2)^2+(w 3)^2)*spectralDiscriminant a b c d := by
  have he : realKrylov (spectralBlocks a b c d) w =
      (!![w 0, a*w 0-b*w 1, (a^2-b^2)*w 0-2*a*b*w 1,
          (a^3-3*a*b^2)*w 0-(3*a^2*b-b^3)*w 1;
          w 1, b*w 0+a*w 1, 2*a*b*w 0+(a^2-b^2)*w 1,
          (3*a^2*b-b^3)*w 0+(a^3-3*a*b^2)*w 1;
          w 2, c*w 2-d*w 3, (c^2-d^2)*w 2-2*c*d*w 3,
          (c^3-3*c*d^2)*w 2-(3*c^2*d-d^3)*w 3;
          w 3, d*w 2+c*w 3, 2*c*d*w 2+(c^2-d^2)*w 3,
          (3*c^2*d-d^3)*w 2+(c^3-3*c*d^2)*w 3] : Matrix (Fin 4) (Fin 4) ℝ) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [realKrylov, spectralBlocks, pow_succ, Matrix.one_apply, Matrix.mul_apply,
        Matrix.mulVec, dotProduct, Fin.sum_univ_succ] <;> ring
  rw [he, Matrix.det_succ_row_zero]
  simp [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
  unfold spectralDiscriminant
  ring

/-- The companion matrix of a monic real quartic. -/
def orientationCompanion (c₀ c₁ c₂ c₃ : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,-c₀; 1,0,0,-c₁; 0,1,0,-c₂; 0,0,1,-c₃]

/-- Evaluation of the characteristic quartic. -/
def orientationChi (c₀ c₁ c₂ c₃ t : ℝ) : ℝ :=
  t^4+c₃*t^3+c₂*t^2+c₁*t+c₀

/-- The Krylov basis along the real projective line through `e₀` and `Me₀`. -/
def companionLineBasis (c₀ c₁ c₂ c₃ t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-t,0,0,-c₀; 1,-t,0,-c₁; 0,1,-t,-c₂; 0,0,1,-c₃-t]

/-- This is the basis for `w_t = (M-tI)e₀`, rather than an auxiliary matrix. -/
theorem companionLineBasis_eq (c₀ c₁ c₂ c₃ t : ℝ) :
    realKrylov (orientationCompanion c₀ c₁ c₂ c₃) ![-t,1,0,0] =
      companionLineBasis c₀ c₁ c₂ c₃ t := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [realKrylov, orientationCompanion, companionLineBasis,
      pow_succ, Matrix.one_apply, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]; ring

/-- Invertibility along the line is exactly nonvanishing of the quartic. -/
theorem companionLineBasis_det (c₀ c₁ c₂ c₃ t : ℝ) :
    (companionLineBasis c₀ c₁ c₂ c₃ t).det = orientationChi c₀ c₁ c₂ c₃ t := by
  rw [Matrix.det_succ_row_zero]
  simp [companionLineBasis, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove, orientationChi]
  ring

/-- R26 (8). Both entries are coordinates computed by the inverse Krylov matrix.
The other two columns of `Ã` are unrestricted and do not enter the formulas. -/
theorem companion_projective_line_identity (c₀ c₁ c₂ c₃ t : ℝ)
    (q : Fin 4 → ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hA₀ : A *ᵥ ![1,0,0,0] = ![0,0,1,0])
    (hA₁ : A *ᵥ ![0,1,0,0] = q)
    (hχ : orientationChi c₀ c₁ c₂ c₃ t ≠ 0) :
    let p := (realKrylov (orientationCompanion c₀ c₁ c₂ c₃) ![-t,1,0,0])⁻¹ *ᵥ
      (A *ᵥ ![-t,1,0,0])
    p 3 = (t^3-(q 0+q 1*t+q 2*t^2+q 3*t^3))/orientationChi c₀ c₁ c₂ c₃ t ∧
    p 2 = q 3+(t+c₃)*p 3 := by
  let f := (t^3-(q 0+q 1*t+q 2*t^2+q 3*t^3))/orientationChi c₀ c₁ c₂ c₃ t
  let p₂ := q 3+(t+c₃)*f
  let p₁ := q 2-t+t*p₂+c₂*f
  let p₀ := q 1+t*p₁+c₁*f
  have hv : A *ᵥ ![-t,1,0,0] = ![q 0,q 1,q 2-t,q 3] := by
    have hw : (![-t,1,0,0] : Fin 4 → ℝ) =
        (-t) • ![1,0,0,0] + ![0,1,0,0] := by ext i; fin_cases i <;> simp
    rw [hw, Matrix.mulVec_add, Matrix.mulVec_smul, hA₀, hA₁]
    ext i; fin_cases i <;> simp [sub_eq_add_neg, add_comm]
  have hs : companionLineBasis c₀ c₁ c₂ c₃ t *ᵥ ![p₀,p₁,p₂,f] =
      ![q 0,q 1,q 2-t,q 3] := by
    ext i
    fin_cases i <;>
      simp [companionLineBasis, Matrix.mulVec, dotProduct, Fin.sum_univ_succ,
        p₀, p₁, p₂, f]; field_simp; ring_nf
    all_goals simp_all [orientationChi]; ring
  dsimp only
  rw [companionLineBasis_eq, hv, ← hs, Matrix.mulVec_mulVec,
    Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr (by
      rwa [companionLineBasis_det])), Matrix.one_mulVec]
  exact ⟨rfl, rfl⟩

end Maxrank444.Real.Div443
