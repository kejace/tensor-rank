module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized801 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1592471555104460814176196 * (r8 col / rDen col % 65536) + 1262458703070042925236904 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r981 col / rDen col % 65536))) + (1143698757693155275070416 * (r18 col / rDen col % 65536) + 1131266170981460518203676 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r991 col / rDen col % 65536))) + (1262392187111727748951807 * (r28 col / rDen col % 65536) + 953532796642479441087624 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1001 col / rDen col % 65536))) + (1124700231137488527640525 * (r38 col / rDen col % 65536) + 1086186292284136872715542 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1011 col / rDen col % 65536))) + (1470550528827622943964877 * (r48 col / rDen col % 65536) + 1371018600261264351693127 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1021 col / rDen col % 65536))) + (1192086752938141954161280 * (r58 col / rDen col % 65536) + 1182058866607768738872988 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1031 col / rDen col % 65536))) + (1054094886282208115514091 * (r68 col / rDen col % 65536) + 1497451454954125082618301 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1041 col / rDen col % 65536))) + (1250115819259388207933434 * (r78 col / rDen col % 65536) + 1172274913364156161214854 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1051 col / rDen col % 65536))) + (916817810396146723945348 * (r88 col / rDen col % 65536) + 1286185773368327127346061 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1061 col / rDen col % 65536))) + (1206378911228566631398983 * (r98 col / rDen col % 65536) + 1201544880429094235503077 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1071 col / rDen col % 65536))) + (1259239213903750072463081 * (r108 col / rDen col % 65536) + 1216368550993113066162764 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1081 col / rDen col % 65536))) + (1196441318541362519267148 * (r118 col / rDen col % 65536) + 1217085897240107594857638 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1091 col / rDen col % 65536))) + (1140802462202966296866521 * (r128 col / rDen col % 65536) + 1371742629768373660558226 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1101 col / rDen col % 65536))) + (1262999643901634547089465 * (r138 col / rDen col % 65536) + 1230962412637702687028944 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1111 col / rDen col % 65536))) + (1206163554347949032119216 * (r148 col / rDen col % 65536) + 1207359203536031635311772 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1121 col / rDen col % 65536))) + (1165062567281061170422424 * (r158 col / rDen col % 65536) + 1181172621613491882734966 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1131 col / rDen col % 65536))) + (1263173821156118248198226 * (r168 col / rDen col % 65536) + 1127281131159350641559726 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1141 col / rDen col % 65536))) + (1119251072609311961763280 * (r178 col / rDen col % 65536) + 1062279164804862706454017 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1151 col / rDen col % 65536))) + (1246167049075390644784832 * (r188 col / rDen col % 65536) + 1169020174030873163747224 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1161 col / rDen col % 65536))) + (1187007093839555115136576 * (r198 col / rDen col % 65536) + 1169194156259611256832576 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1171 col / rDen col % 65536))) + (1203892615609738493534212 * (r208 col / rDen col % 65536) + 1196140890060389287938962 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1181 col / rDen col % 65536))) + (1313161495085931787008768 * (r218 col / rDen col % 65536) + 1220561608627501906406496 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1191 col / rDen col % 65536))) + (1174885894662628577665674 * (r228 col / rDen col % 65536) + 1265154266264747617802668 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1201 col / rDen col % 65536))) + (1197366597946730207346604 * (r238 col / rDen col % 65536) + 1230264697724712162739480 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1211 col / rDen col % 65536))) + (1251845088961648198949401 * (r248 col / rDen col % 65536) + 1273972442512461760757506 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1221 col / rDen col % 65536))) + (1141600465925497397971046 * (r258 col / rDen col % 65536) + 1174977922455204277000901 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1231 col / rDen col % 65536))) + (1219924024365819642823328 * (r268 col / rDen col % 65536) + 1207930743562697113134816 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1241 col / rDen col % 65536))) + (1210394984187931148580887 * (r278 col / rDen col % 65536) + 1228080458817349494838548 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1251 col / rDen col % 65536))) + (1206945819031203958407882 * (r288 col / rDen col % 65536) + 1206339669268061319817185 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1261 col / rDen col % 65536))) + (1207479538824326437314656 * (r298 col / rDen col % 65536) + 1216055184693470178648056 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1271 col / rDen col % 65536))) + (1194098847068867090340958 * (r308 col / rDen col % 65536) + 1215287374781018933075694 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1281 col / rDen col % 65536))) + (1219383258142894634316734 * (r318 col / rDen col % 65536) + 1225410418650264201619237 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1291 col / rDen col % 65536))) + (1234499508491592482525068 * (r328 col / rDen col % 65536) + 1119646121288681559503536 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1301 col / rDen col % 65536))) + (1155108193439792422415302 * (r338 col / rDen col % 65536) + 1141273284614900962725883 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1311 col / rDen col % 65536))) + (1301242378303982650247104 * (r348 col / rDen col % 65536) + 1112674128305981733605974 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1321 col / rDen col % 65536))) + (1213912827854405103112072 * (r358 col / rDen col % 65536) + 1223576466946064419397380 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1331 col / rDen col % 65536))) + (1148357082361930856321520 * (r368 col / rDen col % 65536) + 1245368678334154278407382 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1341 col / rDen col % 65536))) + (1192475373978110328054895 * (r378 col / rDen col % 65536) + 1188210437419643091558787 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1351 col / rDen col % 65536))) + (1214281419012485275422406 * (r388 col / rDen col % 65536) + 1205679656170440811327396 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1361 col / rDen col % 65536))) + (1183435411744303378533280 * (r398 col / rDen col % 65536) + 1219637060993480573403532 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1371 col / rDen col % 65536))) + (1091510861381934235782346 * (r408 col / rDen col % 65536) + 884777041878379558712356 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1381 col / rDen col % 65536))) + (1263769429237891338193924 * (r418 col / rDen col % 65536) + 1259440754109381676839815 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1391 col / rDen col % 65536))) + (1301150143185457041548273 * (r428 col / rDen col % 65536) + 1231358078141536188972781 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1401 col / rDen col % 65536))) + (1140656713328535355826930 * (r438 col / rDen col % 65536) + 1367360696470615703389776 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1411 col / rDen col % 65536))) + (1373428626786947664928298 * (r448 col / rDen col % 65536) + 1354482740663370114152809 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1421 col / rDen col % 65536))) + (1193676660549717128431318 * (r458 col / rDen col % 65536) + 1201507533170997356564503 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1431 col / rDen col % 65536))) + (1209049956227826382030127 * (r468 col / rDen col % 65536) + 1209338982160211384721128 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1441 col / rDen col % 65536))) + (1275735967072681936534384 * (r478 col / rDen col % 65536) + 1161834272604509885368692 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1451 col / rDen col % 65536))) + (1331763831377031921446736 * (r488 col / rDen col % 65536) + 1245339677301032604633752 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178541808207608443212162364 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_801 (col : Nat) : specialized801 col = jrNat 801 col := by
  rfl

def alphaSpecial801 (b : Nat) : Nat :=
  sumNat (fun j => (specialized801 (20*b+j) - if 801 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_801 (b : Nat) : alphaPart 801 b = alphaSpecial801 b := by
  unfold alphaPart alphaSpecial801
  simp only [specialized_correct_801]

theorem alpha_part_801_0 : alphaPart 801 0 = 4637695844669012895095067 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_1 : alphaPart 801 1 = 4502775638023959365778820 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_2 : alphaPart 801 2 = 5584497173674120901621607 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_3 : alphaPart 801 3 = 5292936953537738478376399 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_4 : alphaPart 801 4 = 3595618174898992003493319 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_5 : alphaPart 801 5 = 5079330743666078503922753 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_6 : alphaPart 801 6 = 4504092630430054254534066 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_7 : alphaPart 801 7 = 4528647094292448820332016 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_8 : alphaPart 801 8 = 6343370273184208374918981 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_9 : alphaPart 801 9 = 5266332341977709777721949 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_10 : alphaPart 801 10 = 4970238704530953758970975 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_11 : alphaPart 801 11 = 5643680884648667986270817 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_12 : alphaPart 801 12 = 5421010019951337052340442 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_13 : alphaPart 801 13 = 5174894503474751339873343 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_14 : alphaPart 801 14 = 4249542163634956975387323 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_15 : alphaPart 801 15 = 6157549773569512821628187 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_16 : alphaPart 801 16 = 6442362171012516956616462 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_17 : alphaPart 801 17 = 5685025759393765968025379 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_18 : alphaPart 801 18 = 5358302529144094152903026 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_19 : alphaPart 801 19 = 6820766665614450894660346 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_20 : alphaPart 801 20 = 3789235372623895044818694 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_21 : alphaPart 801 21 = 4522967576637892723544940 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_22 : alphaPart 801 22 = 5567356520675554975885536 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_23 : alphaPart 801 23 = 6337197419121552510891971 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_24 : alphaPart 801 24 = 5048942053961376793190530 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_25 : alphaPart 801 25 = 5061040177157324860202099 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_26 : alphaPart 801 26 = 4694633926429631874296412 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_27 : alphaPart 801 27 = 6818229351525124006679223 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_28 : alphaPart 801 28 = 5276969024146569929826830 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_29 : alphaPart 801 29 = 5320106517641136272955185 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_30 : alphaPart 801 30 = 4946751716434018213433298 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_31 : alphaPart 801 31 = 5541573983251515787613878 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_32 : alphaPart 801 32 = 3401851129594046681348977 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_33 : alphaPart 801 33 = 5140539185563315222946189 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_34 : alphaPart 801 34 = 5436045339021415390409988 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_35 : alphaPart 801 35 = 4973638590321225820723979 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_36 : alphaPart 801 36 = 7272687090082263552753363 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_37 : alphaPart 801 37 = 4346248204742464006365535 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_38 : alphaPart 801 38 = 4814616477393181317146924 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_39 : alphaPart 801 39 = 5771717468522230070381626 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_40 : alphaPart 801 40 = 4839767077044800149929274 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_41 : alphaPart 801 41 = 4376380043745586956362475 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_42 : alphaPart 801 42 = 7160898965802098198171647 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_43 : alphaPart 801 43 = 3159026328490554709986535 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_44 : alphaPart 801 44 = 4630086352845103268604619 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_45 : alphaPart 801 45 = 5147465718527064036117685 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_46 : alphaPart 801 46 = 4150778708490768043201237 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_47 : alphaPart 801 47 = 4876616683248422253776536 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_48 : alphaPart 801 48 = 5688188001198041620076187 := by
  rw [alpha_special_eq_801]
  decide +kernel
theorem alpha_part_801_49 : alphaPart 801 49 = 6492855895600730835834231 := by
  rw [alpha_special_eq_801]
  decide +kernel

def alphaValues801 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4637695844669012895095067 else (if b < 2 then 4502775638023959365778820 else 5584497173674120901621607)) else (if b < 4 then 5292936953537738478376399 else (if b < 5 then 3595618174898992003493319 else 5079330743666078503922753))) else (if b < 9 then (if b < 7 then 4504092630430054254534066 else (if b < 8 then 4528647094292448820332016 else 6343370273184208374918981)) else (if b < 10 then 5266332341977709777721949 else (if b < 11 then 4970238704530953758970975 else 5643680884648667986270817)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5421010019951337052340442 else (if b < 14 then 5174894503474751339873343 else 4249542163634956975387323)) else (if b < 16 then 6157549773569512821628187 else (if b < 17 then 6442362171012516956616462 else 5685025759393765968025379))) else (if b < 21 then (if b < 19 then 5358302529144094152903026 else (if b < 20 then 6820766665614450894660346 else 3789235372623895044818694)) else (if b < 23 then (if b < 22 then 4522967576637892723544940 else 5567356520675554975885536) else (if b < 24 then 6337197419121552510891971 else 5048942053961376793190530))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5061040177157324860202099 else (if b < 27 then 4694633926429631874296412 else 6818229351525124006679223)) else (if b < 29 then 5276969024146569929826830 else (if b < 30 then 5320106517641136272955185 else 4946751716434018213433298))) else (if b < 34 then (if b < 32 then 5541573983251515787613878 else (if b < 33 then 3401851129594046681348977 else 5140539185563315222946189)) else (if b < 35 then 5436045339021415390409988 else (if b < 36 then 4973638590321225820723979 else 7272687090082263552753363)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4346248204742464006365535 else (if b < 39 then 4814616477393181317146924 else 5771717468522230070381626)) else (if b < 41 then 4839767077044800149929274 else (if b < 42 then 4376380043745586956362475 else 7160898965802098198171647))) else (if b < 46 then (if b < 44 then 3159026328490554709986535 else (if b < 45 then 4630086352845103268604619 else 5147465718527064036117685)) else (if b < 48 then (if b < 47 then 4150778708490768043201237 else 4876616683248422253776536) else (if b < 49 then 5688188001198041620076187 else 6492855895600730835834231))))))

theorem alpha_row_801 : alphaRow 801 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 801 380000000000000000000000000 alphaValues801
  · intro b
    fin_cases b
    · exact alpha_part_801_0
    · exact alpha_part_801_1
    · exact alpha_part_801_2
    · exact alpha_part_801_3
    · exact alpha_part_801_4
    · exact alpha_part_801_5
    · exact alpha_part_801_6
    · exact alpha_part_801_7
    · exact alpha_part_801_8
    · exact alpha_part_801_9
    · exact alpha_part_801_10
    · exact alpha_part_801_11
    · exact alpha_part_801_12
    · exact alpha_part_801_13
    · exact alpha_part_801_14
    · exact alpha_part_801_15
    · exact alpha_part_801_16
    · exact alpha_part_801_17
    · exact alpha_part_801_18
    · exact alpha_part_801_19
    · exact alpha_part_801_20
    · exact alpha_part_801_21
    · exact alpha_part_801_22
    · exact alpha_part_801_23
    · exact alpha_part_801_24
    · exact alpha_part_801_25
    · exact alpha_part_801_26
    · exact alpha_part_801_27
    · exact alpha_part_801_28
    · exact alpha_part_801_29
    · exact alpha_part_801_30
    · exact alpha_part_801_31
    · exact alpha_part_801_32
    · exact alpha_part_801_33
    · exact alpha_part_801_34
    · exact alpha_part_801_35
    · exact alpha_part_801_36
    · exact alpha_part_801_37
    · exact alpha_part_801_38
    · exact alpha_part_801_39
    · exact alpha_part_801_40
    · exact alpha_part_801_41
    · exact alpha_part_801_42
    · exact alpha_part_801_43
    · exact alpha_part_801_44
    · exact alpha_part_801_45
    · exact alpha_part_801_46
    · exact alpha_part_801_47
    · exact alpha_part_801_48
    · exact alpha_part_801_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
