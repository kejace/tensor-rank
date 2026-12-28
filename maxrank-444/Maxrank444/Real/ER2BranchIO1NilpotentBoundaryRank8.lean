module

public import Maxrank444.Real.DoubleJordanTheoremT
public import Maxrank444.Real.ER2BranchesIIAndIIIRank8
public import Maxrank444.Real.ConeRowAndQuadricToolsRank8
import Maxrank444.Real.BranchIVAndTriangularAbsorptionRank8
import Mathlib.Tactic

/-! Algebraic charts and residual-root persistence for the R58 boundary. -/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O1.NilpotentBoundary
open Matrix Polynomial Filter
open scoped Topology
set_option maxRecDepth 4000
set_option maxHeartbeats 300000

public def A : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,2,0; 0,0,0,-2; 0,0,0,0; 0,0,0,0]

public def D : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,0,0; 1,0,0,0; 0,1,0,-1; 0,0,1,0]

public def B (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-2*g*(4*x-1),-2*(-2*g^2+2*x^2-3*x+1),0,2;
    -2*(-2*g^2+2*x^2-x),2*g*(4*x-3),2,0;
    0,-2*(2*g^2+2*x^2-x),2*g*(4*x+1),-2*(-2*g^2+2*x^2+x);
    0,0,-2*(-2*g^2+2*x^2-x),-2*g*(4*x-1)]

public def tensor (x g : ℝ) : Tensor3 ℝ 4 4 4 := ![1,D,A,B x g]

public def H (x g : ℝ) : ℝ := 2*g^2+2*x^2-x
public def L (x g : ℝ) : ℝ := -2*g^2+2*x^2-x
public def discriminant (x g : ℝ) : ℝ := 4*(H x g)^2+4*g^2
public def shifted (x g t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ := B x g+t • D
public def d (x g t : ℝ) : ℝ := discriminant x g-t^2
public def R (x g t : ℝ) : ℝ := 2*H x g-t
public def T (x g t : ℝ) : ℝ := 2*L x g-t
public def U (x g t : ℝ) : ℝ := 2*L x g+t

public def S (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,0,-4*x*g,-2*(x^2-g^2); 0,1,2*(x^2-g^2),-4*x*g;
    0,0,1,0; 0,0,0,1]
public def P : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1,1,4,-4; 1,-1,4,4; 2,2,0,0; -2,2,0,0]

public theorem S_det (x g : ℝ) : (S x g).det = 1 := by
  norm_num [S, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]

public theorem P_det : P.det = 256 := by
  norm_num [P, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]

/-- The discriminant vanishes precisely at the two rank-two endpoints. -/
public theorem discriminant_eq_zero_iff (x g : ℝ) :
    discriminant x g = 0 ↔ (x = 0 ∧ g = 0) ∨ (x = 1/2 ∧ g = 0) := by
  constructor
  · intro h
    have hg : g = 0 := by
      unfold discriminant at h
      nlinarith [sq_nonneg (H x g), sq_nonneg g]
    have hh : H x g = 0 := by
      unfold discriminant at h
      nlinarith [sq_nonneg (H x g), sq_nonneg g]
    rw [hg] at hh
    unfold H at hh
    have hx : x * (2*x-1) = 0 := by nlinarith [hh]
    rcases mul_eq_zero.mp hx with hx | hx
    · exact Or.inl ⟨hx,hg⟩
    · exact Or.inr ⟨by linarith,hg⟩
  · rintro (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩) <;> norm_num [discriminant,H]

public theorem discriminant_pos (x g : ℝ)
    (h0 : ¬ (x = 0 ∧ g = 0)) (h1 : ¬ (x = 1/2 ∧ g = 0)) :
    0 < discriminant x g := by
  have hn : discriminant x g ≠ 0 := by
    intro hz
    exact (not_or_intro h0 h1) ((discriminant_eq_zero_iff x g).mp hz)
  exact lt_of_le_of_ne (by unfold discriminant; positivity) (Ne.symm hn)

public theorem d_identity (x g t : ℝ) :
    d x g t = T x g t * U x g t + 4*g^2*(4*x-1)^2 := by
  dsimp [d,discriminant,H,L,T,U]
  ring

public theorem shifted_charpoly (x g t : ℝ) :
    (shifted x g t).charpoly = (X^2-C (d x g t))^2 := by
  apply Polynomial.funext
  intro q
  rw [Matrix.eval_charpoly]
  simp [shifted,B,D,d,discriminant,H,Matrix.det_succ_row_zero,
    Fin.sum_univ_succ,Matrix.submatrix_apply,Fin.succAbove,
    Matrix.scalar_apply,Matrix.diagonal_apply]
  ring

public theorem shifted_nilpotent_sq_zero (x g t : ℝ) :
    DoubleJordan.nilpotentPart (shifted x g t) (d x g t) *
      DoubleJordan.nilpotentPart (shifted x g t) (d x g t) = 0 :=
  DoubleJordan.nilpotentPart_sq_zero _ _ (shifted_charpoly x g t)

/-- Three distinct shifts avoid the two forbidden values. -/
public theorem three_point_avoidance (a b eta : ℝ) (he : 0 < eta) :
    ∃ t : ℝ, (t = 0 ∨ t = eta/2 ∨ t = eta) ∧ a-t ≠ 0 ∧ b-t ≠ 0 := by
  by_contra! hn
  have h0 := hn 0 (Or.inl rfl)
  have h1 := hn (eta/2) (Or.inr (Or.inl rfl))
  have h2 := hn eta (Or.inr (Or.inr rfl))
  have h0' : a = 0 ∨ b = 0 := by simpa only [sub_zero] using (or_iff_not_imp_left.mpr h0)
  have h1' : a-eta/2 = 0 ∨ b-eta/2 = 0 := by tauto
  have h2' : a-eta = 0 ∨ b-eta = 0 := by tauto
  rcases h0' with h0' | h0' <;> rcases h1' with h1' | h1' <;>
    rcases h2' with h2' | h2' <;> linarith

public theorem exists_shift (x g : ℝ) (hp : 0 < discriminant x g) :
    ∃ t : ℝ, (t = 0 ∨ t = (discriminant x g/(1+discriminant x g))/2 ∨
      t = discriminant x g/(1+discriminant x g)) ∧
      R x g t ≠ 0 ∧ T x g t ≠ 0 ∧ 0 < d x g t := by
  let delta := discriminant x g
  let eta := delta/(1+delta)
  have he : 0 < eta := div_pos hp (by dsimp [delta]; linarith)
  have hb : 0 < 1+delta := by dsimp [delta]; linarith
  have hid : delta-eta^2 = delta*(delta^2+delta+1)/(1+delta)^2 := by
    dsimp [eta]
    field_simp [hb.ne']
    ring
  have hsmall : eta^2 < delta := by
    have hq : 0 < delta*(delta^2+delta+1)/(1+delta)^2 := by
      apply div_pos
      · exact mul_pos hp (by nlinarith [sq_nonneg delta])
      · exact sq_pos_of_pos hb
    linarith [hid]
  obtain ⟨t,ht,hr,hs⟩ := three_point_avoidance (2*H x g) (2*L x g) eta he
  refine ⟨t,ht,hr,hs,?_⟩
  have ht0 : 0 ≤ t ∧ t ≤ eta := by
    rcases ht with rfl | rfl | rfl <;> constructor <;> linarith
  dsimp [d]
  change 0 < delta-t^2
  nlinarith [sq_nonneg (eta-t)]

public def F (x g t z : ℝ) : ℝ := U x g t*z^2+4*g*(4*x-1)*z-T x g t

/-- Finite differences of a cubic provide the four-vector exclusion. -/
public theorem four_point_avoidance (u c t : ℝ) (ht : t ≠ 0) :
    ∃ z : ℝ, (z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 4) ∧
      u*z^2+2*c*z-t ≠ 0 ∧ t-c*z ≠ 0 := by
  by_contra! hn
  have hz (z : ℝ) (h : z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 4) :
      (u*z^2+2*c*z-t)*(t-c*z) = 0 := by
    by_cases hp : u*z^2+2*c*z-t = 0
    · rw [hp,zero_mul]
    · rw [hn z h hp,mul_zero]
  have h1 := hz 1 (Or.inl rfl)
  have h2 := hz 2 (Or.inr (Or.inl rfl))
  have h3 := hz 3 (Or.inr (Or.inr (Or.inl rfl)))
  have h4 := hz 4 (Or.inr (Or.inr (Or.inr rfl)))
  have hsq : t^2 = 0 := by linear_combination -4*h1+6*h2-4*h3+h4
  exact ht (sq_eq_zero_iff.mp hsq)

public theorem exists_vector_chart (x g t : ℝ) (ht : T x g t ≠ 0) :
    ∃ z : ℝ, (z = 1 ∨ z = 2 ∨ z = 3 ∨ z = 4) ∧ z ≠ 0 ∧
      F x g t z ≠ 0 ∧ T x g t-2*g*(4*x-1)*z ≠ 0 := by
  obtain ⟨z,hz,hf,hl⟩ := four_point_avoidance (U x g t) (2*g*(4*x-1)) (T x g t) ht
  refine ⟨z,hz,?_,?_,hl⟩
  · rcases hz with rfl | rfl | rfl | rfl <;> norm_num
  · convert hf using 1
    dsimp [F]
    ring

private theorem coordinate_pair_independent (i j : Fin 4) (hij : i ≠ j) :
    LinearIndependent ℝ (![Pi.single i 1,Pi.single j 1] : Fin 2 → Fin 4 → ℝ) := by
  apply linearIndependent_fin2.mpr
  constructor
  · intro h
    have hh := congrFun h j
    simp at hh
  · intro c h
    have hh := congrFun h i
    simp [hij] at hh

public theorem zero_endpoint_hasRankLe_eight : HasRankLe (tensor 0 0) 8 := by
  apply hasRankLe_modeB (T := modeB (tensor 0 0))
  apply two_plane_image_hasRankLe_eight _
    (![Pi.single 2 1,Pi.single 3 1] : Fin 2 → Fin 4 → ℝ)
    (coordinate_pair_independent 2 3 (by decide)) (Pi.single 0 1) (Pi.single 1 1)
  intro k j
  refine ⟨(modeB (tensor 0 0) k *ᵥ ![Pi.single 2 1,Pi.single 3 1] j) 0,
    (modeB (tensor 0 0) k *ᵥ ![Pi.single 2 1,Pi.single 3 1] j) 1,?_⟩
  ext i
  fin_cases k <;> fin_cases j <;> fin_cases i <;>
    norm_num [modeB,tensor,A,B,D,Matrix.mulVec, dotProduct,Fin.sum_univ_four]

public theorem half_endpoint_hasRankLe_eight : HasRankLe (tensor (1/2) 0) 8 := by
  apply (hasRankLe_mode3_iff _).mp
  apply two_plane_image_hasRankLe_eight _
    (![Pi.single 0 1,Pi.single 1 1] : Fin 2 → Fin 4 → ℝ)
    (coordinate_pair_independent 0 1 (by decide)) (Pi.single 0 1) (Pi.single 1 1)
  intro k j
  refine ⟨(mode3 (tensor (1/2) 0) k *ᵥ ![Pi.single 0 1,Pi.single 1 1] j) 0,
    (mode3 (tensor (1/2) 0) k *ᵥ ![Pi.single 0 1,Pi.single 1 1] j) 1,?_⟩
  ext i
  fin_cases k <;> fin_cases j <;> fin_cases i <;>
    norm_num [mode3,tensor,A,B,D,Matrix.mulVec,dotProduct,Fin.sum_univ_four]

/-- The first symmetrizer in the audited sparse frame. -/
public def omega0 (x g t : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,0,1; 0,0,1,0;
    0,1,-8*g/R x g t,2*(4*x-1)/R x g t;
    1,0,2*(4*x-1)/R x g t,
      8*g*(4*g^2-t+12*x^2-6*x)/(T x g t*R x g t)]

public theorem omega0_symmetric (x g t : ℝ) :
    (omega0 x g t).transpose = omega0 x g t := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

public theorem omega0_det (x g t : ℝ) : (omega0 x g t).det = 1 := by
  norm_num [omega0,Matrix.det_succ_row_zero,Fin.sum_univ_succ,
    Matrix.submatrix_apply,Fin.succAbove]

public theorem omega0_symmetrizes (x g t : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) :
    omega0 x g t * shifted x g t = (shifted x g t).transpose * omega0 x g t := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [omega0,shifted,B,D,Matrix.mul_apply,Fin.sum_univ_four] <;>
    field_simp [hr,ht] <;> dsimp [R,T,H,L] <;> ring

/-- The unperturbed skew form has the pivot required for kernel continuation. -/
public theorem omega0_skew_pivot (x g t : ℝ) :
    ((R x g t • omega0 x g t)*A-A.transpose*(R x g t • omega0 x g t)) 2 3 =
      -4*R x g t := by
  simp [omega0,A,Matrix.mul_apply,Fin.sum_univ_four]
  ring

public theorem base_residual_charpoly (x g t : ℝ) :
    ((1-DoubleJordan.nilpotentPart (shifted x g t) (d x g t))*A).charpoly =
      X^2*(X^2-C (4*(R x g t)^2*(T x g t)^2)) := by
  apply Polynomial.funext
  intro q
  rw [Matrix.eval_charpoly]
  simp [DoubleJordan.nilpotentPart,shifted,B,D,A,d,discriminant,H,L,R,T,
    pow_two,Matrix.mul_apply,Matrix.det_succ_row_zero,
    Fin.sum_univ_succ,Matrix.submatrix_apply,Fin.succAbove,
    Matrix.scalar_apply,Matrix.diagonal_apply]
  ring

/-- The residual cubic at zero has three distinct real roots, including zero. -/
public theorem base_residual_cubic (x g t : ℝ) :
    ((1-DoubleJordan.nilpotentPart (shifted x g t) (d x g t))*A).charpoly / X =
      X*(X^2-C (4*(R x g t)^2*(T x g t)^2)) := by
  rw [base_residual_charpoly]
  have he : (X : ℝ[X])^2*(X^2-C (4*(R x g t)^2*(T x g t)^2)) =
      X*(X*(X^2-C (4*(R x g t)^2*(T x g t)^2))) := by ring
  rw [he,mul_div_cancel_left₀ _ Polynomial.X_ne_zero]

/-- Residual factorization persists without any nonzero-constant-term assumption. -/
public theorem eventually_residual_factorization_allow_zero
    (C0 : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (b c e : ℝ → ℝ)
    (hdet : ∀ h, (C0 h).det = 0)
    (hpoly : ∀ h, (C0 h).charpoly / X = X^3+C (b h)*X^2+C (c h)*X+C (e h))
    (hb : ContinuousAt b 0) (hc : ContinuousAt c 0) (he : ContinuousAt e 0)
    (hdisc : 0 < DoubleJordan.cubicDiscriminant (b 0) (c 0) (e 0)) :
    ∀ᶠ h in 𝓝 (0 : ℝ), ∃ r0 r1 r2 : ℝ, r0 < r1 ∧ r1 < r2 ∧
      (C0 h).charpoly / X = (X-C r0)*(X-C r1)*(X-C r2) := by
  have hd : ContinuousAt (fun h => DoubleJordan.cubicDiscriminant (b h) (c h) (e h)) 0 := by
    unfold DoubleJordan.cubicDiscriminant
    fun_prop
  filter_upwards [hd.eventually (isOpen_Ioi.mem_nhds hdisc)] with h hh
  obtain ⟨r0,r1,r2,h01,h12,h0,h1,h2⟩ :=
    real_cubic_three_distinct_roots_of_disc_pos (b h) (c h) (e h) hh
  have hm := DoubleJordan.residual_cubic_monic_degree (C0 h) (hdet h)
  refine ⟨r0,r1,r2,h01,h12,
    DoubleJordan.cubic_factor_of_roots _ hm.1 hm.2 r0 r1 r2 h01 h12 ?_ ?_ ?_⟩
  all_goals simp only [hpoly,eval_add,eval_pow,eval_mul,eval_C,eval_X]
  · exact h0
  · exact h1
  · exact h2

public def vector (z : ℝ) : Fin 4 → ℝ := ![1,z,0,0]

public theorem A_vector (z : ℝ) : A *ᵥ vector z = 0 := by
  ext i
  fin_cases i <;> simp [A,vector,Matrix.mulVec,dotProduct,Fin.sum_univ_four]

public theorem vector_factor_product (x g t z : ℝ) :
    (T x g t-2*g*(4*x-1)*z)^2-d x g t*z^2 = -T x g t*F x g t z := by
  dsimp [T,L,d,discriminant,H,F,U]
  ring

/-- Exact ordered roots of the limiting cubic; its middle root is zero. -/
public theorem base_residual_ordered_roots (x g t : ℝ)
    (hr : R x g t ≠ 0) (ht : T x g t ≠ 0) :
    ∃ r0 r1 r2 : ℝ, r0 < r1 ∧ r1 < r2 ∧
      ((1-DoubleJordan.nilpotentPart (shifted x g t) (d x g t))*A).charpoly / X =
        (X-C r0)*(X-C r1)*(X-C r2) := by
  let a := |R x g t*T x g t|
  have ha : 0 < a := abs_pos.mpr (mul_ne_zero hr ht)
  have ha2 : a^2 = (R x g t)^2*(T x g t)^2 := by simp [a,mul_pow]
  refine ⟨-2*a,0,2*a,by linarith,by linarith,?_⟩
  rw [base_residual_cubic]
  have he : 4*(R x g t)^2*(T x g t)^2 = (2*a)^2 := by nlinarith [ha2]
  rw [he]
  simp only [map_zero,map_mul,map_neg,map_ofNat,map_pow]
  ring

end Maxrank444.Real.ER2.O1.NilpotentBoundary
