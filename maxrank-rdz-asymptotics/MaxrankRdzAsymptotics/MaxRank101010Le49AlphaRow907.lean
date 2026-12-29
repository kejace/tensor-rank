module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized907 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r9 col / rDen col % 65536) + 1210461373974876249313504 * (r490 col / rDen col % 65536) + 1205518428268554597672696 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r19 col / rDen col % 65536) + 1155745508365756746875392 * (r500 col / rDen col % 65536) + 1403830887625082232325120 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r29 col / rDen col % 65536) + 1227613534538239865218731 * (r510 col / rDen col % 65536) + 1195163900611880537225359 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r39 col / rDen col % 65536) + 1214249229322557690916748 * (r520 col / rDen col % 65536) + 1244567743676957131547239 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r49 col / rDen col % 65536) + 1153541872057451238091148 * (r530 col / rDen col % 65536) + 1302731985505035481931923 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r59 col / rDen col % 65536) + 1223626616217265343614348 * (r540 col / rDen col % 65536) + 1190111865039618783831872 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r69 col / rDen col % 65536) + 1042661117372352272538426 * (r550 col / rDen col % 65536) + 1305454985594076922071646 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r79 col / rDen col % 65536) + 1366728147294352361977756 * (r560 col / rDen col % 65536) + 1087967959953438546307480 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r89 col / rDen col % 65536) + 1199454837671108077422256 * (r570 col / rDen col % 65536) + 1159880086161418226001088 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r99 col / rDen col % 65536) + 1211869690599270738877312 * (r580 col / rDen col % 65536) + 1220779722623055919694464 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r109 col / rDen col % 65536) + 1060117273947880722286318 * (r590 col / rDen col % 65536) + 1060148766860431232458706 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r119 col / rDen col % 65536) + 1142327072403250459785221 * (r600 col / rDen col % 65536) + 1221569054869694624980316 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r129 col / rDen col % 65536) + 1220185442738555202626392 * (r610 col / rDen col % 65536) + 1213476718198276585766598 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r139 col / rDen col % 65536) + 1196849165118283013835104 * (r620 col / rDen col % 65536) + 1113131795587510961637072 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r149 col / rDen col % 65536) + 1071350866008946434021627 * (r630 col / rDen col % 65536) + 1147185167321170460358556 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r159 col / rDen col % 65536) + 1216357371841367453184183 * (r640 col / rDen col % 65536) + 1169601573143979817780488 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r169 col / rDen col % 65536) + 1057832066639939080585984 * (r650 col / rDen col % 65536) + 1291284389203471815000280 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r179 col / rDen col % 65536) + 1227371523292261034950744 * (r660 col / rDen col % 65536) + 1232906180252091320132224 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r189 col / rDen col % 65536) + 1386439399996667169856810 * (r670 col / rDen col % 65536) + 1262769217439481493749104 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r199 col / rDen col % 65536) + 1427318221298091816033188 * (r680 col / rDen col % 65536) + 1173990744680038360387972 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r209 col / rDen col % 65536) + 1204542913072876677460412 * (r690 col / rDen col % 65536) + 1209914002209447510273562 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r219 col / rDen col % 65536) + 1346652227265665275458308 * (r700 col / rDen col % 65536) + 1352651199815376744718248 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r229 col / rDen col % 65536) + 1194004776766362104019652 * (r710 col / rDen col % 65536) + 1187844197999529647957545 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r239 col / rDen col % 65536) + 1385238853229408618742811 * (r720 col / rDen col % 65536) + 1241189558090781903235821 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r249 col / rDen col % 65536) + 1443587647029473245483557 * (r730 col / rDen col % 65536) + 1147465725533026549396281 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r259 col / rDen col % 65536) + 1240913427674256275452309 * (r740 col / rDen col % 65536) + 1330199161321925419273258 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r269 col / rDen col % 65536) + 1175850410379297193255936 * (r750 col / rDen col % 65536) + 1135634515559723824617116 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r279 col / rDen col % 65536) + 1115286244528087891270144 * (r760 col / rDen col % 65536) + 1229143729554091237489152 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r289 col / rDen col % 65536) + 1231910788720147778297447 * (r770 col / rDen col % 65536) + 1070488448553042849653718 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r299 col / rDen col % 65536) + 1174769366973144406690638 * (r780 col / rDen col % 65536) + 1206934877738346727737464 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r309 col / rDen col % 65536) + 1308253415123296492200424 * (r790 col / rDen col % 65536) + 1152870741581271040740892 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r319 col / rDen col % 65536) + 1207598902682498606522464 * (r800 col / rDen col % 65536) + 1193691296341611225120288 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r329 col / rDen col % 65536) + 1200853779852092623243401 * (r810 col / rDen col % 65536) + 1205778518517048576542532 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r339 col / rDen col % 65536) + 1204281323191475043846048 * (r820 col / rDen col % 65536) + 1205454545309507725604320 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r349 col / rDen col % 65536) + 1200199140929012419992731 * (r830 col / rDen col % 65536) + 1338270200943613856268256 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r359 col / rDen col % 65536) + 1138061568192080827532656 * (r840 col / rDen col % 65536) + 1294749590096726378735836 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r369 col / rDen col % 65536) + 1533582119107347574151488 * (r850 col / rDen col % 65536) + 1106001806431337867280640 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r379 col / rDen col % 65536) + 1320157406517519644026924 * (r860 col / rDen col % 65536) + 1172375500237159157774924 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r389 col / rDen col % 65536) + 1186914206784926126574726 * (r870 col / rDen col % 65536) + 1250757630976086743758270 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r399 col / rDen col % 65536) + 1286009261232524514198418 * (r880 col / rDen col % 65536) + 1329839714799589453133488 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r409 col / rDen col % 65536) + 1236996186899926387539872 * (r890 col / rDen col % 65536) + 1166380494738333631517456 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r419 col / rDen col % 65536) + 1280904828080014776927426 * (r900 col / rDen col % 65536) + 1109926939081780048016776 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r429 col / rDen col % 65536) + 1314941287851704079717616 * (r910 col / rDen col % 65536) + 1314690784996329882782596 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r439 col / rDen col % 65536) + 1204092801145046418831072 * (r920 col / rDen col % 65536) + 1197283487156477883109920 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r449 col / rDen col % 65536) + 1140229151904435281312191 * (r930 col / rDen col % 65536) + 1321508822769552416935386 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r459 col / rDen col % 65536) + 1239424422589915982584061 * (r940 col / rDen col % 65536) + 1172537302040237542771794 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r469 col / rDen col % 65536) + 1175365241064169129124076 * (r950 col / rDen col % 65536) + 1217263750881855670465476 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r479 col / rDen col % 65536) + 1269789467277951662992500 * (r960 col / rDen col % 65536) + 1319887638600465829867384 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r489 col / rDen col % 65536) + 1196096138758900923694041 * (r970 col / rDen col % 65536) + 1185794792956246598925236 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 179435735381863121202206252 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_907 (col : Nat) : specialized907 col = jrNat 907 col := by
  rfl

def alphaSpecial907 (b : Nat) : Nat :=
  sumNat (fun j => (specialized907 (20*b+j) - if 907 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_907 (b : Nat) : alphaPart 907 b = alphaSpecial907 b := by
  unfold alphaPart alphaSpecial907
  simp only [specialized_correct_907]

theorem alpha_part_907_0 : alphaPart 907 0 = 5757607144981694252770297 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_1 : alphaPart 907 1 = 4839557761600325660612679 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_2 : alphaPart 907 2 = 5888021197621155883306906 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_3 : alphaPart 907 3 = 4677222522792443829060967 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_4 : alphaPart 907 4 = 5298401821058202366463577 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_5 : alphaPart 907 5 = 4380870716976975632164442 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_6 : alphaPart 907 6 = 6106181840694916095108680 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_7 : alphaPart 907 7 = 4950900162485692945066069 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_8 : alphaPart 907 8 = 6222515302979442730239483 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_9 : alphaPart 907 9 = 5270069961743313787742889 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_10 : alphaPart 907 10 = 4739070607397038178389876 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_11 : alphaPart 907 11 = 5698953292127197342188325 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_12 : alphaPart 907 12 = 4697605759123186941268990 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_13 : alphaPart 907 13 = 5552621078552648275485030 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_14 : alphaPart 907 14 = 5147438026986521953153560 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_15 : alphaPart 907 15 = 4257209874980225385354360 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_16 : alphaPart 907 16 = 5980665040304066598499050 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_17 : alphaPart 907 17 = 4194498468174641577017062 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_18 : alphaPart 907 18 = 4493605749076406073829465 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_19 : alphaPart 907 19 = 5696699311628696080024129 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_20 : alphaPart 907 20 = 5873067858412548318622172 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_21 : alphaPart 907 21 = 6088148152456441887795036 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_22 : alphaPart 907 22 = 3973810326186483436964536 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_23 : alphaPart 907 23 = 4936331569043189120569672 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_24 : alphaPart 907 24 = 4840651524228361543419286 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_25 : alphaPart 907 25 = 4418918900130641209189607 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_26 : alphaPart 907 26 = 4512820751771582422783438 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_27 : alphaPart 907 27 = 4504738504735447469612532 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_28 : alphaPart 907 28 = 5750775333499752783688122 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_29 : alphaPart 907 29 = 5543771332243153754342932 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_30 : alphaPart 907 30 = 6508024961032954770488137 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_31 : alphaPart 907 31 = 4632237167118437802425729 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_32 : alphaPart 907 32 = 5731198489799554884422152 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_33 : alphaPart 907 33 = 5839114372125303782890995 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_34 : alphaPart 907 34 = 5456552282297263921298729 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_35 : alphaPart 907 35 = 4696454156137982110902675 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_36 : alphaPart 907 36 = 5298379725733495044071068 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_37 : alphaPart 907 37 = 4090697038842879915012990 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_38 : alphaPart 907 38 = 5773056730382791001675947 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_39 : alphaPart 907 39 = 5286775248333215462964973 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_40 : alphaPart 907 40 = 6361209681638506965767851 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_41 : alphaPart 907 41 = 6414041390876236758620839 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_42 : alphaPart 907 42 = 6387841389749670184972319 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_43 : alphaPart 907 43 = 5378264573323875244668123 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_44 : alphaPart 907 44 = 4342564773833977075648812 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_45 : alphaPart 907 45 = 4502088283559270943866014 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_46 : alphaPart 907 46 = 6560453796917118994553349 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_47 : alphaPart 907 47 = 6864516553798334024624895 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_48 : alphaPart 907 48 = 4447580704535002991314629 := by
  rw [alpha_special_eq_907]
  decide +kernel
theorem alpha_part_907_49 : alphaPart 907 49 = 4595132947416571052672038 := by
  rw [alpha_special_eq_907]
  decide +kernel

def alphaValues907 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5757607144981694252770297 else (if b < 2 then 4839557761600325660612679 else 5888021197621155883306906)) else (if b < 4 then 4677222522792443829060967 else (if b < 5 then 5298401821058202366463577 else 4380870716976975632164442))) else (if b < 9 then (if b < 7 then 6106181840694916095108680 else (if b < 8 then 4950900162485692945066069 else 6222515302979442730239483)) else (if b < 10 then 5270069961743313787742889 else (if b < 11 then 4739070607397038178389876 else 5698953292127197342188325)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4697605759123186941268990 else (if b < 14 then 5552621078552648275485030 else 5147438026986521953153560)) else (if b < 16 then 4257209874980225385354360 else (if b < 17 then 5980665040304066598499050 else 4194498468174641577017062))) else (if b < 21 then (if b < 19 then 4493605749076406073829465 else (if b < 20 then 5696699311628696080024129 else 5873067858412548318622172)) else (if b < 23 then (if b < 22 then 6088148152456441887795036 else 3973810326186483436964536) else (if b < 24 then 4936331569043189120569672 else 4840651524228361543419286))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4418918900130641209189607 else (if b < 27 then 4512820751771582422783438 else 4504738504735447469612532)) else (if b < 29 then 5750775333499752783688122 else (if b < 30 then 5543771332243153754342932 else 6508024961032954770488137))) else (if b < 34 then (if b < 32 then 4632237167118437802425729 else (if b < 33 then 5731198489799554884422152 else 5839114372125303782890995)) else (if b < 35 then 5456552282297263921298729 else (if b < 36 then 4696454156137982110902675 else 5298379725733495044071068)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4090697038842879915012990 else (if b < 39 then 5773056730382791001675947 else 5286775248333215462964973)) else (if b < 41 then 6361209681638506965767851 else (if b < 42 then 6414041390876236758620839 else 6387841389749670184972319))) else (if b < 46 then (if b < 44 then 5378264573323875244668123 else (if b < 45 then 4342564773833977075648812 else 4502088283559270943866014)) else (if b < 48 then (if b < 47 then 6560453796917118994553349 else 6864516553798334024624895) else (if b < 49 then 4447580704535002991314629 else 4595132947416571052672038))))))

theorem alpha_row_907 : alphaRow 907 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 907 380000000000000000000000000 alphaValues907
  · intro b
    fin_cases b
    · exact alpha_part_907_0
    · exact alpha_part_907_1
    · exact alpha_part_907_2
    · exact alpha_part_907_3
    · exact alpha_part_907_4
    · exact alpha_part_907_5
    · exact alpha_part_907_6
    · exact alpha_part_907_7
    · exact alpha_part_907_8
    · exact alpha_part_907_9
    · exact alpha_part_907_10
    · exact alpha_part_907_11
    · exact alpha_part_907_12
    · exact alpha_part_907_13
    · exact alpha_part_907_14
    · exact alpha_part_907_15
    · exact alpha_part_907_16
    · exact alpha_part_907_17
    · exact alpha_part_907_18
    · exact alpha_part_907_19
    · exact alpha_part_907_20
    · exact alpha_part_907_21
    · exact alpha_part_907_22
    · exact alpha_part_907_23
    · exact alpha_part_907_24
    · exact alpha_part_907_25
    · exact alpha_part_907_26
    · exact alpha_part_907_27
    · exact alpha_part_907_28
    · exact alpha_part_907_29
    · exact alpha_part_907_30
    · exact alpha_part_907_31
    · exact alpha_part_907_32
    · exact alpha_part_907_33
    · exact alpha_part_907_34
    · exact alpha_part_907_35
    · exact alpha_part_907_36
    · exact alpha_part_907_37
    · exact alpha_part_907_38
    · exact alpha_part_907_39
    · exact alpha_part_907_40
    · exact alpha_part_907_41
    · exact alpha_part_907_42
    · exact alpha_part_907_43
    · exact alpha_part_907_44
    · exact alpha_part_907_45
    · exact alpha_part_907_46
    · exact alpha_part_907_47
    · exact alpha_part_907_48
    · exact alpha_part_907_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
