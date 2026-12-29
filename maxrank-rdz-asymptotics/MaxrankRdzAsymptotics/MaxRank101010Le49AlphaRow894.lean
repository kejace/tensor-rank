module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized894 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1051491981992069303268034 * (r8 col / rDen col % 65536) + 1230878771559919343471908 * (r499 col / rDen col % 65536) + 1170117145735757949407170 * (r984 col / rDen col % 65536))) + (1345747026471934186283984 * (r18 col / rDen col % 65536) + 1473473597054578787490676 * (r509 col / rDen col % 65536) + 1304285324877893596164676 * (r994 col / rDen col % 65536))) + (1225035611230574459815258 * (r28 col / rDen col % 65536) + 1103050314157680600219784 * (r519 col / rDen col % 65536) + 1132286504127560475069520 * (r1004 col / rDen col % 65536))) + (1235154218166579578866240 * (r38 col / rDen col % 65536) + 1241368386251512615356328 * (r529 col / rDen col % 65536) + 1252321565592398872006048 * (r1014 col / rDen col % 65536))) + (1192436091585017130541433 * (r48 col / rDen col % 65536) + 1256098622400959867068387 * (r539 col / rDen col % 65536) + 1184605554269438934354643 * (r1024 col / rDen col % 65536))) + (1198603143983414860438063 * (r58 col / rDen col % 65536) + 1263779975880040784865142 * (r549 col / rDen col % 65536) + 1185151943712036919249514 * (r1034 col / rDen col % 65536))) + (1462583747454841057515449 * (r68 col / rDen col % 65536) + 1021833930845487493438401 * (r559 col / rDen col % 65536) + 913800844627014694781001 * (r1044 col / rDen col % 65536))) + (1438203636002633776683640 * (r78 col / rDen col % 65536) + 1305795254293416499045168 * (r569 col / rDen col % 65536) + 1351377253059087729836074 * (r1054 col / rDen col % 65536))) + (1396043122775023744813297 * (r88 col / rDen col % 65536) + 1259138453157368103470441 * (r579 col / rDen col % 65536) + 1268847276160952857985641 * (r1064 col / rDen col % 65536))) + (1160339175433373707734724 * (r98 col / rDen col % 65536) + 1173264925307561616743580 * (r589 col / rDen col % 65536) + 1264544424843155607407263 * (r1074 col / rDen col % 65536))) + (987877379021325735256816 * (r108 col / rDen col % 65536) + 1226194900665313196258896 * (r599 col / rDen col % 65536) + 1197670871670756645907248 * (r1084 col / rDen col % 65536))) + (1208177293201076657803418 * (r118 col / rDen col % 65536) + 1210222983247371394022780 * (r609 col / rDen col % 65536) + 1205007273628202391017654 * (r1094 col / rDen col % 65536))) + (1174266719811525664327084 * (r128 col / rDen col % 65536) + 1142141596635765474329416 * (r619 col / rDen col % 65536) + 1249367577296229507629846 * (r1104 col / rDen col % 65536))) + (1121559425446630338262440 * (r138 col / rDen col % 65536) + 1168609458439471288625248 * (r629 col / rDen col % 65536) + 1349957135387048335296448 * (r1114 col / rDen col % 65536))) + (1182365241535429073014351 * (r148 col / rDen col % 65536) + 1222284142104858545934001 * (r639 col / rDen col % 65536) + 1173705834131301423010447 * (r1124 col / rDen col % 65536))) + (1333104114768011884656234 * (r158 col / rDen col % 65536) + 1072286589294498693235316 * (r649 col / rDen col % 65536) + 1096491956248558266827106 * (r1134 col / rDen col % 65536))) + (1214333735054911363491136 * (r168 col / rDen col % 65536) + 1246870296581629430205016 * (r659 col / rDen col % 65536) + 1217331005155517115691832 * (r1144 col / rDen col % 65536))) + (1185904406874319860218052 * (r178 col / rDen col % 65536) + 1263899739889672925489110 * (r669 col / rDen col % 65536) + 1181692633592978276121430 * (r1154 col / rDen col % 65536))) + (1212860770146001370373996 * (r188 col / rDen col % 65536) + 1252729291442315819361706 * (r679 col / rDen col % 65536) + 1213541867540452881073912 * (r1164 col / rDen col % 65536))) + (1059606943440423307184146 * (r198 col / rDen col % 65536) + 1239301424833702913991364 * (r689 col / rDen col % 65536) + 1150642539950850729910216 * (r1174 col / rDen col % 65536))) + (1128799840634469452279893 * (r208 col / rDen col % 65536) + 1178632715113406857373209 * (r699 col / rDen col % 65536) + 1232230159381069321343437 * (r1184 col / rDen col % 65536))) + (1210462502623552890532411 * (r218 col / rDen col % 65536) + 1214088925386033074304451 * (r709 col / rDen col % 65536) + 1210160844991759553367441 * (r1194 col / rDen col % 65536))) + (1141487581987930017311888 * (r228 col / rDen col % 65536) + 1272634551598829672337880 * (r719 col / rDen col % 65536) + 1188518347938819925761304 * (r1204 col / rDen col % 65536))) + (1181543675322157725699595 * (r238 col / rDen col % 65536) + 1188790338899554844997622 * (r729 col / rDen col % 65536) + 1259189462397854804300770 * (r1214 col / rDen col % 65536))) + (1213307543833404386240724 * (r248 col / rDen col % 65536) + 1186002709110043000384492 * (r739 col / rDen col % 65536) + 1201981546162009570485724 * (r1224 col / rDen col % 65536))) + (995582463006562532153101 * (r258 col / rDen col % 65536) + 1255086711678424593798901 * (r749 col / rDen col % 65536) + 1120255151743767850549601 * (r1234 col / rDen col % 65536))) + (1384474299508424544057217 * (r268 col / rDen col % 65536) + 1199134256927956847987806 * (r759 col / rDen col % 65536) + 1196597135246481580070846 * (r1244 col / rDen col % 65536))) + (1341265318489855649492356 * (r278 col / rDen col % 65536) + 692579247107169330051496 * (r769 col / rDen col % 65536) + 1039916282914293487061800 * (r1254 col / rDen col % 65536))) + (1037177715744793444341019 * (r288 col / rDen col % 65536) + 1384531387166733921672163 * (r779 col / rDen col % 65536) + 1136041185429775506794545 * (r1264 col / rDen col % 65536))) + (1224217827981576646175638 * (r298 col / rDen col % 65536) + 1231641348404709232871164 * (r789 col / rDen col % 65536) + 1214054946702889962233882 * (r1274 col / rDen col % 65536))) + (1072030123788045006922266 * (r308 col / rDen col % 65536) + 1195372858571607549123206 * (r799 col / rDen col % 65536) + 1226481610399011189981159 * (r1284 col / rDen col % 65536))) + (1193060437055414919745789 * (r318 col / rDen col % 65536) + 1257070947967783788983149 * (r809 col / rDen col % 65536) + 1180903621484005418389945 * (r1294 col / rDen col % 65536))) + (1276709277321793580578960 * (r328 col / rDen col % 65536) + 1118591675841798398789696 * (r819 col / rDen col % 65536) + 1180911759472287224481856 * (r1304 col / rDen col % 65536))) + (1250056249120547966776471 * (r338 col / rDen col % 65536) + 1243959081762917276546197 * (r829 col / rDen col % 65536) + 1247562288086391368813371 * (r1314 col / rDen col % 65536))) + (1214056557826686500809141 * (r348 col / rDen col % 65536) + 1220539153187964223052365 * (r839 col / rDen col % 65536) + 1246305232902421794735961 * (r1324 col / rDen col % 65536))) + (991032043986921228923851 * (r358 col / rDen col % 65536) + 857252089964846331356410 * (r849 col / rDen col % 65536) + 1614724493871185032059726 * (r1334 col / rDen col % 65536))) + (1277234182683357824164576 * (r368 col / rDen col % 65536) + 1173743516710396045239601 * (r859 col / rDen col % 65536) + 1185433040033708515773408 * (r1344 col / rDen col % 65536))) + (1233608885439274916610944 * (r378 col / rDen col % 65536) + 1261765031179560807226240 * (r869 col / rDen col % 65536) + 1231167486647394606831049 * (r1354 col / rDen col % 65536))) + (1180199069593453113130000 * (r388 col / rDen col % 65536) + 1111749948414343901733070 * (r879 col / rDen col % 65536) + 1236171653396818660975072 * (r1364 col / rDen col % 65536))) + (1246936422187183085085604 * (r398 col / rDen col % 65536) + 1270441875261873211620388 * (r889 col / rDen col % 65536) + 1249487338148251024869385 * (r1374 col / rDen col % 65536))) + (1459729071371954592063036 * (r408 col / rDen col % 65536) + 1453722481758869612485876 * (r899 col / rDen col % 65536) + 1554723658603678470683056 * (r1384 col / rDen col % 65536))) + (1209034670070632286155053 * (r418 col / rDen col % 65536) + 1210162273446383840462429 * (r909 col / rDen col % 65536) + 1213520123924772736943497 * (r1394 col / rDen col % 65536))) + (1209793247134509511072306 * (r428 col / rDen col % 65536) + 1223483570146332367169326 * (r919 col / rDen col % 65536) + 1210046665793612129109031 * (r1404 col / rDen col % 65536))) + (1266355971652956622032760 * (r438 col / rDen col % 65536) + 1433764989597116575129376 * (r929 col / rDen col % 65536) + 1308290195988629710212976 * (r1414 col / rDen col % 65536))) + (1237043343707282117736025 * (r448 col / rDen col % 65536) + 1269427041549573108057715 * (r939 col / rDen col % 65536) + 1258229791719074232054787 * (r1424 col / rDen col % 65536))) + (1059927816499666459482050 * (r458 col / rDen col % 65536) + 1168794226990155658928454 * (r949 col / rDen col % 65536) + 1264685263956880268879499 * (r1434 col / rDen col % 65536))) + (1214526760823012231175982 * (r468 col / rDen col % 65536) + 1219984362066997924454584 * (r959 col / rDen col % 65536) + 1218267882143492417017488 * (r1444 col / rDen col % 65536))) + (1442751396183340149293829 * (r478 col / rDen col % 65536) + 1042380658732209825709935 * (r969 col / rDen col % 65536) + 936112848622223615165483 * (r1454 col / rDen col % 65536))) + (1170798911552357633328192 * (r488 col / rDen col % 65536) + 1254141243389028304240424 * (r979 col / rDen col % 65536) + 1183318150668086357140128 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178219623563879819157462681 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_894 (col : Nat) : specialized894 col = jrNat 894 col := by
  rfl

def alphaSpecial894 (b : Nat) : Nat :=
  sumNat (fun j => (specialized894 (20*b+j) - if 894 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_894 (b : Nat) : alphaPart 894 b = alphaSpecial894 b := by
  unfold alphaPart alphaSpecial894
  simp only [specialized_correct_894]

theorem alpha_part_894_0 : alphaPart 894 0 = 5808194561511600647305751 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_1 : alphaPart 894 1 = 7904476372327291084763415 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_2 : alphaPart 894 2 = 5292985079050631617815521 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_3 : alphaPart 894 3 = 6263138756930605916745543 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_4 : alphaPart 894 4 = 7441317199097493455666882 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_5 : alphaPart 894 5 = 7160056470194811806276546 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_6 : alphaPart 894 6 = 6931448932749563737464157 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_7 : alphaPart 894 7 = 7150310161222406655553672 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_8 : alphaPart 894 8 = 5297413297559201048198801 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_9 : alphaPart 894 9 = 6227344040660611545317652 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_10 : alphaPart 894 10 = 6948593369790178285480310 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_11 : alphaPart 894 11 = 8435628060301413186575733 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_12 : alphaPart 894 12 = 6568632112400215869822446 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_13 : alphaPart 894 13 = 5992146294140188462954601 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_14 : alphaPart 894 14 = 6806416775377097095187927 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_15 : alphaPart 894 15 = 6678271539898935659793297 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_16 : alphaPart 894 16 = 7388827971796664262857219 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_17 : alphaPart 894 17 = 9933760712829374926713218 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_18 : alphaPart 894 18 = 8627936861520777919581028 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_19 : alphaPart 894 19 = 7182185520086344781622221 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_20 : alphaPart 894 20 = 6840374242806063198404134 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_21 : alphaPart 894 21 = 6811592143527897733644457 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_22 : alphaPart 894 22 = 7633155421463031021592195 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_23 : alphaPart 894 23 = 6387169885786680325327776 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_24 : alphaPart 894 24 = 5932696515943342997395099 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_25 : alphaPart 894 25 = 7047240654085478716431285 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_26 : alphaPart 894 26 = 6197423655074770330069782 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_27 : alphaPart 894 27 = 6130617578732997591870034 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_28 : alphaPart 894 28 = 5861128770199857189566096 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_29 : alphaPart 894 29 = 7406570443829368042678129 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_30 : alphaPart 894 30 = 6021645056568055041148334 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_31 : alphaPart 894 31 = 6330090173895888700979927 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_32 : alphaPart 894 32 = 6280871948087333197171127 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_33 : alphaPart 894 33 = 6813379046601447427890507 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_34 : alphaPart 894 34 = 6332243970725573434743860 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_35 : alphaPart 894 35 = 6218589445239983073623194 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_36 : alphaPart 894 36 = 7101003186328206488366679 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_37 : alphaPart 894 37 = 5448101751417258719698812 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_38 : alphaPart 894 38 = 7615169290041775017734644 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_39 : alphaPart 894 39 = 6912503581734853996508486 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_40 : alphaPart 894 40 = 5279881635433565038710101 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_41 : alphaPart 894 41 = 7157035009155869273950168 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_42 : alphaPart 894 42 = 6349658566701288176513984 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_43 : alphaPart 894 43 = 5201914167971526130334712 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_44 : alphaPart 894 44 = 6628916635184867740817449 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_45 : alphaPart 894 45 = 5935678582597776236818575 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_46 : alphaPart 894 46 = 7194931436537844869834031 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_47 : alphaPart 894 47 = 5607756813016887367720567 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_48 : alphaPart 894 48 = 5254571172234906622444648 := by
  rw [alpha_special_eq_894]
  decide +kernel
theorem alpha_part_894_49 : alphaPart 894 49 = 5687045477033169254438714 := by
  rw [alpha_special_eq_894]
  decide +kernel

def alphaValues894 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5808194561511600647305751 else (if b < 2 then 7904476372327291084763415 else 5292985079050631617815521)) else (if b < 4 then 6263138756930605916745543 else (if b < 5 then 7441317199097493455666882 else 7160056470194811806276546))) else (if b < 9 then (if b < 7 then 6931448932749563737464157 else (if b < 8 then 7150310161222406655553672 else 5297413297559201048198801)) else (if b < 10 then 6227344040660611545317652 else (if b < 11 then 6948593369790178285480310 else 8435628060301413186575733)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6568632112400215869822446 else (if b < 14 then 5992146294140188462954601 else 6806416775377097095187927)) else (if b < 16 then 6678271539898935659793297 else (if b < 17 then 7388827971796664262857219 else 9933760712829374926713218))) else (if b < 21 then (if b < 19 then 8627936861520777919581028 else (if b < 20 then 7182185520086344781622221 else 6840374242806063198404134)) else (if b < 23 then (if b < 22 then 6811592143527897733644457 else 7633155421463031021592195) else (if b < 24 then 6387169885786680325327776 else 5932696515943342997395099))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7047240654085478716431285 else (if b < 27 then 6197423655074770330069782 else 6130617578732997591870034)) else (if b < 29 then 5861128770199857189566096 else (if b < 30 then 7406570443829368042678129 else 6021645056568055041148334))) else (if b < 34 then (if b < 32 then 6330090173895888700979927 else (if b < 33 then 6280871948087333197171127 else 6813379046601447427890507)) else (if b < 35 then 6332243970725573434743860 else (if b < 36 then 6218589445239983073623194 else 7101003186328206488366679)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5448101751417258719698812 else (if b < 39 then 7615169290041775017734644 else 6912503581734853996508486)) else (if b < 41 then 5279881635433565038710101 else (if b < 42 then 7157035009155869273950168 else 6349658566701288176513984))) else (if b < 46 then (if b < 44 then 5201914167971526130334712 else (if b < 45 then 6628916635184867740817449 else 5935678582597776236818575)) else (if b < 48 then (if b < 47 then 7194931436537844869834031 else 5607756813016887367720567) else (if b < 49 then 5254571172234906622444648 else 5687045477033169254438714))))))

theorem alpha_row_894 : alphaRow 894 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 894 380000000000000000000000000 alphaValues894
  · intro b
    fin_cases b
    · exact alpha_part_894_0
    · exact alpha_part_894_1
    · exact alpha_part_894_2
    · exact alpha_part_894_3
    · exact alpha_part_894_4
    · exact alpha_part_894_5
    · exact alpha_part_894_6
    · exact alpha_part_894_7
    · exact alpha_part_894_8
    · exact alpha_part_894_9
    · exact alpha_part_894_10
    · exact alpha_part_894_11
    · exact alpha_part_894_12
    · exact alpha_part_894_13
    · exact alpha_part_894_14
    · exact alpha_part_894_15
    · exact alpha_part_894_16
    · exact alpha_part_894_17
    · exact alpha_part_894_18
    · exact alpha_part_894_19
    · exact alpha_part_894_20
    · exact alpha_part_894_21
    · exact alpha_part_894_22
    · exact alpha_part_894_23
    · exact alpha_part_894_24
    · exact alpha_part_894_25
    · exact alpha_part_894_26
    · exact alpha_part_894_27
    · exact alpha_part_894_28
    · exact alpha_part_894_29
    · exact alpha_part_894_30
    · exact alpha_part_894_31
    · exact alpha_part_894_32
    · exact alpha_part_894_33
    · exact alpha_part_894_34
    · exact alpha_part_894_35
    · exact alpha_part_894_36
    · exact alpha_part_894_37
    · exact alpha_part_894_38
    · exact alpha_part_894_39
    · exact alpha_part_894_40
    · exact alpha_part_894_41
    · exact alpha_part_894_42
    · exact alpha_part_894_43
    · exact alpha_part_894_44
    · exact alpha_part_894_45
    · exact alpha_part_894_46
    · exact alpha_part_894_47
    · exact alpha_part_894_48
    · exact alpha_part_894_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
