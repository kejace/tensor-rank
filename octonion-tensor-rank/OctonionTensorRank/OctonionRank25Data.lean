module

public import OctonionTensorRank.OctonionRank25Data0
public import OctonionTensorRank.OctonionRank25Data1
public import OctonionTensorRank.OctonionRank25Data2
public import OctonionTensorRank.OctonionRank25Sparse
public import Mathlib.Data.Rat.Defs
import Mathlib.Tactic

/-! Exact integer data from `cert_TO_V4_r25_with_R.json`.
No decimal approximation or external arithmetic oracle is used in the proofs.
The right inverse is stored in 150 separate, directly accessible array rows.
-/
set_option Elab.async false
set_option trace.profiler true
set_option trace.profiler.threshold 2000

@[expose] public section
namespace OctonionTensorRank.Rank25Cert

def xData : Array Int := #[
  -1306088419634, -2114466145201, -71645785543, 109705024496, -1373752635148, 1845871159240, 440476680618, 166850273216, -634337694354, -6182912566939,
  1358464764025, -1577910838482, -597223555093, -2076194128654, -243546649543, 557012147805, 144950757221, 5577823438675, -316299859011, 135079283499,
  -1601425928913, 1449051693491, -1585994951724, -4015692434132, 1804017085485, 7532517747698, -657526740285, -853899672671, -325022770241, 1460814658103,
  -259878859304, 202071868864, -571039485547, 4494912004794, -3584020018217, 3359891337951, -701766587082, 702445977680, 163792407362, 449131044797,
  -1800363339141, -8062756299498, 135174934395, 1113887617884, 221979049127, -2119305116999, 420573713854, -675272687373, 726504694046, 927293201402,
  472528839416, 586559495968, -2981925736516, 1164461341098, 858200302357, 482122854597, -2693370702174, -5705627189017, -416478596703, -21035385369,
  -459993527032, 392786733039, 427748754185, 447499505729, -124830630804, -140242346234, 290567015482, 220819551154, -7024679689083, 1635995233974,
  47760116525, -9847661167, -3994791600751, -6469356876876, 2393485822990, 122491851602, -2779294559691, 1229014887462, -22391283238, -509128351000,
  73971721597, 198845296060, -13911486934, 8322914237, 6846526724091, -1763623476550, -85551106647, 39540094479, -3621513804153, -6457743061877,
  1929869294483, 201837778713, -2355435867869, 1295002481503, -419588329420, -788099808973, -757053784359, -346815635351, -33056256213, -630866427819,
  -691137045432, -957835509203, -3163051036557, 1600226028215, 2465608542437, -2406988563127, -172898005952, 940409878998, -217002700641, -22798452748,
  -5363983413636, 3389899704392, 69126555555, -1427945115595, -280823648444, 545214314157, -423496347662, -42918912917, 6900483619817, -2725723964580,
  -1006416624401, 1106838253230, 129623437152, 978861699038, 272742449892, -1087471258367, -6581087953331, 3475643269824, -294814975037, -3745393010166,
  2536523356259, -5648780892358, -487946485247, -211582974970, 320842777582, -109796818511, -1700026053941, 1624865686078, 84256306941, 1393739153839,
  479562678088, -609880974437, -6725009853188, 3809984138720, -259202960522, -6842045618629, -2912076326609, -6270656114746, -4561302773717, 5202063259444]

def rData (p : Nat) : Array (Array Int) :=
  (if p < 75 then (if p < 37 then (if p < 18 then (if p < 9 then (if p < 4 then (if p < 2 then (if p < 1 then r0 else r1) else (if p < 3 then r2 else r3)) else (if p < 6 then (if p < 5 then r4 else r5) else (if p < 7 then r6 else (if p < 8 then r7 else r8)))) else (if p < 13 then (if p < 11 then (if p < 10 then r9 else r10) else (if p < 12 then r11 else r12)) else (if p < 15 then (if p < 14 then r13 else r14) else (if p < 16 then r15 else (if p < 17 then r16 else r17))))) else (if p < 27 then (if p < 22 then (if p < 20 then (if p < 19 then r18 else r19) else (if p < 21 then r20 else r21)) else (if p < 24 then (if p < 23 then r22 else r23) else (if p < 25 then r24 else (if p < 26 then r25 else r26)))) else (if p < 32 then (if p < 29 then (if p < 28 then r27 else r28) else (if p < 30 then r29 else (if p < 31 then r30 else r31))) else (if p < 34 then (if p < 33 then r32 else r33) else (if p < 35 then r34 else (if p < 36 then r35 else r36)))))) else (if p < 56 then (if p < 46 then (if p < 41 then (if p < 39 then (if p < 38 then r37 else r38) else (if p < 40 then r39 else r40)) else (if p < 43 then (if p < 42 then r41 else r42) else (if p < 44 then r43 else (if p < 45 then r44 else r45)))) else (if p < 51 then (if p < 48 then (if p < 47 then r46 else r47) else (if p < 49 then r48 else (if p < 50 then r49 else r50))) else (if p < 53 then (if p < 52 then r51 else r52) else (if p < 54 then r53 else (if p < 55 then r54 else r55))))) else (if p < 65 then (if p < 60 then (if p < 58 then (if p < 57 then r56 else r57) else (if p < 59 then r58 else r59)) else (if p < 62 then (if p < 61 then r60 else r61) else (if p < 63 then r62 else (if p < 64 then r63 else r64)))) else (if p < 70 then (if p < 67 then (if p < 66 then r65 else r66) else (if p < 68 then r67 else (if p < 69 then r68 else r69))) else (if p < 72 then (if p < 71 then r70 else r71) else (if p < 73 then r72 else (if p < 74 then r73 else r74))))))) else (if p < 112 then (if p < 93 then (if p < 84 then (if p < 79 then (if p < 77 then (if p < 76 then r75 else r76) else (if p < 78 then r77 else r78)) else (if p < 81 then (if p < 80 then r79 else r80) else (if p < 82 then r81 else (if p < 83 then r82 else r83)))) else (if p < 88 then (if p < 86 then (if p < 85 then r84 else r85) else (if p < 87 then r86 else r87)) else (if p < 90 then (if p < 89 then r88 else r89) else (if p < 91 then r90 else (if p < 92 then r91 else r92))))) else (if p < 102 then (if p < 97 then (if p < 95 then (if p < 94 then r93 else r94) else (if p < 96 then r95 else r96)) else (if p < 99 then (if p < 98 then r97 else r98) else (if p < 100 then r99 else (if p < 101 then r100 else r101)))) else (if p < 107 then (if p < 104 then (if p < 103 then r102 else r103) else (if p < 105 then r104 else (if p < 106 then r105 else r106))) else (if p < 109 then (if p < 108 then r107 else r108) else (if p < 110 then r109 else (if p < 111 then r110 else r111)))))) else (if p < 131 then (if p < 121 then (if p < 116 then (if p < 114 then (if p < 113 then r112 else r113) else (if p < 115 then r114 else r115)) else (if p < 118 then (if p < 117 then r116 else r117) else (if p < 119 then r118 else (if p < 120 then r119 else r120)))) else (if p < 126 then (if p < 123 then (if p < 122 then r121 else r122) else (if p < 124 then r123 else (if p < 125 then r124 else r125))) else (if p < 128 then (if p < 127 then r126 else r127) else (if p < 129 then r128 else (if p < 130 then r129 else r130))))) else (if p < 140 then (if p < 135 then (if p < 133 then (if p < 132 then r131 else r132) else (if p < 134 then r133 else r134)) else (if p < 137 then (if p < 136 then r135 else r136) else (if p < 138 then r137 else (if p < 139 then r138 else r139)))) else (if p < 145 then (if p < 142 then (if p < 141 then r140 else r141) else (if p < 143 then r142 else (if p < 144 then r143 else r144))) else (if p < 147 then (if p < 146 then r145 else r146) else (if p < 148 then r147 else (if p < 149 then r148 else r149))))))))

def X (p : Nat) : Int := xData[p]!
def R (p q : Nat) : Int := ((rData p)[q / 16]!)[q % 16]!
def dx : Int := 1000000000000
def dr : Int := 1000000

/-- Lexicographically ordered invariant triples, exactly as in the Python input. -/
def triple (q : Nat) : Nat × Nat × Nat :=
  let i := q / 16
  let j := q / 2 % 8
  (i, j, 2 * Nat.xor (i / 2) (j / 2) + q % 2)

/-- Cayley–Dickson basis products: output index and sign, recursively doubled.
The convention is `(a,b)(c,d) = (ac - conj(d)b, da + b conj(c))`. -/
def basisMul : Nat → Nat → Nat → Nat × Int
  | 0, _, _ => (0, 1)
  | n + 1, i, j =>
    let h := 2 ^ n
    if i < h then
      if j < h then basisMul n i j
      else let z := basisMul n (j - h) i; (z.1 + h, z.2)
    else if j < h then
      let z := basisMul n (i - h) j
      (z.1 + h, z.2 * (if j = 0 then 1 else -1))
    else
      let z := basisMul n (j - h) (i - h)
      (z.1, -z.2 * (if j - h = 0 then 1 else -1))

def tensorEntry (i j k : Nat) : Int :=
  let z := basisMul 3 i j
  if k = z.1 then z.2 else 0

def residual (q : Nat) : Int :=
  let (i,j,k) := triple q
  4 * ((List.range 6).foldl (fun s t =>
    s + X (8*t+i) * X (48+8*t+j) * X (96+8*t+k)) 0) +
  (if i < 2 ∧ j < 2 ∧ k < 2 then X (144+i)*X (146+j)*X (148+k) else 0) -
  tensorEntry i j k * dx^3

/-- Uncached sparse Jacobian row, scaled by `dx²`. -/
def sparseSpec (q : Nat) : List (Nat × Int) :=
  let (i,j,k) := triple q
  (List.range 6).flatMap (fun t =>
    [(8*t+i, 4*X (48+8*t+j)*X (96+8*t+k)),
     (48+8*t+j, 4*X (8*t+i)*X (96+8*t+k)),
     (96+8*t+k, 4*X (8*t+i)*X (48+8*t+j))]) ++
  (if i < 2 ∧ j < 2 ∧ k < 2 then
    [(144+i, X (146+j)*X (148+k)),
     (146+j, X (144+i)*X (148+k)),
     (148+k, X (144+i)*X (146+j))] else [])

def jr (q col : Nat) : Int :=
  (sparse q).foldl (fun s e => s + e.2 * R e.1 col) 0

/-- Column chunks keep each individual reduction below the kernel time budget. -/
def alphaPart (q b : Nat) : Nat :=
  (List.range 16).foldl (fun s col =>
    s + (jr q (16*b+col) - if q = 16*b+col then dx^2*dr else 0).natAbs) 0

def alphaRow (q : Nat) : Nat :=
  (List.range 8).foldl (fun s b => s + alphaPart q b) 0

def rRow (p : Nat) : Nat :=
  (List.range 128).foldl (fun s q => s + (R p q).natAbs) 0

def eps : ℚ := 8581613058795850733589783 / 62500000000000000000000000000000000
def alpha : ℚ := 5540742913947356100864311983 / 500000000000000000000000000000
def rNorm : ℚ := 100282453 / 200000
def cOne : ℚ := 360185576837611 / 500000000000
def rho : ℚ := 1 / 1000000000
def theta : ℚ := 12300356828385459531828158766667 / 64000000000000000000000000000000
def epsBound : Nat := 137305808940733611737436528
def alphaBound : Nat := 11081485827894712201728623966
def rBound : Nat := 501412265

set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem scalar_checks :
    0 < rho ∧ 0 ≤ rNorm ∧ 0 ≤ cOne ∧
    alpha + cOne * rNorm^2 * rho + 75 * rNorm^3 * rho^2 = theta ∧
    theta < 1 ∧ eps ≤ (1 - theta) * rho := by
  decide +kernel

/-- A conservative C₁=1350 also satisfies the Krawczyk scalar conditions. -/
theorem conservative_scalar_checks :
    alpha + 1350*rNorm^2*rho + 75*rNorm^3*rho^2 < 1 ∧
    eps ≤ (1-(alpha + 1350*rNorm^2*rho + 75*rNorm^3*rho^2))*rho := by
  decide +kernel

theorem x_bound : ∀ p : Fin 150, (X p).natAbs ≤ 9 * 1000000000000 := by
  decide +kernel

theorem sparse_correct_0 : ∀ q : Fin 8,
    sparse (0+q.val) = sparseSpec (0+q.val) := by
  decide +kernel

theorem residual_bound_0 : ∀ q : Fin 8,
    (residual (0+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_1 : ∀ q : Fin 8,
    sparse (8+q.val) = sparseSpec (8+q.val) := by
  decide +kernel

theorem residual_bound_1 : ∀ q : Fin 8,
    (residual (8+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_2 : ∀ q : Fin 8,
    sparse (16+q.val) = sparseSpec (16+q.val) := by
  decide +kernel

theorem residual_bound_2 : ∀ q : Fin 8,
    (residual (16+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_3 : ∀ q : Fin 8,
    sparse (24+q.val) = sparseSpec (24+q.val) := by
  decide +kernel

theorem residual_bound_3 : ∀ q : Fin 8,
    (residual (24+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_4 : ∀ q : Fin 8,
    sparse (32+q.val) = sparseSpec (32+q.val) := by
  decide +kernel

theorem residual_bound_4 : ∀ q : Fin 8,
    (residual (32+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_5 : ∀ q : Fin 8,
    sparse (40+q.val) = sparseSpec (40+q.val) := by
  decide +kernel

theorem residual_bound_5 : ∀ q : Fin 8,
    (residual (40+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_6 : ∀ q : Fin 8,
    sparse (48+q.val) = sparseSpec (48+q.val) := by
  decide +kernel

theorem residual_bound_6 : ∀ q : Fin 8,
    (residual (48+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_7 : ∀ q : Fin 8,
    sparse (56+q.val) = sparseSpec (56+q.val) := by
  decide +kernel

theorem residual_bound_7 : ∀ q : Fin 8,
    (residual (56+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_8 : ∀ q : Fin 8,
    sparse (64+q.val) = sparseSpec (64+q.val) := by
  decide +kernel

theorem residual_bound_8 : ∀ q : Fin 8,
    (residual (64+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_9 : ∀ q : Fin 8,
    sparse (72+q.val) = sparseSpec (72+q.val) := by
  decide +kernel

theorem residual_bound_9 : ∀ q : Fin 8,
    (residual (72+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_10 : ∀ q : Fin 8,
    sparse (80+q.val) = sparseSpec (80+q.val) := by
  decide +kernel

theorem residual_bound_10 : ∀ q : Fin 8,
    (residual (80+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_11 : ∀ q : Fin 8,
    sparse (88+q.val) = sparseSpec (88+q.val) := by
  decide +kernel

theorem residual_bound_11 : ∀ q : Fin 8,
    (residual (88+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_12 : ∀ q : Fin 8,
    sparse (96+q.val) = sparseSpec (96+q.val) := by
  decide +kernel

theorem residual_bound_12 : ∀ q : Fin 8,
    (residual (96+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_13 : ∀ q : Fin 8,
    sparse (104+q.val) = sparseSpec (104+q.val) := by
  decide +kernel

theorem residual_bound_13 : ∀ q : Fin 8,
    (residual (104+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_14 : ∀ q : Fin 8,
    sparse (112+q.val) = sparseSpec (112+q.val) := by
  decide +kernel

theorem residual_bound_14 : ∀ q : Fin 8,
    (residual (112+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem sparse_correct_15 : ∀ q : Fin 8,
    sparse (120+q.val) = sparseSpec (120+q.val) := by
  decide +kernel

theorem residual_bound_15 : ∀ q : Fin 8,
    (residual (120+q.val)).natAbs ≤ epsBound := by
  decide +kernel

theorem r_bound_0 : ∀ p : Fin 8, rRow (0+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_1 : ∀ p : Fin 8, rRow (8+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_2 : ∀ p : Fin 8, rRow (16+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_3 : ∀ p : Fin 8, rRow (24+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_4 : ∀ p : Fin 8, rRow (32+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_5 : ∀ p : Fin 8, rRow (40+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_6 : ∀ p : Fin 8, rRow (48+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_7 : ∀ p : Fin 8, rRow (56+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_8 : ∀ p : Fin 8, rRow (64+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_9 : ∀ p : Fin 8, rRow (72+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_10 : ∀ p : Fin 8, rRow (80+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_11 : ∀ p : Fin 8, rRow (88+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_12 : ∀ p : Fin 8, rRow (96+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_13 : ∀ p : Fin 8, rRow (104+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_14 : ∀ p : Fin 8, rRow (112+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_15 : ∀ p : Fin 8, rRow (120+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_16 : ∀ p : Fin 8, rRow (128+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_17 : ∀ p : Fin 8, rRow (136+p.val) ≤ rBound := by
  decide +kernel

theorem r_bound_18 : ∀ p : Fin 6, rRow (144+p.val) ≤ rBound := by
  decide +kernel

end OctonionTensorRank.Rank25Cert
