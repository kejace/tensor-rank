module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized310 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r491 col / rDen col % 65536) + 1121683980368923378503568 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r501 col / rDen col % 65536) + 1220322283860739808802050 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r511 col / rDen col % 65536) + 1196779983176910057699154 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r521 col / rDen col % 65536) + 1239276844347547834112635 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r531 col / rDen col % 65536) + 1225626199150048699388937 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r541 col / rDen col % 65536) + 1103120427713682891670201 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r551 col / rDen col % 65536) + 1183897882074782153377792 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r561 col / rDen col % 65536) + 1044533522153673889393012 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r571 col / rDen col % 65536) + 1308450271431887017407041 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r581 col / rDen col % 65536) + 766237168096420952207218 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r591 col / rDen col % 65536) + 1225696968429039747753160 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r601 col / rDen col % 65536) + 1312103881821669847355022 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r611 col / rDen col % 65536) + 1234891453760284443155521 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r621 col / rDen col % 65536) + 1229699578001603465176466 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r631 col / rDen col % 65536) + 1130261214048474942692455 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r641 col / rDen col % 65536) + 1254994465932950632314547 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r651 col / rDen col % 65536) + 1274048333116850421884596 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r661 col / rDen col % 65536) + 1200450918297989133405581 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r671 col / rDen col % 65536) + 1212712841408838311165011 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r681 col / rDen col % 65536) + 1207785887796856469388084 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r691 col / rDen col % 65536) + 1253179086667319099951587 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r701 col / rDen col % 65536) + 1296943817617775241153145 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r711 col / rDen col % 65536) + 1213476647875070683704436 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r721 col / rDen col % 65536) + 1216760285502947933709436 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r731 col / rDen col % 65536) + 1138040574093598151623333 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r741 col / rDen col % 65536) + 1358702626303961342715640 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r751 col / rDen col % 65536) + 1499096644040559308052109 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r761 col / rDen col % 65536) + 1189376712312886084632577 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r771 col / rDen col % 65536) + 1252077520473579922942933 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r781 col / rDen col % 65536) + 1142191740916567575082656 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r791 col / rDen col % 65536) + 1203928881792455158106791 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r801 col / rDen col % 65536) + 1104008293176420996986824 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r811 col / rDen col % 65536) + 1193327376704992318121866 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r821 col / rDen col % 65536) + 1222304871383899906912601 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r831 col / rDen col % 65536) + 1143600528856144126840604 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r841 col / rDen col % 65536) + 1238676930283340676598460 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r851 col / rDen col % 65536) + 1171950049174839201959180 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r861 col / rDen col % 65536) + 1215206075763357001974696 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r871 col / rDen col % 65536) + 1277529404635170038010467 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r881 col / rDen col % 65536) + 1241351947990842450321750 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r891 col / rDen col % 65536) + 1230020035941333729300051 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r901 col / rDen col % 65536) + 1235246801929443567005170 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r911 col / rDen col % 65536) + 1238363566752946975694711 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r921 col / rDen col % 65536) + 1166789144123001324839676 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r931 col / rDen col % 65536) + 1247654900088588880124905 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r941 col / rDen col % 65536) + 1285857087820844925344998 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r951 col / rDen col % 65536) + 1573351796528946672512297 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r961 col / rDen col % 65536) + 1191534627770556331878040 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r971 col / rDen col % 65536) + 1186566850483586195276534 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176836659899493639057843200 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_310 (col : Nat) : specialized310 col = jrNat 310 col := by
  rfl

def alphaSpecial310 (b : Nat) : Nat :=
  sumNat (fun j => (specialized310 (20*b+j) - if 310 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_310 (b : Nat) : alphaPart 310 b = alphaSpecial310 b := by
  unfold alphaPart alphaSpecial310
  simp only [specialized_correct_310]

theorem alpha_part_310_0 : alphaPart 310 0 = 4602534795794749845967252 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_1 : alphaPart 310 1 = 3107853834676452242277665 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_2 : alphaPart 310 2 = 4110338061477409599400085 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_3 : alphaPart 310 3 = 5391613945989524437529022 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_4 : alphaPart 310 4 = 4471411127956013796832391 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_5 : alphaPart 310 5 = 4874095824268091274176229 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_6 : alphaPart 310 6 = 6340987396775381430066218 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_7 : alphaPart 310 7 = 5304914452663774509116807 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_8 : alphaPart 310 8 = 4299891763587765985064577 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_9 : alphaPart 310 9 = 4961160740829253630840872 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_10 : alphaPart 310 10 = 5798221596373903301437873 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_11 : alphaPart 310 11 = 7010093624748137727240876 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_12 : alphaPart 310 12 = 7751674349109194095864316 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_13 : alphaPart 310 13 = 5439023868990369686900208 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_14 : alphaPart 310 14 = 5763412476587706990659666 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_15 : alphaPart 310 15 = 6029025784831743155555451 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_16 : alphaPart 310 16 = 3425936637820242883475541 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_17 : alphaPart 310 17 = 4804494094890712292457596 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_18 : alphaPart 310 18 = 4351268996105010781183220 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_19 : alphaPart 310 19 = 5729721738800524207062583 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_20 : alphaPart 310 20 = 4521218881485191395758626 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_21 : alphaPart 310 21 = 5781089618489660002510232 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_22 : alphaPart 310 22 = 4206388785772650500897805 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_23 : alphaPart 310 23 = 5263554643240406703410342 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_24 : alphaPart 310 24 = 6463197539510112104197539 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_25 : alphaPart 310 25 = 3710770393062507807918830 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_26 : alphaPart 310 26 = 3583950977860367564682541 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_27 : alphaPart 310 27 = 4532241212573673160055185 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_28 : alphaPart 310 28 = 5026648736897256558440832 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_29 : alphaPart 310 29 = 3755341040001988190060106 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_30 : alphaPart 310 30 = 5229291215801560786325390 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_31 : alphaPart 310 31 = 2633054696710649867471814 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_32 : alphaPart 310 32 = 5443541484529171476409524 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_33 : alphaPart 310 33 = 4208679587611733343850774 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_34 : alphaPart 310 34 = 3755463789239240552623052 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_35 : alphaPart 310 35 = 6006747103194482320504089 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_36 : alphaPart 310 36 = 5364447557842743346633771 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_37 : alphaPart 310 37 = 5667692431520634099579490 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_38 : alphaPart 310 38 = 4310742233210763448151879 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_39 : alphaPart 310 39 = 5493210713562965541508876 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_40 : alphaPart 310 40 = 4311679725307741940178695 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_41 : alphaPart 310 41 = 3596659141744415764909723 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_42 : alphaPart 310 42 = 6103248632252941829053575 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_43 : alphaPart 310 43 = 3801420811732490757125547 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_44 : alphaPart 310 44 = 6551335084286119327857389 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_45 : alphaPart 310 45 = 4835204482403768194225617 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_46 : alphaPart 310 46 = 4868700032675690620201982 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_47 : alphaPart 310 47 = 4427566253903651426961997 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_48 : alphaPart 310 48 = 5544704592576538224313636 := by
  rw [alpha_special_eq_310]
  decide +kernel
theorem alpha_part_310_49 : alphaPart 310 49 = 6789026436028978367256748 := by
  rw [alpha_special_eq_310]
  decide +kernel

def alphaValues310 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4602534795794749845967252 else (if b < 2 then 3107853834676452242277665 else 4110338061477409599400085)) else (if b < 4 then 5391613945989524437529022 else (if b < 5 then 4471411127956013796832391 else 4874095824268091274176229))) else (if b < 9 then (if b < 7 then 6340987396775381430066218 else (if b < 8 then 5304914452663774509116807 else 4299891763587765985064577)) else (if b < 10 then 4961160740829253630840872 else (if b < 11 then 5798221596373903301437873 else 7010093624748137727240876)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7751674349109194095864316 else (if b < 14 then 5439023868990369686900208 else 5763412476587706990659666)) else (if b < 16 then 6029025784831743155555451 else (if b < 17 then 3425936637820242883475541 else 4804494094890712292457596))) else (if b < 21 then (if b < 19 then 4351268996105010781183220 else (if b < 20 then 5729721738800524207062583 else 4521218881485191395758626)) else (if b < 23 then (if b < 22 then 5781089618489660002510232 else 4206388785772650500897805) else (if b < 24 then 5263554643240406703410342 else 6463197539510112104197539))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3710770393062507807918830 else (if b < 27 then 3583950977860367564682541 else 4532241212573673160055185)) else (if b < 29 then 5026648736897256558440832 else (if b < 30 then 3755341040001988190060106 else 5229291215801560786325390))) else (if b < 34 then (if b < 32 then 2633054696710649867471814 else (if b < 33 then 5443541484529171476409524 else 4208679587611733343850774)) else (if b < 35 then 3755463789239240552623052 else (if b < 36 then 6006747103194482320504089 else 5364447557842743346633771)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5667692431520634099579490 else (if b < 39 then 4310742233210763448151879 else 5493210713562965541508876)) else (if b < 41 then 4311679725307741940178695 else (if b < 42 then 3596659141744415764909723 else 6103248632252941829053575))) else (if b < 46 then (if b < 44 then 3801420811732490757125547 else (if b < 45 then 6551335084286119327857389 else 4835204482403768194225617)) else (if b < 48 then (if b < 47 then 4868700032675690620201982 else 4427566253903651426961997) else (if b < 49 then 5544704592576538224313636 else 6789026436028978367256748))))))

theorem alpha_row_310 : alphaRow 310 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 310 380000000000000000000000000 alphaValues310
  · intro b
    fin_cases b
    · exact alpha_part_310_0
    · exact alpha_part_310_1
    · exact alpha_part_310_2
    · exact alpha_part_310_3
    · exact alpha_part_310_4
    · exact alpha_part_310_5
    · exact alpha_part_310_6
    · exact alpha_part_310_7
    · exact alpha_part_310_8
    · exact alpha_part_310_9
    · exact alpha_part_310_10
    · exact alpha_part_310_11
    · exact alpha_part_310_12
    · exact alpha_part_310_13
    · exact alpha_part_310_14
    · exact alpha_part_310_15
    · exact alpha_part_310_16
    · exact alpha_part_310_17
    · exact alpha_part_310_18
    · exact alpha_part_310_19
    · exact alpha_part_310_20
    · exact alpha_part_310_21
    · exact alpha_part_310_22
    · exact alpha_part_310_23
    · exact alpha_part_310_24
    · exact alpha_part_310_25
    · exact alpha_part_310_26
    · exact alpha_part_310_27
    · exact alpha_part_310_28
    · exact alpha_part_310_29
    · exact alpha_part_310_30
    · exact alpha_part_310_31
    · exact alpha_part_310_32
    · exact alpha_part_310_33
    · exact alpha_part_310_34
    · exact alpha_part_310_35
    · exact alpha_part_310_36
    · exact alpha_part_310_37
    · exact alpha_part_310_38
    · exact alpha_part_310_39
    · exact alpha_part_310_40
    · exact alpha_part_310_41
    · exact alpha_part_310_42
    · exact alpha_part_310_43
    · exact alpha_part_310_44
    · exact alpha_part_310_45
    · exact alpha_part_310_46
    · exact alpha_part_310_47
    · exact alpha_part_310_48
    · exact alpha_part_310_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
