module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized605 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1312144920889693514418026 * (r6 col / rDen col % 65536) + 1107735071549847479664356 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r985 col / rDen col % 65536))) + (1196455924013558113859680 * (r16 col / rDen col % 65536) + 1224452605184427210184640 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r995 col / rDen col % 65536))) + (1146683618582581307299534 * (r26 col / rDen col % 65536) + 1309059813410939889071554 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1005 col / rDen col % 65536))) + (1168615836021307629965314 * (r36 col / rDen col % 65536) + 1325196793363320349512604 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1015 col / rDen col % 65536))) + (1400748904378677666265309 * (r46 col / rDen col % 65536) + 1527880170641438262429916 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1025 col / rDen col % 65536))) + (1273097789584468121860352 * (r56 col / rDen col % 65536) + 1110462162015836956439208 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1035 col / rDen col % 65536))) + (1290377974099839829734118 * (r66 col / rDen col % 65536) + 1163263775051195585448534 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1045 col / rDen col % 65536))) + (1193898253980809596042228 * (r76 col / rDen col % 65536) + 1206999593689484494253532 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1055 col / rDen col % 65536))) + (1218761944758371980667788 * (r86 col / rDen col % 65536) + 1217004208188218564437566 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1065 col / rDen col % 65536))) + (1237499468624335642325515 * (r96 col / rDen col % 65536) + 1250257592640456943173109 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1075 col / rDen col % 65536))) + (1223740033273125138393511 * (r106 col / rDen col % 65536) + 1199113227295353695969326 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1085 col / rDen col % 65536))) + (1202535411011835699384576 * (r116 col / rDen col % 65536) + 1178090617585773736248576 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1095 col / rDen col % 65536))) + (1158987334020322641887021 * (r126 col / rDen col % 65536) + 1077477494890112700910226 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1105 col / rDen col % 65536))) + (911233663085135379869120 * (r136 col / rDen col % 65536) + 965487173182798385757504 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1115 col / rDen col % 65536))) + (1228025057425737848782816 * (r146 col / rDen col % 65536) + 1225359433670787121745800 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1125 col / rDen col % 65536))) + (1363826955122187749995728 * (r156 col / rDen col % 65536) + 1244699312392327015327686 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1135 col / rDen col % 65536))) + (1127948356284214053105266 * (r166 col / rDen col % 65536) + 1127115534839664457009516 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1145 col / rDen col % 65536))) + (1135539395026693156801984 * (r176 col / rDen col % 65536) + 1378374190995382138206928 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1155 col / rDen col % 65536))) + (1270293108589962338783200 * (r186 col / rDen col % 65536) + 1276726589380040304167626 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1165 col / rDen col % 65536))) + (1218568819252306786628716 * (r196 col / rDen col % 65536) + 1213881548240123905047456 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1175 col / rDen col % 65536))) + (1219081607703803881434244 * (r206 col / rDen col % 65536) + 1157605333820048119794470 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1185 col / rDen col % 65536))) + (1073399520344760831572160 * (r216 col / rDen col % 65536) + 1177716093486162652567200 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1195 col / rDen col % 65536))) + (1189977413094423063642242 * (r226 col / rDen col % 65536) + 1210638757036377369679464 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1205 col / rDen col % 65536))) + (1234036146042351561423592 * (r236 col / rDen col % 65536) + 1166224279356045564517864 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1215 col / rDen col % 65536))) + (1181783579671577992960901 * (r246 col / rDen col % 65536) + 1223382464240231979203146 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1225 col / rDen col % 65536))) + (1248131021223461265026562 * (r256 col / rDen col % 65536) + 1167182018973960204406906 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1235 col / rDen col % 65536))) + (985813357012917864809610 * (r266 col / rDen col % 65536) + 1219892913799934599027153 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1245 col / rDen col % 65536))) + (1195679343727873020070226 * (r276 col / rDen col % 65536) + 1216421796219654091153676 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1255 col / rDen col % 65536))) + (1238493497521469159657506 * (r286 col / rDen col % 65536) + 1193487445570341118699291 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1265 col / rDen col % 65536))) + (1213070812201291639539120 * (r296 col / rDen col % 65536) + 1114641872859074513853230 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1275 col / rDen col % 65536))) + (1218745061006764759057516 * (r306 col / rDen col % 65536) + 1213193873696932114311376 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1285 col / rDen col % 65536))) + (1262483727060106513345954 * (r316 col / rDen col % 65536) + 1117191412547222148822415 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1295 col / rDen col % 65536))) + (1218459836744693173819008 * (r326 col / rDen col % 65536) + 1217691866725197760796544 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1305 col / rDen col % 65536))) + (1190170037274292263465124 * (r336 col / rDen col % 65536) + 1276971579500495650202036 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1315 col / rDen col % 65536))) + (1072222786219559141795776 * (r346 col / rDen col % 65536) + 1054268302388965821898726 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1325 col / rDen col % 65536))) + (1162595919671609198480304 * (r356 col / rDen col % 65536) + 1192905401162495571162880 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1335 col / rDen col % 65536))) + (1193738902570186683944800 * (r366 col / rDen col % 65536) + 1152604423462539849259612 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1345 col / rDen col % 65536))) + (1151552698086860686361097 * (r376 col / rDen col % 65536) + 1292855727543363149259316 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1355 col / rDen col % 65536))) + (1099291081357917915878887 * (r386 col / rDen col % 65536) + 1175106377366553784481563 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1365 col / rDen col % 65536))) + (1220605713578829703803008 * (r396 col / rDen col % 65536) + 1211811127980054146246368 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1375 col / rDen col % 65536))) + (1293417085825728073239616 * (r406 col / rDen col % 65536) + 1224044895386830007613280 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1385 col / rDen col % 65536))) + (1127026312902723561135088 * (r416 col / rDen col % 65536) + 1242930994912765400687140 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1395 col / rDen col % 65536))) + (1020288872644857172678965 * (r426 col / rDen col % 65536) + 1119728656205707599251020 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1405 col / rDen col % 65536))) + (1314730960326370165015043 * (r436 col / rDen col % 65536) + 1092074289324159226401156 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1415 col / rDen col % 65536))) + (1373904066352643365226074 * (r446 col / rDen col % 65536) + 1521514431201367604812348 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1425 col / rDen col % 65536))) + (1368862021313273045570554 * (r456 col / rDen col % 65536) + 1238756749429688566766371 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1435 col / rDen col % 65536))) + (1208339534899267611834347 * (r466 col / rDen col % 65536) + 1207499602203152119670636 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1445 col / rDen col % 65536))) + (1474643227910907155090440 * (r476 col / rDen col % 65536) + 992993062870245615246910 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1455 col / rDen col % 65536))) + (1067162619154409878772376 * (r486 col / rDen col % 65536) + 1234016574098674578198636 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177796176574790608191208920 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_605 (col : Nat) : specialized605 col = jrNat 605 col := by
  rfl

def alphaSpecial605 (b : Nat) : Nat :=
  sumNat (fun j => (specialized605 (20*b+j) - if 605 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_605 (b : Nat) : alphaPart 605 b = alphaSpecial605 b := by
  unfold alphaPart alphaSpecial605
  simp only [specialized_correct_605]

theorem alpha_part_605_0 : alphaPart 605 0 = 5545005587814701233609658 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_1 : alphaPart 605 1 = 5650465838220125476161048 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_2 : alphaPart 605 2 = 7326477891410322222494967 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_3 : alphaPart 605 3 = 6027737191992164652338296 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_4 : alphaPart 605 4 = 6038101759732746641416925 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_5 : alphaPart 605 5 = 6039061698568320925425360 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_6 : alphaPart 605 6 = 6209100868035069579195451 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_7 : alphaPart 605 7 = 6262989881994929122538079 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_8 : alphaPart 605 8 = 6313519395164462966870625 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_9 : alphaPart 605 9 = 7449676881481066237698630 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_10 : alphaPart 605 10 = 4596532926140633984541216 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_11 : alphaPart 605 11 = 6869035189762352121690076 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_12 : alphaPart 605 12 = 5941133604541768486698694 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_13 : alphaPart 605 13 = 6600441850780698839866485 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_14 : alphaPart 605 14 = 4450770639260192981379010 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_15 : alphaPart 605 15 = 6052882067916283242533548 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_16 : alphaPart 605 16 = 6728273981731957244865379 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_17 : alphaPart 605 17 = 6710002537598582110695104 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_18 : alphaPart 605 18 = 6808198819454017167162360 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_19 : alphaPart 605 19 = 7369480914892861095390982 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_20 : alphaPart 605 20 = 5532231689412796741916814 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_21 : alphaPart 605 21 = 5823550071619343884619672 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_22 : alphaPart 605 22 = 7644726223015891858921038 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_23 : alphaPart 605 23 = 3929295031986946157229769 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_24 : alphaPart 605 24 = 5052656352537563791453036 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_25 : alphaPart 605 25 = 4902106921787302245282394 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_26 : alphaPart 605 26 = 6209748554899670050610542 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_27 : alphaPart 605 27 = 5601700532519703676372730 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_28 : alphaPart 605 28 = 5954368775187610439931483 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_29 : alphaPart 605 29 = 5443661063150434985780260 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_30 : alphaPart 605 30 = 6860198938843097812772924 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_31 : alphaPart 605 31 = 7082306101097500638561684 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_32 : alphaPart 605 32 = 7132876512776073255441507 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_33 : alphaPart 605 33 = 5695059413949004026414160 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_34 : alphaPart 605 34 = 5056157452161367669270494 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_35 : alphaPart 605 35 = 5664480868106319511541314 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_36 : alphaPart 605 36 = 5350016608648075886885861 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_37 : alphaPart 605 37 = 5738791405073566491187016 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_38 : alphaPart 605 38 = 5585582511971679205463368 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_39 : alphaPart 605 39 = 5918533024313129060959956 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_40 : alphaPart 605 40 = 6426317195366010601758486 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_41 : alphaPart 605 41 = 4761249748059189276432969 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_42 : alphaPart 605 42 = 4776556706373429408919142 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_43 : alphaPart 605 43 = 5203246985930430016886238 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_44 : alphaPart 605 44 = 4435033510785164490620143 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_45 : alphaPart 605 45 = 5613107856149217710938142 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_46 : alphaPart 605 46 = 7145475158654205867805711 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_47 : alphaPart 605 47 = 4649430855328086886434675 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_48 : alphaPart 605 48 = 5662663558789602232989170 := by
  rw [alpha_special_eq_605]
  decide +kernel
theorem alpha_part_605_49 : alphaPart 605 49 = 8739132946706026632193397 := by
  rw [alpha_special_eq_605]
  decide +kernel

def alphaValues605 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5545005587814701233609658 else (if b < 2 then 5650465838220125476161048 else 7326477891410322222494967)) else (if b < 4 then 6027737191992164652338296 else (if b < 5 then 6038101759732746641416925 else 6039061698568320925425360))) else (if b < 9 then (if b < 7 then 6209100868035069579195451 else (if b < 8 then 6262989881994929122538079 else 6313519395164462966870625)) else (if b < 10 then 7449676881481066237698630 else (if b < 11 then 4596532926140633984541216 else 6869035189762352121690076)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5941133604541768486698694 else (if b < 14 then 6600441850780698839866485 else 4450770639260192981379010)) else (if b < 16 then 6052882067916283242533548 else (if b < 17 then 6728273981731957244865379 else 6710002537598582110695104))) else (if b < 21 then (if b < 19 then 6808198819454017167162360 else (if b < 20 then 7369480914892861095390982 else 5532231689412796741916814)) else (if b < 23 then (if b < 22 then 5823550071619343884619672 else 7644726223015891858921038) else (if b < 24 then 3929295031986946157229769 else 5052656352537563791453036))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4902106921787302245282394 else (if b < 27 then 6209748554899670050610542 else 5601700532519703676372730)) else (if b < 29 then 5954368775187610439931483 else (if b < 30 then 5443661063150434985780260 else 6860198938843097812772924))) else (if b < 34 then (if b < 32 then 7082306101097500638561684 else (if b < 33 then 7132876512776073255441507 else 5695059413949004026414160)) else (if b < 35 then 5056157452161367669270494 else (if b < 36 then 5664480868106319511541314 else 5350016608648075886885861)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5738791405073566491187016 else (if b < 39 then 5585582511971679205463368 else 5918533024313129060959956)) else (if b < 41 then 6426317195366010601758486 else (if b < 42 then 4761249748059189276432969 else 4776556706373429408919142))) else (if b < 46 then (if b < 44 then 5203246985930430016886238 else (if b < 45 then 4435033510785164490620143 else 5613107856149217710938142)) else (if b < 48 then (if b < 47 then 7145475158654205867805711 else 4649430855328086886434675) else (if b < 49 then 5662663558789602232989170 else 8739132946706026632193397))))))

theorem alpha_row_605 : alphaRow 605 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 605 380000000000000000000000000 alphaValues605
  · intro b
    fin_cases b
    · exact alpha_part_605_0
    · exact alpha_part_605_1
    · exact alpha_part_605_2
    · exact alpha_part_605_3
    · exact alpha_part_605_4
    · exact alpha_part_605_5
    · exact alpha_part_605_6
    · exact alpha_part_605_7
    · exact alpha_part_605_8
    · exact alpha_part_605_9
    · exact alpha_part_605_10
    · exact alpha_part_605_11
    · exact alpha_part_605_12
    · exact alpha_part_605_13
    · exact alpha_part_605_14
    · exact alpha_part_605_15
    · exact alpha_part_605_16
    · exact alpha_part_605_17
    · exact alpha_part_605_18
    · exact alpha_part_605_19
    · exact alpha_part_605_20
    · exact alpha_part_605_21
    · exact alpha_part_605_22
    · exact alpha_part_605_23
    · exact alpha_part_605_24
    · exact alpha_part_605_25
    · exact alpha_part_605_26
    · exact alpha_part_605_27
    · exact alpha_part_605_28
    · exact alpha_part_605_29
    · exact alpha_part_605_30
    · exact alpha_part_605_31
    · exact alpha_part_605_32
    · exact alpha_part_605_33
    · exact alpha_part_605_34
    · exact alpha_part_605_35
    · exact alpha_part_605_36
    · exact alpha_part_605_37
    · exact alpha_part_605_38
    · exact alpha_part_605_39
    · exact alpha_part_605_40
    · exact alpha_part_605_41
    · exact alpha_part_605_42
    · exact alpha_part_605_43
    · exact alpha_part_605_44
    · exact alpha_part_605_45
    · exact alpha_part_605_46
    · exact alpha_part_605_47
    · exact alpha_part_605_48
    · exact alpha_part_605_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
