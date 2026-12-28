module

public import Maxrank444.Real.SingularPlaneTypeNSealed
import Mathlib.Tactic

/-!
# Common-square bounds with the full correction space

Both normalized families below allow arbitrary initial borders and arbitrary
final slices in the correction space. The final assembly theorem states the
remaining normalization hypothesis explicitly.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The four-dimensional span of the allowed border matrix units. -/
public abbrev typeNMasterBorderSpace := Submodule.span ℝ (Set.range (fun i ↦
  vecMulVec (squareBorderLeft i) (squareBorderRight i)))

private theorem border_coordinates (S : BorderMatrix4) (hS : S ∈ typeNMasterBorderSpace) :
    ∃ u v p q, S = squareBorder u v p q := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hS
  refine ⟨c 0, c 1, c 2, c 3, ?_⟩
  rw [← hc]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [squareBorder, squareBorderLeft, squareBorderRight, vecMulVec,
      Matrix.sum_apply, Fin.sum_univ_four]

/-- The normalized square-ell family, retaining its actual final slices. -/
public def typeNMasterEllTensor (C : Matrix (Fin 2) (Fin 2) ℝ)
    (b U P : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ)
    (S₀ S₁ : BorderMatrix4) : Tensor3 ℝ 4 4 4 :=
  ![typeNSquareEllMatrix C 0 (b 0) (U 0) (P 0) (k 0) (j 0) (m 0),
    typeNSquareEllMatrix C 1 (b 1) (U 1) (P 1) (k 1) (j 1) (m 1), S₀, S₁]

/-- The square-ell completion applies to the full correction space. -/
public theorem typeN_master_ell_regular_hasRankLe_eight
    (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C.det ≠ 0)
    (b U₀ P₀ : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ)
    (S₀ S₁ : BorderMatrix4) (h₀ : S₀ ∈ typeNMasterBorderSpace) (h₁ : S₁ ∈ typeNMasterBorderSpace) :
    HasRankLe (typeNMasterEllTensor C b U₀ P₀ k j m S₀ S₁) 8 := by
  obtain ⟨U, w, hp⟩ := ell_completion_pencil C hC b k j m
  apply typeN_sealed_border_space_hasRankLe_eight _
    (fun i ↦ U i 0 - U₀ i 0) (fun i ↦ U i 1 - U₀ i 1)
    (fun i ↦ (![w, 0] : Fin 2 → Fin 2 → ℝ) i 0 - P₀ i 0)
    (fun i ↦ (![w, 0] : Fin 2 → Fin 2 → ℝ) i 1 - P₀ i 1) h₀ h₁
  convert hp using 1
  ext i r s
  fin_cases i <;> fin_cases r <;> fin_cases s <;>
    simp [typeNMasterEllTensor, typeNSquareEllMatrix, squareBorder]


/-- A singular constant Schur block gives a constant core kernel, including
arbitrary compression slices from the correction space. -/
public theorem typeN_master_ell_singular_hasRankLe_eight
    (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C.det = 0)
    (b U P : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ)
    (S₀ S₁ : BorderMatrix4) (h₀ : S₀ ∈ typeNMasterBorderSpace) (h₁ : S₁ ∈ typeNMasterBorderSpace) :
    HasRankLe (typeNMasterEllTensor C b U P k j m S₀ S₁) 8 := by
  obtain ⟨w, hw, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hC
  obtain ⟨u₀, v₀, p₀, q₀, rfl⟩ := border_coordinates S₀ h₀
  obtain ⟨u₁, v₁, p₁, q₁, rfl⟩ := border_coordinates S₁ h₁
  have h0 : C 0 0 * w 0 + C 0 1 * w 1 = 0 := by
    simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using congrFun hker 0
  have h1 : C 1 0 * w 0 + C 1 1 * w 1 = 0 := by
    simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using congrFun hker 1
  let W : BorderVector4 := ![w 0, w 1, 0, 0]
  have hW : W ≠ 0 := by
    intro hz
    apply hw
    ext i
    fin_cases i
    · exact congrFun hz 0
    · exact congrFun hz 1
  apply compression_image_line_hasRankLe_eight _ W hW ![0, 0, 0, 1]
  intro s
  refine ⟨((typeNMasterEllTensor C b U P k j m
    (squareBorder u₀ v₀ p₀ q₀) (squareBorder u₁ v₁ p₁ q₁)) s *ᵥ W) 3, ?_⟩
  ext i
  fin_cases s <;> fin_cases i <;>
    simp [typeNMasterEllTensor, typeNSquareEllMatrix, squareBorder, W,
      Matrix.mulVec, dotProduct, Fin.sum_univ_four, h0, h1]


/-- The entire normalized square-ell family has rank at most eight. -/
public theorem typeN_master_ell_hasRankLe_eight
    (C : Matrix (Fin 2) (Fin 2) ℝ)
    (b U P : Fin 2 → Fin 2 → ℝ) (k j m : Fin 2 → ℝ)
    (S₀ S₁ : BorderMatrix4) (h₀ : S₀ ∈ typeNMasterBorderSpace) (h₁ : S₁ ∈ typeNMasterBorderSpace) :
    HasRankLe (typeNMasterEllTensor C b U P k j m S₀ S₁) 8 := by
  by_cases hC : C.det = 0
  · exact typeN_master_ell_singular_hasRankLe_eight C hC b U P k j m S₀ S₁ h₀ h₁
  · exact typeN_master_ell_regular_hasRankLe_eight C hC b U P k j m S₀ S₁ h₀ h₁


/-- The normalized square-zero family with its actual final slices. -/
public def typeNMasterZeroTensor (a b c d U V k P Q j m : Fin 2 → ℝ)
    (S₀ S₁ : BorderMatrix4) : Tensor3 ℝ 4 4 4 :=
  ![typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0
      (U 0) (V 0) (k 0) (P 0) (Q 0) (j 0) (m 0),
    typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1
      (U 1) (V 1) (k 1) (P 1) (Q 1) (j 1) (m 1), S₀, S₁]

/-- The square-zero bound transports arbitrary members of the correction space. -/
public theorem typeN_master_zero_hasRankLe_eight
    (a b c d U V k P Q j m : Fin 2 → ℝ)
    (S₀ S₁ : BorderMatrix4) (hkm : k 0 * m 1 - k 1 * m 0 ≠ 0)
    (h₀ : S₀ ∈ typeNMasterBorderSpace) (h₁ : S₁ ∈ typeNMasterBorderSpace) :
    HasRankLe (typeNMasterZeroTensor a b c d U V k P Q j m S₀ S₁) 8 := by
  exact typeN_square_d_eq_zero_general_border_hasRankLe_eight
    a b c d k j m U V P Q S₀ S₁ hkm h₀ h₁


/-- An explicit image certificate for one of the two normalized families.
This definition asserts the transport equality, not merely a Schur identity. -/
public def TypeNMasterNormalization (p : TypeNParams) : Prop :=
  (∃ (C : Matrix (Fin 2) (Fin 2) ℝ) (b U P : Fin 2 → Fin 2 → ℝ)
      (k j m : Fin 2 → ℝ) (S₀ S₁ : BorderMatrix4),
    S₀ ∈ typeNMasterBorderSpace ∧ S₁ ∈ typeNMasterBorderSpace ∧
    TypeNFinalTransport (typeNBorderOrder p)
      (typeNMasterEllTensor C b U P k j m S₀ S₁)) ∨
  (∃ (a b c d U V k P Q j m : Fin 2 → ℝ) (S₀ S₁ : BorderMatrix4),
    k 0 * m 1 - k 1 * m 0 ≠ 0 ∧ S₀ ∈ typeNMasterBorderSpace ∧ S₁ ∈ typeNMasterBorderSpace ∧
    TypeNFinalTransport (typeNBorderOrder p)
      (typeNMasterZeroTensor a b c d U V k P Q j m S₀ S₁))

/-- Assembly after an explicit normalization certificate has been constructed. -/
public theorem typeN_master_hasRankLe_eight_of_normalization (p : TypeNParams)
    (h : TypeNMasterNormalization p) : HasRankLe (typeNTensor p) 8 := by
  apply (typeN_borderOrder_rank_iff p 8).mp
  rcases h with ⟨C, b, U, P, k, j, m, S₀, S₁, h₀, h₁, ht⟩ |
    ⟨a, b, c, d, U, V, k, P, Q, j, m, S₀, S₁, hkm, h₀, h₁, ht⟩
  · exact typeNFinalTransport_hasRankLe ht
      (typeN_master_ell_hasRankLe_eight C b U P k j m S₀ S₁ h₀ h₁)
  · exact typeNFinalTransport_hasRankLe ht
      (typeN_master_zero_hasRankLe_eight a b c d U V k P Q j m S₀ S₁ hkm h₀ h₁)


end Maxrank444.Real
