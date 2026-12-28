module

public import Mathlib.Data.Fin.Tuple.NatAntidiagonal
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.RingTheory.Ideal.Quotient.Defs
public import Mathlib.Tactic.LinearCombination

@[expose] public section

/-!
# W49: finite chart certificates and polynomial identities

The exponent convention is `(y₀,y₁,z₀,…,z₅)`. The finite certificates use
all degree-d exponent tuples, rather than an assumed numerical table.
The polynomial identities hold over any commutative coefficient ring.

This file establishes the weight and counting certificates and the
square-ideal and homogeneity assertions for the displayed cubic family,
its parameter uniqueness, and the scalar rigidity step of section 3.3.
It does not yet establish the classification of arbitrary marked spaces
or the all-degree quotient-module decomposition (3.7).
-/

namespace WaringEsymm4.SexticEightCubicRigidity

/-- Exponents in the eight-variable polynomial ring. -/
def Exponent := Fin 8 → ℕ

/-- All monomials of a fixed total degree. -/
def degreeMonomials (d : ℕ) : Finset Exponent :=
  Finset.Nat.antidiagonalTuple 8 d

/-- The six z coordinates, disjoint from coordinates zero and one. -/
def zIndex (i : Fin 6) : Fin 8 := ⟨i.val + 2, by omega⟩

/-- Standardness for the monomial ideal `(zᵢ²,y₁²zᵢ)`. -/
def standard (a : Exponent) : Prop :=
  (∀ i : Fin 6, a (zIndex i) ≤ 1) ∧
    (2 ≤ a 1 → ∀ i : Fin 6, a (zIndex i) = 0)

instance (a : Exponent) : Decidable (standard a) := by
  unfold standard
  infer_instance

/-- Membership in the square ideal at the level of monomials. -/
def nonsquarefree (a : Exponent) : Prop := ∃ i : Fin 8, 2 ≤ a i

instance (a : Exponent) : Decidable (nonsquarefree a) := by
  exact @Fintype.decidableExistsFintype (Fin 8) (fun i => 2 ≤ a i)
    (fun i => Nat.decLe 2 (a i)) inferInstance

/-- The actual standard nonsquarefree monomials in degree d. -/
def N (d : ℕ) : Finset Exponent :=
  (degreeMonomials d).filter fun a => standard a ∧ nonsquarefree a

/-- The nonstandard monomials in degree d. -/
def nonstandardMonomials (d : ℕ) : Finset Exponent :=
  (degreeMonomials d).filter fun a => ¬standard a

/-- The squarefree monomials in degree d. -/
def squarefree (d : ℕ) : Finset Exponent :=
  (degreeMonomials d).filter fun a => ¬nonsquarefree a

/-- The separating weight `(1,2,4,4,4,4,4,4)`. -/
def weight (a : Exponent) : ℕ :=
  a 0 + 2 * a 1 + 4 * ∑ i : Fin 6, a (zIndex i)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Exact cubic weight extrema, including witnesses at both endpoints. -/
theorem w49_weight_separates_cubics :
    (N 3).sup weight = 6 ∧ ((nonstandardMonomials 3).image weight).min = (8 : WithTop ℕ) ∧
      (6 : ℕ) < 8 := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Exact standard nonsquarefree counts in degrees three through seven. -/
theorem w49_standard_counts :
    (N 3).card = 10 ∧ (N 4).card = 32 ∧ (N 5).card = 68 ∧
      (N 6).card = 104 ∧ (N 7).card = 126 := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- Exact weight extrema for the four higher-degree separation tests. -/
theorem w49_higher_weight_extrema :
    (N 4).sup weight = 10 ∧ ((squarefree 4).image weight).min = (11 : WithTop ℕ) ∧
    (N 5).sup weight = 14 ∧ ((squarefree 5).image weight).min = (15 : WithTop ℕ) ∧
    (N 6).sup weight = 18 ∧ ((squarefree 6).image weight).min = (19 : WithTop ℕ) ∧
    (N 7).sup weight = 22 ∧ ((squarefree 7).image weight).min = (23 : WithTop ℕ) := by
  decide +kernel

/-- Strict separation from squarefree monomials in every audited higher degree. -/
theorem w49_higher_weight_separation :
    (((N 4).sup weight : ℕ) : WithTop ℕ) < ((squarefree 4).image weight).min ∧
    (((N 5).sup weight : ℕ) : WithTop ℕ) < ((squarefree 5).image weight).min ∧
    (((N 6).sup weight : ℕ) : WithTop ℕ) < ((squarefree 6).image weight).min ∧
    (((N 7).sup weight : ℕ) : WithTop ℕ) < ((squarefree 7).image weight).min := by
  obtain ⟨a, b, c, d, e, f, h, j⟩ := w49_higher_weight_extrema
  rw [a, b, c, d, e, f, h, j]
  decide

/-- The z coordinates avoid the first binary coordinate. -/
@[simp] theorem zIndex_ne_zero (i : Fin 6) : zIndex i ≠ 0 := by
  intro h
  have he := congrArg Fin.val h
  change i.val + 2 = 0 at he
  omega

/-- The z coordinates avoid the second binary coordinate. -/
@[simp] theorem zIndex_ne_one (i : Fin 6) : zIndex i ≠ 1 := by
  intro h
  have he := congrArg Fin.val h
  change i.val + 2 = 1 at he
  omega

noncomputable section

open MvPolynomial

variable {K : Type*} [CommRing K]

/-- The ambient polynomial ring, with the requested eight coordinates. -/
abbrev S (K : Type*) [CommRing K] := MvPolynomial (Fin 8) K

/-- First binary variable. -/
def y0 : S K := X 0

/-- Second binary variable. -/
def y1 : S K := X 1

/-- The six remaining variables. -/
def z (i : Fin 6) : S K := X (zIndex i)

/-- The binary linear form attached to index i. -/
def s (u v : Fin 6 → K) (i : Fin 6) : S K :=
  C (u i) * y0 + C (v i) * y1

/-- The common binary quadratic factor. -/
def T (lam : K) : S K := y1 ^ 2 - C lam * y0 ^ 2

/-- The six forced quadratic relations. -/
def q (u v : Fin 6 → K) (i : Fin 6) : S K := z i ^ 2 - s u v i ^ 2

/-- The six cubic relations with the common binary factor. -/
def g (lam : K) (u v : Fin 6 → K) (i : Fin 6) : S K :=
  T lam * (z i - s u v i)

/-- Coordinates centered at the prescribed binary linear forms. -/
def w (u v : Fin 6 → K) (i : Fin 6) : S K := z i - s u v i

/-- The square ideal Q. -/
def squareIdeal (K : Type*) [CommRing K] : Ideal (S K) :=
  Ideal.span (Set.range fun j : Fin 8 => (X j : S K) ^ 2)

/-- Full expansion, retaining the potentially squarefree cross-term. -/
theorem q_expansion (u v : Fin 6 → K) (i : Fin 6) :
    q u v i = z i ^ 2 - C (u i ^ 2) * y0 ^ 2 - C (v i ^ 2) * y1 ^ 2 -
      C (2 * u i * v i) * y0 * y1 := by
  simp only [q, s, map_mul, map_pow, map_ofNat]
  ring

/-- The equation uᵢvᵢ=0 removes precisely the squarefree cross-term. -/
theorem q_diagonal (u v : Fin 6 → K) (i : Fin 6) (huv : u i * v i = 0) :
    q u v i = z i ^ 2 - C (u i ^ 2) * y0 ^ 2 - C (v i ^ 2) * y1 ^ 2 := by
  rw [q_expansion, mul_assoc (2 : K), huv]
  simp

/-- Every coordinate square is a generator of Q. -/
theorem square_mem_Q (j : Fin 8) : (X j : S K) ^ 2 ∈ squareIdeal K := by
  exact Ideal.subset_span (Set.mem_range_self j)

/-- Each diagonal quadric lies in Q, over any commutative ring. -/
theorem q_mem_Q (u v : Fin 6 → K) (i : Fin 6) (huv : u i * v i = 0) :
    q u v i ∈ squareIdeal K := by
  rw [q_diagonal u v i huv]
  exact (squareIdeal K).sub_mem
    ((squareIdeal K).sub_mem (square_mem_Q (zIndex i))
      ((squareIdeal K).mul_mem_left _ (square_mem_Q 0)))
    ((squareIdeal K).mul_mem_left _ (square_mem_Q 1))

/-- The common binary quadratic already lies in Q. -/
theorem T_mem_Q (lam : K) : T lam ∈ squareIdeal K := by
  exact (squareIdeal K).sub_mem (square_mem_Q 1)
    ((squareIdeal K).mul_mem_left _ (square_mem_Q 0))

/-- Cubics gᵢ lie in Q without any equations on u and v. -/
theorem g_mem_Q (lam : K) (u v : Fin 6 → K) (i : Fin 6) :
    g lam u v i ∈ squareIdeal K := by
  exact (squareIdeal K).mul_mem_right _ (T_mem_Q lam)

/-- Every variable multiple of qᵢ lies in Q. -/
theorem X_mul_q_mem_Q (u v : Fin 6 → K) (i : Fin 6)
    (huv : u i * v i = 0) (j : Fin 8) :
    X j * q u v i ∈ squareIdeal K := by
  exact (squareIdeal K).mul_mem_left _ (q_mem_Q u v i huv)

/-- The six binary linear forms have degree one. -/
theorem s_homogeneous (u v : Fin 6 → K) (i : Fin 6) :
    (s u v i).IsHomogeneous 1 := by
  exact ((isHomogeneous_X K 0).C_mul _).add ((isHomogeneous_X K 1).C_mul _)

/-- The common binary factor has degree two. -/
theorem T_homogeneous (lam : K) : (T lam).IsHomogeneous 2 := by
  exact (isHomogeneous_X_pow 1 2).sub ((isHomogeneous_X_pow 0 2).C_mul lam)

/-- The six quadrics are homogeneous, irrespective of the parameter equations. -/
theorem q_homogeneous (u v : Fin 6 → K) (i : Fin 6) :
    (q u v i).IsHomogeneous 2 := by
  exact (isHomogeneous_X_pow (zIndex i) 2).sub ((s_homogeneous u v i).pow 2)

/-- The translated variables retain degree one. -/
theorem w_homogeneous (u v : Fin 6 → K) (i : Fin 6) :
    (w u v i).IsHomogeneous 1 := by
  exact (isHomogeneous_X K (zIndex i)).sub (s_homogeneous u v i)

/-- The six common-factor relations have degree three. -/
theorem g_homogeneous (lam : K) (u v : Fin 6 → K) (i : Fin 6) :
    (g lam u v i).IsHomogeneous 3 := by
  exact (T_homogeneous lam).mul (w_homogeneous u v i)

/-- The 48 variable multiples of the quadrics have degree three. -/
theorem X_mul_q_homogeneous (u v : Fin 6 → K) (i : Fin 6) (j : Fin 8) :
    (X j * q u v i).IsHomogeneous 3 := by
  exact (isHomogeneous_X K j).mul (q_homogeneous u v i)

/-- The cubic family as a K-linear subspace. -/
def cubicSpace (lam : K) (u v : Fin 6 → K) : Submodule K (S K) :=
  Submodule.span K
    (Set.range (fun ji : Fin 8 × Fin 6 => X ji.1 * q u v ji.2) ∪
      Set.range (g lam u v))

/-- The ideal J, which also has quadratic generators. -/
def familyIdeal (lam : K) (u v : Fin 6 → K) : Ideal (S K) :=
  Ideal.span (Set.range (q u v) ∪ Set.range (g lam u v))

/-- The cubic family is contained in the square ideal. -/
theorem cubicSpace_le_Q (lam : K) (u v : Fin 6 → K)
    (huv : ∀ i, u i * v i = 0) :
    cubicSpace lam u v ≤ (squareIdeal K).restrictScalars K := by
  refine Submodule.span_le.mpr ?_
  rintro p (⟨⟨j, i⟩, rfl⟩ | ⟨i, rfl⟩)
  · exact X_mul_q_mem_Q u v i (huv i) j
  · exact g_mem_Q lam u v i

/-- Every element of the cubic family is homogeneous of degree three. -/
theorem cubicSpace_le_homogeneous (lam : K) (u v : Fin 6 → K) :
    cubicSpace lam u v ≤ homogeneousSubmodule (Fin 8) K 3 := by
  refine Submodule.span_le.mpr ?_
  rintro p (⟨⟨j, i⟩, rfl⟩ | ⟨i, rfl⟩)
  · exact X_mul_q_homogeneous u v i j
  · exact g_homogeneous lam u v i

/-- In fact the entire quadratic-generated ideal is contained in Q. -/
theorem familyIdeal_le_Q (lam : K) (u v : Fin 6 → K)
    (huv : ∀ i, u i * v i = 0) : familyIdeal lam u v ≤ squareIdeal K := by
  refine Ideal.span_le.mpr ?_
  rintro p (⟨i, rfl⟩ | ⟨i, rfl⟩)
  · exact q_mem_Q u v i (huv i)
  · exact g_mem_Q lam u v i

/-- The quadratic relation in translated coordinates, before quotienting. -/
theorem translated_quadratic (u v : Fin 6 → K) (i : Fin 6) :
    w u v i ^ 2 + 2 * s u v i * w u v i = q u v i := by
  unfold w q
  ring

/-- The cubic relation in translated coordinates, before quotienting. -/
theorem translated_cubic (lam : K) (u v : Fin 6 → K) (i : Fin 6) :
    T lam * w u v i = g lam u v i := by
  rfl

/-- The elementary quartic identity used in section 3.3 of W49. -/
theorem quartic_overlap (lam : K) (u v : Fin 6 → K) (i : Fin 6)
    (a d : K) :
    (z i + s u v i) * g lam u v i -
        T lam * (z i ^ 2 - C a * y0 ^ 2 - C d * y1 ^ 2) =
      T lam * (C a * y0 ^ 2 + C d * y1 ^ 2 - s u v i ^ 2) := by
  unfold g
  ring

/-- The translated-coordinate presentation of the same ideal. -/
def centeredIdeal (lam : K) (u v : Fin 6 → K) : Ideal (S K) :=
  Ideal.span
    (Set.range (fun i => w u v i ^ 2 + 2 * s u v i * w u v i) ∪
      Set.range (fun i => T lam * w u v i))

/-- Changing to w coordinates gives exactly the displayed relations in (3.7). -/
theorem centeredIdeal_eq (lam : K) (u v : Fin 6 → K) :
    centeredIdeal lam u v = familyIdeal lam u v := by
  simp only [centeredIdeal, translated_quadratic, translated_cubic, familyIdeal]

/-- The common binary factor is nonzero for every parameter value. -/
theorem T_ne_zero [Nontrivial K] (lam : K) : T lam ≠ 0 := by
  intro h
  have he := congrArg (eval fun j : Fin 8 => if j = 1 then (1 : K) else 0) h
  simp [T, y0, y1] at he

/-- Section 3.3: a zero binary quartic forces both squares and uᵢvᵢ=0.
The hypotheses here are polynomial equalities; no coefficient conclusion
is assumed. Evaluating the resulting binary quadratic at (1,0), (0,1),
and (1,1) recovers its three coefficients. -/
theorem diagonal_coefficients_forced [IsDomain K] [CharZero K]
    (lam : K) (u v : Fin 6 → K) (i : Fin 6) (a d : K)
    (h : T lam * (C a * y0 ^ 2 + C d * y1 ^ 2 - s u v i ^ 2) = 0) :
    a = u i ^ 2 ∧ d = v i ^ 2 ∧ u i * v i = 0 := by
  have hz := (mul_eq_zero.mp h).resolve_left (T_ne_zero lam)
  have he0 := congrArg (eval fun j : Fin 8 => if j = 0 then (1 : K) else 0) hz
  have he1 := congrArg (eval fun j : Fin 8 => if j = 1 then (1 : K) else 0) hz
  have he2 := congrArg
    (eval fun j : Fin 8 => if j = 0 ∨ j = 1 then (1 : K) else 0) hz
  have ha : a = u i ^ 2 := sub_eq_zero.mp (by simpa [s, y0, y1] using he0)
  have hd : d = v i ^ 2 := sub_eq_zero.mp (by simpa [s, y0, y1] using he1)
  have hb : a + d - (u i + v i) ^ 2 = 0 := by
    simpa [s, y0, y1] using he2
  have hsq : u i ^ 2 + v i ^ 2 - (u i + v i) ^ 2 = -(2 * (u i * v i)) := by
    ring
  rw [ha, hd, hsq] at hb
  exact ⟨ha, hd, (mul_eq_zero.mp (neg_eq_zero.mp hb)).resolve_left two_ne_zero⟩

/-- The quartic overlap from the report implies its asserted scalar equations. -/
theorem quartic_overlap_forces_parameters [IsDomain K] [CharZero K]
    (lam : K) (u v : Fin 6 → K) (i : Fin 6) (a d : K)
    (h : (z i + s u v i) * g lam u v i -
      T lam * (z i ^ 2 - C a * y0 ^ 2 - C d * y1 ^ 2) = 0) :
    a = u i ^ 2 ∧ d = v i ^ 2 ∧ u i * v i = 0 := by
  rw [quartic_overlap] at h
  exact diagonal_coefficients_forced lam u v i a d h

/-- The common-factor cubic family determines all thirteen parameters.
This is injectivity of the displayed parametrization, rather than an
existence assertion for an arbitrary marked cubic space. -/
theorem parameters_unique (lam lam' : K) (u v u' v' : Fin 6 → K)
    (h : ∀ i, g lam u v i = g lam' u' v' i) :
    lam = lam' ∧ u = u' ∧ v = v' := by
  have he0 (i : Fin 6) : lam * u i = lam' * u' i := by
    have he := congrArg (eval fun j : Fin 8 => if j = 0 then (1 : K) else 0) (h i)
    simpa [g, T, s, z, y0, y1] using he
  have heZ (i : Fin 6) : -lam * (1 - u i) = -lam' * (1 - u' i) := by
    have he := congrArg (eval fun j : Fin 8 => if j = 1 then (0 : K) else 1) (h i)
    simpa [g, T, s, z, y0, y1] using he
  have hlam : lam = lam' := by
    have ha := he0 0
    have hb := heZ 0
    linear_combination ha - hb
  have hv (i : Fin 6) : v i = v' i := by
    have he := congrArg (eval fun j : Fin 8 => if j = 1 then (1 : K) else 0) (h i)
    simpa [g, T, s, z, y0, y1] using he
  have hu (i : Fin 6) : u i = u' i := by
    have he := congrArg
      (eval fun j : Fin 8 => if j = 0 ∨ j = 1 then (1 : K) else 0) (h i)
    have hb : (1 - lam') * -(u i + v' i) = (1 - lam') * -(u' i + v' i) := by
      simpa [g, T, s, z, y0, y1, hlam, hv i] using he
    have ha : lam' * u i = lam' * u' i := by
      simpa only [hlam] using he0 i
    linear_combination ha - hb
  exact ⟨hlam, funext hu, funext hv⟩

/-- The base ring R₀ of the proposed module normal form. -/
abbrev R0 (K : Type*) [CommRing K] := MvPolynomial (Fin 2) K

/-- The binary relation, now in the actual two-variable coefficient ring. -/
def binaryT (lam : K) : R0 K := X 1 ^ 2 - C lam * X 0 ^ 2

/-- The principal ideal used in the nonempty-support summands. -/
def binaryTorsionIdeal (lam : K) : Ideal (R0 K) := Ideal.span {binaryT lam}

/-- Indices for precisely the 63 nonempty squarefree w monomials. -/
abbrev NonemptySupport := {F : Finset (Fin 6) // F.Nonempty}

/-- The module on the right side of (3.7), before constructing an equivalence.
No quotient-basis or injectivity assertion is part of this definition. -/
abbrev normalFormModule (lam : K) :=
  R0 K × (NonemptySupport →₀ (R0 K ⧸ binaryTorsionIdeal lam))

end

end WaringEsymm4.SexticEightCubicRigidity




