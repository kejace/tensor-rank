module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized898 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r8 col / rDen col % 65536) + 1228903362544240903296016 * (r499 col / rDen col % 65536) + 1170117145735757949407170 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r18 col / rDen col % 65536) + 1419396611140494324508426 * (r509 col / rDen col % 65536) + 1304285324877893596164676 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r28 col / rDen col % 65536) + 1495436534715555516193088 * (r519 col / rDen col % 65536) + 1132286504127560475069520 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r38 col / rDen col % 65536) + 1176082761827107643007932 * (r529 col / rDen col % 65536) + 1252321565592398872006048 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r48 col / rDen col % 65536) + 1130483702841253368622069 * (r539 col / rDen col % 65536) + 1184605554269438934354643 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r58 col / rDen col % 65536) + 1037462016752933198016168 * (r549 col / rDen col % 65536) + 1185151943712036919249514 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r68 col / rDen col % 65536) + 1249562849813512843947951 * (r559 col / rDen col % 65536) + 913800844627014694781001 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r78 col / rDen col % 65536) + 1274414907746261318512522 * (r569 col / rDen col % 65536) + 1351377253059087729836074 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r88 col / rDen col % 65536) + 1245521507335561057787581 * (r579 col / rDen col % 65536) + 1268847276160952857985641 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r98 col / rDen col % 65536) + 1112700314927243378327675 * (r589 col / rDen col % 65536) + 1264544424843155607407263 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r108 col / rDen col % 65536) + 1199880786680463231009096 * (r599 col / rDen col % 65536) + 1197670871670756645907248 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r118 col / rDen col % 65536) + 1223822501711979894121896 * (r609 col / rDen col % 65536) + 1205007273628202391017654 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r128 col / rDen col % 65536) + 1265728827814791155056286 * (r619 col / rDen col % 65536) + 1249367577296229507629846 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r138 col / rDen col % 65536) + 1138824362798375684894176 * (r629 col / rDen col % 65536) + 1349957135387048335296448 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r148 col / rDen col % 65536) + 1213888338299983794228379 * (r639 col / rDen col % 65536) + 1173705834131301423010447 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r158 col / rDen col % 65536) + 1416797275052404176138826 * (r649 col / rDen col % 65536) + 1096491956248558266827106 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r168 col / rDen col % 65536) + 1124461597358100769292585 * (r659 col / rDen col % 65536) + 1217331005155517115691832 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r178 col / rDen col % 65536) + 1193010457128892003591243 * (r669 col / rDen col % 65536) + 1181692633592978276121430 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r188 col / rDen col % 65536) + 1223077039114486603699258 * (r679 col / rDen col % 65536) + 1213541867540452881073912 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r198 col / rDen col % 65536) + 1201575516675353565704752 * (r689 col / rDen col % 65536) + 1150642539950850729910216 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r208 col / rDen col % 65536) + 1255830841568449501146473 * (r699 col / rDen col % 65536) + 1232230159381069321343437 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r218 col / rDen col % 65536) + 1208464016334243270263011 * (r709 col / rDen col % 65536) + 1210160844991759553367441 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r228 col / rDen col % 65536) + 1235273425966466844951244 * (r719 col / rDen col % 65536) + 1188518347938819925761304 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r238 col / rDen col % 65536) + 1211426974682952201787450 * (r729 col / rDen col % 65536) + 1259189462397854804300770 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r248 col / rDen col % 65536) + 1301578071154057217899102 * (r739 col / rDen col % 65536) + 1201981546162009570485724 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r258 col / rDen col % 65536) + 1252819896208232597724816 * (r749 col / rDen col % 65536) + 1120255151743767850549601 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r268 col / rDen col % 65536) + 1202222511523144837262386 * (r759 col / rDen col % 65536) + 1196597135246481580070846 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r278 col / rDen col % 65536) + 906608408792695394054952 * (r769 col / rDen col % 65536) + 1039916282914293487061800 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r288 col / rDen col % 65536) + 1132411305398571864192913 * (r779 col / rDen col % 65536) + 1136041185429775506794545 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r298 col / rDen col % 65536) + 1164677121483737941950042 * (r789 col / rDen col % 65536) + 1214054946702889962233882 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r308 col / rDen col % 65536) + 1212244941160210785641219 * (r799 col / rDen col % 65536) + 1226481610399011189981159 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r318 col / rDen col % 65536) + 1066100304320871913072873 * (r809 col / rDen col % 65536) + 1180903621484005418389945 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r328 col / rDen col % 65536) + 1209840284387567290939856 * (r819 col / rDen col % 65536) + 1180911759472287224481856 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r338 col / rDen col % 65536) + 1161520994854677548547094 * (r829 col / rDen col % 65536) + 1247562288086391368813371 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r348 col / rDen col % 65536) + 1196216257964394527215027 * (r839 col / rDen col % 65536) + 1246305232902421794735961 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r358 col / rDen col % 65536) + 763906650175623456695432 * (r849 col / rDen col % 65536) + 1614724493871185032059726 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r368 col / rDen col % 65536) + 1174546678037662662263449 * (r859 col / rDen col % 65536) + 1185433040033708515773408 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r378 col / rDen col % 65536) + 1208389996420826865898627 * (r869 col / rDen col % 65536) + 1231167486647394606831049 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r388 col / rDen col % 65536) + 1169557227423290274415438 * (r879 col / rDen col % 65536) + 1236171653396818660975072 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r398 col / rDen col % 65536) + 1239294620612447559993997 * (r889 col / rDen col % 65536) + 1249487338148251024869385 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r408 col / rDen col % 65536) + 1135998537509251144365376 * (r899 col / rDen col % 65536) + 1554723658603678470683056 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r418 col / rDen col % 65536) + 1191993095092623167700969 * (r909 col / rDen col % 65536) + 1213520123924772736943497 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r428 col / rDen col % 65536) + 1215571540054363511045926 * (r919 col / rDen col % 65536) + 1210046665793612129109031 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r438 col / rDen col % 65536) + 852678748499989357066376 * (r929 col / rDen col % 65536) + 1308290195988629710212976 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r448 col / rDen col % 65536) + 1082631900618156673879393 * (r939 col / rDen col % 65536) + 1258229791719074232054787 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r458 col / rDen col % 65536) + 1173992280414292197756439 * (r949 col / rDen col % 65536) + 1264685263956880268879499 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r468 col / rDen col % 65536) + 1262661735135405092640104 * (r959 col / rDen col % 65536) + 1218267882143492417017488 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r478 col / rDen col % 65536) + 1069027806843937132754178 * (r969 col / rDen col % 65536) + 936112848622223615165483 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r488 col / rDen col % 65536) + 1127567225675244910021212 * (r979 col / rDen col % 65536) + 1183318150668086357140128 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176554924925391660211231389 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_898 (col : Nat) : specialized898 col = jrNat 898 col := by
  rfl

def alphaSpecial898 (b : Nat) : Nat :=
  sumNat (fun j => (specialized898 (20*b+j) - if 898 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_898 (b : Nat) : alphaPart 898 b = alphaSpecial898 b := by
  unfold alphaPart alphaSpecial898
  simp only [specialized_correct_898]

theorem alpha_part_898_0 : alphaPart 898 0 = 7699412877193148730562386 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_1 : alphaPart 898 1 = 6770005542413682043973949 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_2 : alphaPart 898 2 = 6143246232657511420026664 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_3 : alphaPart 898 3 = 5962114830611013374005889 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_4 : alphaPart 898 4 = 6712077965876962985345630 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_5 : alphaPart 898 5 = 7487336847949615783633322 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_6 : alphaPart 898 6 = 5666291556791774031082756 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_7 : alphaPart 898 7 = 5232281759168721025706141 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_8 : alphaPart 898 8 = 6213066744796279825639912 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_9 : alphaPart 898 9 = 6573666423067109549542644 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_10 : alphaPart 898 10 = 5792500729354549566651637 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_11 : alphaPart 898 11 = 5554398327436704409044855 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_12 : alphaPart 898 12 = 4719099050895507907800003 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_13 : alphaPart 898 13 = 6202191312766190169447354 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_14 : alphaPart 898 14 = 5935551736746207182400131 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_15 : alphaPart 898 15 = 5671770743732114727105702 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_16 : alphaPart 898 16 = 6752567489383425249672271 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_17 : alphaPart 898 17 = 7229353175111895782201702 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_18 : alphaPart 898 18 = 6511802167369117862635667 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_19 : alphaPart 898 19 = 5828529687029797006048897 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_20 : alphaPart 898 20 = 3835089797505571697204637 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_21 : alphaPart 898 21 = 6546872460402071631356555 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_22 : alphaPart 898 22 = 5844547333563719472855527 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_23 : alphaPart 898 23 = 5185517137570600017600201 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_24 : alphaPart 898 24 = 8471673408949592798920483 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_25 : alphaPart 898 25 = 6469988912746731244841889 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_26 : alphaPart 898 26 = 5625101558563524473949160 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_27 : alphaPart 898 27 = 5658928216071679607686781 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_28 : alphaPart 898 28 = 5145750916884590791072530 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_29 : alphaPart 898 29 = 6663805301133497468532816 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_30 : alphaPart 898 30 = 7002447845891140668922575 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_31 : alphaPart 898 31 = 5273156634906847314716199 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_32 : alphaPart 898 32 = 4400551496350278790384968 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_33 : alphaPart 898 33 = 6953676381159161679553290 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_34 : alphaPart 898 34 = 4840383202688040893996587 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_35 : alphaPart 898 35 = 6785282528137463969154171 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_36 : alphaPart 898 36 = 5353673795694085662220531 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_37 : alphaPart 898 37 = 5279607039505710503285060 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_38 : alphaPart 898 38 = 5270918489580651655109439 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_39 : alphaPart 898 39 = 6171141505424423891913906 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_40 : alphaPart 898 40 = 6099953336981798782574737 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_41 : alphaPart 898 41 = 5130093081777555666412836 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_42 : alphaPart 898 42 = 4901715622753516659154720 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_43 : alphaPart 898 43 = 7500288760331547663074663 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_44 : alphaPart 898 44 = 7257383163759476103416797 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_45 : alphaPart 898 45 = 5087249747776889417860141 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_46 : alphaPart 898 46 = 7758599644667139384852413 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_47 : alphaPart 898 47 = 6184186616369679250070201 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_48 : alphaPart 898 48 = 6661292241456530771398518 := by
  rw [alpha_special_eq_898]
  decide +kernel
theorem alpha_part_898_49 : alphaPart 898 49 = 7992425876938637034891535 := by
  rw [alpha_special_eq_898]
  decide +kernel

def alphaValues898 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7699412877193148730562386 else (if b < 2 then 6770005542413682043973949 else 6143246232657511420026664)) else (if b < 4 then 5962114830611013374005889 else (if b < 5 then 6712077965876962985345630 else 7487336847949615783633322))) else (if b < 9 then (if b < 7 then 5666291556791774031082756 else (if b < 8 then 5232281759168721025706141 else 6213066744796279825639912)) else (if b < 10 then 6573666423067109549542644 else (if b < 11 then 5792500729354549566651637 else 5554398327436704409044855)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4719099050895507907800003 else (if b < 14 then 6202191312766190169447354 else 5935551736746207182400131)) else (if b < 16 then 5671770743732114727105702 else (if b < 17 then 6752567489383425249672271 else 7229353175111895782201702))) else (if b < 21 then (if b < 19 then 6511802167369117862635667 else (if b < 20 then 5828529687029797006048897 else 3835089797505571697204637)) else (if b < 23 then (if b < 22 then 6546872460402071631356555 else 5844547333563719472855527) else (if b < 24 then 5185517137570600017600201 else 8471673408949592798920483))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6469988912746731244841889 else (if b < 27 then 5625101558563524473949160 else 5658928216071679607686781)) else (if b < 29 then 5145750916884590791072530 else (if b < 30 then 6663805301133497468532816 else 7002447845891140668922575))) else (if b < 34 then (if b < 32 then 5273156634906847314716199 else (if b < 33 then 4400551496350278790384968 else 6953676381159161679553290)) else (if b < 35 then 4840383202688040893996587 else (if b < 36 then 6785282528137463969154171 else 5353673795694085662220531)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5279607039505710503285060 else (if b < 39 then 5270918489580651655109439 else 6171141505424423891913906)) else (if b < 41 then 6099953336981798782574737 else (if b < 42 then 5130093081777555666412836 else 4901715622753516659154720))) else (if b < 46 then (if b < 44 then 7500288760331547663074663 else (if b < 45 then 7257383163759476103416797 else 5087249747776889417860141)) else (if b < 48 then (if b < 47 then 7758599644667139384852413 else 6184186616369679250070201) else (if b < 49 then 6661292241456530771398518 else 7992425876938637034891535))))))

theorem alpha_row_898 : alphaRow 898 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 898 380000000000000000000000000 alphaValues898
  · intro b
    fin_cases b
    · exact alpha_part_898_0
    · exact alpha_part_898_1
    · exact alpha_part_898_2
    · exact alpha_part_898_3
    · exact alpha_part_898_4
    · exact alpha_part_898_5
    · exact alpha_part_898_6
    · exact alpha_part_898_7
    · exact alpha_part_898_8
    · exact alpha_part_898_9
    · exact alpha_part_898_10
    · exact alpha_part_898_11
    · exact alpha_part_898_12
    · exact alpha_part_898_13
    · exact alpha_part_898_14
    · exact alpha_part_898_15
    · exact alpha_part_898_16
    · exact alpha_part_898_17
    · exact alpha_part_898_18
    · exact alpha_part_898_19
    · exact alpha_part_898_20
    · exact alpha_part_898_21
    · exact alpha_part_898_22
    · exact alpha_part_898_23
    · exact alpha_part_898_24
    · exact alpha_part_898_25
    · exact alpha_part_898_26
    · exact alpha_part_898_27
    · exact alpha_part_898_28
    · exact alpha_part_898_29
    · exact alpha_part_898_30
    · exact alpha_part_898_31
    · exact alpha_part_898_32
    · exact alpha_part_898_33
    · exact alpha_part_898_34
    · exact alpha_part_898_35
    · exact alpha_part_898_36
    · exact alpha_part_898_37
    · exact alpha_part_898_38
    · exact alpha_part_898_39
    · exact alpha_part_898_40
    · exact alpha_part_898_41
    · exact alpha_part_898_42
    · exact alpha_part_898_43
    · exact alpha_part_898_44
    · exact alpha_part_898_45
    · exact alpha_part_898_46
    · exact alpha_part_898_47
    · exact alpha_part_898_48
    · exact alpha_part_898_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
