module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized356 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207158496739256829453276 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r495 col / rDen col % 65536) + 1229458323018817783393960 * (r986 col / rDen col % 65536))) + (1169889438072879679729990 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r505 col / rDen col % 65536) + 1257891615460168399067900 * (r996 col / rDen col % 65536))) + (1302813815835392120709881 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r515 col / rDen col % 65536) + 1157923677098192818299106 * (r1006 col / rDen col % 65536))) + (1214256836183905402433060 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r525 col / rDen col % 65536) + 1195971991460377296405334 * (r1016 col / rDen col % 65536))) + (1200022935877824646462376 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r535 col / rDen col % 65536) + 1210716668482390450865556 * (r1026 col / rDen col % 65536))) + (1257321728458248243100851 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r545 col / rDen col % 65536) + 1284331614389445594355551 * (r1036 col / rDen col % 65536))) + (1203575215028181489975072 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r555 col / rDen col % 65536) + 1291463568433771949150848 * (r1046 col / rDen col % 65536))) + (1305157683867467759815654 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r565 col / rDen col % 65536) + 1110514756551307204827287 * (r1056 col / rDen col % 65536))) + (1227987009323343840214663 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r575 col / rDen col % 65536) + 1158073552159538962799031 * (r1066 col / rDen col % 65536))) + (1202148761960434797037680 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r585 col / rDen col % 65536) + 1200778537920045714674080 * (r1076 col / rDen col % 65536))) + (1535567711578556590885476 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r595 col / rDen col % 65536) + 1447495848210151221814576 * (r1086 col / rDen col % 65536))) + (1351095554217469731252880 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r605 col / rDen col % 65536) + 1365868934586756899007160 * (r1096 col / rDen col % 65536))) + (1212632979779729566781330 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r615 col / rDen col % 65536) + 1212899031606520615705566 * (r1106 col / rDen col % 65536))) + (1206047792897197598596822 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r625 col / rDen col % 65536) + 1235636181602347395809187 * (r1116 col / rDen col % 65536))) + (1153211855648770580580472 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r635 col / rDen col % 65536) + 1228567299786083734147288 * (r1126 col / rDen col % 65536))) + (1234058046663750467427300 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r645 col / rDen col % 65536) + 1179644963862076544259634 * (r1136 col / rDen col % 65536))) + (1225240320204920286086122 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r655 col / rDen col % 65536) + 1221959034643885415462956 * (r1146 col / rDen col % 65536))) + (1234176123682211905859682 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r665 col / rDen col % 65536) + 1200480521677623298939866 * (r1156 col / rDen col % 65536))) + (1231402746129430497816176 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r675 col / rDen col % 65536) + 1193620648414239159216176 * (r1166 col / rDen col % 65536))) + (1217889142686405350006624 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r685 col / rDen col % 65536) + 1208398974768688921127744 * (r1176 col / rDen col % 65536))) + (1506154927478603766603601 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r695 col / rDen col % 65536) + 710041598808484421034601 * (r1186 col / rDen col % 65536))) + (1209055349820851545491578 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r705 col / rDen col % 65536) + 1196502082385344470324070 * (r1196 col / rDen col % 65536))) + (1505783510201513598106549 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r715 col / rDen col % 65536) + 1197974997608028674825550 * (r1206 col / rDen col % 65536))) + (1268606326802030439360520 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r725 col / rDen col % 65536) + 1213136548007474229645108 * (r1216 col / rDen col % 65536))) + (1209493348889362622874950 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r735 col / rDen col % 65536) + 1215097657078615307182915 * (r1226 col / rDen col % 65536))) + (1195190572177725810204028 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r745 col / rDen col % 65536) + 1260082194246430462390432 * (r1236 col / rDen col % 65536))) + (1232999283053998856668606 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r755 col / rDen col % 65536) + 1420756947596898841850386 * (r1246 col / rDen col % 65536))) + (1260731334307240024145032 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r765 col / rDen col % 65536) + 1180319938091757825138634 * (r1256 col / rDen col % 65536))) + (1480986785289962341319683 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r775 col / rDen col % 65536) + 1386830212270831017923593 * (r1266 col / rDen col % 65536))) + (1223738179958866119172550 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r785 col / rDen col % 65536) + 1355809720933880074003608 * (r1276 col / rDen col % 65536))) + (1206132911775943008207592 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r795 col / rDen col % 65536) + 1210166343846143334592222 * (r1286 col / rDen col % 65536))) + (1221485486414768058054544 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r805 col / rDen col % 65536) + 1246499715676761269956832 * (r1296 col / rDen col % 65536))) + (923291836938504064527157 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r815 col / rDen col % 65536) + 1235827969618007142491986 * (r1306 col / rDen col % 65536))) + (1176747503914516995260174 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r825 col / rDen col % 65536) + 1195818061732919911110122 * (r1316 col / rDen col % 65536))) + (1376522920596318067967456 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r835 col / rDen col % 65536) + 1314246161015557831741556 * (r1326 col / rDen col % 65536))) + (1188963289767629896560976 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r845 col / rDen col % 65536) + 1278076505110486871509776 * (r1336 col / rDen col % 65536))) + (993739042445219641926128 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r855 col / rDen col % 65536) + 1146786881513706335948000 * (r1346 col / rDen col % 65536))) + (1133125319360498072537832 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r865 col / rDen col % 65536) + 1257144635066700265399071 * (r1356 col / rDen col % 65536))) + (1138048869221612089240943 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r875 col / rDen col % 65536) + 1096430226694158327297743 * (r1366 col / rDen col % 65536))) + (1244246194061109778694112 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r885 col / rDen col % 65536) + 1162455871690332574997984 * (r1376 col / rDen col % 65536))) + (1148239297502172139401160 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r895 col / rDen col % 65536) + 1109401132926282732181476 * (r1386 col / rDen col % 65536))) + (1454077240193440840950452 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r905 col / rDen col % 65536) + 1165025003958619119429788 * (r1396 col / rDen col % 65536))) + (1210423047093851232495740 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r915 col / rDen col % 65536) + 1205415823725335335765346 * (r1406 col / rDen col % 65536))) + (1143025409108358896173192 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r925 col / rDen col % 65536) + 1177855114528268539790488 * (r1416 col / rDen col % 65536))) + (1209056191404305642216932 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r935 col / rDen col % 65536) + 1208816528801527462472665 * (r1426 col / rDen col % 65536))) + (1108583583123127606404967 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r945 col / rDen col % 65536) + 1286585061331128391850539 * (r1436 col / rDen col % 65536))) + (1569677211033420974758207 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r955 col / rDen col % 65536) + 866677720887306410425795 * (r1446 col / rDen col % 65536))) + (1255821715752031928609953 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r965 col / rDen col % 65536) + 1151917491886972666934152 * (r1456 col / rDen col % 65536))) + (1194074754659975832227497 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r975 col / rDen col % 65536) + 1164089775237787178365134 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179475381404557723885526208 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_356 (col : Nat) : specialized356 col = jrNat 356 col := by
  rfl

def alphaSpecial356 (b : Nat) : Nat :=
  sumNat (fun j => (specialized356 (20*b+j) - if 356 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_356 (b : Nat) : alphaPart 356 b = alphaSpecial356 b := by
  unfold alphaPart alphaSpecial356
  simp only [specialized_correct_356]

theorem alpha_part_356_0 : alphaPart 356 0 = 6592801267870832526227625 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_1 : alphaPart 356 1 = 8444427677748972470230656 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_2 : alphaPart 356 2 = 6662175978759209771433467 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_3 : alphaPart 356 3 = 6682788709598221196521868 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_4 : alphaPart 356 4 = 6910413029789838853861102 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_5 : alphaPart 356 5 = 6957997591217531058142664 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_6 : alphaPart 356 6 = 7740527624939362475562147 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_7 : alphaPart 356 7 = 6891425532561131836766520 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_8 : alphaPart 356 8 = 7248677114812184988065658 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_9 : alphaPart 356 9 = 5996072969609658658453967 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_10 : alphaPart 356 10 = 6943153869887760965014804 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_11 : alphaPart 356 11 = 4942659367200770910200932 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_12 : alphaPart 356 12 = 8750127403461834194098198 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_13 : alphaPart 356 13 = 7246706805354274532044847 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_14 : alphaPart 356 14 = 8066268969115040892442887 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_15 : alphaPart 356 15 = 7276386899297681187265724 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_16 : alphaPart 356 16 = 6214734588488921396338605 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_17 : alphaPart 356 17 = 4920879757431155372933424 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_18 : alphaPart 356 18 = 7823599334920955089111680 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_19 : alphaPart 356 19 = 4772763446206279182411094 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_20 : alphaPart 356 20 = 8110582018449890041616797 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_21 : alphaPart 356 21 = 4801393203138479641585982 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_22 : alphaPart 356 22 = 5137936581730909494387735 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_23 : alphaPart 356 23 = 6645167852494489201684579 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_24 : alphaPart 356 24 = 7504344553826670345394087 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_25 : alphaPart 356 25 = 7611970465208212378885517 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_26 : alphaPart 356 26 = 5230279572851300140859862 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_27 : alphaPart 356 27 = 6376198807920707012169495 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_28 : alphaPart 356 28 = 6448796367472003052039172 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_29 : alphaPart 356 29 = 4344285878446370462492668 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_30 : alphaPart 356 30 = 5429700367504591339050290 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_31 : alphaPart 356 31 = 6507510756966531937305939 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_32 : alphaPart 356 32 = 5987346865006751970547048 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_33 : alphaPart 356 33 = 7096685756143775022794326 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_34 : alphaPart 356 34 = 6293159537236266652741996 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_35 : alphaPart 356 35 = 7045690163802597404492278 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_36 : alphaPart 356 36 = 6777411024857549266203778 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_37 : alphaPart 356 37 = 7826825987585503717247898 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_38 : alphaPart 356 38 = 6059114925219323891357113 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_39 : alphaPart 356 39 = 6137542813039616108595341 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_40 : alphaPart 356 40 = 6346271041737484888026297 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_41 : alphaPart 356 41 = 8526563542335098617366137 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_42 : alphaPart 356 42 = 7559970149660388268452304 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_43 : alphaPart 356 43 = 6686670308894021156669826 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_44 : alphaPart 356 44 = 7013512200847490005116312 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_45 : alphaPart 356 45 = 6214381796873282144770505 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_46 : alphaPart 356 46 = 6383360886472719565655981 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_47 : alphaPart 356 47 = 9041315566174568998287033 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_48 : alphaPart 356 48 = 6410796090565342364787739 := by
  rw [alpha_special_eq_356]
  decide +kernel
theorem alpha_part_356_49 : alphaPart 356 49 = 8384408731123630959200976 := by
  rw [alpha_special_eq_356]
  decide +kernel

def alphaValues356 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6592801267870832526227625 else (if b < 2 then 8444427677748972470230656 else 6662175978759209771433467)) else (if b < 4 then 6682788709598221196521868 else (if b < 5 then 6910413029789838853861102 else 6957997591217531058142664))) else (if b < 9 then (if b < 7 then 7740527624939362475562147 else (if b < 8 then 6891425532561131836766520 else 7248677114812184988065658)) else (if b < 10 then 5996072969609658658453967 else (if b < 11 then 6943153869887760965014804 else 4942659367200770910200932)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8750127403461834194098198 else (if b < 14 then 7246706805354274532044847 else 8066268969115040892442887)) else (if b < 16 then 7276386899297681187265724 else (if b < 17 then 6214734588488921396338605 else 4920879757431155372933424))) else (if b < 21 then (if b < 19 then 7823599334920955089111680 else (if b < 20 then 4772763446206279182411094 else 8110582018449890041616797)) else (if b < 23 then (if b < 22 then 4801393203138479641585982 else 5137936581730909494387735) else (if b < 24 then 6645167852494489201684579 else 7504344553826670345394087))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7611970465208212378885517 else (if b < 27 then 5230279572851300140859862 else 6376198807920707012169495)) else (if b < 29 then 6448796367472003052039172 else (if b < 30 then 4344285878446370462492668 else 5429700367504591339050290))) else (if b < 34 then (if b < 32 then 6507510756966531937305939 else (if b < 33 then 5987346865006751970547048 else 7096685756143775022794326)) else (if b < 35 then 6293159537236266652741996 else (if b < 36 then 7045690163802597404492278 else 6777411024857549266203778)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7826825987585503717247898 else (if b < 39 then 6059114925219323891357113 else 6137542813039616108595341)) else (if b < 41 then 6346271041737484888026297 else (if b < 42 then 8526563542335098617366137 else 7559970149660388268452304))) else (if b < 46 then (if b < 44 then 6686670308894021156669826 else (if b < 45 then 7013512200847490005116312 else 6214381796873282144770505)) else (if b < 48 then (if b < 47 then 6383360886472719565655981 else 9041315566174568998287033) else (if b < 49 then 6410796090565342364787739 else 8384408731123630959200976))))))

theorem alpha_row_356 : alphaRow 356 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 356 380000000000000000000000000 alphaValues356
  · intro b
    fin_cases b
    · exact alpha_part_356_0
    · exact alpha_part_356_1
    · exact alpha_part_356_2
    · exact alpha_part_356_3
    · exact alpha_part_356_4
    · exact alpha_part_356_5
    · exact alpha_part_356_6
    · exact alpha_part_356_7
    · exact alpha_part_356_8
    · exact alpha_part_356_9
    · exact alpha_part_356_10
    · exact alpha_part_356_11
    · exact alpha_part_356_12
    · exact alpha_part_356_13
    · exact alpha_part_356_14
    · exact alpha_part_356_15
    · exact alpha_part_356_16
    · exact alpha_part_356_17
    · exact alpha_part_356_18
    · exact alpha_part_356_19
    · exact alpha_part_356_20
    · exact alpha_part_356_21
    · exact alpha_part_356_22
    · exact alpha_part_356_23
    · exact alpha_part_356_24
    · exact alpha_part_356_25
    · exact alpha_part_356_26
    · exact alpha_part_356_27
    · exact alpha_part_356_28
    · exact alpha_part_356_29
    · exact alpha_part_356_30
    · exact alpha_part_356_31
    · exact alpha_part_356_32
    · exact alpha_part_356_33
    · exact alpha_part_356_34
    · exact alpha_part_356_35
    · exact alpha_part_356_36
    · exact alpha_part_356_37
    · exact alpha_part_356_38
    · exact alpha_part_356_39
    · exact alpha_part_356_40
    · exact alpha_part_356_41
    · exact alpha_part_356_42
    · exact alpha_part_356_43
    · exact alpha_part_356_44
    · exact alpha_part_356_45
    · exact alpha_part_356_46
    · exact alpha_part_356_47
    · exact alpha_part_356_48
    · exact alpha_part_356_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
