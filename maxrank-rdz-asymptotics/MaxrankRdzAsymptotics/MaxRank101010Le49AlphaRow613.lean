module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized613 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r6 col / rDen col % 65536) + 1254442807932346820007140 * (r491 col / rDen col % 65536) + 1401739960444755261812332 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r16 col / rDen col % 65536) + 1192006221232192164293848 * (r501 col / rDen col % 65536) + 1259745956093636363580600 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r26 col / rDen col % 65536) + 1081965810253381669374988 * (r511 col / rDen col % 65536) + 1193505295445586782455477 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r36 col / rDen col % 65536) + 1120721538101416111044234 * (r521 col / rDen col % 65536) + 1310349993804645102968090 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r46 col / rDen col % 65536) + 1169204188883746944087676 * (r531 col / rDen col % 65536) + 862084247061102237185956 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r56 col / rDen col % 65536) + 1378007024691441834975142 * (r541 col / rDen col % 65536) + 1317877743048878164052062 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r66 col / rDen col % 65536) + 1246936611081708644690849 * (r551 col / rDen col % 65536) + 1218302741466274344219920 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r76 col / rDen col % 65536) + 1230235623237797208313446 * (r561 col / rDen col % 65536) + 1225785536477138254123528 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r86 col / rDen col % 65536) + 1224257872678683748149036 * (r571 col / rDen col % 65536) + 1065351344190071620774566 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r96 col / rDen col % 65536) + 1224949195292645955493354 * (r581 col / rDen col % 65536) + 1283396070944698843594279 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r106 col / rDen col % 65536) + 1176050538946871497922926 * (r591 col / rDen col % 65536) + 1214819318471724651433276 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r116 col / rDen col % 65536) + 1397027336444771826819828 * (r601 col / rDen col % 65536) + 1313503733145363036839720 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r126 col / rDen col % 65536) + 1307200776416845067523876 * (r611 col / rDen col % 65536) + 1268285865235707216321046 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r136 col / rDen col % 65536) + 822886749807100077319658 * (r621 col / rDen col % 65536) + 1175289033484097017103666 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r146 col / rDen col % 65536) + 1240665688933926646393057 * (r631 col / rDen col % 65536) + 1314672883949962070866249 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r156 col / rDen col % 65536) + 1270831295267206854410706 * (r641 col / rDen col % 65536) + 1222593614564105162253931 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r166 col / rDen col % 65536) + 1201106115303180413242288 * (r651 col / rDen col % 65536) + 1170908030241600402136810 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r176 col / rDen col % 65536) + 1107433460253450465704760 * (r661 col / rDen col % 65536) + 1189272201192634677156404 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r186 col / rDen col % 65536) + 1220954868977735446379851 * (r671 col / rDen col % 65536) + 1202377291213318611626551 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r196 col / rDen col % 65536) + 1206898012096931423121568 * (r681 col / rDen col % 65536) + 1205390614850455906753728 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r206 col / rDen col % 65536) + 1257781515649605990058005 * (r691 col / rDen col % 65536) + 1219023543594875873332853 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r216 col / rDen col % 65536) + 1183235077488269886205544 * (r701 col / rDen col % 65536) + 1276107179497033115772572 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r226 col / rDen col % 65536) + 1208276024305383154637688 * (r711 col / rDen col % 65536) + 1207099986889382337480616 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r236 col / rDen col % 65536) + 1178991047914164624439414 * (r721 col / rDen col % 65536) + 1156998512164241792892196 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r246 col / rDen col % 65536) + 1219862110794856617568330 * (r731 col / rDen col % 65536) + 1235738105546587171925890 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r256 col / rDen col % 65536) + 1415628992025681805118266 * (r741 col / rDen col % 65536) + 1066264147363617615028006 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r266 col / rDen col % 65536) + 1211256710764189335427111 * (r751 col / rDen col % 65536) + 1200383745608484450216355 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r276 col / rDen col % 65536) + 1218298465471014665189326 * (r761 col / rDen col % 65536) + 1201558254946187782284226 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r286 col / rDen col % 65536) + 1180728171450313988445310 * (r771 col / rDen col % 65536) + 1223577019719874629244573 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r296 col / rDen col % 65536) + 1382142290544724983840225 * (r781 col / rDen col % 65536) + 1175032211190859718474136 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r306 col / rDen col % 65536) + 1205007342263201173197696 * (r791 col / rDen col % 65536) + 1204564418858167574313276 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r316 col / rDen col % 65536) + 1380950538469806846664204 * (r801 col / rDen col % 65536) + 1347253347594845974438822 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r326 col / rDen col % 65536) + 1204796819584916117832868 * (r811 col / rDen col % 65536) + 1228520240597084936158580 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r336 col / rDen col % 65536) + 1152379611715634036998946 * (r821 col / rDen col % 65536) + 1253114684076932044496426 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r346 col / rDen col % 65536) + 1180871649546743917779484 * (r831 col / rDen col % 65536) + 1264276072051503399783292 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r356 col / rDen col % 65536) + 1182315711064481564374336 * (r841 col / rDen col % 65536) + 1185724484420442867361024 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r366 col / rDen col % 65536) + 1151223068262514592550994 * (r851 col / rDen col % 65536) + 980292144776286131604550 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r376 col / rDen col % 65536) + 1226805103354049383313596 * (r861 col / rDen col % 65536) + 1200413759749858314188896 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r386 col / rDen col % 65536) + 1228773738891666788044024 * (r871 col / rDen col % 65536) + 1169089644309001783280995 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r396 col / rDen col % 65536) + 1187071597939869745027306 * (r881 col / rDen col % 65536) + 1180526380612837590304618 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r406 col / rDen col % 65536) + 1193700774733511583637858 * (r891 col / rDen col % 65536) + 1206259067438288661501841 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r416 col / rDen col % 65536) + 1229739173153843263080844 * (r901 col / rDen col % 65536) + 1184099340170679708336142 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r426 col / rDen col % 65536) + 1186440780016937063458768 * (r911 col / rDen col % 65536) + 1336578875134670294028604 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r436 col / rDen col % 65536) + 1323528501305601913579116 * (r921 col / rDen col % 65536) + 1139550404823946385653676 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r446 col / rDen col % 65536) + 1164658486904405165866472 * (r931 col / rDen col % 65536) + 901232375697129152520652 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r456 col / rDen col % 65536) + 1218859274657661143104346 * (r941 col / rDen col % 65536) + 1231915493822220599334086 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r466 col / rDen col % 65536) + 1192459523282430895452996 * (r951 col / rDen col % 65536) + 1151928953335114116317996 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r476 col / rDen col % 65536) + 896748022564362925883786 * (r961 col / rDen col % 65536) + 1253677058350972333008413 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r486 col / rDen col % 65536) + 1274570095887603810377550 * (r971 col / rDen col % 65536) + 1213838572749516657362174 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178305803959778876385974660 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_613 (col : Nat) : specialized613 col = jrNat 613 col := by
  rfl

def alphaSpecial613 (b : Nat) : Nat :=
  sumNat (fun j => (specialized613 (20*b+j) - if 613 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_613 (b : Nat) : alphaPart 613 b = alphaSpecial613 b := by
  unfold alphaPart alphaSpecial613
  simp only [specialized_correct_613]

theorem alpha_part_613_0 : alphaPart 613 0 = 5122852475871893959424980 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_1 : alphaPart 613 1 = 4910664400837247397551334 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_2 : alphaPart 613 2 = 4947812890331104831948252 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_3 : alphaPart 613 3 = 3843404112986291733392877 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_4 : alphaPart 613 4 = 6096798038039453654384550 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_5 : alphaPart 613 5 = 6165305896829886103475680 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_6 : alphaPart 613 6 = 5821456045227584536240065 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_7 : alphaPart 613 7 = 5990555162661568254368064 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_8 : alphaPart 613 8 = 6074063330617877807058825 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_9 : alphaPart 613 9 = 6005621102387564318839073 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_10 : alphaPart 613 10 = 6100596833863566017155312 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_11 : alphaPart 613 11 = 5255127669505130214440530 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_12 : alphaPart 613 12 = 6320495562274971763373392 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_13 : alphaPart 613 13 = 4173916301530732104598906 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_14 : alphaPart 613 14 = 5375122355575362646036285 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_15 : alphaPart 613 15 = 6000926848782870430550452 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_16 : alphaPart 613 16 = 4160557358108312642906758 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_17 : alphaPart 613 17 = 6107172825305495165619354 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_18 : alphaPart 613 18 = 6052760036728260829180309 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_19 : alphaPart 613 19 = 6444865093184217819704997 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_20 : alphaPart 613 20 = 5426168450113268406872464 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_21 : alphaPart 613 21 = 4510749267289670499340548 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_22 : alphaPart 613 22 = 4324078435580233189526529 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_23 : alphaPart 613 23 = 7247493254603212677310104 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_24 : alphaPart 613 24 = 4323706782353644941578809 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_25 : alphaPart 613 25 = 6516067730030935682907812 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_26 : alphaPart 613 26 = 6130248008861246636154459 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_27 : alphaPart 613 27 = 5247189967533955878784385 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_28 : alphaPart 613 28 = 6347959780736179424259775 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_29 : alphaPart 613 29 = 6752313755427295869413109 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_30 : alphaPart 613 30 = 7019095500134800771851942 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_31 : alphaPart 613 31 = 4306367300661281523822381 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_32 : alphaPart 613 32 = 5012056011511102082605964 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_33 : alphaPart 613 33 = 6603059530578344861833659 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_34 : alphaPart 613 34 = 3566714186200350444753981 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_35 : alphaPart 613 35 = 5990973502113738061720529 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_36 : alphaPart 613 36 = 4570776053628223511623515 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_37 : alphaPart 613 37 = 4669818917656985950201730 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_38 : alphaPart 613 38 = 6360136578180594168433304 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_39 : alphaPart 613 39 = 6142233006789964967337499 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_40 : alphaPart 613 40 = 5483895104561759950504853 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_41 : alphaPart 613 41 = 4436058385490089983029691 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_42 : alphaPart 613 42 = 4350007773697120286237858 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_43 : alphaPart 613 43 = 5552469206356093346451965 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_44 : alphaPart 613 44 = 4922777921919724843723068 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_45 : alphaPart 613 45 = 6037129271991803803058556 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_46 : alphaPart 613 46 = 4427262958654554374241856 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_47 : alphaPart 613 47 = 6171473593707683459573070 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_48 : alphaPart 613 48 = 5561835709962623266474292 := by
  rw [alpha_special_eq_613]
  decide +kernel
theorem alpha_part_613_49 : alphaPart 613 49 = 3995864317342950395174419 := by
  rw [alpha_special_eq_613]
  decide +kernel

def alphaValues613 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5122852475871893959424980 else (if b < 2 then 4910664400837247397551334 else 4947812890331104831948252)) else (if b < 4 then 3843404112986291733392877 else (if b < 5 then 6096798038039453654384550 else 6165305896829886103475680))) else (if b < 9 then (if b < 7 then 5821456045227584536240065 else (if b < 8 then 5990555162661568254368064 else 6074063330617877807058825)) else (if b < 10 then 6005621102387564318839073 else (if b < 11 then 6100596833863566017155312 else 5255127669505130214440530)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6320495562274971763373392 else (if b < 14 then 4173916301530732104598906 else 5375122355575362646036285)) else (if b < 16 then 6000926848782870430550452 else (if b < 17 then 4160557358108312642906758 else 6107172825305495165619354))) else (if b < 21 then (if b < 19 then 6052760036728260829180309 else (if b < 20 then 6444865093184217819704997 else 5426168450113268406872464)) else (if b < 23 then (if b < 22 then 4510749267289670499340548 else 4324078435580233189526529) else (if b < 24 then 7247493254603212677310104 else 4323706782353644941578809))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6516067730030935682907812 else (if b < 27 then 6130248008861246636154459 else 5247189967533955878784385)) else (if b < 29 then 6347959780736179424259775 else (if b < 30 then 6752313755427295869413109 else 7019095500134800771851942))) else (if b < 34 then (if b < 32 then 4306367300661281523822381 else (if b < 33 then 5012056011511102082605964 else 6603059530578344861833659)) else (if b < 35 then 3566714186200350444753981 else (if b < 36 then 5990973502113738061720529 else 4570776053628223511623515)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4669818917656985950201730 else (if b < 39 then 6360136578180594168433304 else 6142233006789964967337499)) else (if b < 41 then 5483895104561759950504853 else (if b < 42 then 4436058385490089983029691 else 4350007773697120286237858))) else (if b < 46 then (if b < 44 then 5552469206356093346451965 else (if b < 45 then 4922777921919724843723068 else 6037129271991803803058556)) else (if b < 48 then (if b < 47 then 4427262958654554374241856 else 6171473593707683459573070) else (if b < 49 then 5561835709962623266474292 else 3995864317342950395174419))))))

theorem alpha_row_613 : alphaRow 613 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 613 380000000000000000000000000 alphaValues613
  · intro b
    fin_cases b
    · exact alpha_part_613_0
    · exact alpha_part_613_1
    · exact alpha_part_613_2
    · exact alpha_part_613_3
    · exact alpha_part_613_4
    · exact alpha_part_613_5
    · exact alpha_part_613_6
    · exact alpha_part_613_7
    · exact alpha_part_613_8
    · exact alpha_part_613_9
    · exact alpha_part_613_10
    · exact alpha_part_613_11
    · exact alpha_part_613_12
    · exact alpha_part_613_13
    · exact alpha_part_613_14
    · exact alpha_part_613_15
    · exact alpha_part_613_16
    · exact alpha_part_613_17
    · exact alpha_part_613_18
    · exact alpha_part_613_19
    · exact alpha_part_613_20
    · exact alpha_part_613_21
    · exact alpha_part_613_22
    · exact alpha_part_613_23
    · exact alpha_part_613_24
    · exact alpha_part_613_25
    · exact alpha_part_613_26
    · exact alpha_part_613_27
    · exact alpha_part_613_28
    · exact alpha_part_613_29
    · exact alpha_part_613_30
    · exact alpha_part_613_31
    · exact alpha_part_613_32
    · exact alpha_part_613_33
    · exact alpha_part_613_34
    · exact alpha_part_613_35
    · exact alpha_part_613_36
    · exact alpha_part_613_37
    · exact alpha_part_613_38
    · exact alpha_part_613_39
    · exact alpha_part_613_40
    · exact alpha_part_613_41
    · exact alpha_part_613_42
    · exact alpha_part_613_43
    · exact alpha_part_613_44
    · exact alpha_part_613_45
    · exact alpha_part_613_46
    · exact alpha_part_613_47
    · exact alpha_part_613_48
    · exact alpha_part_613_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
