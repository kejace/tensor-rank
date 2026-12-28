module

public import Maxrank444.Real.RealInvariantPlaneFinal
public import Maxrank444.Real.MaxRankReal443Theorem
import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Funext

/-!
Explicit real Walsh–Hamilton generators and their extensions.
Coordinates are ordered `1,i,j,k`; matrix indices start at zero.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- Hamilton left multiplication. -/
def quatLeft (a b c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![a, -b, -c, -d; b, a, -d, c; c, d, a, -b; d, -c, b, a]

abbrev qL (q : Fin 4 → ℝ) := quatLeft (q 0) (q 1) (q 2) (q 3)

/-- Quaternion conjugation in Hamilton coordinates. -/
def quatConj (q : Fin 4 → ℝ) : Fin 4 → ℝ := ![q 0, -q 1, -q 2, -q 3]

/-- The squared Euclidean norm. -/
def quatNorm (q : Fin 4 → ℝ) : ℝ := q 0 ^ 2 + q 1 ^ 2 + q 2 ^ 2 + q 3 ^ 2

private def walsh : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1, 1, 1, 1; 1, -1, 1, -1; 1, 1, -1, -1; 1, -1, -1, 1]

private def genU : Fin 8 → Fin 4 → ℝ :=
  ![fun i => (if i = 0 then -1 else 1) * walsh i 0 / 4,
    fun i => (if i = 0 then -1 else 1) * walsh i 1 / 4,
    fun i => (if i = 0 then -1 else 1) * walsh i 2 / 4,
    fun i => (if i = 0 then -1 else 1) * walsh i 3 / 4,
    e 0, e 1, e 2, e 3]

private def genV : Fin 8 → Fin 4 → ℝ :=
  ![fun j => walsh j 0, fun j => walsh j 1, fun j => walsh j 2,
    fun j => walsh j 3, e 0, e 2, e 3, e 1]

private def genC (q r : Fin 4 → ℝ) : Fin 8 → ℝ :=
  ![q 0 + q 1 + q 2 + q 3, q 0 - q 1 + q 2 - q 3,
    q 0 + q 1 - q 2 - q 3, q 0 - q 1 - q 2 + q 3,
    2 * q 0 + r 0, -2 * q 3 + r 1, -2 * q 1 + r 2, -2 * q 2 + r 3]

/-- Entrywise form of the eight-generator identity, allowing all four corrections. -/
private theorem walsh_hamilton (q r : Fin 4 → ℝ) (i j : Fin 4) :
    (qL q + r 0 • vecMulVec (e 0) (e 0) + r 1 • vecMulVec (e 1) (e 2) +
      r 2 • vecMulVec (e 2) (e 3) + r 3 • vecMulVec (e 3) (e 1)) i j =
      ∑ l, genU l i * genV l j * genC q r l := by
  fin_cases i <;> fin_cases j <;>
    norm_num [qL, quatLeft, genU, genV, genC, walsh, e, vecMulVec,
      Fin.sum_univ_succ, Matrix.smul_apply, smul_eq_mul, vecHead, vecTail] <;> ring

/-- Arbitrary slices in the extended Hamilton generator space cost eight terms. -/
private theorem extended_hamilton_rank (q r : Fin 4 → Fin 4 → ℝ) :
    HasRankLe (fun k => qL (q k) + r k 0 • vecMulVec (e 0) (e 0) +
      r k 1 • vecMulVec (e 1) (e 2) + r k 2 • vecMulVec (e 2) (e 3) +
      r k 3 • vecMulVec (e 3) (e 1)) 8 := by
  exact ⟨genU, genV, fun l k => genC (q k) (r k) l, fun k => walsh_hamilton (q k) (r k)⟩

/-- The rank-one direction is transported exactly. -/
public theorem quatLeft_transport_rankOne (u v : Fin 4 → ℝ) :
    qL u * vecMulVec (e 0) (e 0) * qL (quatConj v) = vecMulVec u v := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [qL, quatLeft, quatConj, e, vecMulVec, Matrix.mul_apply, vecHead, vecTail]

/-- Hamilton matrices respect quaternion multiplication. -/
public theorem quatLeft_mul (u q : Fin 4 → ℝ) : qL u * qL q = qL (mul u q) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [qL, quatLeft, mul, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Transport preserves the entire Hamilton space. -/
public theorem quatLeft_transport (u q v : Fin 4 → ℝ) :
    qL u * qL q * qL (quatConj v) = qL (mul (mul u q) (quatConj v)) := by
  rw [quatLeft_mul, quatLeft_mul]

/-- Exact determinant of Hamilton left multiplication. -/
public theorem quatLeft_det (q : Fin 4 → ℝ) : (qL q).det = quatNorm q ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  norm_num [qL, quatLeft, quatNorm, Fin.sum_univ_four, Matrix.det_fin_three,
    Matrix.submatrix, Fin.succAbove]
  ring

private theorem quatNorm_ne_zero (q : Fin 4 → ℝ) (hq : q ≠ 0) : quatNorm q ≠ 0 := by
  intro hz
  apply hq
  dsimp [quatNorm] at hz
  have h0 : q 0 = 0 := by nlinarith [sq_nonneg (q 1), sq_nonneg (q 2), sq_nonneg (q 3)]
  have h1 : q 1 = 0 := by nlinarith [sq_nonneg (q 0), sq_nonneg (q 2), sq_nonneg (q 3)]
  have h2 : q 2 = 0 := by nlinarith [sq_nonneg (q 0), sq_nonneg (q 1), sq_nonneg (q 3)]
  have h3 : q 3 = 0 := by nlinarith [sq_nonneg (q 0), sq_nonneg (q 1), sq_nonneg (q 2)]
  ext i
  fin_cases i <;> simp_all

public theorem quatLeft_det_ne_zero (q : Fin 4 → ℝ) (hq : q ≠ 0) : (qL q).det ≠ 0 := by
  rw [quatLeft_det]
  exact pow_ne_zero _ (quatNorm_ne_zero q hq)

private theorem qL_smul (a : ℝ) (q : Fin 4 → ℝ) : qL (a • q) = a • qL q := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [qL, quatLeft]

private theorem transport_inverse (u v q : Fin 4 → ℝ) :
    qL u * qL (mul (quatConj u) (mul q v)) * qL (quatConj v) =
      (quatNorm u * quatNorm v) • qL q := by
  rw [quatLeft_transport]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [qL, quatLeft, mul, quatConj, quatNorm, Matrix.smul_apply, smul_eq_mul] <;> ring

/-- Corollary 4.2: any simple-tensor perturbation of quaternion multiplication. -/
public theorem quaternion_plus_rankOne_hasRankLe_eight
    (ℓ u v : Fin 4 → ℝ) :
    HasRankLe (fun k => qL (e k) + ℓ k • vecMulVec u v) 8 := by
  classical
  by_cases hu : u = 0
  · simpa [hu] using extended_hamilton_rank e (fun _ => 0)
  by_cases hv : v = 0
  · simpa [hv] using extended_hamilton_rank e (fun _ => 0)
  let n := quatNorm u * quatNorm v
  have hn : n ≠ 0 := mul_ne_zero (quatNorm_ne_zero u hu) (quatNorm_ne_zero v hv)
  let q := fun k => n⁻¹ • mul (quatConj u) (mul (e k) v)
  have h := extended_hamilton_rank q (fun k => ![ℓ k, 0, 0, 0])
  have hh := hasRankLe_mul_right (qL (quatConj v)) (hasRankLe_mul_left (qL u) h)
  convert hh using 1
  funext k
  simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
    quatLeft_transport_rankOne]
  simp
  change qL (e k) =
    qL u * qL (n⁻¹ • mul (quatConj u) (mul (e k) v)) * qL (quatConj v)
  rw [qL_smul, Matrix.mul_smul, Matrix.smul_mul, transport_inverse,
    smul_smul, show quatNorm u * quatNorm v = n from rfl, inv_mul_cancel₀ hn, one_smul]

/-- The family in Theorem 5.1, with slice zero equal to `S`. -/
def dimOneS2Tensor (c v w : ℝ) (α β : Fin 3 → ℝ) : Tensor3 ℝ 4 4 4 :=
  Fin.cases (vecMulVec (e 0) (e 0) + vecMulVec (e 1) (e 2))
    (fun k => qL ![e k.castSucc 0, e k.castSucc 1, e k.castSucc 2, c * e k.castSucc 0] +
      α k • vecMulVec (e 0) (e 0) + β k • vecMulVec (e 1) (e 2) +
      (e k.castSucc 1 + v * e k.castSucc 0) • vecMulVec (e 2) (e 3) +
      (e k.castSucc 2 + w * e k.castSucc 0) • vecMulVec (e 3) (e 1))

/-- Theorem 5.1, for every choice of the five parameters. -/
public theorem dimOne_T_S2_family_hasRankLe_eight
    (c v w : ℝ) (α β : Fin 3 → ℝ) : HasRankLe (dimOneS2Tensor c v w α β) 8 := by
  let q : Fin 4 → Fin 4 → ℝ := Fin.cases 0
    (fun k => ![e k.castSucc 0, e k.castSucc 1, e k.castSucc 2, c * e k.castSucc 0])
  let r : Fin 4 → Fin 4 → ℝ := Fin.cases ![1, 1, 0, 0]
    (fun k => ![α k, β k, e k.castSucc 1 + v * e k.castSucc 0,
      e k.castSucc 2 + w * e k.castSucc 0])
  convert extended_hamilton_rank q r using 1
  funext k
  cases k using Fin.cases <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [dimOneS2Tensor, q, r, qL, quatLeft, Fin.cases_succ, Matrix.smul_apply, smul_eq_mul]

/-- The cross-product block pencil, with slices ordered `t,x,y,z`. -/
def isotropicS3Tensor (ℓ : Fin 3 → ℝ) : Tensor3 ℝ 4 4 4 := fun k =>
  let t := e k 0
  let x := e k 1
  let y := e k 2
  let z := e k 3
  !![t, -z, y, x; z, t, -x, y; -y, x, t, z;
    x, y, z, ℓ 0 * x + ℓ 1 * y + ℓ 2 * z]

/-- Theorem 6.1, including the identically zero functional. -/
public theorem isotropic_crossProduct_S3_hasRankLe_eight (ℓ : Fin 3 → ℝ) :
    HasRankLe (isotropicS3Tensor ℓ) 8 := by
  let f : Fin 4 → ℝ := ![-1, -ℓ 0, -ℓ 1, -ℓ 2]
  let P : Matrix (Fin 4) (Fin 4) ℝ := !![0, 1, 0, 0; 0, 0, 1, 0;
    0, 0, 0, 1; -1, 0, 0, 0]
  let Q : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 0, 1; 1, 0, 0, 0;
    0, 1, 0, 0; 0, 0, 1, 0]
  convert hasRankLe_mul_right Q
    (hasRankLe_mul_left P (quaternion_plus_rankOne_hasRankLe_eight f (e 0) (e 0))) using 1
  ext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [isotropicS3Tensor, P, Q, f, qL, quatLeft, e, vecMulVec,
      Matrix.mul_apply, Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul, vecHead, vecTail]

private abbrev V4 := Fin 4 → ℝ
private abbrev M2 := Matrix (Fin 2) (Fin 2) ℝ

/-- The two rulings of the real singular two-by-two cone, at a nonzero pivot. -/
private theorem singular_pivot (F : V4 →ₗ[ℝ] M2) (s : V4)
    (hs : F s 0 0 ≠ 0) (hd : ∀ x, (F x).det = 0) :
    ∃ a : Fin 2 → ℝ, a ≠ 0 ∧ ∃ b : Fin 2 → ℝ, ∃ f : V4 → ℝ,
      ∀ x, F x *ᵥ a = f x • b := by
  let A := F s 0 0
  let B := F s 0 1
  let C := F s 1 0
  let D := F s 1 1
  have hr (x) : A * F x 1 1 + D * F x 0 0 - B * F x 1 0 - C * F x 0 1 = 0 := by
    have h := hd (x + s)
    simp only [map_add, Matrix.det_fin_two, Matrix.add_apply] at h
    have hx := hd x
    have hs' := hd s
    simp only [Matrix.det_fin_two] at hx hs'
    dsimp [A, B, C, D]
    linear_combination h - hx - hs'
  have hds : A * D - B * C = 0 := by simpa [Matrix.det_fin_two, A, B, C, D] using hd s
  have hp (x) : (A * F x 0 1 - B * F x 0 0) *
      (A * F x 1 0 - C * F x 0 0) = 0 := by
    have hx := hd x
    have hs' := hd s
    simp only [Matrix.det_fin_two] at hx hs'
    linear_combination -A^2 * hx + A * F x 0 0 * hr x - (F x 0 0)^2 * hds
  by_cases hb : ∀ x, A * F x 0 1 - B * F x 0 0 = 0
  · refine ⟨![-B, A], ?_, 0, fun _ => 0, fun x => ?_⟩
    · intro hz
      exact hs (by simpa [A] using congrFun hz 1)
    · ext i
      fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
      · linear_combination hb x
      · apply (mul_left_cancel₀ hs)
        change A * (-(F x 1 0 * B) + F x 1 1 * A) = A * 0
        linear_combination A * hr x - F x 0 0 * hds + C * hb x
  · obtain ⟨x, hx⟩ := not_forall.mp hb
    have hc : A * F x 1 0 - C * F x 0 0 = 0 := (mul_eq_zero.mp (hp x)).resolve_left hx
    have hall (y) : A * F y 1 0 - C * F y 0 0 = 0 := by
      have hxy := hp (x + y)
      simp only [map_add, Matrix.add_apply] at hxy
      have hz : (A * F x 0 1 - B * F x 0 0) *
          (A * F y 1 0 - C * F y 0 0) = 0 := by
        linear_combination hxy - hp y - (A * F y 0 1 - B * F y 0 0) * hc - hp x
      exact (mul_eq_zero.mp hz).resolve_left hx
    refine ⟨![1, 0], by simp, ![A, C], fun y => F y 0 0 / A, fun y => ?_⟩
    ext i
    fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    · field_simp [show A ≠ 0 from hs]
    · field_simp [show A ≠ 0 from hs]
      linear_combination hall y

private theorem singular_two (F : V4 →ₗ[ℝ] M2) (hd : ∀ x, (F x).det = 0) :
    ∃ a : Fin 2 → ℝ, a ≠ 0 ∧ ∃ b : Fin 2 → ℝ, ∃ f : V4 → ℝ,
      ∀ x, F x *ᵥ a = f x • b := by
  classical
  by_cases hz : ∀ x, F x = 0
  · exact ⟨![1, 0], by simp, 0, fun _ => 0, by simp [hz]⟩
  obtain ⟨s, hs⟩ := not_forall.mp hz
  obtain ⟨i, j, hij⟩ : ∃ i j, F s i j ≠ 0 := by
    by_contra! h
    exact hs (by ext i j; exact h i j)
  let p := Equiv.swap (0 : Fin 2) i
  let q := Equiv.swap (0 : Fin 2) j
  let G : V4 →ₗ[ℝ] M2 :=
    { toFun := fun x => (F x).submatrix p q
      map_add' := by intros; ext a b; simp [Matrix.submatrix_apply]
      map_smul' := by intros; ext a b; simp [Matrix.submatrix_apply] }
  have hg : ∀ x, (G x).det = 0 := by
    intro x
    change ((F x).submatrix p q).det = 0
    have he : (F x).submatrix p q = ((F x).submatrix p id).submatrix id q := rfl
    rw [he, Matrix.det_permute', Matrix.det_permute, hd x, mul_zero, mul_zero]
  obtain ⟨a, ha, b, f, hf⟩ := singular_pivot G s (by simpa [G, p, q] using hij) hg
  refine ⟨a ∘ q, ?_, b ∘ p, f, fun x => ?_⟩
  · intro he
    apply ha
    ext k
    have hh := congrFun he (q k)
    simpa [q, Function.comp_def] using hh
  · ext k
    have hh := congrFun (hf x) (p k)
    fin_cases i <;> fin_cases j <;> fin_cases k <;>
      simpa [G, p, q, Equiv.swap_apply_def, Matrix.mulVec, dotProduct,
        Fin.sum_univ_two, Function.comp_def, add_comm] using hh

private def topEmbed : (Fin 2 → ℝ) →ₗ[ℝ] V4 where
  toFun x := ![x 0, x 1, 0, 0]
  map_add' _ _ := by ext i; fin_cases i <;> simp
  map_smul' _ _ := by ext i; fin_cases i <;> simp

private def botEmbed : (Fin 2 → ℝ) →ₗ[ℝ] V4 where
  toFun x := ![0, 0, x 0, x 1]
  map_add' _ _ := by ext i; fin_cases i <;> simp
  map_smul' _ _ := by ext i; fin_cases i <;> simp

private theorem topEmbed_injective : Function.Injective topEmbed := by
  intro x y h
  ext i
  fin_cases i
  · exact congrFun h 0
  · exact congrFun h 1

private theorem botEmbed_injective : Function.Injective botEmbed := by
  intro x y h
  ext i
  fin_cases i
  · exact congrFun h 2
  · exact congrFun h 3

private def tensorSum (T : Tensor3 ℝ 4 4 4) : V4 →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ where
  toFun x := ∑ k, x k • T k
  map_add' _ _ := by simp [add_smul, Finset.sum_add_distrib]
  map_smul' _ _ := by simp [Finset.smul_sum, smul_smul]

private def upperRight (T : Tensor3 ℝ 4 4 4) : V4 →ₗ[ℝ] M2 where
  toFun x := (tensorSum T x).submatrix (Fin.castAdd 2) (Fin.natAdd 2)
  map_add' _ _ := by simp [map_add]; rfl
  map_smul' _ _ := by simp [map_smul]; rfl

private theorem corner_singular_rank (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k (i j : Fin 4), 2 ≤ i.val → 2 ≤ j.val → T k i j = 0)
    (hd : ∀ x, (upperRight T x).det = 0) : HasRankLe T 8 := by
  obtain ⟨a, ha, b, f, hf⟩ := singular_two (upperRight T) hd
  have hn : botEmbed a ≠ 0 := by
    intro he
    apply ha
    exact botEmbed_injective (by simpa using he)
  apply rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T (botEmbed a) hn
  have he : (∑ j, botEmbed a j • modeB T j) = vecMulVec (topEmbed b) (fun k => f (e k)) := by
    ext i k
    have hh := hf (e k)
    have hsingle : tensorSum T (e k) = T k := by
      simp [tensorSum, e, ite_smul]
    simp only [upperRight, LinearMap.coe_mk, AddHom.coe_mk, hsingle] at hh
    fin_cases i <;>
      simp [botEmbed, topEmbed, modeB, Matrix.sum_apply,
        smul_eq_mul, Fin.sum_univ_four, vecMulVec, hz k 2 2 (by decide) (by decide),
        hz k 2 3 (by decide) (by decide), hz k 3 2 (by decide) (by decide),
        hz k 3 3 (by decide) (by decide)]
    · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two, mul_comm] using congrFun hh 0
    · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two, mul_comm] using congrFun hh 1
  rw [he]
  exact Matrix.rank_vecMulVec_le _ _

private theorem corner_regular_rank (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k (i j : Fin 4), 2 ≤ i.val → 2 ≤ j.val → T k i j = 0)
    (hu : ∃ c : V4, IsUnit (∑ k, c k • T k)) : HasRankLe T 8 := by
  apply real_invariant_plane_rank_le_eight T hu
  refine ⟨LinearMap.range botEmbed, LinearMap.range topEmbed, ?_, ?_, ?_⟩
  · simpa using (LinearEquiv.ofInjective botEmbed botEmbed_injective).finrank_eq.symm
  · simpa using (LinearEquiv.ofInjective topEmbed topEmbed_injective).finrank_eq.symm
  · intro k _ hv
    obtain ⟨v, rfl⟩ := hv
    refine ⟨![(T k *ᵥ botEmbed v) 0, (T k *ᵥ botEmbed v) 1], ?_⟩
    ext i
    fin_cases i <;> simp [topEmbed, botEmbed, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      hz k 2 2 (by decide) (by decide), hz k 2 3 (by decide) (by decide),
      hz k 3 2 (by decide) (by decide), hz k 3 3 (by decide) (by decide)]

private theorem zero_corner_det (M : Matrix (Fin 4) (Fin 4) ℝ)
    (hz : ∀ i j : Fin 4, 2 ≤ i.val → 2 ≤ j.val → M i j = 0) :
    M.det = (M 0 2 * M 1 3 - M 0 3 * M 1 2) *
      (M 2 0 * M 3 1 - M 2 1 * M 3 0) := by
  rw [Matrix.det_succ_row_zero]
  norm_num [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove,
    hz 2 2 (by decide) (by decide), hz 2 3 (by decide) (by decide),
    hz 3 2 (by decide) (by decide), hz 3 3 (by decide) (by decide)]
  ring

set_option maxHeartbeats 800000 in
/-- Theorem 3.1: the complete zero-corner closure, including singular slice spaces. -/
public theorem zeroCorner_444_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k (i j : Fin 4), 2 ≤ i.val → 2 ≤ j.val → T k i j = 0) :
    HasRankLe T 8 := by
  classical
  by_cases hu : ∃ c : V4, IsUnit (∑ k, c k • T k)
  · exact corner_regular_rank T hz hu
  have hd (x : V4) : (tensorSum T x).det = 0 := by
    by_contra hn
    exact hu ⟨x, (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hn)⟩
  have hsum (x : V4) (i j : Fin 4) (hi : 2 ≤ i.val) (hj : 2 ≤ j.val) :
      tensorSum T x i j = 0 := by
    simp [tensorSum, Matrix.sum_apply, Matrix.smul_apply, hz _ i j hi hj]
  let z (i j : Fin 4) : MvPolynomial (Fin 4) ℝ :=
    ∑ k, MvPolynomial.C (T k i j) * MvPolynomial.X k
  let Q := z 0 2 * z 1 3 - z 0 3 * z 1 2
  let R := z 2 0 * z 3 1 - z 2 1 * z 3 0
  have he (x : V4) (i j : Fin 4) : MvPolynomial.eval x (z i j) = tensorSum T x i j := by
    simp [z, tensorSum, Matrix.sum_apply, Matrix.smul_apply, mul_comm]
  have hp : Q * R = 0 := by
    apply MvPolynomial.funext
    intro x
    simp only [map_mul, map_zero, Q, R, map_sub, he]
    rw [← zero_corner_det _ (hsum x)]
    exact hd x
  rcases mul_eq_zero.mp hp with hQ | hR
  · apply corner_singular_rank T hz
    intro x
    have h := congrArg (MvPolynomial.eval x) hQ
    simpa [Q, he, upperRight, Matrix.det_fin_two, Matrix.submatrix_apply] using h
  · have htrans : HasRankLe (fun k => (T k)ᵀ) 8 := by
      apply corner_singular_rank
      · intro k i j hi hj
        exact hz k j i hj hi
      · intro x
        have h := congrArg (MvPolynomial.eval x) hR
        have he' : tensorSum (fun k => (T k)ᵀ) x = (tensorSum T x)ᵀ := by
          ext i j
          simp [tensorSum, Matrix.sum_apply, Matrix.smul_apply]
        simp only [upperRight, LinearMap.coe_mk, AddHom.coe_mk, he', Matrix.det_fin_two,
          Matrix.submatrix_apply, Matrix.transpose_apply]
        simp only [R, map_sub, map_mul, he, map_zero] at h
        change tensorSum T x 2 0 * tensorSum T x 3 1 -
          tensorSum T x 3 0 * tensorSum T x 2 1 = 0
        linear_combination h
    exact hasRankLe_transpose htrans


end Maxrank444.Real
