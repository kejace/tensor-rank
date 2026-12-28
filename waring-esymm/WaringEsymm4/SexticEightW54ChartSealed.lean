module

public import WaringEsymm4.SexticEightW54ChartClosure

/-!
Finite polynomial reduction and the coordinate rank obstruction for W54.
The polynomial-valued reduction has a proved congruence modulo the family ideal.
The coordinate maps have proved product-layer identities and rank bounds.

The realization identity
`toPoly 5 (multVar lam u v j p) = normalProduct lam u v j p`
is not established here. Identifying these coordinate maps with multiplication
in S/J still requires that identity; the coordinate rank bounds alone do not
complete that identification.
-/

@[expose] public section

namespace WaringEsymm4.SexticEightW54ChartSealed

open Finset MvPolynomial
open SexticEightCubicRigidity SexticEightW54Lefschetz SexticEightW54ChartClosure
open scoped BigOperators

noncomputable section

/-- A squarefree product of the six nonbinary variables. -/
def zSupport (F : Finset (Fin 6)) : S ℂ := ∏ i ∈ F, z i

/-- Reduction of a binary power on a fixed squarefree support.
The correction is binary, so this recursion produces standard polynomials. -/
def reduceSupport (lam : ℂ) (u v : Fin 6 → ℂ)
    (k b : ℕ) (F : Finset (Fin 6)) : S ℂ :=
  if F = ∅ ∨ b < 2 then y0 ^ k * y1 ^ b * zSupport F
  else C lam * reduceSupport lam u v (k + 2) (b - 2) F +
    y0 ^ k * y1 ^ (b - 2) * T lam * ∏ i ∈ F, s u v i
termination_by b

/-- Each recursive step uses precisely the common-factor support relation. -/
theorem reduceSupport_congr (lam : ℂ) (u v : Fin 6 → ℂ)
    (k b : ℕ) (F : Finset (Fin 6)) :
    reduceSupport lam u v k b F - y0 ^ k * y1 ^ b * zSupport F ∈
      familyIdeal lam u v := by
  rw [reduceSupport]
  split
  · simp only [sub_self, Ideal.zero_mem]
  · rename_i h
    have hb : 2 ≤ b := by omega
    have ih := reduceSupport_congr lam u v (k + 2) (b - 2) F
    have hs := y1_square_support_replacement lam u v F
    have h₁ := (familyIdeal lam u v).mul_mem_left (C lam) ih
    have h₂ := (familyIdeal lam u v).mul_mem_left (y0 ^ k * y1 ^ (b - 2)) hs
    have hp : y1 ^ b = y1 ^ (b - 2) * (y1 : S ℂ) ^ 2 := by
      rw [← pow_add, Nat.sub_add_cancel hb]
    convert (familyIdeal lam u v).sub_mem h₁ h₂ using 1
    simp only [zSupport, hp, pow_add, pow_two]
    ring
termination_by b

/-- The support of the z part of a seven-variable monomial. -/
def zPart (F : Finset (Fin 7)) : Finset (Fin 6) :=
  Finset.univ.filter fun i => i.succ ∈ F

/-- The exponent of the second binary variable in a squarefree monomial. -/
def yPart (F : Finset (Fin 7)) : ℕ := if 0 ∈ F then 1 else 0

/-- Multiplication of a standard support by one of the eight variables.
A repeated z is reduced by its diagonal quadric; binary powers on
nonempty supports are then reduced by the common-factor cubic. -/
def supportProduct (lam : ℂ) (u v : Fin 6 → ℂ)
    (j : Fin 8) (k b : ℕ) (F : Finset (Fin 6)) : S ℂ :=
  Fin.cases (reduceSupport lam u v (k + 1) b F)
    (fun j => Fin.cases (reduceSupport lam u v k (b + 1) F)
      (fun i => if i ∈ F then
        C (u i ^ 2) * reduceSupport lam u v (k + 2) b (F.erase i) +
        C (v i ^ 2) * reduceSupport lam u v k (b + 2) (F.erase i)
      else reduceSupport lam u v k b (insert i F)) j) j

/-- Polynomial congruence for every support, including binary inputs. -/
theorem supportProduct_congr (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0)
    (j : Fin 8) (k b : ℕ) (F : Finset (Fin 6)) :
    supportProduct lam u v j k b F - X j * (y0 ^ k * y1 ^ b * zSupport F) ∈
      familyIdeal lam u v := by
  let I := familyIdeal lam u v
  have hr (k b F) :
      Ideal.Quotient.mk I (reduceSupport lam u v k b F) =
        Ideal.Quotient.mk I (y0 ^ k * y1 ^ b * zSupport F) :=
    (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr (reduceSupport_congr lam u v k b F)
  change supportProduct lam u v j k b F - X j * (y0 ^ k * y1 ^ b * zSupport F) ∈ I
  apply (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mp
  induction j using Fin.cases with
  | zero =>
    simp only [supportProduct, Fin.cases_zero, hr, y0, map_mul, pow_succ]
    ring
  | succ j =>
    induction j using Fin.cases with
    | zero =>
      change Ideal.Quotient.mk I (reduceSupport lam u v k (b + 1) F) =
        Ideal.Quotient.mk I (X 1 * (y0 ^ k * y1 ^ b * zSupport F))
      rw [hr]
      simp only [y1, pow_succ, map_mul]
      ring
    | succ i =>
      by_cases hi : i ∈ F
      · have hf : zSupport F = z i * zSupport (F.erase i) := by
          simp only [zSupport]
          exact (mul_prod_erase _ _ hi).symm
        have hq : Ideal.Quotient.mk I (z i ^ 2) =
            Ideal.Quotient.mk I (C (u i ^ 2) * y0 ^ 2 + C (v i ^ 2) * y1 ^ 2) :=
          (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr
            (square_replacement lam u v huv i)
        have hx : (X i.succ.succ : S ℂ) = z i := rfl
        simp only [supportProduct, Fin.cases_succ, ite_eq_left hi, hx, map_add,
          map_mul, hr, hf, pow_add]
        calc
          _ = (Ideal.Quotient.mk I (z i)) ^ 2 *
              (Ideal.Quotient.mk I (y0 ^ k) * Ideal.Quotient.mk I (y1 ^ b) *
                Ideal.Quotient.mk I (zSupport (F.erase i))) := by
            rw [← map_pow, hq, map_add, map_mul, map_mul, map_pow, map_pow]
            ring
          _ = _ := by ring
      · have hx : (X i.succ.succ : S ℂ) = z i := rfl
        simp only [supportProduct, Fin.cases_succ, ite_eq_right hi, hr, hx,
          zSupport, prod_insert hi, map_mul]
        ring

/-- Polynomial-valued multiplication on all 102 standard quartic coordinates. -/
def normalProduct (lam : ℂ) (u v : Fin 6 → ℂ) (j : Fin 8) :
    StdPoly 4 →ₗ[ℂ] S ℂ where
  toFun p :=
    (∑ k : Fin 5, ∑ M : Mon7 (4 - k.val),
      p.1 k M • supportProduct lam u v j k.val (yPart M.val) (zPart M.val)) +
    ∑ b : Fin 3, p.2 b • supportProduct lam u v j (4 - (b.val + 2)) (b.val + 2) ∅
  map_add' p q := by simp [add_smul, sum_add_distrib]; abel
  map_smul' c p := by
    simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_smul,
      smul_add, Finset.smul_sum, RingHom.id_apply, smul_eq_mul]

/-- Splitting the seven-variable support separates the binary variable. -/
theorem subsetPoly_split (F : Finset (Fin 7)) :
    subsetPoly F = y1 ^ yPart F * zSupport (zPart F) := by
  classical
  rw [subsetPoly, ← Fintype.prod_ite_mem, Fin.prod_univ_succ]
  simp only [zSupport, zPart, prod_filter]
  have hz (i : Fin 6) : (X i.succ.succ : S ℂ) = z i := rfl
  simp only [hz]
  by_cases h : 0 ∈ F <;> simp [yPart, h, y1]

set_option maxRecDepth 4096 in
/-- The finite polynomial formula agrees with variable multiplication in S/J. -/
theorem normalProduct_congr (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (p : StdPoly 4) (j : Fin 8) :
    normalProduct lam u v j p - X j * toPoly 4 p ∈ familyIdeal lam u v := by
  let I := familyIdeal lam u v
  have hs (k b F) : Ideal.Quotient.mk I (supportProduct lam u v j k b F) =
      Ideal.Quotient.mk I (X j * (y0 ^ k * y1 ^ b * zSupport F)) :=
    (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mpr
      (supportProduct_congr lam u v huv j k b F)
  change normalProduct lam u v j p - X j * toPoly 4 p ∈ I
  apply (Ideal.Quotient.mk_eq_mk_iff_sub_mem _ _).mp
  simp only [normalProduct, LinearMap.coe_mk, AddHom.coe_mk, toPoly,
    squarefreePoly, map_add, map_sum, smul_eq_C_mul, map_mul, hs,
    subsetPoly_split, zSupport, prod_empty, mul_one, mul_add, mul_sum]
  congr 1
  · apply sum_congr rfl
    intro k _
    apply sum_congr rfl
    intro M _
    ring
  · apply sum_congr rfl
    intro b _
    ring

/-- Exponent vector of a standard adic monomial. -/
def adicExponent (k : ℕ) (F : Finset (Fin 7)) : Fin 8 →₀ ℕ :=
  Finsupp.single 0 k + ∑ j ∈ F, Finsupp.single j.succ 1

/-- Extract a homogeneous squarefree support after fixing the y₀ exponent. -/
def extractLayer (k : ℕ) : S ℂ →ₗ[ℂ] SqFree7 (5 - k) where
  toFun p M := lcoeff ℂ (adicExponent k M.val) p
  map_add' p q := by ext M; exact map_add (lcoeff ℂ _) p q
  map_smul' c p := by ext M; exact map_smul (lcoeff ℂ _) c p

/-- The first three output layers, followed by the finite normal-form coefficients. -/
def productLayer (lam : ℂ) (u v : Fin 6 → ℂ) (j : Fin 8)
    (k : Fin 6) : StdPoly 4 →ₗ[ℂ] SqFree7 (5 - k.val) := by
  rcases k with ⟨k, hk⟩
  match k with
  | 0 => exact Fin.cases 0 (fun i =>
      (SexticEightW54Lefschetz.mulVar (k := 4) i).comp (layer 4 0)) j
  | 1 => exact Fin.cases (layer 4 0) (fun i =>
      (SexticEightW54Lefschetz.mulVar (k := 3) i).comp (layer 4 1)) j
  | 2 => exact Fin.cases (layer 4 1) (fun i =>
      (SexticEightW54Lefschetz.mulVar (k := 2) i).comp (layer 4 2) +
        parameters lam u v i • (delVar (k := 3) i).comp (layer 4 0)) j
  | k + 3 => exact (extractLayer (k + 3)).comp (normalProduct lam u v j)

/-- Concrete finite multiplication on standard quartic coordinates. -/
def multVar (lam : ℂ) (u v : Fin 6 → ℂ) (j : Fin 8) :
    StdPoly 4 →ₗ[ℂ] StdPoly 5 where
  toFun p := (fun k => productLayer lam u v j k p,
    fun b => lcoeff ℂ (Finsupp.single 0 (5 - (b.val + 2)) +
      Finsupp.single 1 (b.val + 2)) (normalProduct lam u v j p))
  map_add' p q := by
    apply Prod.ext
    · funext k; exact map_add _ p q
    · funext b; exact map_add ((lcoeff ℂ _).comp (normalProduct lam u v j)) p q
  map_smul' c p := by
    apply Prod.ext
    · funext k; exact map_smul _ c p
    · funext b; exact map_smul ((lcoeff ℂ _).comp (normalProduct lam u v j)) c p

/-- The complete squarefree syzygy image for the concrete variable maps. -/
def syzygyImage (lam : ℂ) (u v : Fin 6 → ℂ)
    (F : Submodule ℂ (StdPoly 4)) : Submodule ℂ (StdPoly 5) :=
  relationSpace (fun j => (multVar lam u v j).comp F.subtype) (sf 4)

private theorem slotMult_sourceTuple {V W : Type*}
    [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
    (m : Fin 8 → V →ₗ[ℂ] W) (g0 : V) (g : Fin 7 → V) :
    slotMult m (sourceTuple g0 g) = m 0 g0 + ∑ j, m j.succ (g j) := by
  change (∑ j, m j (sourceTuple g0 g j)) = _
  rw [Fin.sum_univ_succ]
  rfl

/-- W54 Lemma A: the squarefree and cubic product layers. -/
theorem multVar_productLayers (lam : ℂ) (u v : Fin 6 → ℂ)
    (F : Submodule ℂ (StdPoly 4)) :
    ProductLayers (fun j => (multVar lam u v j).comp F.subtype) (sf 4) (layer 5 2)
      ((layer 4 0).comp F.subtype) ((layer 4 1).comp F.subtype)
      ((layer 4 2).comp F.subtype) (parameters lam u v) := by
  constructor
  · intro g0 g
    apply Prod.ext
    · change layer 5 0 _ = _
      simp only [slotMult_sourceTuple, map_add, map_sum]
      simp [layer, multVar, productLayer]
    · change layer 5 1 _ = _
      simp only [slotMult_sourceTuple, map_add, map_sum]
      simp [layer, multVar, productLayer]
  · intro g0 g
    simp only [slotMult_sourceTuple, map_add, map_sum]
    simp [layer, multVar, productLayer, jointLayer]

/-- Unconditional coordinate rank bound for the concrete product maps. -/
theorem w54_m4_32_chart_finrank_ge_18 (lam : ℂ) (u v : Fin 6 → ℂ)
    (F : Submodule ℂ (StdPoly 4))
    (hH1 : Module.finrank ℂ F = 36)
    (hH2 : Function.Injective ((sf 3).comp F.subtype))
    (hH3 : ∀ f : F, raiseSquare8 3 (sf 3 f) = 0) :
    18 ≤ Module.finrank ℂ (syzygyImage lam u v F) := by
  exact standard_chart_finrank_ge_18_of_products F (multVar lam u v)
    (parameters lam u v) hH1 hH2 hH3 (multVar_productLayers lam u v F)

/-- The corresponding chart contradiction. -/
theorem w54_m4_32_chart_excluded (lam : ℂ) (u v : Fin 6 → ℂ)
    (F : Submodule ℂ (StdPoly 4))
    (hH1 : Module.finrank ℂ F = 36)
    (hH2 : Function.Injective ((sf 3).comp F.subtype))
    (hH3 : ∀ f : F, raiseSquare8 3 (sf 3 f) = 0)
    (hH4 : Module.finrank ℂ (syzygyImage lam u v F) ≤ 17) : False := by
  have h := w54_m4_32_chart_finrank_ge_18 lam u v F hH1 hH2 hH3
  omega

end

end WaringEsymm4.SexticEightW54ChartSealed
