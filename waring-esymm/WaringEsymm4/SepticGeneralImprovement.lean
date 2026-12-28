module

public import WaringEsymm4.KruskalKatonaColonBounds

/-!
# W42: row growth and the infinite-range septic numerical obstruction

The row estimate is unconditional. The final obstruction takes W20's
missing-family inequality as an explicit hypothesis; it does not assert a
new extraction theorem for border-apolar ideals.
-/

@[expose] public section
namespace WaringEsymm4

/-- Kruskal–Katona triangle count, in the two-term binomial expansion. -/
def T_kruskal (e : ℕ) : ℕ := kk2 e

/-- Capacity of the four single-repeated-variable quintic types in a row. -/
def rowQuinticCap (p l e : ℕ) : ℕ :=
  p * (1 + l) + min e (Nat.choose l 2) + T_kruskal e

private theorem c2 (n : ℕ) :
    (Nat.choose n 2 : ℚ) = (n : ℚ) * (n - 1) / 2 := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [Nat.choose_succ_succ, Nat.choose_one_right]
    push_cast
    rw [ih]
    ring

private theorem c3 (n : ℕ) :
    (Nat.choose n 3 : ℚ) = (n : ℚ) * (n - 1) * (n - 2) / 6 := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [Nat.choose_succ_succ]
    push_cast
    rw [c2, ih]
    ring

private theorem c4 (n : ℕ) :
    (Nat.choose n 4 : ℚ) = (n : ℚ) * (n - 1) * (n - 2) * (n - 3) / 24 := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [Nat.choose_succ_succ]
    push_cast
    rw [c3, ih]
    ring

/-- The binomial expansion used by `T_kruskal`. -/
theorem T_kruskal_decomp {e q b : ℕ} (hb : b < q)
    (he : e = Nat.choose q 2 + b) :
    T_kruskal e = Nat.choose q 3 + Nat.choose b 2 :=
  kk2_eq_of_decomp hb he

private theorem top_spec (e : ℕ) :
    1 ≤ kk2Top e ∧ Nat.choose (kk2Top e) 2 ≤ e ∧
      e < Nat.choose (kk2Top e + 1) 2 := by
  let S := (Finset.range (e + 2)).filter fun a => Nat.choose a 2 ≤ e
  have hm : kk2Top e ∈ S := Finset.max'_mem S _
  have h1 : 1 ∈ S := by simp [S]
  have hge : 1 ≤ kk2Top e := Finset.le_max' S 1 h1
  have hle := (Finset.mem_filter.mp hm).2
  refine ⟨hge, hle, ?_⟩
  by_contra hn
  have hc : Nat.choose (kk2Top e + 1) 2 ≤ e := by omega
  have hr : kk2Top e + 1 < e + 2 := by
    have hh := c2 (kk2Top e + 1)
    push_cast at hh
    have hh' : (Nat.choose (kk2Top e + 1) 2 : ℚ) ≤ e := by exact_mod_cast hc
    have hhge : (1 : ℚ) ≤ kk2Top e := by exact_mod_cast hge
    have : (kk2Top e : ℚ) < e + 1 := by nlinarith
    have : kk2Top e < e + 1 := by exact_mod_cast this
    omega
  have hmem : kk2Top e + 1 ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hr, hc⟩
  have := Finset.le_max' S _ hmem
  change kk2Top e + 1 ≤ kk2Top e at this
  omega

-- A quadratic lies below its endpoint chord.
private theorem quadratic_interval (A B C L x : ℚ)
    (hA : 0 ≤ A) (hL : 0 < L) (hx : 0 ≤ x) (hxL : x ≤ L)
    (h0 : C ≤ 0) (h1 : A * L^2 + B * L + C ≤ 0) :
    A * x^2 + B * x + C ≤ 0 := by
  have hcurve := mul_nonneg hA (mul_nonneg hx (sub_nonneg.mpr hxL))
  have he := mul_nonpos_of_nonneg_of_nonpos hx h1
  have hz := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hxL) h0
  nlinarith

-- The analogous chord certificate on a triangle with vertices (0,0),(R,0),(0,R).
private theorem quadratic_triangle (A B C D R x y : ℚ)
    (hA : 0 ≤ A) (hR : 0 < R) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxy : x + y ≤ R) (h0 : D ≤ 0)
    (h1 : A * R^2 + B * R + D ≤ 0)
    (h2 : A * R^2 + C * R + D ≤ 0) :
    A * (x^2 + y^2) + B * x + C * y + D ≤ 0 := by
  have hxR : x ≤ R := by linarith
  have hyR : y ≤ R := by linarith
  have hc1 := mul_nonneg hA (mul_nonneg hx (sub_nonneg.mpr hxR))
  have hc2 := mul_nonneg hA (mul_nonneg hy (sub_nonneg.mpr hyR))
  have he1 := mul_nonpos_of_nonneg_of_nonpos hx h1
  have he2 := mul_nonpos_of_nonneg_of_nonpos hy h2
  have he0 := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hxy) h0
  nlinarith


private theorem triangle_slope {e Q : ℕ} (hQ : 2 ≤ Q)
    (he : e ≤ Nat.choose Q 2) :
    3 * (T_kruskal e : ℚ) ≤ ((Q : ℚ) - 2) * e := by
  obtain ⟨hq, hlow, hhigh⟩ := top_spec e
  let q := kk2Top e
  let b := e - Nat.choose q 2
  have heb : e = Nat.choose q 2 + b := by dsimp [b, q]; omega
  have hb : b < q := by
    have hs : Nat.choose (q + 1) 2 = Nat.choose q 2 + q := by
      rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]
    change e < Nat.choose (q + 1) 2 at hhigh
    omega
  have hqQ : q ≤ Q := by
    by_contra hn
    have hm := Nat.choose_le_choose 2 (show Q + 1 ≤ q by omega)
    have hs : Nat.choose (Q + 1) 2 = Nat.choose Q 2 + Q := by
      rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]
    omega
  have ht := T_kruskal_decomp hb heb
  rcases hqQ.eq_or_lt with hh | hh
  · have hb0 : b = 0 := by rw [hh] at heb; omega
    rw [ht, hb0]
    simp only [Nat.choose_zero_succ, add_zero]
    rw [hh, c3]
    have heq : e = Nat.choose Q 2 := by rw [hh] at heb; omega
    rw [heq, c2]
    ring_nf
    rfl
  · have hqq : (q : ℚ) + 1 ≤ Q := by exact_mod_cast hh
    have hq1 : (1 : ℚ) ≤ q := by exact_mod_cast hq
    have hbq : (b : ℚ) ≤ q := by exact_mod_cast hb.le
    have hid : 2 * (((q : ℚ) - 1) * e - 3 * T_kruskal e) =
        ((q : ℚ) - b) * (q - 1 + 3 * b) := by
      rw [ht, heb]
      push_cast
      rw [c2, c3, c2]
      ring
    have hp := mul_nonneg (sub_nonneg.mpr hbq) (show (0 : ℚ) ≤ q - 1 + 3 * b by positivity)
    have hm := mul_nonneg (show (0 : ℚ) ≤ Q - 2 - (q - 1) by linarith)
      (show (0 : ℚ) ≤ e by positivity)
    nlinarith

/-- The first-case quadratic in W42 §2. -/
def septicPhi (n p l : ℚ) : ℚ :=
  3 * l * (l - 1) / 2 - (2*n-5)*l + p*(6*l-2*n+11)

/-- The second-case quadratic, before restriction to its three vertices. -/
def septicPsi (n p b l : ℚ) : ℚ :=
  -3*(n-2)*(n-3)/2 + 3*b*(b-1) + 3*l*(l-1) +
    6*p*(1+l) - (2*n-5)*(b+l+p)

/-- All ten exact endpoint certificates, in `z = n - 14`.
The rational coefficients are those of W42 §2 and Audit #58. -/
theorem septic_endpoint_certificates (z : ℚ) :
    -septicPhi (14+z) 0 0 = 0 ∧
    -septicPhi (14+z) 0 (13+z) = 65+23*z/2+z^2/2 ∧
    -septicPhi (14+z) 1 0 = 17+2*z ∧
    -septicPhi (14+z) 1 (13+z) = 4+15*z/2+z^2/2 ∧
    -septicPsi (14+z) 0 1 0 = 221+73*z/2+3*z^2/2 ∧
    -septicPsi (14+z) 0 (11+z) 0 = 121+33*z/2+z^2/2 ∧
    -septicPsi (14+z) 0 1 (10+z) = 181+45*z/2+z^2/2 ∧
    -septicPsi (14+z) 1 1 0 = 238+77*z/2+3*z^2/2 ∧
    -septicPsi (14+z) 1 (10+z) 0 = 175+45*z/2+z^2/2 ∧
    -septicPsi (14+z) 1 1 (9+z) = 175+45*z/2+z^2/2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    dsimp [septicPhi, septicPsi] <;> ring

private theorem phi_nonpos (n l : ℚ) (p : ℕ) (hn : 14 ≤ n)
    (hp : p ≤ 1) (hl : 0 ≤ l) (hln : l ≤ n-1) : septicPhi n p l ≤ 0 := by
  have hz : 0 ≤ n-14 := by linarith
  have hc := septic_endpoint_certificates (n-14)
  rcases hc with ⟨h00, h01, h10, h11, _⟩
  have he : 14+(n-14) = n := by ring
  have he' : 13+(n-14) = n-1 := by ring
  simp only [he, he'] at h00 h01 h10 h11
  interval_cases p
  · have ht := quadratic_interval (3/2) (- (2*n-5) - 3/2 + 6*0)
      (0*(-2*n+11)) (n-1) l (by norm_num) (by linarith) hl hln
      (by dsimp [septicPhi] at h00; nlinarith)
      (by dsimp [septicPhi] at h01; nlinarith [sq_nonneg (n-14)])
    convert ht using 1; dsimp [septicPhi]; norm_num; ring
  · have ht := quadratic_interval (3/2) (- (2*n-5) - 3/2 + 6*1)
      (1*(-2*n+11)) (n-1) l (by norm_num) (by linarith) hl hln
      (by dsimp [septicPhi] at h10; nlinarith)
      (by dsimp [septicPhi] at h11; nlinarith [sq_nonneg (n-14)])
    convert ht using 1; dsimp [septicPhi]; norm_num; ring

private theorem psi_nonpos (n b l : ℚ) (p : ℕ) (hn : 14 ≤ n)
    (hp : p ≤ 1) (hb : 1 ≤ b) (hl : 0 ≤ l) (hs : b+l+p ≤ n-3) :
    septicPsi n p b l ≤ 0 := by
  have hc := septic_endpoint_certificates (n-14)
  rcases hc with ⟨_, _, _, _, h00, h01, h02, h10, h11, h12⟩
  have he : 14+(n-14) = n := by ring
  have he1 : 11+(n-14) = n-3 := by ring
  have he2 : 10+(n-14) = n-4 := by ring
  have he3 : 9+(n-14) = n-5 := by ring
  simp only [he, he1, he2, he3] at h00 h01 h02 h10 h11 h12
  have hz : 0 ≤ n-14 := by linarith
  have hsquare := sq_nonneg (n-14)
  interval_cases p
  · have hv0 : septicPsi n 0 1 0 ≤ 0 := by nlinarith [h00]
    have hv1 : septicPsi n 0 (n-3-0) 0 ≤ 0 := by
      norm_num at *
      nlinarith [h01]
    have hv2 : septicPsi n 0 1 (n-4-0) ≤ 0 := by
      norm_num at *
      nlinarith [h02]
    have ht := quadratic_triangle 3 (3-(2*n-5)) (-3+6*0-(2*n-5))
      (septicPsi n 0 1 0) (n-4-0) (b-1) l (by norm_num)
      (by linarith) (by linarith) hl (by norm_num at hs; linarith)
      hv0 (by dsimp [septicPsi] at *; nlinarith [hv1])
      (by dsimp [septicPsi] at *; nlinarith [hv2])
    convert ht using 1; dsimp [septicPsi]; norm_num; ring
  · have hv0 : septicPsi n 1 1 0 ≤ 0 := by nlinarith [h10]
    have hv1 : septicPsi n 1 (n-3-1) 0 ≤ 0 := by
      have he4 : n-3-1 = n-4 := by ring
      rw [he4]
      nlinarith only [h11, hz, hsquare]
    have hv2 : septicPsi n 1 1 (n-4-1) ≤ 0 := by
      have he5 : n-4-1 = n-5 := by ring
      rw [he5]
      nlinarith only [h12, hz, hsquare]
    have ht := quadratic_triangle 3 (3-(2*n-5)) (-3+6*1-(2*n-5))
      (septicPsi n 1 1 0) (n-4-1) (b-1) l (by norm_num)
      (by linarith) (by linarith) hl (by norm_num at hs; linarith)
      hv0 (by dsimp [septicPsi] at *; nlinarith [hv1])
      (by dsimp [septicPsi] at *; nlinarith [hv2])
    convert ht using 1; dsimp [septicPsi]; norm_num; ring


/-- W42's quartic-to-quintic row growth lemma, including loops and higher powers. -/
theorem septic_row_growth_bound {n p l e : ℕ} (hn : 14 ≤ n) (hp : p ≤ 1)
    (hl : l ≤ n-1) (_he : e ≤ Nat.choose (n-1) 2)
    (ha : p+l+e ≤ n*(n-3)/2) :
    6 * rowQuinticCap p l e ≤ (2*n-5)*(p+l+e) := by
  have hnq : (14 : ℚ) ≤ n := by exact_mod_cast hn
  have hlq : (l : ℚ) ≤ (n : ℚ)-1 := by
    have : l+1 ≤ n := by omega
    have h : (l : ℚ)+1 ≤ n := by exact_mod_cast this
    linarith
  have hab : 2*(p+l+e) ≤ n*(n-3) := by omega
  have haq : 2*((p : ℚ)+l+e) ≤ (n : ℚ)*(n-3) := by
    have hh : (2*(p+l+e) : ℚ) ≤ (n : ℚ)*(n-3 : ℕ) := by exact_mod_cast hab
    simpa only [Nat.cast_sub (show 3 ≤ n by omega), Nat.cast_ofNat] using hh
  have hm1 : (min e (Nat.choose l 2) : ℚ) ≤ e := by exact_mod_cast min_le_left e (Nat.choose l 2)
  have hm2 : (min e (Nat.choose l 2) : ℚ) ≤ (l : ℚ)*(l-1)/2 := by
    simpa only [c2] using (show (min e (Nat.choose l 2) : ℚ) ≤ Nat.choose l 2 by exact_mod_cast min_le_right e (Nat.choose l 2))
  have hr : 6*((p : ℚ)*(1+l)+(min e (Nat.choose l 2) : ℚ)+T_kruskal e) ≤
      (2*(n : ℚ)-5)*(p+l+e) := by
    by_cases hc : e ≤ Nat.choose (n-2) 2
    · have ht := triangle_slope (show 2 ≤ n-2 by omega) hc
      rw [Nat.cast_sub (show 2 ≤ n by omega)] at ht
      norm_num at ht
      have hf := phi_nonpos n l p hnq hp (by positivity) hlq
      dsimp [septicPhi] at hf
      nlinarith only [ht, hf, hm1, hm2]
    · let b := e - Nat.choose (n-2) 2
      have hb : 1 ≤ b := by dsimp [b]; omega
      have heb : e = Nat.choose (n-2) 2 + b := by dsimp [b]; omega
      have heq : (e : ℚ) = ((n : ℚ)-2)*(n-3)/2+b := by
        rw [heb, Nat.cast_add, c2, Nat.cast_sub (show 2 ≤ n by omega)]
        push_cast
        ring
      have hs : (b : ℚ)+l+p ≤ (n : ℚ)-3 := by nlinarith only [haq, heq]
      have hbq : b < n-2 := by
        have : (b : ℚ) < (n : ℚ)-2 := by
          have : (0 : ℚ) ≤ l+p := by positivity
          linarith
        have : b+2 < n := by exact_mod_cast (show (b : ℚ)+2 < n by linarith)
        omega
      have ht := T_kruskal_decomp hbq heb
      have htq : (T_kruskal e : ℚ) =
          ((n : ℚ)-2)*(n-3)*(n-4)/6+(b : ℚ)*(b-1)/2 := by
        rw [ht, Nat.cast_add, c3, c2, Nat.cast_sub (show 2 ≤ n by omega)]
        push_cast
        ring
      have hf := psi_nonpos n b l p hnq hp (by exact_mod_cast hb) (by positivity) hs
      dsimp [septicPsi] at hf
      nlinarith only [hf, htq, heq, hm2]
  apply (Nat.cast_le (α := ℚ)).mp
  unfold rowQuinticCap
  push_cast
  rw [Nat.cast_sub (show 5 ≤ 2*n by omega)]
  push_cast
  exact hr

private theorem global_quintic_of_three {n m h M5_single X : ℕ} (hn : 3 ≤ n)
    (hh : h ≤ m) (_hm : m ≤ n*(n-3)/2)
    (hs : 6*M5_single ≤ (2*n-5)*(m-h))
    (hX : X ≤ min (n*h) (m-h)) :
    6*(n+1)*(M5_single+X) ≤ n*(2*n+1)*m := by
  have hx1 : X ≤ n*h := hX.trans (min_le_left _ _)
  have hx2 : X ≤ m-h := hX.trans (min_le_right _ _)
  have hn5 : 5 ≤ 2*n := by omega
  have hs' : 6*M5_single ≤ (2*n)*(m-h)-5*(m-h) := by
    rw [Nat.sub_mul] at hs
    exact hs
  have hsm : 6*M5_single + 5*(m-h) ≤ 2*n*(m-h) := by
    have := Nat.mul_le_mul_right (m-h) hn5
    omega
  have hsum : m-h+h = m := Nat.sub_add_cancel hh
  have h1 := Nat.mul_le_mul_left (n+1) hsm
  have h2 := Nat.mul_le_mul_left (4*n+5) hx2
  have h3 := Nat.mul_le_mul_left (2*n+1) hx1
  have h4 := congrArg (fun t => n*(2*n+1)*t) hsum
  nlinarith only [h1, h2, h3, h4]


/-- W42 Eq. (6): the global quintic budget from the two mixed-square bounds.
The zero budgets for `n < 3` are included, so no lower bound on `n` is needed. -/
theorem septic_global_quintic_bound {n m h M5_single X : ℕ}
    (hh : h ≤ m) (hm : m ≤ n*(n-3)/2)
    (hs : 6*M5_single ≤ (2*n-5)*(m-h))
    (hX : X ≤ min (n*h) (m-h)) :
    6*(n+1)*(M5_single+X) ≤ n*(2*n+1)*m := by
  by_cases hn : 3 ≤ n
  · exact global_quintic_of_three hn hh hm hs hX
  · have hsmall : n < 3 := by omega
    have hm0 : m = 0 := by interval_cases n <;> norm_num at hm <;> omega
    subst m
    have hh0 : h = 0 := by omega
    subst h
    simp_all

/-- W20's threshold: the largest admissible `w` in `0 ≤ w ≤ n-4`.
Writing the test without natural subtraction also covers its zero branch. -/
def septicW (n : ℕ) : ℕ :=
  ((Finset.range (n+1)).filter fun w => w ≤ n-4 ∧
    Nat.choose (w+1) 4 ≤ Nat.choose (w+1) 3 + (1+n+Nat.choose n 2)).max'
      ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), by norm_num [Nat.choose]⟩⟩

/-- Polynomial expression for the positive branch of W20’s threshold test. -/
def septicThresholdPolynomial (w : ℚ) : ℚ := (w+1)*w*(w-1)*(w-6)/24

private theorem septicThresholdPolynomial_choose (w : ℕ) :
    septicThresholdPolynomial w = (Nat.choose (w+1) 4 : ℚ) - Nat.choose (w+1) 3 := by
  rw [c4, c3]
  push_cast
  dsimp [septicThresholdPolynomial]
  ring

private theorem septicThresholdPolynomial_mono {u v : ℚ} (hu : 14 ≤ u) (huv : u ≤ v) : septicThresholdPolynomial u ≤ septicThresholdPolynomial v := by
  dsimp [septicThresholdPolynomial]
  have hv0 : 0 ≤ v := by linarith
  have hv1 : 0 ≤ v-1 := by linarith
  have hvp : 0 ≤ (v+1)*v := mul_nonneg (by linarith) hv0
  have hvp' : 0 ≤ (v+1)*v*(v-1) := mul_nonneg hvp hv1
  gcongr <;> linarith

/-- Power-basis certificates for the first forbidden value in the three
residue classes. Their Newton coefficients are respectively
`[89,224,81,14,1]`, `[48,221,81,14,1]`, `[6,218,81,14,1]`. -/
theorem septic_residue_certificates (z : ℚ) :
    24*(septicThresholdPolynomial (14+z) - (1+(40+3*z)+(40+3*z)*(39+3*z)/2)) =
      2136+4510*z+815*z^2+50*z^3+z^4 ∧
    24*(septicThresholdPolynomial (14+z) - (1+(41+3*z)+(41+3*z)*(40+3*z)/2)) =
      1152+4438*z+815*z^2+50*z^3+z^4 ∧
    24*(septicThresholdPolynomial (14+z) - (1+(42+3*z)+(42+3*z)*(41+3*z)/2)) =
      144+4366*z+815*z^2+50*z^3+z^4 := by
  refine ⟨?_, ?_, ?_⟩ <;> dsimp [septicThresholdPolynomial] <;> ring

private theorem admissible_third {n w : ℕ} (hn : 40 ≤ n)
    (had : Nat.choose (w+1) 4 ≤ Nat.choose (w+1) 3 + (1+n+Nat.choose n 2)) :
    3*w ≤ n-1 := by
  by_contra hbad
  let z := (n-40)/3
  let r := (n-40)%3
  have hr : r < 3 := Nat.mod_lt _ (by decide)
  have hnr : n = 40+3*z+r := by dsimp [z, r]; omega
  have hw : 14+z ≤ w := by omega
  have hwq : (14 : ℚ)+z ≤ w := by exact_mod_cast hw
  have hm := septicThresholdPolynomial_mono (show (14 : ℚ) ≤ 14+z by
    have hz : (0 : ℚ) ≤ z := Nat.cast_nonneg z
    linarith) hwq
  have hc := septic_residue_certificates (z : ℚ)
  obtain ⟨hc0, hc1, hc2⟩ := hc
  have hadq : (Nat.choose (w+1) 4 : ℚ) ≤ Nat.choose (w+1) 3 + (1+n+Nat.choose n 2) := by exact_mod_cast had
  have hh : septicThresholdPolynomial w ≤ 1+(n : ℚ)+(n : ℚ)*(n-1)/2 := by
    rw [septicThresholdPolynomial_choose]
    rw [c2] at hadq
    linarith only [hadq]
  interval_cases r
  · have hnrep : n = 40+3*z := by omega
    have hnrepq : (n : ℚ) = 40+3*(z : ℚ) := by exact_mod_cast hnrep
    rw [hnrepq] at hh
    have hp : (0 : ℚ) < 2136+4510*(z : ℚ)+815*(z : ℚ)^2+50*(z : ℚ)^3+(z : ℚ)^4 := by positivity
    nlinarith only [hh, hm, hc0, hp]
  · have hnrep : n = 41+3*z := by omega
    have hnrepq : (n : ℚ) = 41+3*(z : ℚ) := by exact_mod_cast hnrep
    rw [hnrepq] at hh
    have hp : (0 : ℚ) < 1152+4438*(z : ℚ)+815*(z : ℚ)^2+50*(z : ℚ)^3+(z : ℚ)^4 := by positivity
    nlinarith only [hh, hm, hc1, hp]
  · have hnrep : n = 42+3*z := by omega
    have hnrepq : (n : ℚ) = 42+3*(z : ℚ) := by exact_mod_cast hnrep
    rw [hnrepq] at hh
    have hp : (0 : ℚ) < 144+4366*(z : ℚ)+815*(z : ℚ)^2+50*(z : ℚ)^3+(z : ℚ)^4 := by positivity
    nlinarith only [hh, hm, hc2, hp]

/-- The infinite-range W20 threshold estimate, for every `n ≥ 40`. -/
theorem septic_W_le_third {n : ℕ} (hn : 40 ≤ n) : 3*septicW n ≤ n-1 := by
  have hm := Finset.max'_mem
    ((Finset.range (n+1)).filter fun w => w ≤ n-4 ∧
      Nat.choose (w+1) 4 ≤ Nat.choose (w+1) 3 + (1+n+Nat.choose n 2))
    (show _ from ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), by norm_num [Nat.choose]⟩⟩)
  exact admissible_third hn (Finset.mem_filter.mp hm).2.2


private theorem budget_cast {n : ℕ} (hn : 3 ≤ n) :
    (n*(n-3)/2 : ℕ) = Nat.choose n 2 - n := by
  have hnq : (3 : ℚ) ≤ n := by exact_mod_cast hn
  have hc := c2 n
  have hcnq : (n : ℚ) ≤ Nat.choose n 2 := by nlinarith
  have hcn : n ≤ Nat.choose n 2 := by exact_mod_cast hcnq
  have heq : n*(n-3) = 2*(Nat.choose n 2-n) := by
    apply (Nat.cast_inj (R := ℚ)).mp
    push_cast
    rw [Nat.cast_sub hn, Nat.cast_sub hcn]
    push_cast
    nlinarith only [hc]
  rw [heq, Nat.mul_div_cancel_left _ (by decide : 0 < 2)]

private theorem budget_rational {n : ℕ} (hn : 3 ≤ n) :
    ((n*(n-3)/2 : ℕ) : ℚ) = (n : ℚ)*(n-3)/2 := by
  rw [budget_cast hn]
  have hc := c2 n
  have hnq : (3 : ℚ) ≤ n := by exact_mod_cast hn
  have hcnq : (n : ℚ) ≤ Nat.choose n 2 := by nlinarith
  rw [Nat.cast_sub (show n ≤ Nat.choose n 2 by exact_mod_cast hcnq), c2]
  ring

/-- Exact cleared-denominator gap in W42 §3. -/
theorem septic_gap_identity (n : ℚ) :
    12*(n+1)*(n*(n-1)*(n-2)/6 - n*(n-1)/2 + n*(n-3)/2) -
      n^2*(2*n+1)*(n-3) = n*(n^2-11*n-8) := by
  ring

/-- The numerical contradiction for every `n ≥ 40`. W20's missing-family
inequality and the global quintic budget are the two explicit inputs. -/
theorem septic_missing_family_contradiction {n m M5 : ℕ} (hn : 40 ≤ n)
    (hm : m ≤ n*(n-3)/2)
    (hmissing : Nat.choose n 3 - Nat.choose n 2 + n*(n-3)/2 ≤
      M5 + septicW n * (n*(n-3)/2-m))
    (hbudget : 6*(n+1)*M5 ≤ n*(2*n+1)*m) : False := by
  let c := n*(n-3)/2
  let d := Nat.choose n 3 - Nat.choose n 2
  have hnq : (40 : ℚ) ≤ n := by exact_mod_cast hn
  have h32 : Nat.choose n 2 ≤ Nat.choose n 3 := by
    have h2 := c2 n
    have h3 := c3 n
    apply (Nat.cast_le (α := ℚ)).mp
    nlinarith only [h2, h3, hnq, mul_nonneg (show (0 : ℚ) ≤ n by positivity)
      (show (0 : ℚ) ≤ (n : ℚ)-1 by linarith)]
  have hd : (d : ℚ) = (n : ℚ)*(n-1)*(n-2)/6-(n : ℚ)*(n-1)/2 := by
    dsimp [d]
    rw [Nat.cast_sub h32, c3, c2]
  have hc : (c : ℚ) = (n : ℚ)*(n-3)/2 := budget_rational (by omega)
  have hmc : m ≤ c := hm
  have hmq : (d : ℚ)+c ≤ M5+(septicW n : ℚ)*((c : ℚ)-m) := by
    have hh : d+c ≤ M5+septicW n*(c-m) := hmissing
    have hhq := (Nat.cast_le (α := ℚ)).mpr hh
    push_cast at hhq
    rw [Nat.cast_sub hmc] at hhq
    exact hhq
  have hbq : 6*((n : ℚ)+1)*M5 ≤ (n : ℚ)*(2*n+1)*m := by exact_mod_cast hbudget
  have hw := septic_W_le_third hn
  have hwq : 3*(septicW n : ℚ) ≤ (n : ℚ)-1 := by
    have hh : 3*septicW n+1 ≤ n := by omega
    have hhq : 3*(septicW n : ℚ)+1 ≤ n := by exact_mod_cast hh
    linarith
  have hwc : 6*((n : ℚ)+1)*septicW n ≤ (n : ℚ)*(2*n+1) := by
    have ht := mul_le_mul_of_nonneg_left hwq (show (0 : ℚ) ≤ 2*((n : ℚ)+1) by positivity)
    nlinarith only [ht, hnq]
  have hweight := mul_le_mul_of_nonneg_right hwc
    (show (0 : ℚ) ≤ (c : ℚ)-m by
      have hh : (m : ℚ) ≤ c := by exact_mod_cast hmc
      linarith)
  have hscaled := mul_le_mul_of_nonneg_left hmq
    (show (0 : ℚ) ≤ 6*((n : ℚ)+1) by positivity)
  have hupper : 6*((n : ℚ)+1)*((d : ℚ)+c) ≤ (n : ℚ)*(2*n+1)*c := by
    nlinarith only [hscaled, hweight, hbq]
  have hid := septic_gap_identity (n : ℚ)
  have hz : (0 : ℚ) ≤ (n : ℚ)-40 := by linarith
  have hpos : (0 : ℚ) < 1152+69*((n : ℚ)-40)+((n : ℚ)-40)^2 := by positivity
  have he : (n : ℚ)^2-11*n-8 = 1152+69*((n : ℚ)-40)+((n : ℚ)-40)^2 := by ring
  have hpoly : (0 : ℚ) < (n : ℚ)*((n : ℚ)^2-11*n-8) := by
    rw [he]
    exact mul_pos (by linarith) hpos
  rw [hd, hc] at hupper
  nlinarith only [hupper, hid, hpoly]


/-- The affine standards of W42 §5. `Fin 3` records exponents 0, 1, 2.
The first disjunct is the four-variable box; the second gives the three
isolated transverse linear monomials. -/
def septicCounterexampleO : Finset (Fin 7 → Fin 3) :=
  (Finset.univ.image fun a : Fin 4 → Fin 3 =>
    fun i : Fin 7 => if h : i.val < 4 then a ⟨i.val, h⟩ else 0) ∪
  (Finset.univ.image fun j : Fin 3 =>
    fun i : Fin 7 => if i.val = 4+j.val then 1 else 0)

private theorem mem_counterexample (a : Fin 7 → Fin 3) :
    a ∈ septicCounterexampleO ↔
    (∀ i, 4 ≤ i.val → a i = 0) ∨
      ∃ j : Fin 3, a = fun i => if i.val = 4+j.val then 1 else 0 := by
  simp only [septicCounterexampleO, Finset.mem_union, Finset.mem_image,
    Finset.mem_univ, true_and]
  constructor
  · rintro (⟨c, rfl⟩ | ⟨j, hj⟩)
    · left
      intro i hi
      simp only [dite_eq_right (show ¬i.val < 4 by omega)]
    · exact Or.inr ⟨j, hj.symm⟩
  · rintro (ha | ⟨j, hj⟩)
    · left
      refine ⟨fun i => a ⟨i.val, by omega⟩, ?_⟩
      funext i
      dsimp
      split_ifs with hi
      · rfl
      · exact (ha i (by omega)).symm
    · exact Or.inr ⟨j, hj.symm⟩

/-- Total degree of an affine standard. Homogenizing with a free variable
counts precisely those standards whose total degree is at most `d`. -/
def septicAffineDegree (a : Fin 7 → Fin 3) : ℕ := ∑ i, (a i).val

/-- The example is closed under taking monomial divisors. -/
theorem septic_counterexample_downset {a b : Fin 7 → Fin 3}
    (ha : a ∈ septicCounterexampleO) (hba : ∀ i, b i ≤ a i) :
    b ∈ septicCounterexampleO := by
  rw [mem_counterexample] at ha ⊢
  rcases ha with ha | ⟨j, rfl⟩
  · left
    intro i hi
    exact le_antisymm (by simpa [ha i hi] using hba i) (Fin.zero_le _)
  · let t : Fin 7 := ⟨4+j.val, by omega⟩
    have hzero : ∀ i, i ≠ t → b i = 0 := by
      intro i hi
      have hiv : i.val ≠ 4+j.val := by intro he; exact hi (Fin.ext he)
      exact le_antisymm (by simpa [hiv] using hba i) (Fin.zero_le _)
    by_cases ht : b t = 0
    · left
      intro i _
      by_cases hi : i = t
      · simpa [hi] using ht
      · exact hzero i hi
    · right
      refine ⟨j, ?_⟩
      funext i
      split_ifs with hi
      · have hit : i = t := Fin.ext hi
        have hle := hba i
        simp only [hi, ite_true] at hle
        have hne : b i ≠ 0 := by simpa [hit] using ht
        apply Fin.ext
        change (b i).val ≤ 1 at hle
        have : (b i).val ≠ 0 := by
          intro he
          apply hne
          exact Fin.ext he
        omega
      · exact hzero i (by intro hit; apply hi; exact congrArg Fin.val hit)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
/-- Exact length, top degree, degree-seven Hilbert count, and failure of
Booleanity for the non-apolar counterexample. These are kernel computations. -/
theorem septic_counterexample_records :
    septicCounterexampleO.card = 84 ∧
    (∀ a ∈ septicCounterexampleO, septicAffineDegree a ≤ 8) ∧
    (∃ a ∈ septicCounterexampleO, septicAffineDegree a = 8) ∧
    (septicCounterexampleO.filter fun a => septicAffineDegree a ≤ 7).card = 83 ∧
    (∃ a ∈ septicCounterexampleO, a 0 = 2) := by
  refine ⟨by decide +kernel, ?_, ?_, by decide +kernel, ?_⟩
  · have hempty : (septicCounterexampleO.filter fun a => ¬septicAffineDegree a ≤ 8) = ∅ := by
      decide +kernel
    intro a ha
    by_contra hb
    have hm : a ∈ (∅ : Finset (Fin 7 → Fin 3)) := by
      rw [← hempty]
      exact Finset.mem_filter.mpr ⟨ha, hb⟩
    exact Finset.notMem_empty a hm
  · refine ⟨![2, 2, 2, 2, 0, 0, 0], ?_, ?_⟩ <;> decide +kernel
  · refine ⟨![2, 0, 0, 0, 0, 0, 0], ?_, ?_⟩ <;> decide +kernel


end WaringEsymm4
