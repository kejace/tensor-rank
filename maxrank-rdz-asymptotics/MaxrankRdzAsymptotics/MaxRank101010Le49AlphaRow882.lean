module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized882 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1160330682283592783842687 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r498 col / rDen col % 65536) + 1224478533055737985211218 * (r982 col / rDen col % 65536))) + (1151166131698030866119461 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r508 col / rDen col % 65536) + 1269727589542793658514051 * (r992 col / rDen col % 65536))) + (1130636484683335625064078 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r518 col / rDen col % 65536) + 977305013363403786450192 * (r1002 col / rDen col % 65536))) + (1175754593466035262141236 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r528 col / rDen col % 65536) + 1063587656380869191635236 * (r1012 col / rDen col % 65536))) + (1230736243694001681251416 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r538 col / rDen col % 65536) + 1224443055639913350183796 * (r1022 col / rDen col % 65536))) + (1246843704460678083013732 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r548 col / rDen col % 65536) + 1172029420316154833793298 * (r1032 col / rDen col % 65536))) + (1181756477354500776132806 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r558 col / rDen col % 65536) + 1269201748583878876936551 * (r1042 col / rDen col % 65536))) + (1159441373000234990748672 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r568 col / rDen col % 65536) + 1246280126060893637917408 * (r1052 col / rDen col % 65536))) + (1262821896640061572489164 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r578 col / rDen col % 65536) + 1181280120348952101371786 * (r1062 col / rDen col % 65536))) + (1118463558959106718621068 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r588 col / rDen col % 65536) + 1243349737389288888268044 * (r1072 col / rDen col % 65536))) + (1311967938103140752987368 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r598 col / rDen col % 65536) + 1218630542585419835789780 * (r1082 col / rDen col % 65536))) + (1362692793521945080707322 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r608 col / rDen col % 65536) + 1250873139436827901268932 * (r1092 col / rDen col % 65536))) + (1163568451189849119124095 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r618 col / rDen col % 65536) + 1249760680759328383855166 * (r1102 col / rDen col % 65536))) + (1222246892462243056230100 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r628 col / rDen col % 65536) + 1185056827315217859996688 * (r1112 col / rDen col % 65536))) + (1284721879484981248516968 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r638 col / rDen col % 65536) + 1185993182508546374234710 * (r1122 col / rDen col % 65536))) + (1220247847991581375191803 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r648 col / rDen col % 65536) + 1257829470148852732950486 * (r1132 col / rDen col % 65536))) + (1281193863605004910335743 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r658 col / rDen col % 65536) + 1364033684433327707277083 * (r1142 col / rDen col % 65536))) + (1124678158454472013892228 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r668 col / rDen col % 65536) + 1126489834979027044259779 * (r1152 col / rDen col % 65536))) + (1314645778734754453624711 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r678 col / rDen col % 65536) + 1090267115573329913295202 * (r1162 col / rDen col % 65536))) + (1184628722761859218239116 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r688 col / rDen col % 65536) + 1195650685550547848170284 * (r1172 col / rDen col % 65536))) + (1315640659565725015125538 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r698 col / rDen col % 65536) + 1230706659740067537536015 * (r1182 col / rDen col % 65536))) + (1219648468415927135253457 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r708 col / rDen col % 65536) + 1197290086367850854946661 * (r1192 col / rDen col % 65536))) + (1130395968757298965890886 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r718 col / rDen col % 65536) + 1163268937278349433648662 * (r1202 col / rDen col % 65536))) + (1113862369814168082776346 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r728 col / rDen col % 65536) + 1166462194598857802540506 * (r1212 col / rDen col % 65536))) + (1332673311852752954325664 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r738 col / rDen col % 65536) + 1132317220910423418376768 * (r1222 col / rDen col % 65536))) + (1233774537757094957467411 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r748 col / rDen col % 65536) + 1200792532576972335370401 * (r1232 col / rDen col % 65536))) + (1230637428385102992229886 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r758 col / rDen col % 65536) + 1206479437295847255957236 * (r1242 col / rDen col % 65536))) + (1187818180941759028468768 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r768 col / rDen col % 65536) + 1119295505921845176364672 * (r1252 col / rDen col % 65536))) + (1292460820927233606281524 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r778 col / rDen col % 65536) + 1281144573149008625346532 * (r1262 col / rDen col % 65536))) + (941447946905190191357067 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r788 col / rDen col % 65536) + 1250136023499643588145618 * (r1272 col / rDen col % 65536))) + (1132213102835701412556976 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r798 col / rDen col % 65536) + 1219961215794668462257486 * (r1282 col / rDen col % 65536))) + (1262825526053657644273955 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r808 col / rDen col % 65536) + 1169014536629820063178867 * (r1292 col / rDen col % 65536))) + (1356774749383213380837523 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r818 col / rDen col % 65536) + 1150393823493255665664656 * (r1302 col / rDen col % 65536))) + (1121276388164666380592476 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r828 col / rDen col % 65536) + 1104747437178137715323989 * (r1312 col / rDen col % 65536))) + (1035977272737656682308224 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r838 col / rDen col % 65536) + 1412759071131873607733692 * (r1322 col / rDen col % 65536))) + (1264762027458498387177816 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r848 col / rDen col % 65536) + 1336172797145175492353208 * (r1332 col / rDen col % 65536))) + (1159264174011513604643402 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r858 col / rDen col % 65536) + 1193888933231312797623179 * (r1342 col / rDen col % 65536))) + (1080441541086254139195617 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r868 col / rDen col % 65536) + 1330359088860785620666789 * (r1352 col / rDen col % 65536))) + (1193558164365080726076601 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r878 col / rDen col % 65536) + 1104652951938383530559458 * (r1362 col / rDen col % 65536))) + (1229928234468250469059639 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r888 col / rDen col % 65536) + 1137790979210010795547435 * (r1372 col / rDen col % 65536))) + (1188569809127220651472216 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r898 col / rDen col % 65536) + 1172348895962826886151776 * (r1382 col / rDen col % 65536))) + (880504196131474829685088 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r908 col / rDen col % 65536) + 1050203447990125861514408 * (r1392 col / rDen col % 65536))) + (1245584718754376505260465 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r918 col / rDen col % 65536) + 1174431103299354270653821 * (r1402 col / rDen col % 65536))) + (1220840449599627573932752 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r928 col / rDen col % 65536) + 1040129867835632938746976 * (r1412 col / rDen col % 65536))) + (1207013790136762054519326 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r938 col / rDen col % 65536) + 1207690689679429655409601 * (r1422 col / rDen col % 65536))) + (1161319756714917670918771 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r948 col / rDen col % 65536) + 1225750480706781373187107 * (r1432 col / rDen col % 65536))) + (1094208352809633701106176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r958 col / rDen col % 65536) + 1181355752113074696977376 * (r1442 col / rDen col % 65536))) + (1207955501115425913354700 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r968 col / rDen col % 65536) + 1219369236586357838036287 * (r1452 col / rDen col % 65536))) + (1202430673598703679321147 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r978 col / rDen col % 65536) + 1217206676656207294499954 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176590048830614600001258520 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_882 (col : Nat) : specialized882 col = jrNat 882 col := by
  rfl

def alphaSpecial882 (b : Nat) : Nat :=
  sumNat (fun j => (specialized882 (20*b+j) - if 882 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_882 (b : Nat) : alphaPart 882 b = alphaSpecial882 b := by
  unfold alphaPart alphaSpecial882
  simp only [specialized_correct_882]

theorem alpha_part_882_0 : alphaPart 882 0 = 5361155015643772366598030 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_1 : alphaPart 882 1 = 4682695230759123003653440 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_2 : alphaPart 882 2 = 3779431000142445439672054 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_3 : alphaPart 882 3 = 6373656741214888350084580 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_4 : alphaPart 882 4 = 5668249347525826408201772 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_5 : alphaPart 882 5 = 4712649780491350925754149 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_6 : alphaPart 882 6 = 4361193370020253869626591 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_7 : alphaPart 882 7 = 5056953877067997545431613 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_8 : alphaPart 882 8 = 4437013756747242408747191 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_9 : alphaPart 882 9 = 5194142408219358567211339 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_10 : alphaPart 882 10 = 5174762546342839062189665 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_11 : alphaPart 882 11 = 5154963203685048876386128 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_12 : alphaPart 882 12 = 4631536903743101964270720 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_13 : alphaPart 882 13 = 6575719183019309241036169 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_14 : alphaPart 882 14 = 4706658175233732602716972 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_15 : alphaPart 882 15 = 4694760402124100171454263 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_16 : alphaPart 882 16 = 5824413915453353553379720 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_17 : alphaPart 882 17 = 5188718416734495916761786 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_18 : alphaPart 882 18 = 4711080166933469814438217 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_19 : alphaPart 882 19 = 5189115265816594516766365 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_20 : alphaPart 882 20 = 4787306767854659873146860 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_21 : alphaPart 882 21 = 5234403927354902044961216 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_22 : alphaPart 882 22 = 6150633186392928827223150 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_23 : alphaPart 882 23 = 4825867386435932295915740 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_24 : alphaPart 882 24 = 5227766217169405380462442 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_25 : alphaPart 882 25 = 5318413194776677166761465 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_26 : alphaPart 882 26 = 3923736617434323702179226 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_27 : alphaPart 882 27 = 4410148325247602177885846 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_28 : alphaPart 882 28 = 4532697039314172540224945 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_29 : alphaPart 882 29 = 4283974791858419678630502 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_30 : alphaPart 882 30 = 4123634478401434981899928 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_31 : alphaPart 882 31 = 5468095552515793430602871 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_32 : alphaPart 882 32 = 4015905697738143631606462 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_33 : alphaPart 882 33 = 4643349538375663444627998 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_34 : alphaPart 882 34 = 4622836347738476132582606 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_35 : alphaPart 882 35 = 4288558549427333068821063 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_36 : alphaPart 882 36 = 4399240562908838311572464 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_37 : alphaPart 882 37 = 4896901851065794961248892 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_38 : alphaPart 882 38 = 4416770658702976406637941 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_39 : alphaPart 882 39 = 4316105127287074565410717 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_40 : alphaPart 882 40 = 6300743695159235804445262 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_41 : alphaPart 882 41 = 4313882258804432339503142 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_42 : alphaPart 882 42 = 5165392476924032566326688 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_43 : alphaPart 882 43 = 4500147316866289593238297 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_44 : alphaPart 882 44 = 5225683441154743610008491 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_45 : alphaPart 882 45 = 4087951018039174623527039 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_46 : alphaPart 882 46 = 5872758158926409379562185 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_47 : alphaPart 882 47 = 5013327469320586502687068 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_48 : alphaPart 882 48 = 4473118746267202597230537 := by
  rw [alpha_special_eq_882]
  decide +kernel
theorem alpha_part_882_49 : alphaPart 882 49 = 4583806965058328017399527 := by
  rw [alpha_special_eq_882]
  decide +kernel

def alphaValues882 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5361155015643772366598030 else (if b < 2 then 4682695230759123003653440 else 3779431000142445439672054)) else (if b < 4 then 6373656741214888350084580 else (if b < 5 then 5668249347525826408201772 else 4712649780491350925754149))) else (if b < 9 then (if b < 7 then 4361193370020253869626591 else (if b < 8 then 5056953877067997545431613 else 4437013756747242408747191)) else (if b < 10 then 5194142408219358567211339 else (if b < 11 then 5174762546342839062189665 else 5154963203685048876386128)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4631536903743101964270720 else (if b < 14 then 6575719183019309241036169 else 4706658175233732602716972)) else (if b < 16 then 4694760402124100171454263 else (if b < 17 then 5824413915453353553379720 else 5188718416734495916761786))) else (if b < 21 then (if b < 19 then 4711080166933469814438217 else (if b < 20 then 5189115265816594516766365 else 4787306767854659873146860)) else (if b < 23 then (if b < 22 then 5234403927354902044961216 else 6150633186392928827223150) else (if b < 24 then 4825867386435932295915740 else 5227766217169405380462442))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5318413194776677166761465 else (if b < 27 then 3923736617434323702179226 else 4410148325247602177885846)) else (if b < 29 then 4532697039314172540224945 else (if b < 30 then 4283974791858419678630502 else 4123634478401434981899928))) else (if b < 34 then (if b < 32 then 5468095552515793430602871 else (if b < 33 then 4015905697738143631606462 else 4643349538375663444627998)) else (if b < 35 then 4622836347738476132582606 else (if b < 36 then 4288558549427333068821063 else 4399240562908838311572464)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4896901851065794961248892 else (if b < 39 then 4416770658702976406637941 else 4316105127287074565410717)) else (if b < 41 then 6300743695159235804445262 else (if b < 42 then 4313882258804432339503142 else 5165392476924032566326688))) else (if b < 46 then (if b < 44 then 4500147316866289593238297 else (if b < 45 then 5225683441154743610008491 else 4087951018039174623527039)) else (if b < 48 then (if b < 47 then 5872758158926409379562185 else 5013327469320586502687068) else (if b < 49 then 4473118746267202597230537 else 4583806965058328017399527))))))

theorem alpha_row_882 : alphaRow 882 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 882 380000000000000000000000000 alphaValues882
  · intro b
    fin_cases b
    · exact alpha_part_882_0
    · exact alpha_part_882_1
    · exact alpha_part_882_2
    · exact alpha_part_882_3
    · exact alpha_part_882_4
    · exact alpha_part_882_5
    · exact alpha_part_882_6
    · exact alpha_part_882_7
    · exact alpha_part_882_8
    · exact alpha_part_882_9
    · exact alpha_part_882_10
    · exact alpha_part_882_11
    · exact alpha_part_882_12
    · exact alpha_part_882_13
    · exact alpha_part_882_14
    · exact alpha_part_882_15
    · exact alpha_part_882_16
    · exact alpha_part_882_17
    · exact alpha_part_882_18
    · exact alpha_part_882_19
    · exact alpha_part_882_20
    · exact alpha_part_882_21
    · exact alpha_part_882_22
    · exact alpha_part_882_23
    · exact alpha_part_882_24
    · exact alpha_part_882_25
    · exact alpha_part_882_26
    · exact alpha_part_882_27
    · exact alpha_part_882_28
    · exact alpha_part_882_29
    · exact alpha_part_882_30
    · exact alpha_part_882_31
    · exact alpha_part_882_32
    · exact alpha_part_882_33
    · exact alpha_part_882_34
    · exact alpha_part_882_35
    · exact alpha_part_882_36
    · exact alpha_part_882_37
    · exact alpha_part_882_38
    · exact alpha_part_882_39
    · exact alpha_part_882_40
    · exact alpha_part_882_41
    · exact alpha_part_882_42
    · exact alpha_part_882_43
    · exact alpha_part_882_44
    · exact alpha_part_882_45
    · exact alpha_part_882_46
    · exact alpha_part_882_47
    · exact alpha_part_882_48
    · exact alpha_part_882_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
