module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized708 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r7 col / rDen col % 65536) + 1113441038593346002054096 * (r490 col / rDen col % 65536) + 1023610103049659647449346 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r17 col / rDen col % 65536) + 1279525803649766941974164 * (r500 col / rDen col % 65536) + 1260872745678516595616344 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r27 col / rDen col % 65536) + 1051382803087971910462688 * (r510 col / rDen col % 65536) + 1266907010307601663406068 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r37 col / rDen col % 65536) + 1181373246916899836189384 * (r520 col / rDen col % 65536) + 1239826551754224791631268 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r47 col / rDen col % 65536) + 1122112713175801380648693 * (r530 col / rDen col % 65536) + 1333204769612858057920555 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r57 col / rDen col % 65536) + 1071092929403127654037356 * (r540 col / rDen col % 65536) + 1272575651695400392063296 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r67 col / rDen col % 65536) + 1172036374752090484254193 * (r550 col / rDen col % 65536) + 1314964903271467215871273 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r77 col / rDen col % 65536) + 1231985427600038835449410 * (r560 col / rDen col % 65536) + 1185109118902504014040012 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r87 col / rDen col % 65536) + 1105237348671612499272112 * (r570 col / rDen col % 65536) + 1381180483659920811578560 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r97 col / rDen col % 65536) + 1203405074960464544704774 * (r580 col / rDen col % 65536) + 1209733993065429450468790 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r107 col / rDen col % 65536) + 1199278039929879891002746 * (r590 col / rDen col % 65536) + 1215265885341334910830111 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r117 col / rDen col % 65536) + 1217506995390711217104456 * (r600 col / rDen col % 65536) + 1202941059722498143683560 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r127 col / rDen col % 65536) + 1210131823246960880558370 * (r610 col / rDen col % 65536) + 1208233573219015464734862 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r137 col / rDen col % 65536) + 1297362512766931123686426 * (r620 col / rDen col % 65536) + 1007460378414670621100975 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r147 col / rDen col % 65536) + 1241042346353398855992771 * (r630 col / rDen col % 65536) + 1411056758608181843541076 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r157 col / rDen col % 65536) + 1251456732005195182397446 * (r640 col / rDen col % 65536) + 1248931760277679283437680 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r167 col / rDen col % 65536) + 1269871967338966707618389 * (r650 col / rDen col % 65536) + 1237200341080970794693979 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r177 col / rDen col % 65536) + 1206139878733064375303100 * (r660 col / rDen col % 65536) + 1215886898430079405148224 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r187 col / rDen col % 65536) + 1188045266877688023882409 * (r670 col / rDen col % 65536) + 1279684114430273912588368 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r197 col / rDen col % 65536) + 1181942141900850250483504 * (r680 col / rDen col % 65536) + 1232937838031900425317904 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r207 col / rDen col % 65536) + 1227643972649337135886359 * (r690 col / rDen col % 65536) + 1210310013995562035179822 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r217 col / rDen col % 65536) + 1210062136418825106661828 * (r700 col / rDen col % 65536) + 1117458579049964941116768 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r227 col / rDen col % 65536) + 1295393615110182492186096 * (r710 col / rDen col % 65536) + 1170623270349710474304536 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r237 col / rDen col % 65536) + 1219294844509606336569745 * (r720 col / rDen col % 65536) + 1125921094361991807177533 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r247 col / rDen col % 65536) + 1040470945632021191185279 * (r730 col / rDen col % 65536) + 1165343484874865485315361 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r257 col / rDen col % 65536) + 1252132433970387856405120 * (r740 col / rDen col % 65536) + 1246378692284531993401648 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r267 col / rDen col % 65536) + 1227641562541326267460663 * (r750 col / rDen col % 65536) + 1230146293912606720114202 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r277 col / rDen col % 65536) + 1169473578520348138596038 * (r760 col / rDen col % 65536) + 1215526185553056073389557 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r287 col / rDen col % 65536) + 1221071933281508650018777 * (r770 col / rDen col % 65536) + 1199868756936801422198698 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r297 col / rDen col % 65536) + 1290025277391618059607040 * (r780 col / rDen col % 65536) + 1211758652794792183324672 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r307 col / rDen col % 65536) + 1181191795106178384395736 * (r790 col / rDen col % 65536) + 1242774653948065930010056 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r317 col / rDen col % 65536) + 1037495215930064943855409 * (r800 col / rDen col % 65536) + 1273674882444316718048134 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r327 col / rDen col % 65536) + 1211060709405526561143629 * (r810 col / rDen col % 65536) + 1183959563941505969792324 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r337 col / rDen col % 65536) + 1142489309345682711794230 * (r820 col / rDen col % 65536) + 1245615124789468321195090 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r347 col / rDen col % 65536) + 1200523949643325030436880 * (r830 col / rDen col % 65536) + 1155281202966500581096960 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r357 col / rDen col % 65536) + 1128372126799840188992160 * (r840 col / rDen col % 65536) + 1249280669313775718889120 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r367 col / rDen col % 65536) + 1171816070594864844401821 * (r850 col / rDen col % 65536) + 1187218117162452001916616 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r377 col / rDen col % 65536) + 1209700306650646713001324 * (r860 col / rDen col % 65536) + 1154274340163921815303444 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r387 col / rDen col % 65536) + 1237672540494708293134072 * (r870 col / rDen col % 65536) + 1319957823793079892985048 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r397 col / rDen col % 65536) + 1197535823361313590117142 * (r880 col / rDen col % 65536) + 1267516810959427716254480 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r407 col / rDen col % 65536) + 1274097723029244188432896 * (r890 col / rDen col % 65536) + 1099670140671133028689216 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r417 col / rDen col % 65536) + 1158704468774517525045453 * (r900 col / rDen col % 65536) + 1376974533787005620145388 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r427 col / rDen col % 65536) + 1213515648446085239307826 * (r910 col / rDen col % 65536) + 1262337223173059032988215 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r437 col / rDen col % 65536) + 1386822620792784099481463 * (r920 col / rDen col % 65536) + 1292631124369435813493427 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r447 col / rDen col % 65536) + 1047479759066542022340337 * (r930 col / rDen col % 65536) + 1362194862177691373153338 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r457 col / rDen col % 65536) + 1205884311647065111676494 * (r940 col / rDen col % 65536) + 1211613719268245686749812 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r467 col / rDen col % 65536) + 1171675824379068187430162 * (r950 col / rDen col % 65536) + 1205084148677147231992622 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r477 col / rDen col % 65536) + 1265240309686979631304794 * (r960 col / rDen col % 65536) + 1319897740272506397166108 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r487 col / rDen col % 65536) + 1075751120720137736520760 * (r970 col / rDen col % 65536) + 1376616698923834392396016 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177734451140017043958596342 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_708 (col : Nat) : specialized708 col = jrNat 708 col := by
  rfl

def alphaSpecial708 (b : Nat) : Nat :=
  sumNat (fun j => (specialized708 (20*b+j) - if 708 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_708 (b : Nat) : alphaPart 708 b = alphaSpecial708 b := by
  unfold alphaPart alphaSpecial708
  simp only [specialized_correct_708]

theorem alpha_part_708_0 : alphaPart 708 0 = 4293046824625952245607628 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_1 : alphaPart 708 1 = 5842954950626195401269007 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_2 : alphaPart 708 2 = 4649850582584119628134627 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_3 : alphaPart 708 3 = 5135790434548438646957374 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_4 : alphaPart 708 4 = 3916108025713245919250804 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_5 : alphaPart 708 5 = 4478097322460694375006388 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_6 : alphaPart 708 6 = 4973627517104434925544306 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_7 : alphaPart 708 7 = 4330427880675316614129436 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_8 : alphaPart 708 8 = 4571736789160803531832084 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_9 : alphaPart 708 9 = 4025696788926666018198540 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_10 : alphaPart 708 10 = 5397181337919460953593212 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_11 : alphaPart 708 11 = 5209448600286130563724765 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_12 : alphaPart 708 12 = 4458462782517274186274991 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_13 : alphaPart 708 13 = 4502292734242562705977186 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_14 : alphaPart 708 14 = 7032903113207347520227995 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_15 : alphaPart 708 15 = 5353384375291217169382621 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_16 : alphaPart 708 16 = 4139909113701764744529451 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_17 : alphaPart 708 17 = 4905138845612017375842026 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_18 : alphaPart 708 18 = 6274243997940984278802150 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_19 : alphaPart 708 19 = 4487685886487307741328112 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_20 : alphaPart 708 20 = 4077489954816206909678102 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_21 : alphaPart 708 21 = 4690463697434370072195541 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_22 : alphaPart 708 22 = 4892540094540945902369702 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_23 : alphaPart 708 23 = 5286653035775922448520878 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_24 : alphaPart 708 24 = 5233782453243345127222651 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_25 : alphaPart 708 25 = 4804245945212713499272256 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_26 : alphaPart 708 26 = 6166080822677117684765897 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_27 : alphaPart 708 27 = 4080716312992593490594981 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_28 : alphaPart 708 28 = 4991843667965892948334373 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_29 : alphaPart 708 29 = 4607416611451747361118428 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_30 : alphaPart 708 30 = 5016686244111056526974177 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_31 : alphaPart 708 31 = 5634784308091199063891814 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_32 : alphaPart 708 32 = 4321930466706444620325040 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_33 : alphaPart 708 33 = 5058983383323808336228392 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_34 : alphaPart 708 34 = 4490238171720599055603946 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_35 : alphaPart 708 35 = 6054776118668363486852605 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_36 : alphaPart 708 36 = 5396694157143182959241254 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_37 : alphaPart 708 37 = 4997388817808491883830871 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_38 : alphaPart 708 38 = 5341644027847380693658656 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_39 : alphaPart 708 39 = 5289043978350644050364376 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_40 : alphaPart 708 40 = 5821514044078527030626672 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_41 : alphaPart 708 41 = 4279715122409724934156333 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_42 : alphaPart 708 42 = 5716989206681033030083699 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_43 : alphaPart 708 43 = 3935013141342631326246318 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_44 : alphaPart 708 44 = 4220526145817958939115935 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_45 : alphaPart 708 45 = 5136380260570421148525790 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_46 : alphaPart 708 46 = 5042347362737362478619622 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_47 : alphaPart 708 47 = 3533245184653872361039891 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_48 : alphaPart 708 48 = 4844988414468003677723028 := by
  rw [alpha_special_eq_708]
  decide +kernel
theorem alpha_part_708_49 : alphaPart 708 49 = 5287970790580321423465108 := by
  rw [alpha_special_eq_708]
  decide +kernel

def alphaValues708 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4293046824625952245607628 else (if b < 2 then 5842954950626195401269007 else 4649850582584119628134627)) else (if b < 4 then 5135790434548438646957374 else (if b < 5 then 3916108025713245919250804 else 4478097322460694375006388))) else (if b < 9 then (if b < 7 then 4973627517104434925544306 else (if b < 8 then 4330427880675316614129436 else 4571736789160803531832084)) else (if b < 10 then 4025696788926666018198540 else (if b < 11 then 5397181337919460953593212 else 5209448600286130563724765)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4458462782517274186274991 else (if b < 14 then 4502292734242562705977186 else 7032903113207347520227995)) else (if b < 16 then 5353384375291217169382621 else (if b < 17 then 4139909113701764744529451 else 4905138845612017375842026))) else (if b < 21 then (if b < 19 then 6274243997940984278802150 else (if b < 20 then 4487685886487307741328112 else 4077489954816206909678102)) else (if b < 23 then (if b < 22 then 4690463697434370072195541 else 4892540094540945902369702) else (if b < 24 then 5286653035775922448520878 else 5233782453243345127222651))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4804245945212713499272256 else (if b < 27 then 6166080822677117684765897 else 4080716312992593490594981)) else (if b < 29 then 4991843667965892948334373 else (if b < 30 then 4607416611451747361118428 else 5016686244111056526974177))) else (if b < 34 then (if b < 32 then 5634784308091199063891814 else (if b < 33 then 4321930466706444620325040 else 5058983383323808336228392)) else (if b < 35 then 4490238171720599055603946 else (if b < 36 then 6054776118668363486852605 else 5396694157143182959241254)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4997388817808491883830871 else (if b < 39 then 5341644027847380693658656 else 5289043978350644050364376)) else (if b < 41 then 5821514044078527030626672 else (if b < 42 then 4279715122409724934156333 else 5716989206681033030083699))) else (if b < 46 then (if b < 44 then 3935013141342631326246318 else (if b < 45 then 4220526145817958939115935 else 5136380260570421148525790)) else (if b < 48 then (if b < 47 then 5042347362737362478619622 else 3533245184653872361039891) else (if b < 49 then 4844988414468003677723028 else 5287970790580321423465108))))))

theorem alpha_row_708 : alphaRow 708 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 708 380000000000000000000000000 alphaValues708
  · intro b
    fin_cases b
    · exact alpha_part_708_0
    · exact alpha_part_708_1
    · exact alpha_part_708_2
    · exact alpha_part_708_3
    · exact alpha_part_708_4
    · exact alpha_part_708_5
    · exact alpha_part_708_6
    · exact alpha_part_708_7
    · exact alpha_part_708_8
    · exact alpha_part_708_9
    · exact alpha_part_708_10
    · exact alpha_part_708_11
    · exact alpha_part_708_12
    · exact alpha_part_708_13
    · exact alpha_part_708_14
    · exact alpha_part_708_15
    · exact alpha_part_708_16
    · exact alpha_part_708_17
    · exact alpha_part_708_18
    · exact alpha_part_708_19
    · exact alpha_part_708_20
    · exact alpha_part_708_21
    · exact alpha_part_708_22
    · exact alpha_part_708_23
    · exact alpha_part_708_24
    · exact alpha_part_708_25
    · exact alpha_part_708_26
    · exact alpha_part_708_27
    · exact alpha_part_708_28
    · exact alpha_part_708_29
    · exact alpha_part_708_30
    · exact alpha_part_708_31
    · exact alpha_part_708_32
    · exact alpha_part_708_33
    · exact alpha_part_708_34
    · exact alpha_part_708_35
    · exact alpha_part_708_36
    · exact alpha_part_708_37
    · exact alpha_part_708_38
    · exact alpha_part_708_39
    · exact alpha_part_708_40
    · exact alpha_part_708_41
    · exact alpha_part_708_42
    · exact alpha_part_708_43
    · exact alpha_part_708_44
    · exact alpha_part_708_45
    · exact alpha_part_708_46
    · exact alpha_part_708_47
    · exact alpha_part_708_48
    · exact alpha_part_708_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
