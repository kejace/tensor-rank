module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized390 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178357526750562139038741477 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_390 (col : Nat) : specialized390 col = jrNat 390 col := by
  rfl

def alphaSpecial390 (b : Nat) : Nat :=
  sumNat (fun j => (specialized390 (20*b+j) - if 390 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_390 (b : Nat) : alphaPart 390 b = alphaSpecial390 b := by
  unfold alphaPart alphaSpecial390
  simp only [specialized_correct_390]

theorem alpha_part_390_0 : alphaPart 390 0 = 4238938538257926256635787 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_1 : alphaPart 390 1 = 4823312890015538980686626 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_2 : alphaPart 390 2 = 4876822648640364647458134 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_3 : alphaPart 390 3 = 5243390714241245480943951 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_4 : alphaPart 390 4 = 3937927792957623811163896 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_5 : alphaPart 390 5 = 4617660938521803232661539 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_6 : alphaPart 390 6 = 5382897908252581276644213 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_7 : alphaPart 390 7 = 5150389877830849824363712 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_8 : alphaPart 390 8 = 3445780626639309030101787 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_9 : alphaPart 390 9 = 4551979820428013355979389 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_10 : alphaPart 390 10 = 4891530277128645765240293 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_11 : alphaPart 390 11 = 4438816531091604327079749 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_12 : alphaPart 390 12 = 4272092888385402717347220 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_13 : alphaPart 390 13 = 3895865294085041785861860 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_14 : alphaPart 390 14 = 6005700085150919346889157 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_15 : alphaPart 390 15 = 4829945334288445633836998 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_16 : alphaPart 390 16 = 4738861114184922380401428 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_17 : alphaPart 390 17 = 4458183545942067486771968 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_18 : alphaPart 390 18 = 6074538186311449755328792 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_19 : alphaPart 390 19 = 4461178091906583969483460 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_20 : alphaPart 390 20 = 4435811990242208367427000 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_21 : alphaPart 390 21 = 4358033819632323773410956 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_22 : alphaPart 390 22 = 4630950329109839719816374 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_23 : alphaPart 390 23 = 3955806759218379998772743 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_24 : alphaPart 390 24 = 4163195635105029332652148 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_25 : alphaPart 390 25 = 4903712641728545604549725 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_26 : alphaPart 390 26 = 4328625746522799879270339 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_27 : alphaPart 390 27 = 5055112445556108239138068 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_28 : alphaPart 390 28 = 4567411071729690172106365 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_29 : alphaPart 390 29 = 3822913247655688636790152 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_30 : alphaPart 390 30 = 5139292377391438276850996 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_31 : alphaPart 390 31 = 4297121257713481991095437 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_32 : alphaPart 390 32 = 4761081676620826805504127 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_33 : alphaPart 390 33 = 3832213658535353576764547 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_34 : alphaPart 390 34 = 4211571709625424475435982 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_35 : alphaPart 390 35 = 4685666154453935112842367 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_36 : alphaPart 390 36 = 5414148533716716659444621 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_37 : alphaPart 390 37 = 5097080422817609268944978 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_38 : alphaPart 390 38 = 5166131119538514040975950 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_39 : alphaPart 390 39 = 4526954077542748035681126 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_40 : alphaPart 390 40 = 5110431928424870197919378 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_41 : alphaPart 390 41 = 5212301158614551671443431 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_42 : alphaPart 390 42 = 5121211984122254957305599 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_43 : alphaPart 390 43 = 4096021152084826352835058 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_44 : alphaPart 390 44 = 4323506141131735114904688 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_45 : alphaPart 390 45 = 4178874394709496216685048 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_46 : alphaPart 390 46 = 4649507340973926269981346 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_47 : alphaPart 390 47 = 4653899381383397234573586 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_48 : alphaPart 390 48 = 4146433462098690750426477 := by
  rw [alpha_special_eq_390]
  decide +kernel
theorem alpha_part_390_49 : alphaPart 390 49 = 3724869092547013924094449 := by
  rw [alpha_special_eq_390]
  decide +kernel

def alphaValues390 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4238938538257926256635787 else (if b < 2 then 4823312890015538980686626 else 4876822648640364647458134)) else (if b < 4 then 5243390714241245480943951 else (if b < 5 then 3937927792957623811163896 else 4617660938521803232661539))) else (if b < 9 then (if b < 7 then 5382897908252581276644213 else (if b < 8 then 5150389877830849824363712 else 3445780626639309030101787)) else (if b < 10 then 4551979820428013355979389 else (if b < 11 then 4891530277128645765240293 else 4438816531091604327079749)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4272092888385402717347220 else (if b < 14 then 3895865294085041785861860 else 6005700085150919346889157)) else (if b < 16 then 4829945334288445633836998 else (if b < 17 then 4738861114184922380401428 else 4458183545942067486771968))) else (if b < 21 then (if b < 19 then 6074538186311449755328792 else (if b < 20 then 4461178091906583969483460 else 4435811990242208367427000)) else (if b < 23 then (if b < 22 then 4358033819632323773410956 else 4630950329109839719816374) else (if b < 24 then 3955806759218379998772743 else 4163195635105029332652148))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4903712641728545604549725 else (if b < 27 then 4328625746522799879270339 else 5055112445556108239138068)) else (if b < 29 then 4567411071729690172106365 else (if b < 30 then 3822913247655688636790152 else 5139292377391438276850996))) else (if b < 34 then (if b < 32 then 4297121257713481991095437 else (if b < 33 then 4761081676620826805504127 else 3832213658535353576764547)) else (if b < 35 then 4211571709625424475435982 else (if b < 36 then 4685666154453935112842367 else 5414148533716716659444621)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5097080422817609268944978 else (if b < 39 then 5166131119538514040975950 else 4526954077542748035681126)) else (if b < 41 then 5110431928424870197919378 else (if b < 42 then 5212301158614551671443431 else 5121211984122254957305599))) else (if b < 46 then (if b < 44 then 4096021152084826352835058 else (if b < 45 then 4323506141131735114904688 else 4178874394709496216685048)) else (if b < 48 then (if b < 47 then 4649507340973926269981346 else 4653899381383397234573586) else (if b < 49 then 4146433462098690750426477 else 3724869092547013924094449))))))

theorem alpha_row_390 : alphaRow 390 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 390 380000000000000000000000000 alphaValues390
  · intro b
    fin_cases b
    · exact alpha_part_390_0
    · exact alpha_part_390_1
    · exact alpha_part_390_2
    · exact alpha_part_390_3
    · exact alpha_part_390_4
    · exact alpha_part_390_5
    · exact alpha_part_390_6
    · exact alpha_part_390_7
    · exact alpha_part_390_8
    · exact alpha_part_390_9
    · exact alpha_part_390_10
    · exact alpha_part_390_11
    · exact alpha_part_390_12
    · exact alpha_part_390_13
    · exact alpha_part_390_14
    · exact alpha_part_390_15
    · exact alpha_part_390_16
    · exact alpha_part_390_17
    · exact alpha_part_390_18
    · exact alpha_part_390_19
    · exact alpha_part_390_20
    · exact alpha_part_390_21
    · exact alpha_part_390_22
    · exact alpha_part_390_23
    · exact alpha_part_390_24
    · exact alpha_part_390_25
    · exact alpha_part_390_26
    · exact alpha_part_390_27
    · exact alpha_part_390_28
    · exact alpha_part_390_29
    · exact alpha_part_390_30
    · exact alpha_part_390_31
    · exact alpha_part_390_32
    · exact alpha_part_390_33
    · exact alpha_part_390_34
    · exact alpha_part_390_35
    · exact alpha_part_390_36
    · exact alpha_part_390_37
    · exact alpha_part_390_38
    · exact alpha_part_390_39
    · exact alpha_part_390_40
    · exact alpha_part_390_41
    · exact alpha_part_390_42
    · exact alpha_part_390_43
    · exact alpha_part_390_44
    · exact alpha_part_390_45
    · exact alpha_part_390_46
    · exact alpha_part_390_47
    · exact alpha_part_390_48
    · exact alpha_part_390_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
