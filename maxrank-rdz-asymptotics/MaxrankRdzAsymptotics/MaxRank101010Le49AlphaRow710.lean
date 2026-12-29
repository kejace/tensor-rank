module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized710 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r491 col / rDen col % 65536) + 1340131824096675042316540 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r501 col / rDen col % 65536) + 1192625449618627123809474 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r511 col / rDen col % 65536) + 1234101961522844757647164 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r521 col / rDen col % 65536) + 1165938362356579485847404 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r531 col / rDen col % 65536) + 1065896724037740006584745 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r541 col / rDen col % 65536) + 1117853768177660110478311 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r551 col / rDen col % 65536) + 1180630516441819610458384 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r561 col / rDen col % 65536) + 1167715347229497476150152 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r571 col / rDen col % 65536) + 1077920756484856586002128 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r581 col / rDen col % 65536) + 1217485750460006156464390 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r591 col / rDen col % 65536) + 1207521926627755973256850 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r601 col / rDen col % 65536) + 1200765594309208247835092 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r611 col / rDen col % 65536) + 1207781479778061980837554 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r621 col / rDen col % 65536) + 1230073131903522875117946 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r631 col / rDen col % 65536) + 1660027958916636752652331 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r641 col / rDen col % 65536) + 1216587318762921572957590 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r651 col / rDen col % 65536) + 1168059945864855939136629 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r661 col / rDen col % 65536) + 1211362385798245721199132 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r671 col / rDen col % 65536) + 1199554419444180814606441 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r681 col / rDen col % 65536) + 1163149955210916846996904 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r691 col / rDen col % 65536) + 1206900265628663316644817 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r701 col / rDen col % 65536) + 1128794133585834871959948 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r711 col / rDen col % 65536) + 1099436212922649236796976 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r721 col / rDen col % 65536) + 975233245957809279603796 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r731 col / rDen col % 65536) + 1347637189132853024479609 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r741 col / rDen col % 65536) + 1275428257768797158459944 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r751 col / rDen col % 65536) + 1252824144748562897638123 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r761 col / rDen col % 65536) + 1231077574384878822354847 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r771 col / rDen col % 65536) + 1214743780891036549528579 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r781 col / rDen col % 65536) + 1222388126968094415855616 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r791 col / rDen col % 65536) + 1172952992531143750536776 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r801 col / rDen col % 65536) + 1056121517905015173197422 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r811 col / rDen col % 65536) + 1035236793880048679240879 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r821 col / rDen col % 65536) + 1187467744519665721857001 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r831 col / rDen col % 65536) + 1175204786620053488945984 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r841 col / rDen col % 65536) + 1173245893268724481933472 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r851 col / rDen col % 65536) + 1248965749849289893989086 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r861 col / rDen col % 65536) + 1198334883972220757080672 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r871 col / rDen col % 65536) + 1151770046433892491835560 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r881 col / rDen col % 65536) + 1190807605676975725080534 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r891 col / rDen col % 65536) + 1245693020715107066266336 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r901 col / rDen col % 65536) + 1372271147334887586244582 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r911 col / rDen col % 65536) + 1254277029160054494256639 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r921 col / rDen col % 65536) + 1281724141313289467669051 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r931 col / rDen col % 65536) + 1025239702211686765120909 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r941 col / rDen col % 65536) + 1214146377069144833082500 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r951 col / rDen col % 65536) + 1262983379457128157029594 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r961 col / rDen col % 65536) + 1193300976054002273709837 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r971 col / rDen col % 65536) + 1195457080797987895031620 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176263156000725676855680247 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_710 (col : Nat) : specialized710 col = jrNat 710 col := by
  rfl

def alphaSpecial710 (b : Nat) : Nat :=
  sumNat (fun j => (specialized710 (20*b+j) - if 710 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_710 (b : Nat) : alphaPart 710 b = alphaSpecial710 b := by
  unfold alphaPart alphaSpecial710
  simp only [specialized_correct_710]

theorem alpha_part_710_0 : alphaPart 710 0 = 6375326023327435597522408 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_1 : alphaPart 710 1 = 5895807127535801635503422 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_2 : alphaPart 710 2 = 6543811896699695265672691 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_3 : alphaPart 710 3 = 7204598772027245275426942 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_4 : alphaPart 710 4 = 5460876406980948365017096 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_5 : alphaPart 710 5 = 6231471129298677027961201 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_6 : alphaPart 710 6 = 5445992617888174900835671 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_7 : alphaPart 710 7 = 5043375295121195950536573 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_8 : alphaPart 710 8 = 4915133944645683205320052 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_9 : alphaPart 710 9 = 5038378567394069648180132 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_10 : alphaPart 710 10 = 5126887152514795115628331 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_11 : alphaPart 710 11 = 4406358515951716065266514 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_12 : alphaPart 710 12 = 4939475269427934735059169 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_13 : alphaPart 710 13 = 5753261109228192030891694 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_14 : alphaPart 710 14 = 5989329016527397539472367 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_15 : alphaPart 710 15 = 5359010584372327483731756 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_16 : alphaPart 710 16 = 6682272470102294464397231 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_17 : alphaPart 710 17 = 5480706562907106510396149 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_18 : alphaPart 710 18 = 5705048777366611609497558 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_19 : alphaPart 710 19 = 6162663892727822761595225 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_20 : alphaPart 710 20 = 6075137850873862198915161 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_21 : alphaPart 710 21 = 6583699933633021578584372 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_22 : alphaPart 710 22 = 4597687237388285599238572 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_23 : alphaPart 710 23 = 5798833832745248588715049 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_24 : alphaPart 710 24 = 4799429618882713550429022 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_25 : alphaPart 710 25 = 5345946298171661988879842 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_26 : alphaPart 710 26 = 6852815073067854017766525 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_27 : alphaPart 710 27 = 6678750124969624921225108 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_28 : alphaPart 710 28 = 5091716254624331813138467 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_29 : alphaPart 710 29 = 5861626099721111402319918 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_30 : alphaPart 710 30 = 8049547418513931914540539 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_31 : alphaPart 710 31 = 6619391525753043113801389 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_32 : alphaPart 710 32 = 4642063753185034364962983 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_33 : alphaPart 710 33 = 6117481808678107247632814 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_34 : alphaPart 710 34 = 4971633220857617724977946 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_35 : alphaPart 710 35 = 4898967398903590832340209 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_36 : alphaPart 710 36 = 4937870642907676744399176 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_37 : alphaPart 710 37 = 5334505114067526110541601 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_38 : alphaPart 710 38 = 4631044282542333514607351 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_39 : alphaPart 710 39 = 5793226134781664119481071 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_40 : alphaPart 710 40 = 4970597422545760745855811 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_41 : alphaPart 710 41 = 5326135608582299186205102 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_42 : alphaPart 710 42 = 3620241818593628127359274 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_43 : alphaPart 710 43 = 6239648777472874066667139 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_44 : alphaPart 710 44 = 4865796312760119806640580 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_45 : alphaPart 710 45 = 3528493877415190326200714 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_46 : alphaPart 710 46 = 6436383238123063398264293 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_47 : alphaPart 710 47 = 5492138457615734372597736 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_48 : alphaPart 710 48 = 5667153220447937210674803 := by
  rw [alpha_special_eq_710]
  decide +kernel
theorem alpha_part_710_49 : alphaPart 710 49 = 6346363720822935411376250 := by
  rw [alpha_special_eq_710]
  decide +kernel

def alphaValues710 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6375326023327435597522408 else (if b < 2 then 5895807127535801635503422 else 6543811896699695265672691)) else (if b < 4 then 7204598772027245275426942 else (if b < 5 then 5460876406980948365017096 else 6231471129298677027961201))) else (if b < 9 then (if b < 7 then 5445992617888174900835671 else (if b < 8 then 5043375295121195950536573 else 4915133944645683205320052)) else (if b < 10 then 5038378567394069648180132 else (if b < 11 then 5126887152514795115628331 else 4406358515951716065266514)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4939475269427934735059169 else (if b < 14 then 5753261109228192030891694 else 5989329016527397539472367)) else (if b < 16 then 5359010584372327483731756 else (if b < 17 then 6682272470102294464397231 else 5480706562907106510396149))) else (if b < 21 then (if b < 19 then 5705048777366611609497558 else (if b < 20 then 6162663892727822761595225 else 6075137850873862198915161)) else (if b < 23 then (if b < 22 then 6583699933633021578584372 else 4597687237388285599238572) else (if b < 24 then 5798833832745248588715049 else 4799429618882713550429022))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5345946298171661988879842 else (if b < 27 then 6852815073067854017766525 else 6678750124969624921225108)) else (if b < 29 then 5091716254624331813138467 else (if b < 30 then 5861626099721111402319918 else 8049547418513931914540539))) else (if b < 34 then (if b < 32 then 6619391525753043113801389 else (if b < 33 then 4642063753185034364962983 else 6117481808678107247632814)) else (if b < 35 then 4971633220857617724977946 else (if b < 36 then 4898967398903590832340209 else 4937870642907676744399176)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5334505114067526110541601 else (if b < 39 then 4631044282542333514607351 else 5793226134781664119481071)) else (if b < 41 then 4970597422545760745855811 else (if b < 42 then 5326135608582299186205102 else 3620241818593628127359274))) else (if b < 46 then (if b < 44 then 6239648777472874066667139 else (if b < 45 then 4865796312760119806640580 else 3528493877415190326200714)) else (if b < 48 then (if b < 47 then 6436383238123063398264293 else 5492138457615734372597736) else (if b < 49 then 5667153220447937210674803 else 6346363720822935411376250))))))

theorem alpha_row_710 : alphaRow 710 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 710 380000000000000000000000000 alphaValues710
  · intro b
    fin_cases b
    · exact alpha_part_710_0
    · exact alpha_part_710_1
    · exact alpha_part_710_2
    · exact alpha_part_710_3
    · exact alpha_part_710_4
    · exact alpha_part_710_5
    · exact alpha_part_710_6
    · exact alpha_part_710_7
    · exact alpha_part_710_8
    · exact alpha_part_710_9
    · exact alpha_part_710_10
    · exact alpha_part_710_11
    · exact alpha_part_710_12
    · exact alpha_part_710_13
    · exact alpha_part_710_14
    · exact alpha_part_710_15
    · exact alpha_part_710_16
    · exact alpha_part_710_17
    · exact alpha_part_710_18
    · exact alpha_part_710_19
    · exact alpha_part_710_20
    · exact alpha_part_710_21
    · exact alpha_part_710_22
    · exact alpha_part_710_23
    · exact alpha_part_710_24
    · exact alpha_part_710_25
    · exact alpha_part_710_26
    · exact alpha_part_710_27
    · exact alpha_part_710_28
    · exact alpha_part_710_29
    · exact alpha_part_710_30
    · exact alpha_part_710_31
    · exact alpha_part_710_32
    · exact alpha_part_710_33
    · exact alpha_part_710_34
    · exact alpha_part_710_35
    · exact alpha_part_710_36
    · exact alpha_part_710_37
    · exact alpha_part_710_38
    · exact alpha_part_710_39
    · exact alpha_part_710_40
    · exact alpha_part_710_41
    · exact alpha_part_710_42
    · exact alpha_part_710_43
    · exact alpha_part_710_44
    · exact alpha_part_710_45
    · exact alpha_part_710_46
    · exact alpha_part_710_47
    · exact alpha_part_710_48
    · exact alpha_part_710_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
