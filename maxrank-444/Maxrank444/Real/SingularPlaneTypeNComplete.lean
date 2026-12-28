module

public import Maxrank444.Real.SingularPlaneTheorem
import Mathlib.Tactic

/-!
# Coordinate transport and the common-square obstruction

This file proves necessary conditions for a failure of the Type-(N) bound.
The final transport from an arbitrary common-square core to a corrected
rank-four pencil is not asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

private theorem nonnegative_square (Q : ℝ × ℝ → ℝ)
    (hQ : IsBinaryQuadratic Q) (hn : ∀ z, 0 ≤ Q z)
    (hp : ¬ ∀ z, z ≠ 0 → 0 < Q z) :
    ∃ c : ℝ, ∃ ell : Fin 2 → ℝ,
      ∀ x y, Q (x,y) = c * (x * ell 0 + y * ell 1)^2 := by
  let a := Q (1,0)
  let b := Q (1,1) - Q (1,0) - Q (0,1)
  let c := Q (0,1)
  have he (x y : ℝ) : Q (x,y) = a*x^2+b*x*y+c*y^2 := hQ x y
  have hd : b^2 ≤ 4*a*c := by
    have h := discrim_le_zero (a := a) (b := b) (c := c)
      (fun x ↦ by simpa [he, pow_two] using hn (x,1))
    simpa [discrim, sub_nonpos] using h
  by_cases ha : a = 0
  · have hb : b = 0 := by rw [ha] at hd; nlinarith [sq_nonneg b]
    exact ⟨c, ![0,1], fun x y ↦ by simp [he, ha, hb]⟩
  · have hap : 0 < a := lt_of_le_of_ne (hn (1,0)) (Ne.symm ha)
    push Not at hp
    obtain ⟨⟨u,v⟩, huv, hz⟩ := hp
    have hzero : a*u^2+b*u*v+c*v^2 = 0 := by
      have h := hn (u,v)
      rw [he] at h hz
      linarith
    have hv : v ≠ 0 := by
      intro hv
      have hu : u = 0 := by simpa [hv, ha] using hzero
      exact huv (by simp [hu, hv])
    have hid : (2*a*u+b*v)^2 + (4*a*c-b^2)*v^2 = 0 := by
      nlinarith [hzero]
    have heq : b^2 = 4*a*c := by
      have hmul : (4*a*c-b^2)*v^2 ≤ 0 := by nlinarith [sq_nonneg (2*a*u+b*v)]
      have hle : 4*a*c-b^2 ≤ 0 := nonpos_of_mul_nonpos_left hmul (sq_pos_of_ne_zero hv)
      linarith
    refine ⟨1/(4*a), ![2*a,b], ?_⟩
    intro x y
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, he]
    field_simp
    nlinarith [heq]

/-- A nonzero semidefinite binary quadratic which is not definite is a
nonzero scalar multiple of the square of a nonzero linear form. -/
public theorem binarySemidefinite_square_of_not_definite
    (Q : ℝ × ℝ → ℝ) (hQ : IsBinaryQuadratic Q) (hq : Q ≠ 0)
    (hs : BinarySemidefinite Q) (hd : ¬ BinaryDefinite Q) :
    ∃ c : ℝ, ∃ ell : Fin 2 → ℝ, c ≠ 0 ∧ ell ≠ 0 ∧
      ∀ x y, Q (x,y) = c * (x * ell 0 + y * ell 1)^2 := by
  have hex : ∃ c : ℝ, ∃ ell : Fin 2 → ℝ,
      ∀ x y, Q (x,y) = c * (x * ell 0 + y * ell 1)^2 := by
    rcases hs with hs | hs
    · exact nonnegative_square Q hQ hs (fun hp ↦ hd (Or.inl hp))
    · obtain ⟨c, ell, he⟩ := nonnegative_square (-Q)
        (by intro x y; simp only [Pi.neg_apply]; rw [hQ x y]; ring)
        (fun z ↦ neg_nonneg.mpr (hs z))
        (fun hp ↦ hd (Or.inr (fun z hz ↦ neg_pos.mp (hp z hz))))
      exact ⟨-c, ell, fun x y ↦ by have h := he x y; simpa using congrArg Neg.neg h⟩
  obtain ⟨c, ell, he⟩ := hex
  have hc : c ≠ 0 := by
    intro hc
    apply hq
    funext z
    rcases z with ⟨x,y⟩
    simp [he, hc]
  have hl : ell ≠ 0 := by
    intro hl
    apply hq
    funext z
    rcases z with ⟨x,y⟩
    simp [he, hl]
  exact ⟨c, ell, hc, hl, he⟩


/-- Convert the cofactor factorization into a Schur factorization. The
involution on constant matrices preserves the signs and order of R49 (7). -/
public theorem typeN_schur_factor_of_quadratic_factor (p : TypeNParams)
    (Q : ℝ × ℝ → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ)
    (he : ∀ i j, typeNQuadraticBlock p i j = C i j • Q) :
    ∀ x y, typeNSchur (typeNCore p x y) =
      Q (x,y) • (!![-C 1 1, C 1 0; C 0 1, -C 0 0]) := by
  intro x y
  have hh (i j : Fin 2) := congrFun (he i j) (x,y)
  have h00 := hh 0 0
  have h01 := hh 0 1
  have h10 := hh 1 0
  have h11 := hh 1 1
  simp only [typeNQuadraticBlock, Pi.smul_apply, smul_eq_mul] at h00 h01 h10 h11
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [typeNSchur, typeNQuadMatrix] at * <;> linarith


/-- Failure of the bound forces a common square in the Schur numerator.
This assertion includes nonvanishing of both the form and the constant matrix. -/
public theorem typeN_common_square_of_not_hasRankLe_eight (p : TypeNParams)
    (hn : ¬ HasRankLe (typeNTensor p) 8) :
    ∃ (ell : Fin 2 → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ),
      ell ≠ 0 ∧ C ≠ 0 ∧ ∀ x y,
        typeNSchur (typeNCore p x y) = (x*ell 0+y*ell 1)^2 • C := by
  have hli : LinearIndependent ℝ (typeNTensor p) := by
    by_contra hi
    exact hn (rankTwoLine_hasRankLe_eight_of_dependent_slices _ hi)
  obtain ⟨Q, C, hQ, hq, hs, _, he⟩ :=
    typeN_common_factor_of_not_hasRankLe_eight p hn
  let D : Matrix (Fin 2) (Fin 2) ℝ := !![-C 1 1, C 1 0; C 0 1, -C 0 0]
  have hH : ∀ x y, typeNSchur (typeNCore p x y) = Q (x,y) • D :=
    typeN_schur_factor_of_quadratic_factor p Q C he
  have hD : D ≠ 0 := by
    intro hz
    apply hn
    apply typeN_zero_minors_hasRankLe_eight p
    intro x y
    apply (typeN_quad_zero_iff _).mpr
    rw [hH, hz, smul_zero]
  have hd : ¬ BinaryDefinite Q := by
    intro hd
    exact hn (typeN_definite_or_coprime_hasRankLe_eight p hli Q hQ D hD hH (Or.inl hd))
  obtain ⟨c, ell, hc, hl, heq⟩ := binarySemidefinite_square_of_not_definite Q hQ hq hs hd
  refine ⟨ell, c • D, hl, smul_ne_zero hc hD, ?_⟩
  intro x y
  rw [hH, heq, smul_smul]
  congr 1
  ring


/-- The coprime reduction forces the corner form to have the same root as
the common square. This includes an identically zero corner form. -/
public theorem typeN_common_square_corner_dependent (p : TypeNParams)
    (hn : ¬ HasRankLe (typeNTensor p) 8)
    (ell : Fin 2 → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ) (hC : C ≠ 0)
    (hH : ∀ x y, typeNSchur (typeNCore p x y) = (x*ell 0+y*ell 1)^2 • C) :
    ell 0*p.f 2-ell 1*p.e 2 = 0 := by
  by_cases hd : p.e 2 ≠ 0 ∨ p.f 2 ≠ 0
  · have hli : LinearIndependent ℝ (typeNTensor p) := by
      by_contra hi
      exact hn (rankTwoLine_hasRankLe_eight_of_dependent_slices _ hi)
    let Q : ℝ × ℝ → ℝ := fun z ↦ (z.1*ell 0+z.2*ell 1)^2
    have hQ : IsBinaryQuadratic Q := by intro x y; dsimp [Q]; ring
    have hdiv : BinaryLinearDivides (p.e 2) (p.f 2) Q := by
      by_contra hdiv
      exact hn (typeN_definite_or_coprime_hasRankLe_eight p hli Q hQ C hC hH
        (Or.inr ⟨hd, hdiv⟩))
    obtain ⟨a,b,he⟩ := hdiv
    have hz := he (p.f 2) (-p.e 2)
    dsimp [Q] at hz
    have hzero : p.f 2*ell 0-p.e 2*ell 1 = 0 := by
      apply sq_eq_zero_iff.mp
      convert hz using 1 <;> ring
    nlinarith
  · push Not at hd
    simp [hd.1, hd.2]


/-- A nonzero binary form has an explicit invertible coordinate matrix
in which its value is the second coordinate. -/
public theorem typeN_exists_square_coordinates (ell : Fin 2 → ℝ) (hl : ell ≠ 0) :
    ∃ R : Matrix (Fin 2) (Fin 2) ℝ, R.det ≠ 0 ∧
      ∀ r l, (R 0 0*r+R 0 1*l)*ell 0+(R 1 0*r+R 1 1*l)*ell 1 = l := by
  by_cases h1 : ell 1 = 0
  · have h0 : ell 0 ≠ 0 := by
      intro h0
      apply hl
      ext i
      fin_cases i <;> simp [h0, h1]
    refine ⟨!![0, 1/ell 0; 1, 0], ?_, ?_⟩
    · simpa [Matrix.det_fin_two] using h0
    · intro r l
      simp [h1]
      field_simp
  · refine ⟨!![1, 0; -ell 0/ell 1, 1/ell 1], ?_, ?_⟩
    · simp [Matrix.det_fin_two, h1]
    · intro r l
      change (1*r+0*l)*ell 0+((-ell 0/ell 1)*r+(1/ell 1)*l)*ell 1 = l
      field_simp
      ring


/-- Reparametrize the reordered mode-2 tensor by an arbitrary slice matrix.
The first two coordinates of `typeNBorderOrder` are the non-compression slices. -/
public def typeNReparam (p : TypeNParams) (R : BorderMatrix4) : Tensor3 ℝ 4 4 4 :=
  fun k ↦ ∑ l, R k l • typeNBorderOrder p l

private theorem slice_coordinates_comp (R S : BorderMatrix4) (T : Tensor3 ℝ 4 4 4) :
    (fun k ↦ ∑ l, R k l • ∑ j, S l j • T j) =
      (fun k ↦ ∑ j, (R*S) k j • T j) := by
  funext k
  simp only [Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  simp only [← Finset.sum_smul, ← Matrix.mul_apply]

/-- Invertible slice reparametrization preserves every tensor rank bound.
This covers a `GL₂` matrix extended by the identity on the compression slices. -/
public theorem typeN_reparam_hasRankLe_iff (p : TypeNParams) (R : BorderMatrix4)
    (hR : R.det ≠ 0) (r : ℕ) :
    HasRankLe (typeNReparam p R) r ↔ HasRankLe (typeNTensor p) r := by
  constructor
  · intro h
    have hh := hasRankLe_slice_map R⁻¹ h
    change HasRankLe (fun k ↦ ∑ l, R⁻¹ k l • ∑ j, R l j • typeNBorderOrder p j) r at hh
    rw [slice_coordinates_comp, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)] at hh
    have hid : (fun k ↦ ∑ j, (1 : BorderMatrix4) k j • typeNBorderOrder p j) =
        typeNBorderOrder p := by
      funext k
      simp [Matrix.one_apply]
    rw [hid] at hh
    exact (typeN_borderOrder_rank_iff p r).mp hh
  · intro h
    exact hasRankLe_slice_map R ((typeN_borderOrder_rank_iff p r).mpr h)


/-- The exact residual transport obligation after the unconditional scalar
reductions. The premise concerns arbitrary cores with a common square and
its dependent corner; it is not supplied by the normalized square bounds. -/
public theorem typeN_hasRankLe_eight_of_common_square_transport (p : TypeNParams)
    (htransport : ∀ (ell : Fin 2 → ℝ) (C : Matrix (Fin 2) (Fin 2) ℝ),
      ell ≠ 0 → C ≠ 0 →
      (∀ x y, typeNSchur (typeNCore p x y) = (x*ell 0+y*ell 1)^2 • C) →
      ell 0*p.f 2-ell 1*p.e 2 = 0 → HasRankLe (typeNTensor p) 8) :
    HasRankLe (typeNTensor p) 8 := by
  by_contra hn
  obtain ⟨ell, C, hl, hC, hH⟩ := typeN_common_square_of_not_hasRankLe_eight p hn
  exact hn (htransport ell C hl hC hH (typeN_common_square_corner_dependent p hn ell C hC hH))


end Maxrank444.Real
