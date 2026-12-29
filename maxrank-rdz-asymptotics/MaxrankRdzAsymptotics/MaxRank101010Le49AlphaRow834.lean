module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized834 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198161845778221915752690 * (r8 col / rDen col % 65536) + 1230878771559919343471908 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r984 col / rDen col % 65536))) + (932642536989099790731372 * (r18 col / rDen col % 65536) + 1473473597054578787490676 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r994 col / rDen col % 65536))) + (1265375352954503778751699 * (r28 col / rDen col % 65536) + 1103050314157680600219784 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1004 col / rDen col % 65536))) + (1181906860183379065523920 * (r38 col / rDen col % 65536) + 1241368386251512615356328 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1014 col / rDen col % 65536))) + (1289420453276864621558140 * (r48 col / rDen col % 65536) + 1256098622400959867068387 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1024 col / rDen col % 65536))) + (1210078678255379123612890 * (r58 col / rDen col % 65536) + 1263779975880040784865142 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1034 col / rDen col % 65536))) + (1419187312603080109144505 * (r68 col / rDen col % 65536) + 1021833930845487493438401 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1044 col / rDen col % 65536))) + (1104365092968658814139624 * (r78 col / rDen col % 65536) + 1305795254293416499045168 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1054 col / rDen col % 65536))) + (1240835229763940697315706 * (r88 col / rDen col % 65536) + 1259138453157368103470441 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1064 col / rDen col % 65536))) + (1295199305581505290567316 * (r98 col / rDen col % 65536) + 1173264925307561616743580 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1074 col / rDen col % 65536))) + (1249075661778358421743336 * (r108 col / rDen col % 65536) + 1226194900665313196258896 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1084 col / rDen col % 65536))) + (1205238463741718825013224 * (r118 col / rDen col % 65536) + 1210222983247371394022780 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1094 col / rDen col % 65536))) + (1269739450971071261042968 * (r128 col / rDen col % 65536) + 1142141596635765474329416 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1104 col / rDen col % 65536))) + (1250277262752803013697408 * (r138 col / rDen col % 65536) + 1168609458439471288625248 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1114 col / rDen col % 65536))) + (1239593216023164760481326 * (r148 col / rDen col % 65536) + 1222284142104858545934001 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1124 col / rDen col % 65536))) + (1258231080764936533743772 * (r158 col / rDen col % 65536) + 1072286589294498693235316 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1134 col / rDen col % 65536))) + (1248753218497382685843256 * (r168 col / rDen col % 65536) + 1246870296581629430205016 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1144 col / rDen col % 65536))) + (1234940906243925299712922 * (r178 col / rDen col % 65536) + 1263899739889672925489110 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1154 col / rDen col % 65536))) + (1260400545237015966515611 * (r188 col / rDen col % 65536) + 1252729291442315819361706 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1164 col / rDen col % 65536))) + (1127676350981709308718709 * (r198 col / rDen col % 65536) + 1239301424833702913991364 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1174 col / rDen col % 65536))) + (1216721530263300701068579 * (r208 col / rDen col % 65536) + 1178632715113406857373209 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1184 col / rDen col % 65536))) + (1214486897733574187452696 * (r218 col / rDen col % 65536) + 1214088925386033074304451 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1194 col / rDen col % 65536))) + (1000506824719766110663844 * (r228 col / rDen col % 65536) + 1272634551598829672337880 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1204 col / rDen col % 65536))) + (1258510437957815929480617 * (r238 col / rDen col % 65536) + 1188790338899554844997622 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1214 col / rDen col % 65536))) + (1254367685790242360042864 * (r248 col / rDen col % 65536) + 1186002709110043000384492 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1224 col / rDen col % 65536))) + (1311173505568319096796046 * (r258 col / rDen col % 65536) + 1255086711678424593798901 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1234 col / rDen col % 65536))) + (1090085028097545971075182 * (r268 col / rDen col % 65536) + 1199134256927956847987806 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1244 col / rDen col % 65536))) + (1581304495626106716163336 * (r278 col / rDen col % 65536) + 692579247107169330051496 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1254 col / rDen col % 65536))) + (1253474583569636074863352 * (r288 col / rDen col % 65536) + 1384531387166733921672163 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1264 col / rDen col % 65536))) + (1196537139555917252796322 * (r298 col / rDen col % 65536) + 1231641348404709232871164 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1274 col / rDen col % 65536))) + (1105501970527931372289286 * (r308 col / rDen col % 65536) + 1195372858571607549123206 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1284 col / rDen col % 65536))) + (1208542654527821311168753 * (r318 col / rDen col % 65536) + 1257070947967783788983149 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1294 col / rDen col % 65536))) + (1342267582043491920243160 * (r328 col / rDen col % 65536) + 1118591675841798398789696 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1304 col / rDen col % 65536))) + (1206986341030086785761759 * (r338 col / rDen col % 65536) + 1243959081762917276546197 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1314 col / rDen col % 65536))) + (1206713876972608877185357 * (r348 col / rDen col % 65536) + 1220539153187964223052365 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1324 col / rDen col % 65536))) + (1034103321569334976793593 * (r358 col / rDen col % 65536) + 857252089964846331356410 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1334 col / rDen col % 65536))) + (1035631630059001297348126 * (r368 col / rDen col % 65536) + 1173743516710396045239601 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1344 col / rDen col % 65536))) + (1113752719171576257542656 * (r378 col / rDen col % 65536) + 1261765031179560807226240 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1354 col / rDen col % 65536))) + (1166148705289209336007549 * (r388 col / rDen col % 65536) + 1111749948414343901733070 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1364 col / rDen col % 65536))) + (1229385290649072214716028 * (r398 col / rDen col % 65536) + 1270441875261873211620388 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1374 col / rDen col % 65536))) + (1471691800465596994972686 * (r408 col / rDen col % 65536) + 1453722481758869612485876 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1384 col / rDen col % 65536))) + (1208303991741048090845391 * (r418 col / rDen col % 65536) + 1210162273446383840462429 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1394 col / rDen col % 65536))) + (1227199278124090084985426 * (r428 col / rDen col % 65536) + 1223483570146332367169326 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1404 col / rDen col % 65536))) + (1107835690725591307610984 * (r438 col / rDen col % 65536) + 1433764989597116575129376 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1414 col / rDen col % 65536))) + (1315216478282265943623157 * (r448 col / rDen col % 65536) + 1269427041549573108057715 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1424 col / rDen col % 65536))) + (1339783613025099728033230 * (r458 col / rDen col % 65536) + 1168794226990155658928454 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1434 col / rDen col % 65536))) + (1240713944914672077450790 * (r468 col / rDen col % 65536) + 1219984362066997924454584 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1444 col / rDen col % 65536))) + (1135714341832382902144625 * (r478 col / rDen col % 65536) + 1042380658732209825709935 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1454 col / rDen col % 65536))) + (1148460151519403829662084 * (r488 col / rDen col % 65536) + 1254141243389028304240424 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177366934842291624562459567 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_834 (col : Nat) : specialized834 col = jrNat 834 col := by
  rfl

def alphaSpecial834 (b : Nat) : Nat :=
  sumNat (fun j => (specialized834 (20*b+j) - if 834 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_834 (b : Nat) : alphaPart 834 b = alphaSpecial834 b := by
  unfold alphaPart alphaSpecial834
  simp only [specialized_correct_834]

theorem alpha_part_834_0 : alphaPart 834 0 = 6940712794959675156649154 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_1 : alphaPart 834 1 = 6562545354428310318290776 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_2 : alphaPart 834 2 = 6752814179211567208588891 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_3 : alphaPart 834 3 = 6202441399360136297550423 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_4 : alphaPart 834 4 = 7210320929391174613929950 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_5 : alphaPart 834 5 = 10020433393698072198237771 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_6 : alphaPart 834 6 = 6187183075998636788290603 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_7 : alphaPart 834 7 = 6832309881749434913430790 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_8 : alphaPart 834 8 = 9376551310537440109186550 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_9 : alphaPart 834 9 = 7289388397280820665083264 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_10 : alphaPart 834 10 = 6694640229807549687468539 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_11 : alphaPart 834 11 = 9059985958634297226137423 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_12 : alphaPart 834 12 = 7139813812015023726392070 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_13 : alphaPart 834 13 = 5382440145024748138857140 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_14 : alphaPart 834 14 = 5686054756612621107796100 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_15 : alphaPart 834 15 = 7628261085289439408003242 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_16 : alphaPart 834 16 = 6939389787004755895384426 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_17 : alphaPart 834 17 = 7413962096285949659365300 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_18 : alphaPart 834 18 = 6783165299735385139980775 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_19 : alphaPart 834 19 = 6518712489367154456771709 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_20 : alphaPart 834 20 = 7424522834211292064646744 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_21 : alphaPart 834 21 = 6034819688008308448895405 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_22 : alphaPart 834 22 = 8009846251211265250989931 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_23 : alphaPart 834 23 = 6895648280060424355231009 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_24 : alphaPart 834 24 = 6834396723526732425619842 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_25 : alphaPart 834 25 = 6297022157362417307837215 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_26 : alphaPart 834 26 = 7850851953643321350591477 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_27 : alphaPart 834 27 = 6632854351836892246967763 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_28 : alphaPart 834 28 = 4833244527017428538346189 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_29 : alphaPart 834 29 = 5306523818860988458546718 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_30 : alphaPart 834 30 = 8114951449709701897279959 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_31 : alphaPart 834 31 = 7640347609090139755128332 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_32 : alphaPart 834 32 = 6643001039987266131136682 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_33 : alphaPart 834 33 = 7433183764420265142034381 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_34 : alphaPart 834 34 = 7357029437125165965628249 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_35 : alphaPart 834 35 = 6608261752215524262458553 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_36 : alphaPart 834 36 = 5843738638526973833368784 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_37 : alphaPart 834 37 = 6986551501395839824477892 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_38 : alphaPart 834 38 = 8142216247444446514531586 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_39 : alphaPart 834 39 = 5015161670364870554783393 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_40 : alphaPart 834 40 = 6457898892590678239145539 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_41 : alphaPart 834 41 = 5003262417805602213114658 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_42 : alphaPart 834 42 = 7177111704326717780296892 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_43 : alphaPart 834 43 = 9119342398708993679879685 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_44 : alphaPart 834 44 = 5282716718036573829889072 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_45 : alphaPart 834 45 = 8967320244254225074250600 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_46 : alphaPart 834 46 = 4850133395047121694304761 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_47 : alphaPart 834 47 = 8881636209407289504381257 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_48 : alphaPart 834 48 = 6086093148671411821743501 := by
  rw [alpha_special_eq_834]
  decide +kernel
theorem alpha_part_834_49 : alphaPart 834 49 = 5822714833015299603502760 := by
  rw [alpha_special_eq_834]
  decide +kernel

def alphaValues834 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6940712794959675156649154 else (if b < 2 then 6562545354428310318290776 else 6752814179211567208588891)) else (if b < 4 then 6202441399360136297550423 else (if b < 5 then 7210320929391174613929950 else 10020433393698072198237771))) else (if b < 9 then (if b < 7 then 6187183075998636788290603 else (if b < 8 then 6832309881749434913430790 else 9376551310537440109186550)) else (if b < 10 then 7289388397280820665083264 else (if b < 11 then 6694640229807549687468539 else 9059985958634297226137423)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7139813812015023726392070 else (if b < 14 then 5382440145024748138857140 else 5686054756612621107796100)) else (if b < 16 then 7628261085289439408003242 else (if b < 17 then 6939389787004755895384426 else 7413962096285949659365300))) else (if b < 21 then (if b < 19 then 6783165299735385139980775 else (if b < 20 then 6518712489367154456771709 else 7424522834211292064646744)) else (if b < 23 then (if b < 22 then 6034819688008308448895405 else 8009846251211265250989931) else (if b < 24 then 6895648280060424355231009 else 6834396723526732425619842))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6297022157362417307837215 else (if b < 27 then 7850851953643321350591477 else 6632854351836892246967763)) else (if b < 29 then 4833244527017428538346189 else (if b < 30 then 5306523818860988458546718 else 8114951449709701897279959))) else (if b < 34 then (if b < 32 then 7640347609090139755128332 else (if b < 33 then 6643001039987266131136682 else 7433183764420265142034381)) else (if b < 35 then 7357029437125165965628249 else (if b < 36 then 6608261752215524262458553 else 5843738638526973833368784)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6986551501395839824477892 else (if b < 39 then 8142216247444446514531586 else 5015161670364870554783393)) else (if b < 41 then 6457898892590678239145539 else (if b < 42 then 5003262417805602213114658 else 7177111704326717780296892))) else (if b < 46 then (if b < 44 then 9119342398708993679879685 else (if b < 45 then 5282716718036573829889072 else 8967320244254225074250600)) else (if b < 48 then (if b < 47 then 4850133395047121694304761 else 8881636209407289504381257) else (if b < 49 then 6086093148671411821743501 else 5822714833015299603502760))))))

theorem alpha_row_834 : alphaRow 834 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 834 380000000000000000000000000 alphaValues834
  · intro b
    fin_cases b
    · exact alpha_part_834_0
    · exact alpha_part_834_1
    · exact alpha_part_834_2
    · exact alpha_part_834_3
    · exact alpha_part_834_4
    · exact alpha_part_834_5
    · exact alpha_part_834_6
    · exact alpha_part_834_7
    · exact alpha_part_834_8
    · exact alpha_part_834_9
    · exact alpha_part_834_10
    · exact alpha_part_834_11
    · exact alpha_part_834_12
    · exact alpha_part_834_13
    · exact alpha_part_834_14
    · exact alpha_part_834_15
    · exact alpha_part_834_16
    · exact alpha_part_834_17
    · exact alpha_part_834_18
    · exact alpha_part_834_19
    · exact alpha_part_834_20
    · exact alpha_part_834_21
    · exact alpha_part_834_22
    · exact alpha_part_834_23
    · exact alpha_part_834_24
    · exact alpha_part_834_25
    · exact alpha_part_834_26
    · exact alpha_part_834_27
    · exact alpha_part_834_28
    · exact alpha_part_834_29
    · exact alpha_part_834_30
    · exact alpha_part_834_31
    · exact alpha_part_834_32
    · exact alpha_part_834_33
    · exact alpha_part_834_34
    · exact alpha_part_834_35
    · exact alpha_part_834_36
    · exact alpha_part_834_37
    · exact alpha_part_834_38
    · exact alpha_part_834_39
    · exact alpha_part_834_40
    · exact alpha_part_834_41
    · exact alpha_part_834_42
    · exact alpha_part_834_43
    · exact alpha_part_834_44
    · exact alpha_part_834_45
    · exact alpha_part_834_46
    · exact alpha_part_834_47
    · exact alpha_part_834_48
    · exact alpha_part_834_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
