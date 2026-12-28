module

public import WaringEsymm4.QuinticGraphLemma
public import WaringEsymm4.QModuleMacaulayGrowth
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Algebraic prerequisites for the unconditional quintic endpoint

This file is incomplete: it does not assert the unconditional border-rank
lower bound. In particular, no border-apolar ideal is extracted here.

The audited W6 argument uses M₃ ≤ 6, not M₃ ≤ 1. Its cubic apolar
Hilbert value is 15. The graph lemma already available in the repository
counts exponent patterns; its identification with monomial Hilbert values
and the passage from a border decomposition to an apolar ideal remain
separate proof obligations.

Remaining obligations for the endpoint:
* Extract compatible homogeneous apolar ideal pieces with the generic
  21-point Hilbert function from a coefficientwise border decomposition.
* Certify the cubic apolar rank 15 and the relevant homogeneous dimensions.
* Preserve Hilbert functions under initial degeneration of I ∩ Q, and
  identify the resulting Q-module Hilbert values with survivor counts.
* Prove that degree-six survivors are counted by the ten-pattern expression
  P6 of the cubic survivor graph. The graph-growth theorem below retains
  that expression as a hypothesis.
* Establish saturation Hilbert comparison, degree-five stabilization,
  and apolarity transfer to the saturated ideal.
* Construct a regular diagonal quadric and establish the Hilbert difference
  inequalities whose numerical consequence is proved below.

None of these missing implications is assumed as an endpoint theorem.
-/

@[expose] public section

namespace WaringEsymm4.QuinticAlgebraic

open QModule

/-- Saturation of an exponent set by the homogeneous maximal ideal.
Membership means that every sufficiently long monomial multiple is removed. -/
def saturatedExponents {n : ℕ} (L : Set (Monomial n)) : Set (Monomial n) :=
  {u | ∃ N, ∀ v : Monomial n, N ≤ degree v → u + v ∈ L}

/-- The exponent vector of a single variable. -/
def variableExponent {n : ℕ} (i : Fin n) : Monomial n :=
  fun j => if j = i then 1 else 0

/-- The cubic associated with the directed arc i → j. -/
def arcExponent (i j : Fin 6) : Monomial 6 :=
  variableExponent i + variableExponent i + variableExponent j

/-- The square attached to a vertex. -/
def squareExponent {n : ℕ} (i : Fin n) : Monomial n :=
  variableExponent i + variableExponent i

/-- The variable exponent has degree one. -/
theorem degree_variableExponent {n : ℕ} (i : Fin n) :
    degree (variableExponent i) = 1 := by
  simp [degree, variableExponent]

/-- Degree is additive under monomial multiplication. -/
theorem degree_add {n : ℕ} (u v : Monomial n) :
    degree (u + v) = degree u + degree v :=
  Finset.sum_add_distrib

/-- Every coordinate is at most the total degree. -/
theorem coordinate_le_degree {n : ℕ} (u : Monomial n) (i : Fin n) :
    u i ≤ degree u :=
  Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)

/-- The square generators have degree two. -/
theorem degree_squareExponent {n : ℕ} (i : Fin n) :
    degree (squareExponent i) = 2 := by
  simp [squareExponent, degree_add, degree_variableExponent]

/-- Arc exponents have degree three. -/
theorem degree_arcExponent (i j : Fin 6) : degree (arcExponent i j) = 3 := by
  simp [arcExponent, degree_add, degree_variableExponent]

/-- Increasing the removed exponent set increases its saturation. -/
theorem saturatedExponents_mono {n : ℕ} {L K : Set (Monomial n)}
    (h : L ⊆ K) : saturatedExponents L ⊆ saturatedExponents K :=
  fun _ ⟨N, hN⟩ => ⟨N, fun v hv => h (hN v hv)⟩

/-- A degree-zero monomial is the constant monomial. -/
theorem eq_zero_of_degree_zero {n : ℕ} {u : Monomial n}
    (h : degree u = 0) : u = 0 :=
  funext fun i => Nat.eq_zero_of_le_zero ((coordinate_le_degree u i).trans h.le)

/-- An upper-closed exponent set is contained in its saturation. -/
theorem subset_saturatedExponents {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) : L ⊆ saturatedExponents L :=
  fun u hu => ⟨0, fun v _ => hL hu (fun i => Nat.le_add_right (u i) (v i))⟩

/-- Saturation preserves closure under monomial multiplication. -/
theorem saturatedExponents_upperClosed {n : ℕ} (L : Set (Monomial n))
    (hL : UpperClosed L) : UpperClosed (saturatedExponents L) :=
  fun _ _ ⟨N, hN⟩ huv =>
    ⟨N, fun v hv => hL (hN v hv) (fun i => Nat.add_le_add_right (huv i) (v i))⟩

/-- Intersecting with an exponent set containing all sufficiently large
monomials does not change saturation. This is the exponent-set version of
W6's identity (I ∩ Q)ˢᵃᵗ = Iˢᵃᵗ. -/
theorem saturatedExponents_inter {n : ℕ} (L T : Set (Monomial n))
    (B : ℕ) (hT : ∀ u, B ≤ degree u → u ∈ T) :
    saturatedExponents (L ∩ T) = saturatedExponents L :=
  Set.Subset.antisymm
    (saturatedExponents_mono Set.inter_subset_left)
    (fun u ⟨N, hN⟩ => ⟨max N B, fun v hv =>
      ⟨hN v ((le_max_left N B).trans hv),
       hT (u + v) ((le_max_right N B).trans
         (hv.trans (by omega : degree v ≤ degree u + degree v)) |>.trans
           (degree_add u v).symm.le)⟩⟩)

/-- A positive-degree monomial is divisible by some variable. -/
theorem exists_variable_le {n : ℕ} (v : Monomial n) (hv : 1 ≤ degree v) :
    ∃ j, variableExponent j ≤ v :=
  match Finset.sum_pos_iff.mp
      (show 0 < ∑ i : Fin n, v i from Nat.lt_of_succ_le hv) with
  | ⟨j, _, hj⟩ => ⟨j, fun i =>
      if h : i = j then (by simpa [variableExponent, h] using Nat.succ_le_of_lt hj)
      else (by simp [variableExponent, h])⟩

/-- If all variable multiples of a square are removed, that square is
in the saturation. -/
theorem square_mem_saturation (L : Set (Monomial 6)) (hL : UpperClosed L)
    (i : Fin 6) (hi : ∀ j, arcExponent i j ∈ L) :
    squareExponent i ∈ saturatedExponents L :=
  ⟨1, fun v hv =>
    match exists_variable_le v hv with
    | ⟨j, hj⟩ => hL (hi j)
        (fun k => Nat.add_le_add_left (hj k) (squareExponent i k))⟩

/-- The surviving nonsquarefree cubics, encoded by their directed arcs. -/
noncomputable def cubicSurvivorGraph (L : Set (Monomial 6)) :
    Finset QuinticGraph.Arc := by
  classical
  exact Finset.univ.filter (fun p => arcExponent p.1 p.2 ∉ L)

/-- A full row of surviving cubics leaves all five other squares in the
saturation. This is the ideal-theoretic consequence of the graph lemma,
expressed at the level of monomial exponents. -/
theorem five_squares_of_full_row (L : Set (Monomial 6)) (hL : UpperClosed L)
    (a : Fin 6)
    (hrow : cubicSurvivorGraph L =
      Finset.univ.image (fun j : Fin 6 => (a, j))) :
    ∀ i, i ≠ a → squareExponent i ∈ saturatedExponents L := by
  classical
  exact fun i hi => square_mem_saturation L hL i (fun j =>
    Classical.not_not.mp (fun hnot =>
      have hmem : (i, j) ∈ cubicSurvivorGraph L :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hnot⟩
      match Finset.mem_image.mp (hrow ▸ hmem) with
      | ⟨k, _, hk⟩ => hi (Prod.mk.inj hk).1.symm))

/-- Application of the compiled six-variable graph lemma to actual
cubic survivor sets. The growth hypothesis is still explicit: its link to
the degree-six Hilbert value has not been established here. -/
theorem five_squares_of_graph_growth (L : Set (Monomial 6)) (hL : UpperClosed L)
    (hc : (cubicSurvivorGraph L).card ≤ 6)
    (hg : 20 ≤ QuinticGraph.P6 (cubicSurvivorGraph L)) :
    ∃ a : Fin 6, ∀ i, i ≠ a → squareExponent i ∈ saturatedExponents L :=
  match QuinticGraph.directed_graph_lemma (cubicSurvivorGraph L) hc hg with
  | ⟨a, ha⟩ => ⟨a, five_squares_of_full_row L hL a ha⟩

/-- A squarefree monomial in n variables has degree at most n. -/
theorem degree_le_of_not_inQ {n : ℕ} (u : Monomial n) (hu : ¬ InQ u) :
    degree u ≤ n :=
  calc
    degree u ≤ ∑ _ : Fin n, 1 := Finset.sum_le_sum (fun i _ =>
      Nat.le_of_lt_succ (Nat.lt_of_not_ge (fun hi => hu ⟨i, hi⟩)))
    _ = n := by simp

/-- In particular Q contains every monomial in degree n+1 or higher. -/
theorem inQ_of_degree_gt {n : ℕ} (u : Monomial n) (hu : n < degree u) : InQ u :=
  Classical.byContradiction (fun h => (Nat.not_le_of_gt hu) (degree_le_of_not_inQ u h))

/-- Intersecting a monomial ideal with the square ideal preserves saturation. -/
theorem saturatedExponents_inter_Q {n : ℕ} (L : Set (Monomial n)) :
    saturatedExponents (L ∩ {u | InQ u}) = saturatedExponents L :=
  saturatedExponents_inter L {u | InQ u} (n + 1)
    (fun u hu => inQ_of_degree_gt u (Nat.lt_of_succ_le hu))

/-- Divisibility by a square can be tested at its single nonzero coordinate. -/
theorem squareExponent_le {n : ℕ} (v : Monomial n) (i : Fin n) (hi : 2 ≤ v i) :
    squareExponent i ≤ v :=
  fun j => if h : j = i then (by simpa [squareExponent, variableExponent, h] using hi)
    else (by simp [squareExponent, variableExponent, h])

/-- Divisibility by a variable can likewise be tested at one coordinate. -/
theorem variableExponent_le {n : ℕ} (v : Monomial n) (i : Fin n) (hi : 1 ≤ v i) :
    variableExponent i ≤ v :=
  fun j => if h : j = i then (by simpa [variableExponent, h] using hi)
    else (by simp [variableExponent, h])

/-- If the five complementary coordinates are squarefree, their total
contribution to the degree is at most five. -/
theorem degree_le_remaining_plus_five (v : Monomial 6) (a : Fin 6)
    (hv : ∀ i, i ≠ a → v i ≤ 1) : degree v ≤ v a + 5 :=
  calc
    degree v ≤ ∑ i : Fin 6, if i = a then v a else 1 :=
      Finset.sum_le_sum (fun i _ => if h : i = a then (by simp [h])
        else (by simpa [h] using hv i h))
    _ = v a + 5 := by simp [Finset.sum_ite, Finset.filter_eq', Finset.filter_ne']

/-- On a saturated monomial quotient containing the five complementary
squares, the remaining variable is regular. This proves the regularity
step directly by monomial divisibility, without associated primes. -/
theorem remaining_variable_regular (K : Set (Monomial 6)) (hK : UpperClosed K)
    (hsat : saturatedExponents K = K) (a : Fin 6)
    (hsquares : ∀ i, i ≠ a → squareExponent i ∈ K)
    (u : Monomial 6) (hu : u + variableExponent a ∈ K) : u ∈ K :=
  hsat ▸ (show u ∈ saturatedExponents K from
    ⟨6, fun v hv =>
      match Classical.em (∃ i, i ≠ a ∧ 2 ≤ v i) with
      | Or.inl ⟨i, hi, hvi⟩ => hK (hsquares i hi)
          ((squareExponent_le v i hvi).trans (fun j => Nat.le_add_left (v j) (u j)))
      | Or.inr hnone =>
          have hsf : ∀ i, i ≠ a → v i ≤ 1 := fun i hi =>
            Nat.le_of_lt_succ (Nat.lt_of_not_ge (fun hvi => hnone ⟨i, hi, hvi⟩))
          have hd := degree_le_remaining_plus_five v a hsf
          have ha : 1 ≤ v a := by omega
          hK hu (fun j => Nat.add_le_add_left (variableExponent_le v a ha j) (u j))⟩)

section LinearAlgebra

variable {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]

/-- The elementary dimension inequality for the Q-filtration, without any
assumption that I is contained in Q. -/
theorem intersection_dimension_bound (I Q P : Submodule ℂ V)
    (hI : I ≤ P) (hQ : Q ≤ P) :
    Module.finrank ℂ I + Module.finrank ℂ Q ≤
      Module.finrank ℂ P + Module.finrank ℂ (I ⊓ Q : Submodule ℂ V) :=
  (Submodule.finrank_sup_add_finrank_inf_eq I Q).symm.trans_le
    (Nat.add_le_add_right (Submodule.finrank_mono (sup_le hI hQ)) _)

/-- With the correct cubic dimensions, at least thirty of the thirty-six
Q cubics are removed. The remaining dimension is at most six. -/
theorem cubic_filtration_bound (I Q P : Submodule ℂ V)
    (hI : I ≤ P) (hQ : Q ≤ P)
    (hdI : 35 ≤ Module.finrank ℂ I)
    (hdQ : Module.finrank ℂ Q = 36)
    (hdP : Module.finrank ℂ P = 41) :
    30 ≤ Module.finrank ℂ (I ⊓ Q : Submodule ℂ V) ∧
      Module.finrank ℂ Q - Module.finrank ℂ (I ⊓ Q : Submodule ℂ V) ≤ 6 :=
  have h := intersection_dimension_bound I Q P hI hQ
  by omega

/-- The dimension squeeze used in the Transfer Lemma. This establishes
only the linear-algebra step, with both Hilbert bounds explicitly supplied. -/
theorem subspace_transfer (I J : Submodule ℂ V) (r : ℕ)
    (hIJ : I ≤ J)
    (hI : Module.finrank ℂ V - Module.finrank ℂ I = r)
    (hJlower : r ≤ Module.finrank ℂ V - Module.finrank ℂ J) : I = J :=
  have hJle := Submodule.finrank_le J
  have hIle := Submodule.finrank_le I
  have hmono := Submodule.finrank_mono hIJ
  Submodule.eq_of_le_of_finrank_eq hIJ (by omega)

end LinearAlgebra

/-- Telescoping the three odd-degree inequalities gives the saturated
quintic lower bound once the regular-quadric inequalities are available. -/
theorem odd_hilbert_telescope (h : ℕ → ℕ)
    (h1 : 6 ≤ h 1) (h3 : h 1 + 15 ≤ h 3) (h5 : h 3 + 1 ≤ h 5) :
    22 ≤ h 5 := by omega


end WaringEsymm4.QuinticAlgebraic
