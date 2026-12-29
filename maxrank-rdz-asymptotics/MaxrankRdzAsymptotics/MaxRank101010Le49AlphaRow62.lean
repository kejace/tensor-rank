module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized62 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r0 col / rDen col % 65536) + 1147022278252341565815390 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r10 col / rDen col % 65536) + 1307236043077941680643776 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r20 col / rDen col % 65536) + 1240428009323558300043704 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r30 col / rDen col % 65536) + 1238273097185621808346372 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r40 col / rDen col % 65536) + 1113436485306656143577536 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r50 col / rDen col % 65536) + 1323678858320854590981748 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r60 col / rDen col % 65536) + 1144348234494173966822942 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r70 col / rDen col % 65536) + 1302155380492958912051200 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r80 col / rDen col % 65536) + 1128570988006734140917804 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r90 col / rDen col % 65536) + 1460680685301492021413384 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r100 col / rDen col % 65536) + 1178617876446283632740560 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r110 col / rDen col % 65536) + 1153484854110724738224559 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r120 col / rDen col % 65536) + 1066775083265907362950513 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r130 col / rDen col % 65536) + 1166434512335857084708368 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r140 col / rDen col % 65536) + 1208693040199794156294088 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r150 col / rDen col % 65536) + 1196619872252160707328296 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r160 col / rDen col % 65536) + 1185135657731737940335016 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r170 col / rDen col % 65536) + 1345658495685300022013440 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r180 col / rDen col % 65536) + 1322138564609822229092806 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r190 col / rDen col % 65536) + 1211738977983187316713096 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r200 col / rDen col % 65536) + 979630466666337197383054 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r210 col / rDen col % 65536) + 1221490257271036112941146 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r220 col / rDen col % 65536) + 1309340648855247874523606 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r230 col / rDen col % 65536) + 1244753727996652979475356 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r240 col / rDen col % 65536) + 1271243483690525075101072 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r250 col / rDen col % 65536) + 1339654528905938930989417 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r260 col / rDen col % 65536) + 1163855454412640659108816 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r270 col / rDen col % 65536) + 1202038027563955110659226 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r280 col / rDen col % 65536) + 1197689736850297482917689 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r290 col / rDen col % 65536) + 1003885848816222305954945 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r300 col / rDen col % 65536) + 1171970380330390060306696 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r310 col / rDen col % 65536) + 1334762219053730837771765 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r320 col / rDen col % 65536) + 990662914618505769874846 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r330 col / rDen col % 65536) + 1291143850624155706800376 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r340 col / rDen col % 65536) + 1213154226991104111933152 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r350 col / rDen col % 65536) + 1247968686891643790613356 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r360 col / rDen col % 65536) + 1137116119203939728212602 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r370 col / rDen col % 65536) + 1347110867354279557712501 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r380 col / rDen col % 65536) + 1204035275723932255274901 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r390 col / rDen col % 65536) + 1224221678861828389238360 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r400 col / rDen col % 65536) + 1275210809732706555479485 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r410 col / rDen col % 65536) + 1275523895568261614313136 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r420 col / rDen col % 65536) + 1265462412066759143928022 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r430 col / rDen col % 65536) + 1204513761196273077091736 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r440 col / rDen col % 65536) + 1094821610171886378947482 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r450 col / rDen col % 65536) + 1349218916926018239499836 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r460 col / rDen col % 65536) + 892764346789008324466176 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r470 col / rDen col % 65536) + 1195715080349683518230828 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r480 col / rDen col % 65536) + 1243276467504278213118151 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177734115305774691246036892 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_62 (col : Nat) : specialized62 col = jrNat 62 col := by
  rfl

def alphaSpecial62 (b : Nat) : Nat :=
  sumNat (fun j => (specialized62 (20*b+j) - if 62 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_62 (b : Nat) : alphaPart 62 b = alphaSpecial62 b := by
  unfold alphaPart alphaSpecial62
  simp only [specialized_correct_62]

theorem alpha_part_62_0 : alphaPart 62 0 = 3855410645362006031400283 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_1 : alphaPart 62 1 = 4395176557580789438145589 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_2 : alphaPart 62 2 = 3380117068371079465625479 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_3 : alphaPart 62 3 = 4573313602665215790798531 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_4 : alphaPart 62 4 = 4154994831201973937962317 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_5 : alphaPart 62 5 = 4853994885129792894039440 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_6 : alphaPart 62 6 = 5109466602094129649169685 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_7 : alphaPart 62 7 = 6173077507593269010412567 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_8 : alphaPart 62 8 = 4272420735916332956480167 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_9 : alphaPart 62 9 = 5151586488009180461580542 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_10 : alphaPart 62 10 = 4573757957185985491096582 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_11 : alphaPart 62 11 = 5718368321197300310740536 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_12 : alphaPart 62 12 = 6073479250470931721427820 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_13 : alphaPart 62 13 = 4387384148905424171409272 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_14 : alphaPart 62 14 = 5365108213937986556764794 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_15 : alphaPart 62 15 = 5547991969187418937314455 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_16 : alphaPart 62 16 = 4669412044728825250045411 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_17 : alphaPart 62 17 = 5001622136678922215602233 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_18 : alphaPart 62 18 = 4505451851718243862244508 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_19 : alphaPart 62 19 = 6373806921708560277213528 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_20 : alphaPart 62 20 = 5527050753253964518339337 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_21 : alphaPart 62 21 = 4354472555402470336725593 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_22 : alphaPart 62 22 = 5298783260944041820471015 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_23 : alphaPart 62 23 = 5321526666820600246035627 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_24 : alphaPart 62 24 = 5077174575142178184684113 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_25 : alphaPart 62 25 = 3678488423308128593969979 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_26 : alphaPart 62 26 = 5823118268715334272746640 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_27 : alphaPart 62 27 = 4326871639750511282526587 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_28 : alphaPart 62 28 = 4819897638029045767259503 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_29 : alphaPart 62 29 = 6681937984956661029439573 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_30 : alphaPart 62 30 = 3995632421788307371116840 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_31 : alphaPart 62 31 = 3284930802119821407078597 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_32 : alphaPart 62 32 = 5157051901881143801191836 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_33 : alphaPart 62 33 = 3655914481149388049795852 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_34 : alphaPart 62 34 = 6852100255570233436453368 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_35 : alphaPart 62 35 = 3920890319022969111381129 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_36 : alphaPart 62 36 = 5030008604739438827964451 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_37 : alphaPart 62 37 = 5050213185487233361445749 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_38 : alphaPart 62 38 = 3706855882243134049223338 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_39 : alphaPart 62 39 = 3315402112497981043056540 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_40 : alphaPart 62 40 = 6196703758604057144487040 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_41 : alphaPart 62 41 = 6499132510879827197992391 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_42 : alphaPart 62 42 = 4513852641688881850619116 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_43 : alphaPart 62 43 = 5841404794415216682667308 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_44 : alphaPart 62 44 = 4582024277632155233750928 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_45 : alphaPart 62 45 = 5040176788777621920015352 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_46 : alphaPart 62 46 = 3941819082407599781847332 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_47 : alphaPart 62 47 = 5837751896018727523036936 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_48 : alphaPart 62 48 = 4907159454457009883086334 := by
  rw [alpha_special_eq_62]
  decide +kernel
theorem alpha_part_62_49 : alphaPart 62 49 = 6726808962350509017693590 := by
  rw [alpha_special_eq_62]
  decide +kernel

def alphaValues62 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3855410645362006031400283 else (if b < 2 then 4395176557580789438145589 else 3380117068371079465625479)) else (if b < 4 then 4573313602665215790798531 else (if b < 5 then 4154994831201973937962317 else 4853994885129792894039440))) else (if b < 9 then (if b < 7 then 5109466602094129649169685 else (if b < 8 then 6173077507593269010412567 else 4272420735916332956480167)) else (if b < 10 then 5151586488009180461580542 else (if b < 11 then 4573757957185985491096582 else 5718368321197300310740536)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6073479250470931721427820 else (if b < 14 then 4387384148905424171409272 else 5365108213937986556764794)) else (if b < 16 then 5547991969187418937314455 else (if b < 17 then 4669412044728825250045411 else 5001622136678922215602233))) else (if b < 21 then (if b < 19 then 4505451851718243862244508 else (if b < 20 then 6373806921708560277213528 else 5527050753253964518339337)) else (if b < 23 then (if b < 22 then 4354472555402470336725593 else 5298783260944041820471015) else (if b < 24 then 5321526666820600246035627 else 5077174575142178184684113))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3678488423308128593969979 else (if b < 27 then 5823118268715334272746640 else 4326871639750511282526587)) else (if b < 29 then 4819897638029045767259503 else (if b < 30 then 6681937984956661029439573 else 3995632421788307371116840))) else (if b < 34 then (if b < 32 then 3284930802119821407078597 else (if b < 33 then 5157051901881143801191836 else 3655914481149388049795852)) else (if b < 35 then 6852100255570233436453368 else (if b < 36 then 3920890319022969111381129 else 5030008604739438827964451)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5050213185487233361445749 else (if b < 39 then 3706855882243134049223338 else 3315402112497981043056540)) else (if b < 41 then 6196703758604057144487040 else (if b < 42 then 6499132510879827197992391 else 4513852641688881850619116))) else (if b < 46 then (if b < 44 then 5841404794415216682667308 else (if b < 45 then 4582024277632155233750928 else 5040176788777621920015352)) else (if b < 48 then (if b < 47 then 3941819082407599781847332 else 5837751896018727523036936) else (if b < 49 then 4907159454457009883086334 else 6726808962350509017693590))))))

theorem alpha_row_62 : alphaRow 62 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 62 380000000000000000000000000 alphaValues62
  · intro b
    fin_cases b
    · exact alpha_part_62_0
    · exact alpha_part_62_1
    · exact alpha_part_62_2
    · exact alpha_part_62_3
    · exact alpha_part_62_4
    · exact alpha_part_62_5
    · exact alpha_part_62_6
    · exact alpha_part_62_7
    · exact alpha_part_62_8
    · exact alpha_part_62_9
    · exact alpha_part_62_10
    · exact alpha_part_62_11
    · exact alpha_part_62_12
    · exact alpha_part_62_13
    · exact alpha_part_62_14
    · exact alpha_part_62_15
    · exact alpha_part_62_16
    · exact alpha_part_62_17
    · exact alpha_part_62_18
    · exact alpha_part_62_19
    · exact alpha_part_62_20
    · exact alpha_part_62_21
    · exact alpha_part_62_22
    · exact alpha_part_62_23
    · exact alpha_part_62_24
    · exact alpha_part_62_25
    · exact alpha_part_62_26
    · exact alpha_part_62_27
    · exact alpha_part_62_28
    · exact alpha_part_62_29
    · exact alpha_part_62_30
    · exact alpha_part_62_31
    · exact alpha_part_62_32
    · exact alpha_part_62_33
    · exact alpha_part_62_34
    · exact alpha_part_62_35
    · exact alpha_part_62_36
    · exact alpha_part_62_37
    · exact alpha_part_62_38
    · exact alpha_part_62_39
    · exact alpha_part_62_40
    · exact alpha_part_62_41
    · exact alpha_part_62_42
    · exact alpha_part_62_43
    · exact alpha_part_62_44
    · exact alpha_part_62_45
    · exact alpha_part_62_46
    · exact alpha_part_62_47
    · exact alpha_part_62_48
    · exact alpha_part_62_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
