module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized410 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r491 col / rDen col % 65536) + 1281431826933710004608266 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r501 col / rDen col % 65536) + 1161988373966501383269055 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r511 col / rDen col % 65536) + 1194409117624302776343208 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r521 col / rDen col % 65536) + 1261320510930243684626051 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r531 col / rDen col % 65536) + 1261955987957358698609717 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r541 col / rDen col % 65536) + 1279019679880277748611425 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r551 col / rDen col % 65536) + 1224727437685967136041152 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r561 col / rDen col % 65536) + 1204067197770147053304340 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r571 col / rDen col % 65536) + 1168102995296595488645405 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r581 col / rDen col % 65536) + 851304418547233016742250 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r591 col / rDen col % 65536) + 1190020442300522283579280 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r601 col / rDen col % 65536) + 1183813178895135739844408 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r611 col / rDen col % 65536) + 1284115780894532337133453 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r621 col / rDen col % 65536) + 1238476873236348729769906 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r631 col / rDen col % 65536) + 1059351119056010913359926 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r641 col / rDen col % 65536) + 1227627876614684466000454 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r651 col / rDen col % 65536) + 1195887733034363508184260 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r661 col / rDen col % 65536) + 1190820119820251474888746 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r671 col / rDen col % 65536) + 1207185247562344869373276 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r681 col / rDen col % 65536) + 1148724569947956199750376 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r691 col / rDen col % 65536) + 1212849596245695228764592 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r701 col / rDen col % 65536) + 1491168640713822785680494 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r711 col / rDen col % 65536) + 1191314672331163277438836 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r721 col / rDen col % 65536) + 1281807970588865479462516 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r731 col / rDen col % 65536) + 1260137974142626104961903 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r741 col / rDen col % 65536) + 1242727354498643460572479 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r751 col / rDen col % 65536) + 1115708108004887090606896 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r761 col / rDen col % 65536) + 1281311845938264211270009 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r771 col / rDen col % 65536) + 1140175808735598272232336 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r781 col / rDen col % 65536) + 1207527667290199899978896 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r791 col / rDen col % 65536) + 1159435000066130720277086 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r801 col / rDen col % 65536) + 1346101665771992609672584 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r811 col / rDen col % 65536) + 1129884412484097860806506 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r821 col / rDen col % 65536) + 1229416322947459329314176 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r831 col / rDen col % 65536) + 1216238826257138713084288 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r841 col / rDen col % 65536) + 1154969653732073187149348 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r851 col / rDen col % 65536) + 1330124113725087613894430 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r861 col / rDen col % 65536) + 1205250576815059808065624 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r871 col / rDen col % 65536) + 1044085432771571924818937 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r881 col / rDen col % 65536) + 1067958852956344783778704 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r891 col / rDen col % 65536) + 1190663702604913550551486 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r901 col / rDen col % 65536) + 1164483464060716006690390 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r911 col / rDen col % 65536) + 1315695248943219663986594 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r921 col / rDen col % 65536) + 1167774628034654849076801 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r931 col / rDen col % 65536) + 1269167918080249813356049 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r941 col / rDen col % 65536) + 973727175051420412598714 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r951 col / rDen col % 65536) + 1439577732860062352356002 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r961 col / rDen col % 65536) + 1179496775926758463547784 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r971 col / rDen col % 65536) + 1198081316156236229413840 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 174993128939765614843495604 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_410 (col : Nat) : specialized410 col = jrNat 410 col := by
  rfl

def alphaSpecial410 (b : Nat) : Nat :=
  sumNat (fun j => (specialized410 (20*b+j) - if 410 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_410 (b : Nat) : alphaPart 410 b = alphaSpecial410 b := by
  unfold alphaPart alphaSpecial410
  simp only [specialized_correct_410]

theorem alpha_part_410_0 : alphaPart 410 0 = 5728482576812720999948603 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_1 : alphaPart 410 1 = 5840550316939934975397995 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_2 : alphaPart 410 2 = 6722214570525045107035269 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_3 : alphaPart 410 3 = 4855934224879511521434632 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_4 : alphaPart 410 4 = 4727931814969259976026379 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_5 : alphaPart 410 5 = 5902543713785721098720112 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_6 : alphaPart 410 6 = 5553231657377575780353173 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_7 : alphaPart 410 7 = 8244515072118749092898552 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_8 : alphaPart 410 8 = 6394351168623080425984602 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_9 : alphaPart 410 9 = 6092931604302605520070680 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_10 : alphaPart 410 10 = 5599811443308134797456914 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_11 : alphaPart 410 11 = 4474657688851027845156294 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_12 : alphaPart 410 12 = 6096133378099406334885662 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_13 : alphaPart 410 13 = 6414384005944997662223229 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_14 : alphaPart 410 14 = 7256061561745544960540159 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_15 : alphaPart 410 15 = 5541100675854111684343947 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_16 : alphaPart 410 16 = 6444465721390734239784364 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_17 : alphaPart 410 17 = 6843583469755419298641150 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_18 : alphaPart 410 18 = 7426932759092431807742319 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_19 : alphaPart 410 19 = 7673089336853637971190589 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_20 : alphaPart 410 20 = 6708652129004816412108794 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_21 : alphaPart 410 21 = 5660281514628435085953095 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_22 : alphaPart 410 22 = 5260117327115174646362790 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_23 : alphaPart 410 23 = 7060299858341648724721181 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_24 : alphaPart 410 24 = 7335958624519848572026741 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_25 : alphaPart 410 25 = 7186234154477401897969721 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_26 : alphaPart 410 26 = 8138964994055956105400447 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_27 : alphaPart 410 27 = 7014716105780871829953451 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_28 : alphaPart 410 28 = 5365759140935237508962842 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_29 : alphaPart 410 29 = 7258310819233269841409097 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_30 : alphaPart 410 30 = 6849002558652623561126159 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_31 : alphaPart 410 31 = 6013882043868821518622539 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_32 : alphaPart 410 32 = 7258780244293613397098715 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_33 : alphaPart 410 33 = 6526186597104995273237620 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_34 : alphaPart 410 34 = 7259279016145983162965420 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_35 : alphaPart 410 35 = 6345639086199546395996455 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_36 : alphaPart 410 36 = 7632625848648959127110358 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_37 : alphaPart 410 37 = 6131267759264301407817583 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_38 : alphaPart 410 38 = 8035896733952865564057774 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_39 : alphaPart 410 39 = 6400262602971293663775288 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_40 : alphaPart 410 40 = 5829527726076225530745360 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_41 : alphaPart 410 41 = 5627340880879054862270545 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_42 : alphaPart 410 42 = 5781274686848985075007401 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_43 : alphaPart 410 43 = 6806674041906367777314741 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_44 : alphaPart 410 44 = 6101919378341861526429194 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_45 : alphaPart 410 45 = 5354462957257534406466377 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_46 : alphaPart 410 46 = 5298312461987278758142948 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_47 : alphaPart 410 47 = 7619376931264682989662386 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_48 : alphaPart 410 48 = 6954069022654182977552232 := by
  rw [alpha_special_eq_410]
  decide +kernel
theorem alpha_part_410_49 : alphaPart 410 49 = 7155903199270759127255151 := by
  rw [alpha_special_eq_410]
  decide +kernel

def alphaValues410 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5728482576812720999948603 else (if b < 2 then 5840550316939934975397995 else 6722214570525045107035269)) else (if b < 4 then 4855934224879511521434632 else (if b < 5 then 4727931814969259976026379 else 5902543713785721098720112))) else (if b < 9 then (if b < 7 then 5553231657377575780353173 else (if b < 8 then 8244515072118749092898552 else 6394351168623080425984602)) else (if b < 10 then 6092931604302605520070680 else (if b < 11 then 5599811443308134797456914 else 4474657688851027845156294)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6096133378099406334885662 else (if b < 14 then 6414384005944997662223229 else 7256061561745544960540159)) else (if b < 16 then 5541100675854111684343947 else (if b < 17 then 6444465721390734239784364 else 6843583469755419298641150))) else (if b < 21 then (if b < 19 then 7426932759092431807742319 else (if b < 20 then 7673089336853637971190589 else 6708652129004816412108794)) else (if b < 23 then (if b < 22 then 5660281514628435085953095 else 5260117327115174646362790) else (if b < 24 then 7060299858341648724721181 else 7335958624519848572026741))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7186234154477401897969721 else (if b < 27 then 8138964994055956105400447 else 7014716105780871829953451)) else (if b < 29 then 5365759140935237508962842 else (if b < 30 then 7258310819233269841409097 else 6849002558652623561126159))) else (if b < 34 then (if b < 32 then 6013882043868821518622539 else (if b < 33 then 7258780244293613397098715 else 6526186597104995273237620)) else (if b < 35 then 7259279016145983162965420 else (if b < 36 then 6345639086199546395996455 else 7632625848648959127110358)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6131267759264301407817583 else (if b < 39 then 8035896733952865564057774 else 6400262602971293663775288)) else (if b < 41 then 5829527726076225530745360 else (if b < 42 then 5627340880879054862270545 else 5781274686848985075007401))) else (if b < 46 then (if b < 44 then 6806674041906367777314741 else (if b < 45 then 6101919378341861526429194 else 5354462957257534406466377)) else (if b < 48 then (if b < 47 then 5298312461987278758142948 else 7619376931264682989662386) else (if b < 49 then 6954069022654182977552232 else 7155903199270759127255151))))))

theorem alpha_row_410 : alphaRow 410 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 410 380000000000000000000000000 alphaValues410
  · intro b
    fin_cases b
    · exact alpha_part_410_0
    · exact alpha_part_410_1
    · exact alpha_part_410_2
    · exact alpha_part_410_3
    · exact alpha_part_410_4
    · exact alpha_part_410_5
    · exact alpha_part_410_6
    · exact alpha_part_410_7
    · exact alpha_part_410_8
    · exact alpha_part_410_9
    · exact alpha_part_410_10
    · exact alpha_part_410_11
    · exact alpha_part_410_12
    · exact alpha_part_410_13
    · exact alpha_part_410_14
    · exact alpha_part_410_15
    · exact alpha_part_410_16
    · exact alpha_part_410_17
    · exact alpha_part_410_18
    · exact alpha_part_410_19
    · exact alpha_part_410_20
    · exact alpha_part_410_21
    · exact alpha_part_410_22
    · exact alpha_part_410_23
    · exact alpha_part_410_24
    · exact alpha_part_410_25
    · exact alpha_part_410_26
    · exact alpha_part_410_27
    · exact alpha_part_410_28
    · exact alpha_part_410_29
    · exact alpha_part_410_30
    · exact alpha_part_410_31
    · exact alpha_part_410_32
    · exact alpha_part_410_33
    · exact alpha_part_410_34
    · exact alpha_part_410_35
    · exact alpha_part_410_36
    · exact alpha_part_410_37
    · exact alpha_part_410_38
    · exact alpha_part_410_39
    · exact alpha_part_410_40
    · exact alpha_part_410_41
    · exact alpha_part_410_42
    · exact alpha_part_410_43
    · exact alpha_part_410_44
    · exact alpha_part_410_45
    · exact alpha_part_410_46
    · exact alpha_part_410_47
    · exact alpha_part_410_48
    · exact alpha_part_410_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
