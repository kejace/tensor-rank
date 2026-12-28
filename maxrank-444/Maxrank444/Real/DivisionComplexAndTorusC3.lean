module

public import Maxrank444.Real.DivisionBetaNegativitySealed
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-!
R27: the common-complex-structure obstruction, the simple spectral centralizer,
and nonvanishing of the actual incidence cubic at the zero-second-moment point.
The change-of-volume factor is the determinant of the actual Krylov matrix.

R28 infrastructure: the explicit smooth radial loop on the diagonal torus, and
an incidence-witness theorem assuming a moment-zero lift with nonzero winding.
The general positive-det-H theorem is not established in this module: the
oriented singular-value reduction and the four-sheeted moment-map lift remain
obligations. In particular the loop hypothesis of the final bridge is explicit.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex
open scoped ContDiff

/-- The skew commutator inherits the common complex structure. -/
public theorem common_complex_structure_skew_intertwines (Ω A C : Mat)
    (hΩC : Ω * C = C.transpose * Ω) (hAC : A * C = C * A) :
    skewForm Ω A * C = C.transpose * skewForm Ω A := by
  have ht := congrArg Matrix.transpose hAC
  simp only [Matrix.transpose_mul] at ht
  dsimp [skewForm]
  calc
    _ = Ω * (A * C) - A.transpose * (Ω * C) := by noncomm_ring
    _ = Ω * (C * A) - A.transpose * (C.transpose * Ω) := by rw [hAC, hΩC]
    _ = (Ω * C) * A - (A.transpose * C.transpose) * Ω := by noncomm_ring
    _ = _ := by rw [hΩC, ← ht]; noncomm_ring

private theorem plucker_of_pfaffian_zero (S : Mat) (hS : S.transpose = -S)
    (hp : pfaffian4 S = 0) (i j k l : Fin 4) :
    S i j * S k l - S i k * S j l + S i l * S j k = 0 := by
  have h (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [h i i]
  change S 0 1 * S 2 3 - S 0 2 * S 1 3 + S 0 3 * S 1 2 = 0 at hp
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp [hd, h 0 1, h 0 2, h 0 3, h 1 2, h 1 3, h 2 3] <;>
    first | linear_combination hp | linear_combination -hp | ring

/-- A real alternating form in dimension four which is self-adjoint for a
complex structure cannot have rank two. The proof contracts the Plücker
identity twice; it needs no choice of complex coordinates. -/
public theorem complex_structure_alternating_pfaffian_zero (S C : Mat)
    (hS : S.transpose = -S) (hC : C ^ 2 = -1)
    (hSC : S * C = C.transpose * S) (hp : pfaffian4 S = 0) : S = 0 := by
  have hT : (S * C).transpose = -(S * C) := by
    rw [Matrix.transpose_mul, hS, Matrix.mul_neg, ← hSC]
  have ht (i j : Fin 4) : (S*C) j i = -(S*C) i j :=
    congrFun (congrFun hT i) j
  have hd (i : Fin 4) : (S*C) i i = 0 := by linarith [ht i i]
  have hrow (i j k : Fin 4) :
      S i j * (S*C) i k = (S*C) i j * S i k := by
    have hh : S i j * (S*C) k i - S i k * (S*C) j i +
        S j k * (S*C) i i = 0 := by
      simp only [Matrix.mul_apply, Fin.sum_univ_four]
      linear_combination
        C 0 i * plucker_of_pfaffian_zero S hS hp i j k 0 +
        C 1 i * plucker_of_pfaffian_zero S hS hp i j k 1 +
        C 2 i * plucker_of_pfaffian_zero S hS hp i j k 2 +
        C 3 i * plucker_of_pfaffian_zero S hS hp i j k 3
    rw [ht i k, ht i j, hd] at hh
    nlinarith
  simp only [Matrix.mul_apply, Fin.sum_univ_four] at hrow
  ext i j
  have hh : S i j * ((S*C)*C) i j = (S*C) i j ^ 2 := by
    simp only [Matrix.mul_apply, Fin.sum_univ_four]
    linear_combination C 0 j * hrow i j 0 + C 1 j * hrow i j 1 +
      C 2 j * hrow i j 2 + C 3 j * hrow i j 3
  have he : (S*C)*C = -S := by
    rw [Matrix.mul_assoc, ← pow_two, hC, Matrix.mul_neg, Matrix.mul_one]
  rw [he] at hh
  change S i j = 0
  simp only [Matrix.neg_apply] at hh
  nlinarith [sq_nonneg ((S*C) i j), sq_nonneg (S i j)]

/-- R27 §3.2: the common-complex-structure obstruction. -/
public theorem common_complex_structure_pfaffian_zero_imp_skew_zero (Ω A C : Mat)
    (hC : C ^ 2 = -1) (hΩ : Ω.transpose = Ω)
    (hΩC : Ω * C = C.transpose * Ω) (hAC : A * C = C * A)
    (hp : pfaffian4 (skewForm Ω A) = 0) : skewForm Ω A = 0 := by
  exact complex_structure_alternating_pfaffian_zero _ C
    (skewForm_transpose Ω A hΩ) hC
    (common_complex_structure_skew_intertwines Ω A C hΩC hAC) hp

/-- At a cyclic slice every commuting operator preserves every symmetrizer. -/
public theorem cyclic_commutant_preserves_symmetrizer (M C Ω : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hCM : C*M = M*C)
    (hM : Ω*M = M.transpose*Ω) : Ω*C = C.transpose*Ω := by
  rw [krylovOperator_unique M C w (C *ᵥ w) hc hCM rfl]
  exact krylovOperator_selfAdjoint M Ω w (C *ᵥ w) hM

/-- Simple positive-frequency spectral blocks have a cyclic vector. -/
public theorem spectral_commutant_preserves_symmetrizer (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (C Ω : Mat)
    (hCM : C*spectralBlocks a b c d = spectralBlocks a b c d*C)
    (hM : Ω*spectralBlocks a b c d = (spectralBlocks a b c d).transpose*Ω) :
    Ω*C = C.transpose*Ω := by
  exact cyclic_commutant_preserves_symmetrizer _ C Ω (divisionVector 1 1)
    (divisionVector_cyclic a b c d hb hd hne 1 1 one_ne_zero one_ne_zero) hCM hM

/-- The real centralizer of a simple positive-frequency slice consists of
complex scalar operators on the two spectral planes. -/
public theorem spectral_commutant_block_diagonal (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (C : Mat)
    (hCM : C*spectralBlocks a b c d = spectralBlocks a b c d*C) :
    ∃ α β γ δ : ℝ, C = spectralBlocks α β γ δ := by
  let w := divisionVector 1 1
  have hc := divisionVector_cyclic a b c d hb hd hne 1 1 one_ne_zero one_ne_zero
  let p := (realKrylov (spectralBlocks a b c d) w)⁻¹ *ᵥ (C *ᵥ w)
  rw [krylovOperator_unique _ C w (C *ᵥ w) hc hCM rfl]
  refine ⟨p 0+a*p 1+(a^2-b^2)*p 2+(a^3-3*a*b^2)*p 3,
    b*p 1+2*a*b*p 2+(3*a^2*b-b^3)*p 3,
    p 0+c*p 1+(c^2-d^2)*p 2+(c^3-3*c*d^2)*p 3,
    d*p 1+2*c*d*p 2+(3*c^2*d-d^3)*p 3, ?_⟩
  change (∑ j : Fin 4, p j • (spectralBlocks a b c d)^j.val) = _
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_four, spectralBlocks, pow_succ, Matrix.mul_apply,
      Matrix.one_apply] <;> ring

/-- The obstruction applies automatically at a simple spectral slice. -/
public theorem spectral_common_complex_structure_obstruction (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (C Ω A : Mat)
    (hC : C^2 = -1) (hCM : C*spectralBlocks a b c d = spectralBlocks a b c d*C)
    (hΩ : Ω.transpose = Ω)
    (hM : Ω*spectralBlocks a b c d = (spectralBlocks a b c d).transpose*Ω)
    (hAC : A*C = C*A) (hp : pfaffian4 (skewForm Ω A) = 0) :
    skewForm Ω A = 0 := by
  exact common_complex_structure_pfaffian_zero_imp_skew_zero Ω A C hC hΩ
    (spectral_commutant_preserves_symmetrizer a b c d hb hd hne C Ω hCM hM) hAC hp

/-- Four vanishing moments at a cyclic vector force the symmetrizer to vanish. -/
public theorem cyclic_symmetrizer_eq_zero_of_four_moments (M Ω : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hM : Ω*M = M.transpose*Ω)
    (hm : ∀ j : Fin 4, (Ω *ᵥ w) ⬝ᵥ ((M^j.val) *ᵥ w) = 0) : Ω = 0 := by
  have hz : (realKrylov M w).transpose *ᵥ (Ω *ᵥ w) = 0 := by
    ext j
    simpa [realKrylov, Matrix.mulVec, dotProduct, mul_comm] using hm j
  have hw : Ω *ᵥ w = 0 := Matrix.mulVec_injective_of_det_ne_zero
    (by simpa using hc : (realKrylov M w).transpose.det ≠ 0)
    (hz.trans (Matrix.mulVec_zero _).symm)
  have he : Ω * realKrylov M w = 0 := by
    ext i j
    change (Ω *ᵥ ((M^j.val) *ᵥ w)) i = 0
    rw [Matrix.mulVec_mulVec, SemiconjBy.pow_right hM j.val,
      ← Matrix.mulVec_mulVec, hw, Matrix.mulVec_zero]
    rfl
  have hh := congrArg (fun B => B * (realKrylov M w)⁻¹) he
  simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc)] using hh

/-- R27: the third moment cannot vanish at a nonzero mu2-zero symmetrizer. -/
public theorem mu3_ne_zero_of_mu2_zero (M Ω : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hM : Ω*M = M.transpose*Ω) (hΩ : Ω ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0)
    (h2 : (Ω *ᵥ w) ⬝ᵥ ((M^2) *ᵥ w) = 0) :
    (Ω *ᵥ w) ⬝ᵥ ((M^3) *ᵥ w) ≠ 0 := by
  intro h3
  apply hΩ
  apply cyclic_symmetrizer_eq_zero_of_four_moments M Ω w hc hM
  intro j
  fin_cases j
  · simpa using h0
  · simpa using h1
  · exact h2
  · exact h3

/-- Volume dual of an alternating matrix, in upper triangular row order. -/
def volumeDual (S : Mat) : Mat :=
  !![0,S 2 3,-S 1 3,S 1 2; -S 2 3,0,S 0 3,-S 0 2;
     S 1 3,-S 0 3,0,S 0 1; -S 1 2,S 0 2,-S 0 1,0]

/-- The canonical incidence vector used in the cubic U contraction. -/
def incidenceVector (Ω A : Mat) (w : Vec) : Vec :=
  volumeDual (skewForm Ω A) *ᵥ (Ω *ᵥ w)

/-- Volume duality automatically supplies the third null equation. -/
public theorem incidenceVector_null (Ω A : Mat) (w : Vec) :
    (Ω *ᵥ w) ⬝ᵥ incidenceVector Ω A w = 0 := by
  simp [incidenceVector, volumeDual, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

/-- R27 (6) before normalizing the third generator. -/
public theorem U_mu2_zero_companion (c₀ c₁ c₂ c₃ n : ℝ) (A : Mat) :
    uFactor (companionMatrix c₀ c₁ c₂ c₃)
      (hankelMatrix c₀ c₁ c₂ c₃ 0 n) e₀
      (incidenceVector (hankelMatrix c₀ c₁ c₂ c₃ 0 n) A e₀) =
      n^3 * (A 3 1 - A 2 0 + c₃*A 3 0) := by
  simp [uFactor, incidenceVector, volumeDual, skewForm, hankelMatrix,
    companionMatrix, e₀, Matrix.mul_apply, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  ring

/-- The zero-second-moment Hankel form is nonsingular precisely when n is nonzero. -/
public theorem mu2_zero_hankel_det (c₀ c₁ c₂ c₃ n : ℝ) :
    (hankelMatrix c₀ c₁ c₂ c₃ 0 n).det = n^4 := by
  rw [Matrix.det_succ_row_zero]
  simp [hankelMatrix, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

/-- Unnormalized companion form of the nonvanishing coefficient argument. -/
public theorem U_ne_zero_at_mu2_zero_companion (c₀ c₁ c₂ c₃ n : ℝ) (A : Mat)
    (hn : n ≠ 0) (h3 : A 3 0 = 0) (hβ : A 2 0 * A 3 1 < 0) :
    uFactor (companionMatrix c₀ c₁ c₂ c₃)
      (hankelMatrix c₀ c₁ c₂ c₃ 0 n) e₀
      (incidenceVector (hankelMatrix c₀ c₁ c₂ c₃ 0 n) A e₀) ≠ 0 := by
  rw [U_mu2_zero_companion, h3, mul_zero, add_zero]
  apply mul_ne_zero (pow_ne_zero _ hn)
  intro he
  have hh : A 3 1 = A 2 0 := sub_eq_zero.mp he
  rw [hh] at hβ
  nlinarith [sq_nonneg (A 2 0)]

set_option maxRecDepth 4000 in
set_option maxHeartbeats 8000000 in
/-- The dual contraction has exactly one factor of the change of volume. -/
public theorem volumeDual_congruence (K S : Mat) (h g : Vec)
    (hS : S.transpose = -S) :
    (K.transpose *ᵥ h) ⬝ᵥ
      (volumeDual (K.transpose*S*K) *ᵥ (K.transpose *ᵥ g)) =
      K.det * (h ⬝ᵥ (volumeDual S *ᵥ g)) := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  rw [Matrix.det_succ_row_zero]
  simp [volumeDual, Matrix.mul_apply, Matrix.mulVec, Matrix.transpose_apply,
    dotProduct, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply,
    Fin.succAbove, hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3]
  ring

private theorem krylov_dual_coordinates (M : Mat) (w h : Vec) (j : Fin 4) :
    ((realKrylov M w).transpose *ᵥ h) j = h ⬝ᵥ ((M^j.val) *ᵥ w) := by
  simp [realKrylov, Matrix.mulVec, dotProduct, mul_comm]

private theorem krylov_dual_shift (M Ω : Mat) (w : Vec)
    (hM : Ω*M = M.transpose*Ω) (j : Fin 4) :
    ((realKrylov M w).transpose *ᵥ (Ω *ᵥ (M *ᵥ w))) j =
      (Ω *ᵥ w) ⬝ᵥ ((M^(j.val+1)) *ᵥ w) := by
  rw [Matrix.mulVec_mulVec w Ω M, hM, ← Matrix.mulVec_mulVec,
    Matrix.mulVec_mulVec, ← Matrix.transpose_mul]
  change (fun i => (M * realKrylov M w) i j) ⬝ᵥ (Ω *ᵥ w) = _
  have he : (fun i => (M * realKrylov M w) i j) = (M^(j.val+1)) *ᵥ w := by
    change M *ᵥ ((M^j.val) *ᵥ w) = _
    rw [Matrix.mulVec_mulVec, ← pow_succ']
  rw [he, dotProduct_comm]

private theorem dual_pair_coordinates (K : Mat) (h y : Vec) (hc : K.det ≠ 0) :
    h ⬝ᵥ y = (K.transpose *ᵥ h) ⬝ᵥ (K⁻¹ *ᵥ y) := by
  rw [← Matrix.vecMul_transpose, Matrix.transpose_transpose,
    ← Matrix.dotProduct_mulVec, Matrix.mulVec_mulVec,
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc), Matrix.one_mulVec]

/-- Exact volume-corrected R27 coefficient formula in the original coordinates. -/
public theorem U_mu2_zero_formula (M Ω A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hΩ : Ω.transpose = Ω)
    (hM : Ω*M = M.transpose*Ω)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0)
    (h2 : (Ω *ᵥ w) ⬝ᵥ ((M^2) *ᵥ w) = 0)
    (h3 : divisionCoefficients M A w 3 = 0) :
    (realKrylov M w).det * uFactor M Ω w (incidenceVector Ω A w) =
      ((Ω *ᵥ w) ⬝ᵥ ((M^3) *ᵥ w))^3 *
        (((realKrylov M w)⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3 -
          divisionCoefficients M A w 2) := by
  let K := realKrylov M w
  let h := Ω *ᵥ w
  let n := h ⬝ᵥ ((M^3) *ᵥ w)
  let g := Ω *ᵥ (M *ᵥ w)
  have hh : K.transpose *ᵥ h = ![0,0,0,n] := by
    ext j
    rw [krylov_dual_coordinates]
    fin_cases j
    · simpa [h] using h0
    · simpa [h] using h1
    · exact h2
    · rfl
  have hg : K.transpose *ᵥ g = ![0,0,n,(K.transpose *ᵥ g) 3] := by
    ext j
    fin_cases j
    · simpa [K, g, pow_one] using krylov_dual_shift M Ω w hM 0 |>.trans (by simpa using h1)
    · simpa [K, g] using (krylov_dual_shift M Ω w hM 1).trans h2
    · exact krylov_dual_shift M Ω w hM 2
    · rfl
  have hp : h ⬝ᵥ (A *ᵥ (M *ᵥ w)) =
      n * ((K⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3) := by
    rw [dual_pair_coordinates K h _ hc, hh]
    simp [dotProduct, Fin.sum_univ_four]
  have hq : g ⬝ᵥ (A *ᵥ w) = n * divisionCoefficients M A w 2 := by
    rw [dual_pair_coordinates K g _ hc, hg]
    simp only [dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, zero_mul, zero_add]
    change n * divisionCoefficients M A w 2 + _ * divisionCoefficients M A w 3 = _
    rw [h3, mul_zero, add_zero]
  have hs : (K.transpose * skewForm Ω A * K) 0 1 =
      n * (((K⁻¹ *ᵥ (A *ᵥ (M *ᵥ w))) 3) - divisionCoefficients M A w 2) := by
    have he : (K.transpose * skewForm Ω A * K) 0 1 =
        h ⬝ᵥ (A *ᵥ (M *ᵥ w)) - g ⬝ᵥ (A *ᵥ w) := by
      have he0 : (K.transpose * skewForm Ω A) 0 = w ᵥ* skewForm Ω A := by
        ext j
        change ((M^0) *ᵥ w) ⬝ᵥ (fun i => skewForm Ω A i j) = _
        simp [Matrix.vecMul]
      change (K.transpose * skewForm Ω A) 0 ⬝ᵥ (fun i => K i 1) = _
      rw [he0, ← Matrix.dotProduct_mulVec]
      have he1 : (fun i => K i 1) = M *ᵥ w := by simp [K, realKrylov]
      rw [he1]
      rw [skewForm, Matrix.sub_mulVec, dotProduct_sub,
        ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
        Matrix.dotProduct_mulVec w Ω, ← Matrix.mulVec_transpose, hΩ,
        Matrix.dotProduct_transpose_mulVec]
    rw [he, hp, hq]
    ring
  have hv := volumeDual_congruence K (skewForm Ω A) g h (skewForm_transpose Ω A hΩ)
  rw [hh, hg] at hv
  have hu : uFactor M Ω w (incidenceVector Ω A w) =
      g ⬝ᵥ (volumeDual (skewForm Ω A) *ᵥ h) := by
    rw [uFactor, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
    change (M.transpose *ᵥ h) ⬝ᵥ _ = _
    congr 1
    dsimp [g, h]
    rw [Matrix.mulVec_mulVec, ← hM, ← Matrix.mulVec_mulVec]
  rw [hu]
  rw [← hv]
  have hd (S : Mat) (q n : ℝ) :
      (![0,0,n,q] : Vec) ⬝ᵥ (volumeDual S *ᵥ ![0,0,0,n]) = n^2*S 0 1 := by
    simp [volumeDual, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    ring
  rw [hd, hs]
  ring

/-- R27 (6): at a real cyclic f3 zero, the actual incidence cubic cannot
vanish at the nonzero symmetrizer with zero second moment. -/
public theorem U_ne_zero_at_mu2_zero_f3_zero (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (Ω A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (hΩ : Ω.transpose = Ω) (hΩn : Ω ≠ 0)
    (hM : Ω*spectralBlocks a b c d = (spectralBlocks a b c d).transpose*Ω)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0)
    (h2 : (Ω *ᵥ w) ⬝ᵥ (((spectralBlocks a b c d)^2) *ᵥ w) = 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0) :
    uFactor (spectralBlocks a b c d) Ω w (incidenceVector Ω A w) ≠ 0 := by
  have hn := mu3_ne_zero_of_mu2_zero _ Ω w hc hM hΩn h0 h1 h2
  have hf := U_mu2_zero_formula _ Ω A w hc hΩ hM h0 h1 h2 h3
  have hβ := division_beta_neg_of_f3_zero a b c d hb hd hne A hdiv w hc h3
  intro hz
  rw [hz, mul_zero] at hf
  have he := (mul_eq_zero.mp hf.symm).resolve_left (pow_ne_zero 3 hn)
  have he' := sub_eq_zero.mp he
  simp only [divisionBeta, h3, zero_mul, sub_zero, he'] at hβ
  nlinarith [sq_nonneg (divisionCoefficients (spectralBlocks a b c d) A w 2)]

/-- The mu2-zero incidence point gives a strict negative eta witness. -/
public theorem eta_neg_at_mu2_zero_f3_zero (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (Ω A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (hΩ : Ω.transpose = Ω) (hΩn : Ω ≠ 0)
    (hM : Ω*spectralBlocks a b c d = (spectralBlocks a b c d).transpose*Ω)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0)
    (h2 : (Ω *ᵥ w) ⬝ᵥ (((spectralBlocks a b c d)^2) *ᵥ w) = 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0) :
    etaInfinity (spectralBlocks a b c d) Ω A w (incidenceVector Ω A w) < 0 := by
  exact division_eta_neg_of_f3_zero_U_ne_zero a b c d hb hd hne Ω A hdiv w
    (incidenceVector Ω A w) hc h0 h1 (incidenceVector_null Ω A w) h3
    (U_ne_zero_at_mu2_zero_f3_zero a b c d hb hd hne Ω A hdiv w hc
      hΩ hΩn hM h0 h1 h2 h3)

/-- The moment Gram matrix is Hankel in every cyclic basis. -/
public theorem krylov_gram_moments (M Ω : Mat) (w : Vec)
    (hΩ : Ω.transpose = Ω) (hM : Ω*M = M.transpose*Ω) (i j : Fin 4) :
    ((realKrylov M w).transpose * Ω * realKrylov M w) i j =
      (Ω *ᵥ w) ⬝ᵥ ((M^(i.val+j.val)) *ᵥ w) := by
  change (((M^i.val) *ᵥ w) ᵥ* Ω) ⬝ᵥ ((M^j.val) *ᵥ w) = _
  rw [← Matrix.mulVec_transpose, hΩ,
    Matrix.mulVec_mulVec w Ω (M^i.val), SemiconjBy.pow_right hM i.val,
    ← Matrix.transpose_pow, ← Matrix.mulVec_mulVec, Matrix.mulVec_transpose,
    ← Matrix.dotProduct_mulVec, Matrix.mulVec_mulVec, ← pow_add]

/-- The zero-second-moment symmetrizer is nonsingular in the original basis. -/
public theorem mu2_zero_symmetrizer_nonsingular (M Ω : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) (hΩ : Ω.transpose = Ω) (hΩn : Ω ≠ 0)
    (hM : Ω*M = M.transpose*Ω)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0)
    (h2 : (Ω *ᵥ w) ⬝ᵥ ((M^2) *ᵥ w) = 0) : Ω.det ≠ 0 := by
  have hn := mu3_ne_zero_of_mu2_zero M Ω w hc hM hΩn h0 h1 h2
  have he : ((realKrylov M w).transpose * Ω * realKrylov M w).det =
      ((Ω *ᵥ w) ⬝ᵥ ((M^3) *ᵥ w))^4 := by
    rw [Matrix.det_succ_row_zero]
    simp [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply,
      Fin.succAbove, krylov_gram_moments M Ω w hΩ hM, h0, h1, h2]
    ring
  intro hz
  rw [Matrix.det_mul, Matrix.det_mul, hz, mul_zero, zero_mul] at he
  exact pow_ne_zero 4 hn he.symm

/-- R28 §2.1: the radial function in singular-value coordinates. -/
def torusHeight (σ₁ σ₂ φ : ℝ) : ℝ :=
  σ₁ * Real.cos φ ^ 2 + σ₂ * Real.sin φ ^ 2

def torusRadius (C D σ₁ σ₂ φ : ℝ) : ℝ :=
  (torusHeight σ₁ σ₂ φ + Real.sqrt ((torusHeight σ₁ σ₂ φ)^2-C*D))/D

/-- The strict torus inequality keeps the square root away from its branch point. -/
public theorem torusHeight_discriminant_pos (C D σ₁ σ₂ φ : ℝ)
    (hC : 0 < C) (hD : 0 < D) (hσ : σ₂ ≤ σ₁)
    (hs : Real.sqrt (C*D) < σ₂) :
    0 < torusHeight σ₁ σ₂ φ ∧ 0 < (torusHeight σ₁ σ₂ φ)^2-C*D := by
  have hh : σ₂ ≤ torusHeight σ₁ σ₂ φ := by
    have he := Real.sin_sq_add_cos_sq φ
    dsimp [torusHeight]
    nlinarith [mul_nonneg (sub_nonneg.mpr hσ) (sq_nonneg (Real.cos φ)),
      congrArg (fun x : ℝ => σ₂*x) he]
  have hp : 0 ≤ Real.sqrt (C*D) := Real.sqrt_nonneg _
  have he := Real.sq_sqrt (mul_pos hC hD).le
  constructor <;> nlinarith

/-- The positive radial branch solves the torus equation exactly. -/
public theorem torusRadius_pos_and_equation (C D σ₁ σ₂ φ : ℝ)
    (hC : 0 < C) (hD : 0 < D) (hσ : σ₂ ≤ σ₁)
    (hs : Real.sqrt (C*D) < σ₂) :
    0 < torusRadius C D σ₁ σ₂ φ ∧
      D*(torusRadius C D σ₁ σ₂ φ)^2 -
        2*torusHeight σ₁ σ₂ φ*torusRadius C D σ₁ σ₂ φ + C = 0 := by
  obtain ⟨hh, hp⟩ := torusHeight_discriminant_pos C D σ₁ σ₂ φ hC hD hσ hs
  constructor
  · exact div_pos (add_pos_of_pos_of_nonneg hh (Real.sqrt_nonneg _)) hD
  · dsimp [torusRadius]
    field_simp
    have he : (Real.sqrt ((torusHeight σ₁ σ₂ φ)^2-D*C))^2 =
        (torusHeight σ₁ σ₂ φ)^2-D*C := by
      simpa only [mul_comm C D] using Real.sq_sqrt hp.le
    nlinarith [he]

/-- The explicit nonzero closed loop on the diagonal torus. -/
public theorem diagonal_torus_loop (C D σ₁ σ₂ : ℝ)
    (hC : 0 < C) (hD : 0 < D) (hσ : σ₂ ≤ σ₁)
    (hs : Real.sqrt (C*D) < σ₂) :
    let u : unitInterval → ℂ := fun t =>
      Complex.exp (((2*Real.pi*(t : ℝ) : ℝ) : ℂ)*I)
    let v : unitInterval → ℂ := fun t =>
      (torusRadius C D σ₁ σ₂ (2*Real.pi*(t : ℝ)) : ℂ) * u t
    Continuous u ∧ Continuous v ∧ u 1 = u 0 ∧ v 1 = v 0 ∧
      ∀ t, u t ≠ 0 ∧ v t ≠ 0 ∧
        -C*((u t).re^2+(u t).im^2)-D*((v t).re^2+(v t).im^2)+
          2*(σ₁*(u t).re*(v t).re+σ₂*(u t).im*(v t).im) = 0 := by
  dsimp only
  have hc : Continuous (fun t : unitInterval =>
      torusRadius C D σ₁ σ₂ (2*Real.pi*(t : ℝ))) := by
    dsimp [torusRadius, torusHeight]
    fun_prop
  refine ⟨by fun_prop, by fun_prop, ?_, ?_, ?_⟩
  · simp [Complex.exp_two_pi_mul_I]
  · simp [torusRadius, torusHeight, Complex.exp_two_pi_mul_I]
  · intro t
    have hr := torusRadius_pos_and_equation C D σ₁ σ₂ (2*Real.pi*(t : ℝ))
      hC hD hσ hs
    refine ⟨Complex.exp_ne_zero _, mul_ne_zero (Complex.ofReal_ne_zero.mpr hr.1.ne')
      (Complex.exp_ne_zero _), ?_⟩
    simp only [Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im]
    have he := Real.sin_sq_add_cos_sq (2*Real.pi*(t : ℝ))
    dsimp [torusHeight] at hr
    linear_combination -hr.2 -
      (C+D*(torusRadius C D σ₁ σ₂ (2*Real.pi*(t : ℝ)))^2)*he

/-- The radial branch is smooth on the strict torus locus. -/
public theorem torusRadius_smooth (C D σ₁ σ₂ : ℝ)
    (hC : 0 < C) (hD : 0 < D) (hσ : σ₂ ≤ σ₁)
    (hs : Real.sqrt (C*D) < σ₂) :
    ContDiff ℝ ∞ (torusRadius C D σ₁ σ₂) := by
  have hh : ContDiff ℝ ∞ (torusHeight σ₁ σ₂) := by
    exact (contDiff_const.mul (Real.contDiff_cos.pow 2)).add
      (contDiff_const.mul (Real.contDiff_sin.pow 2))
  have hp : ContDiff ℝ ∞ (fun φ => Real.sqrt ((torusHeight σ₁ σ₂ φ)^2-C*D)) :=
    ((hh.pow 2).sub contDiff_const).sqrt (fun φ =>
      (torusHeight_discriminant_pos C D σ₁ σ₂ φ hC hD hσ hs).2.ne')
  exact (hh.add hp).div_const D

/-- Once the moment-zero projective lift is available, the sealed winding
and negativity theorems yield an actual Pfaffian-zero incidence witness. -/
public theorem exists_neg_eta_on_mu2_zero_winding_loop (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (A : Mat)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (z₁ z₂ : unitInterval → ℂ) (hc₁ : Continuous z₁) (hc₂ : Continuous z₂)
    (hn₁ : ∀ t, z₁ t ≠ 0) (hn₂ : ∀ t, z₂ t ≠ 0)
    (σ : ℝ) (hσ : σ = 1 ∨ σ = -1)
    (hl₁ : z₁ 1 = (σ : ℂ)*z₁ 0) (hl₂ : z₂ 1 = (σ : ℂ)*z₂ 0)
    (θ₁ θ₂ : unitInterval → ℝ) (hθc₁ : Continuous θ₁) (hθc₂ : Continuous θ₂)
    (hθ₁ : ∀ t, z₁ t = (‖z₁ t‖ : ℂ)*Complex.exp ((θ₁ t : ℂ)*I))
    (hθ₂ : ∀ t, z₂ t = (‖z₂ t‖ : ℂ)*Complex.exp ((θ₂ t : ℂ)*I))
    (k : ℤ) (hk : (θ₁ 1-θ₁ 0)+(θ₂ 1-θ₂ 0) = 2*Real.pi*k) (hk0 : k ≠ 0)
    (Ω : unitInterval → Mat)
    (hΩ : ∀ t, (Ω t).transpose = Ω t ∧ Ω t ≠ 0 ∧
      Ω t*spectralBlocks a b c d = (spectralBlocks a b c d).transpose*Ω t ∧
      pfaffian4 (skewForm (Ω t) A) = 0)
    (hm : ∀ t, ∀ j : Fin 3, (Ω t *ᵥ divisionVector (z₁ t) (z₂ t)) ⬝ᵥ
      (((spectralBlocks a b c d)^j.val) *ᵥ divisionVector (z₁ t) (z₂ t)) = 0) :
    ∃ Ω₀ : Mat, ∃ w : Vec, pfaffian4 (skewForm Ω₀ A) = 0 ∧
      (realKrylov (spectralBlocks a b c d) w).det ≠ 0 ∧
      (Ω₀ *ᵥ w) ⬝ᵥ w = 0 ∧
      (Ω₀ *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 ∧
      divisionCoefficients (spectralBlocks a b c d) A w 3 = 0 ∧
      uFactor (spectralBlocks a b c d) Ω₀ w (incidenceVector Ω₀ A w) ≠ 0 ∧
      etaInfinity (spectralBlocks a b c d) Ω₀ A w (incidenceVector Ω₀ A w) < 0 := by
  obtain ⟨s, _, _, hs3, _, _, _⟩ := exists_f3_zeros_of_nonzero_winding
    a b c d hb hd hne A hdiv z₁ z₂ hc₁ hc₂ hn₁ hn₂ σ hσ hl₁ hl₂
    θ₁ θ₂ hθc₁ hθc₂ hθ₁ hθ₂ k hk hk0
  have hc := divisionVector_cyclic a b c d hb hd hne _ _ (hn₁ s) (hn₂ s)
  have h0 := hm s 0
  have h1 := hm s 1
  have h2 := hm s 2
  simp only [Fin.val_zero, Fin.val_one, pow_zero, pow_one, Matrix.one_mulVec] at h0 h1
  obtain ⟨hs, hn, hM, hp⟩ := hΩ s
  exact ⟨Ω s, divisionVector (z₁ s) (z₂ s), hp, hc, h0, h1, hs3,
    U_ne_zero_at_mu2_zero_f3_zero a b c d hb hd hne _ A hdiv _ hc
      hs hn hM h0 h1 h2 hs3,
    eta_neg_at_mu2_zero_f3_zero a b c d hb hd hne _ A hdiv _ hc
      hs hn hM h0 h1 h2 hs3⟩










end Maxrank444.Real.Div443
