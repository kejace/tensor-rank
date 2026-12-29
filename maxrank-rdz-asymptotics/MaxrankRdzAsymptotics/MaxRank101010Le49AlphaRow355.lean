module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized355 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1226125430477090208379966 * (r3 col / rDen col % 65536) + 1254711190634683869029936 * (r495 col / rDen col % 65536) + 1229458323018817783393960 * (r985 col / rDen col % 65536))) + (1225737964020460257367920 * (r13 col / rDen col % 65536) + 1212407716139569138941840 * (r505 col / rDen col % 65536) + 1257891615460168399067900 * (r995 col / rDen col % 65536))) + (1095438331877532892515146 * (r23 col / rDen col % 65536) + 1287795454470958242160660 * (r515 col / rDen col % 65536) + 1157923677098192818299106 * (r1005 col / rDen col % 65536))) + (1184992089923351780507980 * (r33 col / rDen col % 65536) + 1243719725782952178692194 * (r525 col / rDen col % 65536) + 1195971991460377296405334 * (r1015 col / rDen col % 65536))) + (1185252438849104475552716 * (r43 col / rDen col % 65536) + 1193568206404064308105239 * (r535 col / rDen col % 65536) + 1210716668482390450865556 * (r1025 col / rDen col % 65536))) + (1274363839641130599987476 * (r53 col / rDen col % 65536) + 1304545846795956648334476 * (r545 col / rDen col % 65536) + 1284331614389445594355551 * (r1035 col / rDen col % 65536))) + (1280602604883666230437422 * (r63 col / rDen col % 65536) + 1330802360483402603961088 * (r555 col / rDen col % 65536) + 1291463568433771949150848 * (r1045 col / rDen col % 65536))) + (1193359817496315297651258 * (r73 col / rDen col % 65536) + 1227707671519125685913334 * (r565 col / rDen col % 65536) + 1110514756551307204827287 * (r1055 col / rDen col % 65536))) + (1212748092281046142977723 * (r83 col / rDen col % 65536) + 1203325957995940894777541 * (r575 col / rDen col % 65536) + 1158073552159538962799031 * (r1065 col / rDen col % 65536))) + (1214495698169632173589744 * (r93 col / rDen col % 65536) + 963228960279976648746838 * (r585 col / rDen col % 65536) + 1200778537920045714674080 * (r1075 col / rDen col % 65536))) + (1162262898918781129932076 * (r103 col / rDen col % 65536) + 1181002093822508405226052 * (r595 col / rDen col % 65536) + 1447495848210151221814576 * (r1085 col / rDen col % 65536))) + (1195672064332400957272576 * (r113 col / rDen col % 65536) + 1178503369159400750307776 * (r605 col / rDen col % 65536) + 1365868934586756899007160 * (r1095 col / rDen col % 65536))) + (1196293808891492099145146 * (r123 col / rDen col % 65536) + 1151426889599586838369851 * (r615 col / rDen col % 65536) + 1212899031606520615705566 * (r1105 col / rDen col % 65536))) + (1249103671112617989646784 * (r133 col / rDen col % 65536) + 1359271206459912373049664 * (r625 col / rDen col % 65536) + 1235636181602347395809187 * (r1115 col / rDen col % 65536))) + (1198283091366953051732800 * (r143 col / rDen col % 65536) + 1196700952892516938062328 * (r635 col / rDen col % 65536) + 1228567299786083734147288 * (r1125 col / rDen col % 65536))) + (1190071008478617812592812 * (r153 col / rDen col % 65536) + 1329503893286269477692118 * (r645 col / rDen col % 65536) + 1179644963862076544259634 * (r1135 col / rDen col % 65536))) + (1232349228505687445077986 * (r163 col / rDen col % 65536) + 1349062620379217204100376 * (r655 col / rDen col % 65536) + 1221959034643885415462956 * (r1145 col / rDen col % 65536))) + (1183328309915973381602824 * (r173 col / rDen col % 65536) + 1281994208085535452822196 * (r665 col / rDen col % 65536) + 1200480521677623298939866 * (r1155 col / rDen col % 65536))) + (1241773480619842572686176 * (r183 col / rDen col % 65536) + 1169716553497010808573298 * (r675 col / rDen col % 65536) + 1193620648414239159216176 * (r1165 col / rDen col % 65536))) + (1200429635863010170082016 * (r193 col / rDen col % 65536) + 1210523801377297889903046 * (r685 col / rDen col % 65536) + 1208398974768688921127744 * (r1175 col / rDen col % 65536))) + (1376464388119723911866826 * (r203 col / rDen col % 65536) + 984013832756587759125418 * (r695 col / rDen col % 65536) + 710041598808484421034601 * (r1185 col / rDen col % 65536))) + (1225684624857021602418320 * (r213 col / rDen col % 65536) + 1168036239277723886394712 * (r705 col / rDen col % 65536) + 1196502082385344470324070 * (r1195 col / rDen col % 65536))) + (1339264759122017755928678 * (r223 col / rDen col % 65536) + 1204656379200143425609428 * (r715 col / rDen col % 65536) + 1197974997608028674825550 * (r1205 col / rDen col % 65536))) + (1246922205388607656127968 * (r233 col / rDen col % 65536) + 1215368359714636762732120 * (r725 col / rDen col % 65536) + 1213136548007474229645108 * (r1215 col / rDen col % 65536))) + (1201404294925163980168811 * (r243 col / rDen col % 65536) + 1170705922724945589371161 * (r735 col / rDen col % 65536) + 1215097657078615307182915 * (r1225 col / rDen col % 65536))) + (1232702505347501036161012 * (r253 col / rDen col % 65536) + 1252751558233721832378760 * (r745 col / rDen col % 65536) + 1260082194246430462390432 * (r1235 col / rDen col % 65536))) + (871985697336557203176686 * (r263 col / rDen col % 65536) + 836378033325527014081855 * (r755 col / rDen col % 65536) + 1420756947596898841850386 * (r1245 col / rDen col % 65536))) + (1143872587504048988322076 * (r273 col / rDen col % 65536) + 1228815655344294839373126 * (r765 col / rDen col % 65536) + 1180319938091757825138634 * (r1255 col / rDen col % 65536))) + (1130620832093718313569571 * (r283 col / rDen col % 65536) + 1163455681078387607795491 * (r775 col / rDen col % 65536) + 1386830212270831017923593 * (r1265 col / rDen col % 65536))) + (1165569861393021129611820 * (r293 col / rDen col % 65536) + 1023287505626894762152328 * (r785 col / rDen col % 65536) + 1355809720933880074003608 * (r1275 col / rDen col % 65536))) + (1211516477683612429209496 * (r303 col / rDen col % 65536) + 1213815808419108244521556 * (r795 col / rDen col % 65536) + 1210166343846143334592222 * (r1285 col / rDen col % 65536))) + (1254190960953007907945368 * (r313 col / rDen col % 65536) + 1278503778675420765257908 * (r805 col / rDen col % 65536) + 1246499715676761269956832 * (r1295 col / rDen col % 65536))) + (1094532507269242836179424 * (r323 col / rDen col % 65536) + 1201947471771647694686656 * (r815 col / rDen col % 65536) + 1235827969618007142491986 * (r1305 col / rDen col % 65536))) + (1198178763057551411975444 * (r333 col / rDen col % 65536) + 1229528017821578281402658 * (r825 col / rDen col % 65536) + 1195818061732919911110122 * (r1315 col / rDen col % 65536))) + (1347468562740531178173176 * (r343 col / rDen col % 65536) + 1391455199986907998590326 * (r835 col / rDen col % 65536) + 1314246161015557831741556 * (r1325 col / rDen col % 65536))) + (1304135889414787968326976 * (r353 col / rDen col % 65536) + 1229468828813855148540308 * (r845 col / rDen col % 65536) + 1278076505110486871509776 * (r1335 col / rDen col % 65536))) + (1256001398383536311766592 * (r363 col / rDen col % 65536) + 1199817244438900622293432 * (r855 col / rDen col % 65536) + 1146786881513706335948000 * (r1345 col / rDen col % 65536))) + (1123560776271031534304013 * (r373 col / rDen col % 65536) + 1147001757906237840143291 * (r865 col / rDen col % 65536) + 1257144635066700265399071 * (r1355 col / rDen col % 65536))) + (1116381704556539537718605 * (r383 col / rDen col % 65536) + 1267167730737190221089819 * (r875 col / rDen col % 65536) + 1096430226694158327297743 * (r1365 col / rDen col % 65536))) + (1214101894195081236971264 * (r393 col / rDen col % 65536) + 1205631410191389159284000 * (r885 col / rDen col % 65536) + 1162455871690332574997984 * (r1375 col / rDen col % 65536))) + (1343077399757117943222400 * (r403 col / rDen col % 65536) + 1089332758876495154553376 * (r895 col / rDen col % 65536) + 1109401132926282732181476 * (r1385 col / rDen col % 65536))) + (1341702958049951624658064 * (r413 col / rDen col % 65536) + 1172873602881477266457052 * (r905 col / rDen col % 65536) + 1165025003958619119429788 * (r1395 col / rDen col % 65536))) + (1228023634528002508471382 * (r423 col / rDen col % 65536) + 1188356288151476614728731 * (r915 col / rDen col % 65536) + 1205415823725335335765346 * (r1405 col / rDen col % 65536))) + (1276778341777402342943710 * (r433 col / rDen col % 65536) + 1137953487018054651687284 * (r925 col / rDen col % 65536) + 1177855114528268539790488 * (r1415 col / rDen col % 65536))) + (1209483769310463190516813 * (r443 col / rDen col % 65536) + 1169580589052511294443389 * (r935 col / rDen col % 65536) + 1208816528801527462472665 * (r1425 col / rDen col % 65536))) + (1522500407428699285160809 * (r453 col / rDen col % 65536) + 1308750255651453151462195 * (r945 col / rDen col % 65536) + 1286585061331128391850539 * (r1435 col / rDen col % 65536))) + (1201178052371226096628003 * (r463 col / rDen col % 65536) + 1218044753819202027734489 * (r955 col / rDen col % 65536) + 866677720887306410425795 * (r1445 col / rDen col % 65536))) + (1086285989922735689095474 * (r473 col / rDen col % 65536) + 1292841440813095124644624 * (r965 col / rDen col % 65536) + 1151917491886972666934152 * (r1455 col / rDen col % 65536))) + (1231758479766105032713346 * (r483 col / rDen col % 65536) + 1094732537440641386935836 * (r975 col / rDen col % 65536) + 1164089775237787178365134 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177759307704372283202220232 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_355 (col : Nat) : specialized355 col = jrNat 355 col := by
  rfl

def alphaSpecial355 (b : Nat) : Nat :=
  sumNat (fun j => (specialized355 (20*b+j) - if 355 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_355 (b : Nat) : alphaPart 355 b = alphaSpecial355 b := by
  unfold alphaPart alphaSpecial355
  simp only [specialized_correct_355]

theorem alpha_part_355_0 : alphaPart 355 0 = 5158450338290384396376950 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_1 : alphaPart 355 1 = 5952456684675866436903925 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_2 : alphaPart 355 2 = 4703805181796066442962290 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_3 : alphaPart 355 3 = 7080596846266209300947468 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_4 : alphaPart 355 4 = 6435340245022290437219253 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_5 : alphaPart 355 5 = 5375905791709722957601221 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_6 : alphaPart 355 6 = 6163633796592335631911813 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_7 : alphaPart 355 7 = 6193373726324336613869311 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_8 : alphaPart 355 8 = 6077212997540366751232904 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_9 : alphaPart 355 9 = 5591800141613927514611386 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_10 : alphaPart 355 10 = 3836526776478322995977324 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_11 : alphaPart 355 11 = 6561661473848544323923753 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_12 : alphaPart 355 12 = 3909606981526209408925614 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_13 : alphaPart 355 13 = 7448723476318565219882545 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_14 : alphaPart 355 14 = 6421863911565769778258154 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_15 : alphaPart 355 15 = 5944246975176680790402784 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_16 : alphaPart 355 16 = 4766444564287203962014186 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_17 : alphaPart 355 17 = 3892619662608406958548341 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_18 : alphaPart 355 18 = 6036491401914530177211527 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_19 : alphaPart 355 19 = 6006721124145730685836077 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_20 : alphaPart 355 20 = 5995810916965844258368444 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_21 : alphaPart 355 21 = 6719047076995239772854912 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_22 : alphaPart 355 22 = 6002647897077791507906062 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_23 : alphaPart 355 23 = 6595835892966395518712252 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_24 : alphaPart 355 24 = 6098081857611422404422367 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_25 : alphaPart 355 25 = 6869861371559651396022922 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_26 : alphaPart 355 26 = 4612490840291463442714817 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_27 : alphaPart 355 27 = 3969785116744497410730428 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_28 : alphaPart 355 28 = 5855697082395210447949614 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_29 : alphaPart 355 29 = 4490266561603174252762649 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_30 : alphaPart 355 30 = 6336822022763286784453280 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_31 : alphaPart 355 31 = 6156153215911917259148411 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_32 : alphaPart 355 32 = 6384290492696671384594123 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_33 : alphaPart 355 33 = 4440433700998739271364464 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_34 : alphaPart 355 34 = 6374537355584043398881484 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_35 : alphaPart 355 35 = 5924302963359663132908051 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_36 : alphaPart 355 36 = 5498123225417663850325273 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_37 : alphaPart 355 37 = 5299623916160615102404459 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_38 : alphaPart 355 38 = 6553551158477716945538129 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_39 : alphaPart 355 39 = 6572228846891260302387124 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_40 : alphaPart 355 40 = 6156767485044191749496083 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_41 : alphaPart 355 41 = 6352679265962783419921493 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_42 : alphaPart 355 42 = 5946475270800559071157725 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_43 : alphaPart 355 43 = 4698492786378077750976126 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_44 : alphaPart 355 44 = 5147536985772304632424936 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_45 : alphaPart 355 45 = 8036887192415135677696280 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_46 : alphaPart 355 46 = 4927893436985248904986977 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_47 : alphaPart 355 47 = 5723414625643139794838662 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_48 : alphaPart 355 48 = 5773825531558302793919156 := by
  rw [alpha_special_eq_355]
  decide +kernel
theorem alpha_part_355_49 : alphaPart 355 49 = 6665310359887280396382419 := by
  rw [alpha_special_eq_355]
  decide +kernel

def alphaValues355 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5158450338290384396376950 else (if b < 2 then 5952456684675866436903925 else 4703805181796066442962290)) else (if b < 4 then 7080596846266209300947468 else (if b < 5 then 6435340245022290437219253 else 5375905791709722957601221))) else (if b < 9 then (if b < 7 then 6163633796592335631911813 else (if b < 8 then 6193373726324336613869311 else 6077212997540366751232904)) else (if b < 10 then 5591800141613927514611386 else (if b < 11 then 3836526776478322995977324 else 6561661473848544323923753)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3909606981526209408925614 else (if b < 14 then 7448723476318565219882545 else 6421863911565769778258154)) else (if b < 16 then 5944246975176680790402784 else (if b < 17 then 4766444564287203962014186 else 3892619662608406958548341))) else (if b < 21 then (if b < 19 then 6036491401914530177211527 else (if b < 20 then 6006721124145730685836077 else 5995810916965844258368444)) else (if b < 23 then (if b < 22 then 6719047076995239772854912 else 6002647897077791507906062) else (if b < 24 then 6595835892966395518712252 else 6098081857611422404422367))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6869861371559651396022922 else (if b < 27 then 4612490840291463442714817 else 3969785116744497410730428)) else (if b < 29 then 5855697082395210447949614 else (if b < 30 then 4490266561603174252762649 else 6336822022763286784453280))) else (if b < 34 then (if b < 32 then 6156153215911917259148411 else (if b < 33 then 6384290492696671384594123 else 4440433700998739271364464)) else (if b < 35 then 6374537355584043398881484 else (if b < 36 then 5924302963359663132908051 else 5498123225417663850325273)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5299623916160615102404459 else (if b < 39 then 6553551158477716945538129 else 6572228846891260302387124)) else (if b < 41 then 6156767485044191749496083 else (if b < 42 then 6352679265962783419921493 else 5946475270800559071157725))) else (if b < 46 then (if b < 44 then 4698492786378077750976126 else (if b < 45 then 5147536985772304632424936 else 8036887192415135677696280)) else (if b < 48 then (if b < 47 then 4927893436985248904986977 else 5723414625643139794838662) else (if b < 49 then 5773825531558302793919156 else 6665310359887280396382419))))))

theorem alpha_row_355 : alphaRow 355 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 355 380000000000000000000000000 alphaValues355
  · intro b
    fin_cases b
    · exact alpha_part_355_0
    · exact alpha_part_355_1
    · exact alpha_part_355_2
    · exact alpha_part_355_3
    · exact alpha_part_355_4
    · exact alpha_part_355_5
    · exact alpha_part_355_6
    · exact alpha_part_355_7
    · exact alpha_part_355_8
    · exact alpha_part_355_9
    · exact alpha_part_355_10
    · exact alpha_part_355_11
    · exact alpha_part_355_12
    · exact alpha_part_355_13
    · exact alpha_part_355_14
    · exact alpha_part_355_15
    · exact alpha_part_355_16
    · exact alpha_part_355_17
    · exact alpha_part_355_18
    · exact alpha_part_355_19
    · exact alpha_part_355_20
    · exact alpha_part_355_21
    · exact alpha_part_355_22
    · exact alpha_part_355_23
    · exact alpha_part_355_24
    · exact alpha_part_355_25
    · exact alpha_part_355_26
    · exact alpha_part_355_27
    · exact alpha_part_355_28
    · exact alpha_part_355_29
    · exact alpha_part_355_30
    · exact alpha_part_355_31
    · exact alpha_part_355_32
    · exact alpha_part_355_33
    · exact alpha_part_355_34
    · exact alpha_part_355_35
    · exact alpha_part_355_36
    · exact alpha_part_355_37
    · exact alpha_part_355_38
    · exact alpha_part_355_39
    · exact alpha_part_355_40
    · exact alpha_part_355_41
    · exact alpha_part_355_42
    · exact alpha_part_355_43
    · exact alpha_part_355_44
    · exact alpha_part_355_45
    · exact alpha_part_355_46
    · exact alpha_part_355_47
    · exact alpha_part_355_48
    · exact alpha_part_355_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
