module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized807 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1083738635531310208756516 * (r8 col / rDen col % 65536) + 1191452985698003835112552 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r987 col / rDen col % 65536))) + (1173435719605663832794312 * (r18 col / rDen col % 65536) + 1166671138574873627183926 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r997 col / rDen col % 65536))) + (1178949542494545976967341 * (r28 col / rDen col % 65536) + 1352113628877421964521496 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1007 col / rDen col % 65536))) + (1212701007373698403057780 * (r38 col / rDen col % 65536) + 1214427292142277677194712 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1017 col / rDen col % 65536))) + (1101914630226172915449892 * (r48 col / rDen col % 65536) + 1142625731597495178726892 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1027 col / rDen col % 65536))) + (1170148549710260225982208 * (r58 col / rDen col % 65536) + 1147056173970328036271272 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1037 col / rDen col % 65536))) + (1100956431821084711771251 * (r68 col / rDen col % 65536) + 1410125512336663055629301 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1047 col / rDen col % 65536))) + (1109754748325293148014906 * (r78 col / rDen col % 65536) + 1297168346148540100417606 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1057 col / rDen col % 65536))) + (1253312557531278844204036 * (r88 col / rDen col % 65536) + 1197185924745286842253101 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1067 col / rDen col % 65536))) + (1210132955654947605134379 * (r98 col / rDen col % 65536) + 1212424099235134925178705 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1077 col / rDen col % 65536))) + (1249115979014497473890791 * (r108 col / rDen col % 65536) + 1214871046818995067563380 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1087 col / rDen col % 65536))) + (1125197143466726751467564 * (r118 col / rDen col % 65536) + 1263652275468635903210774 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1097 col / rDen col % 65536))) + (1242678395459047139389444 * (r128 col / rDen col % 65536) + 1128256179387536938402696 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1107 col / rDen col % 65536))) + (1258327982878990665631758 * (r138 col / rDen col % 65536) + 1229058580348139653118560 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1117 col / rDen col % 65536))) + (1331635080707108497627156 * (r148 col / rDen col % 65536) + 1278520258548202409593753 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1127 col / rDen col % 65536))) + (1150524647336526861450872 * (r158 col / rDen col % 65536) + 1171974175322345111801006 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1137 col / rDen col % 65536))) + (1161160211423211525760544 * (r168 col / rDen col % 65536) + 1280814333271350822447584 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1147 col / rDen col % 65536))) + (1227630862407756535804912 * (r178 col / rDen col % 65536) + 1239514497534434308117195 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1157 col / rDen col % 65536))) + (1356468622327629588602464 * (r188 col / rDen col % 65536) + 1050827097344930995070380 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1167 col / rDen col % 65536))) + (1186368516952258044212368 * (r198 col / rDen col % 65536) + 1168036619905867777730448 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1177 col / rDen col % 65536))) + (1202869278972836169764440 * (r208 col / rDen col % 65536) + 1193541494764598344940940 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1187 col / rDen col % 65536))) + (1528026303372668311189152 * (r218 col / rDen col % 65536) + 1244546885877459667011636 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1197 col / rDen col % 65536))) + (1213926650068644994682820 * (r228 col / rDen col % 65536) + 1200665257090287003125752 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1207 col / rDen col % 65536))) + (1268195455077450945027703 * (r238 col / rDen col % 65536) + 1099511227256518484204062 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1217 col / rDen col % 65536))) + (1148536563158853239324981 * (r248 col / rDen col % 65536) + 1117402425774929797413370 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1227 col / rDen col % 65536))) + (1228829023947109327248882 * (r258 col / rDen col % 65536) + 1218961740657716526779631 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1237 col / rDen col % 65536))) + (1246835969309455274417152 * (r268 col / rDen col % 65536) + 1205495852366347336938496 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1247 col / rDen col % 65536))) + (1190958671685749792120593 * (r278 col / rDen col % 65536) + 974674162357406196883660 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1257 col / rDen col % 65536))) + (1201673181841896466284714 * (r288 col / rDen col % 65536) + 1199452887209206865890833 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1267 col / rDen col % 65536))) + (1214305041884157646960272 * (r298 col / rDen col % 65536) + 1182409226393701047406452 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1277 col / rDen col % 65536))) + (1192195735466253172270534 * (r308 col / rDen col % 65536) + 1216103910281469783498518 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1287 col / rDen col % 65536))) + (1211906481620264876664460 * (r318 col / rDen col % 65536) + 1213624390673961628552354 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1297 col / rDen col % 65536))) + (1216782346410629220278276 * (r328 col / rDen col % 65536) + 1181498085367480648524176 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1307 col / rDen col % 65536))) + (1236789942883609577865868 * (r338 col / rDen col % 65536) + 1243952979091477952823670 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1317 col / rDen col % 65536))) + (1203674681790389687630752 * (r348 col / rDen col % 65536) + 1214400795112563881980417 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1327 col / rDen col % 65536))) + (1146265604221786026778688 * (r358 col / rDen col % 65536) + 1024844969274273130424864 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1337 col / rDen col % 65536))) + (1103495851320637350690128 * (r368 col / rDen col % 65536) + 1272360680792468699725874 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1347 col / rDen col % 65536))) + (1117550069924333302818265 * (r378 col / rDen col % 65536) + 1093860026260934844161317 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1357 col / rDen col % 65536))) + (1076920130708328430849501 * (r388 col / rDen col % 65536) + 1288937786514930278647726 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1367 col / rDen col % 65536))) + (1445930418840581088135832 * (r398 col / rDen col % 65536) + 1109334887875855786095085 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1377 col / rDen col % 65536))) + (1179707923956420081686696 * (r408 col / rDen col % 65536) + 1128263650942183935162256 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1387 col / rDen col % 65536))) + (1164200293341341855343076 * (r418 col / rDen col % 65536) + 1167730372315329864844751 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1397 col / rDen col % 65536))) + (1527623902093836348921404 * (r428 col / rDen col % 65536) + 1286444607515660724933196 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1407 col / rDen col % 65536))) + (1238909713368858014336447 * (r438 col / rDen col % 65536) + 1139340984349517624007576 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1417 col / rDen col % 65536))) + (1126243485737009784438310 * (r448 col / rDen col % 65536) + 1135766059296718584626527 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1427 col / rDen col % 65536))) + (1155736484803480945945146 * (r458 col / rDen col % 65536) + 1183050706128322927039121 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1437 col / rDen col % 65536))) + (1202223754093659052721963 * (r468 col / rDen col % 65536) + 1186619407509573687998600 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1447 col / rDen col % 65536))) + (1423455988238953682876248 * (r478 col / rDen col % 65536) + 1057712899044379570609970 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1457 col / rDen col % 65536))) + (1400606430508097631245076 * (r488 col / rDen col % 65536) + 1265747241470741964431366 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177890593370362741951590875 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_807 (col : Nat) : specialized807 col = jrNat 807 col := by
  rfl

def alphaSpecial807 (b : Nat) : Nat :=
  sumNat (fun j => (specialized807 (20*b+j) - if 807 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_807 (b : Nat) : alphaPart 807 b = alphaSpecial807 b := by
  unfold alphaPart alphaSpecial807
  simp only [specialized_correct_807]

theorem alpha_part_807_0 : alphaPart 807 0 = 4419914209062369517189225 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_1 : alphaPart 807 1 = 5866681758284016439456814 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_2 : alphaPart 807 2 = 4868126291792277574348869 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_3 : alphaPart 807 3 = 5925363011965898839861358 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_4 : alphaPart 807 4 = 5191167424271336332977287 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_5 : alphaPart 807 5 = 5396448042522995149137942 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_6 : alphaPart 807 6 = 3708299018154967472068312 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_7 : alphaPart 807 7 = 4944841887041905631720758 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_8 : alphaPart 807 8 = 4829505489337260224625866 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_9 : alphaPart 807 9 = 5288591440687706974096286 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_10 : alphaPart 807 10 = 4441500729269605144546525 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_11 : alphaPart 807 11 = 4173018177561263116627541 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_12 : alphaPart 807 12 = 3328493819660529670784596 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_13 : alphaPart 807 13 = 4622440599231470802888365 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_14 : alphaPart 807 14 = 5590344600007453102652539 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_15 : alphaPart 807 15 = 5228875966224564558433587 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_16 : alphaPart 807 16 = 4285286274942160043180159 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_17 : alphaPart 807 17 = 4864479661199079250472946 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_18 : alphaPart 807 18 = 3991718787848738662203223 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_19 : alphaPart 807 19 = 5905752618944409931648059 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_20 : alphaPart 807 20 = 3893232565623646973004548 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_21 : alphaPart 807 21 = 5595301159659649044138971 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_22 : alphaPart 807 22 = 6752200182757937509647772 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_23 : alphaPart 807 23 = 4705421284927725953183885 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_24 : alphaPart 807 24 = 6379937247257584292351315 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_25 : alphaPart 807 25 = 4706167403717313639652166 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_26 : alphaPart 807 26 = 5758613255485531965220040 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_27 : alphaPart 807 27 = 5436508561063252032449188 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_28 : alphaPart 807 28 = 6586909157289492297224176 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_29 : alphaPart 807 29 = 4477204985306173500762224 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_30 : alphaPart 807 30 = 4152931247140478804003177 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_31 : alphaPart 807 31 = 4610514138705716857717067 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_32 : alphaPart 807 32 = 4111121522021134391031441 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_33 : alphaPart 807 33 = 6696425724790224883479748 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_34 : alphaPart 807 34 = 7767085850413762433823254 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_35 : alphaPart 807 35 = 5530696141300237529357229 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_36 : alphaPart 807 36 = 5277523819967579984346688 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_37 : alphaPart 807 37 = 6789072636626717106306386 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_38 : alphaPart 807 38 = 4434257814713195237240288 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_39 : alphaPart 807 39 = 5945397459283089799007077 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_40 : alphaPart 807 40 = 5892290518561193883171594 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_41 : alphaPart 807 41 = 4879690539592690205559336 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_42 : alphaPart 807 42 = 6369548263566132368331044 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_43 : alphaPart 807 43 = 4334101272411099830520650 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_44 : alphaPart 807 44 = 4913061220918627469987106 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_45 : alphaPart 807 45 = 4776772593057876029623801 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_46 : alphaPart 807 46 = 4182986086470041372225642 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_47 : alphaPart 807 47 = 6086344524839869672472033 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_48 : alphaPart 807 48 = 4886590568973699718704437 := by
  rw [alpha_special_eq_807]
  decide +kernel
theorem alpha_part_807_49 : alphaPart 807 49 = 4963175628330787016493687 := by
  rw [alpha_special_eq_807]
  decide +kernel

def alphaValues807 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4419914209062369517189225 else (if b < 2 then 5866681758284016439456814 else 4868126291792277574348869)) else (if b < 4 then 5925363011965898839861358 else (if b < 5 then 5191167424271336332977287 else 5396448042522995149137942))) else (if b < 9 then (if b < 7 then 3708299018154967472068312 else (if b < 8 then 4944841887041905631720758 else 4829505489337260224625866)) else (if b < 10 then 5288591440687706974096286 else (if b < 11 then 4441500729269605144546525 else 4173018177561263116627541)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3328493819660529670784596 else (if b < 14 then 4622440599231470802888365 else 5590344600007453102652539)) else (if b < 16 then 5228875966224564558433587 else (if b < 17 then 4285286274942160043180159 else 4864479661199079250472946))) else (if b < 21 then (if b < 19 then 3991718787848738662203223 else (if b < 20 then 5905752618944409931648059 else 3893232565623646973004548)) else (if b < 23 then (if b < 22 then 5595301159659649044138971 else 6752200182757937509647772) else (if b < 24 then 4705421284927725953183885 else 6379937247257584292351315))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4706167403717313639652166 else (if b < 27 then 5758613255485531965220040 else 5436508561063252032449188)) else (if b < 29 then 6586909157289492297224176 else (if b < 30 then 4477204985306173500762224 else 4152931247140478804003177))) else (if b < 34 then (if b < 32 then 4610514138705716857717067 else (if b < 33 then 4111121522021134391031441 else 6696425724790224883479748)) else (if b < 35 then 7767085850413762433823254 else (if b < 36 then 5530696141300237529357229 else 5277523819967579984346688)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6789072636626717106306386 else (if b < 39 then 4434257814713195237240288 else 5945397459283089799007077)) else (if b < 41 then 5892290518561193883171594 else (if b < 42 then 4879690539592690205559336 else 6369548263566132368331044))) else (if b < 46 then (if b < 44 then 4334101272411099830520650 else (if b < 45 then 4913061220918627469987106 else 4776772593057876029623801)) else (if b < 48 then (if b < 47 then 4182986086470041372225642 else 6086344524839869672472033) else (if b < 49 then 4886590568973699718704437 else 4963175628330787016493687))))))

theorem alpha_row_807 : alphaRow 807 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 807 380000000000000000000000000 alphaValues807
  · intro b
    fin_cases b
    · exact alpha_part_807_0
    · exact alpha_part_807_1
    · exact alpha_part_807_2
    · exact alpha_part_807_3
    · exact alpha_part_807_4
    · exact alpha_part_807_5
    · exact alpha_part_807_6
    · exact alpha_part_807_7
    · exact alpha_part_807_8
    · exact alpha_part_807_9
    · exact alpha_part_807_10
    · exact alpha_part_807_11
    · exact alpha_part_807_12
    · exact alpha_part_807_13
    · exact alpha_part_807_14
    · exact alpha_part_807_15
    · exact alpha_part_807_16
    · exact alpha_part_807_17
    · exact alpha_part_807_18
    · exact alpha_part_807_19
    · exact alpha_part_807_20
    · exact alpha_part_807_21
    · exact alpha_part_807_22
    · exact alpha_part_807_23
    · exact alpha_part_807_24
    · exact alpha_part_807_25
    · exact alpha_part_807_26
    · exact alpha_part_807_27
    · exact alpha_part_807_28
    · exact alpha_part_807_29
    · exact alpha_part_807_30
    · exact alpha_part_807_31
    · exact alpha_part_807_32
    · exact alpha_part_807_33
    · exact alpha_part_807_34
    · exact alpha_part_807_35
    · exact alpha_part_807_36
    · exact alpha_part_807_37
    · exact alpha_part_807_38
    · exact alpha_part_807_39
    · exact alpha_part_807_40
    · exact alpha_part_807_41
    · exact alpha_part_807_42
    · exact alpha_part_807_43
    · exact alpha_part_807_44
    · exact alpha_part_807_45
    · exact alpha_part_807_46
    · exact alpha_part_807_47
    · exact alpha_part_807_48
    · exact alpha_part_807_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
