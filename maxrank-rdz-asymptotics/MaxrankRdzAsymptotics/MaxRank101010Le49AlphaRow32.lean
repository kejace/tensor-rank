module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized32 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r0 col / rDen col % 65536) + 1147022278252341565815390 * (r493 col / rDen col % 65536) + 1199211585677916831791442 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r10 col / rDen col % 65536) + 1307236043077941680643776 * (r503 col / rDen col % 65536) + 1317004630325576502347456 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r20 col / rDen col % 65536) + 1240428009323558300043704 * (r513 col / rDen col % 65536) + 1159234495764984688605720 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r30 col / rDen col % 65536) + 1238273097185621808346372 * (r523 col / rDen col % 65536) + 1101838172697372361160488 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r40 col / rDen col % 65536) + 1113436485306656143577536 * (r533 col / rDen col % 65536) + 1092999948197972474874496 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r50 col / rDen col % 65536) + 1323678858320854590981748 * (r543 col / rDen col % 65536) + 1206579049242780261375382 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r60 col / rDen col % 65536) + 1144348234494173966822942 * (r553 col / rDen col % 65536) + 1047916367321141656468619 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r70 col / rDen col % 65536) + 1302155380492958912051200 * (r563 col / rDen col % 65536) + 1284889749725451633788128 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r80 col / rDen col % 65536) + 1128570988006734140917804 * (r573 col / rDen col % 65536) + 1235118997730213120572996 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r90 col / rDen col % 65536) + 1460680685301492021413384 * (r583 col / rDen col % 65536) + 1440695087187924344038296 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r100 col / rDen col % 65536) + 1178617876446283632740560 * (r593 col / rDen col % 65536) + 1202289314363435078422900 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r110 col / rDen col % 65536) + 1153484854110724738224559 * (r603 col / rDen col % 65536) + 1251918272535379069465732 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r120 col / rDen col % 65536) + 1066775083265907362950513 * (r613 col / rDen col % 65536) + 1092390007458444459359542 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r130 col / rDen col % 65536) + 1166434512335857084708368 * (r623 col / rDen col % 65536) + 1130834220286831161655552 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r140 col / rDen col % 65536) + 1208693040199794156294088 * (r633 col / rDen col % 65536) + 1209087507292491028040164 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r150 col / rDen col % 65536) + 1196619872252160707328296 * (r643 col / rDen col % 65536) + 1228105879101953629759216 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r160 col / rDen col % 65536) + 1185135657731737940335016 * (r653 col / rDen col % 65536) + 1155331558313086533594856 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r170 col / rDen col % 65536) + 1345658495685300022013440 * (r663 col / rDen col % 65536) + 1272239835144214968918400 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r180 col / rDen col % 65536) + 1322138564609822229092806 * (r673 col / rDen col % 65536) + 1059603942252999490719862 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r190 col / rDen col % 65536) + 1211738977983187316713096 * (r683 col / rDen col % 65536) + 1204814565679889050685530 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r200 col / rDen col % 65536) + 979630466666337197383054 * (r693 col / rDen col % 65536) + 1220969438142432968003107 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r210 col / rDen col % 65536) + 1221490257271036112941146 * (r703 col / rDen col % 65536) + 1194240523635848344817936 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r220 col / rDen col % 65536) + 1309340648855247874523606 * (r713 col / rDen col % 65536) + 1017937120836267730192497 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r230 col / rDen col % 65536) + 1244753727996652979475356 * (r723 col / rDen col % 65536) + 1169515503096426561549146 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r240 col / rDen col % 65536) + 1271243483690525075101072 * (r733 col / rDen col % 65536) + 1285403531865715137638528 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r250 col / rDen col % 65536) + 1339654528905938930989417 * (r743 col / rDen col % 65536) + 1114146763814381701690978 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r260 col / rDen col % 65536) + 1163855454412640659108816 * (r753 col / rDen col % 65536) + 1270562171896746086086624 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r270 col / rDen col % 65536) + 1202038027563955110659226 * (r763 col / rDen col % 65536) + 1230018841196132322110376 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r280 col / rDen col % 65536) + 1197689736850297482917689 * (r773 col / rDen col % 65536) + 1206461518282590725320904 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r290 col / rDen col % 65536) + 1003885848816222305954945 * (r783 col / rDen col % 65536) + 1191696916842464344060277 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r300 col / rDen col % 65536) + 1171970380330390060306696 * (r793 col / rDen col % 65536) + 1249493991865751759225269 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r310 col / rDen col % 65536) + 1334762219053730837771765 * (r803 col / rDen col % 65536) + 1209667384494452587694345 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r320 col / rDen col % 65536) + 990662914618505769874846 * (r813 col / rDen col % 65536) + 1081379086388591419653436 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r330 col / rDen col % 65536) + 1291143850624155706800376 * (r823 col / rDen col % 65536) + 1203515785693147910596942 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r340 col / rDen col % 65536) + 1213154226991104111933152 * (r833 col / rDen col % 65536) + 1209875006867449673729669 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r350 col / rDen col % 65536) + 1247968686891643790613356 * (r843 col / rDen col % 65536) + 1253157216879798372300918 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r360 col / rDen col % 65536) + 1137116119203939728212602 * (r853 col / rDen col % 65536) + 1101828237840531543528858 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r370 col / rDen col % 65536) + 1347110867354279557712501 * (r863 col / rDen col % 65536) + 1444163364882562093425676 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r380 col / rDen col % 65536) + 1204035275723932255274901 * (r873 col / rDen col % 65536) + 1194318386353844475089119 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r390 col / rDen col % 65536) + 1224221678861828389238360 * (r883 col / rDen col % 65536) + 1191695516113015319795528 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r400 col / rDen col % 65536) + 1275210809732706555479485 * (r893 col / rDen col % 65536) + 1336773647032889295040734 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r410 col / rDen col % 65536) + 1275523895568261614313136 * (r903 col / rDen col % 65536) + 1192739043361320370640476 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r420 col / rDen col % 65536) + 1265462412066759143928022 * (r913 col / rDen col % 65536) + 1142148456369954922565026 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r430 col / rDen col % 65536) + 1204513761196273077091736 * (r923 col / rDen col % 65536) + 1180822378632536743681796 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r440 col / rDen col % 65536) + 1094821610171886378947482 * (r933 col / rDen col % 65536) + 1079431510578869449784389 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r450 col / rDen col % 65536) + 1349218916926018239499836 * (r943 col / rDen col % 65536) + 1370597353870740645249100 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r460 col / rDen col % 65536) + 892764346789008324466176 * (r953 col / rDen col % 65536) + 990509917899144980983816 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r470 col / rDen col % 65536) + 1195715080349683518230828 * (r963 col / rDen col % 65536) + 1271429067154561438485609 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r480 col / rDen col % 65536) + 1243276467504278213118151 * (r973 col / rDen col % 65536) + 1267491548319883318504601 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178713883306946576409983782 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_32 (col : Nat) : specialized32 col = jrNat 32 col := by
  rfl

def alphaSpecial32 (b : Nat) : Nat :=
  sumNat (fun j => (specialized32 (20*b+j) - if 32 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_32 (b : Nat) : alphaPart 32 b = alphaSpecial32 b := by
  unfold alphaPart alphaSpecial32
  simp only [specialized_correct_32]

theorem alpha_part_32_0 : alphaPart 32 0 = 5124813161356784096087020 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_1 : alphaPart 32 1 = 4588400849780014196779986 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_2 : alphaPart 32 2 = 7742609160480334499333933 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_3 : alphaPart 32 3 = 5910794679014746502334841 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_4 : alphaPart 32 4 = 6132135120610583637355080 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_5 : alphaPart 32 5 = 6658129672286983790611137 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_6 : alphaPart 32 6 = 5060247409868772570284605 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_7 : alphaPart 32 7 = 6234990751367212335499200 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_8 : alphaPart 32 8 = 6854212388206784310152171 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_9 : alphaPart 32 9 = 7445832586785209998641870 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_10 : alphaPart 32 10 = 7114374982135381715410532 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_11 : alphaPart 32 11 = 6395830652488497626876865 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_12 : alphaPart 32 12 = 5431986433026352186948644 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_13 : alphaPart 32 13 = 8761489709586729919612399 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_14 : alphaPart 32 14 = 6006503755466175364126754 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_15 : alphaPart 32 15 = 5456220301627920303959434 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_16 : alphaPart 32 16 = 6908427085379301354393332 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_17 : alphaPart 32 17 = 6135667066116511749760219 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_18 : alphaPart 32 18 = 6785505067289260420967555 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_19 : alphaPart 32 19 = 5413945965338198443039313 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_20 : alphaPart 32 20 = 6838199259480651087264818 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_21 : alphaPart 32 21 = 4268012662072697775619938 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_22 : alphaPart 32 22 = 6316427063829201069447494 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_23 : alphaPart 32 23 = 4200156668052585188620725 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_24 : alphaPart 32 24 = 5199023938907211092694110 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_25 : alphaPart 32 25 = 6592343585833351386357602 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_26 : alphaPart 32 26 = 5054596069478236544623514 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_27 : alphaPart 32 27 = 5523988321558525420232652 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_28 : alphaPart 32 28 = 6414972308193464891136281 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_29 : alphaPart 32 29 = 3666395739390485969294189 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_30 : alphaPart 32 30 = 5856937571218282976445334 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_31 : alphaPart 32 31 = 5794228844374709063522835 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_32 : alphaPart 32 32 = 3928023766999332128363366 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_33 : alphaPart 32 33 = 5743123930716507383585006 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_34 : alphaPart 32 34 = 4335375365191767556266746 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_35 : alphaPart 32 35 = 5526084492931511860062212 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_36 : alphaPart 32 36 = 5398478722274495569974613 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_37 : alphaPart 32 37 = 5148116125237110325124896 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_38 : alphaPart 32 38 = 6081378751967554429931998 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_39 : alphaPart 32 39 = 7088991340692929961491023 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_40 : alphaPart 32 40 = 5099447598024504593424000 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_41 : alphaPart 32 41 = 6255200374188440484254264 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_42 : alphaPart 32 42 = 4664718669853433734033821 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_43 : alphaPart 32 43 = 8520506103357811271443014 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_44 : alphaPart 32 44 = 5821264578352220229839358 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_45 : alphaPart 32 45 = 5370177711840494764340588 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_46 : alphaPart 32 46 = 5262534408363358604269333 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_47 : alphaPart 32 47 = 5616115615820773105653894 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_48 : alphaPart 32 48 = 5875755996335038924180456 := by
  rw [alpha_special_eq_32]
  decide +kernel
theorem alpha_part_32_49 : alphaPart 32 49 = 3718805014903507053039807 := by
  rw [alpha_special_eq_32]
  decide +kernel

def alphaValues32 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5124813161356784096087020 else (if b < 2 then 4588400849780014196779986 else 7742609160480334499333933)) else (if b < 4 then 5910794679014746502334841 else (if b < 5 then 6132135120610583637355080 else 6658129672286983790611137))) else (if b < 9 then (if b < 7 then 5060247409868772570284605 else (if b < 8 then 6234990751367212335499200 else 6854212388206784310152171)) else (if b < 10 then 7445832586785209998641870 else (if b < 11 then 7114374982135381715410532 else 6395830652488497626876865)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5431986433026352186948644 else (if b < 14 then 8761489709586729919612399 else 6006503755466175364126754)) else (if b < 16 then 5456220301627920303959434 else (if b < 17 then 6908427085379301354393332 else 6135667066116511749760219))) else (if b < 21 then (if b < 19 then 6785505067289260420967555 else (if b < 20 then 5413945965338198443039313 else 6838199259480651087264818)) else (if b < 23 then (if b < 22 then 4268012662072697775619938 else 6316427063829201069447494) else (if b < 24 then 4200156668052585188620725 else 5199023938907211092694110))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6592343585833351386357602 else (if b < 27 then 5054596069478236544623514 else 5523988321558525420232652)) else (if b < 29 then 6414972308193464891136281 else (if b < 30 then 3666395739390485969294189 else 5856937571218282976445334))) else (if b < 34 then (if b < 32 then 5794228844374709063522835 else (if b < 33 then 3928023766999332128363366 else 5743123930716507383585006)) else (if b < 35 then 4335375365191767556266746 else (if b < 36 then 5526084492931511860062212 else 5398478722274495569974613)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5148116125237110325124896 else (if b < 39 then 6081378751967554429931998 else 7088991340692929961491023)) else (if b < 41 then 5099447598024504593424000 else (if b < 42 then 6255200374188440484254264 else 4664718669853433734033821))) else (if b < 46 then (if b < 44 then 8520506103357811271443014 else (if b < 45 then 5821264578352220229839358 else 5370177711840494764340588)) else (if b < 48 then (if b < 47 then 5262534408363358604269333 else 5616115615820773105653894) else (if b < 49 then 5875755996335038924180456 else 3718805014903507053039807))))))

theorem alpha_row_32 : alphaRow 32 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 32 380000000000000000000000000 alphaValues32
  · intro b
    fin_cases b
    · exact alpha_part_32_0
    · exact alpha_part_32_1
    · exact alpha_part_32_2
    · exact alpha_part_32_3
    · exact alpha_part_32_4
    · exact alpha_part_32_5
    · exact alpha_part_32_6
    · exact alpha_part_32_7
    · exact alpha_part_32_8
    · exact alpha_part_32_9
    · exact alpha_part_32_10
    · exact alpha_part_32_11
    · exact alpha_part_32_12
    · exact alpha_part_32_13
    · exact alpha_part_32_14
    · exact alpha_part_32_15
    · exact alpha_part_32_16
    · exact alpha_part_32_17
    · exact alpha_part_32_18
    · exact alpha_part_32_19
    · exact alpha_part_32_20
    · exact alpha_part_32_21
    · exact alpha_part_32_22
    · exact alpha_part_32_23
    · exact alpha_part_32_24
    · exact alpha_part_32_25
    · exact alpha_part_32_26
    · exact alpha_part_32_27
    · exact alpha_part_32_28
    · exact alpha_part_32_29
    · exact alpha_part_32_30
    · exact alpha_part_32_31
    · exact alpha_part_32_32
    · exact alpha_part_32_33
    · exact alpha_part_32_34
    · exact alpha_part_32_35
    · exact alpha_part_32_36
    · exact alpha_part_32_37
    · exact alpha_part_32_38
    · exact alpha_part_32_39
    · exact alpha_part_32_40
    · exact alpha_part_32_41
    · exact alpha_part_32_42
    · exact alpha_part_32_43
    · exact alpha_part_32_44
    · exact alpha_part_32_45
    · exact alpha_part_32_46
    · exact alpha_part_32_47
    · exact alpha_part_32_48
    · exact alpha_part_32_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
