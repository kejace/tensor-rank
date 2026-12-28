module

public import WaringEsymm4.QModuleMacaulayBridge
import WaringEsymm4.MacaulayCoShadowCompression
import Mathlib.Algebra.Order.Antidiag.FinsuppEquiv

/-!
# Quadratic Macaulay growth and the rank-93 dimension bounds

`LogBorder.quadratic_macaulay_bound` proves the ordinary degree-two to
degree-three inequality for every finite homogeneous quadratic family.
`QModuleMacaulayBridge.quadratic_compression_unconditional` supplies the
precise premise of the existing bridge, and
`QModuleMacaulayBridge.sigma69_rank93_M_lower_bounds_unconditional`
finishes the dimension endgame.

The proof writes the family size as `choose k 2 + r`, with `r < k`,
and inducts on the number of variables. When there are fewer than `k`
variables, the complete cubic layer suffices. With exactly `k` variables,
each missing quadratic excludes `k` cubics; the multiple sets of two
distinct quadratics intersect in at most one cubic. The elementary union
estimate below therefore gives the sharp bound. With more than `k`
variables, incidence counting supplies a variable belonging to fewer than
`k` quadratics. Deleting it reduces the number of variables; its positive
cubic part is bounded by the degree-one co-shadow theorem. The two
numerical remainder cases are isolated in `quadratic_split`.
-/

set_option maxHeartbeats 200000

namespace WaringEsymm4.LogBorder
open QModule
open scoped Classical

private theorem layer_card (n q : ℕ) :
    (ordinaryLayer n q).card = (n + q - 1).choose q := by
  classical
  trans ((Finset.univ : Finset (Fin n)).finsuppAntidiag q).card
  · apply Finset.card_bij (fun u _ => Finsupp.equivFunOnFinite.symm u)
    · intro u hu
      apply Finset.mem_finsuppAntidiag.mpr
      constructor
      · simpa [degree, Finsupp.sum_fintype] using mem_ordinaryLayer.mp hu
      · exact Finset.subset_univ _
    · intro u _ v _ h
      exact Finsupp.equivFunOnFinite.symm.injective h
    · intro u hu
      refine ⟨Finsupp.equivFunOnFinite u, ?_, by simp⟩
      apply mem_ordinaryLayer.mpr
      simpa [degree, Finsupp.sum_fintype] using (Finset.mem_finsuppAntidiag.mp hu).1
  · simpa using Finset.card_finsuppAntidiag_nat_eq_choose
      (s := (Finset.univ : Finset (Fin n))) q

private theorem union_lower {α β : Type*} [DecidableEq β]
    (T : Finset α) (F : α → Finset β) (s : ℕ)
    (hsize : ∀ a ∈ T, (F a).card = s)
    (hinter : ∀ a ∈ T, ∀ b ∈ T, a ≠ b → ((F a) ∩ (F b)).card ≤ 1) :
    T.card * s ≤ (T.biUnion F).card + T.card.choose 2 := by
  classical
  induction T using Finset.induction_on with
  | empty => simp
  | @insert a T ha ih =>
    have hi := ih (fun b hb => hsize b (Finset.mem_insert_of_mem hb))
      (fun b hb c hc => hinter b (Finset.mem_insert_of_mem hb) c
        (Finset.mem_insert_of_mem hc))
    have hint : ((F a) ∩ T.biUnion F).card ≤ T.card := by
      have he : (F a) ∩ T.biUnion F = T.biUnion (fun b => F a ∩ F b) := by
        ext x
        simp only [Finset.mem_inter, Finset.mem_biUnion]
        aesop
      rw [he]
      exact Finset.card_biUnion_le.trans (by
        simpa using Finset.sum_le_sum (fun b hb => hinter a (by simp) b
          (Finset.mem_insert_of_mem hb) (by intro h; exact ha (h ▸ hb))))
    have hc := Finset.card_union_add_card_inter (F a) (T.biUnion F)
    rw [hsize a (by simp)] at hc
    rw [Finset.card_insert_of_notMem ha, Finset.biUnion_insert,
      Nat.choose_succ_succ']
    simp only [Nat.choose_one_right]
    nlinarith

private theorem quadratic_interval {k r : ℕ} (hk : 2 ≤ k) (hr : r < k) :
    macaulayUp (k.choose 2 + r) 2 = (k + 1).choose 3 + (r + 1).choose 2 := by
  simpa [macaulayUp_one] using
    macaulayUp_binomial_add (q := 1) hk (by simpa using hr)

private theorem quadratic_split {k r d : ℕ} (hk : 2 ≤ k) (hr : r < k)
    (hd : d < k) (hle : d ≤ k.choose 2 + r) :
    macaulayUp (k.choose 2 + r - d) 2 + (d + 1).choose 2 ≤
      macaulayUp (k.choose 2 + r) 2 := by
  rw [quadratic_interval hk hr]
  by_cases hdr : d ≤ r
  · have he : k.choose 2 + r - d = k.choose 2 + (r - d) := by omega
    rw [he, quadratic_interval hk (by omega)]
    have h := macaulayUp_superadditive_one (r - d) d
    simpa only [macaulayUp_one, Nat.sub_add_cancel hdr, Nat.add_assoc] using Nat.add_le_add_left h
      ((k + 1).choose 3)
  · have hk' : 1 ≤ k - 1 := by omega
    have hp := Nat.choose_succ_succ' (k - 1) 1
    simp only [Nat.reduceAdd, Nat.choose_one_right, Nat.sub_add_cancel (by omega : 1 ≤ k)] at hp
    have he : k.choose 2 + r - d = (k - 1).choose 2 + (k - 1 + r - d) := by omega
    have hv : macaulayUp (k.choose 2 + r - d) 2 =
        k.choose 3 + (k + r - d).choose 2 := by
      by_cases hk2 : 2 ≤ k - 1
      · rw [he, quadratic_interval hk2 (by omega)]
        congr 1
        · exact congrArg (fun t : ℕ => t.choose 3) (by omega)
        · exact congrArg (fun t : ℕ => t.choose 2) (by omega)
      · have he2 : k = 2 := by omega
        subst k
        have he : d = 1 ∧ r = 0 := by omega
        rcases he with ⟨rfl, rfl⟩
        norm_num
    rw [hv]
    have hpas := Nat.choose_succ_succ' k 2
    have hc1 := Nat.add_one_mul_choose_eq (k + r - d - 1) 1
    have hc2 := Nat.add_one_mul_choose_eq d 1
    have hc3 := Nat.add_one_mul_choose_eq (k - 1) 1
    have hc4 := Nat.add_one_mul_choose_eq r 1
    simp only [Nat.choose_one_right] at hc1 hc2 hc3 hc4
    have hs1 : k + r - d - 1 + 1 = k + r - d := by omega
    have hs2 : k - 1 + 1 = k := by omega
    rw [hs1] at hc1
    rw [hs2] at hc3
    have hs3 : k + r - d + d = k + r := by omega
    have hs4 : k - 1 + 1 = k := by omega
    have hkd : k - d - 1 + d + 1 = k := by omega
    nlinarith only [hs1, hkd, hc1, hc2, hc3, hc4, hpas, hs3, hs4,
      Nat.zero_le ((d - r) * (k - d - 1)),
      Nat.sub_add_cancel (by omega : r ≤ d),
      Nat.sub_add_cancel (by omega : d + 1 ≤ k)]

private theorem common_cubic_unique {n : ℕ} {a b u v : Monomial n}
    (ha : degree a = 2) (hb : degree b = 2) (hab : a ≠ b)
    (hu : degree u = 3) (hv : degree v = 3)
    (hau : a ≤ u) (hbu : b ≤ u) (hav : a ≤ v) (hbv : b ≤ v) : u = v := by
  have hsu : a ⊔ b ≤ u := sup_le hau hbu
  have hsv : a ⊔ b ≤ v := sup_le hav hbv
  have hs : degree (a ⊔ b) = 3 := by
    have hlo := degree_mono (show a ≤ a ⊔ b from le_sup_left)
    have hhi := degree_mono hsu
    by_contra hn
    have he : degree (a ⊔ b) = 2 := by omega
    exact hab ((eq_of_le_of_degree_eq le_sup_left (ha.trans he.symm)).trans
      (eq_of_le_of_degree_eq le_sup_right (hb.trans he.symm)).symm)
  exact (eq_of_le_of_degree_eq hsu (hs.trans hu.symm)).symm.trans
    (eq_of_le_of_degree_eq hsv (hs.trans hv.symm))

private noncomputable def multiples {n : ℕ} (a : Monomial n) : Finset (Monomial n) :=
  Finset.univ.image (fun i => coShadowInc i a)

private theorem multiples_card {n : ℕ} (a : Monomial n) : (multiples a).card = n := by
  classical
  rw [multiples, Finset.card_image_of_injective]
  · simp
  · intro i j he
    by_contra hn
    have hi := congrFun he i
    simp [coShadowInc, hn] at hi

private theorem multiples_mem {n : ℕ} {a u : Monomial n}
    (ha : degree a = 2) (hu : u ∈ multiples a) : degree u = 3 ∧ a ≤ u := by
  classical
  obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hu
  exact ⟨by rw [degree_coShadowInc, ha], fun j => Nat.le_add_right _ _⟩

private theorem dense_bound {k r : ℕ} (hk : 2 ≤ k) (hr : r < k)
    (A : Finset (Monomial k)) (hA : A ⊆ ordinaryLayer k 2)
    (hcard : A.card = k.choose 2 + r) :
    (ordinaryCoShadow 2 A).card ≤ macaulayUp A.card 2 := by
  classical
  let T := ordinaryLayer k 2 \ A
  let U := T.biUnion multiples
  have ht : T.card + A.card = (k + 1).choose 2 := by
    simpa [T, layer_card, Nat.add_sub_cancel] using Finset.card_sdiff_add_card_eq_card hA
  have htm : T.card + r = k := by
    have hp := Nat.choose_succ_succ' k 1
    simp only [Nat.choose_one_right, Nat.reduceAdd] at hp
    omega
  have hU : U ⊆ ordinaryLayer k 3 := by
    intro u hu
    obtain ⟨a, ha, hau⟩ := Finset.mem_biUnion.mp hu
    exact mem_ordinaryLayer.mpr (multiples_mem
      (mem_ordinaryLayer.mp (Finset.mem_sdiff.mp ha).1) hau).1
  have hdis : Disjoint U (ordinaryCoShadow 2 A) := by
    apply Finset.disjoint_left.mpr
    intro u hu huc
    obtain ⟨a, ha, hau⟩ := Finset.mem_biUnion.mp hu
    obtain ⟨ha, han⟩ := Finset.mem_sdiff.mp ha
    have hd := mem_ordinaryLayer.mp ha
    exact han ((mem_ordinaryCoShadow.mp huc).2 a hd (multiples_mem hd hau).2)
  have htotal : U.card + (ordinaryCoShadow 2 A).card ≤ (k + 2).choose 3 := by
    rw [← Finset.card_union_of_disjoint hdis]
    have hsub : U ∪ ordinaryCoShadow 2 A ⊆ ordinaryLayer k 3 := by
      apply Finset.union_subset hU
      intro u hu
      exact mem_ordinaryLayer.mpr (mem_ordinaryCoShadow.mp hu).1
    simpa [layer_card, Nat.add_sub_cancel] using Finset.card_le_card hsub
  have hl : T.card * k ≤ U.card + T.card.choose 2 := by
    apply union_lower T multiples k (fun a _ => multiples_card a)
    intro a ha b hb hab
    apply Finset.card_le_one.mpr
    intro u hu v hv
    obtain ⟨hau, hbu⟩ := Finset.mem_inter.mp hu
    obtain ⟨hav, hbv⟩ := Finset.mem_inter.mp hv
    have hda := mem_ordinaryLayer.mp (Finset.mem_sdiff.mp ha).1
    have hdb := mem_ordinaryLayer.mp (Finset.mem_sdiff.mp hb).1
    exact common_cubic_unique hda hdb hab (multiples_mem hda hau).1
      (multiples_mem hda hav).1 (multiples_mem hda hau).2
      (multiples_mem hdb hbu).2 (multiples_mem hda hav).2 (multiples_mem hdb hbv).2
  rw [hcard, quadratic_interval hk hr]
  have hp := Nat.choose_succ_succ' (k + 1) 2
  have hc := Nat.add_one_mul_choose_eq k 1
  have hr' := Nat.add_one_mul_choose_eq r 1
  have ht' := Nat.add_one_mul_choose_eq (T.card - 1) 1
  have hte : T.card - 1 + 1 = T.card := by omega
  rw [hte] at ht'
  simp only [Nat.choose_one_right, Nat.reduceAdd] at hp hc hr' ht'
  nlinarith only [hp, hc, hr', ht', htm, hl, htotal, hte]

private theorem incidence_bound {n : ℕ} (A : Finset (Monomial n))
    (hA : A ⊆ ordinaryLayer n 2) :
    (∑ i : Fin n, (A.filter (fun u => 0 < u i)).card) ≤ 2 * A.card := by
  classical
  calc
    _ = ∑ u ∈ A, ∑ i : Fin n, if 0 < u i then 1 else 0 := by
      simp_rw [Finset.card_eq_sum_ones, Finset.sum_filter]
      rw [Finset.sum_comm]
    _ ≤ ∑ u ∈ A, degree u := by
      apply Finset.sum_le_sum
      intro u _
      apply Finset.sum_le_sum
      intro i _
      split_ifs <;> omega
    _ = 2 * A.card := by
      rw [Finset.sum_congr rfl (fun u hu => mem_ordinaryLayer.mp (hA hu))]
      simp [Nat.mul_comm]

private def dropVar {n : ℕ} (i : Fin (n + 1)) (u : Monomial (n + 1)) : Monomial n :=
  fun j => u (i.succAbove j)

private theorem drop_degree {n : ℕ} (i : Fin (n + 1)) (u : Monomial (n + 1))
    (hz : u i = 0) : degree (dropVar i u) = degree u := by
  unfold degree dropVar
  rw [Fin.sum_univ_succAbove u i, hz, zero_add]

private theorem lift_degree {n : ℕ} (i : Fin (n + 1)) (u : Monomial n) :
    degree (i.insertNth 0 u) = degree u := by
  unfold degree
  rw [Fin.sum_univ_succAbove _ i]
  simp

private theorem drop_inj {n : ℕ} (i : Fin (n + 1)) {u v : Monomial (n + 1)}
    (hu : u i = 0) (hv : v i = 0) (he : dropVar i u = dropVar i v) : u = v := by
  funext j
  exact Fin.succAboveCases i (hu.trans hv.symm) (fun t => congrFun he t) j

private theorem zero_part {n : ℕ} (i : Fin (n + 1))
    (A : Finset (Monomial (n + 1))) :
    ((ordinaryCoShadow 2 A).filter (fun u => u i = 0)).card ≤
      (ordinaryCoShadow 2 ((A.filter (fun u => u i = 0)).image (dropVar i))).card := by
  classical
  apply Finset.card_le_card_of_injOn (dropVar i)
  · intro u hu
    obtain ⟨hu, hz⟩ := Finset.mem_filter.mp hu
    obtain ⟨hd, hall⟩ := mem_ordinaryCoShadow.mp hu
    apply mem_ordinaryCoShadow.mpr
    refine ⟨(drop_degree i u hz).trans hd, ?_⟩
    intro v hv hvu
    have hle : i.insertNth 0 v ≤ u := by
      intro j
      exact Fin.succAboveCases i (by simp) (fun t => by simpa [dropVar] using hvu t) j
    have hmem := hall (i.insertNth 0 v) ((lift_degree i v).trans hv) hle
    exact Finset.mem_image.mpr ⟨i.insertNth 0 v, by simp [hmem], by
      funext t; simp [dropVar]⟩
  · intro u hu v hv he
    exact drop_inj i (Finset.mem_filter.mp hu).2 (Finset.mem_filter.mp hv).2 he

private theorem divisor_card {n : ℕ} (i : Fin n) (A : Finset (Monomial n)) :
    (coShadowPositiveDivisors i A).card = (A.filter (fun u => 0 < u i)).card := by
  classical
  change ((A.filter (fun u => 0 < u i)).image (coShadowDec i)).card = _
  apply Finset.card_image_of_injOn
  intro u hu v hv he
  exact (coShadowInc_dec i u (Finset.mem_filter.mp hu).2).symm.trans
    ((congrArg (coShadowInc i) he).trans
      (coShadowInc_dec i v (Finset.mem_filter.mp hv).2))

private theorem positive_part {n : ℕ} (i : Fin n)
    (A : Finset (Monomial n)) (hA : A ⊆ ordinaryLayer n 2) :
    ((ordinaryCoShadow 2 A).filter (fun u => 0 < u i)).card ≤
      ((A.filter (fun u => 0 < u i)).card + 1).choose 2 := by
  classical
  have h := ordinaryCoShadow_positive_card_le_min (q := 2) (by omega) i A
  simp only [Nat.reduceSub] at h
  have hb := ordinaryCoShadow_card_le_macaulayUp_one (coShadowPositiveDivisors i A)
    (coShadowPositiveDivisors_subset_layer (q := 2) i hA)
  rw [macaulayUp_one, divisor_card] at hb
  exact (h.trans (min_le_right _ _)).trans hb

/-- Cubics whose every quadratic divisor belongs to the given family. -/
public noncomputable abbrev cubicClosure {n : ℕ} (A : Finset (Monomial n)) :=
  ordinaryCoShadow 2 A

/-- The degree-two to degree-three Macaulay bound in any number of variables. -/
public theorem quadratic_macaulay_bound {n : ℕ} (A : Finset (Monomial n))
    (hA : A ⊆ ordinaryLayer n 2) :
    (cubicClosure A).card ≤ macaulayUp A.card 2 := by
  classical
  induction n with
  | zero =>
    have he : ordinaryCoShadow 2 A = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro u hu
      simpa [degree] using (mem_ordinaryCoShadow.mp hu).1
    simp [cubicClosure, he]
  | succ n ih =>
    by_cases hz : A.card = 0
    · have he : ordinaryCoShadow 2 A = ∅ := by
        apply Finset.eq_empty_iff_forall_notMem.mpr
        intro u hu
        obtain ⟨v, w, _, hw, _, hwu, _⟩ :=
          monomial_split_one (mem_ordinaryCoShadow.mp hu).1
        have hm := (mem_ordinaryCoShadow.mp hu).2 w hw hwu
        rw [Finset.card_eq_zero.mp hz] at hm
        exact Finset.notMem_empty w hm
      simp [cubicClosure, he]
    have hap : 0 < A.card := by omega
    let k := macaulayTop A.card 2
    let r := A.card - k.choose 2
    have ht := macaulayTop_maximal hap (show 1 ≤ 2 by omega)
    have hk : 2 ≤ k := ht.1
    have hr : r < k := by
      simpa only [Nat.choose_one_right] using
        (macaulayTop_remainder_lt (q := 1) hap)
    have he : A.card = k.choose 2 + r := by
      have hlo : k.choose 2 ≤ A.card := ht.2.1
      dsimp [r]; omega
    by_cases hn : n + 1 < k
    · have hsub : ordinaryCoShadow 2 A ⊆ ordinaryLayer (n + 1) 3 := by
        intro u hu
        exact mem_ordinaryLayer.mpr (mem_ordinaryCoShadow.mp hu).1
      have hc := Finset.card_le_card hsub
      rw [layer_card] at hc
      have hmon := Nat.choose_le_choose 3 (show n + 1 + 3 - 1 ≤ k + 1 by omega)
      rw [he, quadratic_interval hk hr]
      exact hc.trans (hmon.trans (Nat.le_add_right _ _))
    by_cases hnk : n + 1 = k
    · have he' : A.card = (n + 1).choose 2 + r := by rw [he, hnk]
      exact dense_bound (k := n + 1) (by omega) (by omega) A hA he'
    obtain ⟨i, hi⟩ : ∃ i : Fin (n + 1), (A.filter (fun u => 0 < u i)).card < k := by
      by_contra! hall
      have hsum : (n + 1) * k ≤ ∑ i : Fin (n + 1),
          (A.filter (fun u => 0 < u i)).card := by
        have hh : (∑ _i : Fin (n + 1), k) ≤
            ∑ i : Fin (n + 1), (A.filter (fun u => 0 < u i)).card :=
          Finset.sum_le_sum (fun i _ => hall i)
        simpa [Nat.mul_comm] using hh
      have hb := incidence_bound A hA
      have hc := Nat.add_one_mul_choose_eq (k - 1) 1
      have hkm : k - 1 + 1 = k := by omega
      rw [hkm] at hc
      simp only [Nat.choose_one_right, Nat.reduceAdd] at hc
      have hprod := Nat.mul_le_mul_right k (show k + 1 ≤ n + 1 by omega)
      nlinarith [Nat.sub_add_cancel (by omega : 1 ≤ k)]
    let B := (A.filter (fun u => u i = 0)).image (dropVar i)
    have hB : B ⊆ ordinaryLayer n 2 := by
      intro v hv
      obtain ⟨u, hu, rfl⟩ := Finset.mem_image.mp hv
      obtain ⟨hu, hz⟩ := Finset.mem_filter.mp hu
      exact mem_ordinaryLayer.mpr ((drop_degree i u hz).trans (mem_ordinaryLayer.mp (hA hu)))
    have hBc : B.card = (A.filter (fun u => u i = 0)).card := by
      apply Finset.card_image_iff.mpr
      intro u hu v hv huv
      exact drop_inj i (Finset.mem_filter.mp hu).2 (Finset.mem_filter.mp hv).2 huv
    have hsplit := A.card_filter_add_card_filter_not (fun u => u i = 0)
    simp only [← Nat.pos_iff_ne_zero] at hsplit
    have hBval : B.card = k.choose 2 + r - (A.filter (fun u => 0 < u i)).card := by omega
    have hrec := ih B hB
    have hzero := zero_part i A
    change ((ordinaryCoShadow 2 A).filter (fun u => u i = 0)).card ≤
      (cubicClosure B).card at hzero
    have hpos := positive_part i A hA
    have hcs := (ordinaryCoShadow 2 A).card_filter_add_card_filter_not (fun u => u i = 0)
    simp only [← Nat.pos_iff_ne_zero] at hcs
    have hnum := quadratic_split hk hr hi
      (show (A.filter (fun u => 0 < u i)).card ≤ k.choose 2 + r by omega)
    rw [← hBval, ← he] at hnum
    exact (by omega : (ordinaryCoShadow 2 A).card ≤ macaulayUp A.card 2)


end WaringEsymm4.LogBorder

namespace WaringEsymm4.QModuleMacaulayBridge
open QModule LogBorder SexticNineUnconditional94

/-- The precise quadratic compression premise of the rank-93 bridge. -/
public theorem quadratic_compression_unconditional
    (A : Finset (Monomial 9)) (hA : A ⊆ ordinaryLayer 9 2) :
    (ordinaryCoShadow 2 A).card ≤ macaulayUp A.card 2 :=
  quadratic_macaulay_bound A hA

/-- The non-squarefree quotient dimension, named as in the Macaulay endgame. -/
public noncomputable abbrev nonSquarefreeDim {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (d : ℕ) : ℕ := moduleDimension S d

/-- Unconditional lower bounds at rank 93 in degrees four, five, and six. -/
public theorem sigma69_rank93_M_lower_bounds_unconditional
    (S : SaturatedTheoremKData 9 93) :
    15 ≤ nonSquarefreeDim S 4 ∧ 35 ≤ nonSquarefreeDim S 5 ∧ 65 ≤ nonSquarefreeDim S 6 :=
  sigma69_rank93_M_lower_bounds_of_quadratic_compression S quadratic_compression_unconditional


end WaringEsymm4.QModuleMacaulayBridge
