module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized134 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198161845778221915752690 * (r1 col / rDen col % 65536) + 1366677650523184241042560 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r984 col / rDen col % 65536))) + (932642536989099790731372 * (r11 col / rDen col % 65536) + 1178759080013549730494736 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r994 col / rDen col % 65536))) + (1265375352954503778751699 * (r21 col / rDen col % 65536) + 1201532625368486440280395 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1004 col / rDen col % 65536))) + (1181906860183379065523920 * (r31 col / rDen col % 65536) + 1155604008199851625803100 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1014 col / rDen col % 65536))) + (1289420453276864621558140 * (r41 col / rDen col % 65536) + 1139716781175521091365462 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1024 col / rDen col % 65536))) + (1210078678255379123612890 * (r51 col / rDen col % 65536) + 1233628934706658974927127 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1034 col / rDen col % 65536))) + (1419187312603080109144505 * (r61 col / rDen col % 65536) + 1116662849844916738218469 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1044 col / rDen col % 65536))) + (1104365092968658814139624 * (r71 col / rDen col % 65536) + 1294367613325657552916736 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1054 col / rDen col % 65536))) + (1240835229763940697315706 * (r81 col / rDen col % 65536) + 1417665281363870676222520 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1064 col / rDen col % 65536))) + (1295199305581505290567316 * (r91 col / rDen col % 65536) + 1157208994278280024035364 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1074 col / rDen col % 65536))) + (1249075661778358421743336 * (r101 col / rDen col % 65536) + 1247223005802748548540256 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1084 col / rDen col % 65536))) + (1205238463741718825013224 * (r111 col / rDen col % 65536) + 1209464287961988258772056 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1094 col / rDen col % 65536))) + (1269739450971071261042968 * (r121 col / rDen col % 65536) + 1360269002137746347475244 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1104 col / rDen col % 65536))) + (1250277262752803013697408 * (r131 col / rDen col % 65536) + 1179835371040390069756836 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1114 col / rDen col % 65536))) + (1239593216023164760481326 * (r141 col / rDen col % 65536) + 1208436903680318558894776 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1124 col / rDen col % 65536))) + (1258231080764936533743772 * (r151 col / rDen col % 65536) + 1324117016623645540209352 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1134 col / rDen col % 65536))) + (1248753218497382685843256 * (r161 col / rDen col % 65536) + 1137446955365641121266696 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1144 col / rDen col % 65536))) + (1234940906243925299712922 * (r171 col / rDen col % 65536) + 1094156762649044364461300 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1154 col / rDen col % 65536))) + (1260400545237015966515611 * (r181 col / rDen col % 65536) + 1144819278184756439585156 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1164 col / rDen col % 65536))) + (1127676350981709308718709 * (r191 col / rDen col % 65536) + 1332948853760459558566054 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1174 col / rDen col % 65536))) + (1216721530263300701068579 * (r201 col / rDen col % 65536) + 1202123644394651397595834 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1184 col / rDen col % 65536))) + (1214486897733574187452696 * (r211 col / rDen col % 65536) + 1193471031009098531040271 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1194 col / rDen col % 65536))) + (1000506824719766110663844 * (r221 col / rDen col % 65536) + 1463724311219251813344716 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1204 col / rDen col % 65536))) + (1258510437957815929480617 * (r231 col / rDen col % 65536) + 1216007215354902689500255 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1214 col / rDen col % 65536))) + (1254367685790242360042864 * (r241 col / rDen col % 65536) + 1274131225921123717776668 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1224 col / rDen col % 65536))) + (1311173505568319096796046 * (r251 col / rDen col % 65536) + 1300686801827278216348831 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1234 col / rDen col % 65536))) + (1090085028097545971075182 * (r261 col / rDen col % 65536) + 1262666748885117351506944 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1244 col / rDen col % 65536))) + (1581304495626106716163336 * (r271 col / rDen col % 65536) + 1238392487026301271831046 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1254 col / rDen col % 65536))) + (1253474583569636074863352 * (r281 col / rDen col % 65536) + 1190045507799006476589793 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1264 col / rDen col % 65536))) + (1196537139555917252796322 * (r291 col / rDen col % 65536) + 1210921672875319129483636 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1274 col / rDen col % 65536))) + (1105501970527931372289286 * (r301 col / rDen col % 65536) + 1378667957601400655238936 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1284 col / rDen col % 65536))) + (1208542654527821311168753 * (r311 col / rDen col % 65536) + 1247537007583605074213644 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1294 col / rDen col % 65536))) + (1342267582043491920243160 * (r321 col / rDen col % 65536) + 953331290016468029715356 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1304 col / rDen col % 65536))) + (1206986341030086785761759 * (r331 col / rDen col % 65536) + 1133494381770344128677022 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1314 col / rDen col % 65536))) + (1206713876972608877185357 * (r341 col / rDen col % 65536) + 1197383041338783716395705 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1324 col / rDen col % 65536))) + (1034103321569334976793593 * (r351 col / rDen col % 65536) + 1169942876442531369022972 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1334 col / rDen col % 65536))) + (1035631630059001297348126 * (r361 col / rDen col % 65536) + 1188884139309244479468451 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1344 col / rDen col % 65536))) + (1113752719171576257542656 * (r371 col / rDen col % 65536) + 1158935504350224823955200 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1354 col / rDen col % 65536))) + (1166148705289209336007549 * (r381 col / rDen col % 65536) + 1040100575072708221319606 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1364 col / rDen col % 65536))) + (1229385290649072214716028 * (r391 col / rDen col % 65536) + 1313598465910553302569688 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1374 col / rDen col % 65536))) + (1471691800465596994972686 * (r401 col / rDen col % 65536) + 1314367278627879911350041 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1384 col / rDen col % 65536))) + (1208303991741048090845391 * (r411 col / rDen col % 65536) + 1208151148998568320725102 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1394 col / rDen col % 65536))) + (1227199278124090084985426 * (r421 col / rDen col % 65536) + 1204033392398381246700606 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1404 col / rDen col % 65536))) + (1107835690725591307610984 * (r431 col / rDen col % 65536) + 1164736926104531818937804 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1414 col / rDen col % 65536))) + (1315216478282265943623157 * (r441 col / rDen col % 65536) + 1166309722862367294598387 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1424 col / rDen col % 65536))) + (1339783613025099728033230 * (r451 col / rDen col % 65536) + 1088582519972548219576266 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1434 col / rDen col % 65536))) + (1240713944914672077450790 * (r461 col / rDen col % 65536) + 1213992423470870376339286 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1444 col / rDen col % 65536))) + (1135714341832382902144625 * (r471 col / rDen col % 65536) + 1137466298396217491597923 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1454 col / rDen col % 65536))) + (1148460151519403829662084 * (r481 col / rDen col % 65536) + 1152684095207301368213100 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177799607180859676242503970 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_134 (col : Nat) : specialized134 col = jrNat 134 col := by
  rfl

def alphaSpecial134 (b : Nat) : Nat :=
  sumNat (fun j => (specialized134 (20*b+j) - if 134 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_134 (b : Nat) : alphaPart 134 b = alphaSpecial134 b := by
  unfold alphaPart alphaSpecial134
  simp only [specialized_correct_134]

theorem alpha_part_134_0 : alphaPart 134 0 = 5358974857826896449697909 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_1 : alphaPart 134 1 = 6356366438469929445193289 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_2 : alphaPart 134 2 = 5966759814073881562466742 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_3 : alphaPart 134 3 = 4391186168903154170521525 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_4 : alphaPart 134 4 = 5571150701742760095226452 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_5 : alphaPart 134 5 = 5533310006589736218458683 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_6 : alphaPart 134 6 = 6056944295629595817328655 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_7 : alphaPart 134 7 = 5101280293878925519072748 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_8 : alphaPart 134 8 = 5254312198092811762348200 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_9 : alphaPart 134 9 = 5668234011028852299351225 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_10 : alphaPart 134 10 = 5837891718158309589046650 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_11 : alphaPart 134 11 = 5281034143942731434414031 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_12 : alphaPart 134 12 = 6369979813269209427108397 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_13 : alphaPart 134 13 = 5529527378322877559342029 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_14 : alphaPart 134 14 = 5118866621780836724706636 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_15 : alphaPart 134 15 = 5218019197317080115987774 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_16 : alphaPart 134 16 = 5872411677004462814045041 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_17 : alphaPart 134 17 = 4491698944845750324607719 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_18 : alphaPart 134 18 = 4621798459332011431334450 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_19 : alphaPart 134 19 = 5824478772470940792781253 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_20 : alphaPart 134 20 = 4318934864092981616222669 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_21 : alphaPart 134 21 = 4945967307307584846255149 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_22 : alphaPart 134 22 = 4656203471043895755377335 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_23 : alphaPart 134 23 = 5709076947469864877823810 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_24 : alphaPart 134 24 = 5636199228063825943557164 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_25 : alphaPart 134 25 = 4740268141860812121167691 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_26 : alphaPart 134 26 = 4007253800757101850089005 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_27 : alphaPart 134 27 = 4463497158512311153755919 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_28 : alphaPart 134 28 = 5535739798386283573103601 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_29 : alphaPart 134 29 = 5534577720181930189016068 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_30 : alphaPart 134 30 = 3798619068127141965903204 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_31 : alphaPart 134 31 = 6236004417878200122656881 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_32 : alphaPart 134 32 = 5878546209727391736628163 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_33 : alphaPart 134 33 = 6850541662390924327684837 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_34 : alphaPart 134 34 = 4376592184238109977279239 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_35 : alphaPart 134 35 = 4840603475351429116571557 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_36 : alphaPart 134 36 = 5295979054588438993714461 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_37 : alphaPart 134 37 = 5758176045210896395410999 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_38 : alphaPart 134 38 = 3714177744602775111911023 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_39 : alphaPart 134 39 = 5309010292160022959229806 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_40 : alphaPart 134 40 = 4309473300360288251600716 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_41 : alphaPart 134 41 = 2666569665569798345189829 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_42 : alphaPart 134 42 = 3924964963618011811618436 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_43 : alphaPart 134 43 = 5265560241175225676564917 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_44 : alphaPart 134 44 = 6061783445294625201911851 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_45 : alphaPart 134 45 = 5416332134250116936462356 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_46 : alphaPart 134 46 = 4450112693061668121607301 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_47 : alphaPart 134 47 = 4302337267103369514948983 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_48 : alphaPart 134 48 = 5497713056678320128927456 := by
  rw [alpha_special_eq_134]
  decide +kernel
theorem alpha_part_134_49 : alphaPart 134 49 = 6379105988897130227888869 := by
  rw [alpha_special_eq_134]
  decide +kernel

def alphaValues134 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5358974857826896449697909 else (if b < 2 then 6356366438469929445193289 else 5966759814073881562466742)) else (if b < 4 then 4391186168903154170521525 else (if b < 5 then 5571150701742760095226452 else 5533310006589736218458683))) else (if b < 9 then (if b < 7 then 6056944295629595817328655 else (if b < 8 then 5101280293878925519072748 else 5254312198092811762348200)) else (if b < 10 then 5668234011028852299351225 else (if b < 11 then 5837891718158309589046650 else 5281034143942731434414031)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6369979813269209427108397 else (if b < 14 then 5529527378322877559342029 else 5118866621780836724706636)) else (if b < 16 then 5218019197317080115987774 else (if b < 17 then 5872411677004462814045041 else 4491698944845750324607719))) else (if b < 21 then (if b < 19 then 4621798459332011431334450 else (if b < 20 then 5824478772470940792781253 else 4318934864092981616222669)) else (if b < 23 then (if b < 22 then 4945967307307584846255149 else 4656203471043895755377335) else (if b < 24 then 5709076947469864877823810 else 5636199228063825943557164))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4740268141860812121167691 else (if b < 27 then 4007253800757101850089005 else 4463497158512311153755919)) else (if b < 29 then 5535739798386283573103601 else (if b < 30 then 5534577720181930189016068 else 3798619068127141965903204))) else (if b < 34 then (if b < 32 then 6236004417878200122656881 else (if b < 33 then 5878546209727391736628163 else 6850541662390924327684837)) else (if b < 35 then 4376592184238109977279239 else (if b < 36 then 4840603475351429116571557 else 5295979054588438993714461)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5758176045210896395410999 else (if b < 39 then 3714177744602775111911023 else 5309010292160022959229806)) else (if b < 41 then 4309473300360288251600716 else (if b < 42 then 2666569665569798345189829 else 3924964963618011811618436))) else (if b < 46 then (if b < 44 then 5265560241175225676564917 else (if b < 45 then 6061783445294625201911851 else 5416332134250116936462356)) else (if b < 48 then (if b < 47 then 4450112693061668121607301 else 4302337267103369514948983) else (if b < 49 then 5497713056678320128927456 else 6379105988897130227888869))))))

theorem alpha_row_134 : alphaRow 134 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 134 380000000000000000000000000 alphaValues134
  · intro b
    fin_cases b
    · exact alpha_part_134_0
    · exact alpha_part_134_1
    · exact alpha_part_134_2
    · exact alpha_part_134_3
    · exact alpha_part_134_4
    · exact alpha_part_134_5
    · exact alpha_part_134_6
    · exact alpha_part_134_7
    · exact alpha_part_134_8
    · exact alpha_part_134_9
    · exact alpha_part_134_10
    · exact alpha_part_134_11
    · exact alpha_part_134_12
    · exact alpha_part_134_13
    · exact alpha_part_134_14
    · exact alpha_part_134_15
    · exact alpha_part_134_16
    · exact alpha_part_134_17
    · exact alpha_part_134_18
    · exact alpha_part_134_19
    · exact alpha_part_134_20
    · exact alpha_part_134_21
    · exact alpha_part_134_22
    · exact alpha_part_134_23
    · exact alpha_part_134_24
    · exact alpha_part_134_25
    · exact alpha_part_134_26
    · exact alpha_part_134_27
    · exact alpha_part_134_28
    · exact alpha_part_134_29
    · exact alpha_part_134_30
    · exact alpha_part_134_31
    · exact alpha_part_134_32
    · exact alpha_part_134_33
    · exact alpha_part_134_34
    · exact alpha_part_134_35
    · exact alpha_part_134_36
    · exact alpha_part_134_37
    · exact alpha_part_134_38
    · exact alpha_part_134_39
    · exact alpha_part_134_40
    · exact alpha_part_134_41
    · exact alpha_part_134_42
    · exact alpha_part_134_43
    · exact alpha_part_134_44
    · exact alpha_part_134_45
    · exact alpha_part_134_46
    · exact alpha_part_134_47
    · exact alpha_part_134_48
    · exact alpha_part_134_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
