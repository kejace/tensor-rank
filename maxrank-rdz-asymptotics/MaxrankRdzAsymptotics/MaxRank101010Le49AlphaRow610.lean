module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized610 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r491 col / rDen col % 65536) + 1401739960444755261812332 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r501 col / rDen col % 65536) + 1259745956093636363580600 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r511 col / rDen col % 65536) + 1193505295445586782455477 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r521 col / rDen col % 65536) + 1310349993804645102968090 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r531 col / rDen col % 65536) + 862084247061102237185956 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r541 col / rDen col % 65536) + 1317877743048878164052062 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r551 col / rDen col % 65536) + 1218302741466274344219920 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r561 col / rDen col % 65536) + 1225785536477138254123528 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r571 col / rDen col % 65536) + 1065351344190071620774566 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r581 col / rDen col % 65536) + 1283396070944698843594279 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r591 col / rDen col % 65536) + 1214819318471724651433276 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r601 col / rDen col % 65536) + 1313503733145363036839720 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r611 col / rDen col % 65536) + 1268285865235707216321046 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r621 col / rDen col % 65536) + 1175289033484097017103666 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r631 col / rDen col % 65536) + 1314672883949962070866249 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r641 col / rDen col % 65536) + 1222593614564105162253931 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r651 col / rDen col % 65536) + 1170908030241600402136810 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r661 col / rDen col % 65536) + 1189272201192634677156404 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r671 col / rDen col % 65536) + 1202377291213318611626551 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r681 col / rDen col % 65536) + 1205390614850455906753728 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r691 col / rDen col % 65536) + 1219023543594875873332853 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r701 col / rDen col % 65536) + 1276107179497033115772572 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r711 col / rDen col % 65536) + 1207099986889382337480616 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r721 col / rDen col % 65536) + 1156998512164241792892196 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r731 col / rDen col % 65536) + 1235738105546587171925890 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r741 col / rDen col % 65536) + 1066264147363617615028006 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r751 col / rDen col % 65536) + 1200383745608484450216355 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r761 col / rDen col % 65536) + 1201558254946187782284226 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r771 col / rDen col % 65536) + 1223577019719874629244573 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r781 col / rDen col % 65536) + 1175032211190859718474136 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r791 col / rDen col % 65536) + 1204564418858167574313276 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r801 col / rDen col % 65536) + 1347253347594845974438822 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r811 col / rDen col % 65536) + 1228520240597084936158580 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r821 col / rDen col % 65536) + 1253114684076932044496426 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r831 col / rDen col % 65536) + 1264276072051503399783292 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r841 col / rDen col % 65536) + 1185724484420442867361024 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r851 col / rDen col % 65536) + 980292144776286131604550 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r861 col / rDen col % 65536) + 1200413759749858314188896 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r871 col / rDen col % 65536) + 1169089644309001783280995 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r881 col / rDen col % 65536) + 1180526380612837590304618 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r891 col / rDen col % 65536) + 1206259067438288661501841 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r901 col / rDen col % 65536) + 1184099340170679708336142 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r911 col / rDen col % 65536) + 1336578875134670294028604 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r921 col / rDen col % 65536) + 1139550404823946385653676 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r931 col / rDen col % 65536) + 901232375697129152520652 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r941 col / rDen col % 65536) + 1231915493822220599334086 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r951 col / rDen col % 65536) + 1151928953335114116317996 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r961 col / rDen col % 65536) + 1253677058350972333008413 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r971 col / rDen col % 65536) + 1213838572749516657362174 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 175794635091202037655294407 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_610 (col : Nat) : specialized610 col = jrNat 610 col := by
  rfl

def alphaSpecial610 (b : Nat) : Nat :=
  sumNat (fun j => (specialized610 (20*b+j) - if 610 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_610 (b : Nat) : alphaPart 610 b = alphaSpecial610 b := by
  unfold alphaPart alphaSpecial610
  simp only [specialized_correct_610]

theorem alpha_part_610_0 : alphaPart 610 0 = 5645525257990172007316890 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_1 : alphaPart 610 1 = 4334006268314293528323767 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_2 : alphaPart 610 2 = 5052477899809992319797549 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_3 : alphaPart 610 3 = 3922945017483226571987304 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_4 : alphaPart 610 4 = 3940861066851458432049287 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_5 : alphaPart 610 5 = 5494541238768981173439167 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_6 : alphaPart 610 6 = 5020833510136631090608542 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_7 : alphaPart 610 7 = 6780216791072245104010056 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_8 : alphaPart 610 8 = 4486114080310456315543564 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_9 : alphaPart 610 9 = 5280833954975498361157887 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_10 : alphaPart 610 10 = 5161337060093824763992776 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_11 : alphaPart 610 11 = 3608691156943821264422482 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_12 : alphaPart 610 12 = 4409259227047232964376387 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_13 : alphaPart 610 13 = 5495157519780914783058968 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_14 : alphaPart 610 14 = 4845674411896209382966368 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_15 : alphaPart 610 15 = 5324689525752211779332639 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_16 : alphaPart 610 16 = 5184058091947724253205865 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_17 : alphaPart 610 17 = 4298896540736938551674088 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_18 : alphaPart 610 18 = 4803309800468149220229744 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_19 : alphaPart 610 19 = 4092989212175827974290992 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_20 : alphaPart 610 20 = 4147857575017149590953948 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_21 : alphaPart 610 21 = 7133845631070970609182861 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_22 : alphaPart 610 22 = 4929834114939484132513526 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_23 : alphaPart 610 23 = 6179574377915169671657321 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_24 : alphaPart 610 24 = 4939880112566757922507062 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_25 : alphaPart 610 25 = 6418780928002546074092081 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_26 : alphaPart 610 26 = 4258918481953906990462028 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_27 : alphaPart 610 27 = 4146261937249169633266526 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_28 : alphaPart 610 28 = 4753078021728972049856197 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_29 : alphaPart 610 29 = 3344860484372955745659738 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_30 : alphaPart 610 30 = 4403917116111866195157401 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_31 : alphaPart 610 31 = 4924796612315553183476041 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_32 : alphaPart 610 32 = 5868052320930315349766969 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_33 : alphaPart 610 33 = 5472834041624453817511200 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_34 : alphaPart 610 34 = 5446814712040272969241205 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_35 : alphaPart 610 35 = 5721792222844974242419885 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_36 : alphaPart 610 36 = 4061853621331389493100511 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_37 : alphaPart 610 37 = 5075659442914528158464638 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_38 : alphaPart 610 38 = 5454644590401272550319172 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_39 : alphaPart 610 39 = 4165207859473708544753416 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_40 : alphaPart 610 40 = 7144834175312920542923973 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_41 : alphaPart 610 41 = 4931060452269012293267603 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_42 : alphaPart 610 42 = 5473924504552029923468434 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_43 : alphaPart 610 43 = 5694556782802051873491534 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_44 : alphaPart 610 44 = 5520019793570556896183514 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_45 : alphaPart 610 45 = 6088356914150587890837448 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_46 : alphaPart 610 46 = 4923259160501063994779277 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_47 : alphaPart 610 47 = 6003075634930846073227114 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_48 : alphaPart 610 48 = 6061037026652949973797360 := by
  rw [alpha_special_eq_610]
  decide +kernel
theorem alpha_part_610_49 : alphaPart 610 49 = 4246790337522320026955534 := by
  rw [alpha_special_eq_610]
  decide +kernel

def alphaValues610 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5645525257990172007316890 else (if b < 2 then 4334006268314293528323767 else 5052477899809992319797549)) else (if b < 4 then 3922945017483226571987304 else (if b < 5 then 3940861066851458432049287 else 5494541238768981173439167))) else (if b < 9 then (if b < 7 then 5020833510136631090608542 else (if b < 8 then 6780216791072245104010056 else 4486114080310456315543564)) else (if b < 10 then 5280833954975498361157887 else (if b < 11 then 5161337060093824763992776 else 3608691156943821264422482)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4409259227047232964376387 else (if b < 14 then 5495157519780914783058968 else 4845674411896209382966368)) else (if b < 16 then 5324689525752211779332639 else (if b < 17 then 5184058091947724253205865 else 4298896540736938551674088))) else (if b < 21 then (if b < 19 then 4803309800468149220229744 else (if b < 20 then 4092989212175827974290992 else 4147857575017149590953948)) else (if b < 23 then (if b < 22 then 7133845631070970609182861 else 4929834114939484132513526) else (if b < 24 then 6179574377915169671657321 else 4939880112566757922507062))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6418780928002546074092081 else (if b < 27 then 4258918481953906990462028 else 4146261937249169633266526)) else (if b < 29 then 4753078021728972049856197 else (if b < 30 then 3344860484372955745659738 else 4403917116111866195157401))) else (if b < 34 then (if b < 32 then 4924796612315553183476041 else (if b < 33 then 5868052320930315349766969 else 5472834041624453817511200)) else (if b < 35 then 5446814712040272969241205 else (if b < 36 then 5721792222844974242419885 else 4061853621331389493100511)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5075659442914528158464638 else (if b < 39 then 5454644590401272550319172 else 4165207859473708544753416)) else (if b < 41 then 7144834175312920542923973 else (if b < 42 then 4931060452269012293267603 else 5473924504552029923468434))) else (if b < 46 then (if b < 44 then 5694556782802051873491534 else (if b < 45 then 5520019793570556896183514 else 6088356914150587890837448)) else (if b < 48 then (if b < 47 then 4923259160501063994779277 else 6003075634930846073227114) else (if b < 49 then 6061037026652949973797360 else 4246790337522320026955534))))))

theorem alpha_row_610 : alphaRow 610 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 610 380000000000000000000000000 alphaValues610
  · intro b
    fin_cases b
    · exact alpha_part_610_0
    · exact alpha_part_610_1
    · exact alpha_part_610_2
    · exact alpha_part_610_3
    · exact alpha_part_610_4
    · exact alpha_part_610_5
    · exact alpha_part_610_6
    · exact alpha_part_610_7
    · exact alpha_part_610_8
    · exact alpha_part_610_9
    · exact alpha_part_610_10
    · exact alpha_part_610_11
    · exact alpha_part_610_12
    · exact alpha_part_610_13
    · exact alpha_part_610_14
    · exact alpha_part_610_15
    · exact alpha_part_610_16
    · exact alpha_part_610_17
    · exact alpha_part_610_18
    · exact alpha_part_610_19
    · exact alpha_part_610_20
    · exact alpha_part_610_21
    · exact alpha_part_610_22
    · exact alpha_part_610_23
    · exact alpha_part_610_24
    · exact alpha_part_610_25
    · exact alpha_part_610_26
    · exact alpha_part_610_27
    · exact alpha_part_610_28
    · exact alpha_part_610_29
    · exact alpha_part_610_30
    · exact alpha_part_610_31
    · exact alpha_part_610_32
    · exact alpha_part_610_33
    · exact alpha_part_610_34
    · exact alpha_part_610_35
    · exact alpha_part_610_36
    · exact alpha_part_610_37
    · exact alpha_part_610_38
    · exact alpha_part_610_39
    · exact alpha_part_610_40
    · exact alpha_part_610_41
    · exact alpha_part_610_42
    · exact alpha_part_610_43
    · exact alpha_part_610_44
    · exact alpha_part_610_45
    · exact alpha_part_610_46
    · exact alpha_part_610_47
    · exact alpha_part_610_48
    · exact alpha_part_610_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
