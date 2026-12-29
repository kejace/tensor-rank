module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized896 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219541943658508402439076 * (r8 col / rDen col % 65536) + 1207445481813684125552776 * (r499 col / rDen col % 65536) + 1170117145735757949407170 * (r986 col / rDen col % 65536))) + (1226754785923336896379060 * (r18 col / rDen col % 65536) + 1243398643816066526340301 * (r509 col / rDen col % 65536) + 1304285324877893596164676 * (r996 col / rDen col % 65536))) + (1246351508729127067933810 * (r28 col / rDen col % 65536) + 962959649068383136340072 * (r519 col / rDen col % 65536) + 1132286504127560475069520 * (r1006 col / rDen col % 65536))) + (1219503957735713791194400 * (r38 col / rDen col % 65536) + 1222010185028998892810708 * (r529 col / rDen col % 65536) + 1252321565592398872006048 * (r1016 col / rDen col % 65536))) + (1193302331005156238340806 * (r48 col / rDen col % 65536) + 1253620537786187177269666 * (r539 col / rDen col % 65536) + 1184605554269438934354643 * (r1026 col / rDen col % 65536))) + (1194676077268963145810177 * (r58 col / rDen col % 65536) + 1284648202192203838233194 * (r549 col / rDen col % 65536) + 1185151943712036919249514 * (r1036 col / rDen col % 65536))) + (1193563844043174598143072 * (r68 col / rDen col % 65536) + 1220256437385422246209376 * (r559 col / rDen col % 65536) + 913800844627014694781001 * (r1046 col / rDen col % 65536))) + (1013267351628127968384802 * (r78 col / rDen col % 65536) + 1126260494715095706625204 * (r569 col / rDen col % 65536) + 1351377253059087729836074 * (r1056 col / rDen col % 65536))) + (1160579400426215289593275 * (r88 col / rDen col % 65536) + 1195952134184102424714211 * (r579 col / rDen col % 65536) + 1268847276160952857985641 * (r1066 col / rDen col % 65536))) + (1071653131793222455021423 * (r98 col / rDen col % 65536) + 1108172476918554697808057 * (r589 col / rDen col % 65536) + 1264544424843155607407263 * (r1076 col / rDen col % 65536))) + (1405282428611563379667060 * (r108 col / rDen col % 65536) + 1193585751227337172989308 * (r599 col / rDen col % 65536) + 1197670871670756645907248 * (r1086 col / rDen col % 65536))) + (1234780090688098517042918 * (r118 col / rDen col % 65536) + 1164121495304421534971780 * (r609 col / rDen col % 65536) + 1205007273628202391017654 * (r1096 col / rDen col % 65536))) + (1190747621524996321272203 * (r128 col / rDen col % 65536) + 1173898457638445164035986 * (r619 col / rDen col % 65536) + 1249367577296229507629846 * (r1106 col / rDen col % 65536))) + (1227757798316198258432008 * (r138 col / rDen col % 65536) + 1217616081610739328025312 * (r629 col / rDen col % 65536) + 1349957135387048335296448 * (r1116 col / rDen col % 65536))) + (1096177541391576282783127 * (r148 col / rDen col % 65536) + 1265631206682281598211945 * (r639 col / rDen col % 65536) + 1173705834131301423010447 * (r1126 col / rDen col % 65536))) + (1327651831413917342510334 * (r158 col / rDen col % 65536) + 1078285993619308699588316 * (r649 col / rDen col % 65536) + 1096491956248558266827106 * (r1136 col / rDen col % 65536))) + (1221023813654168297712592 * (r168 col / rDen col % 65536) + 1293811033011428325841990 * (r659 col / rDen col % 65536) + 1217331005155517115691832 * (r1146 col / rDen col % 65536))) + (1159350914827111777614482 * (r178 col / rDen col % 65536) + 1327308079390544594730355 * (r669 col / rDen col % 65536) + 1181692633592978276121430 * (r1156 col / rDen col % 65536))) + (1204883687651222564666612 * (r188 col / rDen col % 65536) + 1163929214912427492876070 * (r679 col / rDen col % 65536) + 1213541867540452881073912 * (r1166 col / rDen col % 65536))) + (1299575968311364132394446 * (r198 col / rDen col % 65536) + 1190485062488585279135484 * (r689 col / rDen col % 65536) + 1150642539950850729910216 * (r1176 col / rDen col % 65536))) + (1329978257311920396577105 * (r208 col / rDen col % 65536) + 1254691926836854304892997 * (r699 col / rDen col % 65536) + 1232230159381069321343437 * (r1186 col / rDen col % 65536))) + (1208891017606639846206239 * (r218 col / rDen col % 65536) + 1208808888245399031409671 * (r709 col / rDen col % 65536) + 1210160844991759553367441 * (r1196 col / rDen col % 65536))) + (1133464993030684190366284 * (r228 col / rDen col % 65536) + 1280213471032130968618162 * (r719 col / rDen col % 65536) + 1188518347938819925761304 * (r1206 col / rDen col % 65536))) + (1109913093486765697832950 * (r238 col / rDen col % 65536) + 1136116735848217274315692 * (r729 col / rDen col % 65536) + 1259189462397854804300770 * (r1216 col / rDen col % 65536))) + (1208332522830475346816492 * (r248 col / rDen col % 65536) + 1212029668023640950878548 * (r739 col / rDen col % 65536) + 1201981546162009570485724 * (r1226 col / rDen col % 65536))) + (1261705654400931235125381 * (r258 col / rDen col % 65536) + 1197505898715984591599661 * (r749 col / rDen col % 65536) + 1120255151743767850549601 * (r1236 col / rDen col % 65536))) + (1234783479306309108425089 * (r268 col / rDen col % 65536) + 1207483557648277206300766 * (r759 col / rDen col % 65536) + 1196597135246481580070846 * (r1246 col / rDen col % 65536))) + (1173675814614079800678472 * (r278 col / rDen col % 65536) + 1346460111474575900745680 * (r769 col / rDen col % 65536) + 1039916282914293487061800 * (r1256 col / rDen col % 65536))) + (1340156732543844080787589 * (r288 col / rDen col % 65536) + 1074747459411125253167293 * (r779 col / rDen col % 65536) + 1136041185429775506794545 * (r1266 col / rDen col % 65536))) + (1213625184313949433253307 * (r298 col / rDen col % 65536) + 1215906495504999744866270 * (r789 col / rDen col % 65536) + 1214054946702889962233882 * (r1276 col / rDen col % 65536))) + (1254802381535322745775500 * (r308 col / rDen col % 65536) + 1213467695476720284671284 * (r799 col / rDen col % 65536) + 1226481610399011189981159 * (r1286 col / rDen col % 65536))) + (1201206320796315810071650 * (r318 col / rDen col % 65536) + 1232351429431637512180930 * (r809 col / rDen col % 65536) + 1180903621484005418389945 * (r1296 col / rDen col % 65536))) + (1271287282013237879517820 * (r328 col / rDen col % 65536) + 1125817499373177736080496 * (r819 col / rDen col % 65536) + 1180911759472287224481856 * (r1306 col / rDen col % 65536))) + (1126045548944451237943721 * (r338 col / rDen col % 65536) + 1138331705130811655176747 * (r829 col / rDen col % 65536) + 1247562288086391368813371 * (r1316 col / rDen col % 65536))) + (1285100841819525935678616 * (r348 col / rDen col % 65536) + 1381346610981987705290200 * (r839 col / rDen col % 65536) + 1246305232902421794735961 * (r1326 col / rDen col % 65536))) + (1226607180264549157982701 * (r358 col / rDen col % 65536) + 1237462981941213609371158 * (r849 col / rDen col % 65536) + 1614724493871185032059726 * (r1336 col / rDen col % 65536))) + (1290022497988757349831392 * (r368 col / rDen col % 65536) + 1167156879840519423319473 * (r859 col / rDen col % 65536) + 1185433040033708515773408 * (r1346 col / rDen col % 65536))) + (1178957765671951109898920 * (r378 col / rDen col % 65536) + 1144772997039187354952488 * (r869 col / rDen col % 65536) + 1231167486647394606831049 * (r1356 col / rDen col % 65536))) + (1223970908270137415995408 * (r388 col / rDen col % 65536) + 1259819832905614309603918 * (r879 col / rDen col % 65536) + 1236171653396818660975072 * (r1366 col / rDen col % 65536))) + (1188231889945506746414590 * (r398 col / rDen col % 65536) + 1175434929101752021275582 * (r889 col / rDen col % 65536) + 1249487338148251024869385 * (r1376 col / rDen col % 65536))) + (1100818050139602637080184 * (r408 col / rDen col % 65536) + 1103407167308828149135336 * (r899 col / rDen col % 65536) + 1554723658603678470683056 * (r1386 col / rDen col % 65536))) + (1196664463481285811391789 * (r418 col / rDen col % 65536) + 1069646653221907641213533 * (r909 col / rDen col % 65536) + 1213520123924772736943497 * (r1396 col / rDen col % 65536))) + (1208711482532274761087014 * (r428 col / rDen col % 65536) + 1205328670915635714479866 * (r919 col / rDen col % 65536) + 1210046665793612129109031 * (r1406 col / rDen col % 65536))) + (1269840708898446235717240 * (r438 col / rDen col % 65536) + 1447407743482916011033376 * (r929 col / rDen col % 65536) + 1308290195988629710212976 * (r1416 col / rDen col % 65536))) + (1224777953911353756268252 * (r448 col / rDen col % 65536) + 1243035277192342228205812 * (r939 col / rDen col % 65536) + 1258229791719074232054787 * (r1426 col / rDen col % 65536))) + (1116489754147500162127989 * (r458 col / rDen col % 65536) + 1184028797872171616328287 * (r949 col / rDen col % 65536) + 1264685263956880268879499 * (r1436 col / rDen col % 65536))) + (1254943444368918347179658 * (r468 col / rDen col % 65536) + 1299783380508290726938152 * (r959 col / rDen col % 65536) + 1218267882143492417017488 * (r1446 col / rDen col % 65536))) + (1108375412972193823506625 * (r478 col / rDen col % 65536) + 1280544091220328055493923 * (r969 col / rDen col % 65536) + 936112848622223615165483 * (r1456 col / rDen col % 65536))) + (1185877276018416215137168 * (r488 col / rDen col % 65536) + 1236259524838860059283802 * (r979 col / rDen col % 65536) + 1183318150668086357140128 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178014483341464273549983958 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_896 (col : Nat) : specialized896 col = jrNat 896 col := by
  rfl

def alphaSpecial896 (b : Nat) : Nat :=
  sumNat (fun j => (specialized896 (20*b+j) - if 896 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_896 (b : Nat) : alphaPart 896 b = alphaSpecial896 b := by
  unfold alphaPart alphaSpecial896
  simp only [specialized_correct_896]

theorem alpha_part_896_0 : alphaPart 896 0 = 5900001945031733224837489 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_1 : alphaPart 896 1 = 5528674254260427967351751 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_2 : alphaPart 896 2 = 4823048024265229719586816 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_3 : alphaPart 896 3 = 5225870675973967198877924 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_4 : alphaPart 896 4 = 4696876974851260846206219 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_5 : alphaPart 896 5 = 5299032908461568089751590 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_6 : alphaPart 896 6 = 5239220662392398298432033 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_7 : alphaPart 896 7 = 4901178194085214532407485 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_8 : alphaPart 896 8 = 5448913978766055062916890 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_9 : alphaPart 896 9 = 5210561416793517518070676 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_10 : alphaPart 896 10 = 4396133613590542768466946 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_11 : alphaPart 896 11 = 4991587452750911452348824 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_12 : alphaPart 896 12 = 5086417180423091834725774 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_13 : alphaPart 896 13 = 4882569649190733770633542 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_14 : alphaPart 896 14 = 5467978588832340927036707 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_15 : alphaPart 896 15 = 3619798259791651581560768 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_16 : alphaPart 896 16 = 5796075890642715487840705 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_17 : alphaPart 896 17 = 5379708123257591155683588 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_18 : alphaPart 896 18 = 3887863766026974922721642 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_19 : alphaPart 896 19 = 6277396496121083686028673 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_20 : alphaPart 896 20 = 4913882944503981487923208 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_21 : alphaPart 896 21 = 5674857456145132129022390 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_22 : alphaPart 896 22 = 4946372837497971112321927 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_23 : alphaPart 896 23 = 3815722064519503851369745 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_24 : alphaPart 896 24 = 5087138639342378617977533 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_25 : alphaPart 896 25 = 4270833740310575663458443 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_26 : alphaPart 896 26 = 4822914343486108478408532 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_27 : alphaPart 896 27 = 5846692108808995460748872 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_28 : alphaPart 896 28 = 6290999939072286210622017 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_29 : alphaPart 896 29 = 4565826060932074884486250 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_30 : alphaPart 896 30 = 4084071860683161192730779 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_31 : alphaPart 896 31 = 7277791997343912419594042 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_32 : alphaPart 896 32 = 5785726172003775063178634 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_33 : alphaPart 896 33 = 6375407352888710497143950 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_34 : alphaPart 896 34 = 5071868068660107718252705 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_35 : alphaPart 896 35 = 4967714824540853232626286 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_36 : alphaPart 896 36 = 5070099942740326445391627 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_37 : alphaPart 896 37 = 4467893645392352344373593 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_38 : alphaPart 896 38 = 4441270188507230607900601 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_39 : alphaPart 896 39 = 6016829354773684383598944 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_40 : alphaPart 896 40 = 4420797940493038502782055 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_41 : alphaPart 896 41 = 5457252455344965272601367 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_42 : alphaPart 896 42 = 3995198981562966723535471 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_43 : alphaPart 896 43 = 4546128939961955513951329 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_44 : alphaPart 896 44 = 5330960409094951190454349 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_45 : alphaPart 896 45 = 5490898926613776860050009 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_46 : alphaPart 896 46 = 4817133278374368478681266 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_47 : alphaPart 896 47 = 5890449250120593942544438 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_48 : alphaPart 896 48 = 5377295688178015917997419 := by
  rw [alpha_special_eq_896]
  decide +kernel
theorem alpha_part_896_49 : alphaPart 896 49 = 5383556766782917006357358 := by
  rw [alpha_special_eq_896]
  decide +kernel

def alphaValues896 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5900001945031733224837489 else (if b < 2 then 5528674254260427967351751 else 4823048024265229719586816)) else (if b < 4 then 5225870675973967198877924 else (if b < 5 then 4696876974851260846206219 else 5299032908461568089751590))) else (if b < 9 then (if b < 7 then 5239220662392398298432033 else (if b < 8 then 4901178194085214532407485 else 5448913978766055062916890)) else (if b < 10 then 5210561416793517518070676 else (if b < 11 then 4396133613590542768466946 else 4991587452750911452348824)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5086417180423091834725774 else (if b < 14 then 4882569649190733770633542 else 5467978588832340927036707)) else (if b < 16 then 3619798259791651581560768 else (if b < 17 then 5796075890642715487840705 else 5379708123257591155683588))) else (if b < 21 then (if b < 19 then 3887863766026974922721642 else (if b < 20 then 6277396496121083686028673 else 4913882944503981487923208)) else (if b < 23 then (if b < 22 then 5674857456145132129022390 else 4946372837497971112321927) else (if b < 24 then 3815722064519503851369745 else 5087138639342378617977533))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4270833740310575663458443 else (if b < 27 then 4822914343486108478408532 else 5846692108808995460748872)) else (if b < 29 then 6290999939072286210622017 else (if b < 30 then 4565826060932074884486250 else 4084071860683161192730779))) else (if b < 34 then (if b < 32 then 7277791997343912419594042 else (if b < 33 then 5785726172003775063178634 else 6375407352888710497143950)) else (if b < 35 then 5071868068660107718252705 else (if b < 36 then 4967714824540853232626286 else 5070099942740326445391627)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4467893645392352344373593 else (if b < 39 then 4441270188507230607900601 else 6016829354773684383598944)) else (if b < 41 then 4420797940493038502782055 else (if b < 42 then 5457252455344965272601367 else 3995198981562966723535471))) else (if b < 46 then (if b < 44 then 4546128939961955513951329 else (if b < 45 then 5330960409094951190454349 else 5490898926613776860050009)) else (if b < 48 then (if b < 47 then 4817133278374368478681266 else 5890449250120593942544438) else (if b < 49 then 5377295688178015917997419 else 5383556766782917006357358))))))

theorem alpha_row_896 : alphaRow 896 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 896 380000000000000000000000000 alphaValues896
  · intro b
    fin_cases b
    · exact alpha_part_896_0
    · exact alpha_part_896_1
    · exact alpha_part_896_2
    · exact alpha_part_896_3
    · exact alpha_part_896_4
    · exact alpha_part_896_5
    · exact alpha_part_896_6
    · exact alpha_part_896_7
    · exact alpha_part_896_8
    · exact alpha_part_896_9
    · exact alpha_part_896_10
    · exact alpha_part_896_11
    · exact alpha_part_896_12
    · exact alpha_part_896_13
    · exact alpha_part_896_14
    · exact alpha_part_896_15
    · exact alpha_part_896_16
    · exact alpha_part_896_17
    · exact alpha_part_896_18
    · exact alpha_part_896_19
    · exact alpha_part_896_20
    · exact alpha_part_896_21
    · exact alpha_part_896_22
    · exact alpha_part_896_23
    · exact alpha_part_896_24
    · exact alpha_part_896_25
    · exact alpha_part_896_26
    · exact alpha_part_896_27
    · exact alpha_part_896_28
    · exact alpha_part_896_29
    · exact alpha_part_896_30
    · exact alpha_part_896_31
    · exact alpha_part_896_32
    · exact alpha_part_896_33
    · exact alpha_part_896_34
    · exact alpha_part_896_35
    · exact alpha_part_896_36
    · exact alpha_part_896_37
    · exact alpha_part_896_38
    · exact alpha_part_896_39
    · exact alpha_part_896_40
    · exact alpha_part_896_41
    · exact alpha_part_896_42
    · exact alpha_part_896_43
    · exact alpha_part_896_44
    · exact alpha_part_896_45
    · exact alpha_part_896_46
    · exact alpha_part_896_47
    · exact alpha_part_896_48
    · exact alpha_part_896_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
