module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized7 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r0 col / rDen col % 65536) + 1144956968264942947268584 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r10 col / rDen col % 65536) + 1232642298176386367831936 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r20 col / rDen col % 65536) + 1235420858501757067668056 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r30 col / rDen col % 65536) + 1222104572696917066029112 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r40 col / rDen col % 65536) + 1273665824775965780585856 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r50 col / rDen col % 65536) + 1263610346058345987950692 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r60 col / rDen col % 65536) + 1341348208727040008051151 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r70 col / rDen col % 65536) + 1105741909763017234051936 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r80 col / rDen col % 65536) + 1178832838275303522585106 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r90 col / rDen col % 65536) + 1200716071509131703282504 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r100 col / rDen col % 65536) + 1189625343557649816984898 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r110 col / rDen col % 65536) + 1087039019374961517931585 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r120 col / rDen col % 65536) + 1076444133723026634506980 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r130 col / rDen col % 65536) + 1232478797956443359820920 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r140 col / rDen col % 65536) + 1209202528372719114431278 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r150 col / rDen col % 65536) + 1224801743726819275476696 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r160 col / rDen col % 65536) + 1146684550773347556237056 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r170 col / rDen col % 65536) + 1271857424490166789644160 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r180 col / rDen col % 65536) + 1599880781034056611782364 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r190 col / rDen col % 65536) + 1203625120976408371702024 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r200 col / rDen col % 65536) + 1290643544524235716298092 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r210 col / rDen col % 65536) + 1091884548088884090486696 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r220 col / rDen col % 65536) + 1183911021321918943782164 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r230 col / rDen col % 65536) + 1161550550590276865374546 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r240 col / rDen col % 65536) + 1306117495675773322132752 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r250 col / rDen col % 65536) + 1186542975506337424700629 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r260 col / rDen col % 65536) + 1183595439606355160817664 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r270 col / rDen col % 65536) + 1219315805083177011075526 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r280 col / rDen col % 65536) + 1210160625140238391571613 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r290 col / rDen col % 65536) + 1098981859450995640852238 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r300 col / rDen col % 65536) + 1230881306951700664296734 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r310 col / rDen col % 65536) + 1203777359270289720880858 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r320 col / rDen col % 65536) + 1145445260418568469538426 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r330 col / rDen col % 65536) + 1312938368875440236027004 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r340 col / rDen col % 65536) + 1208603336045548073838453 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r350 col / rDen col % 65536) + 1183917981483415289433824 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r360 col / rDen col % 65536) + 1094936770380000485940102 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r370 col / rDen col % 65536) + 1524550113614098389119701 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r380 col / rDen col % 65536) + 1180118439357155173539251 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r390 col / rDen col % 65536) + 1287523344608126382460504 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r400 col / rDen col % 65536) + 1180461225450483327221684 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r410 col / rDen col % 65536) + 1183519023894443957001676 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r420 col / rDen col % 65536) + 989694464022463018846120 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r430 col / rDen col % 65536) + 1197744975149425123199406 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r440 col / rDen col % 65536) + 1259756160852185756100733 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r450 col / rDen col % 65536) + 1294349492612433647000636 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r460 col / rDen col % 65536) + 1300815618982978962115796 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r470 col / rDen col % 65536) + 1098278904513333649544318 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r480 col / rDen col % 65536) + 1126983485038853108997551 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177394245331377026538728882 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_7 (col : Nat) : specialized7 col = jrNat 7 col := by
  rfl

def alphaSpecial7 (b : Nat) : Nat :=
  sumNat (fun j => (specialized7 (20*b+j) - if 7 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_7 (b : Nat) : alphaPart 7 b = alphaSpecial7 b := by
  unfold alphaPart alphaSpecial7
  simp only [specialized_correct_7]

theorem alpha_part_7_0 : alphaPart 7 0 = 6152193524188511545534135 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_1 : alphaPart 7 1 = 3997414695573590004465409 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_2 : alphaPart 7 2 = 5550041830045331594574803 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_3 : alphaPart 7 3 = 4167033018856696903793974 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_4 : alphaPart 7 4 = 4384229299508206631868547 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_5 : alphaPart 7 5 = 6237134327185003230670585 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_6 : alphaPart 7 6 = 5427541301817271200681481 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_7 : alphaPart 7 7 = 7097721021608306511895680 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_8 : alphaPart 7 8 = 5310010695011465627635074 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_9 : alphaPart 7 9 = 8395607580459036334434562 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_10 : alphaPart 7 10 = 5918823800750341749328451 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_11 : alphaPart 7 11 = 6396705553474096233204721 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_12 : alphaPart 7 12 = 6233501162655562367513404 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_13 : alphaPart 7 13 = 4825559034538006795777887 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_14 : alphaPart 7 14 = 4668606463430756098277939 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_15 : alphaPart 7 15 = 4532567261589670976935858 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_16 : alphaPart 7 16 = 4136353590020413452079359 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_17 : alphaPart 7 17 = 5421204108326669757998334 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_18 : alphaPart 7 18 = 5598930020938845354465939 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_19 : alphaPart 7 19 = 5834486519560058955410506 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_20 : alphaPart 7 20 = 6013350256060082167450224 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_21 : alphaPart 7 21 = 5470335357841863283579791 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_22 : alphaPart 7 22 = 3572772856965438469948114 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_23 : alphaPart 7 23 = 4186819095565705303928272 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_24 : alphaPart 7 24 = 5295990198842450985737005 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_25 : alphaPart 7 25 = 4744609025893540229541523 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_26 : alphaPart 7 26 = 4353255530663461179749442 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_27 : alphaPart 7 27 = 6256483573518382309541914 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_28 : alphaPart 7 28 = 5380740218203855931394025 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_29 : alphaPart 7 29 = 4947982756249650360999361 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_30 : alphaPart 7 30 = 5608347338235082489389409 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_31 : alphaPart 7 31 = 5557219582423298368668652 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_32 : alphaPart 7 32 = 6690221583489924350086027 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_33 : alphaPart 7 33 = 5274412433287036666949164 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_34 : alphaPart 7 34 = 3773101866992514969937396 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_35 : alphaPart 7 35 = 5584954939881498094012414 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_36 : alphaPart 7 36 = 4833152700281818912149107 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_37 : alphaPart 7 37 = 4403347915992518189097405 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_38 : alphaPart 7 38 = 5192078335446123323105315 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_39 : alphaPart 7 39 = 7912108893707996643399424 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_40 : alphaPart 7 40 = 3614092514750638473699597 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_41 : alphaPart 7 41 = 5157263838019687059073803 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_42 : alphaPart 7 42 = 6578949720524032311119796 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_43 : alphaPart 7 43 = 4705435296853008312184208 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_44 : alphaPart 7 44 = 5056285667993108861457876 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_45 : alphaPart 7 45 = 5423499178038866809900790 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_46 : alphaPart 7 46 = 6415794866498336455272098 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_47 : alphaPart 7 47 = 4946386001412967803919092 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_48 : alphaPart 7 48 = 4953748008092850663586778 := by
  rw [alpha_special_eq_7]
  decide +kernel
theorem alpha_part_7_49 : alphaPart 7 49 = 4544805966215367533710159 := by
  rw [alpha_special_eq_7]
  decide +kernel

def alphaValues7 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6152193524188511545534135 else (if b < 2 then 3997414695573590004465409 else 5550041830045331594574803)) else (if b < 4 then 4167033018856696903793974 else (if b < 5 then 4384229299508206631868547 else 6237134327185003230670585))) else (if b < 9 then (if b < 7 then 5427541301817271200681481 else (if b < 8 then 7097721021608306511895680 else 5310010695011465627635074)) else (if b < 10 then 8395607580459036334434562 else (if b < 11 then 5918823800750341749328451 else 6396705553474096233204721)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6233501162655562367513404 else (if b < 14 then 4825559034538006795777887 else 4668606463430756098277939)) else (if b < 16 then 4532567261589670976935858 else (if b < 17 then 4136353590020413452079359 else 5421204108326669757998334))) else (if b < 21 then (if b < 19 then 5598930020938845354465939 else (if b < 20 then 5834486519560058955410506 else 6013350256060082167450224)) else (if b < 23 then (if b < 22 then 5470335357841863283579791 else 3572772856965438469948114) else (if b < 24 then 4186819095565705303928272 else 5295990198842450985737005))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4744609025893540229541523 else (if b < 27 then 4353255530663461179749442 else 6256483573518382309541914)) else (if b < 29 then 5380740218203855931394025 else (if b < 30 then 4947982756249650360999361 else 5608347338235082489389409))) else (if b < 34 then (if b < 32 then 5557219582423298368668652 else (if b < 33 then 6690221583489924350086027 else 5274412433287036666949164)) else (if b < 35 then 3773101866992514969937396 else (if b < 36 then 5584954939881498094012414 else 4833152700281818912149107)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4403347915992518189097405 else (if b < 39 then 5192078335446123323105315 else 7912108893707996643399424)) else (if b < 41 then 3614092514750638473699597 else (if b < 42 then 5157263838019687059073803 else 6578949720524032311119796))) else (if b < 46 then (if b < 44 then 4705435296853008312184208 else (if b < 45 then 5056285667993108861457876 else 5423499178038866809900790)) else (if b < 48 then (if b < 47 then 6415794866498336455272098 else 4946386001412967803919092) else (if b < 49 then 4953748008092850663586778 else 4544805966215367533710159))))))

theorem alpha_row_7 : alphaRow 7 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 7 380000000000000000000000000 alphaValues7
  · intro b
    fin_cases b
    · exact alpha_part_7_0
    · exact alpha_part_7_1
    · exact alpha_part_7_2
    · exact alpha_part_7_3
    · exact alpha_part_7_4
    · exact alpha_part_7_5
    · exact alpha_part_7_6
    · exact alpha_part_7_7
    · exact alpha_part_7_8
    · exact alpha_part_7_9
    · exact alpha_part_7_10
    · exact alpha_part_7_11
    · exact alpha_part_7_12
    · exact alpha_part_7_13
    · exact alpha_part_7_14
    · exact alpha_part_7_15
    · exact alpha_part_7_16
    · exact alpha_part_7_17
    · exact alpha_part_7_18
    · exact alpha_part_7_19
    · exact alpha_part_7_20
    · exact alpha_part_7_21
    · exact alpha_part_7_22
    · exact alpha_part_7_23
    · exact alpha_part_7_24
    · exact alpha_part_7_25
    · exact alpha_part_7_26
    · exact alpha_part_7_27
    · exact alpha_part_7_28
    · exact alpha_part_7_29
    · exact alpha_part_7_30
    · exact alpha_part_7_31
    · exact alpha_part_7_32
    · exact alpha_part_7_33
    · exact alpha_part_7_34
    · exact alpha_part_7_35
    · exact alpha_part_7_36
    · exact alpha_part_7_37
    · exact alpha_part_7_38
    · exact alpha_part_7_39
    · exact alpha_part_7_40
    · exact alpha_part_7_41
    · exact alpha_part_7_42
    · exact alpha_part_7_43
    · exact alpha_part_7_44
    · exact alpha_part_7_45
    · exact alpha_part_7_46
    · exact alpha_part_7_47
    · exact alpha_part_7_48
    · exact alpha_part_7_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
