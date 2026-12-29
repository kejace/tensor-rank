module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized138 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199130428546223082366856 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r988 col / rDen col % 65536))) + (989118411885569738583654 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r998 col / rDen col % 65536))) + (1056167199058172591190648 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1008 col / rDen col % 65536))) + (1236278317827590937998008 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1018 col / rDen col % 65536))) + (1075073915966605047038308 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1028 col / rDen col % 65536))) + (1205322199758578350136344 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1038 col / rDen col % 65536))) + (1163256268163485061412407 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1048 col / rDen col % 65536))) + (1138236993308048596093675 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1058 col / rDen col % 65536))) + (1232181855532151820305986 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1068 col / rDen col % 65536))) + (1441721712415821542620641 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1078 col / rDen col % 65536))) + (1187896522015837084946436 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1088 col / rDen col % 65536))) + (1166580068599066624248816 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1098 col / rDen col % 65536))) + (1157201070167220355282314 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1108 col / rDen col % 65536))) + (1280827060722336928034176 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1118 col / rDen col % 65536))) + (1220318532121745914848762 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1128 col / rDen col % 65536))) + (1133916934010975344629886 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1138 col / rDen col % 65536))) + (1120270222278080940721309 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1148 col / rDen col % 65536))) + (1201394256798450285987949 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1158 col / rDen col % 65536))) + (1225555326605372213263315 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1168 col / rDen col % 65536))) + (1228586603450867855573692 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1178 col / rDen col % 65536))) + (1196855152538997667334803 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1188 col / rDen col % 65536))) + (1208428420523555976839704 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1198 col / rDen col % 65536))) + (1122731330057101219576482 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1208 col / rDen col % 65536))) + (1202766601404999920437855 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1218 col / rDen col % 65536))) + (1025255666540001866288344 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1228 col / rDen col % 65536))) + (1306152444970295200114784 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1238 col / rDen col % 65536))) + (1127567361841674711298978 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1248 col / rDen col % 65536))) + (1426951004967172983062664 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1258 col / rDen col % 65536))) + (1189515119370562212909352 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1268 col / rDen col % 65536))) + (1233058340113008631598723 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1278 col / rDen col % 65536))) + (1234254330833761729152067 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1288 col / rDen col % 65536))) + (1210062502656877717094429 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1298 col / rDen col % 65536))) + (1207575982892765517377182 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1308 col / rDen col % 65536))) + (1211550201039252049753090 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1318 col / rDen col % 65536))) + (1211346556192805892415155 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1328 col / rDen col % 65536))) + (987699847015407288854004 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1338 col / rDen col % 65536))) + (1039587686934241954389838 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1348 col / rDen col % 65536))) + (1209890935352224880596996 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1358 col / rDen col % 65536))) + (1191595645486025210713405 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1368 col / rDen col % 65536))) + (1219026103155702831847867 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1378 col / rDen col % 65536))) + (1130645304490923460397536 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1388 col / rDen col % 65536))) + (1217441495504048438419091 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1398 col / rDen col % 65536))) + (1217267788138989767182426 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1408 col / rDen col % 65536))) + (1369098365786749520845514 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1418 col / rDen col % 65536))) + (987048254062536565786519 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1428 col / rDen col % 65536))) + (1322834228347616551509835 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1438 col / rDen col % 65536))) + (1363391385311404592056450 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1448 col / rDen col % 65536))) + (1147428144152459112327998 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1458 col / rDen col % 65536))) + (1317725015269152164442582 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176409952304000482177501274 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_138 (col : Nat) : specialized138 col = jrNat 138 col := by
  rfl

def alphaSpecial138 (b : Nat) : Nat :=
  sumNat (fun j => (specialized138 (20*b+j) - if 138 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_138 (b : Nat) : alphaPart 138 b = alphaSpecial138 b := by
  unfold alphaPart alphaSpecial138
  simp only [specialized_correct_138]

theorem alpha_part_138_0 : alphaPart 138 0 = 4972596785331951360488117 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_1 : alphaPart 138 1 = 5908246400461647926637237 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_2 : alphaPart 138 2 = 4958163776330533255702780 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_3 : alphaPart 138 3 = 7097320897762457826953053 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_4 : alphaPart 138 4 = 5552135195186804928525559 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_5 : alphaPart 138 5 = 5310122446829016786136702 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_6 : alphaPart 138 6 = 5642381629870278601178390 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_7 : alphaPart 138 7 = 4613446721600543530903061 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_8 : alphaPart 138 8 = 4485357073743352335853458 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_9 : alphaPart 138 9 = 5292786738089623362773825 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_10 : alphaPart 138 10 = 5306173913844550639659675 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_11 : alphaPart 138 11 = 6481793207022166563967058 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_12 : alphaPart 138 12 = 4015047256537102013397834 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_13 : alphaPart 138 13 = 4852983250454889912237166 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_14 : alphaPart 138 14 = 3916051409222680861603722 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_15 : alphaPart 138 15 = 5195962781942886571466593 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_16 : alphaPart 138 16 = 5185636291834181389837697 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_17 : alphaPart 138 17 = 6479544104451622393334729 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_18 : alphaPart 138 18 = 6831846079127784838214071 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_19 : alphaPart 138 19 = 5858509944750443684411309 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_20 : alphaPart 138 20 = 4644439723827868847107789 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_21 : alphaPart 138 21 = 7140124753699458473298178 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_22 : alphaPart 138 22 = 4952152936196881189352576 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_23 : alphaPart 138 23 = 4282125525684037023951277 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_24 : alphaPart 138 24 = 5601201391356944749275082 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_25 : alphaPart 138 25 = 5754055167058499895607409 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_26 : alphaPart 138 26 = 4927609421129845084039071 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_27 : alphaPart 138 27 = 5035103983261850963931997 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_28 : alphaPart 138 28 = 4454535602325631073525112 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_29 : alphaPart 138 29 = 4364989125841769222389327 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_30 : alphaPart 138 30 = 3485934717331074117611370 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_31 : alphaPart 138 31 = 5398393064469433694008127 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_32 : alphaPart 138 32 = 5184939159201492865848174 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_33 : alphaPart 138 33 = 5008250403088455671259390 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_34 : alphaPart 138 34 = 5088502045871285664886756 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_35 : alphaPart 138 35 = 5230425317696096479714493 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_36 : alphaPart 138 36 = 6115903044477795734205154 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_37 : alphaPart 138 37 = 5438733218315519830593104 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_38 : alphaPart 138 38 = 4111583713686235896579754 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_39 : alphaPart 138 39 = 5307990615336619702175033 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_40 : alphaPart 138 40 = 5525057328283757543771005 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_41 : alphaPart 138 41 = 4134999147272924791646479 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_42 : alphaPart 138 42 = 4708343967961716785319458 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_43 : alphaPart 138 43 = 4585000622175086757348612 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_44 : alphaPart 138 44 = 4018753221170901867077614 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_45 : alphaPart 138 45 = 6914880588770019783112916 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_46 : alphaPart 138 46 = 4762928203121709581049608 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_47 : alphaPart 138 47 = 5837507781143014539052114 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_48 : alphaPart 138 48 = 4650704200612573446772332 := by
  rw [alpha_special_eq_138]
  decide +kernel
theorem alpha_part_138_49 : alphaPart 138 49 = 4641688655237287340403223 := by
  rw [alpha_special_eq_138]
  decide +kernel

def alphaValues138 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4972596785331951360488117 else (if b < 2 then 5908246400461647926637237 else 4958163776330533255702780)) else (if b < 4 then 7097320897762457826953053 else (if b < 5 then 5552135195186804928525559 else 5310122446829016786136702))) else (if b < 9 then (if b < 7 then 5642381629870278601178390 else (if b < 8 then 4613446721600543530903061 else 4485357073743352335853458)) else (if b < 10 then 5292786738089623362773825 else (if b < 11 then 5306173913844550639659675 else 6481793207022166563967058)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4015047256537102013397834 else (if b < 14 then 4852983250454889912237166 else 3916051409222680861603722)) else (if b < 16 then 5195962781942886571466593 else (if b < 17 then 5185636291834181389837697 else 6479544104451622393334729))) else (if b < 21 then (if b < 19 then 6831846079127784838214071 else (if b < 20 then 5858509944750443684411309 else 4644439723827868847107789)) else (if b < 23 then (if b < 22 then 7140124753699458473298178 else 4952152936196881189352576) else (if b < 24 then 4282125525684037023951277 else 5601201391356944749275082))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5754055167058499895607409 else (if b < 27 then 4927609421129845084039071 else 5035103983261850963931997)) else (if b < 29 then 4454535602325631073525112 else (if b < 30 then 4364989125841769222389327 else 3485934717331074117611370))) else (if b < 34 then (if b < 32 then 5398393064469433694008127 else (if b < 33 then 5184939159201492865848174 else 5008250403088455671259390)) else (if b < 35 then 5088502045871285664886756 else (if b < 36 then 5230425317696096479714493 else 6115903044477795734205154)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5438733218315519830593104 else (if b < 39 then 4111583713686235896579754 else 5307990615336619702175033)) else (if b < 41 then 5525057328283757543771005 else (if b < 42 then 4134999147272924791646479 else 4708343967961716785319458))) else (if b < 46 then (if b < 44 then 4585000622175086757348612 else (if b < 45 then 4018753221170901867077614 else 6914880588770019783112916)) else (if b < 48 then (if b < 47 then 4762928203121709581049608 else 5837507781143014539052114) else (if b < 49 then 4650704200612573446772332 else 4641688655237287340403223))))))

theorem alpha_row_138 : alphaRow 138 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 138 380000000000000000000000000 alphaValues138
  · intro b
    fin_cases b
    · exact alpha_part_138_0
    · exact alpha_part_138_1
    · exact alpha_part_138_2
    · exact alpha_part_138_3
    · exact alpha_part_138_4
    · exact alpha_part_138_5
    · exact alpha_part_138_6
    · exact alpha_part_138_7
    · exact alpha_part_138_8
    · exact alpha_part_138_9
    · exact alpha_part_138_10
    · exact alpha_part_138_11
    · exact alpha_part_138_12
    · exact alpha_part_138_13
    · exact alpha_part_138_14
    · exact alpha_part_138_15
    · exact alpha_part_138_16
    · exact alpha_part_138_17
    · exact alpha_part_138_18
    · exact alpha_part_138_19
    · exact alpha_part_138_20
    · exact alpha_part_138_21
    · exact alpha_part_138_22
    · exact alpha_part_138_23
    · exact alpha_part_138_24
    · exact alpha_part_138_25
    · exact alpha_part_138_26
    · exact alpha_part_138_27
    · exact alpha_part_138_28
    · exact alpha_part_138_29
    · exact alpha_part_138_30
    · exact alpha_part_138_31
    · exact alpha_part_138_32
    · exact alpha_part_138_33
    · exact alpha_part_138_34
    · exact alpha_part_138_35
    · exact alpha_part_138_36
    · exact alpha_part_138_37
    · exact alpha_part_138_38
    · exact alpha_part_138_39
    · exact alpha_part_138_40
    · exact alpha_part_138_41
    · exact alpha_part_138_42
    · exact alpha_part_138_43
    · exact alpha_part_138_44
    · exact alpha_part_138_45
    · exact alpha_part_138_46
    · exact alpha_part_138_47
    · exact alpha_part_138_48
    · exact alpha_part_138_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
