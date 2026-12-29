module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 4096
set_option maxHeartbeats 0

theorem alpha_part_20_0 : alphaPart 20 0 = 6583722115621150850312378 := by decide +kernel
theorem alpha_part_20_1 : alphaPart 20 1 = 8351575742780436598055674 := by decide +kernel
theorem alpha_part_20_2 : alphaPart 20 2 = 7074169988425417030563271 := by decide +kernel
theorem alpha_part_20_3 : alphaPart 20 3 = 7850939038932713052909889 := by decide +kernel
theorem alpha_part_20_4 : alphaPart 20 4 = 8298714555507709661908925 := by decide +kernel
theorem alpha_part_20_5 : alphaPart 20 5 = 7432649448045316239708035 := by decide +kernel
theorem alpha_part_20_6 : alphaPart 20 6 = 6226308655072953371771647 := by decide +kernel
theorem alpha_part_20_7 : alphaPart 20 7 = 5331523365684087371820519 := by decide +kernel
theorem alpha_part_20_8 : alphaPart 20 8 = 9144652643811127808906350 := by decide +kernel
theorem alpha_part_20_9 : alphaPart 20 9 = 7531898140060983043080189 := by decide +kernel
theorem alpha_part_20_10 : alphaPart 20 10 = 6634076755317598232864203 := by decide +kernel
theorem alpha_part_20_11 : alphaPart 20 11 = 9604459607952060693660817 := by decide +kernel
theorem alpha_part_20_12 : alphaPart 20 12 = 7521301662994370278141052 := by decide +kernel
theorem alpha_part_20_13 : alphaPart 20 13 = 8247497713088698418667642 := by decide +kernel
theorem alpha_part_20_14 : alphaPart 20 14 = 8708082013092462355558579 := by decide +kernel
theorem alpha_part_20_15 : alphaPart 20 15 = 5916311871482364824703916 := by decide +kernel
theorem alpha_part_20_16 : alphaPart 20 16 = 7782482544013106178616778 := by decide +kernel
theorem alpha_part_20_17 : alphaPart 20 17 = 8827588910314416545330340 := by decide +kernel
theorem alpha_part_20_18 : alphaPart 20 18 = 7424891138392077690427150 := by decide +kernel
theorem alpha_part_20_19 : alphaPart 20 19 = 10218305934189487142663813 := by decide +kernel
theorem alpha_part_20_20 : alphaPart 20 20 = 9075393884563241323694920 := by decide +kernel
theorem alpha_part_20_21 : alphaPart 20 21 = 7608519876403884280346379 := by decide +kernel
theorem alpha_part_20_22 : alphaPart 20 22 = 6640623861959092248545518 := by decide +kernel
theorem alpha_part_20_23 : alphaPart 20 23 = 8992618838477249054941271 := by decide +kernel
theorem alpha_part_20_24 : alphaPart 20 24 = 8178702366676243362450796 := by decide +kernel
theorem alpha_part_20_25 : alphaPart 20 25 = 8788944415046804388905240 := by decide +kernel
theorem alpha_part_20_26 : alphaPart 20 26 = 8476530052461734445385038 := by decide +kernel

theorem alpha_row_20 : alphaRow 20 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_20_0, alpha_part_20_1, alpha_part_20_2, alpha_part_20_3, alpha_part_20_4, alpha_part_20_5, alpha_part_20_6, alpha_part_20_7, alpha_part_20_8, alpha_part_20_9, alpha_part_20_10, alpha_part_20_11, alpha_part_20_12, alpha_part_20_13, alpha_part_20_14, alpha_part_20_15, alpha_part_20_16, alpha_part_20_17, alpha_part_20_18, alpha_part_20_19, alpha_part_20_20, alpha_part_20_21, alpha_part_20_22, alpha_part_20_23, alpha_part_20_24, alpha_part_20_25, alpha_part_20_26]
  decide +kernel

theorem alpha_part_21_0 : alphaPart 21 0 = 6816001393747001573125463 := by decide +kernel
theorem alpha_part_21_1 : alphaPart 21 1 = 7295940167357372760288214 := by decide +kernel
theorem alpha_part_21_2 : alphaPart 21 2 = 5667526674863999852729893 := by decide +kernel
theorem alpha_part_21_3 : alphaPart 21 3 = 6561671476266060218787273 := by decide +kernel
theorem alpha_part_21_4 : alphaPart 21 4 = 8191709937771000148186226 := by decide +kernel
theorem alpha_part_21_5 : alphaPart 21 5 = 8021324827500279994998707 := by decide +kernel
theorem alpha_part_21_6 : alphaPart 21 6 = 5824917230660251512186421 := by decide +kernel
theorem alpha_part_21_7 : alphaPart 21 7 = 5188303509328785210716359 := by decide +kernel
theorem alpha_part_21_8 : alphaPart 21 8 = 8006363801655211731054457 := by decide +kernel
theorem alpha_part_21_9 : alphaPart 21 9 = 8331860662295362159499265 := by decide +kernel
theorem alpha_part_21_10 : alphaPart 21 10 = 6713358362352983640713166 := by decide +kernel
theorem alpha_part_21_11 : alphaPart 21 11 = 8676257304578461614944368 := by decide +kernel
theorem alpha_part_21_12 : alphaPart 21 12 = 6628932128605888052581064 := by decide +kernel
theorem alpha_part_21_13 : alphaPart 21 13 = 6680734002725992876772296 := by decide +kernel
theorem alpha_part_21_14 : alphaPart 21 14 = 7621667220076622343713858 := by decide +kernel
theorem alpha_part_21_15 : alphaPart 21 15 = 7587485002927999406429688 := by decide +kernel
theorem alpha_part_21_16 : alphaPart 21 16 = 8093239260631958843564080 := by decide +kernel
theorem alpha_part_21_17 : alphaPart 21 17 = 6771979304356826986699132 := by decide +kernel
theorem alpha_part_21_18 : alphaPart 21 18 = 7826734334699658638320554 := by decide +kernel
theorem alpha_part_21_19 : alphaPart 21 19 = 7138132464397764400323614 := by decide +kernel
theorem alpha_part_21_20 : alphaPart 21 20 = 6700839099065960722242843 := by decide +kernel
theorem alpha_part_21_21 : alphaPart 21 21 = 5618767958258964500187833 := by decide +kernel
theorem alpha_part_21_22 : alphaPart 21 22 = 5494493217374495673940447 := by decide +kernel
theorem alpha_part_21_23 : alphaPart 21 23 = 6870918926257144897381262 := by decide +kernel
theorem alpha_part_21_24 : alphaPart 21 24 = 6560328831480575402918534 := by decide +kernel
theorem alpha_part_21_25 : alphaPart 21 25 = 8488224480597300264107314 := by decide +kernel
theorem alpha_part_21_26 : alphaPart 21 26 = 7056015670919342094575954 := by decide +kernel

theorem alpha_row_21 : alphaRow 21 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_21_0, alpha_part_21_1, alpha_part_21_2, alpha_part_21_3, alpha_part_21_4, alpha_part_21_5, alpha_part_21_6, alpha_part_21_7, alpha_part_21_8, alpha_part_21_9, alpha_part_21_10, alpha_part_21_11, alpha_part_21_12, alpha_part_21_13, alpha_part_21_14, alpha_part_21_15, alpha_part_21_16, alpha_part_21_17, alpha_part_21_18, alpha_part_21_19, alpha_part_21_20, alpha_part_21_21, alpha_part_21_22, alpha_part_21_23, alpha_part_21_24, alpha_part_21_25, alpha_part_21_26]
  decide +kernel

theorem alpha_part_22_0 : alphaPart 22 0 = 7565786731370859229081975 := by decide +kernel
theorem alpha_part_22_1 : alphaPart 22 1 = 7849302004707241922896285 := by decide +kernel
theorem alpha_part_22_2 : alphaPart 22 2 = 8262713857335541826256826 := by decide +kernel
theorem alpha_part_22_3 : alphaPart 22 3 = 7326336820402742073399675 := by decide +kernel
theorem alpha_part_22_4 : alphaPart 22 4 = 7249510475058549153090059 := by decide +kernel
theorem alpha_part_22_5 : alphaPart 22 5 = 6483978334643732926342064 := by decide +kernel
theorem alpha_part_22_6 : alphaPart 22 6 = 7001244427738391345942915 := by decide +kernel
theorem alpha_part_22_7 : alphaPart 22 7 = 6706419112166272514452294 := by decide +kernel
theorem alpha_part_22_8 : alphaPart 22 8 = 8299555184462341953016814 := by decide +kernel
theorem alpha_part_22_9 : alphaPart 22 9 = 7553356458964057187528198 := by decide +kernel
theorem alpha_part_22_10 : alphaPart 22 10 = 8259451788953498180170248 := by decide +kernel
theorem alpha_part_22_11 : alphaPart 22 11 = 8482116118541859778111852 := by decide +kernel
theorem alpha_part_22_12 : alphaPart 22 12 = 8954692122889280963092872 := by decide +kernel
theorem alpha_part_22_13 : alphaPart 22 13 = 8682871025317649389030050 := by decide +kernel
theorem alpha_part_22_14 : alphaPart 22 14 = 7601651033622648256359767 := by decide +kernel
theorem alpha_part_22_15 : alphaPart 22 15 = 7015744429922982174439405 := by decide +kernel
theorem alpha_part_22_16 : alphaPart 22 16 = 7035126052093994087899467 := by decide +kernel
theorem alpha_part_22_17 : alphaPart 22 17 = 7801511953259732882622934 := by decide +kernel
theorem alpha_part_22_18 : alphaPart 22 18 = 7728259054975895729123092 := by decide +kernel
theorem alpha_part_22_19 : alphaPart 22 19 = 6491356488651977417185531 := by decide +kernel
theorem alpha_part_22_20 : alphaPart 22 20 = 5396448976052588977173676 := by decide +kernel
theorem alpha_part_22_21 : alphaPart 22 21 = 7971469841136909954407011 := by decide +kernel
theorem alpha_part_22_22 : alphaPart 22 22 = 6479812858405510847407073 := by decide +kernel
theorem alpha_part_22_23 : alphaPart 22 23 = 8478007460272107655432661 := by decide +kernel
theorem alpha_part_22_24 : alphaPart 22 24 = 9073938261077995260889882 := by decide +kernel
theorem alpha_part_22_25 : alphaPart 22 25 = 9442165324108015217291861 := by decide +kernel
theorem alpha_part_22_26 : alphaPart 22 26 = 8717394978470531239144839 := by decide +kernel

theorem alpha_row_22 : alphaRow 22 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_22_0, alpha_part_22_1, alpha_part_22_2, alpha_part_22_3, alpha_part_22_4, alpha_part_22_5, alpha_part_22_6, alpha_part_22_7, alpha_part_22_8, alpha_part_22_9, alpha_part_22_10, alpha_part_22_11, alpha_part_22_12, alpha_part_22_13, alpha_part_22_14, alpha_part_22_15, alpha_part_22_16, alpha_part_22_17, alpha_part_22_18, alpha_part_22_19, alpha_part_22_20, alpha_part_22_21, alpha_part_22_22, alpha_part_22_23, alpha_part_22_24, alpha_part_22_25, alpha_part_22_26]
  decide +kernel

theorem alpha_part_23_0 : alphaPart 23 0 = 7175333453627924909373413 := by decide +kernel
theorem alpha_part_23_1 : alphaPart 23 1 = 7358830527983009010351028 := by decide +kernel
theorem alpha_part_23_2 : alphaPart 23 2 = 7254018247087061132381246 := by decide +kernel
theorem alpha_part_23_3 : alphaPart 23 3 = 5951730309348007549175756 := by decide +kernel
theorem alpha_part_23_4 : alphaPart 23 4 = 8035772180413845079574175 := by decide +kernel
theorem alpha_part_23_5 : alphaPart 23 5 = 8251571501311200996374468 := by decide +kernel
theorem alpha_part_23_6 : alphaPart 23 6 = 6511475449268928966550833 := by decide +kernel
theorem alpha_part_23_7 : alphaPart 23 7 = 6370206972535620814960366 := by decide +kernel
theorem alpha_part_23_8 : alphaPart 23 8 = 7623926811547851861081903 := by decide +kernel
theorem alpha_part_23_9 : alphaPart 23 9 = 4706235397899036955427198 := by decide +kernel
theorem alpha_part_23_10 : alphaPart 23 10 = 6630664217280358478203722 := by decide +kernel
theorem alpha_part_23_11 : alphaPart 23 11 = 6503237857694596838442183 := by decide +kernel
theorem alpha_part_23_12 : alphaPart 23 12 = 5641488800760234916970474 := by decide +kernel
theorem alpha_part_23_13 : alphaPart 23 13 = 7071911289987138539874825 := by decide +kernel
theorem alpha_part_23_14 : alphaPart 23 14 = 8071690117613329620041929 := by decide +kernel
theorem alpha_part_23_15 : alphaPart 23 15 = 7767883732140939555502829 := by decide +kernel
theorem alpha_part_23_16 : alphaPart 23 16 = 6128311291456391116624370 := by decide +kernel
theorem alpha_part_23_17 : alphaPart 23 17 = 7207930809622189872909973 := by decide +kernel
theorem alpha_part_23_18 : alphaPart 23 18 = 6636031996034514956576260 := by decide +kernel
theorem alpha_part_23_19 : alphaPart 23 19 = 6876658348496907786099543 := by decide +kernel
theorem alpha_part_23_20 : alphaPart 23 20 = 7666608079381588674629925 := by decide +kernel
theorem alpha_part_23_21 : alphaPart 23 21 = 6881695765730383884847823 := by decide +kernel
theorem alpha_part_23_22 : alphaPart 23 22 = 7868760234802292127958418 := by decide +kernel
theorem alpha_part_23_23 : alphaPart 23 23 = 7572756301776598487398382 := by decide +kernel
theorem alpha_part_23_24 : alphaPart 23 24 = 7638247053598994464226600 := by decide +kernel
theorem alpha_part_23_25 : alphaPart 23 25 = 5402962515066200353989755 := by decide +kernel
theorem alpha_part_23_26 : alphaPart 23 26 = 6169060834440835382594253 := by decide +kernel

theorem alpha_row_23 : alphaRow 23 ≤ 340000000000000000000000000 := by
  simp only [alphaRow, sumNat, alpha_part_23_0, alpha_part_23_1, alpha_part_23_2, alpha_part_23_3, alpha_part_23_4, alpha_part_23_5, alpha_part_23_6, alpha_part_23_7, alpha_part_23_8, alpha_part_23_9, alpha_part_23_10, alpha_part_23_11, alpha_part_23_12, alpha_part_23_13, alpha_part_23_14, alpha_part_23_15, alpha_part_23_16, alpha_part_23_17, alpha_part_23_18, alpha_part_23_19, alpha_part_23_20, alpha_part_23_21, alpha_part_23_22, alpha_part_23_23, alpha_part_23_24, alpha_part_23_25, alpha_part_23_26]
  decide +kernel


end MaxrankRdzAsymptotics.Cert999
