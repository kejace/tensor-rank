module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized139 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198279604458046323097907 * (r1 col / rDen col % 65536) + 1364951833679887732664512 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r989 col / rDen col % 65536))) + (1380426930791857906377866 * (r11 col / rDen col % 65536) + 1227651633616164336659576 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r999 col / rDen col % 65536))) + (1240034558863149947699241 * (r21 col / rDen col % 65536) + 1204851508660946641871121 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1009 col / rDen col % 65536))) + (1325774085969388251299788 * (r31 col / rDen col % 65536) + 1439525419076105743796553 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1019 col / rDen col % 65536))) + (1109178203744325108101548 * (r41 col / rDen col % 65536) + 1294688512938321527007054 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1029 col / rDen col % 65536))) + (1205624099861923795592854 * (r51 col / rDen col % 65536) + 1138177542098444226647953 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1039 col / rDen col % 65536))) + (1245594643317426764784530 * (r61 col / rDen col % 65536) + 1192835500247554400556394 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1049 col / rDen col % 65536))) + (1167704233349935575945685 * (r71 col / rDen col % 65536) + 1242610037227180039226656 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1059 col / rDen col % 65536))) + (1247301343159463059835056 * (r81 col / rDen col % 65536) + 1459964183896859682702400 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1069 col / rDen col % 65536))) + (1255848980300355997385226 * (r91 col / rDen col % 65536) + 1180797630771710572831186 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1079 col / rDen col % 65536))) + (1212118109776247225867540 * (r101 col / rDen col % 65536) + 1211970806197326930581808 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1089 col / rDen col % 65536))) + (1181138388071519851638156 * (r111 col / rDen col % 65536) + 1212983646647353863867476 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1099 col / rDen col % 65536))) + (1150106839242689149252140 * (r121 col / rDen col % 65536) + 1062546603578697156068582 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1109 col / rDen col % 65536))) + (1193431822874572518679360 * (r131 col / rDen col % 65536) + 1219825737033955098949846 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1119 col / rDen col % 65536))) + (1302815726760452777497126 * (r141 col / rDen col % 65536) + 1207428976809226858893976 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1129 col / rDen col % 65536))) + (1215791236801770740097760 * (r151 col / rDen col % 65536) + 1224965398460834740886080 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1139 col / rDen col % 65536))) + (1325154122529495180421510 * (r161 col / rDen col % 65536) + 1000329041542347589981322 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1149 col / rDen col % 65536))) + (1193422001772334421950768 * (r171 col / rDen col % 65536) + 1277322999238955481289824 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1159 col / rDen col % 65536))) + (1214150958484730524980211 * (r181 col / rDen col % 65536) + 1202418439975342447361956 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1169 col / rDen col % 65536))) + (1046991448540041007196344 * (r191 col / rDen col % 65536) + 1456110107353219291496464 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1179 col / rDen col % 65536))) + (1210529941935354579167545 * (r201 col / rDen col % 65536) + 1207526136944042750112910 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1189 col / rDen col % 65536))) + (1194832420242477607393928 * (r211 col / rDen col % 65536) + 1248092776699425784328373 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1199 col / rDen col % 65536))) + (1402620182555273471689750 * (r221 col / rDen col % 65536) + 972128633568843775760146 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1209 col / rDen col % 65536))) + (1406079326599590720946538 * (r231 col / rDen col % 65536) + 1237082172354513225348454 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1219 col / rDen col % 65536))) + (1369977706293183569905624 * (r241 col / rDen col % 65536) + 1440022264173465568028758 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1229 col / rDen col % 65536))) + (1227819506473628958055484 * (r251 col / rDen col % 65536) + 1225881736490687082688078 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1239 col / rDen col % 65536))) + (1114647725598430688431222 * (r261 col / rDen col % 65536) + 1251559264895516938200064 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1249 col / rDen col % 65536))) + (963146650465742487990260 * (r271 col / rDen col % 65536) + 1189477087717306139526039 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1259 col / rDen col % 65536))) + (1217967853012017086572072 * (r281 col / rDen col % 65536) + 1205093695110291025164283 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1269 col / rDen col % 65536))) + (1212900795606885681225094 * (r291 col / rDen col % 65536) + 1208285439141672292403356 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1279 col / rDen col % 65536))) + (1012808107859609932243465 * (r301 col / rDen col % 65536) + 1530799739260228421262500 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1289 col / rDen col % 65536))) + (1209933730413532415964740 * (r311 col / rDen col % 65536) + 1107359589672786137557552 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1299 col / rDen col % 65536))) + (1146889889800262940542764 * (r321 col / rDen col % 65536) + 1327838634401718921080686 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1309 col / rDen col % 65536))) + (1214031757522033570624933 * (r331 col / rDen col % 65536) + 1407509212578479560050410 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1319 col / rDen col % 65536))) + (1187556321993174669261643 * (r341 col / rDen col % 65536) + 1097411457431456075223679 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1329 col / rDen col % 65536))) + (1391053821239972019208222 * (r351 col / rDen col % 65536) + 1249537786705781198062024 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1339 col / rDen col % 65536))) + (1348369961494384049515680 * (r361 col / rDen col % 65536) + 1225052701417066343246864 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1349 col / rDen col % 65536))) + (1203608412906424722701656 * (r371 col / rDen col % 65536) + 1206132815745944109316900 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1359 col / rDen col % 65536))) + (1133331999241240639592302 * (r381 col / rDen col % 65536) + 910585330508481155648836 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1369 col / rDen col % 65536))) + (1251167220038924982895604 * (r391 col / rDen col % 65536) + 1425036937942824982654344 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1379 col / rDen col % 65536))) + (1236062783399001349941868 * (r401 col / rDen col % 65536) + 1219815208893056421863434 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1389 col / rDen col % 65536))) + (1255911996424243755991281 * (r411 col / rDen col % 65536) + 1267461006089672383604498 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1399 col / rDen col % 65536))) + (1200925864831015970428051 * (r421 col / rDen col % 65536) + 1211067679979586256887301 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1409 col / rDen col % 65536))) + (1176895365404691831808498 * (r431 col / rDen col % 65536) + 1194924548217333977702503 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1419 col / rDen col % 65536))) + (1066703224881100738453024 * (r441 col / rDen col % 65536) + 1265948439791196158384864 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1429 col / rDen col % 65536))) + (1305033855454990787507854 * (r451 col / rDen col % 65536) + 1120540115915127192567306 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1439 col / rDen col % 65536))) + (1180802094119226533374288 * (r461 col / rDen col % 65536) + 1204443272289113136559056 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1449 col / rDen col % 65536))) + (1245018276517586862931401 * (r471 col / rDen col % 65536) + 1244154581115014514191851 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1459 col / rDen col % 65536))) + (1203261178791338496726139 * (r481 col / rDen col % 65536) + 1203656892997490380362265 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178739631923290774423558433 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_139 (col : Nat) : specialized139 col = jrNat 139 col := by
  rfl

def alphaSpecial139 (b : Nat) : Nat :=
  sumNat (fun j => (specialized139 (20*b+j) - if 139 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_139 (b : Nat) : alphaPart 139 b = alphaSpecial139 b := by
  unfold alphaPart alphaSpecial139
  simp only [specialized_correct_139]

theorem alpha_part_139_0 : alphaPart 139 0 = 5896174541818775727530012 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_1 : alphaPart 139 1 = 6894836507180282471971150 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_2 : alphaPart 139 2 = 4673412449442055291557803 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_3 : alphaPart 139 3 = 7013149636685692635277966 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_4 : alphaPart 139 4 = 5141506322707760428406973 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_5 : alphaPart 139 5 = 7428708093887970459165795 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_6 : alphaPart 139 6 = 3771764319379423188550866 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_7 : alphaPart 139 7 = 5169619357908921091917263 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_8 : alphaPart 139 8 = 4883834437076735848346457 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_9 : alphaPart 139 9 = 6174504884978833548780065 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_10 : alphaPart 139 10 = 6103889609537414513530890 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_11 : alphaPart 139 11 = 6040409307725735389906102 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_12 : alphaPart 139 12 = 5161755698990612650389960 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_13 : alphaPart 139 13 = 5198621451899704580651212 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_14 : alphaPart 139 14 = 4723785996021563271816636 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_15 : alphaPart 139 15 = 5759440220929212408978506 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_16 : alphaPart 139 16 = 7000976142055618555160136 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_17 : alphaPart 139 17 = 4572710405901439679405005 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_18 : alphaPart 139 18 = 4986387462711008456905218 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_19 : alphaPart 139 19 = 6068834459377904156165894 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_20 : alphaPart 139 20 = 4075525239748666479164155 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_21 : alphaPart 139 21 = 5260346338698380420926126 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_22 : alphaPart 139 22 = 7655315395471002398503542 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_23 : alphaPart 139 23 = 6076782572130795919191009 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_24 : alphaPart 139 24 = 7661471224624293175423043 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_25 : alphaPart 139 25 = 5059807327192365070375431 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_26 : alphaPart 139 26 = 6813878120528594564298863 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_27 : alphaPart 139 27 = 5855622135706651591388103 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_28 : alphaPart 139 28 = 7789674465807334566943189 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_29 : alphaPart 139 29 = 5531778215553768751585336 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_30 : alphaPart 139 30 = 6582772227419078919536019 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_31 : alphaPart 139 31 = 6168115252568220054992386 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_32 : alphaPart 139 32 = 6041702281419747450826567 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_33 : alphaPart 139 33 = 7989317698983057831497077 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_34 : alphaPart 139 34 = 6026363555119026837409695 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_35 : alphaPart 139 35 = 6012207720154638373787822 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_36 : alphaPart 139 36 = 6041178090570902249532341 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_37 : alphaPart 139 37 = 5718920334257053010406812 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_38 : alphaPart 139 38 = 5465147225462962219622854 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_39 : alphaPart 139 39 = 5476547182922629059980670 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_40 : alphaPart 139 40 = 5443403270888460430420393 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_41 : alphaPart 139 41 = 6722324850639402833367209 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_42 : alphaPart 139 42 = 5669261169225390943324163 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_43 : alphaPart 139 43 = 5741946285388585302723505 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_44 : alphaPart 139 44 = 6363502906950069950972003 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_45 : alphaPart 139 45 = 7048760814942195053332477 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_46 : alphaPart 139 46 = 6292870158797474808685601 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_47 : alphaPart 139 47 = 5795109859153273631847608 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_48 : alphaPart 139 48 = 7583342633572786824546245 := by
  rw [alpha_special_eq_139]
  decide +kernel
theorem alpha_part_139_49 : alphaPart 139 49 = 5761381824327299449767657 := by
  rw [alpha_special_eq_139]
  decide +kernel

def alphaValues139 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5896174541818775727530012 else (if b < 2 then 6894836507180282471971150 else 4673412449442055291557803)) else (if b < 4 then 7013149636685692635277966 else (if b < 5 then 5141506322707760428406973 else 7428708093887970459165795))) else (if b < 9 then (if b < 7 then 3771764319379423188550866 else (if b < 8 then 5169619357908921091917263 else 4883834437076735848346457)) else (if b < 10 then 6174504884978833548780065 else (if b < 11 then 6103889609537414513530890 else 6040409307725735389906102)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5161755698990612650389960 else (if b < 14 then 5198621451899704580651212 else 4723785996021563271816636)) else (if b < 16 then 5759440220929212408978506 else (if b < 17 then 7000976142055618555160136 else 4572710405901439679405005))) else (if b < 21 then (if b < 19 then 4986387462711008456905218 else (if b < 20 then 6068834459377904156165894 else 4075525239748666479164155)) else (if b < 23 then (if b < 22 then 5260346338698380420926126 else 7655315395471002398503542) else (if b < 24 then 6076782572130795919191009 else 7661471224624293175423043))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5059807327192365070375431 else (if b < 27 then 6813878120528594564298863 else 5855622135706651591388103)) else (if b < 29 then 7789674465807334566943189 else (if b < 30 then 5531778215553768751585336 else 6582772227419078919536019))) else (if b < 34 then (if b < 32 then 6168115252568220054992386 else (if b < 33 then 6041702281419747450826567 else 7989317698983057831497077)) else (if b < 35 then 6026363555119026837409695 else (if b < 36 then 6012207720154638373787822 else 6041178090570902249532341)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5718920334257053010406812 else (if b < 39 then 5465147225462962219622854 else 5476547182922629059980670)) else (if b < 41 then 5443403270888460430420393 else (if b < 42 then 6722324850639402833367209 else 5669261169225390943324163))) else (if b < 46 then (if b < 44 then 5741946285388585302723505 else (if b < 45 then 6363502906950069950972003 else 7048760814942195053332477)) else (if b < 48 then (if b < 47 then 6292870158797474808685601 else 5795109859153273631847608) else (if b < 49 then 7583342633572786824546245 else 5761381824327299449767657))))))

theorem alpha_row_139 : alphaRow 139 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 139 380000000000000000000000000 alphaValues139
  · intro b
    fin_cases b
    · exact alpha_part_139_0
    · exact alpha_part_139_1
    · exact alpha_part_139_2
    · exact alpha_part_139_3
    · exact alpha_part_139_4
    · exact alpha_part_139_5
    · exact alpha_part_139_6
    · exact alpha_part_139_7
    · exact alpha_part_139_8
    · exact alpha_part_139_9
    · exact alpha_part_139_10
    · exact alpha_part_139_11
    · exact alpha_part_139_12
    · exact alpha_part_139_13
    · exact alpha_part_139_14
    · exact alpha_part_139_15
    · exact alpha_part_139_16
    · exact alpha_part_139_17
    · exact alpha_part_139_18
    · exact alpha_part_139_19
    · exact alpha_part_139_20
    · exact alpha_part_139_21
    · exact alpha_part_139_22
    · exact alpha_part_139_23
    · exact alpha_part_139_24
    · exact alpha_part_139_25
    · exact alpha_part_139_26
    · exact alpha_part_139_27
    · exact alpha_part_139_28
    · exact alpha_part_139_29
    · exact alpha_part_139_30
    · exact alpha_part_139_31
    · exact alpha_part_139_32
    · exact alpha_part_139_33
    · exact alpha_part_139_34
    · exact alpha_part_139_35
    · exact alpha_part_139_36
    · exact alpha_part_139_37
    · exact alpha_part_139_38
    · exact alpha_part_139_39
    · exact alpha_part_139_40
    · exact alpha_part_139_41
    · exact alpha_part_139_42
    · exact alpha_part_139_43
    · exact alpha_part_139_44
    · exact alpha_part_139_45
    · exact alpha_part_139_46
    · exact alpha_part_139_47
    · exact alpha_part_139_48
    · exact alpha_part_139_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
