module

public import Maxrank444.Real.SingularPlaneTypeNClosure
import Mathlib.Tactic

/-!
# Direct common-square normalization for Type (N)

The public import exports
`singularPlane_typeN_unconditional_hasRankLe_eight`, already proved in
`SingularPlaneTypeNClosure`. The additional theorem below isolates its actual
normalization step: the common-square Schur identity and dependent corner
suffice directly for rank eight. It constructs a coordinate change, keeps
both transformed compression slices in the full correction space, and
transports the master bound back. No prescribed paired-border certificate
is required.

The proof helpers are the explicit matrix constructions from the closure
module. Keeping the common-square theorem separate makes its hypotheses
available independently of the contradiction-based quadratic reduction.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
namespace TypeNNormalization
open Matrix

private abbrev Pair := Fin 2 → BorderMatrix4
private def pack (M : Pair) (S : Fin 2 → BorderMatrix4) : Tensor3 ℝ 4 4 4 :=
  ![M 0, M 1, S 0, S 1]

private theorem border_coords (S : BorderMatrix4) (h : S ∈ typeNMasterBorderSpace) :
    ∃ u v p q, S = squareBorder u v p q := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h
  refine ⟨c 0, c 1, c 2, c 3, ?_⟩
  rw [← hc]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [squareBorder, squareBorderLeft, squareBorderRight, vecMulVec,
      Matrix.sum_apply, Fin.sum_univ_four]

private theorem ell_bound (M : Pair) (S : Fin 2 → BorderMatrix4)
    (hS : ∀ s, S s ∈ typeNMasterBorderSpace)
    (a : ℝ) (ha : a ≠ 0) (hd₀ : M 0 2 2 = 0) (hd₁ : M 1 2 2 = a)
    (hc : ∀ j : Fin 2, M 0 2 (j.castAdd 2) = 0)
    (hcross : ∀ i j : Fin 2, a * M 0 (i.castAdd 2) (j.castAdd 2) = M 0 (i.castAdd 2) 2 * M 1 2 (j.castAdd 2)) :
    HasRankLe (pack M S) 8 := by
  let C : Matrix (Fin 2) (Fin 2) ℝ := fun i j ↦
    M 1 (i.castAdd 2) (j.castAdd 2) - M 1 (i.castAdd 2) 2 * (M 1 2 (j.castAdd 2) / a)
  let A : BorderMatrix4 := diagonal ![1, 1, a, 1]
  let Q : BorderMatrix4 := !![1,0,0,0; 0,1,0,0;
    M 1 2 0 / a, M 1 2 1 / a, 1,0; 0,0,0,1]
  have h := hasRankLe_mul_right Q (hasRankLe_mul_left A
    (typeN_master_ell_hasRankLe_eight C
      (fun s i ↦ M s (i.castAdd 2) 2) (fun s i ↦ M s (i.castAdd 2) 3)
      (fun s i ↦ M s 3 (i.castAdd 2) - M s 3 2 * (M 1 2 (i.castAdd 2) / a))
      (fun s ↦ M s 2 3 / a) (fun s ↦ M s 3 2) (fun s ↦ M s 3 3)
      (S 0) (S 1) (hS 0) (hS 1)))
  convert h using 1
  obtain ⟨u₀,v₀,p₀,q₀,h₀⟩ := border_coords _ (hS 0)
  obtain ⟨u₁,v₁,p₁,q₁,h₁⟩ := border_coords _ (hS 1)
  have he (i j : Fin 2) : M 0 (i.castAdd 2) (j.castAdd 2) = M 0 (i.castAdd 2) 2 * (M 1 2 (j.castAdd 2) / a) := by
    apply (mul_left_cancel₀ ha)
    rw [hcross]
    field_simp
  have hc0 : M 0 2 0 = 0 := hc 0
  have hc1 : M 0 2 1 = 0 := hc 1
  have he00 : M 0 0 0 = M 0 0 2 * (M 1 2 0 / a) := he 0 0
  have he01 : M 0 0 1 = M 0 0 2 * (M 1 2 1 / a) := he 0 1
  have he10 : M 0 1 0 = M 0 1 2 * (M 1 2 0 / a) := he 1 0
  have he11 : M 0 1 1 = M 0 1 2 * (M 1 2 1 / a) := he 1 1
  ext s i j
  fin_cases s <;> fin_cases i <;> fin_cases j <;>
    simp [pack, typeNMasterEllTensor, typeNSquareEllMatrix, A, Q, C,
      Matrix.mul_apply, Fin.sum_univ_four, hd₀, hd₁, hc0, hc1, he00, he01, he10, he11, h₀, h₁, squareBorder] <;>
    field_simp [ha]

private def lift₂ (R : Matrix (Fin 2) (Fin 2) ℝ) : BorderMatrix4 :=
  !![R 0 0,R 0 1,0,0; R 1 0,R 1 1,0,0; 0,0,1,0; 0,0,0,1]

private theorem lift₂_mul (R Q : Matrix (Fin 2) (Fin 2) ℝ) :
    lift₂ (R * Q) = lift₂ R * lift₂ Q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [lift₂, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two]

private theorem lift₂_one : lift₂ (1 : Matrix (Fin 2) (Fin 2) ℝ) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [lift₂]

private theorem lift₂_inv (R : Matrix (Fin 2) (Fin 2) ℝ) (h : R.det ≠ 0) :
    lift₂ R⁻¹ * lift₂ R = 1 ∧ lift₂ R * lift₂ R⁻¹ = 1 := by
  simpa only [← lift₂_mul, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr h),
    Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr h), lift₂_one] using
    (And.intro rfl rfl : (1 : BorderMatrix4) = 1 ∧ (1 : BorderMatrix4) = 1)

private theorem lift₂_border (R Q : Matrix (Fin 2) (Fin 2) ℝ)
    (S : BorderMatrix4) (hS : S ∈ typeNMasterBorderSpace) :
    lift₂ R * S * lift₂ Q ∈ typeNMasterBorderSpace := by
  obtain ⟨u,v,p,q,rfl⟩ := border_coords S hS
  have he : lift₂ R * squareBorder u v p q * lift₂ Q =
      squareBorder (R 0 0*u+R 0 1*v) (R 1 0*u+R 1 1*v)
        (p*Q 0 0+q*Q 1 0) (p*Q 0 1+q*Q 1 1) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [lift₂, squareBorder, Matrix.mul_apply, Fin.sum_univ_four]
  rw [he]
  exact squareBorder_mem_span _ _ _ _

private theorem normalize_vector (v : Fin 2 → ℝ) (hv : v ≠ 0) :
    ∃ R : Matrix (Fin 2) (Fin 2) ℝ, R.det ≠ 0 ∧
      R 0 0*v 0+R 0 1*v 1 = 1 ∧ R 1 0*v 0+R 1 1*v 1 = 0 := by
  obtain ⟨Q,hQ,he⟩ := typeN_exists_square_coordinates v hv
  refine ⟨!![Q 0 1,Q 1 1; Q 0 0,Q 1 0], ?_, ?_, ?_⟩
  · intro hz
    apply hQ
    simp only [Matrix.det_fin_two] at hz ⊢
    dsimp at hz
    nlinarith
  · simpa using he 0 1
  · simpa using he 1 0

set_option maxHeartbeats 1000000 in
private theorem zero_bound (M : Pair) (S : Fin 2 → BorderMatrix4)
    (hS : ∀ s, S s ∈ typeNMasterBorderSpace)
    (hd : ∀ s, M s 2 2 = 0)
    (hb₀ : ∀ i : Fin 2, M 0 (i.castAdd 2) 2 = 0)
    (hc₀ : ∀ i : Fin 2, M 0 2 (i.castAdd 2) = 0)
    (hb : (fun i : Fin 2 ↦ M 1 (i.castAdd 2) 2) ≠ 0)
    (hc : (fun i : Fin 2 ↦ M 1 2 (i.castAdd 2)) ≠ 0)
    (hkm : M 0 2 3 * M 1 3 3 - M 1 2 3 * M 0 3 3 ≠ 0) :
    HasRankLe (pack M S) 8 := by
  obtain ⟨P,hP,hb₁,hb₂⟩ := normalize_vector _ hb
  obtain ⟨Q,hQ,hc₁,hc₂⟩ := normalize_vector _ hc
  let N : Pair := fun s ↦ lift₂ P * M s * lift₂ Q.transpose
  let V : Fin 2 → BorderMatrix4 := fun s ↦ lift₂ P * S s * lift₂ Q.transpose
  have hV (s) : V s ∈ typeNMasterBorderSpace := lift₂_border _ _ _ (hS s)
  have hb00 : M 0 0 2 = 0 := hb₀ 0
  have hb01 : M 0 1 2 = 0 := hb₀ 1
  have hc00 : M 0 2 0 = 0 := hc₀ 0
  have hc01 : M 0 2 1 = 0 := hc₀ 1
  change P 0 0*M 1 0 2+P 0 1*M 1 1 2 = 1 at hb₁
  change P 1 0*M 1 0 2+P 1 1*M 1 1 2 = 0 at hb₂
  change Q 0 0*M 1 2 0+Q 0 1*M 1 2 1 = 1 at hc₁
  change Q 1 0*M 1 2 0+Q 1 1*M 1 2 1 = 0 at hc₂
  have hn : pack N V = typeNMasterZeroTensor
      (fun s ↦ N s 0 0) (fun s ↦ N s 0 1) (fun s ↦ N s 1 0) (fun s ↦ N s 1 1)
      (fun s ↦ N s 0 3) (fun s ↦ N s 1 3) (fun s ↦ N s 2 3)
      (fun s ↦ N s 3 0) (fun s ↦ N s 3 1) (fun s ↦ N s 3 2)
      (fun s ↦ N s 3 3) (V 0) (V 1) := by
    ext s i j
    fin_cases s <;> fin_cases i <;> fin_cases j <;> first | rfl |
      simp [pack, typeNMasterZeroTensor, typeNSquareZeroMatrix, N, lift₂,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four, hb00, hb01, hc00, hc01,
        hd, hb₁, hb₂]
    all_goals nlinarith only [hc₁,hc₂]
  have hk : N 0 2 3 * N 1 3 3 - N 1 2 3 * N 0 3 3 ≠ 0 := by
    simpa [N, lift₂, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four] using hkm
  have hr : HasRankLe (pack N V) 8 := by
    rw [hn]
    exact typeN_master_zero_hasRankLe_eight _ _ _ _ _ _ _ _ _ _ _ _ _ hk (hV 0) (hV 1)
  have h := hasRankLe_mul_right (lift₂ Q.transpose⁻¹)
    (hasRankLe_mul_left (lift₂ P⁻¹) hr)
  have hiP := (lift₂_inv P hP).1
  have hiQ := (lift₂_inv Q.transpose (by simpa using hQ)).2
  convert h using 1
  funext s
  fin_cases s <;> dsimp [pack,N,V] <;>
    simp only [Matrix.mul_assoc,hiQ,Matrix.mul_one] <;>
    rw [← Matrix.mul_assoc,hiP,one_mul]

private theorem zero_coefficients (b c : Fin 2 → Fin 2 → ℝ)
    (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C ≠ 0)
    (h : ∀ x y i j, -(x*b 0 i+y*b 1 i)*(x*c 0 j+y*c 1 j) = y^2*C i j) :
    b 0 = 0 ∧ c 0 = 0 ∧ b 1 ≠ 0 ∧ c 1 ≠ 0 := by
  have vanish (b c : Fin 2 → Fin 2 → ℝ) (D : Matrix (Fin 2) (Fin 2) ℝ)
      (hD : D ≠ 0)
      (he : ∀ x y i j, -(x*b 0 i+y*b 1 i)*(x*c 0 j+y*c 1 j) = y^2*D i j) :
      b 0 = 0 := by
    by_contra hb
    obtain ⟨i,hi⟩ := Function.ne_iff.mp hb
    have hi' : b 0 i ≠ 0 := hi
    have hc₀ (j) : c 0 j = 0 := by
      have hz := he 1 0 i j
      simp only [one_mul, zero_mul, add_zero, zero_pow (by decide : 2 ≠ 0)] at hz
      exact (mul_eq_zero.mp hz).resolve_left (neg_ne_zero.mpr hi')
    have hc₁ (j) : c 1 j = 0 := by
      have h₁ := he 0 1 i j
      have h₂ := he 1 1 i j
      simp only [hc₀, mul_zero, zero_add, one_mul, zero_mul, one_pow] at h₁ h₂
      have hz : b 0 i * c 1 j = 0 := by nlinarith
      exact (mul_eq_zero.mp hz).resolve_left hi'
    apply hD
    ext i j
    have hz := he 0 1 i j
    simpa [hc₁] using hz.symm
  have hb₀ := vanish b c C hC h
  have hc₀ := vanish c b C.transpose (by simpa using hC)
    (fun x y i j ↦ by
      have hh := h x y j i
      change -(x*c 0 i+y*c 1 i)*(x*b 0 j+y*b 1 j) = y^2*C j i
      nlinarith only [hh])
  refine ⟨hb₀,hc₀,?_,?_⟩
  · intro hz
    apply hC
    ext i j
    simpa [hz] using (h 0 1 i j).symm
  · intro hz
    apply hC
    ext i j
    simpa [hz] using (h 0 1 i j).symm

private theorem normalized_bound (M : Pair) (S : Fin 2 → BorderMatrix4)
    (hS : ∀ s, S s ∈ typeNMasterBorderSpace)
    (hd : M 0 2 2 = 0) (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C ≠ 0)
    (hH : ∀ x y (i j : Fin 2),
      (x*M 0 2 2+y*M 1 2 2)*(x*M 0 (i.castAdd 2) (j.castAdd 2)+
        y*M 1 (i.castAdd 2) (j.castAdd 2)) -
      (x*M 0 (i.castAdd 2) 2+y*M 1 (i.castAdd 2) 2)*
        (x*M 0 2 (j.castAdd 2)+y*M 1 2 (j.castAdd 2)) = y^2*C i j)
    (hkm : M 0 2 3*M 1 3 3-M 1 2 3*M 0 3 3 ≠ 0) :
    HasRankLe (pack M S) 8 := by
  let b : Fin 2 → Fin 2 → ℝ := fun s i ↦ M s (i.castAdd 2) 2
  let c : Fin 2 → Fin 2 → ℝ := fun s i ↦ M s 2 (i.castAdd 2)
  have hbc : b 0 = 0 ∨ c 0 = 0 := by
    apply typeN_sealed_outer_zero
    intro i j
    have hh := hH 1 0 i j
    dsimp [b,c]
    simp only [hd,one_mul,zero_mul,add_zero,zero_pow (by decide : 2 ≠ 0),zero_sub] at hh
    nlinarith only [hh]
  have hx (i j : Fin 2) : M 1 2 2 * M 0 (i.castAdd 2) (j.castAdd 2) =
      b 0 i*c 1 j+b 1 i*c 0 j := by
    have h₀ := hH 1 0 i j
    have h₁ := hH 0 1 i j
    have h₂ := hH 1 1 i j
    simp only [hd, mul_zero, zero_mul, one_mul, add_zero, zero_add, one_pow] at h₀ h₁ h₂
    dsimp [b,c]
    nlinarith
  by_cases ha : M 1 2 2 = 0
  · have he : ∀ x y i j, -(x*b 0 i+y*b 1 i)*(x*c 0 j+y*c 1 j) = y^2*C i j := by
      intro x y i j
      have hh := hH x y i j
      simp only [hd,ha,mul_zero,zero_mul,zero_add,zero_sub] at hh
      dsimp [b,c]
      nlinarith only [hh]
    obtain ⟨hb₀,hc₀,hb₁,hc₁⟩ := zero_coefficients b c C hC he
    exact zero_bound M S hS (by intro s; fin_cases s <;> assumption)
      (fun i ↦ congrFun hb₀ i) (fun i ↦ congrFun hc₀ i) hb₁ hc₁ hkm
  · rcases hbc with hb | hc
    · have hSt (s) : (S s).transpose ∈ typeNMasterBorderSpace := by
        obtain ⟨u,v,p,q,hs⟩ := border_coords _ (hS s)
        have ht : (S s).transpose = squareBorder p q u v := by
          ext i j
          fin_cases i <;> fin_cases j <;> simp [hs, squareBorder]
        rw [ht]
        exact squareBorder_mem_span _ _ _ _
      have hr := ell_bound (fun s ↦ (M s).transpose) (fun s ↦ (S s).transpose)
        hSt (M 1 2 2) ha hd rfl (fun i ↦ congrFun hb i)
        (fun i j ↦ by
          have hh := hx j i
          have hz := congrFun hb j
          dsimp [b,c] at hh hz
          simpa [Matrix.transpose_apply, hz, mul_comm] using hh)
      convert hasRankLe_transpose hr using 1
      ext s i j
      fin_cases s <;> rfl
    · exact ell_bound M S hS (M 1 2 2) ha hd rfl
        (fun i ↦ congrFun hc i) (fun i j ↦ by
          have hh := hx i j
          rw [hc] at hh
          simpa [b,c] using hh)

/-- R49 common-square normalization, with all its geometric antecedents explicit.
The conclusion is the tensor bound itself, allowing arbitrary transformed
compression slices and singular constant Schur matrices. -/
public theorem common_square_hasRankLe_eight
    (p : TypeNParams) (ell : Fin 2 → ℝ)
    (C : Matrix (Fin 2) (Fin 2) ℝ)
    (hl : ell ≠ 0) (hC : C ≠ 0)
    (hH : ∀ x y, typeNSchur (typeNCore p x y) =
      (x * ell 0 + y * ell 1)^2 • C)
    (hdep : ell 0 * p.f 2 - ell 1 * p.e 2 = 0) :
    HasRankLe (typeNTensor p) 8 := by
  obtain ⟨R,hR,hcoord⟩ := typeN_exists_square_coordinates ell hl
  let T := typeNBorderOrder p
  let M : Pair := fun s ↦ R 0 s • T 0 + R 1 s • T 1
  let S : Fin 2 → BorderMatrix4 := ![T 2,T 3]
  have hS (s) : S s ∈ typeNMasterBorderSpace := by
    fin_cases s
    · simpa [S,T,typeNBorderOrder,(typeN_mode2_border_slices p).1,
        typeNBorder,squareBorder] using squareBorder_mem_span 1 0 1 0
    · simpa [S,T,typeNBorderOrder,(typeN_mode2_border_slices p).2,
        typeNBorder,squareBorder] using squareBorder_mem_span 0 1 0 1
  have hm (s : Fin 2) (i j : Fin 3) :
      M s (i.castAdd 1) (j.castAdd 1) =
        typeNCore p (R 0 s) (R 1 s) i j := by
    fin_cases s <;> fin_cases i <;> fin_cases j <;>
      simp [M,T,typeNBorderOrder,mode2,modeB,typeNTensor,typeNMatrix,typeNForm,
        typeNCore,Fin.sum_univ_three]
  have hd : M 0 2 2 = 0 := by
    have he : M 0 2 2 = R 0 0*p.e 2+R 1 0*p.f 2 := hm 0 2 2
    rw [he]
    have hz := hcoord 1 0
    simp only [mul_one,mul_zero,add_zero] at hz
    by_cases h₀ : ell 0 = 0
    · have h₁ : ell 1 ≠ 0 := by
        intro h₁
        apply hl
        ext i
        fin_cases i <;> simp [h₀,h₁]
      have hf : p.e 2 = 0 := by
        rw [h₀] at hdep
        exact (mul_eq_zero.mp (by linarith : ell 1*p.e 2 = 0)).resolve_left h₁
      have hr : R 1 0 = 0 := by simpa [h₀,h₁] using hz
      simp [hf,hr]
    · apply mul_left_cancel₀ h₀
      linear_combination p.e 2*hz+R 1 0*hdep
  have hs (x y : ℝ) (i j : Fin 2) :
      (x*M 0 2 2+y*M 1 2 2)*(x*M 0 (i.castAdd 2) (j.castAdd 2)+
        y*M 1 (i.castAdd 2) (j.castAdd 2)) -
      (x*M 0 (i.castAdd 2) 2+y*M 1 (i.castAdd 2) 2)*
        (x*M 0 2 (j.castAdd 2)+y*M 1 2 (j.castAdd 2)) = y^2*C i j := by
    have hh := congrArg (fun A : Matrix (Fin 2) (Fin 2) ℝ ↦ A i j)
      (hH (R 0 0*x+R 0 1*y) (R 1 0*x+R 1 1*y))
    rw [hcoord] at hh
    fin_cases i <;> fin_cases j <;>
      simp [typeNSchur,typeNCore] at hh
    all_goals
      simp [M,T,typeNBorderOrder,mode2,modeB,typeNTensor,typeNMatrix,typeNForm,
        Fin.sum_univ_three]
      nlinarith only [hh]
  have hkm : M 0 2 3*M 1 3 3-M 1 2 3*M 0 3 3 ≠ 0 := by
    simpa [M,T,typeNBorderOrder,mode2,modeB,typeNTensor,typeNMatrix,typeNForm,
      Fin.sum_univ_three,Matrix.det_fin_two] using hR
  have hr := normalized_bound M S hS hd C hC hs hkm
  have hi := (lift₂_inv R.transpose (by simpa using hR)).1
  have heq : pack M S = fun k ↦ ∑ l, lift₂ R.transpose k l • T l := by
    ext k i j
    fin_cases k <;>
      simp [pack,M,S,lift₂,Fin.sum_univ_four]
  rw [heq] at hr
  have ht := hasRankLe_slice_map (lift₂ R.transpose⁻¹) hr
  have hc : (fun k ↦ ∑ l, lift₂ R.transpose⁻¹ k l •
      ∑ j, lift₂ R.transpose l j • T j) = T := by
    funext k
    simp only [Finset.smul_sum,smul_smul]
    rw [Finset.sum_comm]
    simp only [← Finset.sum_smul,← Matrix.mul_apply,hi]
    simp [Matrix.one_apply]
  rw [hc] at ht
  exact (typeN_borderOrder_rank_iff p 8).mp ht

end TypeNNormalization
end Maxrank444.Real
