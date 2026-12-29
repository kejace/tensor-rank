module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized826 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207873011304579011664876 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r492 col / rDen col % 65536) + 1212774502447725801122758 * (r986 col / rDen col % 65536))) + (1251752571706760384710036 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r502 col / rDen col % 65536) + 1437987775357038028608676 * (r996 col / rDen col % 65536))) + (1358570570028561064779316 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r512 col / rDen col % 65536) + 902487340876925233328416 * (r1006 col / rDen col % 65536))) + (1204112187556992483990866 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r522 col / rDen col % 65536) + 1189178379033636619734746 * (r1016 col / rDen col % 65536))) + (1231158120207760274795176 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r532 col / rDen col % 65536) + 1243533675975924864976276 * (r1026 col / rDen col % 65536))) + (1299975739142049010574385 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r542 col / rDen col % 65536) + 1360830986408346190879818 * (r1036 col / rDen col % 65536))) + (1215633100873394430369824 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r552 col / rDen col % 65536) + 1337782046765923895447651 * (r1046 col / rDen col % 65536))) + (1247435702512405398144166 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r562 col / rDen col % 65536) + 1180888249469978262752446 * (r1056 col / rDen col % 65536))) + (1216495922141320336341328 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r572 col / rDen col % 65536) + 1199543292899743812624496 * (r1066 col / rDen col % 65536))) + (1248541843551867026316697 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r582 col / rDen col % 65536) + 1192874644169185012035817 * (r1076 col / rDen col % 65536))) + (1393043537709729824403766 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r592 col / rDen col % 65536) + 1198372391628218441801896 * (r1086 col / rDen col % 65536))) + (1159947632305293278021152 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r602 col / rDen col % 65536) + 1216349091334728129283360 * (r1096 col / rDen col % 65536))) + (1265085166828996477642565 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r612 col / rDen col % 65536) + 1083985894304013836553866 * (r1106 col / rDen col % 65536))) + (1207119756575568542427376 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r622 col / rDen col % 65536) + 1195400345164860790581376 * (r1116 col / rDen col % 65536))) + (995824031844081537676120 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r632 col / rDen col % 65536) + 1142357691124882611890200 * (r1126 col / rDen col % 65536))) + (1080029667266751345039550 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r642 col / rDen col % 65536) + 1330990834364669363970466 * (r1136 col / rDen col % 65536))) + (1299419967180508230383614 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r652 col / rDen col % 65536) + 1271797407926693045367309 * (r1146 col / rDen col % 65536))) + (1338570611517445381626849 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r662 col / rDen col % 65536) + 1280144125524852602122483 * (r1156 col / rDen col % 65536))) + (1091647722534150953226129 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r672 col / rDen col % 65536) + 1342855469035734832849654 * (r1166 col / rDen col % 65536))) + (1273712047569621182108284 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r682 col / rDen col % 65536) + 1167271681187406685541392 * (r1176 col / rDen col % 65536))) + (1170552278462383557340033 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r692 col / rDen col % 65536) + 1201538359617419915894589 * (r1186 col / rDen col % 65536))) + (1209554634204238087335946 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r702 col / rDen col % 65536) + 1186610958474577582005526 * (r1196 col / rDen col % 65536))) + (997140061421974757435467 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r712 col / rDen col % 65536) + 1151650912125397786515382 * (r1206 col / rDen col % 65536))) + (985468137425861283521068 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r722 col / rDen col % 65536) + 1322363733648015382314628 * (r1216 col / rDen col % 65536))) + (1200356598810254644488554 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r732 col / rDen col % 65536) + 1108626923462134787514610 * (r1226 col / rDen col % 65536))) + (1185193477639060367223377 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r742 col / rDen col % 65536) + 1248796399384983200422461 * (r1236 col / rDen col % 65536))) + (1209703237338387996846820 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r752 col / rDen col % 65536) + 1208555154293300414414136 * (r1246 col / rDen col % 65536))) + (1313162210227925556369508 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r762 col / rDen col % 65536) + 1708697212117804132278484 * (r1256 col / rDen col % 65536))) + (1480981644988461681118834 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r772 col / rDen col % 65536) + 1057828118107929472050730 * (r1266 col / rDen col % 65536))) + (1210946020098755537031441 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r782 col / rDen col % 65536) + 1211130769791905026087566 * (r1276 col / rDen col % 65536))) + (1239618731138645724841972 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r792 col / rDen col % 65536) + 1220671214446322701066233 * (r1286 col / rDen col % 65536))) + (1238317893143396481027490 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r802 col / rDen col % 65536) + 1315620635855683338672985 * (r1296 col / rDen col % 65536))) + (1344764762062918840352635 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r812 col / rDen col % 65536) + 1147904154037020578968656 * (r1306 col / rDen col % 65536))) + (1149128226096911665209864 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r822 col / rDen col % 65536) + 1236801788382017175193624 * (r1316 col / rDen col % 65536))) + (1210040584792238910920264 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r832 col / rDen col % 65536) + 1209472839715005794580283 * (r1326 col / rDen col % 65536))) + (1199638064078190017206942 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r842 col / rDen col % 65536) + 995765816935590260107828 * (r1336 col / rDen col % 65536))) + (1320068561909328668426960 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r852 col / rDen col % 65536) + 1176729039190371593380944 * (r1346 col / rDen col % 65536))) + (1323902298106793594475904 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r862 col / rDen col % 65536) + 1123592665979958780752752 * (r1356 col / rDen col % 65536))) + (1206223239494896692458833 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r872 col / rDen col % 65536) + 1204031594634550881892222 * (r1366 col / rDen col % 65536))) + (1192974006504215210153420 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r882 col / rDen col % 65536) + 1240192465122193942592490 * (r1376 col / rDen col % 65536))) + (1231697756101526828561602 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r892 col / rDen col % 65536) + 1136086592008660119070036 * (r1386 col / rDen col % 65536))) + (1087775455948800502700450 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r902 col / rDen col % 65536) + 1254320605632772946095034 * (r1396 col / rDen col % 65536))) + (1217359589646007935147904 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r912 col / rDen col % 65536) + 1164822583673117907749056 * (r1406 col / rDen col % 65536))) + (1023500355441116506771476 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r922 col / rDen col % 65536) + 906459775137134664691176 * (r1416 col / rDen col % 65536))) + (1216521009034847225019328 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r932 col / rDen col % 65536) + 1232548695896959295113648 * (r1426 col / rDen col % 65536))) + (1212797024649372016966912 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r942 col / rDen col % 65536) + 1206590624573804488229632 * (r1436 col / rDen col % 65536))) + (1192703104857243739916699 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r952 col / rDen col % 65536) + 1205632437644989784917944 * (r1446 col / rDen col % 65536))) + (1206054033479095186794067 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r962 col / rDen col % 65536) + 1201134100676327218845489 * (r1456 col / rDen col % 65536))) + (1230417286806715778182996 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r972 col / rDen col % 65536) + 1232803526886374783897096 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178069659416039538188016397 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_826 (col : Nat) : specialized826 col = jrNat 826 col := by
  rfl

def alphaSpecial826 (b : Nat) : Nat :=
  sumNat (fun j => (specialized826 (20*b+j) - if 826 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_826 (b : Nat) : alphaPart 826 b = alphaSpecial826 b := by
  unfold alphaPart alphaSpecial826
  simp only [specialized_correct_826]

theorem alpha_part_826_0 : alphaPart 826 0 = 6586194291259190571890711 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_1 : alphaPart 826 1 = 5879710319678828765112790 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_2 : alphaPart 826 2 = 5829191562622240803110324 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_3 : alphaPart 826 3 = 5213017822211797236992391 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_4 : alphaPart 826 4 = 5548564974418349990633549 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_5 : alphaPart 826 5 = 6151210650437279150881245 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_6 : alphaPart 826 6 = 4549153742959516579763195 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_7 : alphaPart 826 7 = 5777131991991420917959226 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_8 : alphaPart 826 8 = 4314043157987573495653937 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_9 : alphaPart 826 9 = 4920055758764916224064649 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_10 : alphaPart 826 10 = 5361047355407893188905907 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_11 : alphaPart 826 11 = 5051508372370193134386790 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_12 : alphaPart 826 12 = 5377717269625437949698493 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_13 : alphaPart 826 13 = 5901635432648327670971881 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_14 : alphaPart 826 14 = 5308678439860099989042235 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_15 : alphaPart 826 15 = 5015238815428055574108234 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_16 : alphaPart 826 16 = 4323348131642792075990450 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_17 : alphaPart 826 17 = 5045591586236038237698281 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_18 : alphaPart 826 18 = 3867497221476483201414486 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_19 : alphaPart 826 19 = 4198413258596591670538965 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_20 : alphaPart 826 20 = 4486507431147375330706844 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_21 : alphaPart 826 21 = 4216777361497874298857952 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_22 : alphaPart 826 22 = 5699402309604905063587933 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_23 : alphaPart 826 23 = 6830958963054547203894620 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_24 : alphaPart 826 24 = 5333786615712876505960153 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_25 : alphaPart 826 25 = 5161406279929675427212610 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_26 : alphaPart 826 26 = 5694837203404255989055969 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_27 : alphaPart 826 27 = 5486915210711247806185552 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_28 : alphaPart 826 28 = 8506949834486295376809328 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_29 : alphaPart 826 29 = 2218532796437390685258220 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_30 : alphaPart 826 30 = 6995015591926477111506527 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_31 : alphaPart 826 31 = 4669534834268848551571710 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_32 : alphaPart 826 32 = 4286266576459701661025457 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_33 : alphaPart 826 33 = 7092214988441053780546259 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_34 : alphaPart 826 34 = 4461462727681130538380444 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_35 : alphaPart 826 35 = 5533972890678098262789757 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_36 : alphaPart 826 36 = 6994467238513105012021337 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_37 : alphaPart 826 37 = 5928061581013525355152178 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_38 : alphaPart 826 38 = 6741128063502280175134668 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_39 : alphaPart 826 39 = 4693337749831081273563826 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_40 : alphaPart 826 40 = 6805538078075992308029453 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_41 : alphaPart 826 41 = 5746659692011589307126790 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_42 : alphaPart 826 42 = 7445099164941540513022892 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_43 : alphaPart 826 43 = 9121306650508450790532801 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_44 : alphaPart 826 44 = 6561848186967987043726984 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_45 : alphaPart 826 45 = 5197132900508076384667810 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_46 : alphaPart 826 46 = 6204371391025979002357332 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_47 : alphaPart 826 47 = 6011156972198816435307019 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_48 : alphaPart 826 48 = 6085660368465553977000808 := by
  rw [alpha_special_eq_826]
  decide +kernel
theorem alpha_part_826_49 : alphaPart 826 49 = 5077750783552733921948128 := by
  rw [alpha_special_eq_826]
  decide +kernel

def alphaValues826 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6586194291259190571890711 else (if b < 2 then 5879710319678828765112790 else 5829191562622240803110324)) else (if b < 4 then 5213017822211797236992391 else (if b < 5 then 5548564974418349990633549 else 6151210650437279150881245))) else (if b < 9 then (if b < 7 then 4549153742959516579763195 else (if b < 8 then 5777131991991420917959226 else 4314043157987573495653937)) else (if b < 10 then 4920055758764916224064649 else (if b < 11 then 5361047355407893188905907 else 5051508372370193134386790)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5377717269625437949698493 else (if b < 14 then 5901635432648327670971881 else 5308678439860099989042235)) else (if b < 16 then 5015238815428055574108234 else (if b < 17 then 4323348131642792075990450 else 5045591586236038237698281))) else (if b < 21 then (if b < 19 then 3867497221476483201414486 else (if b < 20 then 4198413258596591670538965 else 4486507431147375330706844)) else (if b < 23 then (if b < 22 then 4216777361497874298857952 else 5699402309604905063587933) else (if b < 24 then 6830958963054547203894620 else 5333786615712876505960153))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5161406279929675427212610 else (if b < 27 then 5694837203404255989055969 else 5486915210711247806185552)) else (if b < 29 then 8506949834486295376809328 else (if b < 30 then 2218532796437390685258220 else 6995015591926477111506527))) else (if b < 34 then (if b < 32 then 4669534834268848551571710 else (if b < 33 then 4286266576459701661025457 else 7092214988441053780546259)) else (if b < 35 then 4461462727681130538380444 else (if b < 36 then 5533972890678098262789757 else 6994467238513105012021337)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5928061581013525355152178 else (if b < 39 then 6741128063502280175134668 else 4693337749831081273563826)) else (if b < 41 then 6805538078075992308029453 else (if b < 42 then 5746659692011589307126790 else 7445099164941540513022892))) else (if b < 46 then (if b < 44 then 9121306650508450790532801 else (if b < 45 then 6561848186967987043726984 else 5197132900508076384667810)) else (if b < 48 then (if b < 47 then 6204371391025979002357332 else 6011156972198816435307019) else (if b < 49 then 6085660368465553977000808 else 5077750783552733921948128))))))

theorem alpha_row_826 : alphaRow 826 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 826 380000000000000000000000000 alphaValues826
  · intro b
    fin_cases b
    · exact alpha_part_826_0
    · exact alpha_part_826_1
    · exact alpha_part_826_2
    · exact alpha_part_826_3
    · exact alpha_part_826_4
    · exact alpha_part_826_5
    · exact alpha_part_826_6
    · exact alpha_part_826_7
    · exact alpha_part_826_8
    · exact alpha_part_826_9
    · exact alpha_part_826_10
    · exact alpha_part_826_11
    · exact alpha_part_826_12
    · exact alpha_part_826_13
    · exact alpha_part_826_14
    · exact alpha_part_826_15
    · exact alpha_part_826_16
    · exact alpha_part_826_17
    · exact alpha_part_826_18
    · exact alpha_part_826_19
    · exact alpha_part_826_20
    · exact alpha_part_826_21
    · exact alpha_part_826_22
    · exact alpha_part_826_23
    · exact alpha_part_826_24
    · exact alpha_part_826_25
    · exact alpha_part_826_26
    · exact alpha_part_826_27
    · exact alpha_part_826_28
    · exact alpha_part_826_29
    · exact alpha_part_826_30
    · exact alpha_part_826_31
    · exact alpha_part_826_32
    · exact alpha_part_826_33
    · exact alpha_part_826_34
    · exact alpha_part_826_35
    · exact alpha_part_826_36
    · exact alpha_part_826_37
    · exact alpha_part_826_38
    · exact alpha_part_826_39
    · exact alpha_part_826_40
    · exact alpha_part_826_41
    · exact alpha_part_826_42
    · exact alpha_part_826_43
    · exact alpha_part_826_44
    · exact alpha_part_826_45
    · exact alpha_part_826_46
    · exact alpha_part_826_47
    · exact alpha_part_826_48
    · exact alpha_part_826_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
