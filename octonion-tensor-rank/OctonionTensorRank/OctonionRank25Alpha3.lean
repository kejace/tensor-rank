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

theorem alpha_part_48_0 : alphaPart 48 0 = 165266727994700960081737672 := by
  decide +kernel

theorem alpha_part_48_1 : alphaPart 48 1 = 153347400520710575126277044 := by
  decide +kernel

theorem alpha_part_48_2 : alphaPart 48 2 = 164897445138179002094546632 := by
  decide +kernel

theorem alpha_part_48_3 : alphaPart 48 3 = 195442901069762909841188428 := by
  decide +kernel

theorem alpha_part_48_4 : alphaPart 48 4 = 135050151815018475984548844 := by
  decide +kernel

theorem alpha_part_48_5 : alphaPart 48 5 = 215452838715204946270273176 := by
  decide +kernel

theorem alpha_part_48_6 : alphaPart 48 6 = 173959750137734145975647380 := by
  decide +kernel

theorem alpha_part_48_7 : alphaPart 48 7 = 125210585875361533658088008 := by
  decide +kernel

theorem alpha_row_48 : alphaRow 48 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_48_0, alpha_part_48_1, alpha_part_48_2, alpha_part_48_3, alpha_part_48_4, alpha_part_48_5, alpha_part_48_6, alpha_part_48_7, alphaBound, Nat.zero_add]

theorem alpha_part_49_0 : alphaPart 49 0 = 309449038198358708712357452 := by
  decide +kernel

theorem alpha_part_49_1 : alphaPart 49 1 = 358878875546399966249859896 := by
  decide +kernel

theorem alpha_part_49_2 : alphaPart 49 2 = 337131849985496483896520536 := by
  decide +kernel

theorem alpha_part_49_3 : alphaPart 49 3 = 293821597996564455164177476 := by
  decide +kernel

theorem alpha_part_49_4 : alphaPart 49 4 = 384546013373374989303883064 := by
  decide +kernel

theorem alpha_part_49_5 : alphaPart 49 5 = 311981020652769176684274176 := by
  decide +kernel

theorem alpha_part_49_6 : alphaPart 49 6 = 484109174312760415006692496 := by
  decide +kernel

theorem alpha_part_49_7 : alphaPart 49 7 = 268766566820379728300048316 := by
  decide +kernel

theorem alpha_row_49 : alphaRow 49 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_49_0, alpha_part_49_1, alpha_part_49_2, alpha_part_49_3, alpha_part_49_4, alpha_part_49_5, alpha_part_49_6, alpha_part_49_7, alphaBound, Nat.zero_add]

theorem alpha_part_50_0 : alphaPart 50 0 = 231514387286645910628390116 := by
  decide +kernel

theorem alpha_part_50_1 : alphaPart 50 1 = 242209772843574654602404024 := by
  decide +kernel

theorem alpha_part_50_2 : alphaPart 50 2 = 200551570687011376654876416 := by
  decide +kernel

theorem alpha_part_50_3 : alphaPart 50 3 = 216614135100589750340839516 := by
  decide +kernel

theorem alpha_part_50_4 : alphaPart 50 4 = 210476301976283760649802968 := by
  decide +kernel

theorem alpha_part_50_5 : alphaPart 50 5 = 203805736887184671127400184 := by
  decide +kernel

theorem alpha_part_50_6 : alphaPart 50 6 = 201004849596941017140723236 := by
  decide +kernel

theorem alpha_part_50_7 : alphaPart 50 7 = 146770550267771530167870764 := by
  decide +kernel

theorem alpha_row_50 : alphaRow 50 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_50_0, alpha_part_50_1, alpha_part_50_2, alpha_part_50_3, alpha_part_50_4, alpha_part_50_5, alpha_part_50_6, alpha_part_50_7, alphaBound, Nat.zero_add]

theorem alpha_part_51_0 : alphaPart 51 0 = 266092368461746331387087616 := by
  decide +kernel

theorem alpha_part_51_1 : alphaPart 51 1 = 521505388699810301196798268 := by
  decide +kernel

theorem alpha_part_51_2 : alphaPart 51 2 = 405539816767133178644049724 := by
  decide +kernel

theorem alpha_part_51_3 : alphaPart 51 3 = 383758808568258556659883500 := by
  decide +kernel

theorem alpha_part_51_4 : alphaPart 51 4 = 389773864847805635855193704 := by
  decide +kernel

theorem alpha_part_51_5 : alphaPart 51 5 = 341421010175768857871280944 := by
  decide +kernel

theorem alpha_part_51_6 : alphaPart 51 6 = 278096165574252331628110528 := by
  decide +kernel

theorem alpha_part_51_7 : alphaPart 51 7 = 319674232940288234913840776 := by
  decide +kernel

theorem alpha_row_51 : alphaRow 51 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_51_0, alpha_part_51_1, alpha_part_51_2, alpha_part_51_3, alpha_part_51_4, alpha_part_51_5, alpha_part_51_6, alpha_part_51_7, alphaBound, Nat.zero_add]

theorem alpha_part_52_0 : alphaPart 52 0 = 85026057607048983723229392 := by
  decide +kernel

theorem alpha_part_52_1 : alphaPart 52 1 = 146470945118115707816562552 := by
  decide +kernel

theorem alpha_part_52_2 : alphaPart 52 2 = 86745192342811714515174576 := by
  decide +kernel

theorem alpha_part_52_3 : alphaPart 52 3 = 103862440202704381845066556 := by
  decide +kernel

theorem alpha_part_52_4 : alphaPart 52 4 = 126825647289676459966977292 := by
  decide +kernel

theorem alpha_part_52_5 : alphaPart 52 5 = 56643928482312846558874088 := by
  decide +kernel

theorem alpha_part_52_6 : alphaPart 52 6 = 67583831703829447868230920 := by
  decide +kernel

theorem alpha_part_52_7 : alphaPart 52 7 = 83147807691002563399406304 := by
  decide +kernel

theorem alpha_row_52 : alphaRow 52 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_52_0, alpha_part_52_1, alpha_part_52_2, alpha_part_52_3, alpha_part_52_4, alpha_part_52_5, alpha_part_52_6, alpha_part_52_7, alphaBound, Nat.zero_add]

theorem alpha_part_53_0 : alphaPart 53 0 = 205593639180064031067448988 := by
  decide +kernel

theorem alpha_part_53_1 : alphaPart 53 1 = 210345840998388188275867156 := by
  decide +kernel

theorem alpha_part_53_2 : alphaPart 53 2 = 251207055778185583091197156 := by
  decide +kernel

theorem alpha_part_53_3 : alphaPart 53 3 = 183071974888609774613833692 := by
  decide +kernel

theorem alpha_part_53_4 : alphaPart 53 4 = 182124239868780569651426820 := by
  decide +kernel

theorem alpha_part_53_5 : alphaPart 53 5 = 219210303919265125316544616 := by
  decide +kernel

theorem alpha_part_53_6 : alphaPart 53 6 = 197889575672027496809422204 := by
  decide +kernel

theorem alpha_part_53_7 : alphaPart 53 7 = 209434444025938539790645648 := by
  decide +kernel

theorem alpha_row_53 : alphaRow 53 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_53_0, alpha_part_53_1, alpha_part_53_2, alpha_part_53_3, alpha_part_53_4, alpha_part_53_5, alpha_part_53_6, alpha_part_53_7, alphaBound, Nat.zero_add]

theorem alpha_part_54_0 : alphaPart 54 0 = 55073684327978334014583156 := by
  decide +kernel

theorem alpha_part_54_1 : alphaPart 54 1 = 76810457638360873303680392 := by
  decide +kernel

theorem alpha_part_54_2 : alphaPart 54 2 = 64213801696007070304139304 := by
  decide +kernel

theorem alpha_part_54_3 : alphaPart 54 3 = 52582228559473552805275468 := by
  decide +kernel

theorem alpha_part_54_4 : alphaPart 54 4 = 63876883948383088303703104 := by
  decide +kernel

theorem alpha_part_54_5 : alphaPart 54 5 = 47526837451392974903693864 := by
  decide +kernel

theorem alpha_part_54_6 : alphaPart 54 6 = 88215851111773004463072272 := by
  decide +kernel

theorem alpha_part_54_7 : alphaPart 54 7 = 74311932567626272670920828 := by
  decide +kernel

theorem alpha_row_54 : alphaRow 54 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_54_0, alpha_part_54_1, alpha_part_54_2, alpha_part_54_3, alpha_part_54_4, alpha_part_54_5, alpha_part_54_6, alpha_part_54_7, alphaBound, Nat.zero_add]

theorem alpha_part_55_0 : alphaPart 55 0 = 174371393529278880238380004 := by
  decide +kernel

theorem alpha_part_55_1 : alphaPart 55 1 = 167732647680965605177318824 := by
  decide +kernel

theorem alpha_part_55_2 : alphaPart 55 2 = 219128589728396680505361664 := by
  decide +kernel

theorem alpha_part_55_3 : alphaPart 55 3 = 184703351860459939710547476 := by
  decide +kernel

theorem alpha_part_55_4 : alphaPart 55 4 = 210541974171600420964422460 := by
  decide +kernel

theorem alpha_part_55_5 : alphaPart 55 5 = 227431324280793700573240180 := by
  decide +kernel

theorem alpha_part_55_6 : alphaPart 55 6 = 240122005070610963523608924 := by
  decide +kernel

theorem alpha_part_55_7 : alphaPart 55 7 = 176444675142007080219330252 := by
  decide +kernel

theorem alpha_row_55 : alphaRow 55 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_55_0, alpha_part_55_1, alpha_part_55_2, alpha_part_55_3, alpha_part_55_4, alpha_part_55_5, alpha_part_55_6, alpha_part_55_7, alphaBound, Nat.zero_add]

theorem alpha_part_56_0 : alphaPart 56 0 = 903885967219811017705963328 := by
  decide +kernel

theorem alpha_part_56_1 : alphaPart 56 1 = 708542280843711210737065608 := by
  decide +kernel

theorem alpha_part_56_2 : alphaPart 56 2 = 1122642218863249785397036100 := by
  decide +kernel

theorem alpha_part_56_3 : alphaPart 56 3 = 682578171644979178684036796 := by
  decide +kernel

theorem alpha_part_56_4 : alphaPart 56 4 = 1126750623433320119606408288 := by
  decide +kernel

theorem alpha_part_56_5 : alphaPart 56 5 = 829884547824704913811199136 := by
  decide +kernel

theorem alpha_part_56_6 : alphaPart 56 6 = 1052347201415333740163140068 := by
  decide +kernel

theorem alpha_part_56_7 : alphaPart 56 7 = 603833543932203832615382476 := by
  decide +kernel

theorem alpha_row_56 : alphaRow 56 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_56_0, alpha_part_56_1, alpha_part_56_2, alpha_part_56_3, alpha_part_56_4, alpha_part_56_5, alpha_part_56_6, alpha_part_56_7, alphaBound, Nat.zero_add]

theorem alpha_part_57_0 : alphaPart 57 0 = 440848803806149698113710372 := by
  decide +kernel

theorem alpha_part_57_1 : alphaPart 57 1 = 624194399826619380769748792 := by
  decide +kernel

theorem alpha_part_57_2 : alphaPart 57 2 = 581655490842365330228431604 := by
  decide +kernel

theorem alpha_part_57_3 : alphaPart 57 3 = 449855106037962929039020284 := by
  decide +kernel

theorem alpha_part_57_4 : alphaPart 57 4 = 554221161281497127200814184 := by
  decide +kernel

theorem alpha_part_57_5 : alphaPart 57 5 = 450667534825856109528509680 := by
  decide +kernel

theorem alpha_part_57_6 : alphaPart 57 6 = 500249990729310621430663964 := by
  decide +kernel

theorem alpha_part_57_7 : alphaPart 57 7 = 431968379764383810877533420 := by
  decide +kernel

theorem alpha_row_57 : alphaRow 57 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_57_0, alpha_part_57_1, alpha_part_57_2, alpha_part_57_3, alpha_part_57_4, alpha_part_57_5, alpha_part_57_6, alpha_part_57_7, alphaBound, Nat.zero_add]

theorem alpha_part_58_0 : alphaPart 58 0 = 322797873094168800189753412 := by
  decide +kernel

theorem alpha_part_58_1 : alphaPart 58 1 = 296539742176259364804789160 := by
  decide +kernel

theorem alpha_part_58_2 : alphaPart 58 2 = 385092921104855262833338544 := by
  decide +kernel

theorem alpha_part_58_3 : alphaPart 58 3 = 383927573012756819193597908 := by
  decide +kernel

theorem alpha_part_58_4 : alphaPart 58 4 = 402891648344624819382521396 := by
  decide +kernel

theorem alpha_part_58_5 : alphaPart 58 5 = 193389016938092459224083868 := by
  decide +kernel

theorem alpha_part_58_6 : alphaPart 58 6 = 263269676814061917960540792 := by
  decide +kernel

theorem alpha_part_58_7 : alphaPart 58 7 = 299510641105722256241656372 := by
  decide +kernel

theorem alpha_row_58 : alphaRow 58 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_58_0, alpha_part_58_1, alpha_part_58_2, alpha_part_58_3, alpha_part_58_4, alpha_part_58_5, alpha_part_58_6, alpha_part_58_7, alphaBound, Nat.zero_add]

theorem alpha_part_59_0 : alphaPart 59 0 = 203801294093793087260112308 := by
  decide +kernel

theorem alpha_part_59_1 : alphaPart 59 1 = 176302546133184642853919336 := by
  decide +kernel

theorem alpha_part_59_2 : alphaPart 59 2 = 223284021716305917323606296 := by
  decide +kernel

theorem alpha_part_59_3 : alphaPart 59 3 = 231224178928824630720237564 := by
  decide +kernel

theorem alpha_part_59_4 : alphaPart 59 4 = 256273695581933999308661016 := by
  decide +kernel

theorem alpha_part_59_5 : alphaPart 59 5 = 137445541813628717274148896 := by
  decide +kernel

theorem alpha_part_59_6 : alphaPart 59 6 = 144405887995523741523134524 := by
  decide +kernel

theorem alpha_part_59_7 : alphaPart 59 7 = 180473312472892114900623400 := by
  decide +kernel

theorem alpha_row_59 : alphaRow 59 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_59_0, alpha_part_59_1, alpha_part_59_2, alpha_part_59_3, alpha_part_59_4, alpha_part_59_5, alpha_part_59_6, alpha_part_59_7, alphaBound, Nat.zero_add]

theorem alpha_part_60_0 : alphaPart 60 0 = 38229442535463790899284864 := by
  decide +kernel

theorem alpha_part_60_1 : alphaPart 60 1 = 30065431808608084150851632 := by
  decide +kernel

theorem alpha_part_60_2 : alphaPart 60 2 = 28777789738711292902433828 := by
  decide +kernel

theorem alpha_part_60_3 : alphaPart 60 3 = 30786070086778709033334172 := by
  decide +kernel

theorem alpha_part_60_4 : alphaPart 60 4 = 30322680305002002899471000 := by
  decide +kernel

theorem alpha_part_60_5 : alphaPart 60 5 = 32686474567007730471301672 := by
  decide +kernel

theorem alpha_part_60_6 : alphaPart 60 6 = 22813318223279945590538300 := by
  decide +kernel

theorem alpha_part_60_7 : alphaPart 60 7 = 31790770917388535125549104 := by
  decide +kernel

theorem alpha_row_60 : alphaRow 60 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_60_0, alpha_part_60_1, alpha_part_60_2, alpha_part_60_3, alpha_part_60_4, alpha_part_60_5, alpha_part_60_6, alpha_part_60_7, alphaBound, Nat.zero_add]

theorem alpha_part_61_0 : alphaPart 61 0 = 21480512867438873342740728 := by
  decide +kernel

theorem alpha_part_61_1 : alphaPart 61 1 = 22395142600835345888038296 := by
  decide +kernel

theorem alpha_part_61_2 : alphaPart 61 2 = 22140590261488854615850256 := by
  decide +kernel

theorem alpha_part_61_3 : alphaPart 61 3 = 27733581600735451364577608 := by
  decide +kernel

theorem alpha_part_61_4 : alphaPart 61 4 = 27870941714686586894292792 := by
  decide +kernel

theorem alpha_part_61_5 : alphaPart 61 5 = 29738071210542734852650848 := by
  decide +kernel

theorem alpha_part_61_6 : alphaPart 61 6 = 28436335586350652867131132 := by
  decide +kernel

theorem alpha_part_61_7 : alphaPart 61 7 = 22332054496280848262506072 := by
  decide +kernel

theorem alpha_row_61 : alphaRow 61 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_61_0, alpha_part_61_1, alpha_part_61_2, alpha_part_61_3, alpha_part_61_4, alpha_part_61_5, alpha_part_61_6, alpha_part_61_7, alphaBound, Nat.zero_add]

theorem alpha_part_62_0 : alphaPart 62 0 = 33573978119862631468234172 := by
  decide +kernel

theorem alpha_part_62_1 : alphaPart 62 1 = 33410503101699683183064188 := by
  decide +kernel

theorem alpha_part_62_2 : alphaPart 62 2 = 29702380188462728248111716 := by
  decide +kernel

theorem alpha_part_62_3 : alphaPart 62 3 = 36969441158784389318284868 := by
  decide +kernel

theorem alpha_part_62_4 : alphaPart 62 4 = 38727416664390473468408520 := by
  decide +kernel

theorem alpha_part_62_5 : alphaPart 62 5 = 32882586589346911725459344 := by
  decide +kernel

theorem alpha_part_62_6 : alphaPart 62 6 = 30998833801050670359585656 := by
  decide +kernel

theorem alpha_part_62_7 : alphaPart 62 7 = 31552019564429321180760124 := by
  decide +kernel

theorem alpha_row_62 : alphaRow 62 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_62_0, alpha_part_62_1, alpha_part_62_2, alpha_part_62_3, alpha_part_62_4, alpha_part_62_5, alpha_part_62_6, alpha_part_62_7, alphaBound, Nat.zero_add]

theorem alpha_part_63_0 : alphaPart 63 0 = 26059932841415019550993104 := by
  decide +kernel

theorem alpha_part_63_1 : alphaPart 63 1 = 36076954903690799624317796 := by
  decide +kernel

theorem alpha_part_63_2 : alphaPart 63 2 = 30177085512567310194770648 := by
  decide +kernel

theorem alpha_part_63_3 : alphaPart 63 3 = 40655334150426385742944608 := by
  decide +kernel

theorem alpha_part_63_4 : alphaPart 63 4 = 33728712722233666290721856 := by
  decide +kernel

theorem alpha_part_63_5 : alphaPart 63 5 = 40111053533295180067074884 := by
  decide +kernel

theorem alpha_part_63_6 : alphaPart 63 6 = 24081129969780863786658564 := by
  decide +kernel

theorem alpha_part_63_7 : alphaPart 63 7 = 34507953868336443878298816 := by
  decide +kernel

theorem alpha_row_63 : alphaRow 63 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_63_0, alpha_part_63_1, alpha_part_63_2, alpha_part_63_3, alpha_part_63_4, alpha_part_63_5, alpha_part_63_6, alpha_part_63_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
