module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized110 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177057844126950322195242140 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_110 (col : Nat) : specialized110 col = jrNat 110 col := by
  rfl

def alphaSpecial110 (b : Nat) : Nat :=
  sumNat (fun j => (specialized110 (20*b+j) - if 110 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_110 (b : Nat) : alphaPart 110 b = alphaSpecial110 b := by
  unfold alphaPart alphaSpecial110
  simp only [specialized_correct_110]

theorem alpha_part_110_0 : alphaPart 110 0 = 7908589582711080656227451 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_1 : alphaPart 110 1 = 4858446437098249449715581 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_2 : alphaPart 110 2 = 5425148252778047975536229 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_3 : alphaPart 110 3 = 3956309947878820765158465 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_4 : alphaPart 110 4 = 5553743606007098156346408 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_5 : alphaPart 110 5 = 6757687729925666124839129 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_6 : alphaPart 110 6 = 5340187193194771812127991 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_7 : alphaPart 110 7 = 4825904105331807354009398 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_8 : alphaPart 110 8 = 5650611434200324741329236 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_9 : alphaPart 110 9 = 5946232267874622630877372 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_10 : alphaPart 110 10 = 7071769228839089899918433 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_11 : alphaPart 110 11 = 3964529119180372843570716 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_12 : alphaPart 110 12 = 5485010359009009138737055 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_13 : alphaPart 110 13 = 4761308820088109218581921 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_14 : alphaPart 110 14 = 6223039971118957606468549 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_15 : alphaPart 110 15 = 4343722350931423626639491 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_16 : alphaPart 110 16 = 4612998713612295388573065 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_17 : alphaPart 110 17 = 5489184389200388492591971 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_18 : alphaPart 110 18 = 5684648052997227102102953 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_19 : alphaPart 110 19 = 5076422542945484530344800 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_20 : alphaPart 110 20 = 4905747681824594533361570 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_21 : alphaPart 110 21 = 4430499389857803339048834 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_22 : alphaPart 110 22 = 5291968265413276912721870 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_23 : alphaPart 110 23 = 6268798833593860976828452 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_24 : alphaPart 110 24 = 6509243243107844754581626 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_25 : alphaPart 110 25 = 5787956105879607094328278 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_26 : alphaPart 110 26 = 6210287807181013699769561 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_27 : alphaPart 110 27 = 6645434357418879406633251 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_28 : alphaPart 110 28 = 6904575372736034407161482 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_29 : alphaPart 110 29 = 4697696142558264365445146 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_30 : alphaPart 110 30 = 6492695982283182735926681 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_31 : alphaPart 110 31 = 7257403566232967302365130 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_32 : alphaPart 110 32 = 7346218800822743896974198 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_33 : alphaPart 110 33 = 5868913366510905649533463 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_34 : alphaPart 110 34 = 7574305188165673033649888 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_35 : alphaPart 110 35 = 5828004213323268403029857 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_36 : alphaPart 110 36 = 6345592640524278857261899 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_37 : alphaPart 110 37 = 6098836680578638436197445 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_38 : alphaPart 110 38 = 6932218241373091090504465 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_39 : alphaPart 110 39 = 5709037258616414853247886 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_40 : alphaPart 110 40 = 4722095185775842334466244 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_41 : alphaPart 110 41 = 5707649316988177477197533 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_42 : alphaPart 110 42 = 6938242921433320035278415 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_43 : alphaPart 110 43 = 4419991124496209102915315 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_44 : alphaPart 110 44 = 5675223013894068290551539 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_45 : alphaPart 110 45 = 4671076169738515544998431 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_46 : alphaPart 110 46 = 5829671450892497537924120 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_47 : alphaPart 110 47 = 5717578216717896888834374 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_48 : alphaPart 110 48 = 5795235742907168545493911 := by
  rw [alpha_special_eq_110]
  decide +kernel
theorem alpha_part_110_49 : alphaPart 110 49 = 5650155503586485910629059 := by
  rw [alpha_special_eq_110]
  decide +kernel

def alphaValues110 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7908589582711080656227451 else (if b < 2 then 4858446437098249449715581 else 5425148252778047975536229)) else (if b < 4 then 3956309947878820765158465 else (if b < 5 then 5553743606007098156346408 else 6757687729925666124839129))) else (if b < 9 then (if b < 7 then 5340187193194771812127991 else (if b < 8 then 4825904105331807354009398 else 5650611434200324741329236)) else (if b < 10 then 5946232267874622630877372 else (if b < 11 then 7071769228839089899918433 else 3964529119180372843570716)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5485010359009009138737055 else (if b < 14 then 4761308820088109218581921 else 6223039971118957606468549)) else (if b < 16 then 4343722350931423626639491 else (if b < 17 then 4612998713612295388573065 else 5489184389200388492591971))) else (if b < 21 then (if b < 19 then 5684648052997227102102953 else (if b < 20 then 5076422542945484530344800 else 4905747681824594533361570)) else (if b < 23 then (if b < 22 then 4430499389857803339048834 else 5291968265413276912721870) else (if b < 24 then 6268798833593860976828452 else 6509243243107844754581626))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5787956105879607094328278 else (if b < 27 then 6210287807181013699769561 else 6645434357418879406633251)) else (if b < 29 then 6904575372736034407161482 else (if b < 30 then 4697696142558264365445146 else 6492695982283182735926681))) else (if b < 34 then (if b < 32 then 7257403566232967302365130 else (if b < 33 then 7346218800822743896974198 else 5868913366510905649533463)) else (if b < 35 then 7574305188165673033649888 else (if b < 36 then 5828004213323268403029857 else 6345592640524278857261899)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6098836680578638436197445 else (if b < 39 then 6932218241373091090504465 else 5709037258616414853247886)) else (if b < 41 then 4722095185775842334466244 else (if b < 42 then 5707649316988177477197533 else 6938242921433320035278415))) else (if b < 46 then (if b < 44 then 4419991124496209102915315 else (if b < 45 then 5675223013894068290551539 else 4671076169738515544998431)) else (if b < 48 then (if b < 47 then 5829671450892497537924120 else 5717578216717896888834374) else (if b < 49 then 5795235742907168545493911 else 5650155503586485910629059))))))

theorem alpha_row_110 : alphaRow 110 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 110 380000000000000000000000000 alphaValues110
  · intro b
    fin_cases b
    · exact alpha_part_110_0
    · exact alpha_part_110_1
    · exact alpha_part_110_2
    · exact alpha_part_110_3
    · exact alpha_part_110_4
    · exact alpha_part_110_5
    · exact alpha_part_110_6
    · exact alpha_part_110_7
    · exact alpha_part_110_8
    · exact alpha_part_110_9
    · exact alpha_part_110_10
    · exact alpha_part_110_11
    · exact alpha_part_110_12
    · exact alpha_part_110_13
    · exact alpha_part_110_14
    · exact alpha_part_110_15
    · exact alpha_part_110_16
    · exact alpha_part_110_17
    · exact alpha_part_110_18
    · exact alpha_part_110_19
    · exact alpha_part_110_20
    · exact alpha_part_110_21
    · exact alpha_part_110_22
    · exact alpha_part_110_23
    · exact alpha_part_110_24
    · exact alpha_part_110_25
    · exact alpha_part_110_26
    · exact alpha_part_110_27
    · exact alpha_part_110_28
    · exact alpha_part_110_29
    · exact alpha_part_110_30
    · exact alpha_part_110_31
    · exact alpha_part_110_32
    · exact alpha_part_110_33
    · exact alpha_part_110_34
    · exact alpha_part_110_35
    · exact alpha_part_110_36
    · exact alpha_part_110_37
    · exact alpha_part_110_38
    · exact alpha_part_110_39
    · exact alpha_part_110_40
    · exact alpha_part_110_41
    · exact alpha_part_110_42
    · exact alpha_part_110_43
    · exact alpha_part_110_44
    · exact alpha_part_110_45
    · exact alpha_part_110_46
    · exact alpha_part_110_47
    · exact alpha_part_110_48
    · exact alpha_part_110_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
