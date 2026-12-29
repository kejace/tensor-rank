module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized210 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177232156206766999987881502 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_210 (col : Nat) : specialized210 col = jrNat 210 col := by
  rfl

def alphaSpecial210 (b : Nat) : Nat :=
  sumNat (fun j => (specialized210 (20*b+j) - if 210 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_210 (b : Nat) : alphaPart 210 b = alphaSpecial210 b := by
  unfold alphaPart alphaSpecial210
  simp only [specialized_correct_210]

theorem alpha_part_210_0 : alphaPart 210 0 = 10465806035711351103567833 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_1 : alphaPart 210 1 = 6039658636386280349876410 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_2 : alphaPart 210 2 = 5300748570054320236958290 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_3 : alphaPart 210 3 = 7142716477133759948102412 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_4 : alphaPart 210 4 = 6403848394931984793426726 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_5 : alphaPart 210 5 = 5930532917820538500983327 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_6 : alphaPart 210 6 = 6564389478040419729399333 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_7 : alphaPart 210 7 = 5259268498655735522276697 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_8 : alphaPart 210 8 = 6407060983307523756931800 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_9 : alphaPart 210 9 = 9486651719586514660337195 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_10 : alphaPart 210 10 = 6315471722672374614936815 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_11 : alphaPart 210 11 = 5961633182545801673088476 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_12 : alphaPart 210 12 = 6093116895196567158411094 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_13 : alphaPart 210 13 = 6631117624832105664780360 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_14 : alphaPart 210 14 = 5203554641139032588824216 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_15 : alphaPart 210 15 = 6221106007411460573337996 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_16 : alphaPart 210 16 = 6066999181090505683785032 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_17 : alphaPart 210 17 = 7874386760150876892466294 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_18 : alphaPart 210 18 = 7650422469141641549254693 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_19 : alphaPart 210 19 = 7963431806280288664257021 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_20 : alphaPart 210 20 = 6355461383146224475929081 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_21 : alphaPart 210 21 = 5825722478005043749619321 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_22 : alphaPart 210 22 = 5110495008648080401413647 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_23 : alphaPart 210 23 = 9274002073427370633435314 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_24 : alphaPart 210 24 = 5000513911288889308588452 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_25 : alphaPart 210 25 = 6998845986450424967855440 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_26 : alphaPart 210 26 = 6465974135727424764024289 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_27 : alphaPart 210 27 = 5526537874362798981262528 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_28 : alphaPart 210 28 = 6693871202297013780491305 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_29 : alphaPart 210 29 = 6458501812357215023231976 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_30 : alphaPart 210 30 = 6383455907995486156887993 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_31 : alphaPart 210 31 = 6049678911136858758408739 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_32 : alphaPart 210 32 = 7565953427596990011095606 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_33 : alphaPart 210 33 = 7757872217386699145001881 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_34 : alphaPart 210 34 = 5429684080754997062545574 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_35 : alphaPart 210 35 = 6885774617686673774189897 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_36 : alphaPart 210 36 = 5700126124094196137326983 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_37 : alphaPart 210 37 = 7015878219770542756344324 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_38 : alphaPart 210 38 = 10546940776236559334138947 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_39 : alphaPart 210 39 = 4369847610932051699931598 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_40 : alphaPart 210 40 = 6014242120210945185165328 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_41 : alphaPart 210 41 = 4503121782889798128401909 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_42 : alphaPart 210 42 = 8300977701634382064523537 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_43 : alphaPart 210 43 = 5945274399857872230612923 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_44 : alphaPart 210 44 = 6279361868721906024313763 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_45 : alphaPart 210 45 = 7091129323651026815643273 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_46 : alphaPart 210 46 = 6746317465946339067923935 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_47 : alphaPart 210 47 = 5258132205387459453820285 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_48 : alphaPart 210 48 = 5318012234330075030558164 := by
  rw [alpha_special_eq_210]
  decide +kernel
theorem alpha_part_210_49 : alphaPart 210 49 = 6716717636876652846794772 := by
  rw [alpha_special_eq_210]
  decide +kernel

def alphaValues210 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 10465806035711351103567833 else (if b < 2 then 6039658636386280349876410 else 5300748570054320236958290)) else (if b < 4 then 7142716477133759948102412 else (if b < 5 then 6403848394931984793426726 else 5930532917820538500983327))) else (if b < 9 then (if b < 7 then 6564389478040419729399333 else (if b < 8 then 5259268498655735522276697 else 6407060983307523756931800)) else (if b < 10 then 9486651719586514660337195 else (if b < 11 then 6315471722672374614936815 else 5961633182545801673088476)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6093116895196567158411094 else (if b < 14 then 6631117624832105664780360 else 5203554641139032588824216)) else (if b < 16 then 6221106007411460573337996 else (if b < 17 then 6066999181090505683785032 else 7874386760150876892466294))) else (if b < 21 then (if b < 19 then 7650422469141641549254693 else (if b < 20 then 7963431806280288664257021 else 6355461383146224475929081)) else (if b < 23 then (if b < 22 then 5825722478005043749619321 else 5110495008648080401413647) else (if b < 24 then 9274002073427370633435314 else 5000513911288889308588452))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6998845986450424967855440 else (if b < 27 then 6465974135727424764024289 else 5526537874362798981262528)) else (if b < 29 then 6693871202297013780491305 else (if b < 30 then 6458501812357215023231976 else 6383455907995486156887993))) else (if b < 34 then (if b < 32 then 6049678911136858758408739 else (if b < 33 then 7565953427596990011095606 else 7757872217386699145001881)) else (if b < 35 then 5429684080754997062545574 else (if b < 36 then 6885774617686673774189897 else 5700126124094196137326983)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7015878219770542756344324 else (if b < 39 then 10546940776236559334138947 else 4369847610932051699931598)) else (if b < 41 then 6014242120210945185165328 else (if b < 42 then 4503121782889798128401909 else 8300977701634382064523537))) else (if b < 46 then (if b < 44 then 5945274399857872230612923 else (if b < 45 then 6279361868721906024313763 else 7091129323651026815643273)) else (if b < 48 then (if b < 47 then 6746317465946339067923935 else 5258132205387459453820285) else (if b < 49 then 5318012234330075030558164 else 6716717636876652846794772))))))

theorem alpha_row_210 : alphaRow 210 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 210 380000000000000000000000000 alphaValues210
  · intro b
    fin_cases b
    · exact alpha_part_210_0
    · exact alpha_part_210_1
    · exact alpha_part_210_2
    · exact alpha_part_210_3
    · exact alpha_part_210_4
    · exact alpha_part_210_5
    · exact alpha_part_210_6
    · exact alpha_part_210_7
    · exact alpha_part_210_8
    · exact alpha_part_210_9
    · exact alpha_part_210_10
    · exact alpha_part_210_11
    · exact alpha_part_210_12
    · exact alpha_part_210_13
    · exact alpha_part_210_14
    · exact alpha_part_210_15
    · exact alpha_part_210_16
    · exact alpha_part_210_17
    · exact alpha_part_210_18
    · exact alpha_part_210_19
    · exact alpha_part_210_20
    · exact alpha_part_210_21
    · exact alpha_part_210_22
    · exact alpha_part_210_23
    · exact alpha_part_210_24
    · exact alpha_part_210_25
    · exact alpha_part_210_26
    · exact alpha_part_210_27
    · exact alpha_part_210_28
    · exact alpha_part_210_29
    · exact alpha_part_210_30
    · exact alpha_part_210_31
    · exact alpha_part_210_32
    · exact alpha_part_210_33
    · exact alpha_part_210_34
    · exact alpha_part_210_35
    · exact alpha_part_210_36
    · exact alpha_part_210_37
    · exact alpha_part_210_38
    · exact alpha_part_210_39
    · exact alpha_part_210_40
    · exact alpha_part_210_41
    · exact alpha_part_210_42
    · exact alpha_part_210_43
    · exact alpha_part_210_44
    · exact alpha_part_210_45
    · exact alpha_part_210_46
    · exact alpha_part_210_47
    · exact alpha_part_210_48
    · exact alpha_part_210_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
