module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized822 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196900440794005903244757 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r492 col / rDen col % 65536) + 1212774502447725801122758 * (r982 col / rDen col % 65536))) + (991324471942041775414076 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r502 col / rDen col % 65536) + 1437987775357038028608676 * (r992 col / rDen col % 65536))) + (1105347626074836773744956 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r512 col / rDen col % 65536) + 902487340876925233328416 * (r1002 col / rDen col % 65536))) + (1204418766526897109791746 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r522 col / rDen col % 65536) + 1189178379033636619734746 * (r1012 col / rDen col % 65536))) + (1257569277926918732196376 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r532 col / rDen col % 65536) + 1243533675975924864976276 * (r1022 col / rDen col % 65536))) + (1052815122323845410228692 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r542 col / rDen col % 65536) + 1360830986408346190879818 * (r1032 col / rDen col % 65536))) + (1150843945180003522406814 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r552 col / rDen col % 65536) + 1337782046765923895447651 * (r1042 col / rDen col % 65536))) + (1246068087133801828956736 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r562 col / rDen col % 65536) + 1180888249469978262752446 * (r1052 col / rDen col % 65536))) + (1227217322305843665996832 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r572 col / rDen col % 65536) + 1199543292899743812624496 * (r1062 col / rDen col % 65536))) + (1251106539034141706840905 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r582 col / rDen col % 65536) + 1192874644169185012035817 * (r1072 col / rDen col % 65536))) + (1096872381272420359926736 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r592 col / rDen col % 65536) + 1198372391628218441801896 * (r1082 col / rDen col % 65536))) + (1236137427739525606442320 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r602 col / rDen col % 65536) + 1216349091334728129283360 * (r1092 col / rDen col % 65536))) + (1347702983646046760126565 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r612 col / rDen col % 65536) + 1083985894304013836553866 * (r1102 col / rDen col % 65536))) + (1216474266913275652796576 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r622 col / rDen col % 65536) + 1195400345164860790581376 * (r1112 col / rDen col % 65536))) + (1428944207780192222653088 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r632 col / rDen col % 65536) + 1142357691124882611890200 * (r1122 col / rDen col % 65536))) + (1237185950417459153703169 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r642 col / rDen col % 65536) + 1330990834364669363970466 * (r1132 col / rDen col % 65536))) + (1238219026088665330563849 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r652 col / rDen col % 65536) + 1271797407926693045367309 * (r1142 col / rDen col % 65536))) + (1281709273724470368890564 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r662 col / rDen col % 65536) + 1280144125524852602122483 * (r1152 col / rDen col % 65536))) + (1089600084716631842060781 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r672 col / rDen col % 65536) + 1342855469035734832849654 * (r1162 col / rDen col % 65536))) + (1132687445614076298407056 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r682 col / rDen col % 65536) + 1167271681187406685541392 * (r1172 col / rDen col % 65536))) + (1172731090361436855337030 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r692 col / rDen col % 65536) + 1201538359617419915894589 * (r1182 col / rDen col % 65536))) + (1229489579025386937578686 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r702 col / rDen col % 65536) + 1186610958474577582005526 * (r1192 col / rDen col % 65536))) + (1110412962125393538330086 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r712 col / rDen col % 65536) + 1151650912125397786515382 * (r1202 col / rDen col % 65536))) + (1462879631663803744587524 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r722 col / rDen col % 65536) + 1322363733648015382314628 * (r1212 col / rDen col % 65536))) + (1370940751137476451102277 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r732 col / rDen col % 65536) + 1108626923462134787514610 * (r1222 col / rDen col % 65536))) + (1087113716549390421046567 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r742 col / rDen col % 65536) + 1248796399384983200422461 * (r1232 col / rDen col % 65536))) + (1212215469143112959754036 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r752 col / rDen col % 65536) + 1208555154293300414414136 * (r1242 col / rDen col % 65536))) + (1326620308648236835080217 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r762 col / rDen col % 65536) + 1708697212117804132278484 * (r1252 col / rDen col % 65536))) + (1034152009821788528503858 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r772 col / rDen col % 65536) + 1057828118107929472050730 * (r1262 col / rDen col % 65536))) + (1194614427598864125302021 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r782 col / rDen col % 65536) + 1211130769791905026087566 * (r1272 col / rDen col % 65536))) + (1127277536899583085856936 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r792 col / rDen col % 65536) + 1220671214446322701066233 * (r1282 col / rDen col % 65536))) + (1064835756758274430913897 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r802 col / rDen col % 65536) + 1315620635855683338672985 * (r1292 col / rDen col % 65536))) + (1363063531399439156255623 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r812 col / rDen col % 65536) + 1147904154037020578968656 * (r1302 col / rDen col % 65536))) + (1232378984814885136530976 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r822 col / rDen col % 65536) + 1236801788382017175193624 * (r1312 col / rDen col % 65536))) + (1208461683705652477251872 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r832 col / rDen col % 65536) + 1209472839715005794580283 * (r1322 col / rDen col % 65536))) + (1115390818276547214167716 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r842 col / rDen col % 65536) + 995765816935590260107828 * (r1332 col / rDen col % 65536))) + (1102590966891072018760032 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r852 col / rDen col % 65536) + 1176729039190371593380944 * (r1342 col / rDen col % 65536))) + (1299213833330842586105008 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r862 col / rDen col % 65536) + 1123592665979958780752752 * (r1352 col / rDen col % 65536))) + (1208204512491465576184951 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r872 col / rDen col % 65536) + 1204031594634550881892222 * (r1362 col / rDen col % 65536))) + (1199694407042452297624274 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r882 col / rDen col % 65536) + 1240192465122193942592490 * (r1372 col / rDen col % 65536))) + (1168388892694347204034525 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r892 col / rDen col % 65536) + 1136086592008660119070036 * (r1382 col / rDen col % 65536))) + (1302854792381109699719704 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r902 col / rDen col % 65536) + 1254320605632772946095034 * (r1392 col / rDen col % 65536))) + (1255796072535085932256192 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r912 col / rDen col % 65536) + 1164822583673117907749056 * (r1402 col / rDen col % 65536))) + (1230275685917665970172876 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r922 col / rDen col % 65536) + 906459775137134664691176 * (r1412 col / rDen col % 65536))) + (1245494956607108422544032 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r932 col / rDen col % 65536) + 1232548695896959295113648 * (r1422 col / rDen col % 65536))) + (1215533348966198043824896 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r942 col / rDen col % 65536) + 1206590624573804488229632 * (r1432 col / rDen col % 65536))) + (1195222246463893312002176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r952 col / rDen col % 65536) + 1205632437644989784917944 * (r1442 col / rDen col % 65536))) + (1209649763611780073422068 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r962 col / rDen col % 65536) + 1201134100676327218845489 * (r1452 col / rDen col % 65536))) + (1190197179031074590711116 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r972 col / rDen col % 65536) + 1232803526886374783897096 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177894534000937189237958611 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_822 (col : Nat) : specialized822 col = jrNat 822 col := by
  rfl

def alphaSpecial822 (b : Nat) : Nat :=
  sumNat (fun j => (specialized822 (20*b+j) - if 822 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_822 (b : Nat) : alphaPart 822 b = alphaSpecial822 b := by
  unfold alphaPart alphaSpecial822
  simp only [specialized_correct_822]

theorem alpha_part_822_0 : alphaPart 822 0 = 5298633742609057607931676 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_1 : alphaPart 822 1 = 7393885245216548063686628 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_2 : alphaPart 822 2 = 4326799511707062775531880 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_3 : alphaPart 822 3 = 5240065296353990456230165 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_4 : alphaPart 822 4 = 6263062352804195564652124 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_5 : alphaPart 822 5 = 5702290698321777531735657 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_6 : alphaPart 822 6 = 6299950321171342904782470 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_7 : alphaPart 822 7 = 6417794060119505249819066 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_8 : alphaPart 822 8 = 4420650502213839398894677 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_9 : alphaPart 822 9 = 4968193770720549646381737 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_10 : alphaPart 822 10 = 3687121852530684406289576 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_11 : alphaPart 822 11 = 5667150454359997792675005 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_12 : alphaPart 822 12 = 5070986717475777645334731 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_13 : alphaPart 822 13 = 5969352194139863437924361 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_14 : alphaPart 822 14 = 6302170279294223802197439 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_15 : alphaPart 822 15 = 6876060622546809200502024 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_16 : alphaPart 822 16 = 4860985983769985716035475 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_17 : alphaPart 822 17 = 7371154663850649712047198 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_18 : alphaPart 822 18 = 3538678779658139250291762 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_19 : alphaPart 822 19 = 5230628402088502583425335 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_20 : alphaPart 822 20 = 6322181811780323660212415 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_21 : alphaPart 822 21 = 5131916718134515008528222 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_22 : alphaPart 822 22 = 7457554227418551146344798 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_23 : alphaPart 822 23 = 5536160380249182339273314 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_24 : alphaPart 822 24 = 6242227279298217879496883 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_25 : alphaPart 822 25 = 3987735094929453141084906 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_26 : alphaPart 822 26 = 7069844002496984857145990 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_27 : alphaPart 822 27 = 6912894980133100434467494 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_28 : alphaPart 822 28 = 6789781924064306810749110 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_29 : alphaPart 822 29 = 5152208528795838659635610 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_30 : alphaPart 822 30 = 5354015878467785082047936 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_31 : alphaPart 822 31 = 5544411592054340861020673 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_32 : alphaPart 822 32 = 5574689749217491736123481 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_33 : alphaPart 822 33 = 4659446641434643911330069 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_34 : alphaPart 822 34 = 5557689718426720735144264 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_35 : alphaPart 822 35 = 4561136390990248131826238 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_36 : alphaPart 822 36 = 7396238601442500171616836 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_37 : alphaPart 822 37 = 6883484318715178564023265 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_38 : alphaPart 822 38 = 5142203635853701922015579 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_39 : alphaPart 822 39 = 4268559972188415297738783 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_40 : alphaPart 822 40 = 7648609358445992166330501 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_41 : alphaPart 822 41 = 7008686503250737647157535 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_42 : alphaPart 822 42 = 5483950692079932292511830 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_43 : alphaPart 822 43 = 5579734823767798815109615 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_44 : alphaPart 822 44 = 5054286960039136456260284 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_45 : alphaPart 822 45 = 6796773921193803273910155 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_46 : alphaPart 822 46 = 5483826846942815035998217 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_47 : alphaPart 822 47 = 5275202621588621823276613 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_48 : alphaPart 822 48 = 5670857376742526831657729 := by
  rw [alpha_special_eq_822]
  decide +kernel
theorem alpha_part_822_49 : alphaPart 822 49 = 4921587691608150822053505 := by
  rw [alpha_special_eq_822]
  decide +kernel

def alphaValues822 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5298633742609057607931676 else (if b < 2 then 7393885245216548063686628 else 4326799511707062775531880)) else (if b < 4 then 5240065296353990456230165 else (if b < 5 then 6263062352804195564652124 else 5702290698321777531735657))) else (if b < 9 then (if b < 7 then 6299950321171342904782470 else (if b < 8 then 6417794060119505249819066 else 4420650502213839398894677)) else (if b < 10 then 4968193770720549646381737 else (if b < 11 then 3687121852530684406289576 else 5667150454359997792675005)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5070986717475777645334731 else (if b < 14 then 5969352194139863437924361 else 6302170279294223802197439)) else (if b < 16 then 6876060622546809200502024 else (if b < 17 then 4860985983769985716035475 else 7371154663850649712047198))) else (if b < 21 then (if b < 19 then 3538678779658139250291762 else (if b < 20 then 5230628402088502583425335 else 6322181811780323660212415)) else (if b < 23 then (if b < 22 then 5131916718134515008528222 else 7457554227418551146344798) else (if b < 24 then 5536160380249182339273314 else 6242227279298217879496883))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3987735094929453141084906 else (if b < 27 then 7069844002496984857145990 else 6912894980133100434467494)) else (if b < 29 then 6789781924064306810749110 else (if b < 30 then 5152208528795838659635610 else 5354015878467785082047936))) else (if b < 34 then (if b < 32 then 5544411592054340861020673 else (if b < 33 then 5574689749217491736123481 else 4659446641434643911330069)) else (if b < 35 then 5557689718426720735144264 else (if b < 36 then 4561136390990248131826238 else 7396238601442500171616836)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6883484318715178564023265 else (if b < 39 then 5142203635853701922015579 else 4268559972188415297738783)) else (if b < 41 then 7648609358445992166330501 else (if b < 42 then 7008686503250737647157535 else 5483950692079932292511830))) else (if b < 46 then (if b < 44 then 5579734823767798815109615 else (if b < 45 then 5054286960039136456260284 else 6796773921193803273910155)) else (if b < 48 then (if b < 47 then 5483826846942815035998217 else 5275202621588621823276613) else (if b < 49 then 5670857376742526831657729 else 4921587691608150822053505))))))

theorem alpha_row_822 : alphaRow 822 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 822 380000000000000000000000000 alphaValues822
  · intro b
    fin_cases b
    · exact alpha_part_822_0
    · exact alpha_part_822_1
    · exact alpha_part_822_2
    · exact alpha_part_822_3
    · exact alpha_part_822_4
    · exact alpha_part_822_5
    · exact alpha_part_822_6
    · exact alpha_part_822_7
    · exact alpha_part_822_8
    · exact alpha_part_822_9
    · exact alpha_part_822_10
    · exact alpha_part_822_11
    · exact alpha_part_822_12
    · exact alpha_part_822_13
    · exact alpha_part_822_14
    · exact alpha_part_822_15
    · exact alpha_part_822_16
    · exact alpha_part_822_17
    · exact alpha_part_822_18
    · exact alpha_part_822_19
    · exact alpha_part_822_20
    · exact alpha_part_822_21
    · exact alpha_part_822_22
    · exact alpha_part_822_23
    · exact alpha_part_822_24
    · exact alpha_part_822_25
    · exact alpha_part_822_26
    · exact alpha_part_822_27
    · exact alpha_part_822_28
    · exact alpha_part_822_29
    · exact alpha_part_822_30
    · exact alpha_part_822_31
    · exact alpha_part_822_32
    · exact alpha_part_822_33
    · exact alpha_part_822_34
    · exact alpha_part_822_35
    · exact alpha_part_822_36
    · exact alpha_part_822_37
    · exact alpha_part_822_38
    · exact alpha_part_822_39
    · exact alpha_part_822_40
    · exact alpha_part_822_41
    · exact alpha_part_822_42
    · exact alpha_part_822_43
    · exact alpha_part_822_44
    · exact alpha_part_822_45
    · exact alpha_part_822_46
    · exact alpha_part_822_47
    · exact alpha_part_822_48
    · exact alpha_part_822_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
