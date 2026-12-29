module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized805 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1312144920889693514418026 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r985 col / rDen col % 65536))) + (1196455924013558113859680 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r995 col / rDen col % 65536))) + (1146683618582581307299534 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1005 col / rDen col % 65536))) + (1168615836021307629965314 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1015 col / rDen col % 65536))) + (1400748904378677666265309 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1025 col / rDen col % 65536))) + (1273097789584468121860352 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1035 col / rDen col % 65536))) + (1290377974099839829734118 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1045 col / rDen col % 65536))) + (1193898253980809596042228 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1055 col / rDen col % 65536))) + (1218761944758371980667788 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1065 col / rDen col % 65536))) + (1237499468624335642325515 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1075 col / rDen col % 65536))) + (1223740033273125138393511 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1085 col / rDen col % 65536))) + (1202535411011835699384576 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1095 col / rDen col % 65536))) + (1158987334020322641887021 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1105 col / rDen col % 65536))) + (911233663085135379869120 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1115 col / rDen col % 65536))) + (1228025057425737848782816 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1125 col / rDen col % 65536))) + (1363826955122187749995728 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1135 col / rDen col % 65536))) + (1127948356284214053105266 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1145 col / rDen col % 65536))) + (1135539395026693156801984 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1155 col / rDen col % 65536))) + (1270293108589962338783200 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1165 col / rDen col % 65536))) + (1218568819252306786628716 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1175 col / rDen col % 65536))) + (1219081607703803881434244 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1185 col / rDen col % 65536))) + (1073399520344760831572160 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1195 col / rDen col % 65536))) + (1189977413094423063642242 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1205 col / rDen col % 65536))) + (1234036146042351561423592 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1215 col / rDen col % 65536))) + (1181783579671577992960901 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1225 col / rDen col % 65536))) + (1248131021223461265026562 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1235 col / rDen col % 65536))) + (985813357012917864809610 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1245 col / rDen col % 65536))) + (1195679343727873020070226 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1255 col / rDen col % 65536))) + (1238493497521469159657506 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1265 col / rDen col % 65536))) + (1213070812201291639539120 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1275 col / rDen col % 65536))) + (1218745061006764759057516 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1285 col / rDen col % 65536))) + (1262483727060106513345954 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1295 col / rDen col % 65536))) + (1218459836744693173819008 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1305 col / rDen col % 65536))) + (1190170037274292263465124 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1315 col / rDen col % 65536))) + (1072222786219559141795776 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1325 col / rDen col % 65536))) + (1162595919671609198480304 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1335 col / rDen col % 65536))) + (1193738902570186683944800 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1345 col / rDen col % 65536))) + (1151552698086860686361097 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1355 col / rDen col % 65536))) + (1099291081357917915878887 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1365 col / rDen col % 65536))) + (1220605713578829703803008 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1375 col / rDen col % 65536))) + (1293417085825728073239616 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1385 col / rDen col % 65536))) + (1127026312902723561135088 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1395 col / rDen col % 65536))) + (1020288872644857172678965 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1405 col / rDen col % 65536))) + (1314730960326370165015043 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1415 col / rDen col % 65536))) + (1373904066352643365226074 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1425 col / rDen col % 65536))) + (1368862021313273045570554 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1435 col / rDen col % 65536))) + (1208339534899267611834347 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1445 col / rDen col % 65536))) + (1474643227910907155090440 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1455 col / rDen col % 65536))) + (1067162619154409878772376 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178318105044838372384074859 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_805 (col : Nat) : specialized805 col = jrNat 805 col := by
  rfl

def alphaSpecial805 (b : Nat) : Nat :=
  sumNat (fun j => (specialized805 (20*b+j) - if 805 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_805 (b : Nat) : alphaPart 805 b = alphaSpecial805 b := by
  unfold alphaPart alphaSpecial805
  simp only [specialized_correct_805]

theorem alpha_part_805_0 : alphaPart 805 0 = 7158582543798035233895950 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_1 : alphaPart 805 1 = 5430249623898092201444185 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_2 : alphaPart 805 2 = 5364673663189629843232265 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_3 : alphaPart 805 3 = 5811912532390668933482495 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_4 : alphaPart 805 4 = 5193488766691171558232076 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_5 : alphaPart 805 5 = 6329577957782449207677074 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_6 : alphaPart 805 6 = 6432968303508192068515634 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_7 : alphaPart 805 7 = 6613368098214849560955987 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_8 : alphaPart 805 8 = 4609289237728659295443890 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_9 : alphaPart 805 9 = 5537311003084227342436070 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_10 : alphaPart 805 10 = 6131356276573225523427663 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_11 : alphaPart 805 11 = 4153660876772879553275644 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_12 : alphaPart 805 12 = 5592970036849381418902129 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_13 : alphaPart 805 13 = 7121380970566025783079411 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_14 : alphaPart 805 14 = 5823061195702105032506737 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_15 : alphaPart 805 15 = 5467939695963066751302666 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_16 : alphaPart 805 16 = 3738816142570051427207734 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_17 : alphaPart 805 17 = 6501740212931989936121605 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_18 : alphaPart 805 18 = 4859698651839543346590925 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_19 : alphaPart 805 19 = 4976253834581973909396227 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_20 : alphaPart 805 20 = 4139234875535330169239777 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_21 : alphaPart 805 21 = 7272404458254970424353270 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_22 : alphaPart 805 22 = 6985705106603793060094786 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_23 : alphaPart 805 23 = 5273025847195385650494027 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_24 : alphaPart 805 24 = 5560687421806496252280713 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_25 : alphaPart 805 25 = 5359085351324183980175370 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_26 : alphaPart 805 26 = 5031369820869991329504846 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_27 : alphaPart 805 27 = 3201983820768167094962165 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_28 : alphaPart 805 28 = 6455614135354664012268236 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_29 : alphaPart 805 29 = 6350713566530454546709488 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_30 : alphaPart 805 30 = 5018031638151811308584674 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_31 : alphaPart 805 31 = 5448469933081933393573659 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_32 : alphaPart 805 32 = 4973765038050624141800277 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_33 : alphaPart 805 33 = 5060953477227552286708315 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_34 : alphaPart 805 34 = 4602617849506124667825037 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_35 : alphaPart 805 35 = 4913435289881742928586700 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_36 : alphaPart 805 36 = 5023784745645908273662161 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_37 : alphaPart 805 37 = 5500901116207762769473825 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_38 : alphaPart 805 38 = 5598150266834202448785240 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_39 : alphaPart 805 39 = 4984466545386466960609573 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_40 : alphaPart 805 40 = 5240970533364303780816894 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_41 : alphaPart 805 41 = 4991833465930092709985193 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_42 : alphaPart 805 42 = 6704622647237938264122701 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_43 : alphaPart 805 43 = 6062459116167786569621037 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_44 : alphaPart 805 44 = 6827892170058048575535936 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_45 : alphaPart 805 45 = 4372294970403168141084975 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_46 : alphaPart 805 46 = 5071494882135285121043885 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_47 : alphaPart 805 47 = 5633126712778596582798064 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_48 : alphaPart 805 48 = 4848668502270750971987796 := by
  rw [alpha_special_eq_805]
  decide +kernel
theorem alpha_part_805_49 : alphaPart 805 49 = 5748305508329349047388627 := by
  rw [alpha_special_eq_805]
  decide +kernel

def alphaValues805 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7158582543798035233895950 else (if b < 2 then 5430249623898092201444185 else 5364673663189629843232265)) else (if b < 4 then 5811912532390668933482495 else (if b < 5 then 5193488766691171558232076 else 6329577957782449207677074))) else (if b < 9 then (if b < 7 then 6432968303508192068515634 else (if b < 8 then 6613368098214849560955987 else 4609289237728659295443890)) else (if b < 10 then 5537311003084227342436070 else (if b < 11 then 6131356276573225523427663 else 4153660876772879553275644)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5592970036849381418902129 else (if b < 14 then 7121380970566025783079411 else 5823061195702105032506737)) else (if b < 16 then 5467939695963066751302666 else (if b < 17 then 3738816142570051427207734 else 6501740212931989936121605))) else (if b < 21 then (if b < 19 then 4859698651839543346590925 else (if b < 20 then 4976253834581973909396227 else 4139234875535330169239777)) else (if b < 23 then (if b < 22 then 7272404458254970424353270 else 6985705106603793060094786) else (if b < 24 then 5273025847195385650494027 else 5560687421806496252280713))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5359085351324183980175370 else (if b < 27 then 5031369820869991329504846 else 3201983820768167094962165)) else (if b < 29 then 6455614135354664012268236 else (if b < 30 then 6350713566530454546709488 else 5018031638151811308584674))) else (if b < 34 then (if b < 32 then 5448469933081933393573659 else (if b < 33 then 4973765038050624141800277 else 5060953477227552286708315)) else (if b < 35 then 4602617849506124667825037 else (if b < 36 then 4913435289881742928586700 else 5023784745645908273662161)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5500901116207762769473825 else (if b < 39 then 5598150266834202448785240 else 4984466545386466960609573)) else (if b < 41 then 5240970533364303780816894 else (if b < 42 then 4991833465930092709985193 else 6704622647237938264122701))) else (if b < 46 then (if b < 44 then 6062459116167786569621037 else (if b < 45 then 6827892170058048575535936 else 4372294970403168141084975)) else (if b < 48 then (if b < 47 then 5071494882135285121043885 else 5633126712778596582798064) else (if b < 49 then 4848668502270750971987796 else 5748305508329349047388627))))))

theorem alpha_row_805 : alphaRow 805 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 805 380000000000000000000000000 alphaValues805
  · intro b
    fin_cases b
    · exact alpha_part_805_0
    · exact alpha_part_805_1
    · exact alpha_part_805_2
    · exact alpha_part_805_3
    · exact alpha_part_805_4
    · exact alpha_part_805_5
    · exact alpha_part_805_6
    · exact alpha_part_805_7
    · exact alpha_part_805_8
    · exact alpha_part_805_9
    · exact alpha_part_805_10
    · exact alpha_part_805_11
    · exact alpha_part_805_12
    · exact alpha_part_805_13
    · exact alpha_part_805_14
    · exact alpha_part_805_15
    · exact alpha_part_805_16
    · exact alpha_part_805_17
    · exact alpha_part_805_18
    · exact alpha_part_805_19
    · exact alpha_part_805_20
    · exact alpha_part_805_21
    · exact alpha_part_805_22
    · exact alpha_part_805_23
    · exact alpha_part_805_24
    · exact alpha_part_805_25
    · exact alpha_part_805_26
    · exact alpha_part_805_27
    · exact alpha_part_805_28
    · exact alpha_part_805_29
    · exact alpha_part_805_30
    · exact alpha_part_805_31
    · exact alpha_part_805_32
    · exact alpha_part_805_33
    · exact alpha_part_805_34
    · exact alpha_part_805_35
    · exact alpha_part_805_36
    · exact alpha_part_805_37
    · exact alpha_part_805_38
    · exact alpha_part_805_39
    · exact alpha_part_805_40
    · exact alpha_part_805_41
    · exact alpha_part_805_42
    · exact alpha_part_805_43
    · exact alpha_part_805_44
    · exact alpha_part_805_45
    · exact alpha_part_805_46
    · exact alpha_part_805_47
    · exact alpha_part_805_48
    · exact alpha_part_805_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
