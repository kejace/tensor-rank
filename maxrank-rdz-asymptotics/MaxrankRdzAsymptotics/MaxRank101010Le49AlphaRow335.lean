module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized335 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r3 col / rDen col % 65536) + 1254711190634683869029936 * (r493 col / rDen col % 65536) + 1200493121743519144433304 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r13 col / rDen col % 65536) + 1212407716139569138941840 * (r503 col / rDen col % 65536) + 1254085474898390179151054 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r23 col / rDen col % 65536) + 1287795454470958242160660 * (r513 col / rDen col % 65536) + 1137686692557736688056222 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r33 col / rDen col % 65536) + 1243719725782952178692194 * (r523 col / rDen col % 65536) + 1235404368300312973701724 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r43 col / rDen col % 65536) + 1193568206404064308105239 * (r533 col / rDen col % 65536) + 1193584607125929323151700 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r53 col / rDen col % 65536) + 1304545846795956648334476 * (r543 col / rDen col % 65536) + 1211405449498664202954526 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r63 col / rDen col % 65536) + 1330802360483402603961088 * (r553 col / rDen col % 65536) + 1405355963926715905704832 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r73 col / rDen col % 65536) + 1227707671519125685913334 * (r563 col / rDen col % 65536) + 1117676375295251869701735 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r83 col / rDen col % 65536) + 1203325957995940894777541 * (r573 col / rDen col % 65536) + 1230921097781797375717726 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r93 col / rDen col % 65536) + 963228960279976648746838 * (r583 col / rDen col % 65536) + 1501958550191877961370386 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r103 col / rDen col % 65536) + 1181002093822508405226052 * (r593 col / rDen col % 65536) + 1182877128228981191006824 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r113 col / rDen col % 65536) + 1178503369159400750307776 * (r603 col / rDen col % 65536) + 1349522587635171336612084 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r123 col / rDen col % 65536) + 1151426889599586838369851 * (r613 col / rDen col % 65536) + 1243110764020540450828106 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r133 col / rDen col % 65536) + 1359271206459912373049664 * (r623 col / rDen col % 65536) + 1291648989122490727114432 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r143 col / rDen col % 65536) + 1196700952892516938062328 * (r633 col / rDen col % 65536) + 1163031444992853801981142 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r153 col / rDen col % 65536) + 1329503893286269477692118 * (r643 col / rDen col % 65536) + 1154003832709111632682858 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r163 col / rDen col % 65536) + 1349062620379217204100376 * (r653 col / rDen col % 65536) + 1280103395696175736086916 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r173 col / rDen col % 65536) + 1281994208085535452822196 * (r663 col / rDen col % 65536) + 1190188668597762562349041 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r183 col / rDen col % 65536) + 1169716553497010808573298 * (r673 col / rDen col % 65536) + 1244931126539825238615409 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r193 col / rDen col % 65536) + 1210523801377297889903046 * (r683 col / rDen col % 65536) + 1206026553878328316762074 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r203 col / rDen col % 65536) + 984013832756587759125418 * (r693 col / rDen col % 65536) + 1228693892414980682221807 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r213 col / rDen col % 65536) + 1168036239277723886394712 * (r703 col / rDen col % 65536) + 1221005632554775677581128 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r223 col / rDen col % 65536) + 1204656379200143425609428 * (r713 col / rDen col % 65536) + 1217528842109614504562082 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r233 col / rDen col % 65536) + 1215368359714636762732120 * (r723 col / rDen col % 65536) + 1221575957570883497169509 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r243 col / rDen col % 65536) + 1170705922724945589371161 * (r733 col / rDen col % 65536) + 1142013000980875748268232 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r253 col / rDen col % 65536) + 1252751558233721832378760 * (r743 col / rDen col % 65536) + 1303137697890373665711952 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r263 col / rDen col % 65536) + 836378033325527014081855 * (r753 col / rDen col % 65536) + 1054894555285380294341602 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r273 col / rDen col % 65536) + 1228815655344294839373126 * (r763 col / rDen col % 65536) + 1263694697534855386241012 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r283 col / rDen col % 65536) + 1163455681078387607795491 * (r773 col / rDen col % 65536) + 1186667094106290096859672 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r293 col / rDen col % 65536) + 1023287505626894762152328 * (r783 col / rDen col % 65536) + 1171172982788168589804740 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r303 col / rDen col % 65536) + 1213815808419108244521556 * (r793 col / rDen col % 65536) + 1193531148556826723472127 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r313 col / rDen col % 65536) + 1278503778675420765257908 * (r803 col / rDen col % 65536) + 1208368078579548022001708 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r323 col / rDen col % 65536) + 1201947471771647694686656 * (r813 col / rDen col % 65536) + 1197371726114586724706116 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r333 col / rDen col % 65536) + 1229528017821578281402658 * (r823 col / rDen col % 65536) + 1210517801079964008854467 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r343 col / rDen col % 65536) + 1391455199986907998590326 * (r833 col / rDen col % 65536) + 1188288544649042922946817 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r353 col / rDen col % 65536) + 1229468828813855148540308 * (r843 col / rDen col % 65536) + 1159784242413879531714563 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r363 col / rDen col % 65536) + 1199817244438900622293432 * (r853 col / rDen col % 65536) + 1149515561984398047059292 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r373 col / rDen col % 65536) + 1147001757906237840143291 * (r863 col / rDen col % 65536) + 1135420609507236234431476 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r383 col / rDen col % 65536) + 1267167730737190221089819 * (r873 col / rDen col % 65536) + 1244484875896782897139165 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r393 col / rDen col % 65536) + 1205631410191389159284000 * (r883 col / rDen col % 65536) + 1223580606331924808286354 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r403 col / rDen col % 65536) + 1089332758876495154553376 * (r893 col / rDen col % 65536) + 1023174694879919113552526 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r413 col / rDen col % 65536) + 1172873602881477266457052 * (r903 col / rDen col % 65536) + 1196382380831673327823821 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r423 col / rDen col % 65536) + 1188356288151476614728731 * (r913 col / rDen col % 65536) + 1219511132223077865028301 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r433 col / rDen col % 65536) + 1137953487018054651687284 * (r923 col / rDen col % 65536) + 1158371853578515411357752 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r443 col / rDen col % 65536) + 1169580589052511294443389 * (r933 col / rDen col % 65536) + 1158690890354557446542587 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r453 col / rDen col % 65536) + 1308750255651453151462195 * (r943 col / rDen col % 65536) + 1146095399261744697527815 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r463 col / rDen col % 65536) + 1218044753819202027734489 * (r953 col / rDen col % 65536) + 961148739983972097064618 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r473 col / rDen col % 65536) + 1292841440813095124644624 * (r963 col / rDen col % 65536) + 1170654410478552188231272 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r483 col / rDen col % 65536) + 1094732537440641386935836 * (r973 col / rDen col % 65536) + 1098571217418912426737934 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177944907840225701818403413 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_335 (col : Nat) : specialized335 col = jrNat 335 col := by
  rfl

def alphaSpecial335 (b : Nat) : Nat :=
  sumNat (fun j => (specialized335 (20*b+j) - if 335 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_335 (b : Nat) : alphaPart 335 b = alphaSpecial335 b := by
  unfold alphaPart alphaSpecial335
  simp only [specialized_correct_335]

theorem alpha_part_335_0 : alphaPart 335 0 = 5779644304877368115033321 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_1 : alphaPart 335 1 = 3692047167980635347293219 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_2 : alphaPart 335 2 = 6017353014246456298981701 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_3 : alphaPart 335 3 = 5882355193994100845113906 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_4 : alphaPart 335 4 = 4081783530313835215072061 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_5 : alphaPart 335 5 = 5700355668458697115642049 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_6 : alphaPart 335 6 = 9043873500397752783331813 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_7 : alphaPart 335 7 = 6530112348145234398189685 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_8 : alphaPart 335 8 = 4348755673806123329303222 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_9 : alphaPart 335 9 = 4507170577840315685207367 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_10 : alphaPart 335 10 = 4739050041924982999184564 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_11 : alphaPart 335 11 = 5129175969979132726706563 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_12 : alphaPart 335 12 = 4574484884496110965631935 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_13 : alphaPart 335 13 = 3674638879109531428237442 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_14 : alphaPart 335 14 = 5164684177434096307615533 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_15 : alphaPart 335 15 = 6106920625005382326038040 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_16 : alphaPart 335 16 = 5763937907896161646137978 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_17 : alphaPart 335 17 = 5572824699699391885867510 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_18 : alphaPart 335 18 = 6188980077814854587472668 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_19 : alphaPart 335 19 = 5909205115153295710283790 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_20 : alphaPart 335 20 = 4495743344103843577341087 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_21 : alphaPart 335 21 = 4597659857513043065924439 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_22 : alphaPart 335 22 = 4563514332861954450573971 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_23 : alphaPart 335 23 = 4511125227021572432441072 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_24 : alphaPart 335 24 = 6403690475596932015702970 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_25 : alphaPart 335 25 = 4283769648325014171730313 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_26 : alphaPart 335 26 = 6027810483901414448190696 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_27 : alphaPart 335 27 = 5579085378676952185340183 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_28 : alphaPart 335 28 = 5225394419919164254761824 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_29 : alphaPart 335 29 = 5070199922713132150359964 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_30 : alphaPart 335 30 = 5147004905756107499827781 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_31 : alphaPart 335 31 = 5091986461520977343254406 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_32 : alphaPart 335 32 = 5476119929820380365616360 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_33 : alphaPart 335 33 = 4984350221752269121317751 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_34 : alphaPart 335 34 = 4618864526315277266349717 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_35 : alphaPart 335 35 = 5712446944492317446262076 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_36 : alphaPart 335 36 = 5000805074073056701028306 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_37 : alphaPart 335 37 = 5089802766729753222907311 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_38 : alphaPart 335 38 = 6593189721035346136379729 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_39 : alphaPart 335 39 = 6035003382129092046579329 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_40 : alphaPart 335 40 = 6219208655865421432665693 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_41 : alphaPart 335 41 = 5588109682231268951973671 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_42 : alphaPart 335 42 = 4820381175128693413276987 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_43 : alphaPart 335 43 = 4815777194370745000789566 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_44 : alphaPart 335 44 = 4466908669667984005813422 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_45 : alphaPart 335 45 = 6488627824412064041096706 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_46 : alphaPart 335 46 = 7032718816805380481541254 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_47 : alphaPart 335 47 = 5427064575158767481211616 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_48 : alphaPart 335 48 = 5861485470679236183523757 := by
  rw [alpha_special_eq_335]
  decide +kernel
theorem alpha_part_335_49 : alphaPart 335 49 = 4955913531949238493217988 := by
  rw [alpha_special_eq_335]
  decide +kernel

def alphaValues335 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5779644304877368115033321 else (if b < 2 then 3692047167980635347293219 else 6017353014246456298981701)) else (if b < 4 then 5882355193994100845113906 else (if b < 5 then 4081783530313835215072061 else 5700355668458697115642049))) else (if b < 9 then (if b < 7 then 9043873500397752783331813 else (if b < 8 then 6530112348145234398189685 else 4348755673806123329303222)) else (if b < 10 then 4507170577840315685207367 else (if b < 11 then 4739050041924982999184564 else 5129175969979132726706563)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4574484884496110965631935 else (if b < 14 then 3674638879109531428237442 else 5164684177434096307615533)) else (if b < 16 then 6106920625005382326038040 else (if b < 17 then 5763937907896161646137978 else 5572824699699391885867510))) else (if b < 21 then (if b < 19 then 6188980077814854587472668 else (if b < 20 then 5909205115153295710283790 else 4495743344103843577341087)) else (if b < 23 then (if b < 22 then 4597659857513043065924439 else 4563514332861954450573971) else (if b < 24 then 4511125227021572432441072 else 6403690475596932015702970))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4283769648325014171730313 else (if b < 27 then 6027810483901414448190696 else 5579085378676952185340183)) else (if b < 29 then 5225394419919164254761824 else (if b < 30 then 5070199922713132150359964 else 5147004905756107499827781))) else (if b < 34 then (if b < 32 then 5091986461520977343254406 else (if b < 33 then 5476119929820380365616360 else 4984350221752269121317751)) else (if b < 35 then 4618864526315277266349717 else (if b < 36 then 5712446944492317446262076 else 5000805074073056701028306)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5089802766729753222907311 else (if b < 39 then 6593189721035346136379729 else 6035003382129092046579329)) else (if b < 41 then 6219208655865421432665693 else (if b < 42 then 5588109682231268951973671 else 4820381175128693413276987))) else (if b < 46 then (if b < 44 then 4815777194370745000789566 else (if b < 45 then 4466908669667984005813422 else 6488627824412064041096706)) else (if b < 48 then (if b < 47 then 7032718816805380481541254 else 5427064575158767481211616) else (if b < 49 then 5861485470679236183523757 else 4955913531949238493217988))))))

theorem alpha_row_335 : alphaRow 335 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 335 380000000000000000000000000 alphaValues335
  · intro b
    fin_cases b
    · exact alpha_part_335_0
    · exact alpha_part_335_1
    · exact alpha_part_335_2
    · exact alpha_part_335_3
    · exact alpha_part_335_4
    · exact alpha_part_335_5
    · exact alpha_part_335_6
    · exact alpha_part_335_7
    · exact alpha_part_335_8
    · exact alpha_part_335_9
    · exact alpha_part_335_10
    · exact alpha_part_335_11
    · exact alpha_part_335_12
    · exact alpha_part_335_13
    · exact alpha_part_335_14
    · exact alpha_part_335_15
    · exact alpha_part_335_16
    · exact alpha_part_335_17
    · exact alpha_part_335_18
    · exact alpha_part_335_19
    · exact alpha_part_335_20
    · exact alpha_part_335_21
    · exact alpha_part_335_22
    · exact alpha_part_335_23
    · exact alpha_part_335_24
    · exact alpha_part_335_25
    · exact alpha_part_335_26
    · exact alpha_part_335_27
    · exact alpha_part_335_28
    · exact alpha_part_335_29
    · exact alpha_part_335_30
    · exact alpha_part_335_31
    · exact alpha_part_335_32
    · exact alpha_part_335_33
    · exact alpha_part_335_34
    · exact alpha_part_335_35
    · exact alpha_part_335_36
    · exact alpha_part_335_37
    · exact alpha_part_335_38
    · exact alpha_part_335_39
    · exact alpha_part_335_40
    · exact alpha_part_335_41
    · exact alpha_part_335_42
    · exact alpha_part_335_43
    · exact alpha_part_335_44
    · exact alpha_part_335_45
    · exact alpha_part_335_46
    · exact alpha_part_335_47
    · exact alpha_part_335_48
    · exact alpha_part_335_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
