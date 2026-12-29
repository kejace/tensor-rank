module
public import TensorRankCore.Tensor3.RegularDecompositionOfZero
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.Tactic
/-! # Ingredients for the cyclic/dihedral regular-zero construction The parameter and its arithmetic bounds, the two-matching incidence argument, and descent of a complexified differential to real scalars. -/
@[expose] public section
noncomputable section
namespace MaxrankRdzAsymptotics
open TensorRankCore
/-- The subgroup index in the cyclic/dihedral construction. -/
def dihedralParam (n : ℕ) : ℕ :=
  if Even n then n / 2 + 1 else 2 * ((n + 5) / 4)
/-- A function on a cyclic group invariant under a unit step is constant. -/
theorem cyclic_step_constant {K : Type*} {n : ℕ} [NeZero n] (f : ZMod n → K) (hstep : ∀ j, f (j + 1) = f j) (j : ZMod n) : f j = f 0 := by
  have hnat (a : ℕ) : f (a : ZMod n) = f 0 := by
    induction a with
    | zero => simp
    | succ a ha => simpa only [Nat.cast_add, Nat.cast_one, hstep] using ha
  simpa using hnat j.val
/-- Independence of the two cyclic matchings in one frequency block. The two vertex equations force the first matching's coefficients to be constant. Its remaining vertex equation kills that constant. The scalar hypothesis records precisely the characteristic restriction in the audit. -/
theorem cyclic_two_matchings_independent {K : Type*} [Field K] {n : ℕ} [NeZero n] (hn : (n : K) ≠ 0) (u v : ZMod n → K) (hrow : ∀ j, u j + v j = 0) (hcol : ∀ j, u (j + 1) + v j = 0) (hsum : ∑ j, u j = 0) : u = 0 ∧ v = 0 := by
  have hstep (j : ZMod n) : u (j + 1) = u j := by
    linear_combination hcol j - hrow j
  have hconst : ∀ j, u j = u 0 := cyclic_step_constant u hstep
  have hzero : u 0 = 0 := by
    have hs : (n : K) * u 0 = 0 := by
      simpa [hconst, ZMod.card, nsmul_eq_mul] using hsum
    exact (mul_eq_zero.mp hs).resolve_left hn
  constructor
  · funext j
    exact (hconst j).trans hzero
  · funext j
    have hj := hrow j
    simpa [hconst, hzero] using hj
/-- The doubled subgroup index is at most `n + 5`. -/
theorem two_mul_dihedralParam_le (n : ℕ) : 2 * dihedralParam n ≤ n + 5 := by
  unfold dihedralParam
  split_ifs <;> omega
/-- Uniform quadratic bound, with the sharp linear coefficient `5`. -/
theorem dihedralENTF_length_le (n : ℕ) (_hn : 2 ≤ n) : 2 * (n * dihedralParam n) ≤ n ^ 2 + 5 * n := by
  have h := Nat.mul_le_mul_left n (two_mul_dihedralParam_le n)
  nlinarith
/-- Every dimension in the construction has subgroup index at least two. -/
theorem dihedralParam_ge_two (n : ℕ) (hn : 2 ≤ n) : 2 ≤ dihedralParam n := by
  unfold dihedralParam
  split_ifs <;> omega
/-- The subgroup template cannot support three matchings in a residue class. -/
theorem subgroup_template_ceiling {n k : ℕ} (hn : 2 ≤ n) (hk : k * n ≤ k + 2 * n - 2) : k ≤ 2 := by
  by_contra h
  have hbound : k * n + 2 ≤ k + 2 * n := by omega
  have hp : (0 : ℤ) ≤ (k : ℤ) - 3 := by omega
  have hq : (0 : ℤ) ≤ (n : ℤ) - 2 := by omega
  have hprod := mul_nonneg hp hq
  zify at hbound
  nlinarith
/-- Coordinatewise real parts of three complex factor families. -/
def realPartFactors {a b c r : ℕ} (x : FactorSpace ℂ a b c r) : FactorSpace ℝ a b c r :=
  (fun t i => (x.1 t i).re, fun t j => (x.2.1 t j).re,
    fun t k => (x.2.2 t k).re)
/-- Real parts commute with the differential at a real point. -/
theorem realPart_addMapDeriv {a b c r : ℕ} (x : FactorSpace ℝ a b c r) (d : FactorSpace ℂ a b c r) : addMapDeriv x (realPartFactors d) = fun k i j => (addMapDeriv (mapFactors Complex.ofRealHom x) d k i j).re := by
  ext k i j
  simp [addMapDeriv_apply, realPartFactors, mapFactors, Complex.mul_re,
    Complex.mul_im, Complex.re_sum]
/-- Surjectivity descends from the complexification of a real point. -/
theorem surjective_addMapDeriv_of_complexification {a b c r : ℕ} (x : FactorSpace ℝ a b c r) (h : Function.Surjective (addMapDeriv (mapFactors Complex.ofRealHom x))) : Function.Surjective (addMapDeriv x) := by
  intro T
  obtain ⟨d, hd⟩ := h (mapTensor Complex.ofRealHom T)
  refine ⟨realPartFactors d, ?_⟩
  rw [realPart_addMapDeriv, hd]
  ext k i j
  simp [mapTensor]
/-- Differential surjectivity is equivalent before and after complexification. -/
theorem surjective_addMapDeriv_complexification_iff {a b c r : ℕ} (x : FactorSpace ℝ a b c r) : Function.Surjective (addMapDeriv (mapFactors Complex.ofRealHom x)) ↔ Function.Surjective (addMapDeriv x) :=
  ⟨surjective_addMapDeriv_of_complexification x,
    surjective_addMapDeriv_complexify x⟩
/-- The cosine/sine coordinate transform attached to a coordinate involution. -/
def dihedralRealify {n : ℕ} (σ : Fin n ≃ Fin n) (z : Fin n → ℂ) (a : Fin n) : ℂ :=
  if a = σ a then z a else
    if a < σ a then (z a + z (σ a)) / 2 else (z (σ a) - z a) / (2 * Complex.I)
/-- Inverse transform from cosine/sine coordinates to a conjugate pair. -/
def dihedralUnrealify {n : ℕ} (σ : Fin n ≃ Fin n) (z : Fin n → ℂ) (a : Fin n) : ℂ :=
  if a = σ a then z a else
    if a < σ a then z a + Complex.I * z (σ a) else z (σ a) - Complex.I * z a
/-- The pair transform has the stated inverse. -/
theorem dihedralUnrealify_realify {n : ℕ} (σ : Fin n ≃ Fin n) (hσ : Function.Involutive σ) (z : Fin n → ℂ) : dihedralUnrealify σ (dihedralRealify σ z) = z := by
  funext a
  by_cases ha : a = σ a
  · simp only [dihedralUnrealify, dihedralRealify, ite_eq_left ha]
  · have hb : σ a ≠ a := Ne.symm ha
    by_cases hlt : a < σ a
    · have hgt : ¬σ a < a := not_lt_of_ge (le_of_lt hlt)
      simp [dihedralUnrealify, dihedralRealify, ha, hb, hσ a, hlt, hgt]
      field_simp
      ring
    · have hgt : σ a < a := lt_of_le_of_ne (le_of_not_gt hlt) (Ne.symm ha)
      simp [dihedralUnrealify, dihedralRealify, ha, hb, hσ a, hlt, hgt]
      field_simp
      ring
/-- The inverse transform is two-sided. -/
theorem dihedralRealify_unrealify {n : ℕ} (σ : Fin n ≃ Fin n) (hσ : Function.Involutive σ) (z : Fin n → ℂ) : dihedralRealify σ (dihedralUnrealify σ z) = z := by
  funext a
  by_cases ha : a = σ a
  · simp only [dihedralRealify, dihedralUnrealify, ite_eq_left ha]
  · have hb : σ a ≠ a := Ne.symm ha
    by_cases hlt : a < σ a
    · have hgt : ¬σ a < a := not_lt_of_ge (le_of_lt hlt)
      simp [dihedralUnrealify, dihedralRealify, ha, hb, hσ a, hlt, hgt]
    · have hgt : σ a < a := lt_of_le_of_ne (le_of_not_gt hlt) (Ne.symm ha)
      simp [dihedralUnrealify, dihedralRealify, ha, hb, hσ a, hlt, hgt]
      field_simp
      norm_num
/-- Bundled complex linear change from characters to cosine/sine coordinates. -/
def dihedralRealifyEquiv {n : ℕ} (σ : Fin n ≃ Fin n) (hσ : Function.Involutive σ) : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ) where
  toFun := dihedralRealify σ
  invFun := dihedralUnrealify σ
  left_inv := dihedralUnrealify_realify σ hσ
  right_inv := dihedralRealify_unrealify σ hσ
  map_add' z w := by
    funext a
    simp only [dihedralRealify, Pi.add_apply]
    split_ifs <;> ring
  map_smul' c z := by
    funext a
    simp only [dihedralRealify, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring
/-- Conjugate character coordinates become real cosine/sine coordinates. -/
theorem dihedralRealify_im_eq_zero {n : ℕ} (σ : Fin n ≃ Fin n) (z : Fin n → ℂ) (hz : ∀ a, z (σ a) = starRingEnd ℂ (z a)) (a : Fin n) : (dihedralRealify σ z a).im = 0 := by
  have hre : (z (σ a)).re = (z a).re := by
    simpa using congrArg Complex.re (hz a)
  have him : (z (σ a)).im = -(z a).im := by
    simpa using congrArg Complex.im (hz a)
  unfold dihedralRealify
  split_ifs with ha
  · rw [← ha] at him
    linarith
  · simp [him]
  · simp [Complex.div_im, Complex.mul_re, Complex.mul_im, hre]
/-- The precise even-dimensional subgroup index. -/
theorem two_mul_dihedralParam_of_even {n : ℕ} (hn : Even n) : 2 * dihedralParam n = n + 2 := by
  simp only [dihedralParam, ite_eq_left hn]
  rw [Nat.even_iff] at hn
  omega
/-- The precise index in dimensions congruent to one modulo four. -/
theorem two_mul_dihedralParam_of_mod_four_one {n : ℕ} (hn : n % 4 = 1) : 2 * dihedralParam n = n + 3 := by
  have hodd : ¬Even n := by rw [Nat.even_iff]; omega
  simp only [dihedralParam, ite_eq_right hodd]
  omega
/-- The precise index in dimensions congruent to three modulo four. -/
theorem two_mul_dihedralParam_of_mod_four_three {n : ℕ} (hn : n % 4 = 3) : 2 * dihedralParam n = n + 5 := by
  have hodd : ¬Even n := by rw [Nat.even_iff]; omega
  simp only [dihedralParam, ite_eq_right hodd]
  omega
/-- Odd dimensions have an even subgroup index. -/
theorem dihedralParam_even_of_odd {n : ℕ} (hn : ¬Even n) : Even (dihedralParam n) := by
  simp only [dihedralParam, ite_eq_right hn]
  exact even_two_mul _
/-- The available nonzero residue classes have enough total capacity. -/
theorem dihedralParam_capacity (n : ℕ) (hn : 2 ≤ n) : n ≤ 2 * (dihedralParam n - 1) := by
  have hm := dihedralParam_ge_two n hn
  by_cases he : Even n
  · have h := two_mul_dihedralParam_of_even he
    omega
  · have hodd : n % 2 ≠ 0 := by simpa only [Nat.even_iff] using he
    unfold dihedralParam
    simp only [ite_eq_right he]
    omega
/-- Orthogonality of the standard cyclic characters. -/
theorem dihedral_character_sum {r : ℕ} [NeZero r] (s : ZMod r) : ∑ t : ZMod r, ZMod.stdAddChar (s * t) = if s = 0 then (r : ℂ) else 0 := by
  split_ifs with hs
  · simp [hs]
  · exact AddChar.sum_eq_zero_of_ne_one (ZMod.isPrimitive_stdAddChar r hs)
/-- The three unnormalized Fourier factor families for prescribed frequencies. -/
def dihedralFourierFactors {n r : ℕ} [NeZero r] (I J K : Fin n → ZMod r) : FactorSpace ℂ n n n r :=
  (fun t a => ZMod.stdAddChar (I a * ZMod.finEquiv r t),
    fun t j => ZMod.stdAddChar (J j * ZMod.finEquiv r t),
    fun t k => ZMod.stdAddChar (K k * ZMod.finEquiv r t))
/-- Zero-sum avoidance proves the Fourier zero identity. -/
theorem dihedralFourierFactors_zero {n r : ℕ} [NeZero r] (I J K : Fin n → ZMod r) (havoid : ∀ a j k, I a + J j + K k ≠ 0) : addMap (dihedralFourierFactors I J K) = 0 := by
  ext k a j
  change (∑ t : Fin r,
    ZMod.stdAddChar (I a * ZMod.finEquiv r t) *
      ZMod.stdAddChar (J j * ZMod.finEquiv r t) *
      ZMod.stdAddChar (K k * ZMod.finEquiv r t)) = 0
  simp_rw [← AddChar.map_add_eq_mul, ← add_mul]
  calc
    _ = ∑ t : ZMod r, ZMod.stdAddChar ((I a + J j + K k) * t) :=
      (ZMod.finEquiv r).toEquiv.sum_comp _
    _ = 0 := by
      simpa [havoid a j k] using dihedral_character_sum (I a + J j + K k)
/-- Pair adjacent coordinates, leaving the first coordinate fixed in odd dimension. -/
def dihedralPairIndex (n : ℕ) (a : Fin n) : Fin n :=
  ⟨if a.val < n % 2 then a.val else
    if (a.val - n % 2) % 2 = 0 then a.val + 1 else a.val - 1, by
      have := a.isLt
      split_ifs <;> omega⟩
/-- The adjacent-coordinate pairing is an involution. -/
theorem dihedralPairIndex_involutive (n : ℕ) : Function.Involutive (dihedralPairIndex n) := by
  intro a
  apply Fin.ext
  simp only [dihedralPairIndex]
  split_ifs <;> omega
/-- The coordinate involution used for the first family of characters. -/
def dihedralSigmaI (n : ℕ) : Fin n ≃ Fin n :=
  (dihedralPairIndex_involutive n).toPerm
/-- Positive representatives for the nontrivial conjugate pairs. -/
def dihedralFreqBase (n q : ℕ) : ℕ :=
  let m := dihedralParam n
  if Even n then
    if Even m then
      if q = 0 then m / 2 else (q - 1) / 2 + 1 + ((q - 1) % 2) * m
    else q / 2 + 1 + (q % 2) * m
  else q % (m / 2 - 1) + 1 + (q / (m / 2 - 1)) * m
/-- Deterministic negation-closed first-mode frequencies. -/
def dihedralFreqI (n : ℕ) (_hn : 2 ≤ n) : Fin n → ZMod (n * dihedralParam n) :=
  fun a => if a.val < n % 2 then ((n * dihedralParam n) / 2 : ℕ) else
    let b : ZMod (n * dihedralParam n) :=
      dihedralFreqBase n ((a.val - n % 2) / 2)
    if (a.val - n % 2) % 2 = 0 then b else -b
/-- Negation on the subgroup, transported to its finite coordinate set. -/
def dihedralSigmaJ (n : ℕ) [NeZero n] : Fin n ≃ Fin n :=
  (ZMod.finEquiv n).toEquiv.trans
    ((Equiv.neg (ZMod n)).trans (ZMod.finEquiv n).toEquiv.symm)
/-- The two remaining frequency families enumerate the subgroup of multiples of `m`. -/
def dihedralFreqJ (n : ℕ) : Fin n → ZMod (n * dihedralParam n) :=
  fun j => (j.val * dihedralParam n : ℕ)
/-- The conjugate-pair representative is unchanged by the coordinate swap. -/
theorem dihedralPairIndex_quot (n : ℕ) (a : Fin n) : ((dihedralPairIndex n a).val - n % 2) / 2 = (a.val - n % 2) / 2 := by
  simp only [dihedralPairIndex]
  split_ifs <;> omega
/-- The explicit first-mode frequencies respect the coordinate involution. -/
theorem dihedralFreqI_neg (n : ℕ) (hn : 2 ≤ n) (a : Fin n) : dihedralFreqI n hn (dihedralSigmaI n a) = -dihedralFreqI n hn a := by
  change dihedralFreqI n hn (dihedralPairIndex n a) = _
  by_cases ha : a.val < n % 2
  · have hodd : ¬Even n := by rw [Nat.even_iff]; omega
    have hm := dihedralParam_even_of_odd hodd
    rw [Nat.even_iff] at hm
    have hr : (n * dihedralParam n) % 2 = 0 := by
      simp [Nat.mul_mod, hm]
    have heq : dihedralPairIndex n a = a := by
      apply Fin.ext
      simp [dihedralPairIndex, ha]
    rw [heq]
    simp only [dihedralFreqI, ite_eq_left ha]
    symm
    apply neg_eq_iff_add_eq_zero.mpr
    rw [← Nat.cast_add, show n * dihedralParam n / 2 + n * dihedralParam n / 2 =
      n * dihedralParam n by omega]
    exact ZMod.natCast_self _
  · have hb : ¬(dihedralPairIndex n a).val < n % 2 := by
      simp only [dihedralPairIndex]
      split_ifs <;> omega
    have hflip : ((dihedralPairIndex n a).val - n % 2) % 2 = 0 ↔
        ¬(a.val - n % 2) % 2 = 0 := by
      simp only [dihedralPairIndex]
      split_ifs <;> omega
    simp only [dihedralFreqI, ite_eq_right ha, ite_eq_right hb, dihedralPairIndex_quot, hflip]
    split_ifs <;> simp_all
/-- The first coordinate permutation is involutive. -/
theorem dihedralSigmaI_involutive (n : ℕ) : Function.Involutive (dihedralSigmaI n) :=
  dihedralPairIndex_involutive n
/-- The subgroup coordinate permutation is involutive. -/
theorem dihedralSigmaJ_involutive (n : ℕ) [NeZero n] : Function.Involutive (dihedralSigmaJ n) := by
  intro j
  apply (ZMod.finEquiv n).injective
  simp [dihedralSigmaJ]
/-- Distinct subgroup coordinates give distinct frequencies. -/
theorem dihedralFreqJ_injective (n : ℕ) (hn : 2 ≤ n) : Function.Injective (dihedralFreqJ n) := by
  intro j k h
  have hm : 0 < dihedralParam n := lt_of_lt_of_le (by decide)
    (dihedralParam_ge_two n hn)
  have hj := Nat.mul_lt_mul_of_pos_right j.isLt hm
  have hk := Nat.mul_lt_mul_of_pos_right k.isLt hm
  change ((j.val * dihedralParam n : ℕ) : ZMod (n * dihedralParam n)) =
    (k.val * dihedralParam n : ℕ) at h
  rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hk] at h
  exact Fin.ext (Nat.eq_of_mul_eq_mul_right hm h)
/-- Subgroup negation agrees with the second coordinate permutation. -/
theorem dihedralFreqJ_neg (n : ℕ) [NeZero n] (j : Fin n) : dihedralFreqJ n (dihedralSigmaJ n j) = -dihedralFreqJ n j := by
  have hv : (ZMod.finEquiv n j).val = j.val := by
    cases n with
    | zero => exact (NeZero.ne 0 rfl).elim
    | succ n => rfl
  have hs : (dihedralSigmaJ n j).val = (-(ZMod.finEquiv n j)).val := by
    cases n with
    | zero => exact (NeZero.ne 0 rfl).elim
    | succ n => rfl
  have hz : ZMod.finEquiv n j = 0 ↔ j.val = 0 := by
    rw [← ZMod.val_eq_zero, hv]
  rw [ZMod.neg_val, hv] at hs
  apply eq_neg_iff_add_eq_zero.mpr
  change (((dihedralSigmaJ n j).val * dihedralParam n : ℕ) : ZMod (n * dihedralParam n)) +
    (j.val * dihedralParam n : ℕ) = 0
  rw [← Nat.cast_add, ← Nat.add_mul]
  by_cases hj : j.val = 0
  · rw [ite_eq_left (hz.mpr hj)] at hs
    simp [hs, hj]
  · rw [ite_eq_right (fun h => hj (hz.mp h))] at hs
    rw [hs, Nat.sub_add_cancel (Nat.le_of_lt j.isLt)]
    exact ZMod.natCast_self _
/-- Fourier inversion extracts a single frequency fiber. -/
theorem dihedral_fourier_fiber {r : ℕ} [NeZero r] {A : Type*} [Fintype A] (f : A → ZMod r) (c : A → ℂ) (s : ZMod r) (h : ∀ t : ZMod r, ∑ a, c a * ZMod.stdAddChar (f a * t) = 0) : (∑ a, if f a = s then c a else 0) = 0 := by
  classical
  have hs : ∑ t : ZMod r, (∑ a, c a * ZMod.stdAddChar (f a * t)) *
      ZMod.stdAddChar (-s * t) = 0 := by simp [h]
  simp_rw [Finset.sum_mul, mul_assoc, ← AddChar.map_add_eq_mul, ← add_mul] at hs
  rw [Finset.sum_comm] at hs
  simp_rw [← Finset.mul_sum, dihedral_character_sum] at hs
  have heq (a : A) : c a * (if f a + -s = 0 then (r : ℂ) else 0) =
      (if f a = s then c a else 0) * r := by
    by_cases ha : f a = s <;> simp [← sub_eq_add_neg, sub_eq_zero, ha]
  simp_rw [heq] at hs
  rw [← Finset.sum_mul] at hs
  exact (mul_eq_zero.mp hs).resolve_right (Nat.cast_ne_zero.mpr (NeZero.ne r))
/-- Every conjugate-pair representative has a nonzero subgroup residue. -/
theorem dihedralFreqBase_mod_ne_zero (n : ℕ) (hn : 2 ≤ n) (q : ℕ) (hq : q < n / 2) : dihedralFreqBase n q % dihedralParam n ≠ 0 := by
  have hm := dihedralParam_ge_two n hn
  have hmod (s l : ℕ) (hs : s < dihedralParam n) :
      (s + l * dihedralParam n) % dihedralParam n = s := by
    simp [Nat.add_mod, Nat.mod_eq_of_lt hs]
  by_cases he : Even n
  · have hr := two_mul_dihedralParam_of_even he
    simp only [dihedralFreqBase, ite_eq_left he]
    split_ifs with hmpar hzero
    · have hs : dihedralParam n / 2 < dihedralParam n := by omega
      rw [Nat.mod_eq_of_lt hs]
      omega
    · have hs : (q - 1) / 2 + 1 < dihedralParam n := by omega
      rw [hmod _ _ hs]
      omega
    · have hs : q / 2 + 1 < dihedralParam n := by omega
      rw [hmod _ _ hs]
      omega
  · have hm4 : 4 ≤ dihedralParam n := by
      simp only [dihedralParam, ite_eq_right he]
      rw [Nat.even_iff] at he
      omega
    have hk : 0 < dihedralParam n / 2 - 1 := by omega
    have hrem := Nat.mod_lt q hk
    have hs : q % (dihedralParam n / 2 - 1) + 1 < dihedralParam n := by omega
    simp only [dihedralFreqBase, ite_eq_right he]
    rw [hmod _ _ hs]
    omega
/-- No first-mode frequency lies in the subgroup of multiples of `m`. -/
theorem dihedralFreqI_mod_ne_zero (n : ℕ) (hn : 2 ≤ n) (a : Fin n) : (dihedralFreqI n hn a).val % dihedralParam n ≠ 0 := by
  have hm := dihedralParam_ge_two n hn
  let : NeZero (dihedralParam n) := ⟨by omega⟩
  let : NeZero (n * dihedralParam n) := ⟨Nat.ne_of_gt (Nat.mul_pos (by omega) (by omega))⟩
  let ρ := ZMod.castHom (dvd_mul_left (dihedralParam n) n) (ZMod (dihedralParam n))
  suffices hρ : ρ (dihedralFreqI n hn a) ≠ 0 by
    intro hz
    apply hρ
    rw [ZMod.castHom_apply, ZMod.cast_eq_val, ZMod.natCast_eq_zero_iff]
    exact Nat.dvd_of_mod_eq_zero hz
  by_cases ha : a.val < n % 2
  · have he : ¬Even n := by rw [Nat.even_iff]; omega
    have hodd : n = 2 * (n / 2) + 1 := by rw [Nat.even_iff] at he; omega
    have hme := dihedralParam_even_of_odd he
    rw [Nat.even_iff] at hme
    have hhalf : 2 * (dihedralParam n / 2) = dihedralParam n := by omega
    have hrhalf : n * dihedralParam n / 2 =
        n / 2 * dihedralParam n + dihedralParam n / 2 := by
      have hh : n * dihedralParam n =
          2 * (n / 2 * dihedralParam n + dihedralParam n / 2) := by nlinarith
      omega
    have hres : (n * dihedralParam n / 2) % dihedralParam n = dihedralParam n / 2 := by
      simp only [hrhalf, Nat.add_mod, Nat.mul_mod, Nat.mod_self, Nat.mul_zero,
        Nat.zero_mod, Nat.zero_add,
        Nat.mod_eq_of_lt (show dihedralParam n / 2 < dihedralParam n by omega)]
    simp only [dihedralFreqI, ite_eq_left ha, map_natCast]
    intro hz
    have hzmod := Nat.mod_eq_zero_of_dvd ((ZMod.natCast_eq_zero_iff _ _).mp hz)
    rw [hres] at hzmod
    omega
  · have hq : (a.val - n % 2) / 2 < n / 2 := by omega
    have hb : (dihedralFreqBase n ((a.val - n % 2) / 2) : ZMod (dihedralParam n)) ≠ 0 := by
      intro hz
      exact dihedralFreqBase_mod_ne_zero n hn _ hq
        (Nat.mod_eq_zero_of_dvd ((ZMod.natCast_eq_zero_iff _ _).mp hz))
    simp only [dihedralFreqI, ite_eq_right ha]
    split_ifs <;> simpa only [map_natCast, map_neg, neg_ne_zero] using hb
/-- The explicit frequency families satisfy the zero-sum avoidance condition. -/
theorem dihedralFreq_avoid (n : ℕ) (hn : 2 ≤ n) (a j k : Fin n) : dihedralFreqI n hn a + dihedralFreqJ n j + dihedralFreqJ n k ≠ 0 := by
  let ρ := ZMod.castHom (dvd_mul_left (dihedralParam n) n) (ZMod (dihedralParam n))
  intro h
  have hs := congrArg ρ h
  have hj : ρ (dihedralFreqJ n j) = 0 := by simp [dihedralFreqJ, ρ]
  have hk : ρ (dihedralFreqJ n k) = 0 := by simp [dihedralFreqJ, ρ]
  rw [map_add, map_add, hj, hk, add_zero, add_zero, map_zero] at hs
  let : NeZero (n * dihedralParam n) :=
    ⟨Nat.ne_of_gt (Nat.mul_pos (by omega) (by have := dihedralParam_ge_two n hn; omega))⟩
  rw [ZMod.castHom_apply, ZMod.cast_eq_val, ZMod.natCast_eq_zero_iff] at hs
  exact dihedralFreqI_mod_ne_zero n hn a (Nat.mod_eq_zero_of_dvd hs)
/-- The concrete complex Fourier configuration at the dihedral length. -/
def dihedralComplexFactors (n : ℕ) (hn : 2 ≤ n) : FactorSpace ℂ n n n (n * dihedralParam n) :=
  let : NeZero (n * dihedralParam n) :=
    ⟨Nat.ne_of_gt (Nat.mul_pos (by omega) (by have := dihedralParam_ge_two n hn; omega))⟩
  dihedralFourierFactors (dihedralFreqI n hn) (dihedralFreqJ n) (dihedralFreqJ n)
/-- The explicit dihedral Fourier configuration is a decomposition of zero. -/
theorem dihedralComplexFactors_zero (n : ℕ) (hn : 2 ≤ n) : addMap (dihedralComplexFactors n hn) = 0 := by
  let : NeZero (n * dihedralParam n) :=
    ⟨Nat.ne_of_gt (Nat.mul_pos (by omega) (by have := dihedralParam_ge_two n hn; omega))⟩
  exact dihedralFourierFactors_zero _ _ _ (dihedralFreq_avoid n hn)
/-- A dual-functional criterion for differential surjectivity. -/
theorem dihedral_surjective_of_dual {V W : Type*} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W] (L : V →ₗ[ℂ] W) (h : ∀ φ : W →ₗ[ℂ] ℂ, (∀ v, φ (L v) = 0) → φ = 0) : Function.Surjective L := by
  apply LinearMap.dualMap_injective_iff.mp
  apply LinearMap.ker_eq_bot.mp
  apply bot_unique
  intro φ hφ
  change φ = 0
  apply h φ
  intro v
  exact LinearMap.congr_fun hφ v
/-- Linear coordinate changes commute with finite weighted sums. -/
theorem dihedral_equiv_sum {n r : ℕ} (e : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) (u : Fin r → Fin n → ℂ) (c : Fin r → ℂ) : e (fun a => ∑ t, c t * u t a) = fun a => ∑ t, c t * e (u t) a := by
  convert (show e (∑ t, c t • u t) = ∑ t, c t • e (u t) by simp) using 1 <;>
    congr 1 <;> ext a <;> simp
/-- Change the middle mode and cyclically permute the three modes. -/
def dihedralModeStep {n r : ℕ} (e : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) (x : FactorSpace ℂ n n n r) : FactorSpace ℂ n n n r :=
  (fun t => e (x.2.1 t), x.2.2, x.1)
/-- The corresponding invertible operation on tensors. -/
def dihedralTensorStep {n : ℕ} (e : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) : Tensor3 ℂ n n n ≃ₗ[ℂ] Tensor3 ℂ n n n :=
  (LinearEquiv.piCongrRight fun _ : Fin n =>
    LinearEquiv.piCongrRight fun _ : Fin n => e).trans
    { toFun := fun T k a j => T j k a
      invFun := fun T k a j => T a j k
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
/-- The addition map commutes with the mode operation. -/
theorem dihedralModeStep_zero_identity {n r : ℕ} (e : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) (x : FactorSpace ℂ n n n r) : addMap (dihedralModeStep e x) = dihedralTensorStep e (addMap x) := by
  ext k a j
  change (∑ t, e (x.2.1 t) a * x.2.2 t j * x.1 t k) =
    e (fun a => ∑ t, x.1 t k * x.2.1 t a * x.2.2 t j) a
  simpa only [mul_comm, mul_left_comm, mul_assoc] using (congrFun (dihedral_equiv_sum e x.2.1
      (fun t => x.1 t k * x.2.2 t j)) a).symm
/-- The three multilinear summands of the differential. -/
theorem dihedral_deriv_decompose {n r : ℕ} (x d : FactorSpace ℂ n n n r) : addMapDeriv x d = addMap (d.1, x.2) + addMap (x.1, d.2.1, x.2.2) + addMap (x.1, x.2.1, d.2.2) := by
  ext k a j
  simp [addMapDeriv_apply, addMap, Finset.sum_add_distrib]
/-- The differential commutes with the same invertible mode operation. -/
theorem dihedralModeStep_deriv_identity {n r : ℕ} (e : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) (x d : FactorSpace ℂ n n n r) : addMapDeriv (dihedralModeStep e x) (dihedralModeStep e d) = dihedralTensorStep e (addMapDeriv x d) := by
  simp only [dihedral_deriv_decompose, map_add, ← dihedralModeStep_zero_identity,
    dihedralModeStep, add_comm, add_left_comm]
/-- An invertible mode change preserves a regular decomposition of zero. -/
theorem dihedralModeStep_regular {n r : ℕ} (e : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) (x : FactorSpace ℂ n n n r) (hz : addMap x = 0) (hs : Function.Surjective (addMapDeriv x)) : addMap (dihedralModeStep e x) = 0 ∧ Function.Surjective (addMapDeriv (dihedralModeStep e x)) := by
  constructor
  · rw [dihedralModeStep_zero_identity, hz, map_zero]
  · intro T
    obtain ⟨d, hd⟩ := hs ((dihedralTensorStep e).symm T)
    exact ⟨dihedralModeStep e d, by
      rw [dihedralModeStep_deriv_identity, hd, LinearEquiv.apply_symm_apply]⟩
/-- The three independent mode changes on factor coordinates. -/
def applyEquivFactors {n r : ℕ} (eA eB eC : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) (x : FactorSpace ℂ n n n r) : FactorSpace ℂ n n n r :=
  (fun t => eA (x.1 t), fun t => eB (x.2.1 t), fun t => eC (x.2.2 t))
/-- Regular zero decompositions are invariant under all three mode changes. -/
theorem applyEquivFactors_regular {n r : ℕ} (eA eB eC : (Fin n → ℂ) ≃ₗ[ℂ] (Fin n → ℂ)) (x : FactorSpace ℂ n n n r) (hz : addMap x = 0) (hs : Function.Surjective (addMapDeriv x)) : addMap (applyEquivFactors eA eB eC x) = 0 ∧ Function.Surjective (addMapDeriv (applyEquivFactors eA eB eC x)) := by
  obtain ⟨hz₁, hs₁⟩ := dihedralModeStep_regular eB x hz hs
  obtain ⟨hz₂, hs₂⟩ := dihedralModeStep_regular eC _ hz₁ hs₁
  exact dihedralModeStep_regular eA _ hz₂ hs₂
/-- Negation of a cyclic frequency conjugates its unit-circle character. -/
theorem dihedral_stdAddChar_neg {r : ℕ} [NeZero r] (z : ZMod r) : ZMod.stdAddChar (-z) = starRingEnd ℂ (ZMod.stdAddChar z) := by
  simpa only [AddChar.map_neg_eq_inv, ZMod.stdAddChar_apply, Circle.coe_inv] using
    Circle.coe_inv_eq_conj (ZMod.toCircle z)
/-- A negation-closed character vector becomes real after the pair transform. -/
theorem dihedralRealify_char_im_zero {n r : ℕ} [NeZero r] (σ : Fin n ≃ Fin n) (f : Fin n → ZMod r) (hf : ∀ a, f (σ a) = -f a) (t : ZMod r) (a : Fin n) : (dihedralRealify σ (fun b => ZMod.stdAddChar (f b * t)) a).im = 0 := by
  apply dihedralRealify_im_eq_zero σ _ _ a
  intro b
  rw [hf, neg_mul, dihedral_stdAddChar_neg]
/-- Purely real complex factors are the complexification of their real parts. -/
theorem dihedral_map_realPart {n r : ℕ} (x : FactorSpace ℂ n n n r) (hA : ∀ t a, (x.1 t a).im = 0) (hB : ∀ t a, (x.2.1 t a).im = 0) (hC : ∀ t a, (x.2.2 t a).im = 0) : mapFactors Complex.ofRealHom (realPartFactors x) = x := by
  ext t a <;> simp [mapFactors, realPartFactors, Complex.ext_iff, hA, hB, hC]
/-- Realification descends regularity of the explicit complex Fourier point. -/
theorem exists_real_dihedralENTF_rdz_of_surjective (n : ℕ) (hn : 2 ≤ n) (hs : Function.Surjective (addMapDeriv (dihedralComplexFactors n hn))) : ∃ x : FactorSpace ℝ n n n (n * dihedralParam n), addMap x = 0 ∧ Function.Surjective (addMapDeriv x) := by
  let : NeZero n := ⟨by omega⟩
  let : NeZero (n * dihedralParam n) :=
    ⟨Nat.ne_of_gt (Nat.mul_pos (by omega) (by have := dihedralParam_ge_two n hn; omega))⟩
  let eA := dihedralRealifyEquiv (dihedralSigmaI n) (dihedralSigmaI_involutive n)
  let eJ := dihedralRealifyEquiv (dihedralSigmaJ n) (dihedralSigmaJ_involutive n)
  let y := applyEquivFactors eA eJ eJ (dihedralComplexFactors n hn)
  have hy : mapFactors Complex.ofRealHom (realPartFactors y) = y := by
    apply dihedral_map_realPart
    · intro t a
      exact dihedralRealify_char_im_zero _ _ (dihedralFreqI_neg n hn) _ a
    · intro t a
      exact dihedralRealify_char_im_zero _ _ (dihedralFreqJ_neg n) _ a
    · intro t a
      exact dihedralRealify_char_im_zero _ _ (dihedralFreqJ_neg n) _ a
  obtain ⟨hz, hsurj⟩ := applyEquivFactors_regular eA eJ eJ
    (dihedralComplexFactors n hn) (dihedralComplexFactors_zero n hn) hs
  change addMap y = 0 at hz
  change Function.Surjective (addMapDeriv y) at hsurj
  refine ⟨realPartFactors y, ?_, surjective_addMapDeriv_of_complexification _ ?_⟩
  · have hc : mapTensor Complex.ofRealHom (addMap (realPartFactors y)) = 0 := by
      rw [← addMap_mapFactors, hy, hz]
    ext k a j
    exact Complex.ofReal_injective (congrFun (congrFun (congrFun hc k) a) j)
  · rwa [hy]
/-- A residue and a binary label for each first-mode frequency. -/ def dihedralFreqData (n : ℕ) (a : Fin n) : ℕ × Bool :=
  let m := dihedralParam n
  let q := (a.val - n % 2) / 2
  let neg := (a.val - n % 2) % 2 ≠ 0
  if a.val < n % 2 then (m / 2, false) else
  if Even n ∧ Even m ∧ q = 0 then (m / 2, decide neg) else
  let s := if Even n then
    if Even m then (q - 1) / 2 + 1 else q / 2 + 1
    else q % (m / 2 - 1) + 1
  let l := if Even n then
    if Even m then (q - 1) % 2 = 1 else q % 2 = 1
    else q / (m / 2 - 1) = 1
  (if neg then m - s else s, decide l)
/-- The binary labels distinguish frequencies with the same residue. -/ theorem dihedralFreqData_injective (n : ℕ) (hn : 2 ≤ n) : Function.Injective (dihedralFreqData n) := by
  intro a b h
  apply Fin.ext
  have ha := a.isLt
  have hb := b.isLt
  have hm := dihedralParam_ge_two n hn
  have h₁ := congrArg Prod.fst h
  have h₂ := congrArg Prod.snd h
  by_cases he : Even n
  · have hr := two_mul_dihedralParam_of_even he
    have hnmod := Nat.even_iff.mp he
    by_cases hme : Even (dihedralParam n)
    · have hmod := Nat.even_iff.mp hme
      simp only [dihedralFreqData, he, hme, hnmod, Nat.sub_zero, not_lt_zero,
        ↓reduceIte, true_and] at h₁ h₂
      split_ifs at h₁ h₂ <;> simp_all only [decide_eq_decide] <;> omega
    · have hmod : dihedralParam n % 2 = 1 := by
        rw [Nat.even_iff] at hme
        omega
      simp only [dihedralFreqData, he, hme, hnmod, Nat.sub_zero, not_lt_zero,
        ↓reduceIte, true_and, false_and] at h₁ h₂
      split_ifs at h₁ h₂ <;> simp_all only [decide_eq_decide] <;> omega
  · have hnmod : n % 2 = 1 := by rw [Nat.even_iff] at he; omega
    have hmpar := Nat.even_iff.mp (dihedralParam_even_of_odd he)
    have hcap : n / 2 ≤ 2 * (dihedralParam n / 2 - 1) := by
      simp only [dihedralParam, ite_eq_right he]
      omega
    have hp : 0 < dihedralParam n / 2 - 1 := by omega
    have hqa : (a.val - 1) / 2 / (dihedralParam n / 2 - 1) < 2 :=
      (Nat.div_lt_iff_lt_mul hp).mpr (by omega)
    have hqb : (b.val - 1) / 2 / (dihedralParam n / 2 - 1) < 2 :=
      (Nat.div_lt_iff_lt_mul hp).mpr (by omega)
    have hda := Nat.mod_add_div ((a.val - 1) / 2) (dihedralParam n / 2 - 1)
    have hdb := Nat.mod_add_div ((b.val - 1) / 2) (dihedralParam n / 2 - 1)
    have hra := Nat.mod_lt ((a.val - 1) / 2) hp
    have hrb := Nat.mod_lt ((b.val - 1) / 2) hp
    simp only [dihedralFreqData, he, hnmod, false_and, ↓reduceIte] at h₁ h₂
    interval_cases hla : (a.val - 1) / 2 / (dihedralParam n / 2 - 1) <;>
      interval_cases hlb : (b.val - 1) / 2 / (dihedralParam n / 2 - 1) <;>
      simp only [Nat.mul_zero, Nat.mul_one, add_zero] at hda hdb h₂ <;>
      split_ifs at h₁ h₂ <;> norm_num at h₂ <;> omega
/-- The first component is a canonical nonzero subgroup residue. -/ theorem dihedralFreqData_residue (n : ℕ) (hn : 2 ≤ n) (a : Fin n) : let ρ := ZMod.castHom (dvd_mul_left (dihedralParam n) n) (ZMod (dihedralParam n))
    (dihedralFreqData n a).1 < dihedralParam n ∧
      ρ (dihedralFreqI n hn a) = ((dihedralFreqData n a).1 : ZMod (dihedralParam n)) := by
  have ha := a.isLt
  have hm := dihedralParam_ge_two n hn
  have hb : (dihedralFreqData n a).1 < dihedralParam n := by
    by_cases he : Even n
    · have hr := two_mul_dihedralParam_of_even he
      have hnmod := Nat.even_iff.mp he
      simp only [dihedralFreqData, he, hnmod, Nat.sub_zero, not_lt_zero, ↓reduceIte]
      split_ifs <;> omega
    · have hp : 0 < dihedralParam n / 2 - 1 := by
        simp only [dihedralParam, ite_eq_right he]
        rw [Nat.even_iff] at he
        omega
      have hr := Nat.mod_lt ((a.val - n % 2) / 2) hp
      simp only [dihedralFreqData, he, false_and, ↓reduceIte]
      split_ifs <;> omega
  refine ⟨hb, ?_⟩
  have hevenBound := fun he : Even n => two_mul_dihedralParam_of_even he
  have hmid (he : Even (dihedralParam n)) :
      -((dihedralParam n / 2 : ℕ) : ZMod (dihedralParam n)) = ((dihedralParam n / 2 : ℕ) : ZMod (dihedralParam n)) := by
    apply neg_eq_iff_add_eq_zero.mpr
    rw [← Nat.cast_add, show dihedralParam n / 2 + dihedralParam n / 2 =
      dihedralParam n by have := Nat.even_iff.mp he; omega]
    exact ZMod.natCast_self _
  have hoddBound (he : ¬Even n) :
      (a.val - n % 2) / 2 % (dihedralParam n / 2 - 1) + 1 ≤ dihedralParam n := by
    have hp : 0 < dihedralParam n / 2 - 1 := by
      simp only [dihedralParam, ite_eq_right he]
      rw [Nat.even_iff] at he
      omega
    have := Nat.mod_lt ((a.val - n % 2) / 2) hp
    omega
  by_cases hs : a.val < n % 2
  · have he : ¬Even n := by rw [Nat.even_iff]; omega
    have hnmod : n % 2 = 1 := by rw [Nat.even_iff] at he; omega
    have hme := Nat.even_iff.mp (dihedralParam_even_of_odd he)
    have hh : n * dihedralParam n / 2 =
        n / 2 * dihedralParam n + dihedralParam n / 2 := by
      have h : n * dihedralParam n =
          2 * (n / 2 * dihedralParam n + dihedralParam n / 2) := by
        have : 2 * (dihedralParam n / 2) = dihedralParam n := by omega
        have : n = 2 * (n / 2) + 1 := by omega
        nlinarith
      omega
    simp [dihedralFreqI, dihedralFreqData, hs, hh, Nat.cast_add, Nat.cast_mul]
  · simp only [dihedralFreqI, dihedralFreqData, hs, ↓reduceIte, dihedralFreqBase]
    split_ifs <;>
      simp only [map_natCast, map_neg, Nat.cast_add, Nat.cast_mul]
    all_goals simp_all only [map_add, map_mul, map_natCast,
      ZMod.natCast_self, mul_zero, add_zero, not_not, and_self, not_true_eq_false]
    all_goals try omega
    all_goals
        rw [Nat.cast_sub (by
          first | omega
                | have := hevenBound (by tauto); omega
                | have := hoddBound (by tauto); omega)]
        simp only [Nat.cast_add, ZMod.natCast_self, zero_sub]
/-- Distinct coordinates sharing a residue differ by one subgroup step. -/ theorem dihedralFreqData_gap (n : ℕ) (hn : 2 ≤ n) (a b : Fin n) (hne : a ≠ b) (h : (dihedralFreqData n a).1 = (dihedralFreqData n b).1) : dihedralFreqI n hn a = dihedralFreqI n hn b + (dihedralParam n : ℕ) ∨ dihedralFreqI n hn b = dihedralFreqI n hn a + (dihedralParam n : ℕ) := by
  let z (a : Fin n) : ℤ := if a.val < n % 2 then (n * dihedralParam n / 2 : ℕ) else
    if (a.val - n % 2) % 2 = 0 then dihedralFreqBase n ((a.val - n % 2) / 2)
    else -(dihedralFreqBase n ((a.val - n % 2) / 2) : ℤ)
  have hz (a : Fin n) : (z a : ZMod (n * dihedralParam n)) = dihedralFreqI n hn a := by
    simp only [z, dihedralFreqI]
    split_ifs <;> simp only [Int.cast_natCast, Int.cast_neg]
  suffices hi : z a = z b + (dihedralParam n : ℤ) ∨
      z b = z a + (dihedralParam n : ℤ) by
    rcases hi with hi | hi
    · left
      simpa only [Int.cast_add, Int.cast_natCast, hz] using
        congrArg (fun t : ℤ => (t : ZMod (n * dihedralParam n))) hi
    · right
      simpa only [Int.cast_add, Int.cast_natCast, hz] using
        congrArg (fun t : ℤ => (t : ZMod (n * dihedralParam n))) hi
  have ha := a.isLt
  have hb := b.isLt
  have hab : a.val ≠ b.val := fun h => hne (Fin.ext h)
  have hm := dihedralParam_ge_two n hn
  by_cases he : Even n
  · have hr := two_mul_dihedralParam_of_even he
    have hnmod := Nat.even_iff.mp he
    by_cases hme : Even (dihedralParam n)
    · have hmod := Nat.even_iff.mp hme
      rcases Nat.mod_two_eq_zero_or_one ((a.val / 2 - 1)) with hla | hla <;>
        rcases Nat.mod_two_eq_zero_or_one ((b.val / 2 - 1)) with hlb | hlb <;>
        simp only [dihedralFreqData, z, dihedralFreqBase, he, hme, hnmod,
          Nat.sub_zero, not_lt_zero, ↓reduceIte, true_and, hla, hlb,
          Nat.zero_mul, Nat.one_mul] at h ⊢ <;>
        split_ifs at h ⊢ <;> omega
    · rcases Nat.mod_two_eq_zero_or_one (a.val / 2) with hla | hla <;>
        rcases Nat.mod_two_eq_zero_or_one (b.val / 2) with hlb | hlb <;>
        simp only [dihedralFreqData, z, dihedralFreqBase, he, hme, hnmod,
          Nat.sub_zero, not_lt_zero, ↓reduceIte, true_and, false_and, hla, hlb,
          Nat.zero_mul, Nat.one_mul] at h ⊢ <;>
        split_ifs at h ⊢ <;> omega
  · have hnmod : n % 2 = 1 := by rw [Nat.even_iff] at he; omega
    have hcap : n / 2 ≤ 2 * (dihedralParam n / 2 - 1) := by
      simp only [dihedralParam, ite_eq_right he]
      omega
    have hp : 0 < dihedralParam n / 2 - 1 := by omega
    have hqa : (a.val - 1) / 2 / (dihedralParam n / 2 - 1) < 2 :=
      (Nat.div_lt_iff_lt_mul hp).mpr (by omega)
    have hqb : (b.val - 1) / 2 / (dihedralParam n / 2 - 1) < 2 :=
      (Nat.div_lt_iff_lt_mul hp).mpr (by omega)
    have hda := Nat.mod_add_div ((a.val - 1) / 2) (dihedralParam n / 2 - 1)
    have hdb := Nat.mod_add_div ((b.val - 1) / 2) (dihedralParam n / 2 - 1)
    have hra := Nat.mod_lt ((a.val - 1) / 2) hp
    have hrb := Nat.mod_lt ((b.val - 1) / 2) hp
    interval_cases hla : (a.val - 1) / 2 / (dihedralParam n / 2 - 1) <;>
      interval_cases hlb : (b.val - 1) / 2 / (dihedralParam n / 2 - 1) <;>
      simp only [Nat.mul_zero, Nat.mul_one, add_zero] at hda hdb <;>
      simp only [dihedralFreqData, z, dihedralFreqBase, he, hnmod, false_and,
        ↓reduceIte, hla, hlb, Nat.zero_mul, Nat.one_mul] at h ⊢ <;>
      split_ifs at h ⊢ <;> omega
/-- Each subgroup residue contains one frequency or two adjacent frequencies. -/ theorem dihedralFreqI_fiber (n : ℕ) (hn : 2 ≤ n) (a₀ : Fin n) : let ρ := ZMod.castHom (dvd_mul_left (dihedralParam n) n) (ZMod (dihedralParam n))
    (∀ a, ρ (dihedralFreqI n hn a) = ρ (dihedralFreqI n hn a₀) → a = a₀) ∨
    ∃ a₁, a₁ ≠ a₀ ∧
      (∀ a, ρ (dihedralFreqI n hn a) = ρ (dihedralFreqI n hn a₀) → a = a₀ ∨ a = a₁) ∧
      (dihedralFreqI n hn a₁ = dihedralFreqI n hn a₀ + (dihedralParam n : ℕ) ∨
        dihedralFreqI n hn a₀ = dihedralFreqI n hn a₁ + (dihedralParam n : ℕ)) := by
  classical
  let ρ := ZMod.castHom (dvd_mul_left (dihedralParam n) n) (ZMod (dihedralParam n))
  have hres (a b : Fin n) (h : ρ (dihedralFreqI n hn a) = ρ (dihedralFreqI n hn b)) :
      (dihedralFreqData n a).1 = (dihedralFreqData n b).1 := by
    rw [(dihedralFreqData_residue n hn a).2, (dihedralFreqData_residue n hn b).2] at h
    rwa [ZMod.natCast_eq_natCast_iff',
      Nat.mod_eq_of_lt (dihedralFreqData_residue n hn a).1,
      Nat.mod_eq_of_lt (dihedralFreqData_residue n hn b).1] at h
  by_cases hu : ∀ a, ρ (dihedralFreqI n hn a) = ρ (dihedralFreqI n hn a₀) → a = a₀
  · exact Or.inl hu
  · push Not at hu
    obtain ⟨a₁, h₁, hne⟩ := hu
    refine Or.inr ⟨a₁, hne, ?_, dihedralFreqData_gap n hn a₁ a₀ hne (hres _ _ h₁)⟩
    intro a ha
    have hlabel : (dihedralFreqData n a₁).2 ≠ (dihedralFreqData n a₀).2 := by
      intro he
      exact hne (dihedralFreqData_injective n hn (Prod.ext (hres _ _ h₁) he))
    by_cases hl : (dihedralFreqData n a).2 = (dihedralFreqData n a₀).2
    · exact Or.inl (dihedralFreqData_injective n hn (Prod.ext (hres _ _ ha) hl))
    · right
      apply dihedralFreqData_injective n hn
      apply Prod.ext ((hres _ _ ha).trans (hres _ _ h₁).symm)
      cases hla : (dihedralFreqData n a).2 <;>
        cases hl₀ : (dihedralFreqData n a₀).2 <;>
        cases hl₁ : (dihedralFreqData n a₁).2 <;> simp_all
/-- The subgroup embedding, bundled to expose its additive identities. -/ def dihedralSubgroup (n : ℕ) : ZMod n →+ ZMod (n * dihedralParam n) :=
  ZMod.lift n ⟨{ toFun := fun z : ℤ => (z : ZMod (n * dihedralParam n)) * dihedralParam n
                 map_zero' := by simp
                 map_add' := by intros; simp [add_mul] }, by
    simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk, Int.cast_natCast, ← Nat.cast_mul,
      ZMod.natCast_self]⟩
/-- The bundled embedding enumerates the second frequency family. -/ theorem dihedralSubgroup_fin (n : ℕ) [NeZero n] (j : Fin n) : dihedralSubgroup n (ZMod.finEquiv n j) = dihedralFreqJ n j := by
  have hv : (ZMod.finEquiv n j).val = j.val := by
    cases n with
    | zero => exact (NeZero.ne 0 rfl).elim
    | succ n => rfl
  have hj : ZMod.finEquiv n j = (j.val : ℤ) := by
    rw [Int.cast_natCast, ← hv, ZMod.natCast_zmod_val]
  rw [hj, dihedralSubgroup, ZMod.lift_coe]
  simp [dihedralFreqJ, Nat.cast_mul]
/-- Vanishing vertex sums force every coefficient in a frequency block to vanish. -/ theorem dihedral_incidence_independent (n : ℕ) (hn : 2 ≤ n) (T : Fin n → Fin n → Fin n → ℂ) (h₁ : ∀ a S, (∑ j, ∑ k, if dihedralFreqI n hn a + dihedralFreqJ n j + dihedralFreqJ n k = S then T k a j else 0) = 0) (h₂ : ∀ j S, (∑ a, ∑ k, if dihedralFreqI n hn a + dihedralFreqJ n j + dihedralFreqJ n k = S then T k a j else 0) = 0) (h₃ : ∀ k S, (∑ a, ∑ j, if dihedralFreqI n hn a + dihedralFreqJ n j + dihedralFreqJ n k = S then T k a j else 0) = 0) : T = 0 := by
  classical
  let : NeZero n := ⟨by omega⟩
  let I := dihedralFreqI n hn
  let J := dihedralFreqJ n
  let e := ZMod.finEquiv n
  let g := dihedralSubgroup n
  have hJ := dihedralFreqJ_injective n hn
  have hg (x : ZMod n) : g x = J (e.symm x) := by
    simpa only [e, g, J, RingEquiv.apply_symm_apply] using dihedralSubgroup_fin n (e.symm x)
  have hg1 : g 1 = (dihedralParam n : ℕ) := by
    rw [show (1 : ZMod n) = ((1 : ℤ) : ZMod n) by simp]
    change dihedralSubgroup n ((1 : ℤ) : ZMod n) = _
    rw [dihedralSubgroup, ZMod.lift_coe]
    simp
  have sk (a j k : Fin n) (S : ZMod (n * dihedralParam n))
      (hs : I a + J j + J k = S) :
      (∑ l, if I a + J j + J l = S then T l a j else 0) = T k a j := by
    have hc (l : Fin n) : I a + J j + J l = S ↔ l = k := by
      rw [← hs, add_left_cancel_iff]
      exact hJ.eq_iff
    simp_rw [hc]
    simp
  have sj (a j k : Fin n) (S : ZMod (n * dihedralParam n))
      (hs : I a + J j + J k = S) :
      (∑ l, if I a + J l + J k = S then T k a l else 0) = T k a j := by
    have hc (l : Fin n) : I a + J l + J k = S ↔ l = j := by
      rw [← hs, add_right_cancel_iff, add_left_cancel_iff]
      exact hJ.eq_iff
    simp_rw [hc]
    simp
  have pair (a b : Fin n) (hab : a ≠ b) (hgap : I b = I a + g 1)
      (S : ZMod (n * dihedralParam n)) (c : ZMod n) (hc : I a + g c = S)
      (hf : ∀ d j k, I d + J j + J k = S → d = a ∨ d = b) :
      (∀ x, T (e.symm (c - x)) a (e.symm x) = 0) ∧
      (∀ x, T (e.symm (c - 1 - x)) b (e.symm x) = 0) := by
    let u (x : ZMod n) := T (e.symm (c - x)) a (e.symm x)
    let v (x : ZMod n) := T (e.symm (c - 1 - x)) b (e.symm x)
    have hu (x : ZMod n) : I a + J (e.symm x) + J (e.symm (c - x)) = S := by
      rw [← hg, ← hg, map_sub, ← hc]
      abel
    have hv (x : ZMod n) : I b + J (e.symm x) + J (e.symm (c - 1 - x)) = S := by
      rw [hgap, ← hg, ← hg, map_sub, map_sub, ← hc]
      abel
    have sumPair (f : Fin n → ℂ) (hf : ∀ d, d ≠ a → d ≠ b → f d = 0) :
        ∑ d, f d = f a + f b := by
      rw [← Finset.sum_pair hab]
      symm
      apply Finset.sum_subset (Finset.subset_univ _)
      intro d _ hd
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hd
      exact hf d hd.1 hd.2
    have row (x : ZMod n) : u x + v x = 0 := by
      have hs := h₂ (e.symm x) S
      change (∑ d, ∑ k, if I d + J (e.symm x) + J k = S then T k d (e.symm x) else 0) = 0 at hs
      rw [sumPair _ (by
        intro d hda hdb
        apply Finset.sum_eq_zero
        intro k _
        split_ifs with heq
        · exact False.elim ((hf d _ _ heq).elim hda hdb)
        · rfl), sk _ _ _ _ (hu x), sk _ _ _ _ (hv x)] at hs
      exact hs
    have col (x : ZMod n) : u (x + 1) + v x = 0 := by
      have hu' : I a + J (e.symm (x + 1)) + J (e.symm (c - 1 - x)) = S := by
        simpa only [show c - (x + 1) = c - 1 - x by abel] using hu (x + 1)
      have hs := h₃ (e.symm (c - 1 - x)) S
      change (∑ d, ∑ j, if I d + J j + J (e.symm (c - 1 - x)) = S then T (e.symm (c - 1 - x)) d j else 0) = 0 at hs
      rw [sumPair _ (by
        intro d hda hdb
        apply Finset.sum_eq_zero
        intro j _
        split_ifs with heq
        · exact False.elim ((hf d _ _ heq).elim hda hdb)
        · rfl), sj _ _ _ _ hu', sj _ _ _ _ (hv x)] at hs
      simpa only [u, v, show c - (x + 1) = c - 1 - x by abel] using hs
    have su : ∑ x, u x = 0 := by
      have hs := h₁ a S
      change (∑ j, ∑ k, if I a + J j + J k = S then T k a j else 0) = 0 at hs
      rw [← e.toEquiv.symm.sum_comp] at hs
      have hslice (x : ZMod n) :
          (∑ k, if I a + J (e.symm x) + J k = S then T k a (e.symm x) else 0) = u x :=
        sk _ _ _ _ (hu x)
      calc
        ∑ x, u x = ∑ x : ZMod n, ∑ k, if I a + J (e.symm x) + J k = S
            then T k a (e.symm x) else 0 := by
          apply Finset.sum_congr rfl
          intro x _
          exact (hslice x).symm
        _ = 0 := hs
    obtain ⟨hu0, hv0⟩ := cyclic_two_matchings_independent
      (Nat.cast_ne_zero.mpr (NeZero.ne n)) u v row col su
    exact ⟨fun x => congrFun hu0 x, fun x => congrFun hv0 x⟩
  ext k₀ a₀ j₀
  let S := I a₀ + J j₀ + J k₀
  let ρ := ZMod.castHom (dvd_mul_left (dihedralParam n) n) (ZMod (dihedralParam n))
  have hf (d j k : Fin n) (heq : I d + J j + J k = S) : ρ (I d) = ρ (I a₀) := by
    simpa [ρ, J, dihedralFreqJ, S] using congrArg ρ heq
  rcases dihedralFreqI_fiber n hn a₀ with hu | ⟨a₁, hne, htwo, hgap⟩
  · have hs := h₂ j₀ S
    change (∑ d, ∑ k, if I d + J j₀ + J k = S then T k d j₀ else 0) = 0 at hs
    have he : (∑ d, ∑ k, if I d + J j₀ + J k = S then T k d j₀ else 0) =
        ∑ k, if I a₀ + J j₀ + J k = S then T k a₀ j₀ else 0 := by
      apply Finset.sum_eq_single a₀
      · intro d _ hd
        apply Finset.sum_eq_zero
        intro k _
        split_ifs with h
        · exact False.elim (hd (hu d (hf _ _ _ h)))
        · rfl
      · simp
    rw [he, sk _ _ _ _ rfl] at hs
    exact hs
  · have hc : I a₀ + g (e j₀ + e k₀) = S := by
      rw [map_add, dihedralSubgroup_fin, dihedralSubgroup_fin]
      simp only [S, J, add_assoc]
    rcases hgap with hgap | hgap
    · obtain ⟨hz, _⟩ := pair a₀ a₁ hne.symm (by simpa only [hg1] using hgap)
        S (e j₀ + e k₀) hc (fun d j k h => htwo d (hf d j k h))
      simpa using hz (e j₀)
    · have hc' : I a₁ + g (e j₀ + e k₀ + 1) = S := by
        rw [map_add, hg1, ← hc]
        change I a₀ = I a₁ + (dihedralParam n : ℕ) at hgap
        rw [hgap]
        abel
      obtain ⟨_, hz⟩ := pair a₁ a₀ hne (by simpa only [hg1] using hgap)
        S (e j₀ + e k₀ + 1) hc' (fun d j k h => (htwo d (hf d j k h)).symm)
      simpa using hz (e j₀)
/-- The differential at the explicit Fourier point is onto. -/ theorem dihedralComplexFactors_surjective (n : ℕ) (hn : 2 ≤ n) : Function.Surjective (addMapDeriv (dihedralComplexFactors n hn)) := by
  classical
  let : NeZero (n * dihedralParam n) :=
    ⟨Nat.ne_of_gt (Nat.mul_pos (by omega) (by have := dihedralParam_ge_two n hn; omega))⟩
  apply dihedral_surjective_of_dual (addMapDerivLin (dihedralComplexFactors n hn))
  intro φ hφ
  let B (k a j : Fin n) : Tensor3 ℂ n n n :=
    fun k' a' j' => if k' = k ∧ a' = a ∧ j' = j then 1 else 0
  let T (k a j : Fin n) := φ (B k a j)
  have expand (U : Tensor3 ℂ n n n) : φ U = ∑ k, ∑ a, ∑ j, U k a j * T k a j := by
    have hu : U = ∑ k, ∑ a, ∑ j, U k a j • B k a j := by
      ext k a j
      simp only [Finset.sum_apply, Matrix.sum_apply, Pi.smul_apply, Matrix.smul_apply, smul_eq_mul]
      change U k a j = ∑ x, ∑ y, ∑ z, U x y z *
        (if k = x ∧ a = y ∧ j = z then 1 else 0)
      simp [ite_and, mul_ite]
    conv_lhs => rw [hu]
    simp [T, smul_eq_mul]
  let I := dihedralFreqI n hn
  let J := dihedralFreqJ n
  let e := ZMod.finEquiv (n * dihedralParam n)
  have ha (a : Fin n) (t : ZMod (n * dihedralParam n)) :
      ∑ j, ∑ k, T k a j * ZMod.stdAddChar ((I a + J j + J k) * t) = 0 := by
    let d : FactorSpace ℂ n n n (n * dihedralParam n) :=
      (fun s a' => if s = e.symm t ∧ a' = a then ZMod.stdAddChar (I a * t) else 0, 0, 0)
    have hd : addMapDerivLin (dihedralComplexFactors n hn) d =
        fun k a' j => if a' = a then ZMod.stdAddChar ((I a + J j + J k) * t) else 0 := by
      ext k a' j
      change addMapDeriv (dihedralComplexFactors n hn) d k a' j = _
      rw [addMapDeriv_apply]
      dsimp only [d, dihedralComplexFactors, dihedralFourierFactors]
      simp [ite_and, ite_mul, e]
      simp only [J, add_mul, AddChar.map_add_eq_mul]
    have hs := hφ d
    rw [expand] at hs
    rw [hd] at hs
    simp [ite_mul, Finset.sum_ite_irrel] at hs
    rw [Finset.sum_comm] at hs
    simpa only [mul_comm] using hs
  have hb (j : Fin n) (t : ZMod (n * dihedralParam n)) :
      ∑ a, ∑ k, T k a j * ZMod.stdAddChar ((I a + J j + J k) * t) = 0 := by
    let d : FactorSpace ℂ n n n (n * dihedralParam n) :=
      (0, fun s j' => if s = e.symm t ∧ j' = j then ZMod.stdAddChar (J j * t) else 0, 0)
    have hd : addMapDerivLin (dihedralComplexFactors n hn) d =
        fun k a j' => if j' = j then ZMod.stdAddChar ((I a + J j + J k) * t) else 0 := by
      ext k a j'
      change addMapDeriv (dihedralComplexFactors n hn) d k a j' = _
      rw [addMapDeriv_apply]
      dsimp only [d, dihedralComplexFactors, dihedralFourierFactors]
      simp [ite_and, mul_ite, ite_mul, e]
      simp only [I, J, add_mul, AddChar.map_add_eq_mul]
    have hs := hφ d
    rw [expand, hd] at hs
    simp [ite_mul] at hs
    rw [Finset.sum_comm] at hs
    simpa only [mul_comm] using hs
  have hc (k : Fin n) (t : ZMod (n * dihedralParam n)) :
      ∑ a, ∑ j, T k a j * ZMod.stdAddChar ((I a + J j + J k) * t) = 0 := by
    let d : FactorSpace ℂ n n n (n * dihedralParam n) :=
      (0, 0, fun s k' => if s = e.symm t ∧ k' = k then ZMod.stdAddChar (J k * t) else 0)
    have hd : addMapDerivLin (dihedralComplexFactors n hn) d =
        fun k' a j => if k' = k then ZMod.stdAddChar ((I a + J j + J k) * t) else 0 := by
      ext k' a j
      change addMapDeriv (dihedralComplexFactors n hn) d k' a j = _
      rw [addMapDeriv_apply]
      dsimp only [d, dihedralComplexFactors, dihedralFourierFactors]
      simp [ite_and, mul_ite, e]
      simp only [I, J, add_mul, AddChar.map_add_eq_mul]
    have hs := hφ d
    rw [expand, hd] at hs
    simpa [ite_mul, Finset.sum_ite_irrel, mul_comm] using hs
  have ht : T = 0 := by
    apply dihedral_incidence_independent n hn T
    · intro a S
      simpa only [Fintype.sum_prod_type] using
        dihedral_fourier_fiber (fun p : Fin n × Fin n => I a + J p.1 + J p.2)
          (fun p => T p.2 a p.1) S (by
            intro t
            simpa only [Fintype.sum_prod_type] using ha a t)
    · intro j S
      simpa only [Fintype.sum_prod_type] using
        dihedral_fourier_fiber (fun p : Fin n × Fin n => I p.1 + J j + J p.2)
          (fun p => T p.2 p.1 j) S (by
            intro t
            simpa only [Fintype.sum_prod_type] using hb j t)
    · intro k S
      simpa only [Fintype.sum_prod_type] using
        dihedral_fourier_fiber (fun p : Fin n × Fin n => I p.1 + J p.2 + J k)
          (fun p => T k p.1 p.2) S (by
            intro t
            simpa only [Fintype.sum_prod_type] using hc k t)
  ext U
  simp [expand, ht]
/-- The dihedral construction gives a real regular decomposition of zero. -/ theorem exists_real_dihedralENTF_rdz (n : ℕ) (hn : 2 ≤ n) : ∃ x : FactorSpace ℝ n n n (n * dihedralParam n), addMap x = 0 ∧ Function.Surjective (addMapDeriv x) :=
  exists_real_dihedralENTF_rdz_of_surjective n hn (dihedralComplexFactors_surjective n hn)
/-- The dihedral bound over the real numbers. -/
theorem maxRankLe_real_dihedralENTF (n : ℕ) (hn : 2 ≤ n) : MaxRankLe ℝ n n n (n * dihedralParam n) := by
  obtain ⟨x, hz, hs⟩ := exists_real_dihedralENTF_rdz n hn
  exact maxRankLe_real_of_regularZeroDecomp x hz hs
/-- The dihedral bound over the complex numbers. -/
theorem maxRankLe_complex_dihedralENTF (n : ℕ) (hn : 2 ≤ n) : MaxRankLe ℂ n n n (n * dihedralParam n) := by
  obtain ⟨x, hz, hs⟩ := exists_real_dihedralENTF_rdz n hn
  exact maxRankLe_complex_of_real_regularZeroDecomp x hz hs
/-- The dihedral bound over every real closed field. -/
theorem maxRankLe_realClosed_dihedralENTF (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) (hn : 2 ≤ n) : MaxRankLe R n n n (n * dihedralParam n) := by
  obtain ⟨x, hz, hs⟩ := exists_real_dihedralENTF_rdz n hn
  exact maxRankLe_realClosed_of_regularZeroDecomp R x hz hs
end MaxrankRdzAsymptotics
