module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized862 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178497850925298299648021194 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_862 (col : Nat) : specialized862 col = jrNat 862 col := by
  rfl

def alphaSpecial862 (b : Nat) : Nat :=
  sumNat (fun j => (specialized862 (20*b+j) - if 862 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_862 (b : Nat) : alphaPart 862 b = alphaSpecial862 b := by
  unfold alphaPart alphaSpecial862
  simp only [specialized_correct_862]

theorem alpha_part_862_0 : alphaPart 862 0 = 5010224103584497538446322 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_1 : alphaPart 862 1 = 4337768896787080958727332 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_2 : alphaPart 862 2 = 5446721173553946953416490 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_3 : alphaPart 862 3 = 4890256802057900664587003 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_4 : alphaPart 862 4 = 5464647430973568879187519 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_5 : alphaPart 862 5 = 5634553675042909214258054 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_6 : alphaPart 862 6 = 4499603741180818687627928 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_7 : alphaPart 862 7 = 4609915993349686048084583 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_8 : alphaPart 862 8 = 3764280303903023960282896 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_9 : alphaPart 862 9 = 5489095320823966176158020 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_10 : alphaPart 862 10 = 4438633737774446926848494 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_11 : alphaPart 862 11 = 5031231271320806157209617 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_12 : alphaPart 862 12 = 5118117995564449041057222 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_13 : alphaPart 862 13 = 4820455523961295428972622 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_14 : alphaPart 862 14 = 5368058187832362987524115 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_15 : alphaPart 862 15 = 4297456590981402244296457 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_16 : alphaPart 862 16 = 4516206096401312661924906 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_17 : alphaPart 862 17 = 3361632766336884092873531 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_18 : alphaPart 862 18 = 5101483495654931439576500 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_19 : alphaPart 862 19 = 4356227433037137945238334 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_20 : alphaPart 862 20 = 4293891947235106621556571 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_21 : alphaPart 862 21 = 3700254649767269328138190 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_22 : alphaPart 862 22 = 5341262079710125302900278 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_23 : alphaPart 862 23 = 6365270779246716276091651 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_24 : alphaPart 862 24 = 3864317132678502504266912 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_25 : alphaPart 862 25 = 5338202971912709207957236 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_26 : alphaPart 862 26 = 5170852682723440479533929 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_27 : alphaPart 862 27 = 4163587323638521995634793 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_28 : alphaPart 862 28 = 5042115426650429033563196 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_29 : alphaPart 862 29 = 4615096607721420685032031 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_30 : alphaPart 862 30 = 4613135848751329093411732 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_31 : alphaPart 862 31 = 3995550265629288812978601 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_32 : alphaPart 862 32 = 4627700152619182742219786 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_33 : alphaPart 862 33 = 3724104560849994592844491 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_34 : alphaPart 862 34 = 5967182503120272388514464 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_35 : alphaPart 862 35 = 4674633080553087556924081 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_36 : alphaPart 862 36 = 5369199240221555637999552 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_37 : alphaPart 862 37 = 6306807063121250584961626 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_38 : alphaPart 862 38 = 6207042566845234917107860 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_39 : alphaPart 862 39 = 6228070639998646497571941 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_40 : alphaPart 862 40 = 6882974020717411154422343 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_41 : alphaPart 862 41 = 4931647795494034336769846 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_42 : alphaPart 862 42 = 4919552104824584073261569 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_43 : alphaPart 862 43 = 4158295073772100851396563 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_44 : alphaPart 862 44 = 4279162637970225265950033 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_45 : alphaPart 862 45 = 6403422141227689070785767 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_46 : alphaPart 862 46 = 4099045789080023748409574 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_47 : alphaPart 862 47 = 4466347797267077425015012 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_48 : alphaPart 862 48 = 4531847158261753863110656 := by
  rw [alpha_special_eq_862]
  decide +kernel
theorem alpha_part_862_49 : alphaPart 862 49 = 4707125307139318794013016 := by
  rw [alpha_special_eq_862]
  decide +kernel

def alphaValues862 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5010224103584497538446322 else (if b < 2 then 4337768896787080958727332 else 5446721173553946953416490)) else (if b < 4 then 4890256802057900664587003 else (if b < 5 then 5464647430973568879187519 else 5634553675042909214258054))) else (if b < 9 then (if b < 7 then 4499603741180818687627928 else (if b < 8 then 4609915993349686048084583 else 3764280303903023960282896)) else (if b < 10 then 5489095320823966176158020 else (if b < 11 then 4438633737774446926848494 else 5031231271320806157209617)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5118117995564449041057222 else (if b < 14 then 4820455523961295428972622 else 5368058187832362987524115)) else (if b < 16 then 4297456590981402244296457 else (if b < 17 then 4516206096401312661924906 else 3361632766336884092873531))) else (if b < 21 then (if b < 19 then 5101483495654931439576500 else (if b < 20 then 4356227433037137945238334 else 4293891947235106621556571)) else (if b < 23 then (if b < 22 then 3700254649767269328138190 else 5341262079710125302900278) else (if b < 24 then 6365270779246716276091651 else 3864317132678502504266912))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5338202971912709207957236 else (if b < 27 then 5170852682723440479533929 else 4163587323638521995634793)) else (if b < 29 then 5042115426650429033563196 else (if b < 30 then 4615096607721420685032031 else 4613135848751329093411732))) else (if b < 34 then (if b < 32 then 3995550265629288812978601 else (if b < 33 then 4627700152619182742219786 else 3724104560849994592844491)) else (if b < 35 then 5967182503120272388514464 else (if b < 36 then 4674633080553087556924081 else 5369199240221555637999552)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6306807063121250584961626 else (if b < 39 then 6207042566845234917107860 else 6228070639998646497571941)) else (if b < 41 then 6882974020717411154422343 else (if b < 42 then 4931647795494034336769846 else 4919552104824584073261569))) else (if b < 46 then (if b < 44 then 4158295073772100851396563 else (if b < 45 then 4279162637970225265950033 else 6403422141227689070785767)) else (if b < 48 then (if b < 47 then 4099045789080023748409574 else 4466347797267077425015012) else (if b < 49 then 4531847158261753863110656 else 4707125307139318794013016))))))

theorem alpha_row_862 : alphaRow 862 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 862 380000000000000000000000000 alphaValues862
  · intro b
    fin_cases b
    · exact alpha_part_862_0
    · exact alpha_part_862_1
    · exact alpha_part_862_2
    · exact alpha_part_862_3
    · exact alpha_part_862_4
    · exact alpha_part_862_5
    · exact alpha_part_862_6
    · exact alpha_part_862_7
    · exact alpha_part_862_8
    · exact alpha_part_862_9
    · exact alpha_part_862_10
    · exact alpha_part_862_11
    · exact alpha_part_862_12
    · exact alpha_part_862_13
    · exact alpha_part_862_14
    · exact alpha_part_862_15
    · exact alpha_part_862_16
    · exact alpha_part_862_17
    · exact alpha_part_862_18
    · exact alpha_part_862_19
    · exact alpha_part_862_20
    · exact alpha_part_862_21
    · exact alpha_part_862_22
    · exact alpha_part_862_23
    · exact alpha_part_862_24
    · exact alpha_part_862_25
    · exact alpha_part_862_26
    · exact alpha_part_862_27
    · exact alpha_part_862_28
    · exact alpha_part_862_29
    · exact alpha_part_862_30
    · exact alpha_part_862_31
    · exact alpha_part_862_32
    · exact alpha_part_862_33
    · exact alpha_part_862_34
    · exact alpha_part_862_35
    · exact alpha_part_862_36
    · exact alpha_part_862_37
    · exact alpha_part_862_38
    · exact alpha_part_862_39
    · exact alpha_part_862_40
    · exact alpha_part_862_41
    · exact alpha_part_862_42
    · exact alpha_part_862_43
    · exact alpha_part_862_44
    · exact alpha_part_862_45
    · exact alpha_part_862_46
    · exact alpha_part_862_47
    · exact alpha_part_862_48
    · exact alpha_part_862_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
