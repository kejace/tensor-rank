module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized107 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177294668871328796212356493 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_107 (col : Nat) : specialized107 col = jrNat 107 col := by
  rfl

def alphaSpecial107 (b : Nat) : Nat :=
  sumNat (fun j => (specialized107 (20*b+j) - if 107 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_107 (b : Nat) : alphaPart 107 b = alphaSpecial107 b := by
  unfold alphaPart alphaSpecial107
  simp only [specialized_correct_107]

theorem alpha_part_107_0 : alphaPart 107 0 = 5818111507922373979432962 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_1 : alphaPart 107 1 = 5489728064908026896709656 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_2 : alphaPart 107 2 = 6515200428928279252058462 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_3 : alphaPart 107 3 = 4087467686907257737411072 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_4 : alphaPart 107 4 = 4898004620709271082732309 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_5 : alphaPart 107 5 = 5501512689525584526779651 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_6 : alphaPart 107 6 = 4356590063531190611179071 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_7 : alphaPart 107 7 = 6303923528947922635915049 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_8 : alphaPart 107 8 = 5325799617905310605604904 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_9 : alphaPart 107 9 = 4946012173218401260510292 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_10 : alphaPart 107 10 = 4657749680348969151850901 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_11 : alphaPart 107 11 = 5021168097611066340738936 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_12 : alphaPart 107 12 = 5528468003757526319890238 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_13 : alphaPart 107 13 = 5417559653786644863351861 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_14 : alphaPart 107 14 = 5334409478842441492398407 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_15 : alphaPart 107 15 = 5411723487821670403307079 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_16 : alphaPart 107 16 = 4135992968034790781223675 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_17 : alphaPart 107 17 = 4283226337952115474814243 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_18 : alphaPart 107 18 = 4130821132669013746993273 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_19 : alphaPart 107 19 = 4582804980164531597321880 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_20 : alphaPart 107 20 = 5462628737179212687983397 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_21 : alphaPart 107 21 = 6758625857845675348478873 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_22 : alphaPart 107 22 = 6418077109444085405512890 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_23 : alphaPart 107 23 = 4086237239317766549169833 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_24 : alphaPart 107 24 = 5815441766261241276499972 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_25 : alphaPart 107 25 = 5951616828013525202618373 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_26 : alphaPart 107 26 = 3670726442473784864652050 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_27 : alphaPart 107 27 = 5042514406078471358315746 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_28 : alphaPart 107 28 = 5632524145266313035353058 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_29 : alphaPart 107 29 = 5770508237141924522073994 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_30 : alphaPart 107 30 = 6156818163826453694321378 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_31 : alphaPart 107 31 = 5445744720498515462874312 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_32 : alphaPart 107 32 = 4576044350430842657826564 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_33 : alphaPart 107 33 = 4975276018883179952247712 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_34 : alphaPart 107 34 = 5730674316599156380030247 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_35 : alphaPart 107 35 = 4872723685898416140735779 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_36 : alphaPart 107 36 = 5513923635211699839944547 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_37 : alphaPart 107 37 = 4187388909870774832038064 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_38 : alphaPart 107 38 = 7802938191151898235373173 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_39 : alphaPart 107 39 = 4436090984054829666120685 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_40 : alphaPart 107 40 = 5103344735602335022638902 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_41 : alphaPart 107 41 = 4970219150047683498143833 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_42 : alphaPart 107 42 = 5549087538874534776405989 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_43 : alphaPart 107 43 = 5164428682378528556207685 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_44 : alphaPart 107 44 = 6992328872879645272433761 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_45 : alphaPart 107 45 = 6219747299656265208709220 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_46 : alphaPart 107 46 = 6487079519007538715148651 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_47 : alphaPart 107 47 = 5547389880070454085076083 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_48 : alphaPart 107 48 = 4354980537849308752869727 := by
  rw [alpha_special_eq_107]
  decide +kernel
theorem alpha_part_107_49 : alphaPart 107 49 = 4386842531265216504105660 := by
  rw [alpha_special_eq_107]
  decide +kernel

def alphaValues107 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5818111507922373979432962 else (if b < 2 then 5489728064908026896709656 else 6515200428928279252058462)) else (if b < 4 then 4087467686907257737411072 else (if b < 5 then 4898004620709271082732309 else 5501512689525584526779651))) else (if b < 9 then (if b < 7 then 4356590063531190611179071 else (if b < 8 then 6303923528947922635915049 else 5325799617905310605604904)) else (if b < 10 then 4946012173218401260510292 else (if b < 11 then 4657749680348969151850901 else 5021168097611066340738936)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5528468003757526319890238 else (if b < 14 then 5417559653786644863351861 else 5334409478842441492398407)) else (if b < 16 then 5411723487821670403307079 else (if b < 17 then 4135992968034790781223675 else 4283226337952115474814243))) else (if b < 21 then (if b < 19 then 4130821132669013746993273 else (if b < 20 then 4582804980164531597321880 else 5462628737179212687983397)) else (if b < 23 then (if b < 22 then 6758625857845675348478873 else 6418077109444085405512890) else (if b < 24 then 4086237239317766549169833 else 5815441766261241276499972))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5951616828013525202618373 else (if b < 27 then 3670726442473784864652050 else 5042514406078471358315746)) else (if b < 29 then 5632524145266313035353058 else (if b < 30 then 5770508237141924522073994 else 6156818163826453694321378))) else (if b < 34 then (if b < 32 then 5445744720498515462874312 else (if b < 33 then 4576044350430842657826564 else 4975276018883179952247712)) else (if b < 35 then 5730674316599156380030247 else (if b < 36 then 4872723685898416140735779 else 5513923635211699839944547)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4187388909870774832038064 else (if b < 39 then 7802938191151898235373173 else 4436090984054829666120685)) else (if b < 41 then 5103344735602335022638902 else (if b < 42 then 4970219150047683498143833 else 5549087538874534776405989))) else (if b < 46 then (if b < 44 then 5164428682378528556207685 else (if b < 45 then 6992328872879645272433761 else 6219747299656265208709220)) else (if b < 48 then (if b < 47 then 6487079519007538715148651 else 5547389880070454085076083) else (if b < 49 then 4354980537849308752869727 else 4386842531265216504105660))))))

theorem alpha_row_107 : alphaRow 107 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 107 380000000000000000000000000 alphaValues107
  · intro b
    fin_cases b
    · exact alpha_part_107_0
    · exact alpha_part_107_1
    · exact alpha_part_107_2
    · exact alpha_part_107_3
    · exact alpha_part_107_4
    · exact alpha_part_107_5
    · exact alpha_part_107_6
    · exact alpha_part_107_7
    · exact alpha_part_107_8
    · exact alpha_part_107_9
    · exact alpha_part_107_10
    · exact alpha_part_107_11
    · exact alpha_part_107_12
    · exact alpha_part_107_13
    · exact alpha_part_107_14
    · exact alpha_part_107_15
    · exact alpha_part_107_16
    · exact alpha_part_107_17
    · exact alpha_part_107_18
    · exact alpha_part_107_19
    · exact alpha_part_107_20
    · exact alpha_part_107_21
    · exact alpha_part_107_22
    · exact alpha_part_107_23
    · exact alpha_part_107_24
    · exact alpha_part_107_25
    · exact alpha_part_107_26
    · exact alpha_part_107_27
    · exact alpha_part_107_28
    · exact alpha_part_107_29
    · exact alpha_part_107_30
    · exact alpha_part_107_31
    · exact alpha_part_107_32
    · exact alpha_part_107_33
    · exact alpha_part_107_34
    · exact alpha_part_107_35
    · exact alpha_part_107_36
    · exact alpha_part_107_37
    · exact alpha_part_107_38
    · exact alpha_part_107_39
    · exact alpha_part_107_40
    · exact alpha_part_107_41
    · exact alpha_part_107_42
    · exact alpha_part_107_43
    · exact alpha_part_107_44
    · exact alpha_part_107_45
    · exact alpha_part_107_46
    · exact alpha_part_107_47
    · exact alpha_part_107_48
    · exact alpha_part_107_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
