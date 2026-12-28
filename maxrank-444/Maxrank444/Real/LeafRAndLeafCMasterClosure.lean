module

public import Maxrank444.Real.RealQuarticFactorizationDispatch
public import Maxrank444.Real.QuadricCokernelExtraction
public import Maxrank444.Real.R60ConeVertexAndR43Thm2Closure
public import Maxrank444.Real.R43TheoremOneSealed
public import Maxrank444.Real.QuaternionOvaloidClosure
public import Maxrank444.Real.OvaloidCorollaryDSealed
public import Maxrank444.Real.TheoremKSealed
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Tactic

/-!
# Master assembly for the conical and quadratic-factor leaves

The conical leaf closes without additional hypotheses. The quadratic-factor
assembly exposes its remaining geometric transport obligations as propositions;
no rank bound is silently assumed for the whole leaf.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
open scoped BigOperators

/-- The existential formulation used by the cone reduction is discharged by
R43 Theorem 1, including its nonzero kernel-vector requirement. -/
theorem master_r43 (U : Tensor3 ℝ 4 4 4)
    (h : ∃ P ∈ Submodule.span ℝ (Set.range U), P.rank = 2 ∧
      ∃ k : Fin 4 → ℝ, k ≠ 0 ∧ P *ᵥ k = 0 ∧
        ∀ X ∈ Submodule.span ℝ (Set.range U), X *ᵥ k ∈ LinearMap.range P.mulVecLin) :
    HasRankLe U 8 := by
  obtain ⟨P, hP, hr, k, hk, hPk, hX⟩ := h
  exact r43_theorem_one_hasRankLe_eight U P k hP hr hk hPk hX

private theorem basis_last (v : Fin 4 → ℝ) (hv : v ≠ 0) :
    ∃ b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ), b 3 = v := by
  classical
  have hs : LinearIndepOn ℝ id ({v} : Set (Fin 4 → ℝ)) :=
    (linearIndepOn_singleton_iff ℝ).mpr hv
  let b := Module.Basis.extend hs
  let e := b.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let j : hs.extend (Set.subset_univ _) :=
    ⟨v, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton v)⟩
  refine ⟨(b.reindex e).reindex (Equiv.swap (e j) 3), ?_⟩
  simp only [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
    Equiv.symm_apply_apply]
  exact Module.Basis.extend_apply_self hs j

private def coordPoly (b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ)) (i : Fin 4) :
    MvPolynomial (Fin 4) ℝ :=
  ∑ j : Fin 4, MvPolynomial.C (b.repr (Pi.single j 1) i) * MvPolynomial.X j

private theorem eval_coordPoly (b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ))
    (i : Fin 4) (x : Fin 4 → ℝ) : MvPolynomial.eval x (coordPoly b i) = b.repr x i := by
  have hx : (∑ j : Fin 4, x j • Pi.single j (1 : ℝ)) = x := by
    ext k
    simp [Pi.single_apply]
  conv_rhs => rw [← hx]
  simp [coordPoly, mul_comm]

private def pulledQuad (b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ))
    (Q : Matrix (Fin 3) (Fin 3) ℝ) : MvPolynomial (Fin 4) ℝ :=
  ∑ i : Fin 3, ∑ j : Fin 3,
    MvPolynomial.C (Q i j) * coordPoly b i.castSucc * coordPoly b j.castSucc

private theorem eval_pulledQuad (b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ))
    (Q : Matrix (Fin 3) (Fin 3) ℝ) (x : Fin 4 → ℝ) :
    MvPolynomial.eval x (pulledQuad b Q) =
      (fun i : Fin 3 => b.repr x i.castSucc) ⬝ᵥ
        (Q *ᵥ (fun i : Fin 3 => b.repr x i.castSucc)) := by
  simp [pulledQuad, eval_coordPoly, dotProduct, Matrix.mulVec, Finset.mul_sum,
    mul_comm, mul_left_comm]

private theorem pulledQuad_not_unit (b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ))
    (Q : Matrix (Fin 3) (Fin 3) ℝ) : ¬ IsUnit (pulledQuad b Q) := by
  intro hu
  have h := hu.map (MvPolynomial.eval (0 : Fin 4 → ℝ))
  have hz : MvPolynomial.eval (0 : Fin 4 → ℝ) (pulledQuad b Q) = 0 := by
    simp [pulledQuad, coordPoly]
  rw [hz] at h
  exact not_isUnit_zero h

/-- A nonzero rank-at-most-one contraction closes also when the contraction
itself is the zero matrix, using the sealed three-slice bound. -/
theorem master_low_rank_slice (T : Tensor3 ℝ 4 4 4) (v : Fin 4 → ℝ)
    (hv : v ≠ 0) (hr : (leafMatrix T v).rank ≤ 1) : HasRankLe T 8 :=
  rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 T v hv hr

/-- Leaf C closes unconditionally. The rank-three factorization is pulled back
through the coordinate basis before real irreducibility is used. -/
public theorem leafC_master_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hC : IsLeafCDet T) : HasRankLe T 8 := by
  classical
  obtain ⟨hirr, _, hsign, _, v, hv, hcone⟩ := hC
  by_cases hlow : (leafMatrix T v).rank ≤ 1
  · exact master_low_rank_slice T v hv hlow
  obtain ⟨b, hb⟩ := basis_last v hv
  let F := Fintype.linearCombination ℝ T
  let S : Tensor3 ℝ 4 4 4 := fun i => F (b i)
  have hmatrix (x : Fin 4 → ℝ) : leafMatrix S x = F (∑ i, x i • b i) := by
    simp [leafMatrix, S, map_sum, map_smul]
  have hrec (x : Fin 4 → ℝ) : leafMatrix S (b.repr x) = leafMatrix T x := by
    rw [hmatrix, b.sum_repr]
    rfl
  have hback : HasRankLe S 8 → HasRankLe T 8 := by
    intro h
    have he (k : Fin 4) : T k = ∑ i, b.repr (Pi.single k 1) i • S i := by
      have h := hrec (Pi.single k 1)
      simpa [leafMatrix] using h.symm
    convert hasRankLe_slice_map (fun k i => b.repr (Pi.single k 1) i) h using 1
    exact funext he
  have hS3 : S 3 = leafMatrix T v := by simp [S, hb, F, leafMatrix, Fintype.linearCombination_apply]
  have hc (x₀ x₁ x₂ s : ℝ) :
      (leafMatrix S ![x₀, x₁, x₂, s]).det =
        (leafMatrix S ![x₀, x₁, x₂, 0]).det := by
    have he : (∑ i : Fin 4, (![x₀, x₁, x₂, s] : Fin 4 → ℝ) i • b i) =
        (∑ i : Fin 4, (![x₀, x₁, x₂, 0] : Fin 4 → ℝ) i • b i) + s • v := by
      simp [Fin.sum_univ_four, hb, add_assoc]
    simp only [hmatrix, he]
    exact hcone _ s
  have hz : (leafMatrix T v).det = 0 := by
    have h := hcone 0 1
    simpa [leafMatrix] using h
  have hlt : (leafMatrix T v).rank < 4 := by
    by_contra h
    have he : (leafMatrix T v).rank = 4 :=
      le_antisymm (by simpa using (leafMatrix T v).rank_le_card_height) (by omega)
    obtain ⟨w, hw, hAw⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hz
    have heq := (leafMatrix T v).mulVecLin.finrank_range_add_finrank_ker
    change (leafMatrix T v).rank + _ = _ at heq
    have hk : LinearMap.ker (leafMatrix T v).mulVecLin = ⊥ :=
      Submodule.finrank_eq_zero.mp (by
        simp only [Module.finrank_pi, Fintype.card_fin] at heq
        omega)
    have hwmem : w ∈ LinearMap.ker (leafMatrix T v).mulVecLin := hAw
    rw [hk, Submodule.mem_bot] at hwmem
    exact hw hwmem
  have hr : (S 3).rank = 2 ∨ (S 3).rank = 3 := by rw [hS3]; omega
  rcases hr with hr | hr
  · exact hback (r43_theorem_two_rankTwo_cone_vertex_hasRankLe_eight S hc hr master_r43)
  obtain ⟨a, z, ha, hzneg⟩ := hsign
  rcases cone_rankThree_vertex_signChanging_rankOne_or_rankTwo_cofactor S hc hr
      ⟨b.repr a, by rw [hrec]; exact ha⟩
      ⟨b.repr z, by rw [hrec]; exact hzneg⟩ with h8 | ⟨Q, Φ, _, _, _, hfac⟩
  · exact hback h8
  exfalso
  have heq : detPoly T = pulledQuad b Q * pulledQuad b Φ := by
    apply MvPolynomial.funext
    intro x
    rw [eval_detPoly, map_mul, eval_pulledQuad, eval_pulledQuad, ← hrec]
    have hx : b.repr x = ![b.repr x 0, b.repr x 1, b.repr x 2, b.repr x 3] := by
      ext i; fin_cases i <;> rfl
    rw [hx]
    simpa [dotProduct, Matrix.mulVec, Fin.sum_univ_three] using
      hfac (b.repr x 0) (b.repr x 1) (b.repr x 2) (b.repr x 3)
  exact (hirr.isUnit_or_isUnit heq).elim (pulledQuad_not_unit b Q) (pulledQuad_not_unit b Φ)

/-! ## Explicit geometric inputs for Leaf R

`MasterOvaloidData` records the hypotheses of Corollary D, rather than replacing
Corollary D by an assumed rank bound. `MasterTheoremKBridge` records precisely
the passage from a persistent box net to one of the sealed Theorem K regimes.
-/

open OvaloidPointedCone OvaloidCorollaryD PersistentPfaffianNet

/-- Finite exterior-zero data, with the negative determinant convention of D. -/
structure MasterOvaloidData (T : Tensor3 ℝ 4 4 4) : Prop where
  noLine : ¬ Has4RLine (fun x => -(leafMatrix T x).det)
  noPositiveLine : NoNonnegativePositiveLine (fun x => -(leafMatrix T x).det)
  genericLine : HasGenericTransversalLine (fun x => -(leafMatrix T x).det)
  exterior : ∃ (b : Fin 4 → ℝ) (S : Finset (Fin 4 → ℝ)),
    (leafMatrix T b).det < 0 ∧ CoversExteriorZeroRays (fun x => -(leafMatrix T x).det) b S

/-- The remaining box-net to sealed-regime bridge is an explicit premise. -/
def MasterTheoremKBridge : Prop :=
  ∀ U : Tensor3 ℝ 4 4 4,
    (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
    OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U → TheoremKRegime U

/-- Corollary D wired directly to the sealed Theorem K dispatcher. -/
theorem master_ovaloid_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (h : MasterOvaloidData T) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  obtain ⟨b, S, hb, hS⟩ := h.exterior
  exact ovaloid_finite_exterior_zeros_hasRankLe_eight_of_theoremK T
    h.noLine h.noPositiveLine h.genericLine hb hS
    (fun U h1 hbox => theoremK_persistent_pfaffian_net_hasRankLe_eight U (hK U h1 hbox))

/-- Normal forms and the transport of their rank bounds back to the input.
The quaternion constructor exposes the irreducible-ovaloid obligation. The net
constructor exposes the finite-exterior data only when the top-left block is
invertible and a factorization into two real quadrics is unavailable. -/
inductive MasterSkewReduction (T : Tensor3 ℝ 4 4 4) : Prop where
  | quaternion (a b c d : ℝ) (p : Fin 3 → ℝ)
      (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d)
      (ovaloid : Irreducible (AxisOvaloid.generalSkewPoly a b c d p) →
        MasterOvaloidData (AxisOvaloid.generalSkewTensor a b c d p))
      (back : HasRankLe (AxisOvaloid.generalSkewTensor a b c d p) 8 → HasRankLe T 8)
  | coneQuaternion (g₁ g₂ g₃ p₁ p₂ p₃ : ℝ)
      (hg₁ : 0 < g₁) (hg₂ : 0 < g₂) (hg₃ : 0 < g₃)
      (back : HasRankLe (quatModelGeneral (coneSkewB g₁ g₂ g₃ p₁ p₂ p₃)) 8 →
        HasRankLe T 8)
  | net (Q E : Matrix (Fin 4) (Fin 4) ℝ)
      (geometry : (topLeftBlock (Q + E)).det ≠ 0 →
        (∃ Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ,
          (∀ x, (leafMatrix (modeB (rankTwoNetTensor Q E)) x).det =
            (x ⬝ᵥ (Q₁ *ᵥ x)) * (x ⬝ᵥ (Q₂ *ᵥ x))) ∧
          ∃ x, (leafMatrix (modeB (rankTwoNetTensor Q E)) x).det < 0) ∨
        MasterOvaloidData (modeB (rankTwoNetTensor Q E)))
      (back : HasRankLe (rankTwoNetTensor Q E) 8 → HasRankLe T 8)

/-- The singular `G` net branch closes using R43, without an ovaloid premise. -/
theorem master_singular_net_hasRankLe_eight (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : (topLeftBlock (Q + E)).det = 0) :
    HasRankLe (rankTwoNetTensor Q E) 8 := by
  obtain ⟨hP, hr, k, hk, _, _, hPk, hX, _⟩ := rankTwoNet_singularG_r43_hypothesis Q E hG
  exact hasRankLe_modeB
    (r43_theorem_one_hasRankLe_eight (modeB (rankTwoNetTensor Q E)) skewA k hP hr hk hPk hX)

/-- The repaired rank-two-net geometry: in the Lorentz case, or the cone
case with radical contained in the cofactor plane, the switched tensor has a
single possible projective singular point and a negative determinant value.
This supplies concrete input for a subsequent exterior-zero argument. -/
theorem master_rankTwo_net_geometry (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hQ : Q.IsSymm) (hE : Eᵀ = -E) (hG : (topLeftBlock (Q + E)).det ≠ 0)
    (hs : IsSignature31 Q ∨
      (IsSignature210 Q ∧ ∀ x : Fin 4 → ℝ, Q *ᵥ x = 0 → x 2 = 0 ∧ x 3 = 0)) :
    (∀ p, LeafModeSingular (modeB (rankTwoNetTensor Q E)) p →
      p = p 1 • ![0, 1, 0, 0]) ∧
    (∃ x, (leafMatrix (modeB (rankTwoNetTensor Q E)) x).det < 0) := by
  rcases hs with h31 | ⟨h210, hrad⟩
  · exact ⟨fun p hp => modeSwitched_only_singular_point_skewA_of_31_or_210RadInH
      Q E hQ hE hG (Or.inl h31) p hp,
      modeSwitched_signChanging_of_31_or_210RadInH Q E hQ hE hG (Or.inl h31)⟩
  · exact ((r3_rankTwo_cofactor_closure_and_repair Q E hQ hE h210).2 hG).2 hrad

/-- The skew and cone normal forms, including reducible branches, are closed. -/
theorem master_skew_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (h : MasterSkewReduction T) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  cases h with
  | quaternion a b c d p ha hb hc hd hO hback =>
    apply hback
    by_cases hi : Irreducible (AxisOvaloid.generalSkewPoly a b c d p)
    · exact master_ovaloid_hasRankLe_eight _ (hO hi) hK
    · exact AxisOvaloid.generalSkew_reducible_hasRankLe_eight a b c d p ha hb hc hd hi
  | coneQuaternion g₁ g₂ g₃ p₁ p₂ p₃ hg₁ hg₂ hg₃ back =>
    exact back (nonSymmetric_cone_VB_hasRankLe_eight g₁ g₂ g₃ p₁ p₂ p₃ hg₁ hg₂ hg₃)
  | net Q E hO hback =>
    apply hback
    by_cases hG : (topLeftBlock (Q + E)).det = 0
    · exact master_singular_net_hasRankLe_eight Q E hG
    rcases hO hG with ⟨Q₁, Q₂, hdet, hneg⟩ | hD
    · exact rankTwoNet_reducibleQuadrics_hasRankLe_eight Q E Q₁ Q₂ hG hdet hneg
    · exact hasRankLe_modeB (master_ovaloid_hasRankLe_eight _ hD hK)

/-- Possible geometric outputs of a rank-two radical slice reduction.
These are structural witnesses: the R43 configuration, a rank-two cone chart,
or a skew or quaternion cone normal form. -/
inductive MasterVertexReduction (T : Tensor3 ℝ 4 4 4) : Prop where
  | r43 (P : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ)
      (hP : P ∈ Submodule.span ℝ (Set.range T)) (hr : P.rank = 2)
      (hk : k ≠ 0) (hPk : P *ᵥ k = 0)
      (hX : ∀ X ∈ Submodule.span ℝ (Set.range T), X *ᵥ k ∈ LinearMap.range P.mulVecLin)
  | cone (U : Tensor3 ℝ 4 4 4)
      (hcone : ∀ x₀ x₁ x₂ s : ℝ,
        (leafMatrix U ![x₀, x₁, x₂, s]).det = (leafMatrix U ![x₀, x₁, x₂, 0]).det)
      (hr : (U 3).rank = 2) (back : HasRankLe U 8 → HasRankLe T 8)
  | skew (h : MasterSkewReduction T)

/-- The radical-slice outputs are closed using the same sealed interfaces. -/
theorem master_vertex_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (h : MasterVertexReduction T) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  cases h with
  | r43 P k hP hr hk hPk hX =>
    exact r43_theorem_one_hasRankLe_eight T P k hP hr hk hPk hX
  | cone U hc hr back =>
    exact back (r43_theorem_two_rankTwo_cone_vertex_hasRankLe_eight U hc hr master_r43)
  | skew hs => exact master_skew_hasRankLe_eight T hs hK

/-- Positive-sign factorization, used throughout the extraction interfaces. -/
def MasterPositiveFactorization (T : Tensor3 ℝ 4 4 4)
    (Q H : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x))

/-- The three congruence signatures accepted by cokernel extraction. -/
def MasterSignature (Q : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  IsSignature31 Q ∨ IsSignature22 Q ∨ IsSignature210 Q

/-- Outstanding geometric transports, quantified over inputs so they also apply
to transposed and sign-normalized tensors. These fields are deliberately
structural and do not assume a master rank bound for Leaf R. -/
structure MasterLeafRTransport : Prop where
  inertia31 : ∀ Q, HasInertia Q 3 1 → IsSignature31 Q
  inertia22 : ∀ Q, HasInertia Q 2 2 → IsSignature22 Q
  inertia210 : ∀ Q, HasInertia Q 2 1 → IsSignature210 Q
  fullCokernel : ∀ (T : Tensor3 ℝ 4 4 4) (Q H Λ : Matrix (Fin 4) (Fin 4) ℝ)
    (τ : Fin 4 → ℝ),
    MasterPositiveFactorization T Q H → Q.IsSymm → H.IsSymm →
    (∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) → (H.rank = 2 ∨ H.rank = 4) → MasterSignature Q →
    τ ≠ 0 → Λ.rank = 4 →
    (∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) →
    MasterSkewReduction T
  radicalSlice : ∀ (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ),
    MasterPositiveFactorization T Q H → Q.IsSymm → IsSignature210 Q →
    H.IsSymm → (∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) → 2 ≤ H.rank →
    v ≠ 0 → Q *ᵥ v = 0 → (leafMatrix T v).rank = 2 → MasterVertexReduction T

/-- The split-quadric parity premise is separate from normal-form transport. -/
def MasterNoOddBidegree : Prop :=
  ∀ (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ),
    MasterPositiveFactorization T Q H → Q.IsSymm → IsSignature22 Q →
    H.IsSymm → (∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) → 2 ≤ H.rank → ¬ Sig22OddBidegree T Q

private theorem signature_ne_zero (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : MasterSignature Q) : Q ≠ 0 := by
  intro hz
  rcases h with ⟨P, _, he⟩ | ⟨P, _, he⟩ | ⟨P, _, he⟩ <;>
    have hh := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 0 0) he <;>
    simp [hz] at hh

private theorem signature_nondegenerate (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : IsSignature31 Q ∨ IsSignature22 Q) : Q.det ≠ 0 := by
  intro hz
  rcases h with ⟨P, _, he⟩ | ⟨P, _, he⟩ <;>
    have hh := congrArg Matrix.det he <;>
    simp [Matrix.det_mul, Matrix.det_transpose, hz, Matrix.det_diagonal,
      Fin.prod_univ_four] at hh

private theorem transpose_leaf (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    leafMatrix (fun k => (T k)ᵀ) x = (leafMatrix T x)ᵀ := by
  simp [leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]

/-- Rank-two and rank-three linear cokernels close directly; the full-rank
case is routed to the explicitly supplied skew normal-form transport. -/
theorem master_linear_cokernel_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : MasterSignature Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hτ : τ ≠ 0) (hΛ : 2 ≤ Λ.rank)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ)
    (hG : MasterLeafRTransport) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  by_cases hH3 : H.rank = 3
  · rcases hs with hs | hs | hs
    · exact theorem_R1_rankThree_cofactor_hasRankLe_eight T Q H hdet hQ
        (signature_nondegenerate Q (Or.inl hs)) hH hp hH3 ⟨Λ, τ, hτ, hΛ, hcok⟩
    · exact r2_rankThree_cofactor_cases_hasRankLe_eight T Q H hdet hQ
        (signature_nondegenerate Q (Or.inr hs)) hH hp hH3 (Or.inl ⟨Λ, τ, hτ, hcok⟩)
    · exact r3_rankThree_cofactor_hasRankLe_eight T Q H hdet hQ hs hH hp hH3
        (Or.inl ⟨Λ, τ, hτ, hcok⟩)
  have hHle : H.rank ≤ 4 := by simpa using H.rank_le_card_height
  have hHr : H.rank = 2 ∨ H.rank = 4 := by omega
  by_cases hcone4 : IsSignature210 Q ∧ H.rank = 4 ∧ Λ.rank ≤ 3
  · exact r3_rankFour_cofactor_cases_hasRankLe_eight T Q H hdet hQ hcone4.1 hH hp
      hcone4.2.1 (Or.inl ⟨Λ, τ, hτ, hcone4.2.2, hcok⟩)
  have hle : Λ.rank ≤ 4 := by simpa using Λ.rank_le_card_height
  have hc : Λ.rank = 2 ∨ Λ.rank = 3 ∨ Λ.rank = 4 := by omega
  rcases hc with h2 | h3 | h4
  · exact lemma_R_rankTwo_zeroCorner T Λ τ _ h2 hcok
  · exact lemma_R_linear_degenerateQ_hasRankLe_eight T Λ Q H τ hdet hQ
      (signature_ne_zero Q hs) hH hp hr hτ h3 hcok
  · exact master_skew_hasRankLe_eight T
      (hG.fullCokernel T Q H Λ τ hdet hQ hH hp hHr hs hτ h4 hcok) hK

private theorem linear_either_side (T : Tensor3 ℝ 4 4 4)
    (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : MasterSignature Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hlin :
      (∃ Λ τ, τ ≠ 0 ∧ 2 ≤ Λ.rank ∧
        ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
      (∃ Λ τ, τ ≠ 0 ∧ 2 ≤ Λ.rank ∧
        ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (fun k => (T k)ᵀ) x = (x ⬝ᵥ (Q *ᵥ x)) • τ))
    (hG : MasterLeafRTransport) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  rcases hlin with ⟨Λ, τ, hτ, hΛ, hcok⟩ | ⟨Λ, τ, hτ, hΛ, hcok⟩
  · exact master_linear_cokernel_hasRankLe_eight T Q H Λ τ hdet hQ hs hH hp hr
      hτ hΛ hcok hG hK
  · exact hasRankLe_transpose
      (master_linear_cokernel_hasRankLe_eight (fun k => (T k)ᵀ) Q H Λ τ
        (fun x => by rw [transpose_leaf, Matrix.det_transpose]; exact hdet x)
        hQ hs hH hp hr hτ hΛ hcok hG hK)

/-- Smooth rank-two points on the indefinite quadric satisfy R43 in one of
the two spatial orientations. Points of rank zero or one close immediately. -/
theorem master_smooth_quadric_point_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm)
    (hp : p ≠ 0) (hqp : p ⬝ᵥ (Q *ᵥ p) = 0) (hsmooth : Q *ᵥ p ≠ 0)
    (hH : H.IsSymm) (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x))
    (hr : (leafMatrix T p).rank ≤ 2) : HasRankLe T 8 := by
  by_cases hl : (leafMatrix T p).rank ≤ 1
  · exact master_low_rank_slice T p hp hl
  have he : (leafMatrix T p).rank = 2 := by omega
  rcases r2_lemma51_r43_hypothesis T Q H p hdet hQ hqp hsmooth hH hpsd he with
    ⟨hP, hPr, k, hk, hPk, hX⟩ | ⟨hP, hPr, k, hk, hPk, hX⟩
  · exact r43_theorem_one_hasRankLe_eight T _ k hP hPr hk hPk hX
  · exact hasRankLe_transpose
      (r43_theorem_one_hasRankLe_eight (fun k => (T k)ᵀ) _ k hP hPr hk hPk hX)

/-- R1: all three cofactor ranks, with the rank-three branch unconditional. -/
theorem leafR_sig31_master_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : IsSignature31 Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hG : MasterLeafRTransport) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  by_cases h3 : H.rank = 3
  · exact r1_rankThree_cofactor_unconditional_hasRankLe_eight T Q H hdet hQ hs hH hp h3
  have h0 : H ≠ 0 := by intro hz; rw [hz, Matrix.rank_zero] at hr; omega
  rcases extract_linear_cokernel_or_kernel_sig31 T Q H hdet hQ hs hH hp h0 with h8 | hl
  · exact h8
  · exact linear_either_side T Q H hdet hQ (Or.inl hs) hH hp hr hl hG hK

/-- R2: rank-two points use Lemma 5.1 and R43; rank-three cofactors use
the parity-sensitive extraction theorem. All other linear outputs share the
same normal-form dispatcher. The odd-bidegree premise is local to this call. -/
theorem leafR_sig22_master_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : IsSignature22 Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hodd : ¬ Sig22OddBidegree T Q)
    (hG : MasterLeafRTransport) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  have hQdet : Q.det ≠ 0 := signature_nondegenerate Q (Or.inr hs)
  have point (p : Fin 4 → ℝ) (hp0 : p ≠ 0)
      (hqp : p ⬝ᵥ (Q *ᵥ p) = 0) (hrp : (leafMatrix T p).rank ≤ 2) : HasRankLe T 8 := by
    exact master_smooth_quadric_point_hasRankLe_eight T Q H p hdet hQ hp0 hqp
      (fun hz => hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨p, hp0, hz⟩)) hH hp hrp
  by_cases hex : ∃ p, p ≠ 0 ∧ p ⬝ᵥ (Q *ᵥ p) = 0 ∧ (leafMatrix T p).rank = 2
  · obtain ⟨p, hp0, hqp, hrp⟩ := hex
    exact point p hp0 hqp hrp.le
  by_cases h3 : H.rank = 3
  · exact r2_rankThree_cofactor_of_no_odd_bidegree_hasRankLe_eight T Q H hdet hQ hs hH hp h3
      (fun p hp0 hqp he => hex ⟨p, hp0, hqp, he⟩) hodd
  have h0 : H ≠ 0 := by intro hz; rw [hz, Matrix.rank_zero] at hr; omega
  rcases extract_bidegree_or_rank2_sig22 T Q H hdet hQ hs hH hp h0 with
    h8 | ⟨p, hp0, hqp, hrp⟩ | hl | hl | ho
  · exact h8
  · exact point p hp0 hqp hrp
  · exact linear_either_side T Q H hdet hQ (Or.inr (Or.inl hs)) hH hp hr (Or.inl hl) hG hK
  · exact linear_either_side T Q H hdet hQ (Or.inr (Or.inl hs)) hH hp hr (Or.inr hl) hG hK
  · exact (hodd ho).elim

/-- R3: low radical slices are separated explicitly from rank-three radical
slices. In the latter case the rank-three cofactor theorem is unconditional;
other cofactor ranks pass through linear extraction. -/
theorem leafR_sig210_master_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : IsSignature210 Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hG : MasterLeafRTransport) (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  by_cases hex : ∃ v, v ≠ 0 ∧ Q *ᵥ v = 0 ∧ (leafMatrix T v).rank ≤ 2
  · obtain ⟨v, hv, hQv, hrv⟩ := hex
    by_cases hl : (leafMatrix T v).rank ≤ 1
    · exact master_low_rank_slice T v hv hl
    have he : (leafMatrix T v).rank = 2 := by omega
    exact master_vertex_hasRankLe_eight T
      (hG.radicalSlice T Q H v hdet hQ hs hH hp hr hv hQv he) hK
  by_cases h3 : H.rank = 3
  · exact r3_rankThreeVertex_rankThreeCofactor_unconditional_hasRankLe_eight
      T Q H hdet hQ hs hH hp h3 (fun v hv hQv hr => hex ⟨v, hv, hQv, hr⟩)
  have h0 : H ≠ 0 := by intro hz; rw [hz, Matrix.rank_zero] at hr; omega
  rcases extract_linear_or_rank2_sig210 T Q H hdet hQ hs hH hp h0 with hv | hl
  · exact (hex hv).elim
  · exact linear_either_side T Q H hdet hQ (Or.inr (Or.inr hs)) hH hp hr hl hG hK

private def signMatrix : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![-1, 1, 1, 1]

private theorem signMatrix_det : signMatrix.det = -1 := by
  simp [signMatrix, Matrix.det_diagonal, Fin.prod_univ_four]

private theorem signMatrix_square : signMatrix * signMatrix = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [signMatrix, Matrix.mul_apply, Fin.sum_univ_four]

/-- Unified Leaf R assembly, including the negative product sign.

The remaining premises are displayed by name: spectral-to-congruence and
normal-form/radical-slice transports (`hG`), split-quadric parity (`hodd`),
and the persistent box-net to Theorem K regime bridge (`hK`). In particular,
this theorem does not assert that these geometric bridges have been proved.
-/
public theorem leafR_master_hasRankLe_eight (T : Tensor3 ℝ 4 4 4) (hR : IsLeafRDet T)
    (hG : MasterLeafRTransport) (hodd : MasterNoOddBidegree)
    (hK : MasterTheoremKBridge) : HasRankLe T 8 := by
  obtain ⟨Q, H, hQ, hH, hp, hr, _, hs, _, hdet⟩ := hR
  have close (U : Tensor3 ℝ 4 4 4) (hd : MasterPositiveFactorization U Q H) :
      HasRankLe U 8 := by
    rcases hs with hs | hs | hs
    · exact leafR_sig31_master_hasRankLe_eight U Q H hd hQ (hG.inertia31 Q hs) hH hp hr hG hK
    · have h22 := hG.inertia22 Q hs
      exact leafR_sig22_master_hasRankLe_eight U Q H hd hQ h22 hH hp hr
        (hodd U Q H hd hQ h22 hH hp hr) hG hK
    · exact leafR_sig210_master_hasRankLe_eight U Q H hd hQ (hG.inertia210 Q hs) hH hp hr hG hK
  rcases hdet with hd | hd
  · exact close T hd
  let U : Tensor3 ℝ 4 4 4 := fun k => signMatrix * T k
  have hU (x : Fin 4 → ℝ) : leafMatrix U x = signMatrix * leafMatrix T x := by
    simp [U, leafMatrix, Matrix.mul_sum]
  have h8 : HasRankLe U 8 := close U (fun x => by
    rw [hU, Matrix.det_mul, signMatrix_det, hd]
    ring)
  convert hasRankLe_mul_left signMatrix h8 using 1
  funext k
  simp [U, ← Matrix.mul_assoc, signMatrix_square]

end Maxrank444.Real
