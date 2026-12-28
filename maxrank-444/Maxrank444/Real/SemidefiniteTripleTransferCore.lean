module

public import Maxrank444.Real.DivisionComplexAndTorusC3
import Maxrank444.Real.UniversalSimpleRootRank8
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# R63 §§2–4 Core: Semidefinite Triple Transfer Algebraic & Geometric Core

Formalizes the audited algebraic and geometric core of R63 §§2–4:
1. Spectral-kernel incidence (§2.1): `cross12_det_eq_zero_iff_spectral_kernel`,
   `cross21_det_eq_zero_iff_spectral_kernel`, and their pencil forms.
2. Exact tail-zero iff kernel (§3.1): `tail_zero_iff_kernel`,
   `spectral_tail_zero_iff_pencil_kernel`, `spectral_linear_comb_cyclic`.
3. Avoidance quadric (§4 (4.1)–(4.2)): `avoidanceQuadric`, spectral-plane restrictions,
   symmetry, common-span vanishing, and commuting congruence.
4. Right-multiplication Möbius bookkeeping (§4.1 (4.5)): `mobius_N_comm`, `mobius_N_det_pos`,
   `mobius_span_eq`, `mobius_kernel_not_mem_span`, cross-block determinant formulas and sign
   preservation, and right-kernel correspondence.
5. Avoiding null vector with `U(w) ≠ 0` (§4 (4.4)):
   `exists_real_null_uFactor_ne_zero_avoiding_kernels`.
6. Properness of spectral-kernel incidence (§2.3): `finrank_three_mat2_exists_pos_neg_det`,
   `finrank_three_mat2_infinite_projective_singular`, and
   `finite_rank3_generic_spectral_kernel_avoidance`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Polynomial

set_option maxHeartbeats 1600000

/-! ### Part 1: Spectral-kernel incidence (§2.1) -/

/-- Determinant of `r • 1 + s • spectralBlocks a b c d` is positive when `b, d > 0`
and `(r, s) ≠ (0, 0)`. -/
public theorem spectralBlocks_pencil_det_pos (a b c d r s : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hrs : r ≠ 0 ∨ s ≠ 0) :
    0 < (r • (1 : Mat) + s • spectralBlocks a b c d).det := by
  rw [add_comm]; exact (mobiusN_det_and_inv a b c d s r hb hd hrs.symm).2.1

private theorem solve_spectral_2x2 (c d : ℝ) (hd : d ≠ 0) (u : Fin 2 → ℝ) (hu : u ≠ 0)
    (y₀ y₁ : ℝ) :
    ∃ α β : ℝ, (α + β * c) * u 0 - β * d * u 1 = y₀ ∧
      β * d * u 0 + (α + β * c) * u 1 = y₁ := by
  have hr : u 0 ^ 2 + u 1 ^ 2 ≠ 0 := by
    intro h0; apply hu
    have h0' : u 0 = 0 := by nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
    have h1' : u 1 = 0 := by nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
    ext i; fin_cases i <;> assumption
  let s := (u 0 * y₀ + u 1 * y₁) / (u 0 ^ 2 + u 1 ^ 2)
  let t := (u 0 * y₁ - u 1 * y₀) / (u 0 ^ 2 + u 1 ^ 2)
  refine ⟨s - (t / d) * c, t / d, ?_, ?_⟩ <;> (dsimp only [s, t]; field_simp [hr, hd]; ring)

private theorem pencil_ker_t_ne_zero (a b c d r s t : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A : Mat) (v : Vec) (hv : v ≠ 0) (hne : r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0)
    (hker : (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0) :
    t ≠ 0 := by
  intro ht0
  have hrs : r ≠ 0 ∨ s ≠ 0 := by tauto
  have hdet := (spectralBlocks_pencil_det_pos a b c d r s hb hd hrs).ne'
  simp only [ht0, zero_smul, add_zero] at hker
  exact hv (Matrix.mulVec_injective_of_det_ne_zero hdet (by simpa using hker))

/-- **R63 §2.1 (upper-right cross block):** `(cross12 A).det = 0` iff a nonzero vector
in the second spectral plane is killed by `A - α • 1 - β • M`. -/
public theorem cross12_det_eq_zero_iff_spectral_kernel (a b c d : ℝ) (hd : d ≠ 0) (A : Mat) :
    (cross12 A).det = 0 ↔
      ∃ (v : Vec) (α β : ℝ), v ≠ 0 ∧ v 0 = 0 ∧ v 1 = 0 ∧
        (A - α • (1 : Mat) - β • spectralBlocks a b c d) *ᵥ v = 0 := by
  constructor
  · intro hdet
    obtain ⟨u, hu, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
    have hu0 := congrFun hker 0; have hu1 := congrFun hker 1
    simp [cross12, Matrix.mulVec, dotProduct, Fin.sum_univ_two] at hu0 hu1
    obtain ⟨α, β, h2, h3⟩ := solve_spectral_2x2 c d hd u hu
      (A 2 2 * u 0 + A 2 3 * u 1) (A 3 2 * u 0 + A 3 3 * u 1)
    refine ⟨![0, 0, u 0, u 1], α, β, fun h => hu (by ext i; fin_cases i; exact congrFun h 2; exact congrFun h 3), rfl, rfl, ?_⟩
    ext i; fin_cases i
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hu0]
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hu1]
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; linarith
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; linarith
  · rintro ⟨v, α, β, hv_ne, hv0, hv1, hker⟩
    apply Matrix.exists_mulVec_eq_zero_iff.mp
    refine ⟨![v 2, v 3], fun h0 => hv_ne (by
      ext i; fin_cases i; exact hv0; exact hv1; exact congrFun h0 0; exact congrFun h0 1), ?_⟩
    ext i; have hi := congrFun hker (Fin.castLE (by omega) i)
    fin_cases i <;> simpa [cross12, spectralBlocks, Matrix.sub_mulVec, Matrix.smul_mulVec,
      Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, hv0, hv1] using hi

/-- **R63 §2.1 (lower-left cross block):** `(cross21 A).det = 0` iff a nonzero vector
in the first spectral plane is killed by `A - α • 1 - β • M`. -/
public theorem cross21_det_eq_zero_iff_spectral_kernel (a b c d : ℝ) (hb : b ≠ 0) (A : Mat) :
    (cross21 A).det = 0 ↔
      ∃ (v : Vec) (α β : ℝ), v ≠ 0 ∧ v 2 = 0 ∧ v 3 = 0 ∧
        (A - α • (1 : Mat) - β • spectralBlocks a b c d) *ᵥ v = 0 := by
  constructor
  · intro hdet
    obtain ⟨u, hu, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
    have hu0 := congrFun hker 0; have hu1 := congrFun hker 1
    simp [cross21, Matrix.mulVec, dotProduct, Fin.sum_univ_two] at hu0 hu1
    obtain ⟨α, β, h0, h1⟩ := solve_spectral_2x2 a b hb u hu
      (A 0 0 * u 0 + A 0 1 * u 1) (A 1 0 * u 0 + A 1 1 * u 1)
    refine ⟨![u 0, u 1, 0, 0], α, β, fun h => hu (by ext i; fin_cases i; exact congrFun h 0; exact congrFun h 1), rfl, rfl, ?_⟩
    ext i; fin_cases i
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; linarith
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; linarith
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hu0]
    · simp [spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hu1]
  · rintro ⟨v, α, β, hv_ne, hv2, hv3, hker⟩
    apply Matrix.exists_mulVec_eq_zero_iff.mp
    refine ⟨![v 0, v 1], fun h0 => hv_ne (by
      ext i; fin_cases i; exact congrFun h0 0; exact congrFun h0 1; exact hv2; exact hv3), ?_⟩
    ext i; fin_cases i
    · simpa [cross21, spectralBlocks, Matrix.sub_mulVec, Matrix.smul_mulVec,
        Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, hv2, hv3] using congrFun hker 2
    · simpa [cross21, spectralBlocks, Matrix.sub_mulVec, Matrix.smul_mulVec,
        Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, hv2, hv3] using congrFun hker 3

private theorem pencil_ker_iff_affine (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (A : Mat)
    (v : Vec) (hv : v ≠ 0) :
    (∃ α β : ℝ, (A - α • (1 : Mat) - β • spectralBlocks a b c d) *ᵥ v = 0) ↔
    (∃ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) ∧
      (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0) := by
  constructor
  · rintro ⟨α, β, hker⟩
    refine ⟨-α, -β, 1, Or.inr (Or.inr one_ne_zero), ?_⟩
    have heq : (-α) • (1 : Mat) + (-β) • spectralBlocks a b c d + (1 : ℝ) • A =
        A - α • (1 : Mat) - β • spectralBlocks a b c d := by module
    rw [heq]; exact hker
  · rintro ⟨r, s, t, hne, hker⟩
    have ht := pencil_ker_t_ne_zero a b c d r s t hb hd A v hv hne hker
    refine ⟨-(r / t), -(s / t), ?_⟩
    have heq : A - (-(r / t)) • (1 : Mat) - (-(s / t)) • spectralBlocks a b c d =
        t⁻¹ • (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) := by
      ext i j; simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      field_simp [ht]; ring
    rw [heq, Matrix.smul_mulVec, hker, smul_zero]

/-- Pencil form of §2.1 for `cross12`. -/
public theorem cross12_det_eq_zero_iff_pencil_spectral_kernel (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (A : Mat) :
    (cross12 A).det = 0 ↔
      ∃ (v : Vec) (r s t : ℝ), v ≠ 0 ∧ v 0 = 0 ∧ v 1 = 0 ∧
        (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) ∧
        (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0 := by
  rw [cross12_det_eq_zero_iff_spectral_kernel a b c d hd.ne' A]
  constructor
  · rintro ⟨v, α, β, hv, hv0, hv1, hker⟩
    obtain ⟨r, s, t, hne, hk⟩ := (pencil_ker_iff_affine a b c d hb hd A v hv).mp ⟨α, β, hker⟩
    exact ⟨v, r, s, t, hv, hv0, hv1, hne, hk⟩
  · rintro ⟨v, r, s, t, hv, hv0, hv1, hne, hker⟩
    obtain ⟨α, β, hk⟩ := (pencil_ker_iff_affine a b c d hb hd A v hv).mpr ⟨r, s, t, hne, hker⟩
    exact ⟨v, α, β, hv, hv0, hv1, hk⟩

/-- Pencil form of §2.1 for `cross21`. -/
public theorem cross21_det_eq_zero_iff_pencil_spectral_kernel (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (A : Mat) :
    (cross21 A).det = 0 ↔
      ∃ (v : Vec) (r s t : ℝ), v ≠ 0 ∧ v 2 = 0 ∧ v 3 = 0 ∧
        (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) ∧
        (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ v = 0 := by
  rw [cross21_det_eq_zero_iff_spectral_kernel a b c d hb.ne' A]
  constructor
  · rintro ⟨v, α, β, hv, hv2, hv3, hker⟩
    obtain ⟨r, s, t, hne, hk⟩ := (pencil_ker_iff_affine a b c d hb hd A v hv).mp ⟨α, β, hker⟩
    exact ⟨v, r, s, t, hv, hv2, hv3, hne, hk⟩
  · rintro ⟨v, r, s, t, hv, hv2, hv3, hne, hker⟩
    obtain ⟨α, β, hk⟩ := (pencil_ker_iff_affine a b c d hb hd A v hv).mpr ⟨r, s, t, hne, hker⟩
    exact ⟨v, α, β, hv, hv2, hv3, hk⟩

/-! ### Part 2: Exact tail-zero iff kernel (§3.1) -/

/-- **R63 §3.1:** For cyclic `w`, `(p₂(w), p₃(w)) = (0, 0)` iff `(A - α • 1 - β • M) *ᵥ w = 0`
for some real `α, β`. -/
public theorem tail_zero_iff_kernel (M A : Mat) (w : Vec)
    (hc : (realKrylov M w).det ≠ 0) :
    (divisionCoefficients M A w 2 = 0 ∧ divisionCoefficients M A w 3 = 0) ↔
      ∃ α β : ℝ, (A - α • (1 : Mat) - β • M) *ᵥ w = 0 := by
  constructor
  · rintro ⟨h2, h3⟩
    have hrec := divisionCoefficients_reconstruct M A w hc
    refine ⟨divisionCoefficients M A w 0, divisionCoefficients M A w 1, ?_⟩
    have hAw : A *ᵥ w = divisionCoefficients M A w 0 • w +
        divisionCoefficients M A w 1 • (M *ᵥ w) := by
      rw [← hrec]; ext i; rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      change ((M ^ 0) *ᵥ w) i * divisionCoefficients M A w 0 +
        ((M ^ 1) *ᵥ w) i * divisionCoefficients M A w 1 +
        ((M ^ 2) *ᵥ w) i * divisionCoefficients M A w 2 +
        ((M ^ 3) *ᵥ w) i * divisionCoefficients M A w 3 = _
      simp [h2, h3, mul_comm]
    rw [Matrix.sub_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
      Matrix.one_mulVec, hAw]; module
  · rintro ⟨α, β, hker⟩
    have hAw : A *ᵥ w = realKrylov M w *ᵥ ![α, β, 0, 0] := by
      have h1 : A *ᵥ w = α • w + β • (M *ᵥ w) := by
        rw [Matrix.sub_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
          Matrix.one_mulVec, sub_sub] at hker
        exact sub_eq_zero.mp hker
      rw [h1]; ext i; rw [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      change _ = ((M ^ 0) *ᵥ w) i * α + ((M ^ 1) *ᵥ w) i * β +
        ((M ^ 2) *ᵥ w) i * 0 + ((M ^ 3) *ᵥ w) i * 0
      simp [mul_comm]
    have hp : divisionCoefficients M A w = ![α, β, 0, 0] := by
      rw [divisionCoefficients, hAw, Matrix.mulVec_mulVec,
        Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hc), Matrix.one_mulVec]
    simp [hp]

/-- Pencil form of §3.1 for `M = spectralBlocks a b c d`. -/
public theorem spectral_tail_zero_iff_pencil_kernel (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (A : Mat) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0) :
    (divisionCoefficients (spectralBlocks a b c d) A w 2 = 0 ∧
      divisionCoefficients (spectralBlocks a b c d) A w 3 = 0) ↔
      ∃ r s t : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) ∧
        (r • (1 : Mat) + s • spectralBlocks a b c d + t • A) *ᵥ w = 0 := by
  rw [tail_zero_iff_kernel _ A w hc]
  exact pencil_ker_iff_affine a b c d hb hd A w (division_cyclic_ne_zero _ w hc)

/-- Any nonzero linear combination `(r • 1 + s • M) *ᵥ w` preserves cyclicity. -/
public theorem spectral_linear_comb_cyclic (a b c d r s : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hrs : r ≠ 0 ∨ s ≠ 0) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0) :
    (realKrylov (spectralBlocks a b c d)
      ((r • (1 : Mat) + s • spectralBlocks a b c d) *ᵥ w)).det ≠ 0 := by
  let M := spectralBlocks a b c d
  let L := r • (1 : Mat) + s • M
  have hLM : L * M = M * L := by
    simp only [L, Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.one_mul, Matrix.mul_one]
  have hLpow (n : ℕ) : L * M ^ n = M ^ n * L := by
    induction n with
    | zero => simp
    | succ n ih => rw [pow_succ, ← Matrix.mul_assoc, ih, Matrix.mul_assoc, hLM, ← Matrix.mul_assoc]
  have hK : realKrylov M (L *ᵥ w) = L * realKrylov M w := by
    ext i j; change ((M ^ j.val) *ᵥ (L *ᵥ w)) i = (L * realKrylov M w) i j
    rw [Matrix.mulVec_mulVec, ← hLpow j.val, ← Matrix.mulVec_mulVec]
    simp [Matrix.mul_apply, Matrix.mulVec, dotProduct, realKrylov]
  rw [hK, Matrix.det_mul]
  exact mul_ne_zero (spectralBlocks_pencil_det_pos a b c d r s hb hd hrs).ne' hc

/-! ### Part 3: Avoidance quadric (§4 (4.1)–(4.2)) -/

/-- **R63 (4.1):** The homogeneous avoidance quadric `F_k(w) = det ![k, M *ᵥ k, w, M *ᵥ w]`. -/
public def avoidanceQuadric (M : Mat) (k w : Vec) : ℝ :=
  (Matrix.of ![k, M *ᵥ k, w, M *ᵥ w]).det

/-- **R63 (4.2), first spectral plane.** -/
public theorem avoidanceQuadric_restrict_plane1 (a b c d : ℝ) (k : Vec) (u₀ u₁ : ℝ) :
    avoidanceQuadric (spectralBlocks a b c d) k ![u₀, u₁, 0, 0] =
      b * d * (k 2 ^ 2 + k 3 ^ 2) * (u₀ ^ 2 + u₁ ^ 2) := by
  unfold avoidanceQuadric; rw [Matrix.det_succ_row_zero]
  simp [spectralBlocks, dotProduct, Fin.sum_univ_succ, Matrix.det_fin_three, Fin.succAbove]; ring

/-- **R63 (4.2), second spectral plane.** -/
public theorem avoidanceQuadric_restrict_plane2 (a b c d : ℝ) (k : Vec) (v₀ v₁ : ℝ) :
    avoidanceQuadric (spectralBlocks a b c d) k ![0, 0, v₀, v₁] =
      b * d * (k 0 ^ 2 + k 1 ^ 2) * (v₀ ^ 2 + v₁ ^ 2) := by
  unfold avoidanceQuadric; rw [Matrix.det_succ_row_zero]
  simp [spectralBlocks, dotProduct, Fin.sum_univ_succ, Matrix.det_fin_three, Fin.succAbove]; ring

/-- `avoidanceQuadric M 0 w = 0`. -/
public theorem avoidanceQuadric_zero_left (M : Mat) (w : Vec) : avoidanceQuadric M 0 w = 0 :=
  Matrix.det_eq_zero_of_row_eq_zero 0 (fun _ => rfl)

/-- `avoidanceQuadric` is symmetric in `k` and `w`. -/
public theorem avoidanceQuadric_symm (M : Mat) (k w : Vec) :
    avoidanceQuadric M k w = avoidanceQuadric M w k := by
  unfold avoidanceQuadric
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 2 * Equiv.swap 1 3
  have hsub : Matrix.of ![w, M *ᵥ w, k, M *ᵥ k] =
      (Matrix.of ![k, M *ᵥ k, w, M *ᵥ w]).submatrix σ id := by
    ext i j; fin_cases i <;> simp [σ, Equiv.swap_apply_def]
  rw [hsub, Matrix.det_permute]
  simp [σ, Equiv.Perm.sign_mul]

/-- If `span {k, M *ᵥ k}` and `span {w, M *ᵥ w}` share a nonzero vector, then
`avoidanceQuadric M k w = 0`. -/
public theorem avoidanceQuadric_eq_zero_of_common_span (M : Mat) (k w v : Vec) (hv : v ≠ 0)
    (hk : v ∈ Submodule.span ℝ ({k, M *ᵥ k} : Set Vec))
    (hw : v ∈ Submodule.span ℝ ({w, M *ᵥ w} : Set Vec)) :
    avoidanceQuadric M k w = 0 := by
  rw [Submodule.mem_span_pair] at hk hw
  obtain ⟨α, β, hk_eq⟩ := hk; obtain ⟨γ, δ, hw_eq⟩ := hw
  unfold avoidanceQuadric; rw [← Matrix.det_transpose]
  apply Matrix.exists_mulVec_eq_zero_iff.mp
  refine ⟨![α, β, -γ, -δ], fun hc => hv (by
    have hα : α = 0 := congrFun hc 0
    have hβ : β = 0 := congrFun hc 1
    rw [← hk_eq, hα, hβ]; simp), ?_⟩
  ext j
  have hkj := congrFun hk_eq j; have hwj := congrFun hw_eq j
  rw [Matrix.mulVec]
  simp only [dotProduct, Fin.sum_univ_four, Matrix.transpose_apply,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.zero_apply]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hkj hwj
  linear_combination hkj - hwj

/-- Covariance of `avoidanceQuadric` under any matrix `G` commuting with `M`. -/
public theorem avoidanceQuadric_comm_mulVec (M G : Mat) (hMG : M * G = G * M) (k w : Vec) :
    avoidanceQuadric M (G *ᵥ k) (G *ᵥ w) = G.det * avoidanceQuadric M k w := by
  unfold avoidanceQuadric
  have hrow (x : Vec) (j : Fin 4) : (G *ᵥ x) j = ∑ l : Fin 4, x l * G j l := by
    simp [Matrix.mulVec, dotProduct, mul_comm]
  have hmat : Matrix.of ![G *ᵥ k, M *ᵥ (G *ᵥ k), G *ᵥ w, M *ᵥ (G *ᵥ w)] =
      Matrix.of ![k, M *ᵥ k, w, M *ᵥ w] * G.transpose := by
    have hk' : M *ᵥ (G *ᵥ k) = G *ᵥ (M *ᵥ k) := by rw [Matrix.mulVec_mulVec, hMG, ← Matrix.mulVec_mulVec]
    have hw' : M *ᵥ (G *ᵥ w) = G *ᵥ (M *ᵥ w) := by rw [Matrix.mulVec_mulVec, hMG, ← Matrix.mulVec_mulVec]
    rw [hk', hw']
    ext i j
    fin_cases i
    · exact hrow k j
    · exact hrow (M *ᵥ k) j
    · exact hrow w j
    · exact hrow (M *ᵥ w) j
  rw [hmat, Matrix.det_mul, Matrix.det_transpose, mul_comm]

/-! ### Part 4: Right-multiplication Möbius bookkeeping (§4.1 (4.5)) -/

private theorem mobiusDenom_pos' (a b c_m d_m : ℝ) (hb : 0 < b) (hcd : c_m ≠ 0 ∨ d_m ≠ 0) :
    0 < (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2 := by
  rcases hcd with hc | hd'
  · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (sq_pos_of_ne_zero hc) (sq_pos_of_pos hb))
  · by_cases hc : c_m = 0
    · simp [hc]; exact sq_pos_of_ne_zero hd'
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _)
        (mul_pos (sq_pos_of_ne_zero hc) (sq_pos_of_pos hb))

/-- `N = c_m • M + d_m • 1` commutes with `M`. -/
public theorem mobius_N_comm (M : Mat) (c_m d_m : ℝ) :
    (c_m • M + d_m • (1 : Mat)) * M = M * (c_m • M + d_m • (1 : Mat)) := by
  simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.one_mul, Matrix.mul_one]

/-- `N = c_m • spectralBlocks a b c d + d_m • 1` has strictly positive determinant. -/
public theorem mobius_N_det_pos (a b c d c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hcd : c_m ≠ 0 ∨ d_m ≠ 0) :
    0 < (c_m • spectralBlocks a b c d + d_m • (1 : Mat)).det :=
  (mobiusN_det_and_inv a b c d c_m d_m hb hd hcd).2.1

/-- **R63 §4.1 (4.5):** `span {u, M' *ᵥ u} = span {w, M *ᵥ w}`. -/
public theorem mobius_span_eq (M : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1)
    (hNdet : (c_m • M + d_m • (1 : Mat)).det ≠ 0) (w : Vec) :
    let N := c_m • M + d_m • (1 : Mat)
    let M' := (a_m • M + b_m • (1 : Mat)) * N⁻¹
    let u := N *ᵥ w
    Submodule.span ℝ ({u, M' *ᵥ u} : Set Vec) = Submodule.span ℝ ({w, M *ᵥ w} : Set Vec) := by
  intro N M' u
  have hMu : M' *ᵥ u = a_m • (M *ᵥ w) + b_m • w := by
    dsimp only [M', u]
    rw [Matrix.mulVec_mulVec, Matrix.mul_assoc,
      Matrix.nonsing_inv_mul N (isUnit_iff_ne_zero.mpr hNdet), Matrix.mul_one,
      Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
  have hu : u = c_m • (M *ᵥ w) + d_m • w := by
    dsimp only [u, N]
    rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
  apply le_antisymm <;> rw [Submodule.span_le] <;> intro x hx
  · rcases hx with h | h <;> rw [h]
    · rw [hu]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
        (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
    · rw [hMu]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
        (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
  · rcases hx with h | h <;> rw [h]
    · have hw_eq : w = a_m • u + (-c_m) • (M' *ᵥ u) := by
        rw [hMu, hu]; ext i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        linear_combination -(w i) * hdet
      rw [hw_eq]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
        (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
    · have hMw_eq : M *ᵥ w = (-b_m) • u + d_m • (M' *ᵥ u) := by
        rw [hMu, hu]; ext i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        linear_combination -((M *ᵥ w) i) * hdet
      rw [hMw_eq]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
        (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))

/-- **R63 §4.1:** If `avoidanceQuadric M k w ≠ 0`, then `N *ᵥ k ∉ span {u, M' *ᵥ u}`. -/
public theorem mobius_kernel_not_mem_span (M : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1)
    (hNdet : (c_m • M + d_m • (1 : Mat)).det ≠ 0) (k w : Vec)
    (hav : avoidanceQuadric M k w ≠ 0) :
    let N := c_m • M + d_m • (1 : Mat)
    let M' := (a_m • M + b_m • (1 : Mat)) * N⁻¹
    let u := N *ᵥ w
    N *ᵥ k ∉ Submodule.span ℝ ({u, M' *ᵥ u} : Set Vec) := by
  intro N M' u hmem
  rw [mobius_span_eq M a_m b_m c_m d_m hdet hNdet w] at hmem
  have hk_ne : k ≠ 0 := fun h0 => hav (by rw [h0]; exact avoidanceQuadric_zero_left M w)
  have hNk_ne : N *ᵥ k ≠ 0 := fun h0 =>
    hk_ne (Matrix.mulVec_injective_of_det_ne_zero hNdet (by simpa using h0))
  have hNk_span : N *ᵥ k ∈ Submodule.span ℝ ({k, M *ᵥ k} : Set Vec) := by
    rw [Submodule.mem_span_pair]; refine ⟨d_m, c_m, ?_⟩
    dsimp only [N]; rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
      Matrix.one_mulVec, add_comm]
  exact hav (avoidanceQuadric_eq_zero_of_common_span M k w (N *ᵥ k) hNk_ne hNk_span hmem)

/-- Exact formula for `(cross12 (A * N⁻¹)).det` under right Möbius multiplication. -/
public theorem mobius_cross12_det (a b c d c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hcd : c_m ≠ 0 ∨ d_m ≠ 0) (A : Mat) :
    let N := c_m • spectralBlocks a b c d + d_m • (1 : Mat)
    (cross12 (A * N⁻¹)).det = (cross12 A).det / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2) := by
  intro N
  have hn2 := mobiusDenom_pos' c d c_m d_m hd hcd
  have hinv := (mobiusN_det_and_inv a b c d c_m d_m hb hd hcd).2.2
  change N⁻¹ = _ at hinv; rw [hinv]
  simp only [cross12, spectralBlocks, Matrix.det_fin_two, Matrix.mul_apply, Fin.sum_univ_four,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  field_simp [hn2.ne']; ring

/-- Exact formula for `(cross21 (A * N⁻¹)).det` under right Möbius multiplication. -/
public theorem mobius_cross21_det (a b c d c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hcd : c_m ≠ 0 ∨ d_m ≠ 0) (A : Mat) :
    let N := c_m • spectralBlocks a b c d + d_m • (1 : Mat)
    (cross21 (A * N⁻¹)).det = (cross21 A).det / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2) := by
  intro N
  have hn1 := mobiusDenom_pos' a b c_m d_m hb hcd
  have hinv := (mobiusN_det_and_inv a b c d c_m d_m hb hd hcd).2.2
  change N⁻¹ = _ at hinv; rw [hinv]
  simp only [cross21, spectralBlocks, Matrix.det_fin_two, Matrix.mul_apply, Fin.sum_univ_four,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  field_simp [hn1.ne']; ring

/-- **R63 §4.1:** Both cross-block determinant signs are preserved under right Möbius change. -/
public theorem mobius_cross_det_signs_preserved (a b c d c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hcd : c_m ≠ 0 ∨ d_m ≠ 0) (A : Mat) :
    let N := c_m • spectralBlocks a b c d + d_m • (1 : Mat)
    SignType.sign (cross12 (A * N⁻¹)).det = SignType.sign (cross12 A).det ∧
    SignType.sign (cross21 (A * N⁻¹)).det = SignType.sign (cross21 A).det := by
  intro N
  rw [mobius_cross12_det a b c d c_m d_m hb hd hcd A,
      mobius_cross21_det a b c d c_m d_m hb hd hcd A]
  exact ⟨by rw [div_eq_mul_inv, sign_mul, sign_pos (inv_pos.mpr (mobiusDenom_pos' c d c_m d_m hd hcd)), mul_one],
         by rw [div_eq_mul_inv, sign_mul, sign_pos (inv_pos.mpr (mobiusDenom_pos' a b c_m d_m hb hcd)), mul_one]⟩

/-- Right-kernel correspondence under right multiplication by `N⁻¹`. -/
public theorem mobius_right_kernel_correspondence (P N : Mat) (hNdet : N.det ≠ 0) (k : Vec) :
    (P * N⁻¹) *ᵥ (N *ᵥ k) = P *ᵥ k := by
  rw [Matrix.mulVec_mulVec, Matrix.mul_assoc,
    Matrix.nonsing_inv_mul N (isUnit_iff_ne_zero.mpr hNdet), Matrix.mul_one]

/-! ### Part 5: Avoiding null vector with `U(w) ≠ 0` (§4 (4.4)) -/

private def nullDeltaPoly (p q : ℝ) : Polynomial ℝ :=
  (1 - X ^ 2) ^ 2 + (C p * (1 - X ^ 2) - C (2 * q) * X) ^ 2

private theorem nullDeltaPoly_eval (p q t : ℝ) :
    (nullDeltaPoly p q).eval t = (1 - t ^ 2) ^ 2 + (p * (1 - t ^ 2) - 2 * q * t) ^ 2 := by
  simp [nullDeltaPoly]

private theorem nullDeltaPoly_eval_pos (p q : ℝ) (hq : 0 < q) (t : ℝ) :
    0 < (nullDeltaPoly p q).eval t := by
  rw [nullDeltaPoly_eval]
  by_cases h1 : 1 - t ^ 2 = 0
  · have ht : t ≠ 0 := fun ht0 => by rw [ht0] at h1; norm_num at h1
    have h2 : p * (1 - t ^ 2) - 2 * q * t ≠ 0 := by
      rw [h1]; intro h0; exact mul_ne_zero hq.ne' ht (by linarith)
    exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h2)
  · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero h1) (sq_nonneg _)

private theorem nullDeltaPoly_expanded (p q : ℝ) :
    nullDeltaPoly p q =
      C (1 + p ^ 2) + C (-4 * p * q) * X + C (4 * q ^ 2 - 2 - 2 * p ^ 2) * X ^ 2 +
      C (4 * p * q) * X ^ 3 + C (1 + p ^ 2) * X ^ 4 := by
  unfold nullDeltaPoly
  simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_one, map_ofNat]; ring

private theorem poly4_coeff (a₀ a₁ a₂ a₃ a₄ : ℝ) :
    let f : Polynomial ℝ := C a₀ + C a₁ * X + C a₂ * X ^ 2 + C a₃ * X ^ 3 + C a₄ * X ^ 4
    f.coeff 0 = a₀ ∧ f.coeff 1 = a₁ ∧ f.coeff 2 = a₂ ∧ f.coeff 3 = a₃ ∧ f.coeff 4 = a₄ := by
  simp

private theorem nullDeltaPoly_not_sq (p q : ℝ) (hq : 0 < q) (hpq : p ≠ 0 ∨ q ≠ 1)
    (h : Polynomial ℝ) : nullDeltaPoly p q ≠ h ^ 2 := by
  intro heq
  have hdeg4 : (nullDeltaPoly p q).natDegree = 4 := by
    rw [nullDeltaPoly_expanded]
    have hlc : (1 : ℝ) + p ^ 2 ≠ 0 := by positivity
    compute_degree!
  rw [heq, Polynomial.natDegree_pow] at hdeg4
  let r₀ := h.coeff 0; let r₁ := h.coeff 1; let r₂ := h.coeff 2
  have hform : h = C r₀ + C r₁ * X + C r₂ * X ^ 2 := by
    ext k; rcases k with _ | _ | _ | k
    · simp [r₀]
    · simp [r₁]
    · simp [r₂]
    · simp [Polynomial.coeff_eq_zero_of_natDegree_lt (by omega : h.natDegree < k + 3)]
  have hsq : h ^ 2 = C (r₀ ^ 2) + C (2 * r₀ * r₁) * X + C (r₁ ^ 2 + 2 * r₀ * r₂) * X ^ 2 +
      C (2 * r₁ * r₂) * X ^ 3 + C (r₂ ^ 2) * X ^ 4 := by
    conv_lhs => rw [hform]
    simp only [map_add, map_mul, map_pow, map_ofNat]; ring
  rw [nullDeltaPoly_expanded, hsq] at heq
  have hl := poly4_coeff (1 + p ^ 2) (-4 * p * q) (4 * q ^ 2 - 2 - 2 * p ^ 2) (4 * p * q) (1 + p ^ 2)
  have hr := poly4_coeff (r₀ ^ 2) (2 * r₀ * r₁) (r₁ ^ 2 + 2 * r₀ * r₂) (2 * r₁ * r₂) (r₂ ^ 2)
  have hc0 : 1 + p ^ 2 = r₀ ^ 2 := by rw [← hl.1, ← hr.1, heq]
  have hc1 : -4 * p * q = 2 * r₀ * r₁ := by rw [← hl.2.1, ← hr.2.1, heq]
  have hc2 : 4 * q ^ 2 - 2 - 2 * p ^ 2 = r₁ ^ 2 + 2 * r₀ * r₂ := by rw [← hl.2.2.1, ← hr.2.2.1, heq]
  have hc3 : 4 * p * q = 2 * r₁ * r₂ := by rw [← hl.2.2.2.1, ← hr.2.2.2.1, heq]
  have hc4 : 1 + p ^ 2 = r₂ ^ 2 := by rw [← hl.2.2.2.2, ← hr.2.2.2.2, heq]
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp (by linarith : r₀ ^ 2 = r₂ ^ 2) with h02 | h02
  · have hr2_ne : r₂ ≠ 0 := fun h0 => by rw [h0] at hc4; nlinarith [sq_nonneg p]
    have hr1 : r₁ = 0 := (mul_eq_zero.mp (by rw [h02] at hc1; linarith : 4 * r₂ * r₁ = 0)).resolve_left
      (mul_ne_zero (by norm_num) hr2_ne)
    have hp0 : p = 0 := (mul_eq_zero.mp (by rw [hr1] at hc3; linarith : p * q = 0)).resolve_right hq.ne'
    have hq1 : q = 1 := by
      have : q ^ 2 = 1 := by rw [h02, hr1, hp0] at hc2; rw [hp0] at hc4; nlinarith
      nlinarith [hq]
    rcases hpq with hp | hq' <;> [exact hp hp0; exact hq' hq1]
  · have hr1_sq : r₁ ^ 2 = 4 * q ^ 2 := by rw [h02] at hc2; nlinarith
    have h1 : 16 * p ^ 2 * q ^ 2 = 4 * r₁ ^ 2 * r₂ ^ 2 := by
      linear_combination (4 * p * q + 2 * r₁ * r₂) * hc3
    rw [hr1_sq, ← hc4] at h1; nlinarith [sq_pos_of_pos hq]

private theorem nullDeltaPoly_sq_eq_imp_zero (p q : ℝ) (hq : 0 < q) (hpq : p ≠ 0 ∨ q ≠ 1)
    (H₁ H₂ : Polynomial ℝ) (heq : H₁ ^ 2 = H₂ ^ 2 * nullDeltaPoly p q) :
    H₁ = 0 ∧ H₂ = 0 := by
  by_cases h2 : H₂ = 0
  · subst h2; simp only [zero_pow two_ne_zero, zero_mul, sq_eq_zero_iff] at heq; exact ⟨heq, rfl⟩
  · exfalso
    let g := EuclideanDomain.gcd H₁ H₂
    have hg_ne : g ≠ 0 := fun hg0 => h2 (zero_dvd_iff.mp (by
      have := EuclideanDomain.gcd_dvd_right H₁ H₂; rwa [show EuclideanDomain.gcd H₁ H₂ = 0 from hg0] at this))
    obtain ⟨A, hA⟩ := EuclideanDomain.gcd_dvd_left H₁ H₂
    obtain ⟨B, hB⟩ := EuclideanDomain.gcd_dvd_right H₁ H₂
    have hcop : IsCoprime A B := ⟨EuclideanDomain.gcdA H₁ H₂, EuclideanDomain.gcdB H₁ H₂,
      mul_left_cancel₀ hg_ne (by
        have hbez := EuclideanDomain.gcd_eq_gcd_ab H₁ H₂
        calc g * (EuclideanDomain.gcdA H₁ H₂ * A + EuclideanDomain.gcdB H₁ H₂ * B)
            = (g * A) * EuclideanDomain.gcdA H₁ H₂ + (g * B) * EuclideanDomain.gcdB H₁ H₂ := by ring
          _ = H₁ * EuclideanDomain.gcdA H₁ H₂ + H₂ * EuclideanDomain.gcdB H₁ H₂ := by rw [← hA, ← hB]
          _ = g * 1 := by rw [← hbez, mul_one])⟩
    have hAB : A ^ 2 = B ^ 2 * nullDeltaPoly p q :=
      mul_left_cancel₀ (pow_ne_zero 2 hg_ne) (by
        calc g ^ 2 * A ^ 2 = (g * A) ^ 2 := by ring
          _ = H₁ ^ 2 := by rw [← hA]
          _ = H₂ ^ 2 * nullDeltaPoly p q := heq
          _ = (g * B) ^ 2 * nullDeltaPoly p q := by rw [← hB]
          _ = g ^ 2 * (B ^ 2 * nullDeltaPoly p q) := by ring)
    have hB_unit : IsUnit B := (isUnit_pow_iff two_ne_zero).mp
      ((hcop.pow (m := 2) (n := 2)).isUnit_of_dvd' ⟨nullDeltaPoly p q, hAB⟩ dvd_rfl)
    obtain ⟨c, hc_unit, hc_eq⟩ := Polynomial.isUnit_iff.mp hB_unit
    have hC : C c * C c⁻¹ = (1 : Polynomial ℝ) := by
      rw [← map_mul, mul_inv_cancel₀ hc_unit.ne_zero, map_one]
    apply nullDeltaPoly_not_sq p q hq hpq (C c⁻¹ * A)
    calc nullDeltaPoly p q = (C c * C c⁻¹) ^ 2 * nullDeltaPoly p q := by rw [hC, one_pow, one_mul]
      _ = (C c⁻¹) ^ 2 * ((C c) ^ 2 * nullDeltaPoly p q) := by ring
      _ = (C c⁻¹) ^ 2 * A ^ 2 := by rw [hc_eq, ← hAB]
      _ = (C c⁻¹ * A) ^ 2 := by ring

private def radialQuad (α β c₀₀ c₀₁ c₁₀ c₁₁ : ℝ) (w : Vec) : ℝ :=
  α * (w 0 ^ 2 + w 1 ^ 2) + β * (w 2 ^ 2 + w 3 ^ 2) +
    (c₀₀ * w 0 * w 2 + c₀₁ * w 0 * w 3 + c₁₀ * w 1 * w 2 + c₁₁ * w 1 * w 3)

private theorem radialQuad_finite_null_zeros (p q : ℝ) (hq : 0 < q) (hpq : p ≠ 0 ∨ q ≠ 1)
    (α β c₀₀ c₀₁ c₁₀ c₁₁ : ℝ)
    (hne : α ≠ 0 ∨ β ≠ 0 ∨ c₀₀ ≠ 0 ∨ c₀₁ ≠ 0 ∨ c₁₀ ≠ 0 ∨ c₁₁ ≠ 0) :
    ∃ P : Polynomial ℝ, P ≠ 0 ∧
      ∀ t v₀ v₁ : ℝ,
        v₀ ^ 2 - v₁ ^ 2 = -(1 - t ^ 2) →
        2 * v₀ * v₁ = p * (1 - t ^ 2) - 2 * q * t →
        radialQuad α β c₀₀ c₀₁ c₁₀ c₁₁ ![1, t, v₀, v₁] = 0 →
        P.eval t = 0 := by
  let D : Polynomial ℝ := -(1 - X ^ 2)
  let P0 : Polynomial ℝ := C p * (1 - X ^ 2) - C (2 * q) * X
  let L₀ : Polynomial ℝ := C c₀₀ + C c₁₀ * X
  let L₁ : Polynomial ℝ := C c₀₁ + C c₁₁ * X
  let H₂ : Polynomial ℝ := C (4 * α * β) * (1 + X ^ 2) - (L₀ ^ 2 + L₁ ^ 2)
  let H₁ : Polynomial ℝ :=
    C (2 * α ^ 2) * (1 + X ^ 2) ^ 2 + C (2 * β ^ 2) * nullDeltaPoly p q -
      (L₀ ^ 2 - L₁ ^ 2) * D - C 2 * L₀ * L₁ * P0
  let P : Polynomial ℝ := H₁ ^ 2 - H₂ ^ 2 * nullDeltaPoly p q
  have hP_ne : P ≠ 0 := by
    intro hP0
    obtain ⟨hH₁, hH₂⟩ := nullDeltaPoly_sq_eq_imp_zero p q hq hpq H₁ H₂ (sub_eq_zero.mp hP0)
    have hH₂_exp : H₂ = C (4 * α * β - c₀₀ ^ 2 - c₀₁ ^ 2) +
        C (-2 * c₀₀ * c₁₀ - 2 * c₀₁ * c₁₁) * X + C (4 * α * β - c₁₀ ^ 2 - c₁₁ ^ 2) * X ^ 2 +
        C 0 * X ^ 3 + C 0 * X ^ 4 := by
      dsimp only [H₂, L₀, L₁]
      simp only [map_sub, map_mul, map_neg, map_pow, map_ofNat, map_zero]
      ring
    have h2c := poly4_coeff (4 * α * β - c₀₀ ^ 2 - c₀₁ ^ 2) (-2 * c₀₀ * c₁₀ - 2 * c₀₁ * c₁₁)
      (4 * α * β - c₁₀ ^ 2 - c₁₁ ^ 2) 0 0
    have h20 : c₀₀ ^ 2 + c₀₁ ^ 2 = 4 * α * β := by
      have : 4 * α * β - c₀₀ ^ 2 - c₀₁ ^ 2 = 0 := by rw [← h2c.1, ← hH₂_exp, hH₂]; rfl
      linarith
    have h21 : c₀₀ * c₁₀ + c₀₁ * c₁₁ = 0 := by
      have : -2 * c₀₀ * c₁₀ - 2 * c₀₁ * c₁₁ = 0 := by rw [← h2c.2.1, ← hH₂_exp, hH₂]; rfl
      linarith
    have h22 : c₁₀ ^ 2 + c₁₁ ^ 2 = 4 * α * β := by
      have : 4 * α * β - c₁₀ ^ 2 - c₁₁ ^ 2 = 0 := by rw [← h2c.2.2.1, ← hH₂_exp, hH₂]; rfl
      linarith
    have hH₁_exp : H₁ =
        C (2 * α ^ 2 + 2 * β ^ 2 * (1 + p ^ 2) + c₀₀ ^ 2 - c₀₁ ^ 2 - 2 * c₀₀ * c₀₁ * p) +
        C (-8 * β ^ 2 * p * q + 2 * (c₀₀ * c₁₀ - c₀₁ * c₁₁) -
          2 * (c₀₀ * c₁₁ + c₀₁ * c₁₀) * p + 4 * c₀₀ * c₀₁ * q) * X +
        C (4 * α ^ 2 + 2 * β ^ 2 * (4 * q ^ 2 - 2 - 2 * p ^ 2) -
          (c₀₀ ^ 2 - c₀₁ ^ 2) + (c₁₀ ^ 2 - c₁₁ ^ 2) +
          2 * (c₀₀ * c₀₁ - c₁₀ * c₁₁) * p + 4 * (c₀₀ * c₁₁ + c₀₁ * c₁₀) * q) * X ^ 2 +
        C (8 * β ^ 2 * p * q - 2 * (c₀₀ * c₁₀ - c₀₁ * c₁₁) +
          2 * (c₀₀ * c₁₁ + c₀₁ * c₁₀) * p + 4 * c₁₀ * c₁₁ * q) * X ^ 3 +
        C (2 * α ^ 2 + 2 * β ^ 2 * (1 + p ^ 2) - (c₁₀ ^ 2 - c₁₁ ^ 2) + 2 * c₁₀ * c₁₁ * p) * X ^ 4 := by
      dsimp only [H₁, D, P0, L₀, L₁]; rw [nullDeltaPoly_expanded]
      simp only [map_add, map_sub, map_mul, map_neg, map_pow, map_one, map_ofNat]; ring
    have h1c := poly4_coeff
      (2 * α ^ 2 + 2 * β ^ 2 * (1 + p ^ 2) + c₀₀ ^ 2 - c₀₁ ^ 2 - 2 * c₀₀ * c₀₁ * p)
      (-8 * β ^ 2 * p * q + 2 * (c₀₀ * c₁₀ - c₀₁ * c₁₁) -
        2 * (c₀₀ * c₁₁ + c₀₁ * c₁₀) * p + 4 * c₀₀ * c₀₁ * q)
      (4 * α ^ 2 + 2 * β ^ 2 * (4 * q ^ 2 - 2 - 2 * p ^ 2) -
        (c₀₀ ^ 2 - c₀₁ ^ 2) + (c₁₀ ^ 2 - c₁₁ ^ 2) +
        2 * (c₀₀ * c₀₁ - c₁₀ * c₁₁) * p + 4 * (c₀₀ * c₁₁ + c₀₁ * c₁₀) * q)
      (8 * β ^ 2 * p * q - 2 * (c₀₀ * c₁₀ - c₀₁ * c₁₁) +
        2 * (c₀₀ * c₁₁ + c₀₁ * c₁₀) * p + 4 * c₁₀ * c₁₁ * q)
      (2 * α ^ 2 + 2 * β ^ 2 * (1 + p ^ 2) - (c₁₀ ^ 2 - c₁₁ ^ 2) + 2 * c₁₀ * c₁₁ * p)
    have hc2 : 4 * α ^ 2 + 2 * β ^ 2 * (4 * q ^ 2 - 2 - 2 * p ^ 2) - (c₀₀ ^ 2 - c₀₁ ^ 2) +
        (c₁₀ ^ 2 - c₁₁ ^ 2) + 2 * (c₀₀ * c₀₁ - c₁₀ * c₁₁) * p +
        4 * (c₀₀ * c₁₁ + c₀₁ * c₁₀) * q = 0 := by
      rw [← h1c.2.2.1, ← hH₁_exp, hH₁]; rfl
    have hc4 : 2 * α ^ 2 + 2 * β ^ 2 * (1 + p ^ 2) - (c₁₀ ^ 2 - c₁₁ ^ 2) +
        2 * c₁₀ * c₁₁ * p = 0 := by
      rw [← h1c.2.2.2.2, ← hH₁_exp, hH₁]; rfl
    have hdet_sq : (c₀₀ * c₁₁ - c₀₁ * c₁₀) ^ 2 = (4 * α * β) ^ 2 := by
      have : (c₀₀ * c₁₁ - c₀₁ * c₁₀) ^ 2 + (c₀₀ * c₁₀ + c₀₁ * c₁₁) ^ 2 =
          (c₀₀ ^ 2 + c₀₁ ^ 2) * (c₁₀ ^ 2 + c₁₁ ^ 2) := by ring
      rw [h20, h21, h22] at this; linarith
    have hcase (s : ℝ) (hs : s = 1 ∨ s = -1) (hc10 : c₁₀ = -s * c₀₁) (hc11 : c₁₁ = s * c₀₀) :
        False := by
      rw [hc10, hc11] at hc2 hc4
      let Xv := c₀₀ ^ 2 - c₀₁ ^ 2; let Yv := 2 * c₀₀ * c₀₁
      have hXY_sq : Xv ^ 2 + Yv ^ 2 = 16 * α ^ 2 * β ^ 2 := by
        dsimp only [Xv, Yv]; linear_combination (c₀₀ ^ 2 + c₀₁ ^ 2 + 4 * α * β) * h20
      have hqX : s * q * Xv = -2 * (α ^ 2 + β ^ 2 * q ^ 2) := by
        dsimp only [Xv]; rcases hs with rfl | rfl <;> linear_combination (2 * hc4 + hc2) / 4
      have hY_sq : q ^ 2 * Yv ^ 2 + 4 * (α ^ 2 - β ^ 2 * q ^ 2) ^ 2 = 0 := by
        rcases hs with rfl | rfl
        · linear_combination q ^ 2 * hXY_sq - (q * Xv - 2 * (α ^ 2 + β ^ 2 * q ^ 2)) * hqX
        · linear_combination q ^ 2 * hXY_sq - (-q * Xv - 2 * (α ^ 2 + β ^ 2 * q ^ 2)) * hqX
      have hY0 : Yv = 0 := by
        have : q ^ 2 * Yv ^ 2 = 0 := by nlinarith [sq_nonneg (q * Yv), sq_nonneg (α ^ 2 - β ^ 2 * q ^ 2)]
        exact sq_eq_zero_iff.mp ((mul_eq_zero.mp this).resolve_left (sq_pos_of_pos hq).ne')
      have hαsq : α ^ 2 = β ^ 2 * q ^ 2 := by
        nlinarith [sq_nonneg (q * Yv), sq_nonneg (α ^ 2 - β ^ 2 * q ^ 2)]
      have hβ_kill : 2 * q * β ^ 2 * ((q - s) ^ 2 + p ^ 2) = 0 := by
        dsimp only [Yv] at hY0
        rcases hs with rfl | rfl
        · linear_combination q * hc4 - (2 * hc4 + hc2) / 4 + q * p * hY0 - 2 * (q - 1) * hαsq
        · linear_combination q * hc4 + (2 * hc4 + hc2) / 4 + q * p * hY0 - 2 * (q + 1) * hαsq
      have hpq_pos : 0 < (q - s) ^ 2 + p ^ 2 := by
        rcases hs with rfl | rfl
        · rcases hpq with hp | hq'
          · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hp)
          · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr hq')) (sq_nonneg _)
        · have : 0 < q - (-1) := by linarith
          positivity
      have hβ0 : β = 0 := sq_eq_zero_iff.mp ((mul_eq_zero.mp
        ((mul_eq_zero.mp hβ_kill).resolve_right hpq_pos.ne')).resolve_left (by positivity))
      have hα0 : α = 0 := sq_eq_zero_iff.mp (by rw [hβ0] at hαsq; linarith)
      rw [hα0, hβ0] at h20 h22
      have hc00 : c₀₀ = 0 := by nlinarith [sq_nonneg c₀₀, sq_nonneg c₀₁]
      have hc01 : c₀₁ = 0 := by nlinarith [sq_nonneg c₀₀, sq_nonneg c₀₁]
      have hc10' : c₁₀ = 0 := by rw [hc10, hc01]; ring
      have hc11' : c₁₁ = 0 := by rw [hc11, hc00]; ring
      tauto
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hdet_sq with hdet_pos | hdet_neg
    · have : (c₁₀ + c₀₁) ^ 2 + (c₁₁ - c₀₀) ^ 2 = 0 := by linear_combination h22 + h20 - 2 * hdet_pos
      exact hcase 1 (Or.inl rfl)
        (by nlinarith [sq_nonneg (c₁₀ + c₀₁), sq_nonneg (c₁₁ - c₀₀)])
        (by nlinarith [sq_nonneg (c₁₀ + c₀₁), sq_nonneg (c₁₁ - c₀₀)])
    · have : (c₁₀ - c₀₁) ^ 2 + (c₁₁ + c₀₀) ^ 2 = 0 := by linear_combination h22 + h20 + 2 * hdet_neg
      exact hcase (-1) (Or.inr rfl)
        (by nlinarith [sq_nonneg (c₁₀ - c₀₁), sq_nonneg (c₁₁ + c₀₀)])
        (by nlinarith [sq_nonneg (c₁₀ - c₀₁), sq_nonneg (c₁₁ + c₀₀)])
  refine ⟨P, hP_ne, fun t v₀ v₁ hdiff hprod hzero => ?_⟩
  have hR_sq : (v₀ ^ 2 + v₁ ^ 2) ^ 2 = (nullDeltaPoly p q).eval t := by
    rw [nullDeltaPoly_eval]
    linear_combination (v₀ ^ 2 - v₁ ^ 2 - (1 - t ^ 2)) * hdiff +
      (2 * v₀ * v₁ + p * (1 - t ^ 2) - 2 * q * t) * hprod
  have hR_sq' : (v₀ ^ 2 + v₁ ^ 2) ^ 2 = (1 - t ^ 2) ^ 2 + (p * (1 - t ^ 2) - 2 * q * t) ^ 2 := by
    rwa [nullDeltaPoly_eval] at hR_sq
  have hprod_eval : 2 * (radialQuad α β c₀₀ c₀₁ c₁₀ c₁₁ ![1, t, v₀, v₁] *
      radialQuad α β c₀₀ c₀₁ c₁₀ c₁₁ ![1, t, -v₀, -v₁]) =
      H₁.eval t + H₂.eval t * (v₀ ^ 2 + v₁ ^ 2) := by
    dsimp only [radialQuad, H₁, H₂, D, P0, L₀, L₁]
    simp only [eval_add, eval_sub, eval_mul, eval_neg, eval_pow, eval_C, eval_X, eval_one,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, nullDeltaPoly_eval]
    linear_combination 2 * β ^ 2 * hR_sq' -
      ((c₀₀ + c₁₀ * t) ^ 2 - (c₀₁ + c₁₁ * t) ^ 2) * hdiff -
      2 * (c₀₀ + c₁₀ * t) * (c₀₁ + c₁₁ * t) * hprod
  have hplus_zero : H₁.eval t + H₂.eval t * (v₀ ^ 2 + v₁ ^ 2) = 0 := by
    rw [← hprod_eval, hzero, zero_mul, mul_zero]
  dsimp only [P]; simp only [eval_sub, eval_mul, eval_pow]; rw [← hR_sq]
  linear_combination (H₁.eval t - H₂.eval t * (v₀ ^ 2 + v₁ ^ 2)) * hplus_zero

private theorem exists_real_complex_sqrt' (X Y : ℝ) :
    ∃ u v : ℝ, u ^ 2 - v ^ 2 = X ∧ 2 * u * v = Y ∧
      u ^ 2 + v ^ 2 = Real.sqrt (X ^ 2 + Y ^ 2) := by
  let r := Real.sqrt (X ^ 2 + Y ^ 2)
  have hr_sq : r ^ 2 = X ^ 2 + Y ^ 2 := Real.sq_sqrt (by positivity)
  have hX_le : |X| ≤ r := by
    have : |X| ^ 2 ≤ r ^ 2 := by rw [sq_abs, hr_sq]; nlinarith [sq_nonneg Y]
    nlinarith [abs_nonneg X, Real.sqrt_nonneg (X ^ 2 + Y ^ 2)]
  have hpos1 : 0 ≤ (r + X) / 2 := by linarith [neg_abs_le X]
  have hpos2 : 0 ≤ (r - X) / 2 := by linarith [le_abs_self X]
  let sgn : ℝ := if 0 ≤ Y then 1 else -1
  have hsgn_sq : sgn ^ 2 = 1 := by dsimp [sgn]; split_ifs <;> norm_num
  refine ⟨Real.sqrt ((r + X) / 2), sgn * Real.sqrt ((r - X) / 2), ?_, ?_, ?_⟩
  · rw [mul_pow, hsgn_sq, one_mul, Real.sq_sqrt hpos1, Real.sq_sqrt hpos2]; ring
  · have hmul : Real.sqrt ((r + X) / 2) * Real.sqrt ((r - X) / 2) = Real.sqrt ((Y / 2) ^ 2) := by
      rw [← Real.sqrt_mul hpos1]; congr 1; linear_combination hr_sq / 4
    have h2 : 2 * Real.sqrt ((r + X) / 2) * (sgn * Real.sqrt ((r - X) / 2)) = sgn * |Y| := by
      calc _ = sgn * (2 * (Real.sqrt ((r + X) / 2) * Real.sqrt ((r - X) / 2))) := by ring
        _ = sgn * (2 * |Y / 2|) := by rw [hmul, Real.sqrt_sq_eq_abs]
        _ = sgn * |Y| := by rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]; ring
    rw [h2]; dsimp [sgn]; split_ifs with hY
    · rw [one_mul, abs_of_nonneg hY]
    · rw [abs_of_neg (not_le.mp hY)]; ring
  · rw [mul_pow, hsgn_sq, one_mul, Real.sq_sqrt hpos1, Real.sq_sqrt hpos2]; ring

private theorem avoidanceQuadric_eq_radialQuad (a b c d : ℝ) (k w : Vec) :
    let s := (a - c) ^ 2 + b ^ 2 + d ^ 2
    avoidanceQuadric (spectralBlocks a b c d) k w =
      radialQuad (b * d * (k 2 ^ 2 + k 3 ^ 2)) (b * d * (k 0 ^ 2 + k 1 ^ 2))
        (-s * k 1 * k 3 - 2 * b * d * k 0 * k 2) (s * k 1 * k 2 - 2 * b * d * k 0 * k 3)
        (s * k 0 * k 3 - 2 * b * d * k 1 * k 2) (-s * k 0 * k 2 - 2 * b * d * k 1 * k 3) w := by
  dsimp only [avoidanceQuadric, radialQuad]; rw [Matrix.det_succ_row_zero]
  simp [spectralBlocks, dotProduct, Fin.sum_univ_succ, Matrix.det_fin_three, Fin.succAbove]; ring

private theorem uFactor_diag_eq_radialQuad (a b c d : ℝ) (S : Mat) (w : Vec) :
    uFactor (spectralBlocks a b c d) (quadricOmega 1 0 1 0) w
      (volumeDual S *ᵥ (quadricOmega 1 0 1 0 *ᵥ w)) =
      radialQuad (b * S 2 3) (d * S 0 1)
        (-a * S 1 3 - b * S 0 3 + c * S 1 3 + d * S 1 2)
        (-a * S 1 2 - b * S 0 2 + c * S 1 2 - d * S 1 3)
        (-a * S 0 3 + b * S 1 3 + c * S 0 3 + d * S 0 2)
        (-a * S 0 2 + b * S 1 2 + c * S 0 2 - d * S 0 3) w := by
  simp [uFactor, radialQuad, spectralBlocks, quadricOmega, volumeDual,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

private theorem exists_real_null_uFactor_avoiding_diag (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (S : Mat) (hS : S.transpose = -S) (hSne : S ≠ 0)
    (ks : Finset Vec) (hks : ∀ k ∈ ks, k ≠ 0) :
    ∃ w : Vec,
      0 < w 0 ^ 2 + w 1 ^ 2 ∧ 0 < w 2 ^ 2 + w 3 ^ 2 ∧
      (quadricOmega 1 0 1 0 *ᵥ w) ⬝ᵥ w = 0 ∧
      (quadricOmega 1 0 1 0 *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 ∧
      uFactor (spectralBlocks a b c d) (quadricOmega 1 0 1 0) w
        (volumeDual S *ᵥ (quadricOmega 1 0 1 0 *ᵥ w)) ≠ 0 ∧
      ∀ k ∈ ks, avoidanceQuadric (spectralBlocks a b c d) k w ≠ 0 := by
  let p : ℝ := (a - c) / d; let q : ℝ := b / d
  have hq : 0 < q := div_pos hb hd
  have hpq : p ≠ 0 ∨ q ≠ 1 := by
    rcases hne with hac | hbd
    · exact Or.inl (div_ne_zero (sub_ne_zero.mpr hac) hd.ne')
    · exact Or.inr fun h => hbd ((div_eq_one_iff_eq hd.ne').mp h)
  have hU_coeffs_ne :
      b * S 2 3 ≠ 0 ∨ d * S 0 1 ≠ 0 ∨
      (-a * S 1 3 - b * S 0 3 + c * S 1 3 + d * S 1 2) ≠ 0 ∨
      (-a * S 1 2 - b * S 0 2 + c * S 1 2 - d * S 1 3) ≠ 0 ∨
      (-a * S 0 3 + b * S 1 3 + c * S 0 3 + d * S 0 2) ≠ 0 ∨
      (-a * S 0 2 + b * S 1 2 + c * S 0 2 - d * S 0 3) ≠ 0 := by
    by_contra! h0
    rcases h0 with ⟨h23, h01, hC00, hC01, hC10, hC11⟩
    have hS23 : S 2 3 = 0 := (mul_eq_zero.mp h23).resolve_left hb.ne'
    have hS01 : S 0 1 = 0 := (mul_eq_zero.mp h01).resolve_left hd.ne'
    have hdetL : ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) ≠ 0 := by
      have h1 : 0 < (a - c) ^ 2 + (b - d) ^ 2 := by
        rcases hne with h | h
        · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (sq_nonneg _)
        · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr h))
      exact (mul_pos h1 (by positivity)).ne'
    have hS02 : S 0 2 = 0 := (mul_eq_zero.mp (by
      linear_combination (2 * b * d * (a - c)) * hC00 +
        (-b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC01 +
        (d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC10 +
        (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC11 :
        ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 0 2 = 0)).resolve_left hdetL
    have hS03 : S 0 3 = 0 := (mul_eq_zero.mp (by
      linear_combination (-b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC00 +
        (-2 * b * d * (a - c)) * hC01 +
        (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC10 +
        (-d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC11 :
        ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 0 3 = 0)).resolve_left hdetL
    have hS12 : S 1 2 = 0 := (mul_eq_zero.mp (by
      linear_combination (d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC00 +
        (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC01 +
        (-2 * b * d * (a - c)) * hC10 +
        (b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC11 :
        ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 1 2 = 0)).resolve_left hdetL
    have hS13 : S 1 3 = 0 := (mul_eq_zero.mp (by
      linear_combination (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC00 +
        (-d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC01 +
        (b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC10 +
        (2 * b * d * (a - c)) * hC11 :
        ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 1 3 = 0)).resolve_left hdetL
    have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
    have hdiag (i : Fin 4) : S i i = 0 := by linarith [hs i i]
    apply hSne; ext i j
    fin_cases i <;> fin_cases j <;>
      simp [hdiag, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3, hS01, hS02, hS03, hS12, hS13, hS23]
  obtain ⟨PU, hPU_ne, hPU⟩ := radialQuad_finite_null_zeros p q hq hpq _ _ _ _ _ _ hU_coeffs_ne
  have hFk_poly (k : Vec) (hk : k ≠ 0) :
      ∃ Pk : Polynomial ℝ, Pk ≠ 0 ∧ ∀ t v₀ v₁ : ℝ,
        v₀ ^ 2 - v₁ ^ 2 = -(1 - t ^ 2) → 2 * v₀ * v₁ = p * (1 - t ^ 2) - 2 * q * t →
        avoidanceQuadric (spectralBlocks a b c d) k ![1, t, v₀, v₁] = 0 → Pk.eval t = 0 := by
    have hk_ne : b * d * (k 2 ^ 2 + k 3 ^ 2) ≠ 0 ∨ b * d * (k 0 ^ 2 + k 1 ^ 2) ≠ 0 := by
      by_contra! h0
      have h23 : k 2 ^ 2 + k 3 ^ 2 = 0 := (mul_eq_zero.mp h0.1).resolve_left (mul_pos hb hd).ne'
      have h01 : k 0 ^ 2 + k 1 ^ 2 = 0 := (mul_eq_zero.mp h0.2).resolve_left (mul_pos hb hd).ne'
      have hk0 : k 0 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1)]
      have hk1 : k 1 = 0 := by nlinarith [sq_nonneg (k 0), sq_nonneg (k 1)]
      have hk2 : k 2 = 0 := by nlinarith [sq_nonneg (k 2), sq_nonneg (k 3)]
      have hk3 : k 3 = 0 := by nlinarith [sq_nonneg (k 2), sq_nonneg (k 3)]
      apply hk; ext i; fin_cases i <;> assumption
    obtain ⟨Pk, hPk_ne, hPk⟩ := radialQuad_finite_null_zeros p q hq hpq
      (b * d * (k 2 ^ 2 + k 3 ^ 2)) (b * d * (k 0 ^ 2 + k 1 ^ 2))
      (-((a - c) ^ 2 + b ^ 2 + d ^ 2) * k 1 * k 3 - 2 * b * d * k 0 * k 2)
      (((a - c) ^ 2 + b ^ 2 + d ^ 2) * k 1 * k 2 - 2 * b * d * k 0 * k 3)
      (((a - c) ^ 2 + b ^ 2 + d ^ 2) * k 0 * k 3 - 2 * b * d * k 1 * k 2)
      (-((a - c) ^ 2 + b ^ 2 + d ^ 2) * k 0 * k 2 - 2 * b * d * k 1 * k 3) (by tauto)
    exact ⟨Pk, hPk_ne, fun t v₀ v₁ hd' hp' hz => by
      rw [avoidanceQuadric_eq_radialQuad] at hz; exact hPk t v₀ v₁ hd' hp' hz⟩
  let badK : Vec → Finset ℝ := fun k =>
    if hk : k ≠ 0 then (Classical.choose (hFk_poly k hk)).roots.toFinset else ∅
  obtain ⟨t, ht_not⟩ := Infinite.exists_notMem_finset (PU.roots.toFinset ∪ ks.biUnion badK)
  obtain ⟨v₀, v₁, hdiff, hprod, hsum⟩ :=
    exists_real_complex_sqrt' (-(1 - t ^ 2)) (p * (1 - t ^ 2) - 2 * q * t)
  have hv_pos : 0 < v₀ ^ 2 + v₁ ^ 2 := by
    rw [hsum, show (-(1 - t ^ 2)) ^ 2 + (p * (1 - t ^ 2) - 2 * q * t) ^ 2 =
      (nullDeltaPoly p q).eval t by rw [nullDeltaPoly_eval]; ring]
    exact Real.sqrt_pos.mpr (nullDeltaPoly_eval_pos p q hq t)
  refine ⟨![1, t, v₀, v₁], by simp; positivity, by simpa using hv_pos, ?_, ?_, ?_, ?_⟩
  · simp [quadricOmega, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; linarith
  · simp [quadricOmega, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have hp' : p * d = a - c := div_mul_cancel₀ _ hd.ne'
    have hq' : q * d = b := div_mul_cancel₀ _ hd.ne'
    linear_combination c * hdiff - d * hprod - (1 - t ^ 2) * hp' + 2 * t * hq'
  · intro hU0; rw [uFactor_diag_eq_radialQuad] at hU0
    exact ht_not (Finset.mem_union_left _ (Multiset.mem_toFinset.mpr
      ((Polynomial.mem_roots hPU_ne).mpr (hPU t v₀ v₁ hdiff hprod hU0))))
  · intro k hk hFk0
    have hk_ne := hks k hk; have hspec := Classical.choose_spec (hFk_poly k hk_ne)
    have hmem : t ∈ badK k := by
      dsimp only [badK]
      split_ifs
      exact Multiset.mem_toFinset.mpr
        ((Polynomial.mem_roots hspec.1).mpr (hspec.2 t v₀ v₁ hdiff hprod hFk0))
    exact ht_not (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨k, hk, hmem⟩))

/-- **R63 §4 (4.4):** For any nonsingular block symmetrizer `Ω = quadricOmega X Y Z T`,
any nonzero skew form `S`, and any finite set `ks` of nonzero kernels, there exists a
cyclic real null vector `w` with `uFactor ≠ 0` and `∀ k ∈ ks, avoidanceQuadric M k w ≠ 0`. -/
public theorem exists_real_null_uFactor_ne_zero_avoiding_kernels
    (a b c d X Y Z T : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (hXY : 0 < X ^ 2 + Y ^ 2) (hZT : 0 < Z ^ 2 + T ^ 2)
    (S : Mat) (hS : S.transpose = -S) (hSne : S ≠ 0)
    (ks : Finset Vec) (hks : ∀ k ∈ ks, k ≠ 0) :
    ∃ w : Vec,
      0 < w 0 ^ 2 + w 1 ^ 2 ∧ 0 < w 2 ^ 2 + w 3 ^ 2 ∧
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ w = 0 ∧
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 ∧
      uFactor (spectralBlocks a b c d) (quadricOmega X Y Z T) w
        (volumeDual S *ᵥ (quadricOmega X Y Z T *ᵥ w)) ≠ 0 ∧
      ∀ k ∈ ks, avoidanceQuadric (spectralBlocks a b c d) k w ≠ 0 := by
  let M := spectralBlocks a b c d; let Ω := quadricOmega X Y Z T; let Ω₀ := quadricOmega 1 0 1 0
  let r₁ := Real.sqrt (X ^ 2 + Y ^ 2); let r₂ := Real.sqrt (Z ^ 2 + T ^ 2)
  have hr₁_pos : 0 < r₁ := Real.sqrt_pos.mpr hXY; have hr₂_pos : 0 < r₂ := Real.sqrt_pos.mpr hZT
  have hr₁_sq : r₁ ^ 2 = X ^ 2 + Y ^ 2 := Real.sq_sqrt hXY.le
  have hr₂_sq : r₂ ^ 2 = Z ^ 2 + T ^ 2 := Real.sq_sqrt hZT.le
  obtain ⟨u₁, v₁, huv₁_d, huv₁_p, huv₁_s⟩ := exists_real_complex_sqrt' X Y
  obtain ⟨u₂, v₂, huv₂_d, huv₂_p, huv₂_s⟩ := exists_real_complex_sqrt' Z T
  let α₁ := u₁ / r₁; let β₁ := v₁ / r₁; let α₂ := u₂ / r₂; let β₂ := v₂ / r₂
  let G := spectralBlocks α₁ β₁ α₂ β₂
  have hαβ₁ : α₁ ^ 2 + β₁ ^ 2 = 1 / r₁ := by dsimp [α₁, β₁]; field_simp [hr₁_pos.ne']; linarith [huv₁_s]
  have hαβ₂ : α₂ ^ 2 + β₂ ^ 2 = 1 / r₂ := by dsimp [α₂, β₂]; field_simp [hr₂_pos.ne']; linarith [huv₂_s]
  have hGdet : G.det ≠ 0 := by
    have hdet : G.det = (α₁ ^ 2 + β₁ ^ 2) * (α₂ ^ 2 + β₂ ^ 2) := by
      rw [Matrix.det_succ_row_zero]
      simp [G, spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three, Fin.succAbove]; ring
    rw [hdet, hαβ₁, hαβ₂]; positivity
  have hGM : M * G = G * M := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [M, G, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have h1_xx : (α₁ ^ 2 - β₁ ^ 2) * X + 2 * α₁ * β₁ * Y = 1 := by
    dsimp [α₁, β₁]; field_simp [hr₁_pos.ne']; linear_combination X * huv₁_d + Y * huv₁_p - hr₁_sq
  have h1_xy : -2 * α₁ * β₁ * X + (α₁ ^ 2 - β₁ ^ 2) * Y = 0 := by
    dsimp [α₁, β₁]; field_simp [hr₁_pos.ne']; linear_combination Y * huv₁_d - X * huv₁_p
  have h2_zz : (α₂ ^ 2 - β₂ ^ 2) * Z + 2 * α₂ * β₂ * T = 1 := by
    dsimp [α₂, β₂]; field_simp [hr₂_pos.ne']; linear_combination Z * huv₂_d + T * huv₂_p - hr₂_sq
  have h2_zt : -2 * α₂ * β₂ * Z + (α₂ ^ 2 - β₂ ^ 2) * T = 0 := by
    dsimp [α₂, β₂]; field_simp [hr₂_pos.ne']; linear_combination T * huv₂_d - Z * huv₂_p
  have hGΩ : G.transpose * Ω * G = Ω₀ := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [G, Ω, Ω₀, spectralBlocks, quadricOmega, Matrix.mul_apply, Fin.sum_univ_four] <;>
      first | linear_combination h1_xx | linear_combination -h1_xx
            | linear_combination h1_xy | linear_combination h2_zz
            | linear_combination -h2_zz | linear_combination h2_zt
  let S₀ := G.transpose * S * G
  have hS₀_skew : S₀.transpose = -S₀ := by simp [S₀, Matrix.transpose_mul, hS, Matrix.mul_assoc]
  have hS₀_ne : S₀ ≠ 0 := fun h0 => hSne (by
    have hGt : G.transpose.det ≠ 0 := by simpa using hGdet
    have h1 := congrArg (fun B => (G.transpose)⁻¹ * B * G⁻¹) h0
    simp only [S₀, Matrix.mul_zero, Matrix.zero_mul, Matrix.mul_assoc,
      Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hGdet), Matrix.mul_one] at h1
    rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hGt), Matrix.one_mul] at h1
    exact h1)
  have hks₀ : ∀ k₀ ∈ ks.image (fun k => G⁻¹ *ᵥ k), k₀ ≠ 0 := by
    intro k₀ hk₀ h0; obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hk₀
    exact hks k hk (by
      rw [← Matrix.one_mulVec k, ← Matrix.mul_nonsing_inv G (isUnit_iff_ne_zero.mpr hGdet),
        ← Matrix.mulVec_mulVec, h0, Matrix.mulVec_zero])
  obtain ⟨w₀, hw₀_1, hw₀_2, hnull₀, hnull₁, hU₀, hav₀⟩ :=
    exists_real_null_uFactor_avoiding_diag a b c d hb hd hne S₀ hS₀_skew hS₀_ne _ hks₀
  let w := G *ᵥ w₀
  refine ⟨w, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [show w 0 ^ 2 + w 1 ^ 2 = (α₁ ^ 2 + β₁ ^ 2) * (w₀ 0 ^ 2 + w₀ 1 ^ 2) by
      simp [w, G, spectralBlocks, dotProduct, Fin.sum_univ_four]; ring, hαβ₁]
    exact mul_pos (div_pos one_pos hr₁_pos) hw₀_1
  · rw [show w 2 ^ 2 + w 3 ^ 2 = (α₂ ^ 2 + β₂ ^ 2) * (w₀ 2 ^ 2 + w₀ 3 ^ 2) by
      simp [w, G, spectralBlocks, dotProduct, Fin.sum_univ_four]; ring, hαβ₂]
    exact mul_pos (div_pos one_pos hr₂_pos) hw₀_2
  · calc (Ω *ᵥ w) ⬝ᵥ w = ((Ω *ᵥ (G *ᵥ w₀)) ᵥ* G) ⬝ᵥ w₀ := Matrix.dotProduct_mulVec _ _ _
      _ = (G.transpose *ᵥ (Ω *ᵥ (G *ᵥ w₀))) ⬝ᵥ w₀ := by rw [← Matrix.mulVec_transpose]
      _ = ((G.transpose * Ω * G) *ᵥ w₀) ⬝ᵥ w₀ := by simp only [Matrix.mulVec_mulVec, Matrix.mul_assoc]
      _ = 0 := by rw [hGΩ]; exact hnull₀
  · calc (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = (Ω *ᵥ (G *ᵥ w₀)) ⬝ᵥ (G *ᵥ (M *ᵥ w₀)) := by
          simp only [w, Matrix.mulVec_mulVec, hGM]
      _ = ((Ω *ᵥ (G *ᵥ w₀)) ᵥ* G) ⬝ᵥ (M *ᵥ w₀) := Matrix.dotProduct_mulVec _ _ _
      _ = (G.transpose *ᵥ (Ω *ᵥ (G *ᵥ w₀))) ⬝ᵥ (M *ᵥ w₀) := by rw [← Matrix.mulVec_transpose]
      _ = ((G.transpose * Ω * G) *ᵥ w₀) ⬝ᵥ (M *ᵥ w₀) := by simp only [Matrix.mulVec_mulVec, Matrix.mul_assoc]
      _ = 0 := by rw [hGΩ]; exact hnull₁
  · have hu_rew (Ω₁ S₁ : Mat) (hM₁ : Ω₁ * M = M.transpose * Ω₁) (v : Vec) :
        uFactor M Ω₁ v (volumeDual S₁ *ᵥ (Ω₁ *ᵥ v)) =
          (Ω₁ *ᵥ (M *ᵥ v)) ⬝ᵥ (volumeDual S₁ *ᵥ (Ω₁ *ᵥ v)) := by
      rw [uFactor, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose,
        Matrix.mulVec_mulVec, ← hM₁, ← Matrix.mulVec_mulVec]
    have hg : G.transpose *ᵥ (Ω *ᵥ w) = Ω₀ *ᵥ w₀ := by
      simp only [w, Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hGΩ]
    have hh : G.transpose *ᵥ (Ω *ᵥ (M *ᵥ w)) = Ω₀ *ᵥ (M *ᵥ w₀) := by
      rw [show Ω *ᵥ (M *ᵥ w) = Ω *ᵥ (G *ᵥ (M *ᵥ w₀)) by simp only [w, Matrix.mulVec_mulVec, hGM]]
      simp only [Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hGΩ]
    have hcong := volumeDual_congruence G S (Ω *ᵥ (M *ᵥ w)) (Ω *ᵥ w) hS
    rw [hh, hg] at hcong
    rw [hu_rew Ω₀ S₀ (quadricOmega_symmetrizes a b c d 1 0 1 0).2 w₀] at hU₀
    rw [hu_rew Ω S (quadricOmega_symmetrizes a b c d X Y Z T).2 w]
    intro hzero; rw [hzero, mul_zero] at hcong; exact hU₀ hcong
  · intro k hk
    rw [show k = G *ᵥ (G⁻¹ *ᵥ k) by
      rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hGdet), Matrix.one_mulVec],
      avoidanceQuadric_comm_mulVec M G hGM]
    exact mul_ne_zero hGdet (hav₀ _ (Finset.mem_image.mpr ⟨k, hk, rfl⟩))

/-! ### Part 6: Properness of spectral-kernel incidence (§2.3) -/

private theorem finrank_span_pair_eq_two {E : Type*} [AddCommGroup E] [Module ℝ E]
    {x y : E} (hli : LinearIndependent ℝ (![x, y] : Fin 2 → E)) :
    Module.finrank ℝ (Submodule.span ℝ ({x, y} : Set E)) = 2 := by
  have hset : ({x, y} : Set E) = Set.range (![x, y] : Fin 2 → E) := by ext z; simp; tauto
  rw [hset, finrank_span_eq_card hli]; rfl

private theorem exists_ne_zero_of_finrank_pos' {E : Type*} [AddCommMonoid E] [Module ℝ E]
    (h : 0 < Module.finrank ℝ E) : ∃ x : E, x ≠ 0 := by
  have : Nontrivial E := Module.nontrivial_of_finrank_pos h
  exact exists_ne 0

/-- **R63 §2.3 (M₂(ℝ) signature-(2,2), part 1):** Every 3D subspace of `M₂(ℝ)` contains
matrices with both positive and negative determinant. -/
public theorem finrank_three_mat2_exists_pos_neg_det
    (W : Submodule ℝ (Matrix (Fin 2) (Fin 2) ℝ)) (hW : Module.finrank ℝ W = 3) :
    (∃ A ∈ W, 0 < A.det) ∧ (∃ B ∈ W, B.det < 0) := by
  have haux (e1 e2 : Matrix (Fin 2) (Fin 2) ℝ)
      (hli : LinearIndependent ℝ (![e1, e2] : Fin 2 → _)) :
      ∃ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) ∧ x • e1 + y • e2 ∈ W := by
    let V : Submodule ℝ (Matrix (Fin 2) (Fin 2) ℝ) := Submodule.span ℝ ({e1, e2} : Set _)
    have hV : Module.finrank ℝ V = 2 := finrank_span_pair_eq_two hli
    have hinf := Submodule.finrank_sup_add_finrank_inf_eq W V
    have hsup : Module.finrank ℝ (W ⊔ V : Submodule ℝ _) ≤ 4 := by
      have : Module.finrank ℝ (Matrix (Fin 2) (Fin 2) ℝ) = 4 := by simp [Module.finrank_matrix]
      rw [← this]; exact Submodule.finrank_le _
    obtain ⟨⟨M, hMW, hMV⟩, hMne⟩ := exists_ne_zero_of_finrank_pos' (by omega : 0 < Module.finrank ℝ (W ⊓ V : Submodule ℝ _))
    dsimp only [V] at hMV; rw [SetLike.mem_coe, Submodule.mem_span_pair] at hMV
    obtain ⟨x, y, rfl⟩ := hMV
    refine ⟨x, y, ?_, hMW⟩
    by_contra! h0; exact hMne (Subtype.ext (by simp [h0]))
  constructor
  · obtain ⟨x, y, hxy, hmem⟩ := haux !![1, 0; 0, 1] !![0, -1; 1, 0] (by
      rw [Fintype.linearIndependent_iff]; intro c hc i
      have h00 := congrFun (congrFun hc 0) 0; have h10 := congrFun (congrFun hc 1) 0
      simp [Fin.sum_univ_two] at h00 h10; fin_cases i <;> assumption)
    have hdet : (x • (!![1, 0; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) + y • !![0, -1; 1, 0]).det =
        x ^ 2 + y ^ 2 := by simp [Matrix.det_fin_two]; ring
    refine ⟨x • !![1, 0; 0, 1] + y • !![0, -1; 1, 0], hmem, ?_⟩
    rw [hdet]
    rcases hxy with hx | hy
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hx) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero hy)
  · obtain ⟨x, y, hxy, hmem⟩ := haux !![1, 0; 0, -1] !![0, 1; 1, 0] (by
      rw [Fintype.linearIndependent_iff]; intro c hc i
      have h00 := congrFun (congrFun hc 0) 0; have h10 := congrFun (congrFun hc 1) 0
      simp [Fin.sum_univ_two] at h00 h10; fin_cases i <;> assumption)
    have hdet : (x • (!![1, 0; 0, -1] : Matrix (Fin 2) (Fin 2) ℝ) + y • !![0, 1; 1, 0]).det =
        -(x ^ 2 + y ^ 2) := by simp [Matrix.det_fin_two]; ring
    refine ⟨x • !![1, 0; 0, -1] + y • !![0, 1; 1, 0], hmem, ?_⟩
    rw [hdet]
    rcases hxy with hx | hy
    · linarith [sq_pos_of_ne_zero hx, sq_nonneg y]
    · linarith [sq_pos_of_ne_zero hy, sq_nonneg x]

/-- **R63 §2.3 (M₂(ℝ) signature-(2,2), part 2):** Every 3D subspace of `M₂(ℝ)` contains
an infinite family of pairwise non-proportional nonzero singular matrices. -/
public theorem finrank_three_mat2_infinite_projective_singular
    (W : Submodule ℝ (Matrix (Fin 2) (Fin 2) ℝ)) (hW : Module.finrank ℝ W = 3) :
    ∃ f : ℕ → Matrix (Fin 2) (Fin 2) ℝ,
      (∀ n, f n ∈ W) ∧ (∀ n, f n ≠ 0) ∧ (∀ n, (f n).det = 0) ∧
      (∀ m n (c : ℝ), f m = c • f n → m = n) := by
  obtain ⟨⟨A, hAW, hAdet⟩, ⟨B, hBW, hBdet⟩⟩ := finrank_three_mat2_exists_pos_neg_det W hW
  have hAB_li : LinearIndependent ℝ (![A, B] : Fin 2 → Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [Fintype.linearIndependent_iff]; intro c hc i
    have hcomb : c 0 • A + c 1 • B = 0 := by simpa [Fin.sum_univ_two] using hc
    have hc1 : c 1 = 0 := by
      by_contra h1
      have hBeq : B = (-(c 0 / c 1)) • A := by
        have h' := congrArg (fun X => (c 1)⁻¹ • X) hcomb
        simp only [smul_add, smul_smul, inv_mul_cancel₀ h1, one_smul, smul_zero] at h'
        rw [eq_neg_of_add_eq_zero_right h', ← neg_smul]; congr 1; ring
      rw [hBeq, Matrix.det_smul, Fintype.card_fin] at hBdet
      nlinarith [sq_nonneg (-(c 0 / c 1)), hAdet]
    have hc0 : c 0 = 0 := by
      rw [hc1, zero_smul, add_zero] at hcomb
      exact (smul_eq_zero.mp hcomb).resolve_right (fun hA0 => by rw [hA0, Matrix.det_zero] at hAdet; linarith)
    fin_cases i <;> assumption
  let S2 : Submodule ℝ (Matrix (Fin 2) (Fin 2) ℝ) := Submodule.span ℝ ({A, B} : Set _)
  have hS2_dim : Module.finrank ℝ S2 = 2 := finrank_span_pair_eq_two hAB_li
  obtain ⟨C, hCW, hC_not⟩ : ∃ C ∈ W, C ∉ S2 := by
    by_contra! hall; have := Submodule.finrank_mono (hall : W ≤ S2); omega
  have hABC_li : LinearIndependent ℝ (![A, B, C] : Fin 3 → Matrix (Fin 2) (Fin 2) ℝ) := by
    rw [Fintype.linearIndependent_iff]; intro c hc i
    have hcomb : c 0 • A + c 1 • B + c 2 • C = 0 := by simpa [Fin.sum_univ_three, add_assoc] using hc
    have hc2 : c 2 = 0 := by
      by_contra h2; apply hC_not
      have hCeq : C = (-(c 0 / c 2)) • A + (-(c 1 / c 2)) • B := by
        have h' := congrArg (fun X => (c 2)⁻¹ • X) (eq_neg_of_add_eq_zero_right hcomb)
        simp only [smul_smul, inv_mul_cancel₀ h2, one_smul, smul_neg, smul_add] at h'
        rw [h']; ext r j; simp; ring
      rw [hCeq]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
        (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
    have h01 := (Fintype.linearIndependent_iff.mp hAB_li) ![c 0, c 1]
      (by simpa [Fin.sum_univ_two, hc2] using hcomb)
    fin_cases i; exact h01 0; exact h01 1; exact hc2
  let α := B 0 0 * C 1 1 + C 0 0 * B 1 1 - B 0 1 * C 1 0 - C 0 1 * B 1 0
  let β := C.det
  let δ := min 1 ((-B.det) / (2 * (|α| + |β| + 1)))
  have hδ_pos : 0 < δ := lt_min zero_lt_one (div_pos (by linarith) (by positivity))
  let s : ℕ → ℝ := fun n => δ / ((n : ℝ) + 1)
  have hBs_neg (n : ℕ) : (B + s n • C).det < 0 := by
    have hsn0 : 0 < s n := div_pos hδ_pos (by positivity)
    have hsnδ : s n ≤ δ := div_le_self hδ_pos.le (by linarith [Nat.cast_nonneg (α := ℝ) n])
    have hs1 : s n ≤ 1 := le_trans hsnδ (min_le_left _ _)
    have hmul : s n * (2 * (|α| + |β| + 1)) ≤ -B.det :=
      (le_div_iff₀ (by positivity)).mp (le_trans hsnδ (min_le_right _ _))
    rw [show (B + s n • C).det = B.det + s n * α + s n ^ 2 * β by simp [α, β, Matrix.det_fin_two]; ring]
    have h1 : s n * α ≤ s n * |α| := mul_le_mul_of_nonneg_left (le_abs_self _) hsn0.le
    have h2 : s n ^ 2 * β ≤ s n * |β| :=
      (mul_le_mul_of_nonneg_left (le_abs_self _) (sq_nonneg _)).trans
        (mul_le_mul_of_nonneg_right (by nlinarith) (abs_nonneg _))
    linarith
  have hroot (n : ℕ) : ∃ t ∈ Set.Icc (0 : ℝ) 1, ((1 - t) • A + t • (B + s n • C)).det = 0 := by
    let g : ℝ → ℝ := fun t => ((1 - t) • A + t • (B + s n • C)).det
    have hg : Continuous g := Continuous.matrix_det (continuous_pi fun i => continuous_pi fun j => by simp; fun_prop)
    exact intermediate_value_Icc' zero_le_one hg.continuousOn
      ⟨(by simpa [g] using hBs_neg n : g 1 < 0).le, (by simpa [g] using hAdet : 0 < g 0).le⟩
  let t : ℕ → ℝ := fun n => Classical.choose (hroot n)
  have ht_det (n : ℕ) : ((1 - t n) • A + t n • (B + s n • C)).det = 0 :=
    (Classical.choose_spec (hroot n)).2
  have ht_pos (n : ℕ) : 0 < t n := lt_of_le_of_ne (Classical.choose_spec (hroot n)).1.1 fun h0 => by
    have hdet0 := ht_det n; rw [← h0] at hdet0; simp at hdet0; linarith
  let f : ℕ → Matrix (Fin 2) (Fin 2) ℝ := fun n => (1 - t n) • A + t n • (B + s n • C)
  have hf_exp (n : ℕ) : f n = (1 - t n) • A + t n • B + (t n * s n) • C := by
    dsimp only [f]; rw [smul_add, smul_smul, add_assoc]
  refine ⟨f, fun n => by rw [hf_exp]; exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ hAW)
      (Submodule.smul_mem _ _ hBW)) (Submodule.smul_mem _ _ hCW),
    fun n hf0 => by
      have ht0 : t n = 0 := (Fintype.linearIndependent_iff.mp hABC_li) ![1 - t n, t n, t n * s n]
        (by simpa [Fin.sum_univ_three, add_assoc, ← hf_exp n] using hf0) 1
      linarith [ht_pos n],
    ht_det, fun m n c hmn => ?_⟩
  have hdiff : ((1 - t m) - c * (1 - t n)) • A + (t m - c * t n) • B +
      (t m * s m - c * (t n * s n)) • C = 0 := by
    have := sub_eq_zero.mpr hmn; rw [hf_exp m, hf_exp n] at this; rw [← this]; ext i j; simp; ring
  have hcoeff := (Fintype.linearIndependent_iff.mp hABC_li)
    ![(1 - t m) - c * (1 - t n), t m - c * t n, t m * s m - c * (t n * s n)]
    (by simpa [Fin.sum_univ_three, add_assoc] using hdiff)
  have hB_eq : t m - c * t n = 0 := hcoeff 1
  have hC_eq : t m * s m - c * (t n * s n) = 0 := hcoeff 2
  have hs_eq : s m = s n := sub_eq_zero.mp ((mul_eq_zero.mp (by
    linear_combination hC_eq - s n * hB_eq : t m * (s m - s n) = 0)).resolve_left (ht_pos m).ne')
  have hcast : (m : ℝ) + 1 = (n : ℝ) + 1 := inv_injective (by
    have h1 := congrArg (fun x => δ⁻¹ * x) hs_eq
    simpa [s, div_eq_mul_inv, ← mul_assoc, inv_mul_cancel₀ hδ_pos.ne'] using h1)
  exact Nat.cast_injective (by linarith : (m : ℝ) = (n : ℝ))

private theorem not_infinite_projective_singular_of_finset (H : Submodule ℝ Mat)
    (hfin : ∃ S : Finset Mat, ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 → ∃ Q₀ ∈ S, ∃ c : ℝ, Q = c • Q₀)
    (f : ℕ → Mat) (hfH : ∀ n, f n ∈ H) (hfne : ∀ n, f n ≠ 0) (hfdet : ∀ n, (f n).det = 0)
    (hnonprop : ∀ m n (c : ℝ), f m = c • f n → m = n) : False := by
  obtain ⟨S, hS⟩ := hfin
  have hmap (n : ℕ) := hS (f n) (hfH n) (hfne n) (hfdet n)
  let g : ℕ → S := fun n => ⟨Classical.choose (hmap n), (Classical.choose_spec (hmap n)).1⟩
  obtain ⟨m, n, hmn, hge⟩ := Finite.exists_ne_map_eq_of_infinite g
  have hQeq : Classical.choose (hmap m) = Classical.choose (hmap n) := congrArg Subtype.val hge
  obtain ⟨cm, hcm⟩ := (Classical.choose_spec (hmap m)).2
  obtain ⟨cn, hcn⟩ := (Classical.choose_spec (hmap n)).2
  have hcn_ne : cn ≠ 0 := fun h0 => hfne n (by rw [hcn, h0, zero_smul])
  exact hmn (hnonprop m n (cm / cn) (by
    rw [hcm, hcn, hQeq, smul_smul, div_mul_cancel₀ _ hcn_ne]))

private theorem exists_two_linIndep_mem {V : Type*} [AddCommGroup V] [Module ℝ V] [Module.Finite ℝ V]
    (S : Submodule ℝ V) (h : 2 ≤ Module.finrank ℝ S) :
    ∃ v1 v2 : V, v1 ∈ S ∧ v2 ∈ S ∧ LinearIndependent ℝ (![v1, v2] : Fin 2 → V) := by
  let b := Module.finBasis ℝ S
  refine ⟨(b ⟨0, by omega⟩ : V), (b ⟨1, by omega⟩ : V), (b ⟨0, by omega⟩).2, (b ⟨1, by omega⟩).2, ?_⟩
  rw [Fintype.linearIndependent_iff]; intro c hc i
  have hsum : c 0 • b ⟨0, by omega⟩ + c 1 • b ⟨1, by omega⟩ = 0 := by
    apply Subtype.ext; simpa [Fin.sum_univ_two] using hc
  exact (Fintype.linearIndependent_iff.mp
    (b.linearIndependent.comp (fun j : Fin 2 => (⟨j.val, by omega⟩ : Fin (Module.finrank ℝ S)))
      (fun j1 j2 hj => by ext; simpa using congrArg Fin.val hj))) c (by simpa [Fin.sum_univ_two] using hsum) i

private theorem exists_not_mem_span_singleton_of_finite_singular
    (H : Submodule ℝ Mat) (hdim : Module.finrank ℝ H = 3)
    (hfin : ∃ S : Finset Mat, ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 → ∃ Q₀ ∈ S, ∃ c : ℝ, Q = c • Q₀)
    (k : Vec) (hk : k ≠ 0) :
    ∃ X ∈ H, X *ᵥ k ∉ Submodule.span ℝ ({k} : Set Vec) := by
  by_contra! hline
  obtain ⟨i₀, hi₀⟩ : ∃ i₀ : Fin 4, k i₀ ≠ 0 := by
    by_contra! h0; exact hk (funext h0)
  let φ : Mat →ₗ[ℝ] ℝ :=
    { toFun := fun Q => (Q *ᵥ k) i₀
      map_add' := fun Q1 Q2 => by simp [Matrix.add_mulVec]
      map_smul' := fun c Q => by simp [Matrix.smul_mulVec] }
  have hφ_range : Module.finrank ℝ (LinearMap.range φ) ≤ 1 := by
    have hR : Module.finrank ℝ ℝ = 1 := Module.finrank_self ℝ
    rw [← hR]; exact Submodule.finrank_le _
  have hMat_dim : Module.finrank ℝ Mat = 16 := by simp [Mat, Module.finrank_matrix]
  have hker_ge15 : 15 ≤ Module.finrank ℝ (LinearMap.ker φ) := by
    have := LinearMap.finrank_range_add_finrank_ker φ; omega
  have hinf := Submodule.finrank_sup_add_finrank_inf_eq H (LinearMap.ker φ)
  have hsup : Module.finrank ℝ (H ⊔ LinearMap.ker φ : Submodule ℝ Mat) ≤ 16 := by
    rw [← hMat_dim]; exact Submodule.finrank_le _
  obtain ⟨Q1, Q2, ⟨hQ1H, hQ1φ⟩, ⟨hQ2H, hQ2φ⟩, hQ12_li⟩ :=
    exists_two_linIndep_mem (H ⊓ LinearMap.ker φ) (by omega)
  have hker_vec (Q : Mat) (hQH : Q ∈ H) (hQφ : Q ∈ LinearMap.ker φ) : Q *ᵥ k = 0 := by
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp (hline Q hQH)
    have hci : c * k i₀ = 0 := by
      have h0 : (Q *ᵥ k) i₀ = 0 := hQφ
      rw [← hc] at h0; simpa using h0
    have hc0 : c = 0 := (mul_eq_zero.mp hci).resolve_right hi₀
    rw [← hc, hc0, zero_smul]
  have hQ1k : Q1 *ᵥ k = 0 := hker_vec Q1 hQ1H hQ1φ
  have hQ2k : Q2 *ᵥ k = 0 := hker_vec Q2 hQ2H hQ2φ
  apply not_infinite_projective_singular_of_finset H hfin (fun n => Q1 + (n : ℝ) • Q2)
    (fun n => Submodule.add_mem _ hQ1H (Submodule.smul_mem _ _ hQ2H))
    (fun n hf0 => one_ne_zero ((Fintype.linearIndependent_iff.mp hQ12_li) ![1, (n : ℝ)]
      (by simpa [Fin.sum_univ_two] using hf0) 0))
    (fun n => Matrix.exists_mulVec_eq_zero_iff.mp
      ⟨k, hk, by simp [Matrix.add_mulVec, Matrix.smul_mulVec, hQ1k, hQ2k]⟩)
  intro m n c hmn
  have hdiff : (1 - c) • Q1 + ((m : ℝ) - c * (n : ℝ)) • Q2 = 0 := by
    have := sub_eq_zero.mpr hmn; rw [← this]; ext i j; simp; ring
  have h0 := (Fintype.linearIndependent_iff.mp hQ12_li) ![1 - c, (m : ℝ) - c * (n : ℝ)]
    (by simpa [Fin.sum_univ_two] using hdiff)
  have hc0' : 1 - c = 0 := h0 0
  have hc1 : c = 1 := by linarith
  have hmn' : (m : ℝ) - c * (n : ℝ) = 0 := h0 1
  exact Nat.cast_injective (by rw [hc1, one_mul] at hmn'; linarith : (m : ℝ) = (n : ℝ))

private theorem invariant_plane_contradicts_finite_rank3
    (H : Submodule ℝ Mat) (hdim : Module.finrank ℝ H = 3)
    (hfin : ∃ S : Finset Mat, ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 → ∃ Q₀ ∈ S, ∃ c : ℝ, Q = c • Q₀)
    (hrk3 : ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 → Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin Q)) ≤ 1)
    (U : Submodule ℝ Vec) (hU_dim : Module.finrank ℝ U = 2)
    (k : Vec) (hk : k ≠ 0) (hkU : k ∈ U)
    (hH_inv : ∀ Q ∈ H, ∀ u ∈ U, Q *ᵥ u ∈ U) : False := by
  let bU : Module.Basis (Fin 2) ℝ U := Module.finBasisOfFinrankEq ℝ U hU_dim
  let res : H →ₗ[ℝ] Matrix (Fin 2) (Fin 2) ℝ :=
    { toFun := fun Q => LinearMap.toMatrix bU bU ((Matrix.mulVecLin (Q : Mat)).restrict (hH_inv Q Q.2))
      map_add' := fun Q1 Q2 => by
        rw [← map_add]; congr 1
        refine LinearMap.ext fun ⟨u, hu⟩ => Subtype.ext ?_
        change ((Q1 : Mat) + (Q2 : Mat)) *ᵥ u = (Q1 : Mat) *ᵥ u + (Q2 : Mat) *ᵥ u
        exact Matrix.add_mulVec _ _ _
      map_smul' := fun c Q => by
        rw [← map_smul]; congr 1
        refine LinearMap.ext fun ⟨u, hu⟩ => Subtype.ext ?_
        change (c • (Q : Mat)) *ᵥ u = c • ((Q : Mat) *ᵥ u)
        exact Matrix.smul_mulVec _ _ _ }
  have hres_inj : Function.Injective res := by
    rw [injective_iff_map_eq_zero]; intro Q hQ0
    have hlin0 : (Matrix.mulVecLin (Q : Mat)).restrict (hH_inv Q Q.2) = 0 :=
      (LinearMap.toMatrix bU bU).injective (by simpa [res] using hQ0)
    have hU_le : U ≤ LinearMap.ker (Matrix.mulVecLin (Q : Mat)) := fun u hu => by
      have h1 : (((Matrix.mulVecLin (Q : Mat)).restrict (hH_inv Q Q.2)) ⟨u, hu⟩ : Vec) = 0 := by
        rw [hlin0]; rfl
      exact h1
    by_contra hQne
    have hQdet : (Q : Mat).det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp ⟨k, hk, hU_le hkU⟩
    have h1 : Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin (Q : Mat))) ≤ 1 :=
      hrk3 Q Q.2 (fun h => hQne (Subtype.ext h)) hQdet
    have h2 : Module.finrank ℝ U ≤ Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin (Q : Mat))) :=
      Submodule.finrank_mono hU_le
    omega
  obtain ⟨f2, hf2W, hf2ne, hf2det, hf2np⟩ := finrank_three_mat2_infinite_projective_singular
    (LinearMap.range res) (by rw [LinearMap.finrank_range_of_inj hres_inj, hdim])
  let gH : ℕ → H := fun n => Classical.choose (hf2W n)
  have hgH_spec (n : ℕ) : res (gH n) = f2 n := Classical.choose_spec (hf2W n)
  apply not_infinite_projective_singular_of_finset H hfin (fun n => (gH n : Mat))
    (fun n => (gH n).2)
    (fun n h0 => hf2ne n (by rw [← hgH_spec n, show gH n = 0 from Subtype.ext h0, map_zero]))
    (fun n => by
      obtain ⟨v2, hv2_ne, hv2_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (hf2det n)
      let u : U := bU.equivFun.symm v2
      have hu_ne : (u : Vec) ≠ 0 := fun hu0 => hv2_ne (by
        have h1 : bU.equivFun u = 0 := by rw [show u = 0 from Subtype.ext hu0, map_zero]
        rwa [bU.equivFun.apply_symm_apply] at h1)
      refine Matrix.exists_mulVec_eq_zero_iff.mp ⟨(u : Vec), hu_ne, ?_⟩
      have hto := LinearMap.toMatrix_mulVec_repr bU bU
        ((Matrix.mulVecLin (gH n : Mat)).restrict (hH_inv (gH n) (gH n).2)) u
      have hrepr : ⇑(bU.repr u) = v2 := bU.equivFun.apply_symm_apply v2
      rw [hrepr] at hto
      change res (gH n) *ᵥ v2 = ⇑(bU.repr (((Matrix.mulVecLin (gH n : Mat)).restrict _) u)) at hto
      rw [hgH_spec n, hv2_ker] at hto
      have hrepr0 : bU.repr (((Matrix.mulVecLin (gH n : Mat)).restrict (hH_inv (gH n) (gH n).2)) u) = 0 := by
        ext i; exact congrFun hto.symm i
      have hu0 : ((Matrix.mulVecLin (gH n : Mat)).restrict (hH_inv (gH n) (gH n).2)) u = 0 :=
        bU.repr.injective (hrepr0.trans (map_zero bU.repr).symm)
      exact congrArg Subtype.val hu0)
  intro m n c hmn
  exact hf2np m n c (by rw [← hgH_spec m, ← hgH_spec n, ← map_smul]; congr 1; exact Subtype.ext hmn)

/-- **R63 §2.3 (properness of spectral-kernel incidence):** In a 3D real matrix space
`H ∋ 1` with finitely many rank-3 projective singular points, every nonzero kernel `k`
of a singular `P ∈ H` has some `M ∈ H` with `k, M *ᵥ k, M^2 *ᵥ k` linearly independent. -/
public theorem finite_rank3_generic_spectral_kernel_avoidance
    (H : Submodule ℝ Mat) (hI : (1 : Mat) ∈ H) (hdim : Module.finrank ℝ H = 3)
    (hfin : ∃ S : Finset Mat, ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 → ∃ Q₀ ∈ S, ∃ c : ℝ, Q = c • Q₀)
    (hrk3 : ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 → Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin Q)) ≤ 1)
    (P : Mat) (hP : P ∈ H) (hPne : P ≠ 0) (k : Vec) (hk : k ≠ 0) (hPk : P *ᵥ k = 0) :
    ∃ M ∈ H, LinearIndependent ℝ (![k, M *ᵥ k, (M ^ 2) *ᵥ k] : Fin 3 → Vec) := by
  by_contra! hall
  obtain ⟨X, hXH, hXk_not⟩ := exists_not_mem_span_singleton_of_finite_singular H hdim hfin k hk
  have hkXk_li : LinearIndependent ℝ (![k, X *ᵥ k] : Fin 2 → Vec) := by
    rw [Fintype.linearIndependent_iff]; intro c hc i
    have hcomb : c 0 • k + c 1 • (X *ᵥ k) = 0 := by simpa [Fin.sum_univ_two] using hc
    have hc1 : c 1 = 0 := by
      by_contra h1; apply hXk_not
      have hXeq : X *ᵥ k = (-(c 0 / c 1)) • k := by
        have h' := congrArg (fun x => (c 1)⁻¹ • x) hcomb
        simp only [smul_add, smul_smul, inv_mul_cancel₀ h1, one_smul, smul_zero] at h'
        rw [eq_neg_of_add_eq_zero_right h', ← neg_smul]; congr 1; ring
      rw [hXeq]; exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
    have hc0 : c 0 = 0 := by
      rw [hc1, zero_smul, add_zero] at hcomb; exact (smul_eq_zero.mp hcomb).resolve_right hk
    fin_cases i <;> assumption
  let U : Submodule ℝ Vec := Submodule.span ℝ ({k, X *ᵥ k} : Set Vec)
  have hU_dim : Module.finrank ℝ U = 2 := finrank_span_pair_eq_two hkXk_li
  have hMt_mem (t : ℝ) : (X ^ 2) *ᵥ k + t • (P *ᵥ (X *ᵥ k)) ∈ U := by
    let Mt : Mat := X + t • P
    have hMt_k : Mt *ᵥ k = X *ᵥ k := by simp [Mt, Matrix.add_mulVec, Matrix.smul_mulVec, hPk]
    have hMt2_k : (Mt ^ 2) *ᵥ k = (X ^ 2) *ᵥ k + t • (P *ᵥ (X *ᵥ k)) := by
      rw [sq, ← Matrix.mulVec_mulVec, hMt_k]
      dsimp only [Mt]
      rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.mulVec_mulVec, ← sq]
    have hdep := hall Mt (Submodule.add_mem _ hXH (Submodule.smul_mem _ _ hP))
    rw [Fintype.linearIndependent_iff] at hdep; push Not at hdep
    obtain ⟨c, hc, i, hci⟩ := hdep
    have hcomb : c 0 • k + c 1 • (X *ᵥ k) + c 2 • ((X ^ 2) *ᵥ k + t • (P *ᵥ (X *ᵥ k))) = 0 := by
      simpa [Fin.sum_univ_three, add_assoc, hMt_k, hMt2_k] using hc
    have hc2 : c 2 ≠ 0 := fun h2 => by
      have h01 := (Fintype.linearIndependent_iff.mp hkXk_li) ![c 0, c 1]
        (by simpa [Fin.sum_univ_two, h2] using hcomb)
      fin_cases i; exact hci (h01 0); exact hci (h01 1); exact hci h2
    have heq : (X ^ 2) *ᵥ k + t • (P *ᵥ (X *ᵥ k)) = (-(c 0 / c 2)) • k + (-(c 1 / c 2)) • (X *ᵥ k) := by
      have h2 := congrArg (fun x => (c 2)⁻¹ • x) (eq_neg_of_add_eq_zero_right hcomb)
      rw [smul_smul, inv_mul_cancel₀ hc2, one_smul] at h2
      rw [h2]; ext j; simp; ring
    rw [heq]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
      (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
  have hX2k : (X ^ 2) *ᵥ k ∈ U := by simpa using hMt_mem 0
  have hPXk : P *ᵥ (X *ᵥ k) ∈ U := by simpa using Submodule.sub_mem U (hMt_mem 1) hX2k
  have hIXP_li : LinearIndependent ℝ (![(1 : Mat), X, P] : Fin 3 → Mat) := by
    rw [Fintype.linearIndependent_iff]; intro c hc i
    have hcomb : c 0 • (1 : Mat) + c 1 • X + c 2 • P = 0 := by simpa [Fin.sum_univ_three, add_assoc] using hc
    have h01 := (Fintype.linearIndependent_iff.mp hkXk_li) ![c 0, c 1] (by
      have := congrArg (fun M : Mat => M *ᵥ k) hcomb
      simpa [Fin.sum_univ_two, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, hPk] using this)
    have hc0 : c 0 = 0 := h01 0
    have hc1 : c 1 = 0 := h01 1
    have hc2 : c 2 = 0 := by
      rw [hc0, hc1, zero_smul, zero_smul, zero_add, zero_add] at hcomb
      exact (smul_eq_zero.mp hcomb).resolve_right hPne
    fin_cases i <;> assumption
  have hH_eq_span : H = Submodule.span ℝ (Set.range (![(1 : Mat), X, P] : Fin 3 → Mat)) :=
    (Submodule.eq_of_le_of_finrank_eq
      (Submodule.span_le.mpr (by rintro _ ⟨i, rfl⟩; fin_cases i <;> assumption))
      (by rw [finrank_span_eq_card hIXP_li, hdim]; rfl)).symm
  have hH_inv (Q : Mat) (hQH : Q ∈ H) : ∀ u ∈ U, Q *ᵥ u ∈ U := by
    rw [hH_eq_span] at hQH
    refine Submodule.span_induction ?_ (fun u _ => by simp)
      (fun Q1 Q2 _ _ h1 h2 u hu => by rw [Matrix.add_mulVec]; exact Submodule.add_mem _ (h1 u hu) (h2 u hu))
      (fun c Q1 _ h1 u hu => by rw [Matrix.smul_mulVec]; exact Submodule.smul_mem _ _ (h1 u hu)) hQH
    rintro _ ⟨i, rfl⟩ u hu
    rw [Submodule.mem_span_pair] at hu; obtain ⟨a, b, rfl⟩ := hu
    fin_cases i
    · change (1 : Mat) *ᵥ (a • k + b • (X *ᵥ k)) ∈ U
      simpa using Submodule.add_mem U (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
        (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
    · change X *ᵥ (a • k + b • (X *ᵥ k)) ∈ U
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_mulVec, ← sq]
      exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
        (Submodule.smul_mem _ _ hX2k)
    · change P *ᵥ (a • k + b • (X *ᵥ k)) ∈ U
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, hPk, smul_zero, zero_add]
      exact Submodule.smul_mem _ _ hPXk
  exact invariant_plane_contradicts_finite_rank3 H hdim hfin hrk3 U hU_dim k hk
    (Submodule.subset_span (by simp)) hH_inv

end Maxrank444.Real.Div443
