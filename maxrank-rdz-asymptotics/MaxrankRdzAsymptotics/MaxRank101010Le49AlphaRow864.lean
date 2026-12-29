module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized864 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r8 col / rDen col % 65536) + 1230878771559919343471908 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r18 col / rDen col % 65536) + 1473473597054578787490676 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r28 col / rDen col % 65536) + 1103050314157680600219784 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r38 col / rDen col % 65536) + 1241368386251512615356328 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r48 col / rDen col % 65536) + 1256098622400959867068387 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r58 col / rDen col % 65536) + 1263779975880040784865142 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r68 col / rDen col % 65536) + 1021833930845487493438401 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r78 col / rDen col % 65536) + 1305795254293416499045168 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r88 col / rDen col % 65536) + 1259138453157368103470441 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r98 col / rDen col % 65536) + 1173264925307561616743580 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r108 col / rDen col % 65536) + 1226194900665313196258896 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r118 col / rDen col % 65536) + 1210222983247371394022780 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r128 col / rDen col % 65536) + 1142141596635765474329416 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r138 col / rDen col % 65536) + 1168609458439471288625248 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r148 col / rDen col % 65536) + 1222284142104858545934001 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r158 col / rDen col % 65536) + 1072286589294498693235316 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r168 col / rDen col % 65536) + 1246870296581629430205016 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r178 col / rDen col % 65536) + 1263899739889672925489110 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r188 col / rDen col % 65536) + 1252729291442315819361706 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r198 col / rDen col % 65536) + 1239301424833702913991364 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r208 col / rDen col % 65536) + 1178632715113406857373209 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r218 col / rDen col % 65536) + 1214088925386033074304451 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r228 col / rDen col % 65536) + 1272634551598829672337880 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r238 col / rDen col % 65536) + 1188790338899554844997622 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r248 col / rDen col % 65536) + 1186002709110043000384492 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r258 col / rDen col % 65536) + 1255086711678424593798901 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r268 col / rDen col % 65536) + 1199134256927956847987806 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r278 col / rDen col % 65536) + 692579247107169330051496 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r288 col / rDen col % 65536) + 1384531387166733921672163 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r298 col / rDen col % 65536) + 1231641348404709232871164 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r308 col / rDen col % 65536) + 1195372858571607549123206 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r318 col / rDen col % 65536) + 1257070947967783788983149 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r328 col / rDen col % 65536) + 1118591675841798398789696 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r338 col / rDen col % 65536) + 1243959081762917276546197 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r348 col / rDen col % 65536) + 1220539153187964223052365 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r358 col / rDen col % 65536) + 857252089964846331356410 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r368 col / rDen col % 65536) + 1173743516710396045239601 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r378 col / rDen col % 65536) + 1261765031179560807226240 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r388 col / rDen col % 65536) + 1111749948414343901733070 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r398 col / rDen col % 65536) + 1270441875261873211620388 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r408 col / rDen col % 65536) + 1453722481758869612485876 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r418 col / rDen col % 65536) + 1210162273446383840462429 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r428 col / rDen col % 65536) + 1223483570146332367169326 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r438 col / rDen col % 65536) + 1433764989597116575129376 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r448 col / rDen col % 65536) + 1269427041549573108057715 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r458 col / rDen col % 65536) + 1168794226990155658928454 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r468 col / rDen col % 65536) + 1219984362066997924454584 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r478 col / rDen col % 65536) + 1042380658732209825709935 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r488 col / rDen col % 65536) + 1254141243389028304240424 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 179350933577614955817342734 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_864 (col : Nat) : specialized864 col = jrNat 864 col := by
  rfl

def alphaSpecial864 (b : Nat) : Nat :=
  sumNat (fun j => (specialized864 (20*b+j) - if 864 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_864 (b : Nat) : alphaPart 864 b = alphaSpecial864 b := by
  unfold alphaPart alphaSpecial864
  simp only [specialized_correct_864]

theorem alpha_part_864_0 : alphaPart 864 0 = 6139196610780201348041993 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_1 : alphaPart 864 1 = 6903745120694711360729646 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_2 : alphaPart 864 2 = 6460255084329635556933076 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_3 : alphaPart 864 3 = 3915425202290739699476834 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_4 : alphaPart 864 4 = 4375163371103027001949202 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_5 : alphaPart 864 5 = 6935218198398569352308472 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_6 : alphaPart 864 6 = 4519620346459177732286543 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_7 : alphaPart 864 7 = 5774583457423830643421564 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_8 : alphaPart 864 8 = 5928748418777253823637225 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_9 : alphaPart 864 9 = 5214625797155485680337940 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_10 : alphaPart 864 10 = 6056696964534941647276886 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_11 : alphaPart 864 11 = 5716545395245967215601653 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_12 : alphaPart 864 12 = 8007156471241480747804937 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_13 : alphaPart 864 13 = 5373389775936915085169493 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_14 : alphaPart 864 14 = 5138327731187997534193932 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_15 : alphaPart 864 15 = 4814952697408924796166047 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_16 : alphaPart 864 16 = 6041381010264889246379482 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_17 : alphaPart 864 17 = 7635616272817826046945805 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_18 : alphaPart 864 18 = 5975113544654610112862851 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_19 : alphaPart 864 19 = 4652528422280689148420744 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_20 : alphaPart 864 20 = 6603965947585224037723663 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_21 : alphaPart 864 21 = 5011539360500690088085599 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_22 : alphaPart 864 22 = 4908635115390543259667931 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_23 : alphaPart 864 23 = 6318489024730680003324003 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_24 : alphaPart 864 24 = 5909395429868700494718026 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_25 : alphaPart 864 25 = 5668139418798155066039394 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_26 : alphaPart 864 26 = 5898671770509388593405301 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_27 : alphaPart 864 27 = 5452367130629689448602482 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_28 : alphaPart 864 28 = 5826084365523291096377560 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_29 : alphaPart 864 29 = 5379903043994951118743304 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_30 : alphaPart 864 30 = 6157245627117315364283086 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_31 : alphaPart 864 31 = 5934262661459686189523497 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_32 : alphaPart 864 32 = 4783297913448678319605928 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_33 : alphaPart 864 33 = 4160361198268099235718655 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_34 : alphaPart 864 34 = 6592364647188403107275061 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_35 : alphaPart 864 35 = 3675565935381096887042439 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_36 : alphaPart 864 36 = 4826753570091783697410975 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_37 : alphaPart 864 37 = 6220317231907188109219646 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_38 : alphaPart 864 38 = 6379691482040625186760785 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_39 : alphaPart 864 39 = 7346999154341521246162404 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_40 : alphaPart 864 40 = 6845697676856024123918914 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_41 : alphaPart 864 41 = 4705738455725199410677102 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_42 : alphaPart 864 42 = 7285417656486451636333791 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_43 : alphaPart 864 43 = 7000519239696640005539886 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_44 : alphaPart 864 44 = 4959722843541604880794990 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_45 : alphaPart 864 45 = 6310154229933110418425349 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_46 : alphaPart 864 46 = 6386031372358005884949184 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_47 : alphaPart 864 47 = 5020150520009056572462417 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_48 : alphaPart 864 48 = 6327886802151871598541160 := by
  rw [alpha_special_eq_864]
  decide +kernel
theorem alpha_part_864_49 : alphaPart 864 49 = 5131544467310364386805908 := by
  rw [alpha_special_eq_864]
  decide +kernel

def alphaValues864 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6139196610780201348041993 else (if b < 2 then 6903745120694711360729646 else 6460255084329635556933076)) else (if b < 4 then 3915425202290739699476834 else (if b < 5 then 4375163371103027001949202 else 6935218198398569352308472))) else (if b < 9 then (if b < 7 then 4519620346459177732286543 else (if b < 8 then 5774583457423830643421564 else 5928748418777253823637225)) else (if b < 10 then 5214625797155485680337940 else (if b < 11 then 6056696964534941647276886 else 5716545395245967215601653)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8007156471241480747804937 else (if b < 14 then 5373389775936915085169493 else 5138327731187997534193932)) else (if b < 16 then 4814952697408924796166047 else (if b < 17 then 6041381010264889246379482 else 7635616272817826046945805))) else (if b < 21 then (if b < 19 then 5975113544654610112862851 else (if b < 20 then 4652528422280689148420744 else 6603965947585224037723663)) else (if b < 23 then (if b < 22 then 5011539360500690088085599 else 4908635115390543259667931) else (if b < 24 then 6318489024730680003324003 else 5909395429868700494718026))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5668139418798155066039394 else (if b < 27 then 5898671770509388593405301 else 5452367130629689448602482)) else (if b < 29 then 5826084365523291096377560 else (if b < 30 then 5379903043994951118743304 else 6157245627117315364283086))) else (if b < 34 then (if b < 32 then 5934262661459686189523497 else (if b < 33 then 4783297913448678319605928 else 4160361198268099235718655)) else (if b < 35 then 6592364647188403107275061 else (if b < 36 then 3675565935381096887042439 else 4826753570091783697410975)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6220317231907188109219646 else (if b < 39 then 6379691482040625186760785 else 7346999154341521246162404)) else (if b < 41 then 6845697676856024123918914 else (if b < 42 then 4705738455725199410677102 else 7285417656486451636333791))) else (if b < 46 then (if b < 44 then 7000519239696640005539886 else (if b < 45 then 4959722843541604880794990 else 6310154229933110418425349)) else (if b < 48 then (if b < 47 then 6386031372358005884949184 else 5020150520009056572462417) else (if b < 49 then 6327886802151871598541160 else 5131544467310364386805908))))))

theorem alpha_row_864 : alphaRow 864 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 864 380000000000000000000000000 alphaValues864
  · intro b
    fin_cases b
    · exact alpha_part_864_0
    · exact alpha_part_864_1
    · exact alpha_part_864_2
    · exact alpha_part_864_3
    · exact alpha_part_864_4
    · exact alpha_part_864_5
    · exact alpha_part_864_6
    · exact alpha_part_864_7
    · exact alpha_part_864_8
    · exact alpha_part_864_9
    · exact alpha_part_864_10
    · exact alpha_part_864_11
    · exact alpha_part_864_12
    · exact alpha_part_864_13
    · exact alpha_part_864_14
    · exact alpha_part_864_15
    · exact alpha_part_864_16
    · exact alpha_part_864_17
    · exact alpha_part_864_18
    · exact alpha_part_864_19
    · exact alpha_part_864_20
    · exact alpha_part_864_21
    · exact alpha_part_864_22
    · exact alpha_part_864_23
    · exact alpha_part_864_24
    · exact alpha_part_864_25
    · exact alpha_part_864_26
    · exact alpha_part_864_27
    · exact alpha_part_864_28
    · exact alpha_part_864_29
    · exact alpha_part_864_30
    · exact alpha_part_864_31
    · exact alpha_part_864_32
    · exact alpha_part_864_33
    · exact alpha_part_864_34
    · exact alpha_part_864_35
    · exact alpha_part_864_36
    · exact alpha_part_864_37
    · exact alpha_part_864_38
    · exact alpha_part_864_39
    · exact alpha_part_864_40
    · exact alpha_part_864_41
    · exact alpha_part_864_42
    · exact alpha_part_864_43
    · exact alpha_part_864_44
    · exact alpha_part_864_45
    · exact alpha_part_864_46
    · exact alpha_part_864_47
    · exact alpha_part_864_48
    · exact alpha_part_864_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
