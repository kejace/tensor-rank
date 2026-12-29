module

public import OctonionTensorRank.OctonionRank25Data
import Mathlib.Tactic

set_option Elab.async false
set_option trace.profiler true
set_option trace.profiler.threshold 2000

@[expose] public section
namespace OctonionTensorRank.Rank25Cert
set_option maxRecDepth 8192
set_option maxHeartbeats 0

theorem alpha_part_16_0 : alphaPart 16 0 = 808311406771501852090158243 := by
  decide +kernel

theorem alpha_part_16_1 : alphaPart 16 1 = 731291630645840461798596481 := by
  decide +kernel

theorem alpha_part_16_2 : alphaPart 16 2 = 1061282195332059306938353402 := by
  decide +kernel

theorem alpha_part_16_3 : alphaPart 16 3 = 738262500909895046930315474 := by
  decide +kernel

theorem alpha_part_16_4 : alphaPart 16 4 = 1113540641423238407517686943 := by
  decide +kernel

theorem alpha_part_16_5 : alphaPart 16 5 = 683783807734375595363128882 := by
  decide +kernel

theorem alpha_part_16_6 : alphaPart 16 6 = 707288476553939638759699606 := by
  decide +kernel

theorem alpha_part_16_7 : alphaPart 16 7 = 907027358671770598196519720 := by
  decide +kernel

theorem alpha_row_16 : alphaRow 16 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_16_0, alpha_part_16_1, alpha_part_16_2, alpha_part_16_3, alpha_part_16_4, alpha_part_16_5, alpha_part_16_6, alpha_part_16_7, alphaBound, Nat.zero_add]

theorem alpha_part_17_0 : alphaPart 17 0 = 848127336384741239010754173 := by
  decide +kernel

theorem alpha_part_17_1 : alphaPart 17 1 = 612273360679178875885205316 := by
  decide +kernel

theorem alpha_part_17_2 : alphaPart 17 2 = 718403104398190330240606978 := by
  decide +kernel

theorem alpha_part_17_3 : alphaPart 17 3 = 1118101098004507810774666857 := by
  decide +kernel

theorem alpha_part_17_4 : alphaPart 17 4 = 810140726512966118238856933 := by
  decide +kernel

theorem alpha_part_17_5 : alphaPart 17 5 = 873862612338495427414161443 := by
  decide +kernel

theorem alpha_part_17_6 : alphaPart 17 6 = 756392167281479140838706981 := by
  decide +kernel

theorem alpha_part_17_7 : alphaPart 17 7 = 697629328917582934846674078 := by
  decide +kernel

theorem alpha_row_17 : alphaRow 17 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_17_0, alpha_part_17_1, alpha_part_17_2, alpha_part_17_3, alpha_part_17_4, alpha_part_17_5, alpha_part_17_6, alpha_part_17_7, alphaBound, Nat.zero_add]

theorem alpha_part_18_0 : alphaPart 18 0 = 1653453006873342599162336253 := by
  decide +kernel

theorem alpha_part_18_1 : alphaPart 18 1 = 1528595030176753664071360559 := by
  decide +kernel

theorem alpha_part_18_2 : alphaPart 18 2 = 1612609798702768078495701872 := by
  decide +kernel

theorem alpha_part_18_3 : alphaPart 18 3 = 1194035024048106495304539161 := by
  decide +kernel

theorem alpha_part_18_4 : alphaPart 18 4 = 1499682468359162763992731304 := by
  decide +kernel

theorem alpha_part_18_5 : alphaPart 18 5 = 1316109566645766694948513292 := by
  decide +kernel

theorem alpha_part_18_6 : alphaPart 18 6 = 1032770778967287434801918822 := by
  decide +kernel

theorem alpha_part_18_7 : alphaPart 18 7 = 1244230154121524470951522703 := by
  decide +kernel

theorem alpha_row_18 : alphaRow 18 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_18_0, alpha_part_18_1, alpha_part_18_2, alpha_part_18_3, alpha_part_18_4, alpha_part_18_5, alpha_part_18_6, alpha_part_18_7, alphaBound, Nat.zero_add]

theorem alpha_part_19_0 : alphaPart 19 0 = 1295374263871230695633689018 := by
  decide +kernel

theorem alpha_part_19_1 : alphaPart 19 1 = 1137191353681748175949671580 := by
  decide +kernel

theorem alpha_part_19_2 : alphaPart 19 2 = 1086182672768326663555539296 := by
  decide +kernel

theorem alpha_part_19_3 : alphaPart 19 3 = 1808404680552436768583790742 := by
  decide +kernel

theorem alpha_part_19_4 : alphaPart 19 4 = 1230612784057721183786106678 := by
  decide +kernel

theorem alpha_part_19_5 : alphaPart 19 5 = 1295075674583003958093176254 := by
  decide +kernel

theorem alpha_part_19_6 : alphaPart 19 6 = 1380219208864676273266784266 := by
  decide +kernel

theorem alpha_part_19_7 : alphaPart 19 7 = 1247539340636890039606588868 := by
  decide +kernel

theorem alpha_row_19 : alphaRow 19 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_19_0, alpha_part_19_1, alpha_part_19_2, alpha_part_19_3, alpha_part_19_4, alpha_part_19_5, alpha_part_19_6, alpha_part_19_7, alphaBound, Nat.zero_add]

theorem alpha_part_20_0 : alphaPart 20 0 = 348340211913714452816226072 := by
  decide +kernel

theorem alpha_part_20_1 : alphaPart 20 1 = 374634435182376683524485052 := by
  decide +kernel

theorem alpha_part_20_2 : alphaPart 20 2 = 280957318953288910901940772 := by
  decide +kernel

theorem alpha_part_20_3 : alphaPart 20 3 = 347304082104600148381184276 := by
  decide +kernel

theorem alpha_part_20_4 : alphaPart 20 4 = 387382726074668027865115296 := by
  decide +kernel

theorem alpha_part_20_5 : alphaPart 20 5 = 368362443047501631849369428 := by
  decide +kernel

theorem alpha_part_20_6 : alphaPart 20 6 = 316034205775297240661512060 := by
  decide +kernel

theorem alpha_part_20_7 : alphaPart 20 7 = 348923882807318051697296292 := by
  decide +kernel

theorem alpha_row_20 : alphaRow 20 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_20_0, alpha_part_20_1, alpha_part_20_2, alpha_part_20_3, alpha_part_20_4, alpha_part_20_5, alpha_part_20_6, alpha_part_20_7, alphaBound, Nat.zero_add]

theorem alpha_part_21_0 : alphaPart 21 0 = 397678952645921411393740180 := by
  decide +kernel

theorem alpha_part_21_1 : alphaPart 21 1 = 550242059012320204716789600 := by
  decide +kernel

theorem alpha_part_21_2 : alphaPart 21 2 = 684613435975139055505558184 := by
  decide +kernel

theorem alpha_part_21_3 : alphaPart 21 3 = 528044939919025195426826864 := by
  decide +kernel

theorem alpha_part_21_4 : alphaPart 21 4 = 452575158196863223520748980 := by
  decide +kernel

theorem alpha_part_21_5 : alphaPart 21 5 = 502665287845994834083314468 := by
  decide +kernel

theorem alpha_part_21_6 : alphaPart 21 6 = 565835236804861965581114484 := by
  decide +kernel

theorem alpha_part_21_7 : alphaPart 21 7 = 477048936320039482679935464 := by
  decide +kernel

theorem alpha_row_21 : alphaRow 21 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_21_0, alpha_part_21_1, alpha_part_21_2, alpha_part_21_3, alpha_part_21_4, alpha_part_21_5, alpha_part_21_6, alpha_part_21_7, alphaBound, Nat.zero_add]

theorem alpha_part_22_0 : alphaPart 22 0 = 181423208787300116924215076 := by
  decide +kernel

theorem alpha_part_22_1 : alphaPart 22 1 = 169597077359799863038718044 := by
  decide +kernel

theorem alpha_part_22_2 : alphaPart 22 2 = 201961956226568306963854580 := by
  decide +kernel

theorem alpha_part_22_3 : alphaPart 22 3 = 190605410823971205526578320 := by
  decide +kernel

theorem alpha_part_22_4 : alphaPart 22 4 = 176743654803945002483943216 := by
  decide +kernel

theorem alpha_part_22_5 : alphaPart 22 5 = 194664309968117007285383600 := by
  decide +kernel

theorem alpha_part_22_6 : alphaPart 22 6 = 250927808206882598514271304 := by
  decide +kernel

theorem alpha_part_22_7 : alphaPart 22 7 = 179073435300486236515727456 := by
  decide +kernel

theorem alpha_row_22 : alphaRow 22 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_22_0, alpha_part_22_1, alpha_part_22_2, alpha_part_22_3, alpha_part_22_4, alpha_part_22_5, alpha_part_22_6, alpha_part_22_7, alphaBound, Nat.zero_add]

theorem alpha_part_23_0 : alphaPart 23 0 = 382213555015777610034331956 := by
  decide +kernel

theorem alpha_part_23_1 : alphaPart 23 1 = 359004190289489313507239108 := by
  decide +kernel

theorem alpha_part_23_2 : alphaPart 23 2 = 491298208801486702218826492 := by
  decide +kernel

theorem alpha_part_23_3 : alphaPart 23 3 = 531289719586055693228031284 := by
  decide +kernel

theorem alpha_part_23_4 : alphaPart 23 4 = 455619908038255842264512964 := by
  decide +kernel

theorem alpha_part_23_5 : alphaPart 23 5 = 450859301321155908958896144 := by
  decide +kernel

theorem alpha_part_23_6 : alphaPart 23 6 = 624702107973610403976073252 := by
  decide +kernel

theorem alpha_part_23_7 : alphaPart 23 7 = 450088391495969223299341816 := by
  decide +kernel

theorem alpha_row_23 : alphaRow 23 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_23_0, alpha_part_23_1, alpha_part_23_2, alpha_part_23_3, alpha_part_23_4, alpha_part_23_5, alpha_part_23_6, alpha_part_23_7, alphaBound, Nat.zero_add]

theorem alpha_part_24_0 : alphaPart 24 0 = 1121138332692438198813015488 := by
  decide +kernel

theorem alpha_part_24_1 : alphaPart 24 1 = 811728560760549303722900892 := by
  decide +kernel

theorem alpha_part_24_2 : alphaPart 24 2 = 942495217364134139440870512 := by
  decide +kernel

theorem alpha_part_24_3 : alphaPart 24 3 = 450795980529604136433561436 := by
  decide +kernel

theorem alpha_part_24_4 : alphaPart 24 4 = 696634341383943742829320896 := by
  decide +kernel

theorem alpha_part_24_5 : alphaPart 24 5 = 1043472729353572280196894460 := by
  decide +kernel

theorem alpha_part_24_6 : alphaPart 24 6 = 989026428489109815966162344 := by
  decide +kernel

theorem alpha_part_24_7 : alphaPart 24 7 = 906752209578398192282458940 := by
  decide +kernel

theorem alpha_row_24 : alphaRow 24 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_24_0, alpha_part_24_1, alpha_part_24_2, alpha_part_24_3, alpha_part_24_4, alpha_part_24_5, alpha_part_24_6, alpha_part_24_7, alphaBound, Nat.zero_add]

theorem alpha_part_25_0 : alphaPart 25 0 = 984675242545233208495864108 := by
  decide +kernel

theorem alpha_part_25_1 : alphaPart 25 1 = 669692242402210820074191560 := by
  decide +kernel

theorem alpha_part_25_2 : alphaPart 25 2 = 986010704171888652102076244 := by
  decide +kernel

theorem alpha_part_25_3 : alphaPart 25 3 = 757767399249850644256882448 := by
  decide +kernel

theorem alpha_part_25_4 : alphaPart 25 4 = 1025738493815720787660888000 := by
  decide +kernel

theorem alpha_part_25_5 : alphaPart 25 5 = 508782664690641502437954064 := by
  decide +kernel

theorem alpha_part_25_6 : alphaPart 25 6 = 869427069619676241126900700 := by
  decide +kernel

theorem alpha_part_25_7 : alphaPart 25 7 = 765026873216346350932532476 := by
  decide +kernel

theorem alpha_row_25 : alphaRow 25 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_25_0, alpha_part_25_1, alpha_part_25_2, alpha_part_25_3, alpha_part_25_4, alpha_part_25_5, alpha_part_25_6, alpha_part_25_7, alphaBound, Nat.zero_add]

theorem alpha_part_26_0 : alphaPart 26 0 = 354236825617713956551049808 := by
  decide +kernel

theorem alpha_part_26_1 : alphaPart 26 1 = 299523787914924915805996332 := by
  decide +kernel

theorem alpha_part_26_2 : alphaPart 26 2 = 299211902527051981597124852 := by
  decide +kernel

theorem alpha_part_26_3 : alphaPart 26 3 = 227974743784891208968957256 := by
  decide +kernel

theorem alpha_part_26_4 : alphaPart 26 4 = 248548146056589030891068848 := by
  decide +kernel

theorem alpha_part_26_5 : alphaPart 26 5 = 287934113509120511377206900 := by
  decide +kernel

theorem alpha_part_26_6 : alphaPart 26 6 = 324790527625965371031280668 := by
  decide +kernel

theorem alpha_part_26_7 : alphaPart 26 7 = 274140308186354118765817816 := by
  decide +kernel

theorem alpha_row_26 : alphaRow 26 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_26_0, alpha_part_26_1, alpha_part_26_2, alpha_part_26_3, alpha_part_26_4, alpha_part_26_5, alpha_part_26_6, alpha_part_26_7, alphaBound, Nat.zero_add]

theorem alpha_part_27_0 : alphaPart 27 0 = 370724480502375531292926768 := by
  decide +kernel

theorem alpha_part_27_1 : alphaPart 27 1 = 248490433422266081866652896 := by
  decide +kernel

theorem alpha_part_27_2 : alphaPart 27 2 = 282024458583530616139788232 := by
  decide +kernel

theorem alpha_part_27_3 : alphaPart 27 3 = 350738533423826115520405736 := by
  decide +kernel

theorem alpha_part_27_4 : alphaPart 27 4 = 349391980096640847982747580 := by
  decide +kernel

theorem alpha_part_27_5 : alphaPart 27 5 = 176939404052547001622289140 := by
  decide +kernel

theorem alpha_part_27_6 : alphaPart 27 6 = 278716115948483031368555628 := by
  decide +kernel

theorem alpha_part_27_7 : alphaPart 27 7 = 330014412797086056271560232 := by
  decide +kernel

theorem alpha_row_27 : alphaRow 27 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_27_0, alpha_part_27_1, alpha_part_27_2, alpha_part_27_3, alpha_part_27_4, alpha_part_27_5, alpha_part_27_6, alpha_part_27_7, alphaBound, Nat.zero_add]

theorem alpha_part_28_0 : alphaPart 28 0 = 1443359537256284970482974936 := by
  decide +kernel

theorem alpha_part_28_1 : alphaPart 28 1 = 1663153014857026119388090500 := by
  decide +kernel

theorem alpha_part_28_2 : alphaPart 28 2 = 902907404719534620817883612 := by
  decide +kernel

theorem alpha_part_28_3 : alphaPart 28 3 = 1459985964612263236089280724 := by
  decide +kernel

theorem alpha_part_28_4 : alphaPart 28 4 = 1388809821344110143023706004 := by
  decide +kernel

theorem alpha_part_28_5 : alphaPart 28 5 = 1048769735723036987624512296 := by
  decide +kernel

theorem alpha_part_28_6 : alphaPart 28 6 = 1432757107109758315756744312 := by
  decide +kernel

theorem alpha_part_28_7 : alphaPart 28 7 = 1650832136212009700783079900 := by
  decide +kernel

theorem alpha_row_28 : alphaRow 28 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_28_0, alpha_part_28_1, alpha_part_28_2, alpha_part_28_3, alpha_part_28_4, alpha_part_28_5, alpha_part_28_6, alpha_part_28_7, alphaBound, Nat.zero_add]

theorem alpha_part_29_0 : alphaPart 29 0 = 819270569300651465089566664 := by
  decide +kernel

theorem alpha_part_29_1 : alphaPart 29 1 = 912521769272850892171432148 := by
  decide +kernel

theorem alpha_part_29_2 : alphaPart 29 2 = 456084154425745271223918868 := by
  decide +kernel

theorem alpha_part_29_3 : alphaPart 29 3 = 786317912526048641481511556 := by
  decide +kernel

theorem alpha_part_29_4 : alphaPart 29 4 = 740503222325282545449528692 := by
  decide +kernel

theorem alpha_part_29_5 : alphaPart 29 5 = 558176224794379014499699940 := by
  decide +kernel

theorem alpha_part_29_6 : alphaPart 29 6 = 796334401022615969937862564 := by
  decide +kernel

theorem alpha_part_29_7 : alphaPart 29 7 = 912040670612111780299371288 := by
  decide +kernel

theorem alpha_row_29 : alphaRow 29 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_29_0, alpha_part_29_1, alpha_part_29_2, alpha_part_29_3, alpha_part_29_4, alpha_part_29_5, alpha_part_29_6, alpha_part_29_7, alphaBound, Nat.zero_add]

theorem alpha_part_30_0 : alphaPart 30 0 = 1308049535610644585387348576 := by
  decide +kernel

theorem alpha_part_30_1 : alphaPart 30 1 = 1191808964845585470844668612 := by
  decide +kernel

theorem alpha_part_30_2 : alphaPart 30 2 = 1162796336595706023979145904 := by
  decide +kernel

theorem alpha_part_30_3 : alphaPart 30 3 = 1294387900082732263663028632 := by
  decide +kernel

theorem alpha_part_30_4 : alphaPart 30 4 = 1237420131418852683630916668 := by
  decide +kernel

theorem alpha_part_30_5 : alphaPart 30 5 = 1239948486343817918843120108 := by
  decide +kernel

theorem alpha_part_30_6 : alphaPart 30 6 = 1400850606149709939290573848 := by
  decide +kernel

theorem alpha_part_30_7 : alphaPart 30 7 = 1880008473891900967936820352 := by
  decide +kernel

theorem alpha_row_30 : alphaRow 30 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_30_0, alpha_part_30_1, alpha_part_30_2, alpha_part_30_3, alpha_part_30_4, alpha_part_30_5, alpha_part_30_6, alpha_part_30_7, alphaBound, Nat.zero_add]

theorem alpha_part_31_0 : alphaPart 31 0 = 691510533158809273677118884 := by
  decide +kernel

theorem alpha_part_31_1 : alphaPart 31 1 = 582642212477027231192043316 := by
  decide +kernel

theorem alpha_part_31_2 : alphaPart 31 2 = 680050389748719748907311704 := by
  decide +kernel

theorem alpha_part_31_3 : alphaPart 31 3 = 678226260475617795561258684 := by
  decide +kernel

theorem alpha_part_31_4 : alphaPart 31 4 = 770785005825122445679954524 := by
  decide +kernel

theorem alpha_part_31_5 : alphaPart 31 5 = 613197337753647243243176748 := by
  decide +kernel

theorem alpha_part_31_6 : alphaPart 31 6 = 730706202640485419454753780 := by
  decide +kernel

theorem alpha_part_31_7 : alphaPart 31 7 = 953588579143060753925649880 := by
  decide +kernel

theorem alpha_row_31 : alphaRow 31 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_31_0, alpha_part_31_1, alpha_part_31_2, alpha_part_31_3, alpha_part_31_4, alpha_part_31_5, alpha_part_31_6, alpha_part_31_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
