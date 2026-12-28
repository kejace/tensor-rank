module

public import Maxrank444.Real.DirectSumAbsorptionAndRank2PointRank8
public import Maxrank444.Real.SingularPlaneTypeIRank8
import Maxrank444.Real.MaxRankReal443
import Maxrank444.Real.MaxRankReal443Theorem
import Mathlib.Tactic

/-!
# Type-(N) normal forms and exact border identities

Coordinates are ordered `(x,y,z,t)`; all displayed matrix indices in the
implementation start at zero. The eight forms are represented by their three
coefficients. Binary forms in the core are evaluated at `(lam,mu)`.

This file provides the normal form, its mode permutations, the exact
border-determinant calculation, and the constant-kernel shortcuts. The border
criterion uses a simultaneous real diagonal frame, allowing repeated
semisimple eigenvalues and arbitrary projective changes of pencil coordinates.

The zero-minor case is proved in full. The quadratic-matrix dichotomy,
perturbation existence, the definite/coprime reduction, and basis-free
compression normalization remain separate proof obligations; they are not
asserted here. A projective-root criterion implying the diagonal-frame
hypothesis of the border theorem is also not asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Coefficients of the eight ternary linear forms in R49 (1). -/
structure TypeNParams where
  a : Fin 3 → ℝ
  b : Fin 3 → ℝ
  c : Fin 3 → ℝ
  d : Fin 3 → ℝ
  e : Fin 3 → ℝ
  f : Fin 3 → ℝ
  g : Fin 3 → ℝ
  h : Fin 3 → ℝ

/-- Evaluate a ternary coefficient vector on a parameter vector. -/
def typeNForm (a x : Fin 3 → ℝ) : ℝ := ∑ i, a i * x i

/-- The matrix in R49 (1). -/
def typeNMatrix (p : TypeNParams) (x : Fin 3 → ℝ) (t : ℝ) : BorderMatrix4 :=
  !![t, 0, typeNForm p.a x, typeNForm p.b x;
     0, t, typeNForm p.c x, typeNForm p.d x;
     0, 0, t + typeNForm p.e x, typeNForm p.f x;
     x 0, x 1, typeNForm p.g x, t + typeNForm p.h x]

/-- The four slices in parameter order `(x,y,z,t)`. -/
def typeNTensor (p : TypeNParams) : Tensor3 ℝ 4 4 4 :=
  ![typeNMatrix p (Pi.single 0 1) 0,
    typeNMatrix p (Pi.single 1 1) 0,
    typeNMatrix p (Pi.single 2 1) 0, 1]

/-- The upper-left core of the mode-2 pencil, R49 (4). -/
def typeNCore (p : TypeNParams) (lam mu : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![lam*p.a 0 + mu*p.b 0, lam*p.a 1 + mu*p.b 1, lam*p.a 2 + mu*p.b 2;
     lam*p.c 0 + mu*p.d 0, lam*p.c 1 + mu*p.d 1, lam*p.c 2 + mu*p.d 2;
     lam*p.e 0 + mu*p.f 0, lam*p.e 1 + mu*p.f 1, lam*p.e 2 + mu*p.f 2]

/-- The bottom row of the uncorrected mode-2 pencil. -/
def typeNBottom (p : TypeNParams) (lam mu : ℝ) : Fin 3 → ℝ :=
  fun i ↦ lam*p.g i + mu*p.h i

/-- A binary linear form specified by its two coefficients. -/
def typeNBinary (u : Fin 2 → ℝ) (lam mu : ℝ) : ℝ := lam*u 0 + mu*u 1

/-- Four independent entries of the allowed correction space. -/
def typeNBorder (u v w q : ℝ) : BorderMatrix4 :=
  !![0, 0, 0, u; 0, 0, 0, v; 0, 0, 0, 0; w, q, 0, 0]

/-- Generic bordered matrix. This definition also supports ring-valued identities. -/
def typeNBordered {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) (G : Fin 3 → R)
    (k m s u v w q : R) : Matrix (Fin 4) (Fin 4) R :=
  !![L 0 0, L 0 1, L 0 2, s*u;
     L 1 0, L 1 1, L 1 2, s*v;
     L 2 0, L 2 1, L 2 2, k;
     G 0+s*w, G 1+s*q, G 2, m]

/-- Corrected pencil (5), with all eight correction coefficients free. -/
def typeNPencil (p : TypeNParams) (u v w q : Fin 2 → ℝ)
    (s lam mu : ℝ) : BorderMatrix4 :=
  typeNBordered (typeNCore p lam mu) (typeNBottom p lam mu) lam mu s
    (typeNBinary u lam mu) (typeNBinary v lam mu)
    (typeNBinary w lam mu) (typeNBinary q lam mu)

/-- The Schur numerator `H = dB - bc`, without any division by `d`. -/
def typeNSchur {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) : Matrix (Fin 2) (Fin 2) R :=
  !![L 2 2*L 0 0-L 0 2*L 2 0, L 2 2*L 0 1-L 0 2*L 2 1;
     L 2 2*L 1 0-L 1 2*L 2 0, L 2 2*L 1 1-L 1 2*L 2 1]

/-- The quadratic cofactor block in precisely the order of R49 (7). -/
def typeNQuadMatrix {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) : Matrix (Fin 2) (Fin 2) R :=
  !![-L 1 1*L 2 2+L 1 2*L 2 1, L 1 0*L 2 2-L 1 2*L 2 0;
     L 0 1*L 2 2-L 0 2*L 2 1, -L 0 0*L 2 2+L 0 2*L 2 0]

/-- The coefficient of `s²` in (6). -/
def typeNP2 {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) (u v w q : R) : R :=
  -dotProduct ![w,q,0] (L.adjugate *ᵥ ![u,v,0])

/-- The coefficient of `s` in (6). -/
def typeNP1 {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) (G : Fin 3 → R) (k u v w q : R) : R :=
  -dotProduct G (L.adjugate *ᵥ ![u,v,0]) -
    dotProduct ![w,q,0] (L.adjugate *ᵥ ![0,0,k])

/-- The constant coefficient in (6). -/
def typeNP0 {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) (G : Fin 3 → R) (k m : R) : R :=
  m*L.det-dotProduct G (L.adjugate *ᵥ ![0,0,k])

/-- R49 (8), first identity; valid over every commutative ring. -/
theorem typeN_quad_eq_neg_adjugate_transpose {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) :
    typeNQuadMatrix L = -(typeNSchur L).adjugate.transpose := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeNQuadMatrix, typeNSchur, Matrix.adjugate_fin_two] <;> ring

/-- R49 (8), determinant identity; no regularity assumption is needed. -/
theorem typeN_quad_det {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) :
    (typeNQuadMatrix L).det = L 2 2 * L.det := by
  simp [typeNQuadMatrix, Matrix.det_fin_two, Matrix.det_fin_three]
  ring

/-- R49 (7): the leading coefficient is a rank-one coefficient contraction. -/
theorem typeN_P2_contraction {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) (u v w q : R) :
    typeNP2 L u v w q = dotProduct ![u,v] (typeNQuadMatrix L *ᵥ ![w,q]) := by
  simp [typeNP2, typeNQuadMatrix, Matrix.adjugate_fin_three,
    Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_two]
  ring

/-- R49 (6), universally in every matrix entry and in the scaling parameter. -/
theorem typeN_det_expansion {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) (G : Fin 3 → R)
    (k m s u v w q : R) :
    (typeNBordered L G k m s u v w q).det =
      s^2*typeNP2 L u v w q + s*typeNP1 L G k u v w q + typeNP0 L G k m := by
  rw [Matrix.det_succ_row_zero]
  simp [typeNBordered, typeNP2, typeNP1, typeNP0, Matrix.adjugate_fin_three,
    Matrix.det_fin_three, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
    Fin.sum_univ_four, Matrix.submatrix, Fin.succAbove]
  ring

/-- Zero selected cofactors mean `H=0`, rather than `rank L ≤ 1`. -/
theorem typeN_quad_zero_iff {R : Type*} [CommRing R]
    (L : Matrix (Fin 3) (Fin 3) R) : typeNQuadMatrix L = 0 ↔ typeNSchur L = 0 := by
  constructor
  · intro h
    ext i j
    have hh (a b : Fin 2) := congrArg (fun M : Matrix (Fin 2) (Fin 2) R ↦ M a b) h
    fin_cases i <;> fin_cases j <;>
      simp [typeNSchur]
    all_goals
      have h00 := hh 0 0
      have h01 := hh 0 1
      have h10 := hh 1 0
      have h11 := hh 1 1
      simp [typeNQuadMatrix] at h00 h01 h10 h11
      first
      | linear_combination -h11
      | linear_combination h10
      | linear_combination h01
      | linear_combination -h00
  · intro h
    rw [typeN_quad_eq_neg_adjugate_transpose, h]
    simp

/-- Expanding the parameter slices recovers the matrix normal form. -/
theorem typeN_tensor_contraction (p : TypeNParams) (x : Fin 4 → ℝ) :
    (∑ k, x k • typeNTensor p k) = typeNMatrix p ![x 0,x 1,x 2] (x 3) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeNTensor, typeNMatrix, typeNForm, Matrix.sum_apply,
      Fin.sum_univ_four, Fin.sum_univ_three] <;> ring

/-- Shortcut 1, including the independence hypothesis requested by Audit 62.
The proof uses the sealed rank-at-most-one contraction bound, so even a zero
contracted matrix is harmless. -/
private theorem typeN_rightKernel_bound (p : TypeNParams)
    (w : Fin 3 → ℝ) (hw : w ≠ 0)
    (hker : ∀ lam mu, typeNCore p lam mu *ᵥ w = 0) :
    HasRankLe (typeNTensor p) 8 := by
  have hc : (![w 0,w 1,w 2,0] : Fin 4 → ℝ) ≠ 0 := by
    intro h
    apply hw
    ext i
    fin_cases i
    · exact congrFun h 0
    · exact congrFun h 1
    · exact congrFun h 2
  have hA := hker 1 0
  have hB := hker 0 1
  have ha : typeNForm p.a w = 0 := by
    simpa [typeNCore, typeNForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      using congrFun hA 0
  have hb : typeNForm p.b w = 0 := by
    simpa [typeNCore, typeNForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      using congrFun hB 0
  have hc' : typeNForm p.c w = 0 := by
    simpa [typeNCore, typeNForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      using congrFun hA 1
  have hd : typeNForm p.d w = 0 := by
    simpa [typeNCore, typeNForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      using congrFun hB 1
  have he : typeNForm p.e w = 0 := by
    simpa [typeNCore, typeNForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      using congrFun hA 2
  have hf : typeNForm p.f w = 0 := by
    simpa [typeNCore, typeNForm, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      using congrFun hB 2
  apply rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1
    (typeNTensor p) ![w 0,w 1,w 2,0] hc
  rw [typeN_tensor_contraction]
  have hm : typeNMatrix p w 0 = vecMulVec (![0,0,0,1] : Fin 4 → ℝ)
      ![w 0,w 1,typeNForm p.g w,typeNForm p.h w] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [typeNMatrix, ha, hb, hc', hd, he, hf, vecMulVec]
  have hweta : (![w 0,w 1,w 2] : Fin 3 → ℝ) = w := by
    ext i
    fin_cases i <;> rfl
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
    hweta, hm]
  exact Matrix.rank_vecMulVec_le _ _

/-- The constant-right-kernel shortcut with the audited slice hypothesis. -/
theorem typeN_rightKernel_hasRankLe_eight (p : TypeNParams)
    (_hli : LinearIndependent ℝ (typeNTensor p))
    (w : Fin 3 → ℝ) (hw : w ≠ 0)
    (hker : ∀ lam mu, typeNCore p lam mu *ᵥ w = 0) :
    HasRankLe (typeNTensor p) 8 :=
  typeN_rightKernel_bound p w hw hker

/-- Shortcut 2: a constant left kernel gives the contraction `t vᵀ`.
No independence assumption on the four parameter slices is needed. -/
theorem typeN_leftKernel_hasRankLe_eight (p : TypeNParams)
    (v : Fin 3 → ℝ) (hv : v ≠ 0)
    (hker : ∀ lam mu, v ᵥ* typeNCore p lam mu = 0) :
    HasRankLe (typeNTensor p) 8 := by
  let c : Fin 4 → ℝ := ![v 0,v 1,v 2,0]
  have hc : c ≠ 0 := by
    intro h
    apply hv
    ext i
    fin_cases i
    · exact congrFun h 0
    · exact congrFun h 1
    · exact congrFun h 2
  have ha (i : Fin 3) : v 0*p.a i+v 1*p.c i+v 2*p.e i = 0 := by
    have h := congrFun (hker 1 0) i
    fin_cases i <;>
      simpa [typeNCore, Matrix.vecMul, dotProduct, Fin.sum_univ_three] using h
  have hb (i : Fin 3) : v 0*p.b i+v 1*p.d i+v 2*p.f i = 0 := by
    have h := congrFun (hker 0 1) i
    fin_cases i <;>
      simpa [typeNCore, Matrix.vecMul, dotProduct, Fin.sum_univ_three] using h
  apply rank_le_eight_of_modeA_combination_of_bound maxrank_real_443_eq_seven.1
    (typeNTensor p) c hc
  have hm : (∑ i, c i • modeA (typeNTensor p) i) =
      vecMulVec c (Pi.single 3 1) := by
    ext j k
    fin_cases j <;> fin_cases k <;>
      simp [c, modeA, typeNTensor, typeNMatrix, typeNForm, vecMulVec,
        Matrix.sum_apply, Fin.sum_univ_four, Fin.sum_univ_three]
    all_goals first
      | exact ha 0
      | exact ha 1
      | exact ha 2
      | exact hb 0
      | exact hb 1
      | exact hb 2
  rw [hm]
  exact Matrix.rank_vecMulVec_le _ _

/-- Section 6: the zero third row of the core closes immediately. -/
theorem typeN_zero_ef_hasRankLe_eight (p : TypeNParams) (he : p.e = 0) (hf : p.f = 0) :
    HasRankLe (typeNTensor p) 8 := by
  apply typeN_leftKernel_hasRankLe_eight p ![0,0,1]
  · intro h
    have hh := congrFun h 2
    norm_num at hh
  · intro lam mu
    ext j
    fin_cases j <;>
      simp [typeNCore, Matrix.vecMul, dotProduct, Fin.sum_univ_three, he, hf]

private theorem exists_left_annihilator (v : Fin 3 → ℝ) :
    ∃ w : Fin 3 → ℝ, w ≠ 0 ∧ dotProduct w v = 0 := by
  by_cases h : v 0 = 0
  · refine ⟨![1,0,0], ?_, ?_⟩
    · intro hz
      have hh := congrFun hz 0
      norm_num at hh
    · simp [dotProduct, Fin.sum_univ_three, h]
  · refine ⟨![-v 1,v 0,0], ?_, ?_⟩
    · intro hz
      exact h (congrFun hz 1)
    · simp [dotProduct, Fin.sum_univ_three]
      ring

/-- Shortcut 3: a fixed image line gives a constant left annihilator. -/
theorem typeN_rankOneImage_hasRankLe_eight (p : TypeNParams) (v : Fin 3 → ℝ)
    (himage : ∀ lam mu (j : Fin 3), ∃ r : ℝ,
      ∀ i, typeNCore p lam mu i j = r*v i) : HasRankLe (typeNTensor p) 8 := by
  obtain ⟨w, hw, horth⟩ := exists_left_annihilator v
  apply typeN_leftKernel_hasRankLe_eight p w hw
  intro lam mu
  ext j
  obtain ⟨r, hr⟩ := himage lam mu j
  change (∑ i, w i * typeNCore p lam mu i j) = 0
  calc
    (∑ i, w i * typeNCore p lam mu i j) = r * dotProduct w v := by
      simp only [dotProduct, Finset.mul_sum, hr]
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = 0 := by rw [horth, mul_zero]

/-- Left factors of the four matrix units `E14,E24,E41,E42`. -/
def typeNBorderLeft : Fin 4 → BorderVector4 :=
  ![![1,0,0,0], ![0,1,0,0], ![0,0,0,1], ![0,0,0,1]]

/-- Right factors in the same order. -/
def typeNBorderRight : Fin 4 → BorderVector4 :=
  ![![0,0,0,1], ![0,0,0,1], ![1,0,0,0], ![0,1,0,0]]

/-- Every allowed correction is in the same four-term rank-one span. -/
theorem typeN_border_mem_span (u v w q : ℝ) :
    typeNBorder u v w q ∈ Submodule.span ℝ (Set.range (fun j ↦
      vecMulVec (typeNBorderLeft j) (typeNBorderRight j))) := by
  apply (Submodule.mem_span_range_iff_exists_fun ℝ).mpr
  refine ⟨![u,v,w,q], ?_⟩
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeNBorder, typeNBorderLeft, typeNBorderRight, vecMulVec,
      Matrix.sum_apply, Fin.sum_univ_four]

/-- The two nontrivial mode-2 slices, followed by the two border slices. -/
def typeNBorderOrder (p : TypeNParams) : Tensor3 ℝ 4 4 4 :=
  ![mode2 (typeNTensor p) 2, mode2 (typeNTensor p) 3,
    mode2 (typeNTensor p) 0, mode2 (typeNTensor p) 1]

/-- Exact identification of the first two mode-2 slices with the border. -/
theorem typeN_mode2_border_slices (p : TypeNParams) :
    mode2 (typeNTensor p) 0 = typeNBorder 1 0 1 0 ∧
    mode2 (typeNTensor p) 1 = typeNBorder 0 1 0 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [mode2, modeB, typeNTensor, typeNMatrix, typeNForm, typeNBorder,
      Fin.sum_univ_three]

/-- Reordering mode-2 slices preserves the rank bound. -/
theorem typeN_borderOrder_rank_iff (p : TypeNParams) (r : ℕ) :
    HasRankLe (typeNBorderOrder p) r ↔ HasRankLe (typeNTensor p) r := by
  let R : BorderMatrix4 := !![0,0,1,0; 0,0,0,1; 1,0,0,0; 0,1,0,0]
  have hperm (T : Tensor3 ℝ 4 4 4) :
      (fun k ↦ ∑ l, R k l • T l) = ![T 2,T 3,T 0,T 1] := by
    ext k i j
    fin_cases k <;> simp [R, Fin.sum_univ_four]
  constructor
  · intro h
    apply (hasRankLe_mode2_iff _).mp
    have hh := hasRankLe_slice_map R h
    rw [hperm] at hh
    convert hh using 1
    ext k i j
    fin_cases k <;> rfl
  · intro h
    have hh := hasRankLe_slice_map R (hasRankLe_mode2 h)
    rwa [hperm] at hh

/-- The corrected endpoint slices are exactly the pencil endpoints in (5). -/
theorem typeN_pencil_endpoints (p : TypeNParams) (u v w q : Fin 2 → ℝ) :
    typeNPencil p u v w q 1 1 0 = typeNBorderOrder p 0 + typeNBorder (u 0) (v 0) (w 0) (q 0) ∧
    typeNPencil p u v w q 1 0 1 = typeNBorderOrder p 1 + typeNBorder (u 1) (v 1) (w 1) (q 1) := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [typeNPencil, typeNBordered, typeNCore, typeNBottom, typeNBinary,
      typeNBorderOrder, mode2, modeB, typeNTensor, typeNMatrix, typeNForm,
      typeNBorder, Fin.sum_univ_three]

/-- The border principle specialized to the four specified matrix units. -/
theorem typeN_border_of_pencil_rank_four (p : TypeNParams) (u v w q : Fin 2 → ℝ)
    (hp : HasRankLe (![typeNPencil p u v w q 1 1 0,
      typeNPencil p u v w q 1 0 1] : Tensor3 ℝ 4 4 2) 4) :
    HasRankLe (typeNTensor p) 8 := by
  apply (typeN_borderOrder_rank_iff p 8).mp
  apply border_principle_hasRankLe (s := 4) (typeNBorderOrder p)
    typeNBorderLeft typeNBorderRight
    (typeNBorder (u 0) (v 0) (w 0) (q 0)) (typeNBorder (u 1) (v 1) (w 1) (q 1))
  · simpa [typeNBorderOrder, (typeN_mode2_border_slices p).1] using
      typeN_border_mem_span 1 0 1 0
  · simpa [typeNBorderOrder, (typeN_mode2_border_slices p).2] using
      typeN_border_mem_span 0 1 0 1
  · exact typeN_border_mem_span _ _ _ _
  · exact typeN_border_mem_span _ _ _ _
  · rwa [← (typeN_pencil_endpoints p u v w q).1,
      ← (typeN_pencil_endpoints p u v w q).2]

/-- A real simultaneous diagonal frame is a pencil criterion allowing arbitrary
repeated eigenvalues. Its formulation is invariant under projective changes
of the two pencil coordinates. -/
def TypeNRealDiagonalFrame (A B : BorderMatrix4) : Prop :=
  ∃ U V : BorderMatrix4, ∃ d₀ d₁ : BorderVector4,
    A = U * diagonal d₀ * V ∧ B = U * diagonal d₁ * V

/-- A real diagonal frame gives a four-term pencil decomposition. -/
theorem typeN_frame_pencil_rank_four (A B : BorderMatrix4)
    (h : TypeNRealDiagonalFrame A B) : HasRankLe (![A,B] : Tensor3 ℝ 4 4 2) 4 := by
  obtain ⟨U,V,d₀,d₁,h₀,h₁⟩ := h
  have hh := hasRankLe_mul_right V (hasRankLe_mul_left U
    (hasRankLe_of_diag (![d₀,d₁] : Fin 2 → BorderVector4)))
  convert hh using 1
  funext k
  fin_cases k <;> simp [h₀,h₁]

/-- Mode-2 border rank eight from a real diagonal frame of the corrected pencil.
Regular pencils with a semisimple real spectrum admit such a frame. -/
theorem typeN_border_rank8 (p : TypeNParams)
    (h : ∃ u v w q : Fin 2 → ℝ, TypeNRealDiagonalFrame
      (typeNPencil p u v w q 1 1 0) (typeNPencil p u v w q 1 0 1)) :
    HasRankLe (typeNTensor p) 8 := by
  obtain ⟨u,v,w,q,h⟩ := h
  exact typeN_border_of_pencil_rank_four p u v w q (typeN_frame_pencil_rank_four _ _ h)

/-- The literal mode-3 rank-one slice `E43` in Section 6. -/
theorem typeN_zero_ef_mode3 (p : TypeNParams) (he : p.e = 0) (hf : p.f = 0) :
    mode3 (typeNTensor p) 2 = vecMulVec (Pi.single 3 1) (Pi.single 2 1) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [mode3, typeNTensor, typeNMatrix, typeNForm, vecMulVec,
      Fin.sum_univ_three, he, hf]

private theorem binary_product_zero (a b c d : ℝ)
    (h : ∀ x y : ℝ, (x*a+y*b)*(x*c+y*d) = 0) :
    (a = 0 ∧ b = 0) ∨ (c = 0 ∧ d = 0) := by
  have hac : a*c = 0 := by simpa using h 1 0
  have hbd : b*d = 0 := by simpa using h 0 1
  have hcross : a*d+b*c = 0 := by nlinarith [h 1 1]
  by_cases ha : a = 0
  · by_cases hb : b = 0
    · exact Or.inl ⟨ha,hb⟩
    · have hd : d = 0 := (mul_eq_zero.mp hbd).resolve_left hb
      have hc : c = 0 := (mul_eq_zero.mp (by simpa [ha] using hcross)).resolve_left hb
      exact Or.inr ⟨hc,hd⟩
  · have hc : c = 0 := (mul_eq_zero.mp hac).resolve_left ha
    have hd : d = 0 := (mul_eq_zero.mp (by simpa [hc] using hcross)).resolve_left ha
    exact Or.inr ⟨hc,hd⟩

/-- The entire `d=0` zero-minor branch, including both `b=0` and `c=0`.
Here `d` is the bottom-right entry of the three-by-three core. -/
theorem typeN_zero_minors_of_core_d_zero_hasRankLe_eight (p : TypeNParams)
    (hd : ∀ lam mu, typeNCore p lam mu 2 2 = 0)
    (hA : ∀ lam mu, typeNQuadMatrix (typeNCore p lam mu) = 0) :
    HasRankLe (typeNTensor p) 8 := by
  have hH (lam mu : ℝ) : typeNSchur (typeNCore p lam mu) = 0 :=
    (typeN_quad_zero_iff _).mp (hA lam mu)
  have hprod (i j : Fin 2) (lam mu : ℝ) :
      (typeNCore p lam mu) (Fin.castAdd 1 i) 2 *
      (typeNCore p lam mu) 2 (Fin.castAdd 1 j) = 0 := by
    have hh := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M i j) (hH lam mu)
    fin_cases i <;> fin_cases j <;>
      simpa [typeNSchur, hd] using hh
  have hpair (i j : Fin 2) :
      (typeNCore p 1 0 (Fin.castAdd 1 i) 2 = 0 ∧
       typeNCore p 0 1 (Fin.castAdd 1 i) 2 = 0) ∨
      (typeNCore p 1 0 2 (Fin.castAdd 1 j) = 0 ∧
       typeNCore p 0 1 2 (Fin.castAdd 1 j) = 0) := by
    apply binary_product_zero
    intro lam mu
    have hh := hprod i j lam mu
    fin_cases i <;> fin_cases j <;> simpa [typeNCore] using hh
  by_cases hb : ∀ i : Fin 2,
      typeNCore p 1 0 (Fin.castAdd 1 i) 2 = 0 ∧
      typeNCore p 0 1 (Fin.castAdd 1 i) 2 = 0
  · apply typeN_rightKernel_bound p ![0,0,1]
    · intro h
      have hh := congrFun h 2
      norm_num at hh
    · intro lam mu
      have h₀ := hb 0
      have h₁ := hb 1
      have he := hd 1 0
      have hf := hd 0 1
      simp [typeNCore] at h₀ h₁ he hf
      ext i
      fin_cases i <;>
        simp [typeNCore, Matrix.mulVec, dotProduct, Fin.sum_univ_three, h₀, h₁, he, hf]
  · push Not at hb
    obtain ⟨i, hi⟩ := hb
    have hc (j : Fin 2) := (hpair i j).resolve_left (fun h ↦ hi h.1 h.2)
    apply typeN_zero_ef_hasRankLe_eight
    · have h₀ := (hc 0).1
      have h₁ := (hc 1).1
      have h₂ := hd 1 0
      simp [typeNCore] at h₀ h₁ h₂
      ext j
      fin_cases j <;> simp [h₀,h₁,h₂]
    · have h₀ := (hc 0).2
      have h₁ := (hc 1).2
      have h₂ := hd 0 1
      simp [typeNCore] at h₀ h₁ h₂
      ext j
      fin_cases j <;> simp [h₀,h₁,h₂]

/-- Specialization of (6) to the actual corrected mode-2 pencil. -/
theorem typeN_pencil_det_expansion (p : TypeNParams) (u v w q : Fin 2 → ℝ)
    (s lam mu : ℝ) :
    (typeNPencil p u v w q s lam mu).det =
      s^2*typeNP2 (typeNCore p lam mu) (typeNBinary u lam mu)
        (typeNBinary v lam mu) (typeNBinary w lam mu) (typeNBinary q lam mu) +
      s*typeNP1 (typeNCore p lam mu) (typeNBottom p lam mu) lam
        (typeNBinary u lam mu) (typeNBinary v lam mu)
        (typeNBinary w lam mu) (typeNBinary q lam mu) +
      typeNP0 (typeNCore p lam mu) (typeNBottom p lam mu) lam mu :=
  typeN_det_expansion _ _ _ _ _ _ _ _ _

/-- The core is a homogeneous linear pencil in its two coordinates. -/
theorem typeN_core_linear (p : TypeNParams) (lam mu : ℝ) :
    typeNCore p lam mu = lam • typeNCore p 1 0 + mu • typeNCore p 0 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [typeNCore]

private theorem exists_two_left_annihilator (a b : Fin 3 → ℝ) :
    ∃ w : Fin 3 → ℝ, w ≠ 0 ∧ dotProduct w a = 0 ∧ dotProduct w b = 0 := by
  let M : Matrix (Fin 2) (Fin 3) ℝ := ![a,b]
  have hn : LinearMap.ker M.toLin' ≠ ⊥ :=
    LinearMap.ker_ne_bot_of_finrank_lt (by simp)
  obtain ⟨w, hw, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hn
  have hz : M *ᵥ w = 0 := hw
  refine ⟨w,hne,?_,?_⟩
  · simpa [M, Matrix.mulVec, dotProduct_comm] using congrFun hz 0
  · simpa [M, Matrix.mulVec, dotProduct_comm] using congrFun hz 1

private theorem schur_zero_mul (L : Matrix (Fin 3) (Fin 3) ℝ)
    (h : typeNSchur L = 0) (i j : Fin 3) :
    L 2 2 * L i j = L i 2 * L 2 j := by
  have h₀₀ := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M 0 0) h
  have h₀₁ := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M 0 1) h
  have h₁₀ := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M 1 0) h
  have h₁₁ := congrArg (fun M : Matrix (Fin 2) (Fin 2) ℝ ↦ M 1 1) h
  simp [typeNSchur] at h₀₀ h₀₁ h₁₀ h₁₁
  fin_cases i <;> fin_cases j <;>
    first | exact sub_eq_zero.mp h₀₀
          | exact sub_eq_zero.mp h₀₁
          | exact sub_eq_zero.mp h₁₀
          | exact sub_eq_zero.mp h₁₁
          | exact mul_comm _ _
          | rfl

/-- The full zero-minor closure of R49 Sections 3.2 and 6.
For nonzero `d`, annihilate the two coefficient vectors of the last column,
then cancel `d` as a binary form, rather than dividing at individual points. -/
theorem typeN_zero_minors_hasRankLe_eight (p : TypeNParams)
    (hA : ∀ lam mu, typeNQuadMatrix (typeNCore p lam mu) = 0) :
    HasRankLe (typeNTensor p) 8 := by
  by_cases hd : ∀ lam mu, typeNCore p lam mu 2 2 = 0
  · exact typeN_zero_minors_of_core_d_zero_hasRankLe_eight p hd hA
  obtain ⟨w,hw,ha,hb⟩ := exists_two_left_annihilator
    (fun i ↦ typeNCore p 1 0 i 2) (fun i ↦ typeNCore p 0 1 i 2)
  have hcol (lam mu : ℝ) : dotProduct w (fun i ↦ typeNCore p lam mu i 2) = 0 := by
    rw [typeN_core_linear]
    simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, dotProduct,
      Fin.sum_univ_three] at ha hb ⊢
    linear_combination lam*ha+mu*hb
  have hprod (lam mu : ℝ) (j : Fin 3) :
      typeNCore p lam mu 2 2 * (w ᵥ* typeNCore p lam mu) j = 0 := by
    let L := typeNCore p lam mu
    have hH : typeNSchur L = 0 := (typeN_quad_zero_iff _).mp (hA lam mu)
    have h₀ := schur_zero_mul L hH 0 j
    have h₁ := schur_zero_mul L hH 1 j
    have h₂ := schur_zero_mul L hH 2 j
    have hc := hcol lam mu
    change dotProduct w (fun i ↦ L i 2) = 0 at hc
    change L 2 2 * (w ᵥ* L) j = 0
    simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_three] at hc ⊢
    linear_combination w 0*h₀+w 1*h₁+w 2*h₂+L 2 j*hc
  have hz (j : Fin 3) :
      (w ᵥ* typeNCore p 1 0) j = 0 ∧ (w ᵥ* typeNCore p 0 1) j = 0 := by
    have hh := binary_product_zero (typeNCore p 1 0 2 2) (typeNCore p 0 1 2 2)
      ((w ᵥ* typeNCore p 1 0) j) ((w ᵥ* typeNCore p 0 1) j) (fun lam mu ↦ ?_)
    · rcases hh with hh | hh
      · exact False.elim (hd (by intro lam mu; rw [typeN_core_linear]; simp [hh]))
      · exact hh
    · have h := hprod lam mu j
      rw [typeN_core_linear] at h
      simpa [Matrix.vecMul_add, Matrix.vecMul_smul] using h
  apply typeN_leftKernel_hasRankLe_eight p w hw
  intro lam mu
  ext j
  rw [typeN_core_linear]
  simp [Matrix.vecMul_add, Matrix.vecMul_smul, (hz j).1, (hz j).2]

/-- Converting the usual regular-pencil eigenframe into diagonal factors.
Repeated entries of `d` are allowed. -/
theorem typeN_frame_of_regular_diagonalization (A B P : BorderMatrix4)
    (d : BorderVector4) (hA : A.det ≠ 0) (hP : P.det ≠ 0)
    (hd : P⁻¹ * A⁻¹ * B * P = diagonal d) : TypeNRealDiagonalFrame A B := by
  have ha : IsUnit A.det := isUnit_iff_ne_zero.mpr hA
  have hp : IsUnit P.det := isUnit_iff_ne_zero.mpr hP
  refine ⟨A*P, P⁻¹, fun _ ↦ 1, d, ?_, ?_⟩
  · simp [Matrix.diagonal_one, Matrix.mul_assoc, Matrix.mul_nonsing_inv P hp]
  · have hh := congrArg (fun X : BorderMatrix4 ↦ A * (P * X) * P⁻¹) hd
    simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv_cancel_left P _ hp,
      Matrix.mul_nonsing_inv_cancel_left A _ ha, Matrix.mul_nonsing_inv P hp] using hh

/-- Diagonal frames are preserved by any linear change of pencil coordinates. -/
theorem typeN_frame_linear_combinations (A B : BorderMatrix4)
    (h : TypeNRealDiagonalFrame A B) (a b c d : ℝ) :
    TypeNRealDiagonalFrame (a • A + b • B) (c • A + d • B) := by
  obtain ⟨U,V,d₀,d₁,h₀,h₁⟩ := h
  refine ⟨U,V,a • d₀+b • d₁,c • d₀+d • d₁,?_,?_⟩ <;> rw [h₀,h₁]
  all_goals
    ext i j
    simp [Matrix.mul_apply, Fin.sum_univ_four]
    ring


end Maxrank444.Real
