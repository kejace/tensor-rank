module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized625 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219171764765886835564806 * (r6 col / rDen col % 65536) + 1107735071549847479664356 * (r492 col / rDen col % 65536) + 1181893122548268339229990 * (r985 col / rDen col % 65536))) + (1190481242730995978120736 * (r16 col / rDen col % 65536) + 1224452605184427210184640 * (r502 col / rDen col % 65536) + 969371449721322464787936 * (r995 col / rDen col % 65536))) + (1028042134147644514756936 * (r26 col / rDen col % 65536) + 1309059813410939889071554 * (r512 col / rDen col % 65536) + 1105718251622218858513156 * (r1005 col / rDen col % 65536))) + (1230536738846190547550566 * (r36 col / rDen col % 65536) + 1325196793363320349512604 * (r522 col / rDen col % 65536) + 1248012529156595423085306 * (r1015 col / rDen col % 65536))) + (1268043037450352652902476 * (r46 col / rDen col % 65536) + 1527880170641438262429916 * (r532 col / rDen col % 65536) + 1301804801462451426884176 * (r1025 col / rDen col % 65536))) + (1332038012355942119154140 * (r56 col / rDen col % 65536) + 1110462162015836956439208 * (r542 col / rDen col % 65536) + 1062841790167637039254374 * (r1035 col / rDen col % 65536))) + (1119074971779369433305374 * (r66 col / rDen col % 65536) + 1163263775051195585448534 * (r552 col / rDen col % 65536) + 1247690081082851737408125 * (r1045 col / rDen col % 65536))) + (1202696646737048534852986 * (r76 col / rDen col % 65536) + 1206999593689484494253532 * (r562 col / rDen col % 65536) + 1212964746895033583606086 * (r1055 col / rDen col % 65536))) + (1210443825385093582947088 * (r86 col / rDen col % 65536) + 1217004208188218564437566 * (r572 col / rDen col % 65536) + 1238060450765379783641056 * (r1065 col / rDen col % 65536))) + (1176366491743788285262033 * (r96 col / rDen col % 65536) + 1250257592640456943173109 * (r582 col / rDen col % 65536) + 1200914079221858665263565 * (r1075 col / rDen col % 65536))) + (1182623404983988398813346 * (r106 col / rDen col % 65536) + 1199113227295353695969326 * (r592 col / rDen col % 65536) + 1256181059810676320391676 * (r1085 col / rDen col % 65536))) + (1213491804847551623627776 * (r116 col / rDen col % 65536) + 1178090617585773736248576 * (r602 col / rDen col % 65536) + 1154124574129925473779520 * (r1095 col / rDen col % 65536))) + (1017564927551025845789321 * (r126 col / rDen col % 65536) + 1077477494890112700910226 * (r612 col / rDen col % 65536) + 1346525596975330694866466 * (r1105 col / rDen col % 65536))) + (1234138835233935922443776 * (r136 col / rDen col % 65536) + 965487173182798385757504 * (r622 col / rDen col % 65536) + 1181785355182035193736376 * (r1115 col / rDen col % 65536))) + (1168218171928212429570112 * (r146 col / rDen col % 65536) + 1225359433670787121745800 * (r632 col / rDen col % 65536) + 1107933999953570308152392 * (r1125 col / rDen col % 65536))) + (1305626864210784687045562 * (r156 col / rDen col % 65536) + 1244699312392327015327686 * (r642 col / rDen col % 65536) + 1253479721859734845304791 * (r1135 col / rDen col % 65536))) + (1338852041318577000357606 * (r166 col / rDen col % 65536) + 1127115534839664457009516 * (r652 col / rDen col % 65536) + 1166721784487996320854994 * (r1145 col / rDen col % 65536))) + (1077498340197734951057860 * (r176 col / rDen col % 65536) + 1378374190995382138206928 * (r662 col / rDen col % 65536) + 1108369051189941930119028 * (r1155 col / rDen col % 65536))) + (1037536231554212504263930 * (r186 col / rDen col % 65536) + 1276726589380040304167626 * (r672 col / rDen col % 65536) + 1070835228802134870363601 * (r1165 col / rDen col % 65536))) + (1147516039684559835702316 * (r196 col / rDen col % 65536) + 1213881548240123905047456 * (r682 col / rDen col % 65536) + 1197116304177433916353408 * (r1175 col / rDen col % 65536))) + (1187295878323479466746282 * (r206 col / rDen col % 65536) + 1157605333820048119794470 * (r692 col / rDen col % 65536) + 1223622473443285699263855 * (r1185 col / rDen col % 65536))) + (1290282759807708781881616 * (r216 col / rDen col % 65536) + 1177716093486162652567200 * (r702 col / rDen col % 65536) + 1162891565137167645108136 * (r1195 col / rDen col % 65536))) + (1115938735227405996122010 * (r226 col / rDen col % 65536) + 1210638757036377369679464 * (r712 col / rDen col % 65536) + 1205791338135204082018628 * (r1205 col / rDen col % 65536))) + (1066658525036477650814032 * (r236 col / rDen col % 65536) + 1166224279356045564517864 * (r722 col / rDen col % 65536) + 1313423445404570396483378 * (r1215 col / rDen col % 65536))) + (1322494596978323388575021 * (r246 col / rDen col % 65536) + 1223382464240231979203146 * (r732 col / rDen col % 65536) + 1244174717248757921942242 * (r1225 col / rDen col % 65536))) + (1250008183762075504134419 * (r256 col / rDen col % 65536) + 1167182018973960204406906 * (r742 col / rDen col % 65536) + 1124734636452302748509086 * (r1235 col / rDen col % 65536))) + (1198044825130218733892484 * (r266 col / rDen col % 65536) + 1219892913799934599027153 * (r752 col / rDen col % 65536) + 1208724440129618715051460 * (r1245 col / rDen col % 65536))) + (1078034076656942662249726 * (r276 col / rDen col % 65536) + 1216421796219654091153676 * (r762 col / rDen col % 65536) + 1187234012519898875499226 * (r1255 col / rDen col % 65536))) + (1130622311582860990720306 * (r286 col / rDen col % 65536) + 1193487445570341118699291 * (r772 col / rDen col % 65536) + 1269328157349823126011334 * (r1265 col / rDen col % 65536))) + (1203012668317095913509266 * (r296 col / rDen col % 65536) + 1114641872859074513853230 * (r782 col / rDen col % 65536) + 1219100353905243388391591 * (r1275 col / rDen col % 65536))) + (1180455550098794456459596 * (r306 col / rDen col % 65536) + 1213193873696932114311376 * (r792 col / rDen col % 65536) + 1197026865671288743594716 * (r1285 col / rDen col % 65536))) + (1314855091758453919543867 * (r316 col / rDen col % 65536) + 1117191412547222148822415 * (r802 col / rDen col % 65536) + 1092994999026709093333477 * (r1295 col / rDen col % 65536))) + (1263327842884295963068448 * (r326 col / rDen col % 65536) + 1217691866725197760796544 * (r812 col / rDen col % 65536) + 1224997178270468210492220 * (r1305 col / rDen col % 65536))) + (1188954354187375121991984 * (r336 col / rDen col % 65536) + 1276971579500495650202036 * (r822 col / rDen col % 65536) + 1128473917504549162828656 * (r1315 col / rDen col % 65536))) + (1209847330933993583640626 * (r346 col / rDen col % 65536) + 1054268302388965821898726 * (r832 col / rDen col % 65536) + 1208332255817259261455107 * (r1325 col / rDen col % 65536))) + (1253223203748239253889912 * (r356 col / rDen col % 65536) + 1192905401162495571162880 * (r842 col / rDen col % 65536) + 1183835772203563972186240 * (r1335 col / rDen col % 65536))) + (1184611551850084311226048 * (r366 col / rDen col % 65536) + 1152604423462539849259612 * (r852 col / rDen col % 65536) + 1407376375255125051820624 * (r1345 col / rDen col % 65536))) + (1338410084719369361958832 * (r376 col / rDen col % 65536) + 1292855727543363149259316 * (r862 col / rDen col % 65536) + 1308057114768550572185536 * (r1355 col / rDen col % 65536))) + (1205397057666388388834035 * (r386 col / rDen col % 65536) + 1175106377366553784481563 * (r872 col / rDen col % 65536) + 1211416625524301321192689 * (r1365 col / rDen col % 65536))) + (1206588138442023064530528 * (r396 col / rDen col % 65536) + 1211811127980054146246368 * (r882 col / rDen col % 65536) + 1190544715162853891225332 * (r1375 col / rDen col % 65536))) + (1158586944419890644711712 * (r406 col / rDen col % 65536) + 1224044895386830007613280 * (r892 col / rDen col % 65536) + 1204204560933227135741995 * (r1385 col / rDen col % 65536))) + (1143309236321055967251688 * (r416 col / rDen col % 65536) + 1242930994912765400687140 * (r902 col / rDen col % 65536) + 1188462506856089602768858 * (r1395 col / rDen col % 65536))) + (1316502377830695797879488 * (r426 col / rDen col % 65536) + 1119728656205707599251020 * (r912 col / rDen col % 65536) + 1123189030032995174971648 * (r1405 col / rDen col % 65536))) + (1399843984171110356640251 * (r436 col / rDen col % 65536) + 1092074289324159226401156 * (r922 col / rDen col % 65536) + 1064987082181857681869676 * (r1415 col / rDen col % 65536))) + (1241430808902026518594480 * (r446 col / rDen col % 65536) + 1521514431201367604812348 * (r932 col / rDen col % 65536) + 1259510579869752103882048 * (r1425 col / rDen col % 65536))) + (1196828107170118818329344 * (r456 col / rDen col % 65536) + 1238756749429688566766371 * (r942 col / rDen col % 65536) + 1208030484808567852431616 * (r1435 col / rDen col % 65536))) + (1209274230794699803565967 * (r466 col / rDen col % 65536) + 1207499602203152119670636 * (r952 col / rDen col % 65536) + 1206518696998313520822516 * (r1445 col / rDen col % 65536))) + (1216435972774758869083510 * (r476 col / rDen col % 65536) + 992993062870245615246910 * (r962 col / rDen col % 65536) + 1199942615404887465240365 * (r1455 col / rDen col % 65536))) + (1175883922077190199657576 * (r486 col / rDen col % 65536) + 1234016574098674578198636 * (r972 col / rDen col % 65536) + 1194669450770047071033336 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176474049056600495978539809 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_625 (col : Nat) : specialized625 col = jrNat 625 col := by
  rfl

def alphaSpecial625 (b : Nat) : Nat :=
  sumNat (fun j => (specialized625 (20*b+j) - if 625 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_625 (b : Nat) : alphaPart 625 b = alphaSpecial625 b := by
  unfold alphaPart alphaSpecial625
  simp only [specialized_correct_625]

theorem alpha_part_625_0 : alphaPart 625 0 = 4652311081041333233238757 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_1 : alphaPart 625 1 = 4924074022705081910414740 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_2 : alphaPart 625 2 = 2661332338333450970891271 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_3 : alphaPart 625 3 = 4479931445213043130292405 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_4 : alphaPart 625 4 = 4490708904779391892923664 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_5 : alphaPart 625 5 = 4063550764808479263620924 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_6 : alphaPart 625 6 = 5337088913007307522825123 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_7 : alphaPart 625 7 = 4658053015427487635769887 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_8 : alphaPart 625 8 = 5567984685374775808314812 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_9 : alphaPart 625 9 = 5384257713099696490599945 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_10 : alphaPart 625 10 = 3933844385321614380174741 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_11 : alphaPart 625 11 = 5160422821021227810032290 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_12 : alphaPart 625 12 = 4151667849597778682853945 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_13 : alphaPart 625 13 = 4257652746875589482667739 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_14 : alphaPart 625 14 = 4844259762275770312551977 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_15 : alphaPart 625 15 = 5418578587080187688166524 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_16 : alphaPart 625 16 = 5037421511382553881860216 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_17 : alphaPart 625 17 = 4499685920855993680371052 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_18 : alphaPart 625 18 = 4794842986764601349293999 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_19 : alphaPart 625 19 = 5831429269314035277891625 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_20 : alphaPart 625 20 = 4664986737718544565568431 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_21 : alphaPart 625 21 = 4811365991011699754841044 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_22 : alphaPart 625 22 = 4643310498068694306144894 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_23 : alphaPart 625 23 = 4428817336886023851933345 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_24 : alphaPart 625 24 = 4480181598599691331505174 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_25 : alphaPart 625 25 = 6674220612575614998150584 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_26 : alphaPart 625 26 = 5221575165674780928797509 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_27 : alphaPart 625 27 = 4288971913777752592963300 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_28 : alphaPart 625 28 = 4839990473283560560604147 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_29 : alphaPart 625 29 = 4976413758365815194250937 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_30 : alphaPart 625 30 = 3703452898138823310070299 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_31 : alphaPart 625 31 = 4272533069623026798788105 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_32 : alphaPart 625 32 = 5215912154512804422224912 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_33 : alphaPart 625 33 = 6541735247901170062554311 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_34 : alphaPart 625 34 = 5074242680536108232102294 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_35 : alphaPart 625 35 = 6404353305978544256796835 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_36 : alphaPart 625 36 = 5379786077015893019073646 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_37 : alphaPart 625 37 = 4659971099028404259984993 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_38 : alphaPart 625 38 = 5164872748829667422426905 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_39 : alphaPart 625 39 = 4245176191797175238808828 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_40 : alphaPart 625 40 = 5908088266888821056878813 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_41 : alphaPart 625 41 = 4203033589817796940319755 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_42 : alphaPart 625 42 = 5435290746673976546403806 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_43 : alphaPart 625 43 = 5281356691655256144756930 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_44 : alphaPart 625 44 = 7427234531206695724279042 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_45 : alphaPart 625 45 = 4126013804681536200658529 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_46 : alphaPart 625 46 = 3880408155786794926199876 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_47 : alphaPart 625 47 = 5418752768691153246436122 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_48 : alphaPart 625 48 = 4523683931925568985394248 := by
  rw [alpha_special_eq_625]
  decide +kernel
theorem alpha_part_625_49 : alphaPart 625 49 = 4035962771175582014526723 := by
  rw [alpha_special_eq_625]
  decide +kernel

def alphaValues625 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4652311081041333233238757 else (if b < 2 then 4924074022705081910414740 else 2661332338333450970891271)) else (if b < 4 then 4479931445213043130292405 else (if b < 5 then 4490708904779391892923664 else 4063550764808479263620924))) else (if b < 9 then (if b < 7 then 5337088913007307522825123 else (if b < 8 then 4658053015427487635769887 else 5567984685374775808314812)) else (if b < 10 then 5384257713099696490599945 else (if b < 11 then 3933844385321614380174741 else 5160422821021227810032290)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4151667849597778682853945 else (if b < 14 then 4257652746875589482667739 else 4844259762275770312551977)) else (if b < 16 then 5418578587080187688166524 else (if b < 17 then 5037421511382553881860216 else 4499685920855993680371052))) else (if b < 21 then (if b < 19 then 4794842986764601349293999 else (if b < 20 then 5831429269314035277891625 else 4664986737718544565568431)) else (if b < 23 then (if b < 22 then 4811365991011699754841044 else 4643310498068694306144894) else (if b < 24 then 4428817336886023851933345 else 4480181598599691331505174))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6674220612575614998150584 else (if b < 27 then 5221575165674780928797509 else 4288971913777752592963300)) else (if b < 29 then 4839990473283560560604147 else (if b < 30 then 4976413758365815194250937 else 3703452898138823310070299))) else (if b < 34 then (if b < 32 then 4272533069623026798788105 else (if b < 33 then 5215912154512804422224912 else 6541735247901170062554311)) else (if b < 35 then 5074242680536108232102294 else (if b < 36 then 6404353305978544256796835 else 5379786077015893019073646)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4659971099028404259984993 else (if b < 39 then 5164872748829667422426905 else 4245176191797175238808828)) else (if b < 41 then 5908088266888821056878813 else (if b < 42 then 4203033589817796940319755 else 5435290746673976546403806))) else (if b < 46 then (if b < 44 then 5281356691655256144756930 else (if b < 45 then 7427234531206695724279042 else 4126013804681536200658529)) else (if b < 48 then (if b < 47 then 3880408155786794926199876 else 5418752768691153246436122) else (if b < 49 then 4523683931925568985394248 else 4035962771175582014526723))))))

theorem alpha_row_625 : alphaRow 625 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 625 380000000000000000000000000 alphaValues625
  · intro b
    fin_cases b
    · exact alpha_part_625_0
    · exact alpha_part_625_1
    · exact alpha_part_625_2
    · exact alpha_part_625_3
    · exact alpha_part_625_4
    · exact alpha_part_625_5
    · exact alpha_part_625_6
    · exact alpha_part_625_7
    · exact alpha_part_625_8
    · exact alpha_part_625_9
    · exact alpha_part_625_10
    · exact alpha_part_625_11
    · exact alpha_part_625_12
    · exact alpha_part_625_13
    · exact alpha_part_625_14
    · exact alpha_part_625_15
    · exact alpha_part_625_16
    · exact alpha_part_625_17
    · exact alpha_part_625_18
    · exact alpha_part_625_19
    · exact alpha_part_625_20
    · exact alpha_part_625_21
    · exact alpha_part_625_22
    · exact alpha_part_625_23
    · exact alpha_part_625_24
    · exact alpha_part_625_25
    · exact alpha_part_625_26
    · exact alpha_part_625_27
    · exact alpha_part_625_28
    · exact alpha_part_625_29
    · exact alpha_part_625_30
    · exact alpha_part_625_31
    · exact alpha_part_625_32
    · exact alpha_part_625_33
    · exact alpha_part_625_34
    · exact alpha_part_625_35
    · exact alpha_part_625_36
    · exact alpha_part_625_37
    · exact alpha_part_625_38
    · exact alpha_part_625_39
    · exact alpha_part_625_40
    · exact alpha_part_625_41
    · exact alpha_part_625_42
    · exact alpha_part_625_43
    · exact alpha_part_625_44
    · exact alpha_part_625_45
    · exact alpha_part_625_46
    · exact alpha_part_625_47
    · exact alpha_part_625_48
    · exact alpha_part_625_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
