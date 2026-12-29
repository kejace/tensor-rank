module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized892 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1330185228393699319236103 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r499 col / rDen col % 65536) + 1170117145735757949407170 * (r982 col / rDen col % 65536))) + (1118337416178432637409436 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r509 col / rDen col % 65536) + 1304285324877893596164676 * (r992 col / rDen col % 65536))) + (1183021233855764728590694 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r519 col / rDen col % 65536) + 1132286504127560475069520 * (r1002 col / rDen col % 65536))) + (1218830238878551455113248 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r529 col / rDen col % 65536) + 1252321565592398872006048 * (r1012 col / rDen col % 65536))) + (1174742199539690488809610 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r539 col / rDen col % 65536) + 1184605554269438934354643 * (r1022 col / rDen col % 65536))) + (1233357880898615365511700 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r549 col / rDen col % 65536) + 1185151943712036919249514 * (r1032 col / rDen col % 65536))) + (1341953241872044129483802 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r559 col / rDen col % 65536) + 913800844627014694781001 * (r1042 col / rDen col % 65536))) + (1020215841460793885360320 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r569 col / rDen col % 65536) + 1351377253059087729836074 * (r1052 col / rDen col % 65536))) + (1092107235774128626907998 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r579 col / rDen col % 65536) + 1268847276160952857985641 * (r1062 col / rDen col % 65536))) + (1062766257056549645007679 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r589 col / rDen col % 65536) + 1264544424843155607407263 * (r1072 col / rDen col % 65536))) + (1089423832478559766395232 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r599 col / rDen col % 65536) + 1197670871670756645907248 * (r1082 col / rDen col % 65536))) + (1194561541729808604149599 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r609 col / rDen col % 65536) + 1205007273628202391017654 * (r1092 col / rDen col % 65536))) + (1164005091308243330884203 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r619 col / rDen col % 65536) + 1249367577296229507629846 * (r1102 col / rDen col % 65536))) + (1130217493446809904659120 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r629 col / rDen col % 65536) + 1349957135387048335296448 * (r1112 col / rDen col % 65536))) + (1325333545249425716290724 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r639 col / rDen col % 65536) + 1173705834131301423010447 * (r1122 col / rDen col % 65536))) + (1182895464464144654162657 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r649 col / rDen col % 65536) + 1096491956248558266827106 * (r1132 col / rDen col % 65536))) + (1212841973828512295953112 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r659 col / rDen col % 65536) + 1217331005155517115691832 * (r1142 col / rDen col % 65536))) + (1181094136176803091008712 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r669 col / rDen col % 65536) + 1181692633592978276121430 * (r1152 col / rDen col % 65536))) + (1204813113328499759446436 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r679 col / rDen col % 65536) + 1213541867540452881073912 * (r1162 col / rDen col % 65536))) + (1102251605700699769338376 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r689 col / rDen col % 65536) + 1150642539950850729910216 * (r1172 col / rDen col % 65536))) + (1323105019040324722808614 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r699 col / rDen col % 65536) + 1232230159381069321343437 * (r1182 col / rDen col % 65536))) + (1207787709699353638234445 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r709 col / rDen col % 65536) + 1210160844991759553367441 * (r1192 col / rDen col % 65536))) + (1173824962414770810935256 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r719 col / rDen col % 65536) + 1188518347938819925761304 * (r1202 col / rDen col % 65536))) + (1321451193525518754459682 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r729 col / rDen col % 65536) + 1259189462397854804300770 * (r1212 col / rDen col % 65536))) + (1220143051618773332861398 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r739 col / rDen col % 65536) + 1201981546162009570485724 * (r1222 col / rDen col % 65536))) + (1479831349350120318549331 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r749 col / rDen col % 65536) + 1120255151743767850549601 * (r1232 col / rDen col % 65536))) + (1318342720481193419060021 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r759 col / rDen col % 65536) + 1196597135246481580070846 * (r1242 col / rDen col % 65536))) + (1169124639790943282285074 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r769 col / rDen col % 65536) + 1039916282914293487061800 * (r1252 col / rDen col % 65536))) + (1124620598126666525601253 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r779 col / rDen col % 65536) + 1136041185429775506794545 * (r1262 col / rDen col % 65536))) + (1175634841335260865814839 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r789 col / rDen col % 65536) + 1214054946702889962233882 * (r1272 col / rDen col % 65536))) + (1086886485067818824022616 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r799 col / rDen col % 65536) + 1226481610399011189981159 * (r1282 col / rDen col % 65536))) + (1246769460311215935560137 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r809 col / rDen col % 65536) + 1180903621484005418389945 * (r1292 col / rDen col % 65536))) + (1279687951183307626261228 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r819 col / rDen col % 65536) + 1180911759472287224481856 * (r1302 col / rDen col % 65536))) + (1241432222724207147000676 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r829 col / rDen col % 65536) + 1247562288086391368813371 * (r1312 col / rDen col % 65536))) + (1177210114924069346818656 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r839 col / rDen col % 65536) + 1246305232902421794735961 * (r1322 col / rDen col % 65536))) + (1386991024449191121895926 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r849 col / rDen col % 65536) + 1614724493871185032059726 * (r1332 col / rDen col % 65536))) + (1131337277409891253216320 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r859 col / rDen col % 65536) + 1185433040033708515773408 * (r1342 col / rDen col % 65536))) + (1185392692657630433248437 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r869 col / rDen col % 65536) + 1231167486647394606831049 * (r1352 col / rDen col % 65536))) + (1212941289696944496190576 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r879 col / rDen col % 65536) + 1236171653396818660975072 * (r1362 col / rDen col % 65536))) + (1196950114960055062195789 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r889 col / rDen col % 65536) + 1249487338148251024869385 * (r1372 col / rDen col % 65536))) + (1401371321702048412129868 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r899 col / rDen col % 65536) + 1554723658603678470683056 * (r1382 col / rDen col % 65536))) + (1218432159929922607032412 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r909 col / rDen col % 65536) + 1213520123924772736943497 * (r1392 col / rDen col % 65536))) + (1207734652055778651865987 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r919 col / rDen col % 65536) + 1210046665793612129109031 * (r1402 col / rDen col % 65536))) + (1201912086372161400707272 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r929 col / rDen col % 65536) + 1308290195988629710212976 * (r1412 col / rDen col % 65536))) + (1285250297997876307035354 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r939 col / rDen col % 65536) + 1258229791719074232054787 * (r1422 col / rDen col % 65536))) + (1051152203844838462558811 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r949 col / rDen col % 65536) + 1264685263956880268879499 * (r1432 col / rDen col % 65536))) + (1247797605038608849170176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r959 col / rDen col % 65536) + 1218267882143492417017488 * (r1442 col / rDen col % 65536))) + (1234273411623369622738364 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r969 col / rDen col % 65536) + 936112848622223615165483 * (r1452 col / rDen col % 65536))) + (1229011367294073138227440 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r979 col / rDen col % 65536) + 1183318150668086357140128 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178372698012059460658855138 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_892 (col : Nat) : specialized892 col = jrNat 892 col := by
  rfl

def alphaSpecial892 (b : Nat) : Nat :=
  sumNat (fun j => (specialized892 (20*b+j) - if 892 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_892 (b : Nat) : alphaPart 892 b = alphaSpecial892 b := by
  unfold alphaPart alphaSpecial892
  simp only [specialized_correct_892]

theorem alpha_part_892_0 : alphaPart 892 0 = 6281768964262267651821691 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_1 : alphaPart 892 1 = 4761560891955493445014140 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_2 : alphaPart 892 2 = 4772524651717864138153383 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_3 : alphaPart 892 3 = 5670928616505754412554390 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_4 : alphaPart 892 4 = 5407578043447724238922165 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_5 : alphaPart 892 5 = 5037188813411651874073694 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_6 : alphaPart 892 6 = 4402430529441935356828204 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_7 : alphaPart 892 7 = 5366180432380131333632542 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_8 : alphaPart 892 8 = 5583534624611823962540211 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_9 : alphaPart 892 9 = 5828980986040198269089644 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_10 : alphaPart 892 10 = 5935240209141339023219194 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_11 : alphaPart 892 11 = 6521568110150795496396378 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_12 : alphaPart 892 12 = 5030406092236365831002278 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_13 : alphaPart 892 13 = 6503630591287322011691647 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_14 : alphaPart 892 14 = 5407124258638517284006521 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_15 : alphaPart 892 15 = 4874732865178675618288023 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_16 : alphaPart 892 16 = 4938059164943481070116123 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_17 : alphaPart 892 17 = 5209853811283826534009006 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_18 : alphaPart 892 18 = 5732030666128085720467875 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_19 : alphaPart 892 19 = 4438776224589450758619850 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_20 : alphaPart 892 20 = 6471135836338328549812551 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_21 : alphaPart 892 21 = 6544394056723988350361430 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_22 : alphaPart 892 22 = 7570238936921745648421091 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_23 : alphaPart 892 23 = 6099218087309331788966383 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_24 : alphaPart 892 24 = 4741753203205793283407827 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_25 : alphaPart 892 25 = 4809970026585849300871960 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_26 : alphaPart 892 26 = 6699881301117789055585462 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_27 : alphaPart 892 27 = 6540461942366261382466799 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_28 : alphaPart 892 28 = 5321745965512942330992237 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_29 : alphaPart 892 29 = 7386487918392485848015375 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_30 : alphaPart 892 30 = 5131009575563328297828916 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_31 : alphaPart 892 31 = 4567500560427713059229742 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_32 : alphaPart 892 32 = 5681906541272213591120907 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_33 : alphaPart 892 33 = 5661748577004251829734359 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_34 : alphaPart 892 34 = 4334295949455644712392636 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_35 : alphaPart 892 35 = 5643061405504470386157133 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_36 : alphaPart 892 36 = 7494185516914557032909178 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_37 : alphaPart 892 37 = 5715183777706921092366986 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_38 : alphaPart 892 38 = 5043994423190860695754356 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_39 : alphaPart 892 39 = 5221943928342230065993504 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_40 : alphaPart 892 40 = 5012033740889379859092910 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_41 : alphaPart 892 41 = 6328041969830618376477356 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_42 : alphaPart 892 42 = 6272658239483341494023122 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_43 : alphaPart 892 43 = 5243543111194405872072830 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_44 : alphaPart 892 44 = 4972103849430376181961704 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_45 : alphaPart 892 45 = 6186214413161452692405002 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_46 : alphaPart 892 46 = 5966588034823115546723041 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_47 : alphaPart 892 47 = 5542098138303099792515056 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_48 : alphaPart 892 48 = 5378190939113658049083079 := by
  rw [alpha_special_eq_892]
  decide +kernel
theorem alpha_part_892_49 : alphaPart 892 49 = 4519554760649328010765455 := by
  rw [alpha_special_eq_892]
  decide +kernel

def alphaValues892 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6281768964262267651821691 else (if b < 2 then 4761560891955493445014140 else 4772524651717864138153383)) else (if b < 4 then 5670928616505754412554390 else (if b < 5 then 5407578043447724238922165 else 5037188813411651874073694))) else (if b < 9 then (if b < 7 then 4402430529441935356828204 else (if b < 8 then 5366180432380131333632542 else 5583534624611823962540211)) else (if b < 10 then 5828980986040198269089644 else (if b < 11 then 5935240209141339023219194 else 6521568110150795496396378)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5030406092236365831002278 else (if b < 14 then 6503630591287322011691647 else 5407124258638517284006521)) else (if b < 16 then 4874732865178675618288023 else (if b < 17 then 4938059164943481070116123 else 5209853811283826534009006))) else (if b < 21 then (if b < 19 then 5732030666128085720467875 else (if b < 20 then 4438776224589450758619850 else 6471135836338328549812551)) else (if b < 23 then (if b < 22 then 6544394056723988350361430 else 7570238936921745648421091) else (if b < 24 then 6099218087309331788966383 else 4741753203205793283407827))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4809970026585849300871960 else (if b < 27 then 6699881301117789055585462 else 6540461942366261382466799)) else (if b < 29 then 5321745965512942330992237 else (if b < 30 then 7386487918392485848015375 else 5131009575563328297828916))) else (if b < 34 then (if b < 32 then 4567500560427713059229742 else (if b < 33 then 5681906541272213591120907 else 5661748577004251829734359)) else (if b < 35 then 4334295949455644712392636 else (if b < 36 then 5643061405504470386157133 else 7494185516914557032909178)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5715183777706921092366986 else (if b < 39 then 5043994423190860695754356 else 5221943928342230065993504)) else (if b < 41 then 5012033740889379859092910 else (if b < 42 then 6328041969830618376477356 else 6272658239483341494023122))) else (if b < 46 then (if b < 44 then 5243543111194405872072830 else (if b < 45 then 4972103849430376181961704 else 6186214413161452692405002)) else (if b < 48 then (if b < 47 then 5966588034823115546723041 else 5542098138303099792515056) else (if b < 49 then 5378190939113658049083079 else 4519554760649328010765455))))))

theorem alpha_row_892 : alphaRow 892 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 892 380000000000000000000000000 alphaValues892
  · intro b
    fin_cases b
    · exact alpha_part_892_0
    · exact alpha_part_892_1
    · exact alpha_part_892_2
    · exact alpha_part_892_3
    · exact alpha_part_892_4
    · exact alpha_part_892_5
    · exact alpha_part_892_6
    · exact alpha_part_892_7
    · exact alpha_part_892_8
    · exact alpha_part_892_9
    · exact alpha_part_892_10
    · exact alpha_part_892_11
    · exact alpha_part_892_12
    · exact alpha_part_892_13
    · exact alpha_part_892_14
    · exact alpha_part_892_15
    · exact alpha_part_892_16
    · exact alpha_part_892_17
    · exact alpha_part_892_18
    · exact alpha_part_892_19
    · exact alpha_part_892_20
    · exact alpha_part_892_21
    · exact alpha_part_892_22
    · exact alpha_part_892_23
    · exact alpha_part_892_24
    · exact alpha_part_892_25
    · exact alpha_part_892_26
    · exact alpha_part_892_27
    · exact alpha_part_892_28
    · exact alpha_part_892_29
    · exact alpha_part_892_30
    · exact alpha_part_892_31
    · exact alpha_part_892_32
    · exact alpha_part_892_33
    · exact alpha_part_892_34
    · exact alpha_part_892_35
    · exact alpha_part_892_36
    · exact alpha_part_892_37
    · exact alpha_part_892_38
    · exact alpha_part_892_39
    · exact alpha_part_892_40
    · exact alpha_part_892_41
    · exact alpha_part_892_42
    · exact alpha_part_892_43
    · exact alpha_part_892_44
    · exact alpha_part_892_45
    · exact alpha_part_892_46
    · exact alpha_part_892_47
    · exact alpha_part_892_48
    · exact alpha_part_892_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
