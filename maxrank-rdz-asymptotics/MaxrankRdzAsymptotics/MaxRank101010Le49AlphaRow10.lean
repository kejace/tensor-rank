module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized10 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177633818300759916417446971 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_10 (col : Nat) : specialized10 col = jrNat 10 col := by
  rfl

def alphaSpecial10 (b : Nat) : Nat :=
  sumNat (fun j => (specialized10 (20*b+j) - if 10 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_10 (b : Nat) : alphaPart 10 b = alphaSpecial10 b := by
  unfold alphaPart alphaSpecial10
  simp only [specialized_correct_10]

theorem alpha_part_10_0 : alphaPart 10 0 = 5104447279414705080804799 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_1 : alphaPart 10 1 = 7893541766813161726644424 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_2 : alphaPart 10 2 = 6220364915576699804921092 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_3 : alphaPart 10 3 = 5686396822104572819813244 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_4 : alphaPart 10 4 = 4887070740581962985544551 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_5 : alphaPart 10 5 = 6135755791776195604349163 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_6 : alphaPart 10 6 = 4321227890116474605483113 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_7 : alphaPart 10 7 = 8292530852166952036592958 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_8 : alphaPart 10 8 = 6931874858040931729423877 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_9 : alphaPart 10 9 = 5431521369375755946156463 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_10 : alphaPart 10 10 = 6569321856808226480989853 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_11 : alphaPart 10 11 = 6099544019726374024245308 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_12 : alphaPart 10 12 = 6205537094985817084613258 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_13 : alphaPart 10 13 = 6090512453429497180130884 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_14 : alphaPart 10 14 = 3950682652241775820853779 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_15 : alphaPart 10 15 = 7276208315926925037755474 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_16 : alphaPart 10 16 = 5938537507262593894427687 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_17 : alphaPart 10 17 = 5358376834571492994888712 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_18 : alphaPart 10 18 = 4054140941697223225971536 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_19 : alphaPart 10 19 = 4963360361861298196322241 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_20 : alphaPart 10 20 = 5386943433821947910660102 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_21 : alphaPart 10 21 = 3047322626531847141416991 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_22 : alphaPart 10 22 = 6529942497712356925904057 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_23 : alphaPart 10 23 = 5393865878035724474022972 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_24 : alphaPart 10 24 = 5393007128942570537911621 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_25 : alphaPart 10 25 = 6292989739769901433810882 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_26 : alphaPart 10 26 = 5563226431879645687508373 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_27 : alphaPart 10 27 = 6832613804661567447239182 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_28 : alphaPart 10 28 = 5491159228767260293997554 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_29 : alphaPart 10 29 = 5528632361817852652202354 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_30 : alphaPart 10 30 = 6261509467315396213862406 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_31 : alphaPart 10 31 = 4755883010247116327894868 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_32 : alphaPart 10 32 = 6316184162448404739781056 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_33 : alphaPart 10 33 = 6356902153562916236555589 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_34 : alphaPart 10 34 = 5798441237128110725376293 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_35 : alphaPart 10 35 = 6070129661643936680413912 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_36 : alphaPart 10 36 = 6513951046215420861887146 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_37 : alphaPart 10 37 = 6648091552672769473381516 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_38 : alphaPart 10 38 = 5099065547881021077479269 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_39 : alphaPart 10 39 = 6228234319116105081037594 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_40 : alphaPart 10 40 = 4308148812229200735622729 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_41 : alphaPart 10 41 = 6938351519171449212358471 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_42 : alphaPart 10 42 = 4171102864424710837820114 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_43 : alphaPart 10 43 = 6513889657541261099916939 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_44 : alphaPart 10 44 = 6448235947013867564663413 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_45 : alphaPart 10 45 = 6253969091128896092514338 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_46 : alphaPart 10 46 = 6376323873617800799301881 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_47 : alphaPart 10 47 = 5425509377427514554650284 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_48 : alphaPart 10 48 = 5758742770322407612676012 := by
  rw [alpha_special_eq_10]
  decide +kernel
theorem alpha_part_10_49 : alphaPart 10 49 = 6254646681823691471109899 := by
  rw [alpha_special_eq_10]
  decide +kernel

def alphaValues10 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5104447279414705080804799 else (if b < 2 then 7893541766813161726644424 else 6220364915576699804921092)) else (if b < 4 then 5686396822104572819813244 else (if b < 5 then 4887070740581962985544551 else 6135755791776195604349163))) else (if b < 9 then (if b < 7 then 4321227890116474605483113 else (if b < 8 then 8292530852166952036592958 else 6931874858040931729423877)) else (if b < 10 then 5431521369375755946156463 else (if b < 11 then 6569321856808226480989853 else 6099544019726374024245308)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6205537094985817084613258 else (if b < 14 then 6090512453429497180130884 else 3950682652241775820853779)) else (if b < 16 then 7276208315926925037755474 else (if b < 17 then 5938537507262593894427687 else 5358376834571492994888712))) else (if b < 21 then (if b < 19 then 4054140941697223225971536 else (if b < 20 then 4963360361861298196322241 else 5386943433821947910660102)) else (if b < 23 then (if b < 22 then 3047322626531847141416991 else 6529942497712356925904057) else (if b < 24 then 5393865878035724474022972 else 5393007128942570537911621))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6292989739769901433810882 else (if b < 27 then 5563226431879645687508373 else 6832613804661567447239182)) else (if b < 29 then 5491159228767260293997554 else (if b < 30 then 5528632361817852652202354 else 6261509467315396213862406))) else (if b < 34 then (if b < 32 then 4755883010247116327894868 else (if b < 33 then 6316184162448404739781056 else 6356902153562916236555589)) else (if b < 35 then 5798441237128110725376293 else (if b < 36 then 6070129661643936680413912 else 6513951046215420861887146)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6648091552672769473381516 else (if b < 39 then 5099065547881021077479269 else 6228234319116105081037594)) else (if b < 41 then 4308148812229200735622729 else (if b < 42 then 6938351519171449212358471 else 4171102864424710837820114))) else (if b < 46 then (if b < 44 then 6513889657541261099916939 else (if b < 45 then 6448235947013867564663413 else 6253969091128896092514338)) else (if b < 48 then (if b < 47 then 6376323873617800799301881 else 5425509377427514554650284) else (if b < 49 then 5758742770322407612676012 else 6254646681823691471109899))))))

theorem alpha_row_10 : alphaRow 10 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 10 380000000000000000000000000 alphaValues10
  · intro b
    fin_cases b
    · exact alpha_part_10_0
    · exact alpha_part_10_1
    · exact alpha_part_10_2
    · exact alpha_part_10_3
    · exact alpha_part_10_4
    · exact alpha_part_10_5
    · exact alpha_part_10_6
    · exact alpha_part_10_7
    · exact alpha_part_10_8
    · exact alpha_part_10_9
    · exact alpha_part_10_10
    · exact alpha_part_10_11
    · exact alpha_part_10_12
    · exact alpha_part_10_13
    · exact alpha_part_10_14
    · exact alpha_part_10_15
    · exact alpha_part_10_16
    · exact alpha_part_10_17
    · exact alpha_part_10_18
    · exact alpha_part_10_19
    · exact alpha_part_10_20
    · exact alpha_part_10_21
    · exact alpha_part_10_22
    · exact alpha_part_10_23
    · exact alpha_part_10_24
    · exact alpha_part_10_25
    · exact alpha_part_10_26
    · exact alpha_part_10_27
    · exact alpha_part_10_28
    · exact alpha_part_10_29
    · exact alpha_part_10_30
    · exact alpha_part_10_31
    · exact alpha_part_10_32
    · exact alpha_part_10_33
    · exact alpha_part_10_34
    · exact alpha_part_10_35
    · exact alpha_part_10_36
    · exact alpha_part_10_37
    · exact alpha_part_10_38
    · exact alpha_part_10_39
    · exact alpha_part_10_40
    · exact alpha_part_10_41
    · exact alpha_part_10_42
    · exact alpha_part_10_43
    · exact alpha_part_10_44
    · exact alpha_part_10_45
    · exact alpha_part_10_46
    · exact alpha_part_10_47
    · exact alpha_part_10_48
    · exact alpha_part_10_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
