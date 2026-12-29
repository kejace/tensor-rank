module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized623 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204317052759232404908550 * (r6 col / rDen col % 65536) + 1254442807932346820007140 * (r492 col / rDen col % 65536) + 1181893122548268339229990 * (r983 col / rDen col % 65536))) + (1229024946494573238873556 * (r16 col / rDen col % 65536) + 1192006221232192164293848 * (r502 col / rDen col % 65536) + 969371449721322464787936 * (r993 col / rDen col % 65536))) + (1438268458707802269175216 * (r26 col / rDen col % 65536) + 1081965810253381669374988 * (r512 col / rDen col % 65536) + 1105718251622218858513156 * (r1003 col / rDen col % 65536))) + (1192531567960901997796841 * (r36 col / rDen col % 65536) + 1120721538101416111044234 * (r522 col / rDen col % 65536) + 1248012529156595423085306 * (r1013 col / rDen col % 65536))) + (1201563536299953976173676 * (r46 col / rDen col % 65536) + 1169204188883746944087676 * (r532 col / rDen col % 65536) + 1301804801462451426884176 * (r1023 col / rDen col % 65536))) + (997518297123758846634433 * (r56 col / rDen col % 65536) + 1378007024691441834975142 * (r542 col / rDen col % 65536) + 1062841790167637039254374 * (r1033 col / rDen col % 65536))) + (1283721021469023117421389 * (r66 col / rDen col % 65536) + 1246936611081708644690849 * (r552 col / rDen col % 65536) + 1247690081082851737408125 * (r1043 col / rDen col % 65536))) + (1277839049897332159122001 * (r76 col / rDen col % 65536) + 1230235623237797208313446 * (r562 col / rDen col % 65536) + 1212964746895033583606086 * (r1053 col / rDen col % 65536))) + (1211806857684571901589664 * (r86 col / rDen col % 65536) + 1224257872678683748149036 * (r572 col / rDen col % 65536) + 1238060450765379783641056 * (r1063 col / rDen col % 65536))) + (1196303318712667026271138 * (r96 col / rDen col % 65536) + 1224949195292645955493354 * (r582 col / rDen col % 65536) + 1200914079221858665263565 * (r1073 col / rDen col % 65536))) + (1120804430782091067753826 * (r106 col / rDen col % 65536) + 1176050538946871497922926 * (r592 col / rDen col % 65536) + 1256181059810676320391676 * (r1083 col / rDen col % 65536))) + (1181072305071963961465744 * (r116 col / rDen col % 65536) + 1397027336444771826819828 * (r602 col / rDen col % 65536) + 1154124574129925473779520 * (r1093 col / rDen col % 65536))) + (1351993321163978358425106 * (r126 col / rDen col % 65536) + 1307200776416845067523876 * (r612 col / rDen col % 65536) + 1346525596975330694866466 * (r1103 col / rDen col % 65536))) + (1248908005021026564870576 * (r136 col / rDen col % 65536) + 822886749807100077319658 * (r622 col / rDen col % 65536) + 1181785355182035193736376 * (r1113 col / rDen col % 65536))) + (1130303100750258922823560 * (r146 col / rDen col % 65536) + 1240665688933926646393057 * (r632 col / rDen col % 65536) + 1107933999953570308152392 * (r1123 col / rDen col % 65536))) + (1376265480827642438748334 * (r156 col / rDen col % 65536) + 1270831295267206854410706 * (r642 col / rDen col % 65536) + 1253479721859734845304791 * (r1133 col / rDen col % 65536))) + (1221344608264775963330200 * (r166 col / rDen col % 65536) + 1201106115303180413242288 * (r652 col / rDen col % 65536) + 1166721784487996320854994 * (r1143 col / rDen col % 65536))) + (1287645283615499843159654 * (r176 col / rDen col % 65536) + 1107433460253450465704760 * (r662 col / rDen col % 65536) + 1108369051189941930119028 * (r1153 col / rDen col % 65536))) + (1178518291466579099499187 * (r186 col / rDen col % 65536) + 1220954868977735446379851 * (r672 col / rDen col % 65536) + 1070835228802134870363601 * (r1163 col / rDen col % 65536))) + (1234053751915386979154572 * (r196 col / rDen col % 65536) + 1206898012096931423121568 * (r682 col / rDen col % 65536) + 1197116304177433916353408 * (r1173 col / rDen col % 65536))) + (1229516930953765917383747 * (r206 col / rDen col % 65536) + 1257781515649605990058005 * (r692 col / rDen col % 65536) + 1223622473443285699263855 * (r1183 col / rDen col % 65536))) + (1275895973793061265278756 * (r216 col / rDen col % 65536) + 1183235077488269886205544 * (r702 col / rDen col % 65536) + 1162891565137167645108136 * (r1193 col / rDen col % 65536))) + (1244200062846244253291742 * (r226 col / rDen col % 65536) + 1208276024305383154637688 * (r712 col / rDen col % 65536) + 1205791338135204082018628 * (r1203 col / rDen col % 65536))) + (1109193141171405161245132 * (r236 col / rDen col % 65536) + 1178991047914164624439414 * (r722 col / rDen col % 65536) + 1313423445404570396483378 * (r1213 col / rDen col % 65536))) + (1294839338996032245980205 * (r246 col / rDen col % 65536) + 1219862110794856617568330 * (r732 col / rDen col % 65536) + 1244174717248757921942242 * (r1223 col / rDen col % 65536))) + (1005497888542391316418995 * (r256 col / rDen col % 65536) + 1415628992025681805118266 * (r742 col / rDen col % 65536) + 1124734636452302748509086 * (r1233 col / rDen col % 65536))) + (1206613227663325630861916 * (r266 col / rDen col % 65536) + 1211256710764189335427111 * (r752 col / rDen col % 65536) + 1208724440129618715051460 * (r1243 col / rDen col % 65536))) + (1045264429390298647314163 * (r276 col / rDen col % 65536) + 1218298465471014665189326 * (r762 col / rDen col % 65536) + 1187234012519898875499226 * (r1253 col / rDen col % 65536))) + (1065907211361103807048084 * (r286 col / rDen col % 65536) + 1180728171450313988445310 * (r772 col / rDen col % 65536) + 1269328157349823126011334 * (r1263 col / rDen col % 65536))) + (1219789335993403224102591 * (r296 col / rDen col % 65536) + 1382142290544724983840225 * (r782 col / rDen col % 65536) + 1219100353905243388391591 * (r1273 col / rDen col % 65536))) + (1235064219957169876590368 * (r306 col / rDen col % 65536) + 1205007342263201173197696 * (r792 col / rDen col % 65536) + 1197026865671288743594716 * (r1283 col / rDen col % 65536))) + (1010282215305015215584508 * (r316 col / rDen col % 65536) + 1380950538469806846664204 * (r802 col / rDen col % 65536) + 1092994999026709093333477 * (r1293 col / rDen col % 65536))) + (1183301276093058387532519 * (r326 col / rDen col % 65536) + 1204796819584916117832868 * (r812 col / rDen col % 65536) + 1224997178270468210492220 * (r1303 col / rDen col % 65536))) + (1225522160635602418490232 * (r336 col / rDen col % 65536) + 1152379611715634036998946 * (r822 col / rDen col % 65536) + 1128473917504549162828656 * (r1313 col / rDen col % 65536))) + (1209092977575888885263188 * (r346 col / rDen col % 65536) + 1180871649546743917779484 * (r832 col / rDen col % 65536) + 1208332255817259261455107 * (r1323 col / rDen col % 65536))) + (1282504309702443537311866 * (r356 col / rDen col % 65536) + 1182315711064481564374336 * (r842 col / rDen col % 65536) + 1183835772203563972186240 * (r1333 col / rDen col % 65536))) + (1184015212936172025777312 * (r366 col / rDen col % 65536) + 1151223068262514592550994 * (r852 col / rDen col % 65536) + 1407376375255125051820624 * (r1343 col / rDen col % 65536))) + (1236509382765487479923344 * (r376 col / rDen col % 65536) + 1226805103354049383313596 * (r862 col / rDen col % 65536) + 1308057114768550572185536 * (r1353 col / rDen col % 65536))) + (1210996775775964179606712 * (r386 col / rDen col % 65536) + 1228773738891666788044024 * (r872 col / rDen col % 65536) + 1211416625524301321192689 * (r1363 col / rDen col % 65536))) + (1226632142849692061674706 * (r396 col / rDen col % 65536) + 1187071597939869745027306 * (r882 col / rDen col % 65536) + 1190544715162853891225332 * (r1373 col / rDen col % 65536))) + (1259617518343598979826614 * (r406 col / rDen col % 65536) + 1193700774733511583637858 * (r892 col / rDen col % 65536) + 1204204560933227135741995 * (r1383 col / rDen col % 65536))) + (1168764252025260505072120 * (r416 col / rDen col % 65536) + 1229739173153843263080844 * (r902 col / rDen col % 65536) + 1188462506856089602768858 * (r1393 col / rDen col % 65536))) + (1236043982108009002484992 * (r426 col / rDen col % 65536) + 1186440780016937063458768 * (r912 col / rDen col % 65536) + 1123189030032995174971648 * (r1403 col / rDen col % 65536))) + (1021681941958064070453401 * (r436 col / rDen col % 65536) + 1323528501305601913579116 * (r922 col / rDen col % 65536) + 1064987082181857681869676 * (r1413 col / rDen col % 65536))) + (1204322615524040574550048 * (r446 col / rDen col % 65536) + 1164658486904405165866472 * (r932 col / rDen col % 65536) + 1259510579869752103882048 * (r1423 col / rDen col % 65536))) + (1204897380560396069353984 * (r456 col / rDen col % 65536) + 1218859274657661143104346 * (r942 col / rDen col % 65536) + 1208030484808567852431616 * (r1433 col / rDen col % 65536))) + (1212948377248778607220973 * (r466 col / rDen col % 65536) + 1192459523282430895452996 * (r952 col / rDen col % 65536) + 1206518696998313520822516 * (r1443 col / rDen col % 65536))) + (1219783380571972735772786 * (r476 col / rDen col % 65536) + 896748022564362925883786 * (r962 col / rDen col % 65536) + 1199942615404887465240365 * (r1453 col / rDen col % 65536))) + (1122479178406203751176836 * (r486 col / rDen col % 65536) + 1274570095887603810377550 * (r972 col / rDen col % 65536) + 1194669450770047071033336 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176799801428882374453163316 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_623 (col : Nat) : specialized623 col = jrNat 623 col := by
  rfl

def alphaSpecial623 (b : Nat) : Nat :=
  sumNat (fun j => (specialized623 (20*b+j) - if 623 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_623 (b : Nat) : alphaPart 623 b = alphaSpecial623 b := by
  unfold alphaPart alphaSpecial623
  simp only [specialized_correct_623]

theorem alpha_part_623_0 : alphaPart 623 0 = 4449507636866759411335625 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_1 : alphaPart 623 1 = 6539401838626528923863070 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_2 : alphaPart 623 2 = 3439084126948617074694715 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_3 : alphaPart 623 3 = 4470998231555939878024812 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_4 : alphaPart 623 4 = 5882748706570520009020729 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_5 : alphaPart 623 5 = 5776550686757454059840246 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_6 : alphaPart 623 6 = 4064503557215446465388366 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_7 : alphaPart 623 7 = 3481709222300672771727749 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_8 : alphaPart 623 8 = 4823214827472674430830718 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_9 : alphaPart 623 9 = 4180369957463578585602621 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_10 : alphaPart 623 10 = 5386087119795050773764688 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_11 : alphaPart 623 11 = 4961211177176588726630538 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_12 : alphaPart 623 12 = 4720115547460643964638457 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_13 : alphaPart 623 13 = 4550871347430193254346570 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_14 : alphaPart 623 14 = 4651161124219599333558830 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_15 : alphaPart 623 15 = 4924197676418591392505541 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_16 : alphaPart 623 16 = 6410701014784008268113595 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_17 : alphaPart 623 17 = 6417123089476668524131917 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_18 : alphaPart 623 18 = 4244723957942414658849909 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_19 : alphaPart 623 19 = 4220336668938949945724022 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_20 : alphaPart 623 20 = 3598086641206223042778190 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_21 : alphaPart 623 21 = 4562000912203561951577813 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_22 : alphaPart 623 22 = 3996561525279831459613470 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_23 : alphaPart 623 23 = 4366341097458603877584094 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_24 : alphaPart 623 24 = 5483487706174520630023416 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_25 : alphaPart 623 25 = 4960001589145315502558616 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_26 : alphaPart 623 26 = 5778602856399326357878312 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_27 : alphaPart 623 27 = 5775402462678827385104000 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_28 : alphaPart 623 28 = 5247744934007166831231464 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_29 : alphaPart 623 29 = 5146003064104875540973980 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_30 : alphaPart 623 30 = 4154856886174827380611726 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_31 : alphaPart 623 31 = 4831882025732330704244569 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_32 : alphaPart 623 32 = 4207355067976646096202109 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_33 : alphaPart 623 33 = 5238150858918420800013710 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_34 : alphaPart 623 34 = 4179225454441119183463408 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_35 : alphaPart 623 35 = 5409711027132695512984720 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_36 : alphaPart 623 36 = 5784951663478823033988054 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_37 : alphaPart 623 37 = 4636131910704195809671183 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_38 : alphaPart 623 38 = 6184329662430188385509521 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_39 : alphaPart 623 39 = 5873406446410189729395469 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_40 : alphaPart 623 40 = 4763289663778694626183952 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_41 : alphaPart 623 41 = 4532762690343774942535524 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_42 : alphaPart 623 42 = 4330552587378821590363541 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_43 : alphaPart 623 43 = 5044519724881839038009449 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_44 : alphaPart 623 44 = 6978919185737945876908521 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_45 : alphaPart 623 45 = 5129445451157179307791062 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_46 : alphaPart 623 46 = 5531931356735459765659122 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_47 : alphaPart 623 47 = 5115617622248789035112589 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_48 : alphaPart 623 48 = 3940786218303652838630230 := by
  rw [alpha_special_eq_623]
  decide +kernel
theorem alpha_part_623_49 : alphaPart 623 49 = 5891271941573114434628479 := by
  rw [alpha_special_eq_623]
  decide +kernel

def alphaValues623 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4449507636866759411335625 else (if b < 2 then 6539401838626528923863070 else 3439084126948617074694715)) else (if b < 4 then 4470998231555939878024812 else (if b < 5 then 5882748706570520009020729 else 5776550686757454059840246))) else (if b < 9 then (if b < 7 then 4064503557215446465388366 else (if b < 8 then 3481709222300672771727749 else 4823214827472674430830718)) else (if b < 10 then 4180369957463578585602621 else (if b < 11 then 5386087119795050773764688 else 4961211177176588726630538)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4720115547460643964638457 else (if b < 14 then 4550871347430193254346570 else 4651161124219599333558830)) else (if b < 16 then 4924197676418591392505541 else (if b < 17 then 6410701014784008268113595 else 6417123089476668524131917))) else (if b < 21 then (if b < 19 then 4244723957942414658849909 else (if b < 20 then 4220336668938949945724022 else 3598086641206223042778190)) else (if b < 23 then (if b < 22 then 4562000912203561951577813 else 3996561525279831459613470) else (if b < 24 then 4366341097458603877584094 else 5483487706174520630023416))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4960001589145315502558616 else (if b < 27 then 5778602856399326357878312 else 5775402462678827385104000)) else (if b < 29 then 5247744934007166831231464 else (if b < 30 then 5146003064104875540973980 else 4154856886174827380611726))) else (if b < 34 then (if b < 32 then 4831882025732330704244569 else (if b < 33 then 4207355067976646096202109 else 5238150858918420800013710)) else (if b < 35 then 4179225454441119183463408 else (if b < 36 then 5409711027132695512984720 else 5784951663478823033988054)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4636131910704195809671183 else (if b < 39 then 6184329662430188385509521 else 5873406446410189729395469)) else (if b < 41 then 4763289663778694626183952 else (if b < 42 then 4532762690343774942535524 else 4330552587378821590363541))) else (if b < 46 then (if b < 44 then 5044519724881839038009449 else (if b < 45 then 6978919185737945876908521 else 5129445451157179307791062)) else (if b < 48 then (if b < 47 then 5531931356735459765659122 else 5115617622248789035112589) else (if b < 49 then 3940786218303652838630230 else 5891271941573114434628479))))))

theorem alpha_row_623 : alphaRow 623 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 623 380000000000000000000000000 alphaValues623
  · intro b
    fin_cases b
    · exact alpha_part_623_0
    · exact alpha_part_623_1
    · exact alpha_part_623_2
    · exact alpha_part_623_3
    · exact alpha_part_623_4
    · exact alpha_part_623_5
    · exact alpha_part_623_6
    · exact alpha_part_623_7
    · exact alpha_part_623_8
    · exact alpha_part_623_9
    · exact alpha_part_623_10
    · exact alpha_part_623_11
    · exact alpha_part_623_12
    · exact alpha_part_623_13
    · exact alpha_part_623_14
    · exact alpha_part_623_15
    · exact alpha_part_623_16
    · exact alpha_part_623_17
    · exact alpha_part_623_18
    · exact alpha_part_623_19
    · exact alpha_part_623_20
    · exact alpha_part_623_21
    · exact alpha_part_623_22
    · exact alpha_part_623_23
    · exact alpha_part_623_24
    · exact alpha_part_623_25
    · exact alpha_part_623_26
    · exact alpha_part_623_27
    · exact alpha_part_623_28
    · exact alpha_part_623_29
    · exact alpha_part_623_30
    · exact alpha_part_623_31
    · exact alpha_part_623_32
    · exact alpha_part_623_33
    · exact alpha_part_623_34
    · exact alpha_part_623_35
    · exact alpha_part_623_36
    · exact alpha_part_623_37
    · exact alpha_part_623_38
    · exact alpha_part_623_39
    · exact alpha_part_623_40
    · exact alpha_part_623_41
    · exact alpha_part_623_42
    · exact alpha_part_623_43
    · exact alpha_part_623_44
    · exact alpha_part_623_45
    · exact alpha_part_623_46
    · exact alpha_part_623_47
    · exact alpha_part_623_48
    · exact alpha_part_623_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
