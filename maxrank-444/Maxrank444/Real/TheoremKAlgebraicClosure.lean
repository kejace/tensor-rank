module

public import Maxrank444.Real.PersistentPfaffianNetCentralSealed
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.MaxRankReal443
import Maxrank444.Real.Div443Symmetrizer
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
public import Maxrank444.Real.Div443CyclicComplete
import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Funext

@[expose] public section
noncomputable section
namespace Maxrank444.Real.PersistentPfaffianNet
open Matrix

/-- The commutator with a fixed matrix, restricted to a real slice space. -/
def adjointOn (V : Submodule ℝ (Mat ℝ)) (X : Mat ℝ) : V →ₗ[ℝ] Mat ℝ where
  toFun Y := X * Y.val - Y.val * X
  map_add' Y Z := by simp [mul_add, add_mul]; abel
  map_smul' r Y := by simp [smul_sub]

private theorem range_line (f : (Fin 4 → ℝ) →ₗ[ℝ] Mat ℝ)
    (h : Module.finrank ℝ (LinearMap.range f) ≤ 1)
    (x y : Fin 4 → ℝ) (hx : f x ≠ 0) : ∃ a : ℝ, f y = a • f x := by
  let S := Submodule.span ℝ ({f x} : Set (Mat ℝ))
  have hs : S ≤ LinearMap.range f := Submodule.span_le.mpr (by
    intro z hz
    rcases Set.mem_singleton_iff.mp hz with rfl
    exact ⟨x, rfl⟩)
  have he : S = LinearMap.range f := Submodule.eq_of_le_of_finrank_le hs (by
    simpa [S, finrank_span_singleton hx] using h)
  have hy : f y ∈ S := he.symm ▸ (show f y ∈ LinearMap.range f from ⟨y, rfl⟩)
  obtain ⟨a, ha⟩ := Submodule.mem_span_singleton.mp hy
  exact ⟨a, ha.symm⟩

/-- The adjoint-rank hypothesis includes commutative and deficient slice spaces. -/
theorem adjoint_rank_le_one_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (h0 : T 0 = 1)
    (hr : ∀ X ∈ Submodule.span ℝ (Set.range T),
      Module.finrank ℝ (LinearMap.range
        (adjointOn (Submodule.span ℝ (Set.range T)) X)) ≤ 1) :
    HasRankLe T 8 := by
  classical
  let F := Fintype.linearCombination ℝ T
  by_cases hli : LinearIndependent ℝ T
  swap
  · obtain ⟨c, hc, hn⟩ := Fintype.not_linearIndependent_iff.mp hli
    exact rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1
      T c (by intro hz; obtain ⟨i, hi⟩ := hn; exact hi (congrFun hz i)) (by simp [hc])
  by_cases hscalar : ∀ i, ∃ r : ℝ, T i = r • (1 : Mat ℝ)
  · apply (hasRankLe_mono · (by omega : 5 ≤ 8))
    apply twoRealOneComplex_centralizer_hasRankLe_five T 1 1
    intro i
    obtain ⟨r, hi⟩ := hscalar i
    refine ⟨r, r, r, 0, ?_⟩
    rw [hi, one_mul, mul_one]
    ext a b
    fin_cases a <;> fin_cases b <;> simp [spectralBlock]
  by_cases hcomm : ∀ i j, T i * T j = T j * T i
  · push Not at hscalar
    obtain ⟨i, hi⟩ := hscalar
    exact central_nonscalar_hasRankLe_eight T (T i) hi (hcomm i)
  push Not at hcomm
  obtain ⟨i, j, hij⟩ := hcomm
  have hi0 : i ≠ 0 := by intro h; subst i; simp [h0] at hij
  have hj0 : j ≠ 0 := by intro h; subst j; simp [h0] at hij
  have hij' : i ≠ j := by intro h; subst j; exact hij rfl
  obtain ⟨k, hk0, hki, hkj, hall⟩ : ∃ k : Fin 4,
      k ≠ 0 ∧ k ≠ i ∧ k ≠ j ∧ ∀ l : Fin 4, l = 0 ∨ l = i ∨ l = j ∨ l = k := by
    fin_cases i <;> fin_cases j <;> simp_all
    all_goals first
      | exact ⟨1, by decide, by decide, by decide, by decide⟩
      | exact ⟨2, by decide, by decide, by decide, by decide⟩
      | exact ⟨3, by decide, by decide, by decide, by decide⟩
  let f (a : Fin 4) : (Fin 4 → ℝ) →ₗ[ℝ] Mat ℝ :=
    (adjointOn (Submodule.span ℝ (Set.range T)) (T a)).comp
      (F.codRestrict _ (fun c => by
        rw [← Fintype.range_linearCombination]
        exact ⟨c, rfl⟩))
  have hf (a : Fin 4) (c : Fin 4 → ℝ) :
      f a c = T a * F c - F c * T a := rfl
  have hfr (a : Fin 4) : Module.finrank ℝ (LinearMap.range (f a)) ≤ 1 := by
    apply le_trans (Submodule.finrank_mono ?_) (hr (T a) (Submodule.subset_span ⟨a, rfl⟩))
    rintro _ ⟨c, rfl⟩
    exact ⟨_, rfl⟩
  have hsingle (l : Fin 4) : F (Pi.single l 1) = T l := by simp [F]
  have hx : f i (Pi.single j 1) ≠ 0 := by
    rw [hf, hsingle]
    exact sub_ne_zero.mpr hij
  obtain ⟨α, hα⟩ := range_line (f i) (hfr i) (Pi.single j 1) (Pi.single k 1) hx
  have hy : f j (Pi.single i 1) ≠ 0 := by
    rw [hf, hsingle]
    exact sub_ne_zero.mpr (Ne.symm hij)
  obtain ⟨γ, hγ⟩ := range_line (f j) (hfr j) (Pi.single i 1) (Pi.single k 1) hy
  simp only [hf, hsingle] at hα hγ
  let N := T k - γ • T i - α • T j
  apply central_nonscalar_hasRankLe_eight T N
  · intro r he
    have he' : F (Pi.single k 1 - γ • Pi.single i 1 - α • Pi.single j 1) =
        F (r • Pi.single 0 1) := by
      simpa only [map_sub, map_smul, hsingle, h0, N] using he
    have hh := (linearIndependent_iff_injective_fintypeLinearCombination.mp hli) he'
    have hh' := congrFun hh k
    simp [hk0, hki, hkj] at hh'
  · intro l
    rcases hall l with hl | hl | hl | hl
    · simp [hl, h0]
    · rw [hl]
      have hh : T i * N - N * T i = 0 := by
        dsimp [N]
        simp only [mul_sub, sub_mul, Matrix.mul_smul, Matrix.smul_mul]
        linear_combination (norm := module) hα
      exact (sub_eq_zero.mp hh).symm
    · rw [hl]
      have hh : T j * N - N * T j = 0 := by
        dsimp [N]
        simp only [mul_sub, sub_mul, Matrix.mul_smul, Matrix.smul_mul]
        linear_combination (norm := module) hγ
      exact (sub_eq_zero.mp hh).symm
    · rw [hl]
      have hh : N * T k - T k * N = 0 := by
        dsimp [N]
        simp only [mul_sub, sub_mul, Matrix.mul_smul, Matrix.smul_mul]
        linear_combination (norm := module) -γ • hα - α • hγ
      exact sub_eq_zero.mp hh

/-- The dimension form of Lemma C: three commuting directions for every member. -/
theorem centralizer_intersection_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (h0 : T 0 = 1)
    (hc : ∀ X ∈ Submodule.span ℝ (Set.range T),
      3 ≤ Module.finrank ℝ (LinearMap.ker
        (adjointOn (Submodule.span ℝ (Set.range T)) X))) : HasRankLe T 8 := by
  have hd : Module.finrank ℝ (Submodule.span ℝ (Set.range T)) ≤ 4 := by
    refine (finrank_span_le_card (Set.range T)).trans ?_
    simpa only [Set.toFinset_card, Fintype.card_fin] using Fintype.card_range_le T
  apply adjoint_rank_le_one_hasRankLe_eight T h0
  intro X hX
  have he : Module.finrank ℝ (LinearMap.range
      (adjointOn (Submodule.span ℝ (Set.range T)) X)) +
      Module.finrank ℝ (LinearMap.ker
        (adjointOn (Submodule.span ℝ (Set.range T)) X)) ≤ 4 := by
    calc
      _ = Module.finrank ℝ (Submodule.span ℝ (Set.range T)) :=
        (adjointOn (Submodule.span ℝ (Set.range T)) X).finrank_range_add_finrank_ker
      _ ≤ 4 := hd
  have hk := hc X hX
  omega

/-- The four coefficients below the monic leading coefficient. -/
def charpolyCoeffs {K : Type*} [CommRing K] (M : Mat K) : Fin 4 → K := fun i => M.charpoly.coeff i

/-- Polynomial continuation of four moments by the characteristic recurrence. -/
def hankelSequence {K : Type*} [CommRing K] (chi h : Fin 4 → K) (n : ℕ) : K :=
  if hn : n < 4 then h ⟨n, hn⟩
  else -∑ k : Fin 4, chi k * hankelSequence chi h (n - 4 + k.val)
termination_by n
decreasing_by omega

/-- A Hankel matrix with the characteristic recurrence already imposed. -/
def hankelMatrix {K : Type*} [CommRing K] (chi h : Fin 4 → K) : Mat K :=
  fun i j => hankelSequence chi h (i.val + j.val)

/-- Krylov columns over an arbitrary coefficient ring. -/
def krylovMatrix {K : Type*} [CommRing K] (M : Mat K) (c : Fin 4 → K) : Mat K :=
  fun i j => ((M ^ j.val) *ᵥ c) i

/-- The polynomial numerator of the cyclic Hankel chart. -/
def hankelNumerator {K : Type*} [CommRing K] (M : Mat K) (c h : Fin 4 → K) : Mat K :=
  (krylovMatrix M c).adjugate.transpose *
    hankelMatrix (charpolyCoeffs M) h * (krylovMatrix M c).adjugate

/-- Symmetry holds without any cyclicity assumption. -/
theorem hankelNumerator_isSymm (M : Mat ℝ) (c h : Fin 4 → ℝ) :
    (hankelNumerator M c h).IsSymm := by
  have hs : (hankelMatrix (charpolyCoeffs M) h).transpose =
      hankelMatrix (charpolyCoeffs M) h := by
    ext i j
    simp only [transpose_apply, hankelMatrix, add_comm]
  change (hankelNumerator M c h).transpose = _
  simp only [hankelNumerator, transpose_mul, transpose_transpose, hs, mul_assoc]

private theorem cayley_hamilton_four (M : Mat ℝ) :
    M ^ 4 + ∑ k : Fin 4, charpolyCoeffs M k • M ^ k.val = 0 := by
  have he := Polynomial.aeval_eq_sum_range (p := M.charpoly) M
  have hd : M.charpoly.natDegree = 4 := by simp
  rw [Matrix.aeval_self_charpoly, hd, Finset.sum_range_succ] at he
  have hm : M.charpoly.coeff 4 = 1 := by
    simpa using M.charpoly_monic.coeff_natDegree
  simpa [hm, Algebra.algebraMap_eq_smul_one, Matrix.smul_mul,
    charpolyCoeffs, add_comm, ← Fin.sum_univ_eq_sum_range] using he.symm

/-- Moments of a self-adjoint matrix satisfy its characteristic recurrence. -/
theorem hankelSequence_moments (M Ω : Mat ℝ) (c : Fin 4 → ℝ) (n : ℕ) :
    hankelSequence (charpolyCoeffs M)
      (fun k => c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c))) n =
      c ⬝ᵥ (Ω *ᵥ (M ^ n *ᵥ c)) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [hankelSequence]
    split_ifs with hn
    · rfl
    · have hrec (k : Fin 4) := ih (n - 4 + k.val) (by omega)
      simp only [hrec]
      have he := congrArg (fun A : Mat ℝ => c ⬝ᵥ (Ω *ᵥ (A *ᵥ c)))
        (congrArg (fun A : Mat ℝ => M ^ (n - 4) * A) (cayley_hamilton_four M))
      have hn' : n - 4 + 4 = n := by omega
      simp only [mul_add, Matrix.mul_sum, Matrix.mul_smul, ← pow_add,
        hn', mul_zero, add_mulVec, sum_mulVec, smul_mulVec, mulVec_add,
        mulVec_sum, mulVec_smul, dotProduct_add, dotProduct_sum,
        dotProduct_smul, zero_mulVec, mulVec_zero, dotProduct_zero] at he
      simpa only [smul_eq_mul] using (eq_neg_of_add_eq_zero_left he).symm

/-- Pulling back a symmetrizer to a Krylov frame gives its Hankel moments. -/
theorem krylov_pullback_hankel (M Ω : Mat ℝ) (c : Fin 4 → ℝ)
    (hc : Ω * M = M.transpose * Ω) :
    (Div443.realKrylov M c).transpose * Ω * Div443.realKrylov M c =
      hankelMatrix (charpolyCoeffs M)
        (fun k => c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c))) := by
  ext i j
  change ((M ^ i.val *ᵥ c) ᵥ* Ω) ⬝ᵥ (M ^ j.val *ᵥ c) =
    hankelSequence (charpolyCoeffs M)
      (fun k => c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c))) (i.val + j.val)
  rw [← dotProduct_mulVec, dotProduct_comm, dotProduct_mulVec,
    ← mulVec_transpose, transpose_pow, mulVec_mulVec, mulVec_mulVec,
    ← SemiconjBy.pow_right hc i.val, mul_assoc, ← pow_add,
    dotProduct_comm, ← mulVec_mulVec]
  exact (hankelSequence_moments M Ω c _).symm

/-- Clearing denominators recovers every symmetrizer, even on a singular frame. -/
theorem hankelNumerator_moments (M Ω : Mat ℝ) (c : Fin 4 → ℝ)
    (hc : Ω * M = M.transpose * Ω) :
    hankelNumerator M c (fun k => c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c))) =
      (Div443.realKrylov M c).det ^ 2 • Ω := by
  rw [hankelNumerator, ← krylov_pullback_hankel M Ω c hc]
  let K := Div443.realKrylov M c
  change K.adjugate.transpose * (K.transpose * Ω * K) * K.adjugate = _
  rw [← mul_assoc, ← mul_assoc, ← transpose_mul, Matrix.mul_adjugate,
    transpose_smul, transpose_one, Matrix.smul_mul, one_mul,
    mul_assoc, Matrix.mul_adjugate, Matrix.mul_smul, mul_one,
    smul_smul, pow_two]

/-- The exact inverse-square determinant parametrization on a cyclic chart. -/
theorem hankel_symmetrizer_reconstruction (M Ω : Mat ℝ) (c : Fin 4 → ℝ)
    (hd : (Div443.realKrylov M c).det ≠ 0)
    (hc : Ω * M = M.transpose * Ω) :
    Ω = ((Div443.realKrylov M c).det ^ 2)⁻¹ •
      hankelNumerator M c (fun k => c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c))) := by
  rw [hankelNumerator_moments M Ω c hc, smul_smul, inv_mul_cancel₀ (pow_ne_zero _ hd),
    one_smul]

/-- Every four-tuple produces a symmetrizer on a cyclic chart. -/
theorem hankelNumerator_selfadjoint_of_det_ne_zero (M : Mat ℝ) (c h : Fin 4 → ℝ)
    (hd : (Div443.realKrylov M c).det ≠ 0) :
    hankelNumerator M c h * M = M.transpose * hankelNumerator M c h := by
  let K := Div443.realKrylov M c
  let y := K.transpose⁻¹ *ᵥ h
  let Ω := Div443.cyclicPairing M c y
  have hs : Ω.IsSymm := Div443.cyclicPairing_isSymm M c y hd
  have hc : Ω * M = M.transpose * Ω := Div443.cyclicPairing_selfAdjoint M c y hd
  have hy : Ω *ᵥ c = y := Div443.cyclicPairing_generator M c y hd
  have hm : (fun k : Fin 4 => c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c))) = h := by
    have he : K.transpose *ᵥ y = h := by
      dsimp [y]
      rw [mulVec_mulVec, Matrix.mul_nonsing_inv _
        (isUnit_iff_ne_zero.mpr (by simpa [K] using hd)), one_mulVec]
    rw [← he]
    funext k
    change c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c)) = (M ^ k.val *ᵥ c) ⬝ᵥ y
    rw [dotProduct_mulVec, ← mulVec_transpose, hs.eq, hy, dotProduct_comm]
  rw [← hm, hankelNumerator_moments M Ω c hc]
  simp only [Matrix.smul_mul, Matrix.mul_smul, hc]

private theorem map_hankelSequence {A B : Type*} [CommRing A] [CommRing B]
    (f : A →+* B) (chi h : Fin 4 → A) (n : ℕ) :
    f (hankelSequence chi h n) = hankelSequence (f ∘ chi) (f ∘ h) n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [hankelSequence, hankelSequence]
    split_ifs with hn
    · rfl
    · simp only [map_neg, map_sum, map_mul]
      congr 1
      apply Finset.sum_congr rfl
      intro k _
      rw [ih _ (by omega)]
      rfl

private theorem map_krylovMatrix {A B : Type*} [CommRing A] [CommRing B]
    (f : A →+* B) (M : Mat A) (c : Fin 4 → A) :
    (krylovMatrix M c).map f = krylovMatrix (M.map f) (f ∘ c) := by
  ext i j
  change f ((M ^ j.val *ᵥ c) i) = ((M.map f) ^ j.val *ᵥ (f ∘ c)) i
  rw [RingHom.map_mulVec, ← Matrix.map_pow]

private theorem map_hankelNumerator {A B : Type*} [CommRing A] [CommRing B]
    (f : A →+* B) (M : Mat A) (c h : Fin 4 → A) :
    (hankelNumerator M c h).map f =
      hankelNumerator (M.map f) (f ∘ c) (f ∘ h) := by
  have hh : (hankelMatrix (charpolyCoeffs M) h).map f =
      hankelMatrix (charpolyCoeffs (M.map f)) (f ∘ h) := by
    ext i j
    change f (hankelSequence _ _ _) = _
    rw [map_hankelSequence]
    congr 1
    funext k
    simp [charpolyCoeffs, Matrix.charpoly_map]
  have ha (A : Mat A) : A.adjugate.map f = (A.map f).adjugate := f.map_adjugate A
  have ht (A : Mat A) : A.transpose.map f = (A.map f).transpose := rfl
  simp only [hankelNumerator, Matrix.map_mul (f := f), ht, ha, map_krylovMatrix, hh]

/-- The polynomial chart also intertwines on singular Krylov frames. -/
theorem hankelNumerator_selfadjoint (M : Mat ℝ) (c h : Fin 4 → ℝ) :
    hankelNumerator M c h * M = M.transpose * hankelNumerator M c h := by
  classical
  let S := (Fin 4 × Fin 4) ⊕ Fin 4
  let P := MvPolynomial S ℝ
  let U : Mat P := fun i j => MvPolynomial.X (Sum.inl (i, j))
  let v : Fin 4 → P := fun i => MvPolynomial.X (Sum.inr i)
  let w : Fin 4 → P := fun i => MvPolynomial.C (h i)
  let D := (krylovMatrix U v).det
  let N := hankelNumerator U v w
  have ev (z : S → ℝ) :
      (N * U - U.transpose * N).map (MvPolynomial.eval z) =
        hankelNumerator (U.map (MvPolynomial.eval z)) ((MvPolynomial.eval z) ∘ v) h *
          U.map (MvPolynomial.eval z) -
        (U.map (MvPolynomial.eval z)).transpose *
          hankelNumerator (U.map (MvPolynomial.eval z)) ((MvPolynomial.eval z) ∘ v) h := by
    have hw : (MvPolynomial.eval z) ∘ w = h := by funext i; simp [w]
    change (MvPolynomial.eval z).mapMatrix (N * U - U.transpose * N) = _
    rw [map_sub, map_mul, map_mul]
    have ht : (MvPolynomial.eval z).mapMatrix U.transpose =
        (U.map (MvPolynomial.eval z)).transpose := rfl
    change (N.map (MvPolynomial.eval z)) * U.map (MvPolynomial.eval z) -
      (MvPolynomial.eval z).mapMatrix U.transpose * N.map (MvPolynomial.eval z) = _
    rw [ht, show N.map (MvPolynomial.eval z) = _ from
      map_hankelNumerator (MvPolynomial.eval z) U v w, hw]
  have ed (z : S → ℝ) : MvPolynomial.eval z D =
      (krylovMatrix (U.map (MvPolynomial.eval z)) ((MvPolynomial.eval z) ∘ v)).det := by
    change MvPolynomial.eval z (krylovMatrix U v).det = _
    rw [RingHom.map_det, RingHom.mapMatrix_apply, map_krylovMatrix]
  have hd : D ≠ 0 := by
    let A : Mat ℝ := !![0,0,0,0; 1,0,0,0; 0,1,0,0; 0,0,1,0]
    let b : Fin 4 → ℝ := ![1,0,0,0]
    let z : S → ℝ := Sum.elim (fun ij => A ij.1 ij.2) b
    have hu : U.map (MvPolynomial.eval z) = A := by
      ext i j
      change MvPolynomial.eval z (MvPolynomial.X (Sum.inl (i, j))) = _
      simp [z]
    have hv : (MvPolynomial.eval z) ∘ v = b := by funext i; simp [v, z]
    have hk : krylovMatrix A b = 1 := by
      ext i j
      fin_cases i <;> fin_cases j <;>
        norm_num [krylovMatrix, A, b, pow_succ, Matrix.mul_apply,
          mulVec, dotProduct, Fin.sum_univ_four]
    intro hz
    have he := ed z
    rw [hz, map_zero, hu, hv, hk, Matrix.det_one] at he
    exact zero_ne_one he
  ext i j
  have hp : D * (N * U - U.transpose * N) i j = 0 := by
    apply MvPolynomial.funext
    intro z
    rw [map_mul, map_zero]
    by_cases hz : MvPolynomial.eval z D = 0
    · simp [hz]
    have hc' := hankelNumerator_selfadjoint_of_det_ne_zero
      (U.map (MvPolynomial.eval z)) ((MvPolynomial.eval z) ∘ v) h
      (by simpa only [Div443.realKrylov, krylovMatrix] using (ed z ▸ hz))
    have he := congrArg (fun A : Mat ℝ => A i j) (ev z)
    rw [hc', sub_self] at he
    change MvPolynomial.eval z D * _ = 0
    rw [show MvPolynomial.eval z ((N * U - U.transpose * N) i j) = 0 from he]
    exact mul_zero _
  have hq := (mul_eq_zero.mp hp).resolve_left hd
  let z : S → ℝ := Sum.elim (fun ij => M ij.1 ij.2) c
  have hu : U.map (MvPolynomial.eval z) = M := by
    ext a b
    change MvPolynomial.eval z (MvPolynomial.X (Sum.inl (a, b))) = _
    simp [z]
  have hv : (MvPolynomial.eval z) ∘ v = c := by funext a; simp [v, z]
  have he := congrArg (fun A : Mat ℝ => A i j) (ev z)
  rw [hu, hv] at he
  change MvPolynomial.eval z ((N * U - U.transpose * N) i j) = _ at he
  rw [hq, map_zero] at he
  exact sub_eq_zero.mp he.symm

/-- The full Hankel chart: unconditional inclusion and exact cyclic reconstruction. -/
theorem hankel_symmetrizer_parametrization (M : Mat ℝ) (c : Fin 4 → ℝ) :
    (∀ h : Fin 4 → ℝ, (hankelNumerator M c h).IsSymm ∧
      hankelNumerator M c h * M = M.transpose * hankelNumerator M c h) ∧
    (∀ Ω : Mat ℝ, Ω.IsSymm → Ω * M = M.transpose * Ω →
      (Div443.realKrylov M c).det ≠ 0 →
      Ω = ((Div443.realKrylov M c).det ^ 2)⁻¹ •
        hankelNumerator M c (fun k => c ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ c)))) := by
  exact ⟨fun h => ⟨hankelNumerator_isSymm M c h, hankelNumerator_selfadjoint M c h⟩,
    fun Ω _ hc hd => hankel_symmetrizer_reconstruction M Ω c hd hc⟩

end Maxrank444.Real.PersistentPfaffianNet
