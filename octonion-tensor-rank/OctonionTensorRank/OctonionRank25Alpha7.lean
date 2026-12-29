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

theorem alpha_part_112_0 : alphaPart 112 0 = 672677634390925227495263204 := by
  decide +kernel

theorem alpha_part_112_1 : alphaPart 112 1 = 663818416759005201726491200 := by
  decide +kernel

theorem alpha_part_112_2 : alphaPart 112 2 = 719672638750815338335698960 := by
  decide +kernel

theorem alpha_part_112_3 : alphaPart 112 3 = 522306864964099488934133708 := by
  decide +kernel

theorem alpha_part_112_4 : alphaPart 112 4 = 875740703640311426873164700 := by
  decide +kernel

theorem alpha_part_112_5 : alphaPart 112 5 = 706641794301434019385873780 := by
  decide +kernel

theorem alpha_part_112_6 : alphaPart 112 6 = 838213028935924984438918520 := by
  decide +kernel

theorem alpha_part_112_7 : alphaPart 112 7 = 669366604332008215450689152 := by
  decide +kernel

theorem alpha_row_112 : alphaRow 112 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_112_0, alpha_part_112_1, alpha_part_112_2, alpha_part_112_3, alpha_part_112_4, alpha_part_112_5, alpha_part_112_6, alpha_part_112_7, alphaBound, Nat.zero_add]

theorem alpha_part_113_0 : alphaPart 113 0 = 334457721855938179070289028 := by
  decide +kernel

theorem alpha_part_113_1 : alphaPart 113 1 = 332315784113259103587305292 := by
  decide +kernel

theorem alpha_part_113_2 : alphaPart 113 2 = 383520376336967007690796428 := by
  decide +kernel

theorem alpha_part_113_3 : alphaPart 113 3 = 284886775672640409497776776 := by
  decide +kernel

theorem alpha_part_113_4 : alphaPart 113 4 = 407663304969710620865442536 := by
  decide +kernel

theorem alpha_part_113_5 : alphaPart 113 5 = 352937601436156115189098816 := by
  decide +kernel

theorem alpha_part_113_6 : alphaPart 113 6 = 407819701920338461438557524 := by
  decide +kernel

theorem alpha_part_113_7 : alphaPart 113 7 = 344402366008805874284559332 := by
  decide +kernel

theorem alpha_row_113 : alphaRow 113 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_113_0, alpha_part_113_1, alpha_part_113_2, alpha_part_113_3, alpha_part_113_4, alpha_part_113_5, alpha_part_113_6, alpha_part_113_7, alphaBound, Nat.zero_add]

theorem alpha_part_114_0 : alphaPart 114 0 = 803558756626791541483300200 := by
  decide +kernel

theorem alpha_part_114_1 : alphaPart 114 1 = 1096318649286289505150214472 := by
  decide +kernel

theorem alpha_part_114_2 : alphaPart 114 2 = 1091843811080704980481919408 := by
  decide +kernel

theorem alpha_part_114_3 : alphaPart 114 3 = 956384662226749690433814384 := by
  decide +kernel

theorem alpha_part_114_4 : alphaPart 114 4 = 914948827489720137330986572 := by
  decide +kernel

theorem alpha_part_114_5 : alphaPart 114 5 = 1353142426278237780031418236 := by
  decide +kernel

theorem alpha_part_114_6 : alphaPart 114 6 = 975660160486221647044619924 := by
  decide +kernel

theorem alpha_part_114_7 : alphaPart 114 7 = 1003664812350815873993260640 := by
  decide +kernel

theorem alpha_row_114 : alphaRow 114 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_114_0, alpha_part_114_1, alpha_part_114_2, alpha_part_114_3, alpha_part_114_4, alpha_part_114_5, alpha_part_114_6, alpha_part_114_7, alphaBound, Nat.zero_add]

theorem alpha_part_115_0 : alphaPart 115 0 = 475963150492613719405513636 := by
  decide +kernel

theorem alpha_part_115_1 : alphaPart 115 1 = 609270988340643265071404340 := by
  decide +kernel

theorem alpha_part_115_2 : alphaPart 115 2 = 632721907809188328790224092 := by
  decide +kernel

theorem alpha_part_115_3 : alphaPart 115 3 = 490870957668683998803026232 := by
  decide +kernel

theorem alpha_part_115_4 : alphaPart 115 4 = 512472454516989702426916520 := by
  decide +kernel

theorem alpha_part_115_5 : alphaPart 115 5 = 709739165637158356825987388 := by
  decide +kernel

theorem alpha_part_115_6 : alphaPart 115 6 = 527350428138095796125533532 := by
  decide +kernel

theorem alpha_part_115_7 : alphaPart 115 7 = 557314755480976792366997332 := by
  decide +kernel

theorem alpha_row_115 : alphaRow 115 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_115_0, alpha_part_115_1, alpha_part_115_2, alpha_part_115_3, alpha_part_115_4, alpha_part_115_5, alpha_part_115_6, alpha_part_115_7, alphaBound, Nat.zero_add]

theorem alpha_part_116_0 : alphaPart 116 0 = 38126301786397971145948992 := by
  decide +kernel

theorem alpha_part_116_1 : alphaPart 116 1 = 39034863475294969434955676 := by
  decide +kernel

theorem alpha_part_116_2 : alphaPart 116 2 = 38660502512189867449385332 := by
  decide +kernel

theorem alpha_part_116_3 : alphaPart 116 3 = 29809318306156488438939452 := by
  decide +kernel

theorem alpha_part_116_4 : alphaPart 116 4 = 41309079122479224080024780 := by
  decide +kernel

theorem alpha_part_116_5 : alphaPart 116 5 = 47943390782825117176355136 := by
  decide +kernel

theorem alpha_part_116_6 : alphaPart 116 6 = 34679348125473959945010084 := by
  decide +kernel

theorem alpha_part_116_7 : alphaPart 116 7 = 47221880455957209829589024 := by
  decide +kernel

theorem alpha_row_116 : alphaRow 116 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_116_0, alpha_part_116_1, alpha_part_116_2, alpha_part_116_3, alpha_part_116_4, alpha_part_116_5, alpha_part_116_6, alpha_part_116_7, alphaBound, Nat.zero_add]

theorem alpha_part_117_0 : alphaPart 117 0 = 38806680074306970301285004 := by
  decide +kernel

theorem alpha_part_117_1 : alphaPart 117 1 = 55811156644214512992697508 := by
  decide +kernel

theorem alpha_part_117_2 : alphaPart 117 2 = 58346326917030095097524400 := by
  decide +kernel

theorem alpha_part_117_3 : alphaPart 117 3 = 49425068004572885721386240 := by
  decide +kernel

theorem alpha_part_117_4 : alphaPart 117 4 = 45453963910267570758930580 := by
  decide +kernel

theorem alpha_part_117_5 : alphaPart 117 5 = 46854199218846267367373384 := by
  decide +kernel

theorem alpha_part_117_6 : alphaPart 117 6 = 41408402958902728318691832 := by
  decide +kernel

theorem alpha_part_117_7 : alphaPart 117 7 = 55773793586437386069938960 := by
  decide +kernel

theorem alpha_row_117 : alphaRow 117 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_117_0, alpha_part_117_1, alpha_part_117_2, alpha_part_117_3, alpha_part_117_4, alpha_part_117_5, alpha_part_117_6, alpha_part_117_7, alphaBound, Nat.zero_add]

theorem alpha_part_118_0 : alphaPart 118 0 = 26834580950122502121791316 := by
  decide +kernel

theorem alpha_part_118_1 : alphaPart 118 1 = 33065441589264500103894656 := by
  decide +kernel

theorem alpha_part_118_2 : alphaPart 118 2 = 21550090238736967637882548 := by
  decide +kernel

theorem alpha_part_118_3 : alphaPart 118 3 = 31381541181082836812130912 := by
  decide +kernel

theorem alpha_part_118_4 : alphaPart 118 4 = 37584701805479339394149992 := by
  decide +kernel

theorem alpha_part_118_5 : alphaPart 118 5 = 31079211157017608607160200 := by
  decide +kernel

theorem alpha_part_118_6 : alphaPart 118 6 = 37094659385824221268938836 := by
  decide +kernel

theorem alpha_part_118_7 : alphaPart 118 7 = 25616450734813025852682704 := by
  decide +kernel

theorem alpha_row_118 : alphaRow 118 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_118_0, alpha_part_118_1, alpha_part_118_2, alpha_part_118_3, alpha_part_118_4, alpha_part_118_5, alpha_part_118_6, alpha_part_118_7, alphaBound, Nat.zero_add]

theorem alpha_part_119_0 : alphaPart 119 0 = 18372077920528479347512832 := by
  decide +kernel

theorem alpha_part_119_1 : alphaPart 119 1 = 18330837233308332624247496 := by
  decide +kernel

theorem alpha_part_119_2 : alphaPart 119 2 = 17387312427508485448558620 := by
  decide +kernel

theorem alpha_part_119_3 : alphaPart 119 3 = 17907282777500456638748724 := by
  decide +kernel

theorem alpha_part_119_4 : alphaPart 119 4 = 16470837935621697424846300 := by
  decide +kernel

theorem alpha_part_119_5 : alphaPart 119 5 = 20781391730871004793894824 := by
  decide +kernel

theorem alpha_part_119_6 : alphaPart 119 6 = 16624811466677815583421016 := by
  decide +kernel

theorem alpha_part_119_7 : alphaPart 119 7 = 17069631494786141376828612 := by
  decide +kernel

theorem alpha_row_119 : alphaRow 119 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_119_0, alpha_part_119_1, alpha_part_119_2, alpha_part_119_3, alpha_part_119_4, alpha_part_119_5, alpha_part_119_6, alpha_part_119_7, alphaBound, Nat.zero_add]

theorem alpha_part_120_0 : alphaPart 120 0 = 396666715985919845087860624 := by
  decide +kernel

theorem alpha_part_120_1 : alphaPart 120 1 = 437429742454232328257757104 := by
  decide +kernel

theorem alpha_part_120_2 : alphaPart 120 2 = 514862035878751324623339492 := by
  decide +kernel

theorem alpha_part_120_3 : alphaPart 120 3 = 471479345133424552587147104 := by
  decide +kernel

theorem alpha_part_120_4 : alphaPart 120 4 = 606882891118201386936127800 := by
  decide +kernel

theorem alpha_part_120_5 : alphaPart 120 5 = 671350740909845305734409380 := by
  decide +kernel

theorem alpha_part_120_6 : alphaPart 120 6 = 590101095301884368467994648 := by
  decide +kernel

theorem alpha_part_120_7 : alphaPart 120 7 = 534655170798797358961019252 := by
  decide +kernel

theorem alpha_row_120 : alphaRow 120 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_120_0, alpha_part_120_1, alpha_part_120_2, alpha_part_120_3, alpha_part_120_4, alpha_part_120_5, alpha_part_120_6, alpha_part_120_7, alphaBound, Nat.zero_add]

theorem alpha_part_121_0 : alphaPart 121 0 = 771965639021217870434023372 := by
  decide +kernel

theorem alpha_part_121_1 : alphaPart 121 1 = 889722785009643002156481484 := by
  decide +kernel

theorem alpha_part_121_2 : alphaPart 121 2 = 913235418004252334672555572 := by
  decide +kernel

theorem alpha_part_121_3 : alphaPart 121 3 = 724005553642994007724859604 := by
  decide +kernel

theorem alpha_part_121_4 : alphaPart 121 4 = 776423741672120487581693964 := by
  decide +kernel

theorem alpha_part_121_5 : alphaPart 121 5 = 761562505379119144137628324 := by
  decide +kernel

theorem alpha_part_121_6 : alphaPart 121 6 = 886439541772833940111927948 := by
  decide +kernel

theorem alpha_part_121_7 : alphaPart 121 7 = 663887024292740601109630576 := by
  decide +kernel

theorem alpha_row_121 : alphaRow 121 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_121_0, alpha_part_121_1, alpha_part_121_2, alpha_part_121_3, alpha_part_121_4, alpha_part_121_5, alpha_part_121_6, alpha_part_121_7, alphaBound, Nat.zero_add]

theorem alpha_part_122_0 : alphaPart 122 0 = 96139504320147852775648864 := by
  decide +kernel

theorem alpha_part_122_1 : alphaPart 122 1 = 107734427314455074465933688 := by
  decide +kernel

theorem alpha_part_122_2 : alphaPart 122 2 = 109854958972897576844599380 := by
  decide +kernel

theorem alpha_part_122_3 : alphaPart 122 3 = 121845129944216572336248836 := by
  decide +kernel

theorem alpha_part_122_4 : alphaPart 122 4 = 152015391655037520540042792 := by
  decide +kernel

theorem alpha_part_122_5 : alphaPart 122 5 = 158753688324171109667733776 := by
  decide +kernel

theorem alpha_part_122_6 : alphaPart 122 6 = 143602286284995378248196060 := by
  decide +kernel

theorem alpha_part_122_7 : alphaPart 122 7 = 155630637149899507394466064 := by
  decide +kernel

theorem alpha_row_122 : alphaRow 122 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_122_0, alpha_part_122_1, alpha_part_122_2, alpha_part_122_3, alpha_part_122_4, alpha_part_122_5, alpha_part_122_6, alpha_part_122_7, alphaBound, Nat.zero_add]

theorem alpha_part_123_0 : alphaPart 123 0 = 205311444837472018071637124 := by
  decide +kernel

theorem alpha_part_123_1 : alphaPart 123 1 = 241085651438062560684543408 := by
  decide +kernel

theorem alpha_part_123_2 : alphaPart 123 2 = 225651080365517213059900196 := by
  decide +kernel

theorem alpha_part_123_3 : alphaPart 123 3 = 191383952775237838137842212 := by
  decide +kernel

theorem alpha_part_123_4 : alphaPart 123 4 = 207545139938339929384838184 := by
  decide +kernel

theorem alpha_part_123_5 : alphaPart 123 5 = 226516146190514504107026568 := by
  decide +kernel

theorem alpha_part_123_6 : alphaPart 123 6 = 219416491704051062447314660 := by
  decide +kernel

theorem alpha_part_123_7 : alphaPart 123 7 = 212636460367793130367932328 := by
  decide +kernel

theorem alpha_row_123 : alphaRow 123 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_123_0, alpha_part_123_1, alpha_part_123_2, alpha_part_123_3, alpha_part_123_4, alpha_part_123_5, alpha_part_123_6, alpha_part_123_7, alphaBound, Nat.zero_add]

theorem alpha_part_124_0 : alphaPart 124 0 = 37028557068252917379606648 := by
  decide +kernel

theorem alpha_part_124_1 : alphaPart 124 1 = 52114044918782246863374624 := by
  decide +kernel

theorem alpha_part_124_2 : alphaPart 124 2 = 39005760001598634458159088 := by
  decide +kernel

theorem alpha_part_124_3 : alphaPart 124 3 = 36203961324135046450727608 := by
  decide +kernel

theorem alpha_part_124_4 : alphaPart 124 4 = 25300362196728637635494220 := by
  decide +kernel

theorem alpha_part_124_5 : alphaPart 124 5 = 39603753416982248607441232 := by
  decide +kernel

theorem alpha_part_124_6 : alphaPart 124 6 = 38839574012776571737950588 := by
  decide +kernel

theorem alpha_part_124_7 : alphaPart 124 7 = 40436888020128981777460744 := by
  decide +kernel

theorem alpha_row_124 : alphaRow 124 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_124_0, alpha_part_124_1, alpha_part_124_2, alpha_part_124_3, alpha_part_124_4, alpha_part_124_5, alpha_part_124_6, alpha_part_124_7, alphaBound, Nat.zero_add]

theorem alpha_part_125_0 : alphaPart 125 0 = 104689263247119925013346576 := by
  decide +kernel

theorem alpha_part_125_1 : alphaPart 125 1 = 95030702512541851205147384 := by
  decide +kernel

theorem alpha_part_125_2 : alphaPart 125 2 = 117076276142425635040605252 := by
  decide +kernel

theorem alpha_part_125_3 : alphaPart 125 3 = 96786529503443087105044884 := by
  decide +kernel

theorem alpha_part_125_4 : alphaPart 125 4 = 100477388411610635120722048 := by
  decide +kernel

theorem alpha_part_125_5 : alphaPart 125 5 = 133476398996541756262728896 := by
  decide +kernel

theorem alpha_part_125_6 : alphaPart 125 6 = 110431813009803804233504576 := by
  decide +kernel

theorem alpha_part_125_7 : alphaPart 125 7 = 96793636436965536774002344 := by
  decide +kernel

theorem alpha_row_125 : alphaRow 125 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_125_0, alpha_part_125_1, alpha_part_125_2, alpha_part_125_3, alpha_part_125_4, alpha_part_125_5, alpha_part_125_6, alpha_part_125_7, alphaBound, Nat.zero_add]

theorem alpha_part_126_0 : alphaPart 126 0 = 32870343729678052493272672 := by
  decide +kernel

theorem alpha_part_126_1 : alphaPart 126 1 = 41991838976449282571732792 := by
  decide +kernel

theorem alpha_part_126_2 : alphaPart 126 2 = 52070599482764924242791500 := by
  decide +kernel

theorem alpha_part_126_3 : alphaPart 126 3 = 38797880348684073983200324 := by
  decide +kernel

theorem alpha_part_126_4 : alphaPart 126 4 = 43743692589675175917955716 := by
  decide +kernel

theorem alpha_part_126_5 : alphaPart 126 5 = 27741556503614517554429224 := by
  decide +kernel

theorem alpha_part_126_6 : alphaPart 126 6 = 38738184445880572465091748 := by
  decide +kernel

theorem alpha_part_126_7 : alphaPart 126 7 = 41191803449048294958415292 := by
  decide +kernel

theorem alpha_row_126 : alphaRow 126 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_126_0, alpha_part_126_1, alpha_part_126_2, alpha_part_126_3, alpha_part_126_4, alpha_part_126_5, alpha_part_126_6, alpha_part_126_7, alphaBound, Nat.zero_add]

theorem alpha_part_127_0 : alphaPart 127 0 = 77348319242893576477068044 := by
  decide +kernel

theorem alpha_part_127_1 : alphaPart 127 1 = 104535201247874196557408500 := by
  decide +kernel

theorem alpha_part_127_2 : alphaPart 127 2 = 123577383585659012041553600 := by
  decide +kernel

theorem alpha_part_127_3 : alphaPart 127 3 = 108602393950730833668360536 := by
  decide +kernel

theorem alpha_part_127_4 : alphaPart 127 4 = 88021798922617008926895944 := by
  decide +kernel

theorem alpha_part_127_5 : alphaPart 127 5 = 119100619727864536951843136 := by
  decide +kernel

theorem alpha_part_127_6 : alphaPart 127 6 = 112181095050370250451229960 := by
  decide +kernel

theorem alpha_part_127_7 : alphaPart 127 7 = 77003444115435630585700244 := by
  decide +kernel

theorem alpha_row_127 : alphaRow 127 ≤ alphaBound := by
  norm_num only [alphaRow, List.range_succ, List.range_zero, List.foldl_append,
    List.foldl_cons, List.foldl_nil, alpha_part_127_0, alpha_part_127_1, alpha_part_127_2, alpha_part_127_3, alpha_part_127_4, alpha_part_127_5, alpha_part_127_6, alpha_part_127_7, alphaBound, Nat.zero_add]

end OctonionTensorRank.Rank25Cert
