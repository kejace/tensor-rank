module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized332 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r3 col / rDen col % 65536) + 1155188812161357643134888 * (r493 col / rDen col % 65536) + 1200493121743519144433304 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r13 col / rDen col % 65536) + 1250003767949445667308686 * (r503 col / rDen col % 65536) + 1254085474898390179151054 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r23 col / rDen col % 65536) + 1254088401759455425437478 * (r513 col / rDen col % 65536) + 1137686692557736688056222 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r33 col / rDen col % 65536) + 1201669396111774319417110 * (r523 col / rDen col % 65536) + 1235404368300312973701724 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r43 col / rDen col % 65536) + 1196289104875104472734478 * (r533 col / rDen col % 65536) + 1193584607125929323151700 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r53 col / rDen col % 65536) + 1087676179056228584283876 * (r543 col / rDen col % 65536) + 1211405449498664202954526 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r63 col / rDen col % 65536) + 1287709916969453611080448 * (r553 col / rDen col % 65536) + 1405355963926715905704832 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r73 col / rDen col % 65536) + 1096936542442210383387584 * (r563 col / rDen col % 65536) + 1117676375295251869701735 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r83 col / rDen col % 65536) + 1141449209273860367325546 * (r573 col / rDen col % 65536) + 1230921097781797375717726 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r93 col / rDen col % 65536) + 1527226932185561392525990 * (r583 col / rDen col % 65536) + 1501958550191877961370386 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r103 col / rDen col % 65536) + 1089965278148329447690144 * (r593 col / rDen col % 65536) + 1182877128228981191006824 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r113 col / rDen col % 65536) + 1027619100964360278125395 * (r603 col / rDen col % 65536) + 1349522587635171336612084 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r123 col / rDen col % 65536) + 1250624718257285698047311 * (r613 col / rDen col % 65536) + 1243110764020540450828106 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r133 col / rDen col % 65536) + 1253937263161557100110828 * (r623 col / rDen col % 65536) + 1291648989122490727114432 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r143 col / rDen col % 65536) + 1274999287982477342393260 * (r633 col / rDen col % 65536) + 1163031444992853801981142 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r153 col / rDen col % 65536) + 1244163827106114915222247 * (r643 col / rDen col % 65536) + 1154003832709111632682858 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r163 col / rDen col % 65536) + 1240521106428724318173796 * (r653 col / rDen col % 65536) + 1280103395696175736086916 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r173 col / rDen col % 65536) + 1168461148734936131771316 * (r663 col / rDen col % 65536) + 1190188668597762562349041 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r183 col / rDen col % 65536) + 1181627343976501873454441 * (r673 col / rDen col % 65536) + 1244931126539825238615409 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r193 col / rDen col % 65536) + 1210909665370258520366216 * (r683 col / rDen col % 65536) + 1206026553878328316762074 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r203 col / rDen col % 65536) + 832566570158170992643654 * (r693 col / rDen col % 65536) + 1228693892414980682221807 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r213 col / rDen col % 65536) + 1198590579738849091982245 * (r703 col / rDen col % 65536) + 1221005632554775677581128 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r223 col / rDen col % 65536) + 1204402666986684113114156 * (r713 col / rDen col % 65536) + 1217528842109614504562082 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r233 col / rDen col % 65536) + 1197425582525507919976478 * (r723 col / rDen col % 65536) + 1221575957570883497169509 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r243 col / rDen col % 65536) + 1154402084120300460001489 * (r733 col / rDen col % 65536) + 1142013000980875748268232 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r253 col / rDen col % 65536) + 1078979418029291748346984 * (r743 col / rDen col % 65536) + 1303137697890373665711952 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r263 col / rDen col % 65536) + 1321558139322125677643731 * (r753 col / rDen col % 65536) + 1054894555285380294341602 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r273 col / rDen col % 65536) + 1191041390847245842193045 * (r763 col / rDen col % 65536) + 1263694697534855386241012 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r283 col / rDen col % 65536) + 1107436249817027541237667 * (r773 col / rDen col % 65536) + 1186667094106290096859672 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r293 col / rDen col % 65536) + 759631940438488661098292 * (r783 col / rDen col % 65536) + 1171172982788168589804740 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r303 col / rDen col % 65536) + 1222949543139952867681816 * (r793 col / rDen col % 65536) + 1193531148556826723472127 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r313 col / rDen col % 65536) + 1114282551596377397393468 * (r803 col / rDen col % 65536) + 1208368078579548022001708 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r323 col / rDen col % 65536) + 1189154007760797401119906 * (r813 col / rDen col % 65536) + 1197371726114586724706116 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r333 col / rDen col % 65536) + 1184731963645671887392876 * (r823 col / rDen col % 65536) + 1210517801079964008854467 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r343 col / rDen col % 65536) + 1116991582786726104949088 * (r833 col / rDen col % 65536) + 1188288544649042922946817 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r353 col / rDen col % 65536) + 1165548757277444234990406 * (r843 col / rDen col % 65536) + 1159784242413879531714563 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r363 col / rDen col % 65536) + 1169090813715545512631964 * (r853 col / rDen col % 65536) + 1149515561984398047059292 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r373 col / rDen col % 65536) + 1165746823862764603304331 * (r863 col / rDen col % 65536) + 1135420609507236234431476 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r383 col / rDen col % 65536) + 1220830931372113450484351 * (r873 col / rDen col % 65536) + 1244484875896782897139165 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r393 col / rDen col % 65536) + 1195916324169323571116502 * (r883 col / rDen col % 65536) + 1223580606331924808286354 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r403 col / rDen col % 65536) + 1112619830564216446364101 * (r893 col / rDen col % 65536) + 1023174694879919113552526 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r413 col / rDen col % 65536) + 1260533927103992365485220 * (r903 col / rDen col % 65536) + 1196382380831673327823821 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r423 col / rDen col % 65536) + 1199963837951329738033791 * (r913 col / rDen col % 65536) + 1219511132223077865028301 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r433 col / rDen col % 65536) + 1200989174006959637123664 * (r923 col / rDen col % 65536) + 1158371853578515411357752 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r443 col / rDen col % 65536) + 1164661195691660466672358 * (r933 col / rDen col % 65536) + 1158690890354557446542587 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r453 col / rDen col % 65536) + 1154403702797707263729811 * (r943 col / rDen col % 65536) + 1146095399261744697527815 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r463 col / rDen col % 65536) + 850263442868338987234176 * (r953 col / rDen col % 65536) + 961148739983972097064618 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r473 col / rDen col % 65536) + 1217014897019379335845600 * (r963 col / rDen col % 65536) + 1170654410478552188231272 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r483 col / rDen col % 65536) + 1144199363258127380851762 * (r973 col / rDen col % 65536) + 1098571217418912426737934 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176701286950657985947867505 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_332 (col : Nat) : specialized332 col = jrNat 332 col := by
  rfl

def alphaSpecial332 (b : Nat) : Nat :=
  sumNat (fun j => (specialized332 (20*b+j) - if 332 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_332 (b : Nat) : alphaPart 332 b = alphaSpecial332 b := by
  unfold alphaPart alphaSpecial332
  simp only [specialized_correct_332]

theorem alpha_part_332_0 : alphaPart 332 0 = 6659077263240065217481916 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_1 : alphaPart 332 1 = 7772989158446911131999328 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_2 : alphaPart 332 2 = 6219163254620241223578766 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_3 : alphaPart 332 3 = 6124926202055485644297966 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_4 : alphaPart 332 4 = 4656843241949926525456946 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_5 : alphaPart 332 5 = 5707407303829439377672643 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_6 : alphaPart 332 6 = 6496981762757858743371987 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_7 : alphaPart 332 7 = 6326151265208322518849687 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_8 : alphaPart 332 8 = 7246073061153968716386104 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_9 : alphaPart 332 9 = 5398480570377881027608791 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_10 : alphaPart 332 10 = 4669824160622592434450694 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_11 : alphaPart 332 11 = 5520853906198090843412512 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_12 : alphaPart 332 12 = 7708040609747868308269869 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_13 : alphaPart 332 13 = 5572959821654174080805529 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_14 : alphaPart 332 14 = 4404234464785591896780123 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_15 : alphaPart 332 15 = 5159091476852870268126025 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_16 : alphaPart 332 16 = 6033084271779730822713653 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_17 : alphaPart 332 17 = 6672735761715310776584592 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_18 : alphaPart 332 18 = 6389184437079395143554519 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_19 : alphaPart 332 19 = 7753507206369659054341189 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_20 : alphaPart 332 20 = 5531579195558289489468590 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_21 : alphaPart 332 21 = 5606893009837089837280623 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_22 : alphaPart 332 22 = 7705518708463732486826262 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_23 : alphaPart 332 23 = 6613467873574737189086769 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_24 : alphaPart 332 24 = 6874747691544689354473235 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_25 : alphaPart 332 25 = 7445318060964453825136571 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_26 : alphaPart 332 26 = 6988448936932321039165577 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_27 : alphaPart 332 27 = 5104333729598814997195751 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_28 : alphaPart 332 28 = 4559053249257880469449258 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_29 : alphaPart 332 29 = 5924134525647579848791514 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_30 : alphaPart 332 30 = 6460603067377792866719404 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_31 : alphaPart 332 31 = 5062956027522633787567124 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_32 : alphaPart 332 32 = 6080519360375200206274680 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_33 : alphaPart 332 33 = 7319705908439358976161940 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_34 : alphaPart 332 34 = 7055763782842740308444068 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_35 : alphaPart 332 35 = 5946005433690336985444561 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_36 : alphaPart 332 36 = 5847884393395813062333024 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_37 : alphaPart 332 37 = 7016759458126305235541147 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_38 : alphaPart 332 38 = 7449648653797735267376139 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_39 : alphaPart 332 39 = 7463763041891791142060518 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_40 : alphaPart 332 40 = 7445644082358583624510150 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_41 : alphaPart 332 41 = 5685937756986111393371354 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_42 : alphaPart 332 42 = 5993084092928274007817448 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_43 : alphaPart 332 43 = 6703267014580375021564249 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_44 : alphaPart 332 44 = 6444894565840247747290818 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_45 : alphaPart 332 45 = 6457290439743078060058653 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_46 : alphaPart 332 46 = 4644216310880584257289759 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_47 : alphaPart 332 47 = 5220773450413839135631201 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_48 : alphaPart 332 48 = 4221094754976305497993274 := by
  rw [alpha_special_eq_332]
  decide +kernel
theorem alpha_part_332_49 : alphaPart 332 49 = 5585531806217750108402810 := by
  rw [alpha_special_eq_332]
  decide +kernel

def alphaValues332 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6659077263240065217481916 else (if b < 2 then 7772989158446911131999328 else 6219163254620241223578766)) else (if b < 4 then 6124926202055485644297966 else (if b < 5 then 4656843241949926525456946 else 5707407303829439377672643))) else (if b < 9 then (if b < 7 then 6496981762757858743371987 else (if b < 8 then 6326151265208322518849687 else 7246073061153968716386104)) else (if b < 10 then 5398480570377881027608791 else (if b < 11 then 4669824160622592434450694 else 5520853906198090843412512)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7708040609747868308269869 else (if b < 14 then 5572959821654174080805529 else 4404234464785591896780123)) else (if b < 16 then 5159091476852870268126025 else (if b < 17 then 6033084271779730822713653 else 6672735761715310776584592))) else (if b < 21 then (if b < 19 then 6389184437079395143554519 else (if b < 20 then 7753507206369659054341189 else 5531579195558289489468590)) else (if b < 23 then (if b < 22 then 5606893009837089837280623 else 7705518708463732486826262) else (if b < 24 then 6613467873574737189086769 else 6874747691544689354473235))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7445318060964453825136571 else (if b < 27 then 6988448936932321039165577 else 5104333729598814997195751)) else (if b < 29 then 4559053249257880469449258 else (if b < 30 then 5924134525647579848791514 else 6460603067377792866719404))) else (if b < 34 then (if b < 32 then 5062956027522633787567124 else (if b < 33 then 6080519360375200206274680 else 7319705908439358976161940)) else (if b < 35 then 7055763782842740308444068 else (if b < 36 then 5946005433690336985444561 else 5847884393395813062333024)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7016759458126305235541147 else (if b < 39 then 7449648653797735267376139 else 7463763041891791142060518)) else (if b < 41 then 7445644082358583624510150 else (if b < 42 then 5685937756986111393371354 else 5993084092928274007817448))) else (if b < 46 then (if b < 44 then 6703267014580375021564249 else (if b < 45 then 6444894565840247747290818 else 6457290439743078060058653)) else (if b < 48 then (if b < 47 then 4644216310880584257289759 else 5220773450413839135631201) else (if b < 49 then 4221094754976305497993274 else 5585531806217750108402810))))))

theorem alpha_row_332 : alphaRow 332 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 332 380000000000000000000000000 alphaValues332
  · intro b
    fin_cases b
    · exact alpha_part_332_0
    · exact alpha_part_332_1
    · exact alpha_part_332_2
    · exact alpha_part_332_3
    · exact alpha_part_332_4
    · exact alpha_part_332_5
    · exact alpha_part_332_6
    · exact alpha_part_332_7
    · exact alpha_part_332_8
    · exact alpha_part_332_9
    · exact alpha_part_332_10
    · exact alpha_part_332_11
    · exact alpha_part_332_12
    · exact alpha_part_332_13
    · exact alpha_part_332_14
    · exact alpha_part_332_15
    · exact alpha_part_332_16
    · exact alpha_part_332_17
    · exact alpha_part_332_18
    · exact alpha_part_332_19
    · exact alpha_part_332_20
    · exact alpha_part_332_21
    · exact alpha_part_332_22
    · exact alpha_part_332_23
    · exact alpha_part_332_24
    · exact alpha_part_332_25
    · exact alpha_part_332_26
    · exact alpha_part_332_27
    · exact alpha_part_332_28
    · exact alpha_part_332_29
    · exact alpha_part_332_30
    · exact alpha_part_332_31
    · exact alpha_part_332_32
    · exact alpha_part_332_33
    · exact alpha_part_332_34
    · exact alpha_part_332_35
    · exact alpha_part_332_36
    · exact alpha_part_332_37
    · exact alpha_part_332_38
    · exact alpha_part_332_39
    · exact alpha_part_332_40
    · exact alpha_part_332_41
    · exact alpha_part_332_42
    · exact alpha_part_332_43
    · exact alpha_part_332_44
    · exact alpha_part_332_45
    · exact alpha_part_332_46
    · exact alpha_part_332_47
    · exact alpha_part_332_48
    · exact alpha_part_332_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
