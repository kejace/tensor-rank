module

public import Maxrank444.Real.ER2BranchesIIAndIIIRank8
import Mathlib.Topology.Algebra.Order.Polynomial
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Complex.Polynomial.Basic
import Lean.Util.CollectAxioms
/-! The three rational O2 charts from Astra R56 in the ER2 eigenframe. -/
@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O2
open Matrix Polynomial Set
set_option backward.isDefEq.respectTransparency false
set_option maxRecDepth 4000
set_option maxHeartbeats 4000000
public def Me : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-1/4,0,-1/32,0; 0,1/4,0,1/32; 0,0,-1/4,0; 0,0,0,1/4]
public def A : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,-1,0,0; 1,0,0,0; 0,-32,0,-1; 32,0,1,0]
public def P (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![64*g^2 + 128*g*x - 64*x^2 - 8,-64*g^2 + 128*g*x + 64*x^2 + 8,1,-1; 64*g^2 - 128*g*x - 64*x^2 - 8,64*g^2 + 128*g*x - 64*x^2 - 8,1,1; -32,-32,0,0; 32,-32,0,0]
public def D (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-8*g*x - 2*g,4*g^2 - 4*x^2 + 2*x - 1/4,0,-1/32; 4*g^2 - 4*x^2 - 2*x - 1/4,8*g*x - 2*g,-1/32,0; 0,128*g^2,8*g*x + 2*g,4*g^2 - 4*x^2 - 2*x - 1/4; 128*g^2,0,4*g^2 - 4*x^2 + 2*x - 1/4,-8*g*x + 2*g]
public def M (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-4*g*x,-2*g^2 + 2*x^2,-4*g^4 - 8*g^2*x^2 + g^2 - 4*x^4 - x^2 - 1/16,-2*g*x; -2*g^2 + 2*x^2,4*g*x,-2*g*x,4*g^4 + 8*g^2*x^2 - g^2 + 4*x^4 + x^2 + 1/16; 1,0,4*g*x,-2*g^2 + 2*x^2 + 1/2; 0,-1,-2*g^2 + 2*x^2 + 1/2,-4*g*x]
public def Z (x g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-2*g^2 + 2*g + 2*x^2,4*g*x - 2*x,8*g^2*x - 2*g*x + 8*x^3 + x,-4*g^4 - 8*g^3 - 8*g^2*x^2 - 3*g^2 - 8*g*x^2 + g - 4*x^4 - x^2 - 1/16; 4*g*x + 2*x,2*g^2 + 2*g - 2*x^2,-4*g^4 + 8*g^3 - 8*g^2*x^2 - 3*g^2 + 8*g*x^2 - g - 4*x^4 - x^2 - 1/16,8*g^2*x + 2*g*x + 8*x^3 + x; 0,1,6*g^2 - 2*g - 6*x^2 - 1/2,12*g*x + 2*x; 1,0,12*g*x - 2*x,-6*g^2 - 2*g + 6*x^2 + 1/2]
public def Ω (j : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![0,0,32,0; 0,0,0,-16; 32,0,1,0; 0,-16,0,-1/4],
    !![0,0,32,0; 0,0,0,-16; 32,0,2,0; 0,-16,0,-1/8],
    !![0,0,32,0; 0,0,0,-16; 32,0,3,0; 0,-16,0,-1/12]] j
public def u (j : Fin 3) : Fin 4 → ℝ :=
  ![![-31/640,3/40,1/10,1/5],
    ![-7/128,47/640,1/10,1/5],
    ![-39/640,7/96,1/10,1/5]] j
public def w (j : Fin 3) : Fin 4 → ℝ :=
  ![![15/664,5/664,-20/83,-40/83],
    ![25/688,15/1376,-10/43,-20/43],
    ![5/104,25/2184,-20/91,-40/91]] j
public def k (j : Fin 3) : Fin 4 → ℝ :=
  ![![-9/166,35/2656,48/83,-70/83],
    ![-225/2752,123/5504,45/86,-41/43],
    ![-11/104,235/8736,44/91,-94/91]] j
public def a (j : Fin 3) : Fin 4 → ℝ :=
  ![![29/64,0,1,0],
    ![31/64,0,1,0],
    ![33/64,0,1,0]] j
public def b (j : Fin 3) : Fin 4 → ℝ :=
  ![![25/64,0,0,1],
    ![3/8,0,0,1],
    ![71/192,0,0,1]] j
public def F (j : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![-19/200,-31/200,-1299/12800,-31/512; -6/25,49/100,87/800,1/8; -8/25,8/25,-21/200,1/8; -16/25,16/25,29/100,1/2],
    !![-3/40,-7/40,-297/2560,-21/320; -47/200,97/200,1457/12800,191/1600; -8/25,8/25,-19/200,3/25; -16/25,16/25,31/100,49/100],
    !![-11/200,-39/200,-1687/12800,-923/12800; -7/30,29/60,77/640,677/5760; -8/25,8/25,-17/200,71/600; -16/25,16/25,33/100,73/150]] j
private theorem feedback_eq (j : Fin 3) :
    Me - vecMulVec (u j) (Ω j *ᵥ u j) = F j := by
  ext i l
  fin_cases j <;> fin_cases i <;> fin_cases l <;>
    norm_num [Me, u, Ω, F, vecMulVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
private def H (j : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![-1325/166,50/83,-40675/10624,-175/1328; -100/83,-775/83,325/1328,25/8; -800/83,0,-1375/166,50/83; 0,1600/83,-100/83,-750/83],
    !![-1375/172,25/43,-45025/11008,-475/2752; -50/43,-375/43,775/2752,1925/688; -400/43,0,-1475/172,25/43; 0,800/43,-50/43,-1475/172],
    !![-1425/182,50/91,-49975/11648,-125/624; -100/91,-2225/273,1325/4368,5125/2016; -800/91,0,-225/26,50/91; 0,1600/91,-100/91,-2200/273]] j
private def J (j : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![1409/166,-58/83,47439/10624,63/1328; 84/83,667/83,-113/1328,-1735/664; 928/83,0,1467/166,-42/83; 0,-1344/83,116/83,646/83],
    !![927/344,-73/43,54261/22016,101/1376; 51/86,1169/86,-375/2752,-6301/1376; 232/43,96/43,1043/344,-12/43; -192/43,-1344/43,134/43,574/43],
    !![3/14,-746/273,20945/11648,197/1872; 412/819,4999/273,-359/1872,-18015/2912; 928/273,1024/273,97/182,-190/819; -2048/273,-576/13,100/21,4936/273]] j
public def q (j : Fin 3) : ℝ[X] :=
  ![X^4 + C (-79/100)*X^3 + C (-81/400)*X^2 + C (71/1600)*X^1 + C (1/200),
    X^4 + C (-161/200)*X^3 + C (-153/800)*X^2 + C (29/640)*X^1 + C (11/2560),
    X^4 + C (-83/100)*X^3 + C (-73/400)*X^2 + C (3/64)*X^1 + C (3/800)] j
public def c (j : Fin 3) : ℝ[X] :=
  ![X^3 + C (3451/83)*X^2 + C (-302999143/27556)*X^1 + C (48930217/6889),
    X^3 + C (7519/172)*X^2 + C (-628975031/59168)*X^1 + C (2258815777/59168),
    X^3 + C (13639/273)*X^2 + C (-252092072/24843)*X^1 + C (4511354233/74529)] j
public def transversality (y x g : ℝ) : ℝ :=
  2*(4*x+1)^2*y^2 + (48*x^2-48*g^2-3)*y - (4*x-1)^2

public theorem transversality_sos (x g : ℝ) :
    -11*transversality 1 x g + 10*transversality 2 x g -
      3*transversality 3 x g = 8+128*x^2 := by
  unfold transversality
  ring

public theorem exists_transverse_chart (x g : ℝ) :
    ∃ j : Fin 3, transversality ((j : ℕ)+1) x g ≠ 0 := by
  by_contra! h
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  norm_num at h0 h1 h2
  have hs := transversality_sos x g
  rw [h0, h1, h2] at hs
  nlinarith [sq_nonneg x]
private theorem root_between {f : ℝ → ℝ} (hf : Continuous f)
    {x y : ℝ} (hxy : x < y) (hs : f x * f y < 0) :
    ∃ r, x < r ∧ r < y ∧ f r = 0 := by
  have hn : f x ≠ 0 ∧ f y ≠ 0 := ⟨by intro h; simp [h] at hs,
    by intro h; simp [h] at hs⟩
  obtain ⟨r, hr, hz⟩ : ∃ r ∈ Icc x y, f r = 0 := by
    rcases mul_neg_iff.mp hs with h | h
    · exact intermediate_value_Icc' hxy.le hf.continuousOn ⟨h.2.le, h.1.le⟩
    · exact intermediate_value_Icc hxy.le hf.continuousOn ⟨h.1.le, h.2.le⟩
  exact ⟨r, lt_of_le_of_ne hr.1 (fun h ↦ hn.1 (h ▸ hz)),
    lt_of_le_of_ne hr.2 (fun h ↦ hn.2 (h ▸ hz)), hz⟩
private def quarticEndpoints (j : Fin 3) : Fin 5 → ℝ :=
  ![![-179/400,-179/800,0,179/200,179/100],
    ![-361/800,-361/1600,0,361/400,361/200],
    ![-183/400,-183/800,0,183/200,183/100]] j
private def cubicEndpoints (j : Fin 3) : Fin 4 → ℝ :=
  ![![-303026699/27556,0,303026699/7054336,303026699/3527168],
    ![-2258874945/59168,0,2258874945/30294016,2258874945/15147008],
    ![-4511428762/74529,0,2255714381/38158848,2255714381/19079424]] j
private theorem quartic_intervals (j : Fin 3) (i : Fin 4) :
    quarticEndpoints j i.castSucc < quarticEndpoints j i.succ ∧
      (q j).eval (quarticEndpoints j i.castSucc) *
        (q j).eval (quarticEndpoints j i.succ) < 0 := by
  fin_cases j <;> fin_cases i <;> norm_num [quarticEndpoints, q]

public theorem feedback_four_roots (j : Fin 3) :
    ∃ μ : Fin 4 → ℝ, Function.Injective μ ∧ ∀ i, (q j).eval (μ i) = 0 := by
  have hr (i : Fin 4) := root_between (Polynomial.continuous (q j))
    (quartic_intervals j i).1 (quartic_intervals j i).2
  choose μ hlo hhi hz using hr
  refine ⟨μ, ?_, hz⟩
  intro i l he
  have h0 := hlo i
  have h1 := hhi i
  have h2 := hlo l
  have h3 := hhi l
  fin_cases j <;> fin_cases i <;> fin_cases l <;>
    norm_num [quarticEndpoints] at * <;> linarith
private theorem cubic_intervals (j : Fin 3) (i : Fin 3) :
    cubicEndpoints j i.castSucc < cubicEndpoints j i.succ ∧
      (c j).eval (cubicEndpoints j i.castSucc) *
        (c j).eval (cubicEndpoints j i.succ) < 0 := by
  fin_cases j <;> fin_cases i <;> norm_num [cubicEndpoints, c]
private theorem monic_cubic_eq_prod_of_three_roots (q : Polynomial ℝ)
    (hmon : q.Monic) (hdeg : q.natDegree = 3)
    (r₀ r₁ r₂ : ℝ) (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (hr₀ : q.eval r₀ = 0) (hr₁ : q.eval r₁ = 0) (hr₂ : q.eval r₂ = 0) :
    q = (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  have hdvd₀ : X - C r₀ ∣ q := Polynomial.dvd_iff_isRoot.mpr hr₀
  obtain ⟨q₁, hq₁⟩ := hdvd₀
  have hq₁_ne : q₁ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₁; exact hmon.ne_zero hq₁
  have hq₁_mon : q₁.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₁
    rw [hmon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₀).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁
    rw [hdeg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₀).ne_zero hq₁_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₁' : q₁.eval r₁ = 0 := by
    have := congrArg (fun p => p.eval r₁) hq₁
    simp only [hr₁, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h01.ne')
  have hr₂' : q₁.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₁
    simp only [hr₂, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr (lt_trans h01 h12).ne')
  obtain ⟨q₂, hq₂⟩ := Polynomial.dvd_iff_isRoot.mpr hr₁'
  have hq₂_ne : q₂ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₂; exact hq₁_mon.ne_zero hq₂
  have hq₂_mon : q₂.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₂
    rw [hq₁_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₁).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₂_deg : q₂.natDegree = 1 := by
    have := congrArg Polynomial.natDegree hq₂
    rw [hq₁_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₁).ne_zero hq₂_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₂'' : q₂.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₂
    simp only [hr₂', Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h12.ne')
  obtain ⟨q₃, hq₃⟩ := Polynomial.dvd_iff_isRoot.mpr hr₂''
  have hq₃_ne : q₃ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₃; exact hq₂_mon.ne_zero hq₃
  have hq₃_mon : q₃.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₃
    rw [hq₂_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₂).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₃_deg : q₃.natDegree = 0 := by
    have := congrArg Polynomial.natDegree hq₃
    rw [hq₂_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₂).ne_zero hq₃_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hq₃_one : q₃ = 1 := Polynomial.eq_one_of_monic_natDegree_zero hq₃_mon hq₃_deg
  rw [hq₁, hq₂, hq₃, hq₃_one, mul_one, mul_assoc]

public theorem residual_three_roots (j : Fin 3) :
    ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      c j = (X-C r₀)*(X-C r₁)*(X-C r₂) := by
  have hr (i : Fin 3) := root_between (Polynomial.continuous (c j))
    (cubic_intervals j i).1 (cubic_intervals j i).2
  obtain ⟨r₀, _, h₀, hz₀⟩ := hr 0
  obtain ⟨r₁, h₁, h₁', hz₁⟩ := hr 1
  obtain ⟨r₂, h₂, _, hz₂⟩ := hr 2
  have h01 : r₀ < r₁ := lt_trans h₀ h₁
  have h12 : r₁ < r₂ := lt_trans h₁' h₂
  refine ⟨r₀, r₁, r₂, h01, h12,
    monic_cubic_eq_prod_of_three_roots (c j) ?_ ?_ r₀ r₁ r₂ h01 h12 hz₀ hz₁ hz₂⟩
  · fin_cases j <;> dsimp [c] <;> monicity!
  · fin_cases j <;> dsimp [c] <;> compute_degree <;> norm_num

public theorem residual_root_ne_zero (j : Fin 3) (r : ℝ)
    (hr : (c j).eval r = 0) : r ≠ 0 := by
  intro h
  subst r
  fin_cases j <;> norm_num [c] at hr
private def Ku (j : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![-31/640,-937/32000,-90723/3200000,-8681417/320000000; 3/40,337/4000,32073/400000,3051817/40000000; 1/10,27/500,2833/50000,264107/5000000; 1/5,26/125,601/3125,113783/625000],
    !![-7/128,-857/25600,-166027/5120000,-31823897/1024000000; 47/640,10717/128000,2047487/25600000,390717957/5120000000; 1/10,111/2000,23021/400000,4318031/80000000; 1/5,211/1000,39121/200000,7425131/40000000],
    !![-39/640,-1231/32000,-120573/3200000,-11707259/320000000; 7/96,17/200,3297/40000,957103/12000000; 1/10,29/500,3007/50000,286881/5000000; 1/5,27/125,2541/12500,244553/1250000]] j
private def Kw (j : Fin 3) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![!![15/664,2673/53120,171717/5312000,19274093/531200000; 5/664,-1171/13280,-132359/1328000,-12997011/132800000; -20/83,-33/830,-6657/83000,-550853/8300000; -40/83,-133/415,-10807/41500,-987453/4150000],
    !![25/688,291/5504,40251/1100800,8806561/220160000; 15/1376,-1173/13760,-529981/5504000,-104348841/1100800000; -10/43,-9/215,-6723/86000,-1132603/17200000; -20/43,-68/215,-11023/43000,-2019903/8600000],
    !![5/104,3249/58240,242017/5824000,26157461/582400000; 25/2184,-61/728,-41653/436800,-2076637/21840000; -20/91,-41/910,-7053/91000,-613349/9100000; -40/91,-141/455,-11603/45500,-1079749/4550000]] j
set_option maxHeartbeats 800000
private theorem krylov_of_columns (F K : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ) (h0 : v = fun r => K r 0)
    (hs : ∀ i : Fin 3, F *ᵥ (fun r => K r i.castSucc) = fun r => K r i.succ) :
    Div443.realKrylov F v = K := by
  have h (l : Fin 4) : (F^l.val) *ᵥ v = fun r => K r l := by
    induction l using Fin.induction with
    | zero => simpa using h0
    | succ l ih =>
      change F^l.val *ᵥ v = _ at ih
      rw [Fin.val_succ, pow_succ', ← Matrix.mulVec_mulVec, ih]
      exact hs l
  ext r l
  exact congrFun (h l) r
private theorem krylov_tables (j : Fin 3) :
    Div443.realKrylov (F j) (u j) = Ku j ∧ Div443.realKrylov (F j) (w j) = Kw j := by
  constructor
  · apply krylov_of_columns
    · ext i
      fin_cases j <;> fin_cases i <;> norm_num [u, w, Ku, Kw]
    · intro l
      ext i
      fin_cases j <;> fin_cases l <;> fin_cases i <;>
        norm_num [F, Ku, Kw, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  · apply krylov_of_columns
    · ext i
      fin_cases j <;> fin_cases i <;> norm_num [u, w, Ku, Kw]
    · intro l
      ext i
      fin_cases j <;> fin_cases l <;> fin_cases i <;>
        norm_num [F, Ku, Kw, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
private theorem certificate_data (j : Fin 3) :
    (Ω j).transpose = Ω j ∧ (Ω j).det ≠ 0 ∧
    Me.transpose * Ω j = Ω j * Me ∧
    (Div443.realKrylov (F j) (u j)).det ≠ 0 ∧
    (Div443.realKrylov (F j) (w j)).det ≠ 0 ∧
    (Ω j *ᵥ u j) ⬝ᵥ w j = 1 ∧
    (Ω j * A - A.transpose * Ω j) *ᵥ w j = 0 ∧
    (Ω j * A - A.transpose * Ω j) *ᵥ k j = 0 ∧
    (Ω j *ᵥ u j) ⬝ᵥ a j = 0 ∧ (Ω j *ᵥ u j) ⬝ᵥ b j = 0 ∧
    Matrix.det (![w j, k j, a j, b j] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
    a j ⬝ᵥ ((Ω j * A - A.transpose * Ω j) *ᵥ b j) ≠ 0 := by
  rw [(krylov_tables j).1, (krylov_tables j).2]
  fin_cases j <;> exact ⟨
    by ext i l; fin_cases i <;> fin_cases l <;> norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by ext i l; fin_cases i <;> fin_cases l <;> norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by ext i; fin_cases i <;> norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by ext i; fin_cases i <;> norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove],
    by norm_num [Ω, Me, A, u, w, k, a, b, Ku, Kw, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]⟩
private theorem feedback_charpoly (j : Fin 3) : (F j).charpoly = q j := by
  apply Polynomial.funext
  intro x
  rw [Matrix.eval_charpoly]
  fin_cases j <;>
    norm_num [F, Me, Ω, u, q, vecMulVec, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
      Matrix.submatrix, Fin.succAbove, Matrix.scalar_apply] <;> ring
private theorem operators (j : Fin 3) :
    Div443.krylovOperator (F j) (u j) (w j) = H j ∧
    Div443.krylovOperator (F j) (u j) (A *ᵥ w j) = J j := by
  have hu := (certificate_data j).2.2.2.1
  constructor
  · symm
    apply Div443.krylovOperator_unique _ _ _ _ hu
    · ext i l
      fin_cases j <;> fin_cases i <;> fin_cases l <;> norm_num [F, u, w, A, H, J, Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four]
    · ext i
      fin_cases j <;> fin_cases i <;> norm_num [F, u, w, A, H, J, Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four]
  · symm
    apply Div443.krylovOperator_unique _ _ _ _ hu
    · ext i l
      fin_cases j <;> fin_cases i <;> fin_cases l <;> norm_num [F, u, w, A, H, J, Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four]
    · ext i
      fin_cases j <;> fin_cases i <;> norm_num [F, u, w, A, H, J, Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four]
private theorem residual_charpoly (j : Fin 3) :
    (H j * A - J j).charpoly = X * c j := by
  apply Polynomial.funext
  intro x
  rw [Matrix.eval_charpoly]
  fin_cases j <;>
    norm_num [H, J, A, c, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix,
      Fin.succAbove, Matrix.scalar_apply] <;> ring
private theorem transverse (j : Fin 3) (x g : ℝ)
    (ht : transversality ((j : ℕ)+1) x g ≠ 0) :
    k j ⬝ᵥ ((Ω j * D x g - (D x g).transpose * Ω j) *ᵥ w j) ≠ 0 := by
  have he : k j ⬝ᵥ ((Ω j * D x g - (D x g).transpose * Ω j) *ᵥ w j) =
      (![(-10/83 : ℝ), -5/86, -10/273] j) * transversality ((j : ℕ)+1) x g := by
    fin_cases j <;> norm_num [k, Ω, D, w, transversality,
      Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring
  rw [he]
  exact mul_ne_zero (by fin_cases j <;> norm_num) ht
/-- Each transverse chart satisfies the full real absorption theorem. -/

public theorem eigenframe_hasRankLe_eight (x g : ℝ) :
    HasRankLe (fun i : Fin 4 => ![1, Me, A, D x g] i) 8 := by
  obtain ⟨j, ht⟩ := exists_transverse_chart x g
  obtain ⟨hΩ, hΩ0, hM, hu, hw, hn, hker, hk, ha, hb, hframe, hab⟩ :=
    certificate_data j
  obtain ⟨μ, hμ, hr⟩ := feedback_four_roots j
  have he (i : Fin 4) : Module.End.HasEigenvalue (F j).toLin' (μ i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      feedback_charpoly]
    exact hr i
  choose v hv using fun i => (he i).exists_hasEigenvector
  apply FourSlice.fourSlice_real_absorption_hasRankLe_eight
    (Ω j) Me A (D x g) (u j) (w j) (k j) μ v hΩ hΩ0 hM hμ
  · simpa only [feedback_eq, Matrix.toLin'_apply] using fun i => (hv i).apply_eq_smul
  · exact fun i => (hv i).2
  · simpa only [feedback_eq] using hu
  · simpa only [feedback_eq] using hw
  · exact hn
  · exact hker
  · exact hk
  · exact transverse j x g ht
  · exact ⟨a j, b j, ha, hb, hframe, hab⟩
  · obtain ⟨r₀, r₁, r₂, h01, h12, hr⟩ := residual_three_roots j
    refine ⟨r₀, r₁, r₂, h01, h12, ?_⟩
    simp only [feedback_eq]
    change (Div443.krylovOperator (F j) (u j) (w j) * A -
      Div443.krylovOperator (F j) (u j) (A *ᵥ w j)).charpoly / X = _
    rw [(operators j).1, (operators j).2, residual_charpoly,
      mul_div_cancel_left₀ _ Polynomial.X_ne_zero, hr]
public def tensor (x g : ℝ) : Tensor3 ℝ 4 4 4 := ![1, er2X, M x g, Z x g]

public theorem frame_det (x g : ℝ) : (P x g).det = 4096 := by
  norm_num [P, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove]

public theorem frame_intertwines (x g : ℝ) :
    M x g * P x g = P x g * Me ∧ er2X * P x g = P x g * A ∧
      Z x g * P x g = P x g * D x g := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [M, P, Me, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  · constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      norm_num [er2X, P, A, Z, D, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
/-- The entire normalized O2 stratum, with unrestricted real parameters. -/

public theorem normalized_hasRankLe_eight (x g : ℝ) : HasRankLe (tensor x g) 8 := by
  have hdet : IsUnit (P x g).det := by rw [frame_det]; norm_num
  have hinv := Matrix.mul_nonsing_inv (P x g) hdet
  obtain ⟨hM, hX, hZ⟩ := frame_intertwines x g
  have back (B E : Matrix (Fin 4) (Fin 4) ℝ) (h : B * P x g = P x g * E) :
      P x g * E * (P x g)⁻¹ = B := by
    rw [← h, Matrix.mul_assoc, hinv, Matrix.mul_one]
  have hh := hasRankLe_mul_right (P x g)⁻¹
    (hasRankLe_mul_left (P x g) (eigenframe_hasRankLe_eight x g))
  convert hasRankLe_slice_map
    (!![1,0,0,0; 0,0,1,0; 0,1,0,0; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ) hh using 1
  funext i
  fin_cases i <;> simp [tensor, Fin.sum_univ_four, back _ _ hM,
    back _ _ hX, back _ _ hZ, hinv]
set_option maxHeartbeats 4000000
public def Y1 (ar ai cr ci : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![4*ai*ar + ar + cr,-2*ai^2 - ai + 2*ar^2 - ci,-ai^4 + 4*ai^3*ci - 2*ai^3 - 2*ai^2*ar^2 + 4*ai^2*ar*cr - 2*ai^2*ci^2 + 2*ai^2*ci - 2*ai^2*cr^2 + ai^2/2 + 4*ai*ar^2*ci - 2*ai*ar^2 - 4*ai*ci^3 + 6*ai*ci^2 - 4*ai*ci*cr^2 - ai*ci + 6*ai*cr^2 + ai/2 - ar^4 + 4*ar^3*cr - 2*ar^2*ci^2 + 2*ar^2*ci - 2*ar^2*cr^2 - 3*ar^2/2 - 4*ar*ci^2*cr - 4*ar*cr^3 - ar*cr - ci^4 + 2*ci^3 - 2*ci^2*cr^2 - ci^2/2 + 2*ci*cr^2 + ci/2 - cr^4 - cr^2/2 - 1/16,-4*ai^3*cr + 4*ai^2*ar*ci + 2*ai^2*ar - 2*ai^2*cr - 4*ai*ar^2*cr + 2*ai*ar + 4*ai*ci^2*cr + 4*ai*cr^3 + ai*cr + 4*ar^3*ci + 2*ar^3 - 2*ar^2*cr - 4*ar*ci^3 - 6*ar*ci^2 - 4*ar*ci*cr^2 - ar*ci - 6*ar*cr^2 + ar/2 - 2*ci^2*cr - 2*cr^3 + cr/2;
    -2*ai^2 + ai + 2*ar^2 + ci,-4*ai*ar + ar + cr,-4*ai^3*cr + 4*ai^2*ar*ci - 2*ai^2*ar + 2*ai^2*cr - 4*ai*ar^2*cr + 2*ai*ar + 4*ai*ci^2*cr + 4*ai*cr^3 + ai*cr + 4*ar^3*ci - 2*ar^3 + 2*ar^2*cr - 4*ar*ci^3 + 6*ar*ci^2 - 4*ar*ci*cr^2 - ar*ci + 6*ar*cr^2 - ar/2 + 2*ci^2*cr + 2*cr^3 - cr/2,ai^4 - 4*ai^3*ci - 2*ai^3 + 2*ai^2*ar^2 - 4*ai^2*ar*cr + 2*ai^2*ci^2 + 2*ai^2*ci + 2*ai^2*cr^2 - ai^2/2 - 4*ai*ar^2*ci - 2*ai*ar^2 + 4*ai*ci^3 + 6*ai*ci^2 + 4*ai*ci*cr^2 + ai*ci + 6*ai*cr^2 + ai/2 + ar^4 - 4*ar^3*cr + 2*ar^2*ci^2 + 2*ar^2*ci + 2*ar^2*cr^2 + 3*ar^2/2 + 4*ar*ci^2*cr + 4*ar*cr^3 + ar*cr + ci^4 + 2*ci^3 + 2*ci^2*cr^2 + ci^2/2 + 2*ci*cr^2 + ci/2 + cr^4 + cr^2/2 + 1/16;
    1,0,4*ai*cr + 4*ar*ci - ar + 4*ci*cr - cr,4*ai*ci + ai - 4*ar*cr + 2*ci^2 + ci - 2*cr^2 + 1/2;
    0,-1,4*ai*ci - ai - 4*ar*cr + 2*ci^2 - ci - 2*cr^2 + 1/2,-4*ai*cr - 4*ar*ci - ar - 4*ci*cr - cr]
public def Yi (ar ai cr ci : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![-2*ai^2 - ai + 2*ar^2 + ci,-4*ai*ar - ar + cr,-4*ai^3*cr + 4*ai^2*ar*ci - 2*ai^2*ar - 2*ai^2*cr - 4*ai*ar^2*cr + 2*ai*ar + 4*ai*ci^2*cr + 4*ai*cr^3 + ai*cr + 4*ar^3*ci - 2*ar^3 - 2*ar^2*cr - 4*ar*ci^3 + 6*ar*ci^2 - 4*ar*ci*cr^2 - ar*ci + 6*ar*cr^2 + ar/2 - 2*ci^2*cr - 2*cr^3 - cr/2,-ai^4 - 4*ai^3*ci - 2*ai^3 - 2*ai^2*ar^2 - 4*ai^2*ar*cr - 2*ai^2*ci^2 - 2*ai^2*ci - 2*ai^2*cr^2 - 3*ai^2/2 - 4*ai*ar^2*ci - 2*ai*ar^2 + 4*ai*ci^3 + 6*ai*ci^2 + 4*ai*ci*cr^2 + ai*ci + 6*ai*cr^2 - ai/2 - ar^4 - 4*ar^3*cr - 2*ar^2*ci^2 - 2*ar^2*ci - 2*ar^2*cr^2 + ar^2/2 + 4*ar*ci^2*cr + 4*ar*cr^3 + ar*cr - ci^4 - 2*ci^3 - 2*ci^2*cr^2 - ci^2/2 - 2*ci*cr^2 + ci/2 - cr^4 - cr^2/2 - 1/16;
    -4*ai*ar + ar - cr,2*ai^2 - ai - 2*ar^2 + ci,-ai^4 - 4*ai^3*ci + 2*ai^3 - 2*ai^2*ar^2 - 4*ai^2*ar*cr - 2*ai^2*ci^2 + 2*ai^2*ci - 2*ai^2*cr^2 - 3*ai^2/2 - 4*ai*ar^2*ci + 2*ai*ar^2 + 4*ai*ci^3 - 6*ai*ci^2 + 4*ai*ci*cr^2 + ai*ci - 6*ai*cr^2 + ai/2 - ar^4 - 4*ar^3*cr - 2*ar^2*ci^2 + 2*ar^2*ci - 2*ar^2*cr^2 + ar^2/2 + 4*ar*ci^2*cr + 4*ar*cr^3 + ar*cr - ci^4 + 2*ci^3 - 2*ci^2*cr^2 - ci^2/2 + 2*ci*cr^2 - ci/2 - cr^4 - cr^2/2 - 1/16,4*ai^3*cr - 4*ai^2*ar*ci - 2*ai^2*ar - 2*ai^2*cr + 4*ai*ar^2*cr - 2*ai*ar - 4*ai*ci^2*cr - 4*ai*cr^3 - ai*cr - 4*ar^3*ci - 2*ar^3 - 2*ar^2*cr + 4*ar*ci^3 + 6*ar*ci^2 + 4*ar*ci*cr^2 + ar*ci + 6*ar*cr^2 + ar/2 - 2*ci^2*cr - 2*cr^3 - cr/2;
    0,1,-4*ai*ci + ai + 4*ar*cr + 2*ci^2 - ci - 2*cr^2 - 1/2,4*ai*cr + 4*ar*ci + ar - 4*ci*cr - cr;
    1,0,4*ai*cr + 4*ar*ci - ar - 4*ci*cr + cr,4*ai*ci + ai - 4*ar*cr - 2*ci^2 - ci + 2*cr^2 + 1/2]
/-- The original ER2 slice order at w=0, with complex parameters. -/
public def complexTensor (a c : ℂ) : Tensor3 ℝ 4 4 4 :=
  ![1, er2X, Y1 a.re a.im c.re c.im, Yi a.re a.im c.re c.im]
private def phaseMatrix (H Z : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![H,-Z,0,0; Z,H,0,0; 0,0,H,-Z; 0,0,Z,H]
private theorem phase_cancel (H Z : ℝ) (hu : H^2+Z^2=1) :
    phaseMatrix H Z * phaseMatrix H (-Z) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [phaseMatrix, Matrix.mul_apply, Fin.sum_univ_four,
      Matrix.one_apply] <;> nlinarith
private theorem phase_intertwines (x g H B : ℝ) (hu : H^2+B^2=1) :
    Y1 (x*(H^2-B^2)-g*(2*H*B)) (-x*(2*H*B)-g*(H^2-B^2))
      (-x*(H^2-B^2)-g*(2*H*B)) (-x*(2*H*B)+g*(H^2-B^2)) * phaseMatrix H B =
        phaseMatrix H B * ((H^2-B^2) • M x g - (2*H*B) • Z x g) ∧
    Yi (x*(H^2-B^2)-g*(2*H*B)) (-x*(2*H*B)-g*(H^2-B^2))
      (-x*(H^2-B^2)-g*(2*H*B)) (-x*(2*H*B)+g*(H^2-B^2)) * phaseMatrix H B =
        phaseMatrix H B * ((2*H*B) • M x g + (H^2-B^2) • Z x g) := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (2*(-B^3*g^2 + B^3*x^2 + 6*B^2*H*g*x + 3*B*H^2*g^2 - 3*B*H^2*x^2 - 2*H^3*g*x)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-2*(-2*B^3*g*x - 3*B^2*H*g^2 + 3*B^2*H*x^2 + 6*B*H^2*g*x + H^3*g^2 - H^3*x^2)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-(64*B^6*H*g^4 + 128*B^6*H*g^2*x^2 + 64*B^6*H*x^4 + 192*B^4*H^3*g^4 + 384*B^4*H^3*g^2*x^2 + 192*B^4*H^3*x^4 + 64*B^4*H*g^4 - 256*B^4*H*g^3 + 128*B^4*H*g^2*x^2 - 256*B^4*H*g*x^2 + 64*B^4*H*x^4 + 256*B^3*H^2*g^2*x + 256*B^3*H^2*x^3 + 32*B^3*g*x + 192*B^2*H^5*g^4 + 384*B^2*H^5*g^2*x^2 + 192*B^2*H^5*x^4 + 128*B^2*H^3*g^4 - 256*B^2*H^3*g^3 + 256*B^2*H^3*g^2*x^2 - 256*B^2*H^3*g*x^2 + 128*B^2*H^3*x^4 + 64*B^2*H*g^4 - 256*B^2*H*g^3 + 128*B^2*H*g^2*x^2 + 112*B^2*H*g^2 - 256*B^2*H*g*x^2 + 64*B^2*H*x^4 + 16*B^2*H*x^2 + 256*B*H^4*g^2*x + 256*B*H^4*x^3 + 256*B*H^2*g^2*x - 96*B*H^2*g*x + 256*B*H^2*x^3 + 64*H^7*g^4 + 128*H^7*g^2*x^2 + 64*H^7*x^4 + 64*H^5*g^4 + 128*H^5*g^2*x^2 + 64*H^5*x^4 + 64*H^3*g^4 + 128*H^3*g^2*x^2 - 16*H^3*g^2 + 64*H^3*x^4 + 16*H^3*x^2 - H)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((64*B^7*g^4 + 128*B^7*g^2*x^2 + 64*B^7*x^4 + 192*B^5*H^2*g^4 + 384*B^5*H^2*g^2*x^2 + 192*B^5*H^2*x^4 + 64*B^5*g^4 + 128*B^5*g^2*x^2 + 64*B^5*x^4 + 256*B^4*H*g^2*x + 256*B^4*H*x^3 + 192*B^3*H^4*g^4 + 384*B^3*H^4*g^2*x^2 + 192*B^3*H^4*x^4 + 128*B^3*H^2*g^4 + 256*B^3*H^2*g^3 + 256*B^3*H^2*g^2*x^2 + 256*B^3*H^2*g*x^2 + 128*B^3*H^2*x^4 + 64*B^3*g^4 + 128*B^3*g^2*x^2 - 16*B^3*g^2 + 64*B^3*x^4 + 16*B^3*x^2 + 256*B^2*H^3*g^2*x + 256*B^2*H^3*x^3 + 256*B^2*H*g^2*x + 96*B^2*H*g*x + 256*B^2*H*x^3 + 64*B*H^6*g^4 + 128*B*H^6*g^2*x^2 + 64*B*H^6*x^4 + 64*B*H^4*g^4 + 256*B*H^4*g^3 + 128*B*H^4*g^2*x^2 + 256*B*H^4*g*x^2 + 64*B*H^4*x^4 + 64*B*H^2*g^4 + 256*B*H^2*g^3 + 128*B*H^2*g^2*x^2 + 112*B*H^2*g^2 + 256*B*H^2*g*x^2 + 64*B*H^2*x^4 + 16*B*H^2*x^2 - B - 32*H^3*g*x)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-2*(-2*B^3*g*x - 3*B^2*H*g^2 + 3*B^2*H*x^2 + 6*B*H^2*g*x + H^3*g^2 - H^3*x^2)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-2*(-B^3*g^2 + B^3*x^2 + 6*B^2*H*g*x + 3*B*H^2*g^2 - 3*B*H^2*x^2 - 2*H^3*g*x)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((64*B^7*g^4 + 128*B^7*g^2*x^2 + 64*B^7*x^4 + 192*B^5*H^2*g^4 + 384*B^5*H^2*g^2*x^2 + 192*B^5*H^2*x^4 + 64*B^5*g^4 + 128*B^5*g^2*x^2 + 64*B^5*x^4 - 256*B^4*H*g^2*x - 256*B^4*H*x^3 + 192*B^3*H^4*g^4 + 384*B^3*H^4*g^2*x^2 + 192*B^3*H^4*x^4 + 128*B^3*H^2*g^4 - 256*B^3*H^2*g^3 + 256*B^3*H^2*g^2*x^2 - 256*B^3*H^2*g*x^2 + 128*B^3*H^2*x^4 + 64*B^3*g^4 + 128*B^3*g^2*x^2 - 16*B^3*g^2 + 64*B^3*x^4 + 16*B^3*x^2 - 256*B^2*H^3*g^2*x - 256*B^2*H^3*x^3 - 256*B^2*H*g^2*x + 96*B^2*H*g*x - 256*B^2*H*x^3 + 64*B*H^6*g^4 + 128*B*H^6*g^2*x^2 + 64*B*H^6*x^4 + 64*B*H^4*g^4 - 256*B*H^4*g^3 + 128*B*H^4*g^2*x^2 - 256*B*H^4*g*x^2 + 64*B*H^4*x^4 + 64*B*H^2*g^4 - 256*B*H^2*g^3 + 128*B*H^2*g^2*x^2 + 112*B*H^2*g^2 - 256*B*H^2*g*x^2 + 64*B*H^2*x^4 + 16*B*H^2*x^2 - B - 32*H^3*g*x)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((64*B^6*H*g^4 + 128*B^6*H*g^2*x^2 + 64*B^6*H*x^4 + 192*B^4*H^3*g^4 + 384*B^4*H^3*g^2*x^2 + 192*B^4*H^3*x^4 + 64*B^4*H*g^4 + 256*B^4*H*g^3 + 128*B^4*H*g^2*x^2 + 256*B^4*H*g*x^2 + 64*B^4*H*x^4 - 256*B^3*H^2*g^2*x - 256*B^3*H^2*x^3 + 32*B^3*g*x + 192*B^2*H^5*g^4 + 384*B^2*H^5*g^2*x^2 + 192*B^2*H^5*x^4 + 128*B^2*H^3*g^4 + 256*B^2*H^3*g^3 + 256*B^2*H^3*g^2*x^2 + 256*B^2*H^3*g*x^2 + 128*B^2*H^3*x^4 + 64*B^2*H*g^4 + 256*B^2*H*g^3 + 128*B^2*H*g^2*x^2 + 112*B^2*H*g^2 + 256*B^2*H*g*x^2 + 64*B^2*H*x^4 + 16*B^2*H*x^2 - 256*B*H^4*g^2*x - 256*B*H^4*x^3 - 256*B*H^2*g^2*x - 96*B*H^2*g*x - 256*B*H^2*x^3 + 64*H^7*g^4 + 128*H^7*g^2*x^2 + 64*H^7*x^4 + 64*H^5*g^4 + 128*H^5*g^2*x^2 + 64*H^5*x^4 + 64*H^3*g^4 + 128*H^3*g^2*x^2 - 16*H^3*g^2 + 64*H^3*x^4 + 16*H^3*x^2 - H)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-H) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (B) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((-4*B^3*g^2 + 4*B^3*x^2 + 40*B^2*H*g*x - 20*B*H^2*g^2 + 20*B*H^2*x^2 - B + 8*H^3*g*x)/2) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((-8*B^3*g*x - 20*B^2*H*g^2 + 20*B^2*H*x^2 - 40*B*H^2*g*x - 4*H^3*g^2 + 4*H^3*x^2 - H)/2) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (B) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (H) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((-8*B^3*g*x - 20*B^2*H*g^2 + 20*B^2*H*x^2 - 40*B*H^2*g*x - 4*H^3*g^2 + 4*H^3*x^2 - H)/2) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-(-4*B^3*g^2 + 4*B^3*x^2 + 40*B^2*H*g*x - 20*B*H^2*g^2 + 20*B*H^2*x^2 - B + 8*H^3*g*x)/2) * hu
  · ext i j
    fin_cases i <;> fin_cases j
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-2*(-2*B^3*g*x - 3*B^2*H*g^2 + 3*B^2*H*x^2 + 6*B*H^2*g*x + H^3*g^2 - H^3*x^2)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-2*(-B^3*g^2 + B^3*x^2 + 6*B^2*H*g*x + 3*B*H^2*g^2 - 3*B*H^2*x^2 - 2*H^3*g*x)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-(64*B^7*g^4 + 128*B^7*g^2*x^2 + 64*B^7*x^4 + 192*B^5*H^2*g^4 + 384*B^5*H^2*g^2*x^2 + 192*B^5*H^2*x^4 + 64*B^5*g^4 - 128*B^5*g^3 + 128*B^5*g^2*x^2 - 128*B^5*g*x^2 + 64*B^5*x^4 + 128*B^4*H*g^2*x + 128*B^4*H*x^3 + 192*B^3*H^4*g^4 + 384*B^3*H^4*g^2*x^2 + 192*B^3*H^4*x^4 + 128*B^3*H^2*g^4 + 256*B^3*H^2*g^2*x^2 + 128*B^3*H^2*x^4 + 64*B^3*g^4 - 128*B^3*g^3 + 128*B^3*g^2*x^2 + 48*B^3*g^2 - 128*B^3*g*x^2 + 64*B^3*x^4 + 16*B^3*x^2 + 128*B^2*H*g^2*x - 96*B^2*H*g*x + 128*B^2*H*x^3 + 64*B*H^6*g^4 + 128*B*H^6*g^2*x^2 + 64*B*H^6*x^4 + 64*B*H^4*g^4 + 128*B*H^4*g^3 + 128*B*H^4*g^2*x^2 + 128*B*H^4*g*x^2 + 64*B*H^4*x^4 + 64*B*H^2*g^4 + 128*B*H^2*g^3 + 128*B*H^2*g^2*x^2 - 80*B*H^2*g^2 + 128*B*H^2*g*x^2 + 64*B*H^2*x^4 + 16*B*H^2*x^2 - B - 128*H^5*g^2*x - 128*H^5*x^3 - 128*H^3*g^2*x + 32*H^3*g*x - 128*H^3*x^3)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-(64*B^6*H*g^4 + 128*B^6*H*g^2*x^2 + 64*B^6*H*x^4 - 128*B^5*g^2*x - 128*B^5*x^3 + 192*B^4*H^3*g^4 + 384*B^4*H^3*g^2*x^2 + 192*B^4*H^3*x^4 + 64*B^4*H*g^4 - 128*B^4*H*g^3 + 128*B^4*H*g^2*x^2 - 128*B^4*H*g*x^2 + 64*B^4*H*x^4 - 128*B^3*g^2*x - 32*B^3*g*x - 128*B^3*x^3 + 192*B^2*H^5*g^4 + 384*B^2*H^5*g^2*x^2 + 192*B^2*H^5*x^4 + 128*B^2*H^3*g^4 + 256*B^2*H^3*g^2*x^2 + 128*B^2*H^3*x^4 + 64*B^2*H*g^4 - 128*B^2*H*g^3 + 128*B^2*H*g^2*x^2 - 80*B^2*H*g^2 - 128*B^2*H*g*x^2 + 64*B^2*H*x^4 + 16*B^2*H*x^2 + 128*B*H^4*g^2*x + 128*B*H^4*x^3 + 128*B*H^2*g^2*x + 96*B*H^2*g*x + 128*B*H^2*x^3 + 64*H^7*g^4 + 128*H^7*g^2*x^2 + 64*H^7*x^4 + 64*H^5*g^4 + 128*H^5*g^3 + 128*H^5*g^2*x^2 + 128*H^5*g*x^2 + 64*H^5*x^4 + 64*H^3*g^4 + 128*H^3*g^3 + 128*H^3*g^2*x^2 + 48*H^3*g^2 + 128*H^3*g*x^2 + 64*H^3*x^4 + 16*H^3*x^2 - H)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-2*(-B^3*g^2 + B^3*x^2 + 6*B^2*H*g*x + 3*B*H^2*g^2 - 3*B*H^2*x^2 - 2*H^3*g*x)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (2*(-2*B^3*g*x - 3*B^2*H*g^2 + 3*B^2*H*x^2 + 6*B*H^2*g*x + H^3*g^2 - H^3*x^2)) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-(64*B^6*H*g^4 + 128*B^6*H*g^2*x^2 + 64*B^6*H*x^4 + 128*B^5*g^2*x + 128*B^5*x^3 + 192*B^4*H^3*g^4 + 384*B^4*H^3*g^2*x^2 + 192*B^4*H^3*x^4 + 64*B^4*H*g^4 + 128*B^4*H*g^3 + 128*B^4*H*g^2*x^2 + 128*B^4*H*g*x^2 + 64*B^4*H*x^4 + 128*B^3*g^2*x - 32*B^3*g*x + 128*B^3*x^3 + 192*B^2*H^5*g^4 + 384*B^2*H^5*g^2*x^2 + 192*B^2*H^5*x^4 + 128*B^2*H^3*g^4 + 256*B^2*H^3*g^2*x^2 + 128*B^2*H^3*x^4 + 64*B^2*H*g^4 + 128*B^2*H*g^3 + 128*B^2*H*g^2*x^2 - 80*B^2*H*g^2 + 128*B^2*H*g*x^2 + 64*B^2*H*x^4 + 16*B^2*H*x^2 - 128*B*H^4*g^2*x - 128*B*H^4*x^3 - 128*B*H^2*g^2*x + 96*B*H^2*g*x - 128*B*H^2*x^3 + 64*H^7*g^4 + 128*H^7*g^2*x^2 + 64*H^7*x^4 + 64*H^5*g^4 - 128*H^5*g^3 + 128*H^5*g^2*x^2 - 128*H^5*g*x^2 + 64*H^5*x^4 + 64*H^3*g^4 - 128*H^3*g^3 + 128*H^3*g^2*x^2 + 48*H^3*g^2 - 128*H^3*g*x^2 + 64*H^3*x^4 + 16*H^3*x^2 - H)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((64*B^7*g^4 + 128*B^7*g^2*x^2 + 64*B^7*x^4 + 192*B^5*H^2*g^4 + 384*B^5*H^2*g^2*x^2 + 192*B^5*H^2*x^4 + 64*B^5*g^4 + 128*B^5*g^3 + 128*B^5*g^2*x^2 + 128*B^5*g*x^2 + 64*B^5*x^4 - 128*B^4*H*g^2*x - 128*B^4*H*x^3 + 192*B^3*H^4*g^4 + 384*B^3*H^4*g^2*x^2 + 192*B^3*H^4*x^4 + 128*B^3*H^2*g^4 + 256*B^3*H^2*g^2*x^2 + 128*B^3*H^2*x^4 + 64*B^3*g^4 + 128*B^3*g^3 + 128*B^3*g^2*x^2 + 48*B^3*g^2 + 128*B^3*g*x^2 + 64*B^3*x^4 + 16*B^3*x^2 - 128*B^2*H*g^2*x - 96*B^2*H*g*x - 128*B^2*H*x^3 + 64*B*H^6*g^4 + 128*B*H^6*g^2*x^2 + 64*B*H^6*x^4 + 64*B*H^4*g^4 - 128*B*H^4*g^3 + 128*B*H^4*g^2*x^2 - 128*B*H^4*g*x^2 + 64*B*H^4*x^4 + 64*B*H^2*g^4 - 128*B*H^2*g^3 + 128*B*H^2*g^2*x^2 - 80*B*H^2*g^2 - 128*B*H^2*g*x^2 + 64*B*H^2*x^4 + 16*B*H^2*x^2 - B + 128*H^5*g^2*x + 128*H^5*x^3 + 128*H^3*g^2*x + 32*H^3*g*x + 128*H^3*x^3)/16) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-B) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-H) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((24*B^3*g*x - 4*B^2*H*g^2 + 4*B^2*H*x^2 - 8*B*H^2*g*x + 12*H^3*g^2 - 12*H^3*x^2 + H)/2) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((-12*B^3*g^2 + 12*B^3*x^2 - 8*B^2*H*g*x + 4*B*H^2*g^2 - 4*B*H^2*x^2 - B + 24*H^3*g*x)/2) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-H) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (B) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination ((-12*B^3*g^2 + 12*B^3*x^2 - 8*B^2*H*g*x + 4*B*H^2*g^2 - 4*B*H^2*x^2 - B + 24*H^3*g*x)/2) * hu
    · norm_num [Y1, Yi, phaseMatrix, M, Z, Matrix.mul_apply,
        Fin.sum_univ_four, Matrix.smul_apply, smul_eq_mul]
      linear_combination (-(24*B^3*g*x - 4*B^2*H*g^2 + 4*B^2*H*x^2 - 8*B*H^2*g*x + 12*H^3*g^2 - 12*H^3*x^2 + H)/2) * hu
private theorem rotated_hasRankLe_eight (x g H B : ℝ) (hu : H^2+B^2=1) :
    HasRankLe (complexTensor
      (⟨x,-g⟩ * (starRingEnd ℂ (⟨H,B⟩ : ℂ))^2)
      (- (⟨x,-g⟩ : ℂ) * (⟨H,B⟩ : ℂ)^2)) 8 := by
  let S := phaseMatrix H B
  let Q := phaseMatrix H (-B)
  have hSQ : S * Q = 1 := phase_cancel H B hu
  have back (Y E : Matrix (Fin 4) (Fin 4) ℝ) (h : Y*S = S*E) :
      S*E*Q = Y := by rw [← h, Matrix.mul_assoc, hSQ, Matrix.mul_one]
  obtain ⟨h1, hi⟩ := phase_intertwines x g H B hu
  have hx : S*er2X*Q = er2X := by
    dsimp [S, Q]
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [phaseMatrix, er2X, Matrix.mul_apply, Fin.sum_univ_four] <;>
      nlinarith
  let C : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1,0,0,0; 0,1,0,0; 0,0,H^2-B^2,-2*H*B; 0,0,2*H*B,H^2-B^2]
  have hh := hasRankLe_mul_right Q (hasRankLe_mul_left S
    (hasRankLe_slice_map C (normalized_hasRankLe_eight x g)))
  have he : (⟨x,-g⟩ : ℂ) * (starRingEnd ℂ (⟨H,B⟩ : ℂ))^2 =
      ⟨x*(H^2-B^2)-g*(2*H*B), -x*(2*H*B)-g*(H^2-B^2)⟩ := by
    apply Complex.ext <;> simp [pow_two, Complex.mul_re, Complex.mul_im] <;> ring
  have hf : -(⟨x,-g⟩ : ℂ) * (⟨H,B⟩ : ℂ)^2 =
      ⟨-x*(H^2-B^2)-g*(2*H*B), -x*(2*H*B)+g*(H^2-B^2)⟩ := by
    apply Complex.ext <;> simp [pow_two, Complex.mul_re, Complex.mul_im] <;> ring
  have h1' := back _ _ h1
  have hi' := back _ _ hi
  simp only [sub_eq_add_neg, neg_mul] at h1' hi'
  rw [he, hf]
  convert hh using 1
  funext i
  fin_cases i <;> simp [complexTensor, tensor, C, Fin.sum_univ_four, hSQ, hx,
    h1', hi', sub_eq_add_neg, neg_mul]
private theorem phase_parameters (a c : ℂ) (hn : ‖a‖ = ‖c‖)
    (hne : a ≠ starRingEnd ℂ c) :
    ∃ α z : ℂ, α.re^2+α.im^2 = 1 ∧
      z * (starRingEnd ℂ α)^2 = a ∧ -z * α^2 = c := by
  have ha : a ≠ 0 := by
    intro h
    have hc : c = 0 := norm_eq_zero.mp (by simpa [h] using hn.symm)
    exact hne (by simp [h, hc])
  obtain ⟨α, hα⟩ := IsAlgClosed.exists_pow_nat_eq (-c/a) (by norm_num : 0 < (4 : ℕ))
  have hnα : ‖α‖ = 1 := by
    have h := congrArg norm hα
    rw [norm_pow, norm_div, norm_neg, ← hn, div_self (norm_ne_zero_iff.mpr ha)] at h
    exact (pow_left_inj₀ (norm_nonneg α) zero_le_one (by norm_num : (4 : ℕ) ≠ 0)).mp
      (by simpa using h)
  have hunit : α.re^2+α.im^2 = 1 := by
    have h := Complex.sq_norm α
    rw [hnα] at h
    simpa [Complex.normSq_apply, pow_two] using h.symm
  have hac : a * α^4 = -c := by
    rw [hα]
    field_simp
  have hbar : (starRingEnd ℂ α)^2 * α^2 = 1 := by
    rw [← mul_pow, Complex.conj_mul']
    simp [hnα]
  let z := a * α^2
  have hza : z * (starRingEnd ℂ α)^2 = a := by
    dsimp [z]
    calc
      _ = a * ((starRingEnd ℂ α)^2 * α^2) := by ring
      _ = a := by rw [hbar, mul_one]
  have hzc : -z * α^2 = c := by
    dsimp [z]
    calc
      _ = -(a * α^4) := by ring
      _ = c := by rw [hac, neg_neg]
  exact ⟨α, z, hunit, hza, hzc⟩

/-- Phase covariance closes all original O2 coordinates. -/

public theorem phase_hasRankLe_eight (a c : ℂ) (hn : ‖a‖ = ‖c‖)
    (hne : a ≠ starRingEnd ℂ c) : HasRankLe (complexTensor a c) 8 := by
  obtain ⟨α, z, hunit, hza, hzc⟩ := phase_parameters a c hn hne
  have hz : (⟨z.re, -(-z.im)⟩ : ℂ) = z := by simp
  have hh := rotated_hasRankLe_eight z.re (-z.im) α.re α.im hunit
  simpa only [hz, Complex.eta, hza, hzc] using hh
/-- The real coordinate equality is an equivalent O2 hypothesis. -/

public theorem phase_hasRankLe_eight_of_sq (a c : ℂ)
    (hn : a.re^2+a.im^2 = c.re^2+c.im^2)
    (hne : a ≠ starRingEnd ℂ c) : HasRankLe (complexTensor a c) 8 := by
  apply phase_hasRankLe_eight a c _ hne
  apply (pow_left_inj₀ (norm_nonneg a) (norm_nonneg c) (by norm_num : (2 : ℕ) ≠ 0)).mp
  rw [Complex.sq_norm, Complex.sq_norm]
  simpa [Complex.normSq_apply, pow_two] using hn
/-- The new original-coordinate constructor specializes to the repository ER2 slices. -/

public theorem complexTensor_branchII (r : ℝ) :
    complexTensor 0 (r : ℂ) = er2Tensor false r 0 := by
  ext i j l
  fin_cases i <;> fin_cases j <;> fin_cases l <;>
    norm_num [complexTensor, er2Tensor, er2M, er2Z, Y1, Yi] <;> ring

public theorem complexTensor_branchIII (r : ℝ) :
    complexTensor (r : ℂ) 0 = er2Tensor true r 0 := by
  ext i j l
  fin_cases i <;> fin_cases j <;> fin_cases l <;>
    norm_num [complexTensor, er2Tensor, er2M, er2Z, Y1, Yi]

public theorem complexTensor_normalized (x g : ℝ) :
    complexTensor ⟨x,-g⟩ ⟨-x,g⟩ = tensor x g := by
  ext i j l
  fin_cases i <;> fin_cases j <;> fin_cases l <;>
    norm_num [complexTensor, tensor, Y1, Yi, M, Z] <;> ring

end Maxrank444.Real.ER2.O2
