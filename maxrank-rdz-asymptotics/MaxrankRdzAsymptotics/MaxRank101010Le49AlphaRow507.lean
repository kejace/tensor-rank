module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized507 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r5 col / rDen col % 65536) + 1142759785182944097500728 * (r490 col / rDen col % 65536) + 1355748087170380292972606 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r15 col / rDen col % 65536) + 1199007379749361814605404 * (r500 col / rDen col % 65536) + 1245276757604645395004728 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r25 col / rDen col % 65536) + 1134724544639030290898481 * (r510 col / rDen col % 65536) + 1263568773035580248775709 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r35 col / rDen col % 65536) + 1206304553197477867916092 * (r520 col / rDen col % 65536) + 1191375605801837309650915 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r45 col / rDen col % 65536) + 1248035775755404951570828 * (r530 col / rDen col % 65536) + 1142683610535535732627603 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r55 col / rDen col % 65536) + 1301094466605337769184496 * (r540 col / rDen col % 65536) + 1090969168380341231431936 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r65 col / rDen col % 65536) + 1078838398243727576649701 * (r550 col / rDen col % 65536) + 1284451352815609056541639 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r75 col / rDen col % 65536) + 1429992046937367809578176 * (r560 col / rDen col % 65536) + 1039475228527000985339776 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r85 col / rDen col % 65536) + 1185416213085943357087336 * (r570 col / rDen col % 65536) + 1087180693051003175869600 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r95 col / rDen col % 65536) + 1208524913671808396555281 * (r580 col / rDen col % 65536) + 1207311516478896476551891 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r105 col / rDen col % 65536) + 1251518600385402178873936 * (r590 col / rDen col % 65536) + 1251509586314912564934576 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r115 col / rDen col % 65536) + 921806900556026883220873 * (r600 col / rDen col % 65536) + 1263433031714525580671500 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r125 col / rDen col % 65536) + 1186177405467447955376644 * (r610 col / rDen col % 65536) + 1199731397689205601361257 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r135 col / rDen col % 65536) + 1232979425038087446259118 * (r620 col / rDen col % 65536) + 1399723002441274156343745 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r145 col / rDen col % 65536) + 1291698863262589983419387 * (r630 col / rDen col % 65536) + 1246072564521319330067356 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r155 col / rDen col % 65536) + 1283669217584524803725832 * (r640 col / rDen col % 65536) + 813419239811981293390272 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r165 col / rDen col % 65536) + 1342566884449456536875264 * (r650 col / rDen col % 65536) + 1136080405946402461566920 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r175 col / rDen col % 65536) + 1218363537095799613290364 * (r660 col / rDen col % 65536) + 1221195336286275279252544 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r185 col / rDen col % 65536) + 1003756304063288676860782 * (r670 col / rDen col % 65536) + 1146693826864620610501328 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r195 col / rDen col % 65536) + 1223074570837185615411720 * (r680 col / rDen col % 65536) + 1206662518875314480553928 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r205 col / rDen col % 65536) + 1207516252724046253246648 * (r690 col / rDen col % 65536) + 1209243624581318994172948 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r215 col / rDen col % 65536) + 1388072598697962874704820 * (r700 col / rDen col % 65536) + 1395875725407062506481800 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r225 col / rDen col % 65536) + 1201596641874489778074792 * (r710 col / rDen col % 65536) + 1198570581482907443066330 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r235 col / rDen col % 65536) + 1097856418832029094023474 * (r720 col / rDen col % 65536) + 1188601093608369737002622 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r245 col / rDen col % 65536) + 1022792972088923145636156 * (r730 col / rDen col % 65536) + 1257675726860441588012076 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r255 col / rDen col % 65536) + 1253454453596796850523317 * (r740 col / rDen col % 65536) + 1377745452349040538346090 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r265 col / rDen col % 65536) + 1208671251243639828666880 * (r750 col / rDen col % 65536) + 1208361725373249039654502 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r275 col / rDen col % 65536) + 1123514009157667734759538 * (r760 col / rDen col % 65536) + 1227367256261360055869010 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r285 col / rDen col % 65536) + 1199223369686875761634785 * (r770 col / rDen col % 65536) + 1267363212098762114998394 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r295 col / rDen col % 65536) + 1159649484325710031020308 * (r780 col / rDen col % 65536) + 1206053556488648449646544 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r305 col / rDen col % 65536) + 1206139560378206802672814 * (r790 col / rDen col % 65536) + 1210498232377859633793397 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r315 col / rDen col % 65536) + 1200079663087288149662422 * (r800 col / rDen col % 65536) + 1107361830016465341771730 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r325 col / rDen col % 65536) + 1187584303585755855744351 * (r810 col / rDen col % 65536) + 1200604728688709348699484 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r335 col / rDen col % 65536) + 1190451334125532834273160 * (r820 col / rDen col % 65536) + 1195118077948830287129944 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r345 col / rDen col % 65536) + 1215589225168695422367534 * (r830 col / rDen col % 65536) + 1110162693345828484076224 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r355 col / rDen col % 65536) + 1130173727169166789633616 * (r840 col / rDen col % 65536) + 1304302562772797595611156 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r365 col / rDen col % 65536) + 1184667522303232614413084 * (r850 col / rDen col % 65536) + 1216616295099576229061552 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r375 col / rDen col % 65536) + 1084449379458183165410899 * (r860 col / rDen col % 65536) + 1249828352513495944383899 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r385 col / rDen col % 65536) + 1169918647488090881545326 * (r870 col / rDen col % 65536) + 1283056719461247496560838 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r395 col / rDen col % 65536) + 1272795676996997843611519 * (r880 col / rDen col % 65536) + 1309112747947331013912424 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r405 col / rDen col % 65536) + 1250755050521244301601396 * (r890 col / rDen col % 65536) + 1145526641393699106597026 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r415 col / rDen col % 65536) + 1168949940558966222439701 * (r900 col / rDen col % 65536) + 1263908061787781356660372 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r425 col / rDen col % 65536) + 1376009519933102084666616 * (r910 col / rDen col % 65536) + 1375614719582622409133346 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r435 col / rDen col % 65536) + 1267732839782713661748623 * (r920 col / rDen col % 65536) + 1350586954157976972681209 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r445 col / rDen col % 65536) + 1208582120697838537171108 * (r930 col / rDen col % 65536) + 1209489087929136402971224 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r455 col / rDen col % 65536) + 1211540290669488315570221 * (r940 col / rDen col % 65536) + 1205806439818624423013682 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r465 col / rDen col % 65536) + 1197835183758120955880743 * (r950 col / rDen col % 65536) + 1211681223826221217526965 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r475 col / rDen col % 65536) + 1095076923132736818673686 * (r960 col / rDen col % 65536) + 1001365459232650413410596 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r485 col / rDen col % 65536) + 982390145053590301172706 * (r970 col / rDen col % 65536) + 800497676602288320499496 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177332464053681571518053268 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_507 (col : Nat) : specialized507 col = jrNat 507 col := by
  rfl

def alphaSpecial507 (b : Nat) : Nat :=
  sumNat (fun j => (specialized507 (20*b+j) - if 507 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_507 (b : Nat) : alphaPart 507 b = alphaSpecial507 b := by
  unfold alphaPart alphaSpecial507
  simp only [specialized_correct_507]

theorem alpha_part_507_0 : alphaPart 507 0 = 5836783199969911721436187 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_1 : alphaPart 507 1 = 5274262329194079131485775 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_2 : alphaPart 507 2 = 6285158407796541967982990 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_3 : alphaPart 507 3 = 6065574961722847646299255 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_4 : alphaPart 507 4 = 6036683758001022171111015 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_5 : alphaPart 507 5 = 6162471970599617602225782 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_6 : alphaPart 507 6 = 5161630713712224101116758 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_7 : alphaPart 507 7 = 7014515269351080377269273 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_8 : alphaPart 507 8 = 6960489263214280267927285 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_9 : alphaPart 507 9 = 4655303053948584889155360 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_10 : alphaPart 507 10 = 6761479854529373135073593 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_11 : alphaPart 507 11 = 4860498343649358740774144 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_12 : alphaPart 507 12 = 6165634664309186868005222 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_13 : alphaPart 507 13 = 6111634505446014420165747 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_14 : alphaPart 507 14 = 7148650732607917979903035 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_15 : alphaPart 507 15 = 5717573944897212803739540 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_16 : alphaPart 507 16 = 6085840119255439778598431 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_17 : alphaPart 507 17 = 5464826451522305500997364 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_18 : alphaPart 507 18 = 6740979882169541525857846 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_19 : alphaPart 507 19 = 5544632555397418235305959 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_20 : alphaPart 507 20 = 6363735066819067302405659 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_21 : alphaPart 507 21 = 5717263162270917871814480 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_22 : alphaPart 507 22 = 5234708097154540163898034 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_23 : alphaPart 507 23 = 6530319318903974304130112 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_24 : alphaPart 507 24 = 7217040428018600362636004 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_25 : alphaPart 507 25 = 6654936114004128709882822 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_26 : alphaPart 507 26 = 6734793554338510586639752 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_27 : alphaPart 507 27 = 5934737863956726610977582 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_28 : alphaPart 507 28 = 6218590269974642706254591 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_29 : alphaPart 507 29 = 6031262161379418104957666 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_30 : alphaPart 507 30 = 5743413000547486256315892 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_31 : alphaPart 507 31 = 7163052078768778791014710 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_32 : alphaPart 507 32 = 3439548049657208309690317 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_33 : alphaPart 507 33 = 5631182806871379831496219 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_34 : alphaPart 507 34 = 6650286839611616146411404 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_35 : alphaPart 507 35 = 5781890079540431652161243 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_36 : alphaPart 507 36 = 6492306914076220220002537 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_37 : alphaPart 507 37 = 6452200458671778070824295 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_38 : alphaPart 507 38 = 7828333662298491007483729 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_39 : alphaPart 507 39 = 6171892927601829385746400 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_40 : alphaPart 507 40 = 5554204072095264346031854 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_41 : alphaPart 507 41 = 6178462740701189264285926 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_42 : alphaPart 507 42 = 4793527065928076298728326 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_43 : alphaPart 507 43 = 7043539344129373450772176 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_44 : alphaPart 507 44 = 6805776831107611590622160 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_45 : alphaPart 507 45 = 6303333123652313571139793 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_46 : alphaPart 507 46 = 4973492933757505374313452 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_47 : alphaPart 507 47 = 5813744886902022331358757 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_48 : alphaPart 507 48 = 6046019932092792505033485 := by
  rw [alpha_special_eq_507]
  decide +kernel
theorem alpha_part_507_49 : alphaPart 507 49 = 5502179048618463996116728 := by
  rw [alpha_special_eq_507]
  decide +kernel

def alphaValues507 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5836783199969911721436187 else (if b < 2 then 5274262329194079131485775 else 6285158407796541967982990)) else (if b < 4 then 6065574961722847646299255 else (if b < 5 then 6036683758001022171111015 else 6162471970599617602225782))) else (if b < 9 then (if b < 7 then 5161630713712224101116758 else (if b < 8 then 7014515269351080377269273 else 6960489263214280267927285)) else (if b < 10 then 4655303053948584889155360 else (if b < 11 then 6761479854529373135073593 else 4860498343649358740774144)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6165634664309186868005222 else (if b < 14 then 6111634505446014420165747 else 7148650732607917979903035)) else (if b < 16 then 5717573944897212803739540 else (if b < 17 then 6085840119255439778598431 else 5464826451522305500997364))) else (if b < 21 then (if b < 19 then 6740979882169541525857846 else (if b < 20 then 5544632555397418235305959 else 6363735066819067302405659)) else (if b < 23 then (if b < 22 then 5717263162270917871814480 else 5234708097154540163898034) else (if b < 24 then 6530319318903974304130112 else 7217040428018600362636004))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6654936114004128709882822 else (if b < 27 then 6734793554338510586639752 else 5934737863956726610977582)) else (if b < 29 then 6218590269974642706254591 else (if b < 30 then 6031262161379418104957666 else 5743413000547486256315892))) else (if b < 34 then (if b < 32 then 7163052078768778791014710 else (if b < 33 then 3439548049657208309690317 else 5631182806871379831496219)) else (if b < 35 then 6650286839611616146411404 else (if b < 36 then 5781890079540431652161243 else 6492306914076220220002537)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6452200458671778070824295 else (if b < 39 then 7828333662298491007483729 else 6171892927601829385746400)) else (if b < 41 then 5554204072095264346031854 else (if b < 42 then 6178462740701189264285926 else 4793527065928076298728326))) else (if b < 46 then (if b < 44 then 7043539344129373450772176 else (if b < 45 then 6805776831107611590622160 else 6303333123652313571139793)) else (if b < 48 then (if b < 47 then 4973492933757505374313452 else 5813744886902022331358757) else (if b < 49 then 6046019932092792505033485 else 5502179048618463996116728))))))

theorem alpha_row_507 : alphaRow 507 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 507 380000000000000000000000000 alphaValues507
  · intro b
    fin_cases b
    · exact alpha_part_507_0
    · exact alpha_part_507_1
    · exact alpha_part_507_2
    · exact alpha_part_507_3
    · exact alpha_part_507_4
    · exact alpha_part_507_5
    · exact alpha_part_507_6
    · exact alpha_part_507_7
    · exact alpha_part_507_8
    · exact alpha_part_507_9
    · exact alpha_part_507_10
    · exact alpha_part_507_11
    · exact alpha_part_507_12
    · exact alpha_part_507_13
    · exact alpha_part_507_14
    · exact alpha_part_507_15
    · exact alpha_part_507_16
    · exact alpha_part_507_17
    · exact alpha_part_507_18
    · exact alpha_part_507_19
    · exact alpha_part_507_20
    · exact alpha_part_507_21
    · exact alpha_part_507_22
    · exact alpha_part_507_23
    · exact alpha_part_507_24
    · exact alpha_part_507_25
    · exact alpha_part_507_26
    · exact alpha_part_507_27
    · exact alpha_part_507_28
    · exact alpha_part_507_29
    · exact alpha_part_507_30
    · exact alpha_part_507_31
    · exact alpha_part_507_32
    · exact alpha_part_507_33
    · exact alpha_part_507_34
    · exact alpha_part_507_35
    · exact alpha_part_507_36
    · exact alpha_part_507_37
    · exact alpha_part_507_38
    · exact alpha_part_507_39
    · exact alpha_part_507_40
    · exact alpha_part_507_41
    · exact alpha_part_507_42
    · exact alpha_part_507_43
    · exact alpha_part_507_44
    · exact alpha_part_507_45
    · exact alpha_part_507_46
    · exact alpha_part_507_47
    · exact alpha_part_507_48
    · exact alpha_part_507_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
