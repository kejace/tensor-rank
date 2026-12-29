module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized809 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1364490877155513382092071 * (r8 col / rDen col % 65536) + 1230638604621703439837254 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r989 col / rDen col % 65536))) + (1070998961469332429391496 * (r18 col / rDen col % 65536) + 1044709449520634864129926 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r999 col / rDen col % 65536))) + (1221140699531738393753581 * (r28 col / rDen col % 65536) + 1150578951231591663867416 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1009 col / rDen col % 65536))) + (1112647507714363981364845 * (r38 col / rDen col % 65536) + 1068622205137379048062422 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1019 col / rDen col % 65536))) + (1114575720044100798435829 * (r48 col / rDen col % 65536) + 1150470064270728793158079 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1029 col / rDen col % 65536))) + (1110462768518875075664320 * (r58 col / rDen col % 65536) + 1051826722762927783240858 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1039 col / rDen col % 65536))) + (1226434988016247337789422 * (r68 col / rDen col % 65536) + 1176297688861862679589026 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1049 col / rDen col % 65536))) + (1166006785167358846672522 * (r78 col / rDen col % 65536) + 1247115222903149863907062 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1059 col / rDen col % 65536))) + (980609183043720652104544 * (r88 col / rDen col % 65536) + 1269313526305254699482616 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1069 col / rDen col % 65536))) + (1202233081398231841068986 * (r98 col / rDen col % 65536) + 1189530267725028841253006 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1079 col / rDen col % 65536))) + (1218207765182047081716206 * (r108 col / rDen col % 65536) + 1210298874017021945180264 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1089 col / rDen col % 65536))) + (1193970179125016817350916 * (r118 col / rDen col % 65536) + 1218701075078807090030466 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1099 col / rDen col % 65536))) + (1181899479756549902400098 * (r128 col / rDen col % 65536) + 1273519559750374769498756 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1109 col / rDen col % 65536))) + (1245993614490306694272373 * (r138 col / rDen col % 65536) + 1224031980880429904471440 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1119 col / rDen col % 65536))) + (1281036024485779692612676 * (r148 col / rDen col % 65536) + 1249823052673596024114901 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1129 col / rDen col % 65536))) + (1178855581120397254904448 * (r158 col / rDen col % 65536) + 1189899750217737421880736 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1139 col / rDen col % 65536))) + (1135350131712094147908498 * (r168 col / rDen col % 65536) + 1319659191277934650402158 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1149 col / rDen col % 65536))) + (1188891800286286906048768 * (r178 col / rDen col % 65536) + 1176163843528748545028944 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1159 col / rDen col % 65536))) + (1204776260082387423961936 * (r188 col / rDen col % 65536) + 1213372258532463705536506 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1169 col / rDen col % 65536))) + (1242323938435819682929504 * (r198 col / rDen col % 65536) + 1269465963567862494416224 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1179 col / rDen col % 65536))) + (1206471835495426554867910 * (r208 col / rDen col % 65536) + 1202692411618302520655035 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1189 col / rDen col % 65536))) + (1091709432168429234466760 * (r218 col / rDen col % 65536) + 1195840998635552518331441 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1199 col / rDen col % 65536))) + (1244769380955309768633694 * (r228 col / rDen col % 65536) + 1149718057569423613839748 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1209 col / rDen col % 65536))) + (1252294533567466665609230 * (r238 col / rDen col % 65536) + 1128865091702412850381948 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1219 col / rDen col % 65536))) + (1155320144156096466772471 * (r248 col / rDen col % 65536) + 1127683333202708049260062 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1229 col / rDen col % 65536))) + (1225842034136332266743724 * (r258 col / rDen col % 65536) + 1217455591527320218887066 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1239 col / rDen col % 65536))) + (1294780266208098635532370 * (r268 col / rDen col % 65536) + 1201158033354076576612006 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1249 col / rDen col % 65536))) + (1235065365489008875539435 * (r278 col / rDen col % 65536) + 1549727373943823076586244 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1259 col / rDen col % 65536))) + (1236214358218038414377194 * (r288 col / rDen col % 65536) + 1244568366469061742405553 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1269 col / rDen col % 65536))) + (1210404363049212392809360 * (r298 col / rDen col % 65536) + 1201637417527880334150580 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1279 col / rDen col % 65536))) + (1268824809185700854832529 * (r308 col / rDen col % 65536) + 1183225986058500345843273 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1289 col / rDen col % 65536))) + (1128585149595783530521784 * (r318 col / rDen col % 65536) + 1082280682955661318428212 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1299 col / rDen col % 65536))) + (1196887393805899746493384 * (r328 col / rDen col % 65536) + 1250952882260676683446816 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1309 col / rDen col % 65536))) + (1135556991479332750847038 * (r338 col / rDen col % 65536) + 1116696050929049620147735 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1319 col / rDen col % 65536))) + (1101316821200715962382304 * (r348 col / rDen col % 65536) + 1321121813967299992052299 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1329 col / rDen col % 65536))) + (1333636198797871151220184 * (r358 col / rDen col % 65536) + 1575295333386544369015468 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1339 col / rDen col % 65536))) + (1161873978890766628824960 * (r368 col / rDen col % 65536) + 1237235863075489522038192 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1349 col / rDen col % 65536))) + (1211270192594595745451082 * (r378 col / rDen col % 65536) + 1211877993881555777938690 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1359 col / rDen col % 65536))) + (1492241723395968165596878 * (r388 col / rDen col % 65536) + 1037200927274785530651604 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1369 col / rDen col % 65536))) + (906673692285452963453088 * (r398 col / rDen col % 65536) + 1335934202907821065201644 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1379 col / rDen col % 65536))) + (1218083313727331733089236 * (r408 col / rDen col % 65536) + 1234207015200260008265416 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1389 col / rDen col % 65536))) + (1107491699893255887335188 * (r418 col / rDen col % 65536) + 1115497652715039960906467 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1399 col / rDen col % 65536))) + (1182723874610517004282801 * (r428 col / rDen col % 65536) + 1202552568161191947024301 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1409 col / rDen col % 65536))) + (1178228550097741900232233 * (r438 col / rDen col % 65536) + 1280166214872502152759976 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1419 col / rDen col % 65536))) + (1117434877751297466133184 * (r448 col / rDen col % 65536) + 1127971943930756673227488 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1429 col / rDen col % 65536))) + (1148337515057656857096092 * (r458 col / rDen col % 65536) + 1179451315714160086953222 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1439 col / rDen col % 65536))) + (1205986243083345282245208 * (r468 col / rDen col % 65536) + 1199142058874600390859840 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1449 col / rDen col % 65536))) + (1092441152128007814755476 * (r478 col / rDen col % 65536) + 1291030760310178742224151 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1459 col / rDen col % 65536))) + (1223215292721452108996356 * (r488 col / rDen col % 65536) + 1213161762810551198210254 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177332008762809665963852450 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_809 (col : Nat) : specialized809 col = jrNat 809 col := by
  rfl

def alphaSpecial809 (b : Nat) : Nat :=
  sumNat (fun j => (specialized809 (20*b+j) - if 809 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_809 (b : Nat) : alphaPart 809 b = alphaSpecial809 b := by
  unfold alphaPart alphaSpecial809
  simp only [specialized_correct_809]

theorem alpha_part_809_0 : alphaPart 809 0 = 6603920861332422652981676 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_1 : alphaPart 809 1 = 3395947757699785161914254 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_2 : alphaPart 809 2 = 6905124417516598317925699 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_3 : alphaPart 809 3 = 5323584718334960571973551 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_4 : alphaPart 809 4 = 4768626194282194871422572 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_5 : alphaPart 809 5 = 5275377325329898106587074 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_6 : alphaPart 809 6 = 4640070440598843696318450 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_7 : alphaPart 809 7 = 4084938536375277202233962 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_8 : alphaPart 809 8 = 6476334426819658557982575 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_9 : alphaPart 809 9 = 3238864453205757923461499 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_10 : alphaPart 809 10 = 4868695069098845137364332 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_11 : alphaPart 809 11 = 6734571716983593394303880 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_12 : alphaPart 809 12 = 4370470527616306950454054 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_13 : alphaPart 809 13 = 5064686599536509610927159 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_14 : alphaPart 809 14 = 4834692308124081557884632 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_15 : alphaPart 809 15 = 4516941407946707435610766 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_16 : alphaPart 809 16 = 5175754256670919051415815 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_17 : alphaPart 809 17 = 4653034543530249112288206 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_18 : alphaPart 809 18 = 7606073130242792975748118 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_19 : alphaPart 809 19 = 4305124376228640389200643 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_20 : alphaPart 809 20 = 4862954956795207517740392 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_21 : alphaPart 809 21 = 5335291253325554865378244 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_22 : alphaPart 809 22 = 5231328607676249037336890 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_23 : alphaPart 809 23 = 6575109631897207737807395 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_24 : alphaPart 809 24 = 5154273731082245268240098 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_25 : alphaPart 809 25 = 6020528416481590378530924 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_26 : alphaPart 809 26 = 7372073246765088726983253 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_27 : alphaPart 809 27 = 6227806740300555180990649 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_28 : alphaPart 809 28 = 6520143042977632516871216 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_29 : alphaPart 809 29 = 4539052197043453258360150 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_30 : alphaPart 809 30 = 7362322666903181408373021 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_31 : alphaPart 809 31 = 6414907785415137101012800 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_32 : alphaPart 809 32 = 4425796960755355613227985 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_33 : alphaPart 809 33 = 5073024865485476836194267 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_34 : alphaPart 809 34 = 5571451720913636962571910 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_35 : alphaPart 809 35 = 6383133387323167198166735 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_36 : alphaPart 809 36 = 5498990374999765605502836 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_37 : alphaPart 809 37 = 4210555050552870473552403 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_38 : alphaPart 809 38 = 5712338282734018171503813 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_39 : alphaPart 809 39 = 5339930050405780757364115 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_40 : alphaPart 809 40 = 6759491852994140872796840 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_41 : alphaPart 809 41 = 3787148811673241071454084 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_42 : alphaPart 809 42 = 7706662181816603891713965 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_43 : alphaPart 809 43 = 6666230420016284729332471 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_44 : alphaPart 809 44 = 5071898930812392235670885 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_45 : alphaPart 809 45 = 6410805665637630286302443 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_46 : alphaPart 809 46 = 6815076630506146012427425 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_47 : alphaPart 809 47 = 3619872315144208215604305 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_48 : alphaPart 809 48 = 4965511027621771931367342 := by
  rw [alpha_special_eq_809]
  decide +kernel
theorem alpha_part_809_49 : alphaPart 809 49 = 5336697137653104744049414 := by
  rw [alpha_special_eq_809]
  decide +kernel

def alphaValues809 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6603920861332422652981676 else (if b < 2 then 3395947757699785161914254 else 6905124417516598317925699)) else (if b < 4 then 5323584718334960571973551 else (if b < 5 then 4768626194282194871422572 else 5275377325329898106587074))) else (if b < 9 then (if b < 7 then 4640070440598843696318450 else (if b < 8 then 4084938536375277202233962 else 6476334426819658557982575)) else (if b < 10 then 3238864453205757923461499 else (if b < 11 then 4868695069098845137364332 else 6734571716983593394303880)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4370470527616306950454054 else (if b < 14 then 5064686599536509610927159 else 4834692308124081557884632)) else (if b < 16 then 4516941407946707435610766 else (if b < 17 then 5175754256670919051415815 else 4653034543530249112288206))) else (if b < 21 then (if b < 19 then 7606073130242792975748118 else (if b < 20 then 4305124376228640389200643 else 4862954956795207517740392)) else (if b < 23 then (if b < 22 then 5335291253325554865378244 else 5231328607676249037336890) else (if b < 24 then 6575109631897207737807395 else 5154273731082245268240098))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6020528416481590378530924 else (if b < 27 then 7372073246765088726983253 else 6227806740300555180990649)) else (if b < 29 then 6520143042977632516871216 else (if b < 30 then 4539052197043453258360150 else 7362322666903181408373021))) else (if b < 34 then (if b < 32 then 6414907785415137101012800 else (if b < 33 then 4425796960755355613227985 else 5073024865485476836194267)) else (if b < 35 then 5571451720913636962571910 else (if b < 36 then 6383133387323167198166735 else 5498990374999765605502836)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4210555050552870473552403 else (if b < 39 then 5712338282734018171503813 else 5339930050405780757364115)) else (if b < 41 then 6759491852994140872796840 else (if b < 42 then 3787148811673241071454084 else 7706662181816603891713965))) else (if b < 46 then (if b < 44 then 6666230420016284729332471 else (if b < 45 then 5071898930812392235670885 else 6410805665637630286302443)) else (if b < 48 then (if b < 47 then 6815076630506146012427425 else 3619872315144208215604305) else (if b < 49 then 4965511027621771931367342 else 5336697137653104744049414))))))

theorem alpha_row_809 : alphaRow 809 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 809 380000000000000000000000000 alphaValues809
  · intro b
    fin_cases b
    · exact alpha_part_809_0
    · exact alpha_part_809_1
    · exact alpha_part_809_2
    · exact alpha_part_809_3
    · exact alpha_part_809_4
    · exact alpha_part_809_5
    · exact alpha_part_809_6
    · exact alpha_part_809_7
    · exact alpha_part_809_8
    · exact alpha_part_809_9
    · exact alpha_part_809_10
    · exact alpha_part_809_11
    · exact alpha_part_809_12
    · exact alpha_part_809_13
    · exact alpha_part_809_14
    · exact alpha_part_809_15
    · exact alpha_part_809_16
    · exact alpha_part_809_17
    · exact alpha_part_809_18
    · exact alpha_part_809_19
    · exact alpha_part_809_20
    · exact alpha_part_809_21
    · exact alpha_part_809_22
    · exact alpha_part_809_23
    · exact alpha_part_809_24
    · exact alpha_part_809_25
    · exact alpha_part_809_26
    · exact alpha_part_809_27
    · exact alpha_part_809_28
    · exact alpha_part_809_29
    · exact alpha_part_809_30
    · exact alpha_part_809_31
    · exact alpha_part_809_32
    · exact alpha_part_809_33
    · exact alpha_part_809_34
    · exact alpha_part_809_35
    · exact alpha_part_809_36
    · exact alpha_part_809_37
    · exact alpha_part_809_38
    · exact alpha_part_809_39
    · exact alpha_part_809_40
    · exact alpha_part_809_41
    · exact alpha_part_809_42
    · exact alpha_part_809_43
    · exact alpha_part_809_44
    · exact alpha_part_809_45
    · exact alpha_part_809_46
    · exact alpha_part_809_47
    · exact alpha_part_809_48
    · exact alpha_part_809_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
