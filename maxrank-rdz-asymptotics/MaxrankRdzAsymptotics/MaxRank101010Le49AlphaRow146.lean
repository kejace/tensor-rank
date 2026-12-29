module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized146 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176921163496869326636198870 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_146 (col : Nat) : specialized146 col = jrNat 146 col := by
  rfl

def alphaSpecial146 (b : Nat) : Nat :=
  sumNat (fun j => (specialized146 (20*b+j) - if 146 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_146 (b : Nat) : alphaPart 146 b = alphaSpecial146 b := by
  unfold alphaPart alphaSpecial146
  simp only [specialized_correct_146]

theorem alpha_part_146_0 : alphaPart 146 0 = 3655999438826181105557402 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_1 : alphaPart 146 1 = 3735751553039513078663536 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_2 : alphaPart 146 2 = 5768966580123405249583195 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_3 : alphaPart 146 3 = 5757553404522300499524510 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_4 : alphaPart 146 4 = 4904940794401847651419882 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_5 : alphaPart 146 5 = 4785487611788898083977202 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_6 : alphaPart 146 6 = 4577347202104499777646121 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_7 : alphaPart 146 7 = 3675178980757098278629797 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_8 : alphaPart 146 8 = 3695725929893264997921752 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_9 : alphaPart 146 9 = 4211633871615675111440091 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_10 : alphaPart 146 10 = 4223820509293328608415560 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_11 : alphaPart 146 11 = 4815370474616002421244667 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_12 : alphaPart 146 12 = 3930470787487780251660355 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_13 : alphaPart 146 13 = 6158864710733946648983065 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_14 : alphaPart 146 14 = 4722175206163271682982693 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_15 : alphaPart 146 15 = 4026824064823197771811473 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_16 : alphaPart 146 16 = 5284082996891542652490469 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_17 : alphaPart 146 17 = 5075870030747097448972768 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_18 : alphaPart 146 18 = 5949491684632615123626273 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_19 : alphaPart 146 19 = 4582714051762610245063916 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_20 : alphaPart 146 20 = 5137867841085279588589923 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_21 : alphaPart 146 21 = 5428623377287075191508862 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_22 : alphaPart 146 22 = 5905201203723667896603969 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_23 : alphaPart 146 23 = 5792076972696543802927688 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_24 : alphaPart 146 24 = 5160289963916945255893571 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_25 : alphaPart 146 25 = 5051419247245016794528490 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_26 : alphaPart 146 26 = 6861754549049737478104935 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_27 : alphaPart 146 27 = 4751071986802439706945581 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_28 : alphaPart 146 28 = 5596696927088252007957594 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_29 : alphaPart 146 29 = 5200808630877467252383891 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_30 : alphaPart 146 30 = 6020884355469344499696668 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_31 : alphaPart 146 31 = 6247809960514136540137161 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_32 : alphaPart 146 32 = 5578215271265006703660574 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_33 : alphaPart 146 33 = 5524770753695590861771392 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_34 : alphaPart 146 34 = 5187430001116248082405777 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_35 : alphaPart 146 35 = 3832026408722297739332268 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_36 : alphaPart 146 36 = 5550826498641056054748796 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_37 : alphaPart 146 37 = 5417647815174674710099169 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_38 : alphaPart 146 38 = 4559279376335361932379733 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_39 : alphaPart 146 39 = 5791913276828834579209885 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_40 : alphaPart 146 40 = 4852654158790344126346706 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_41 : alphaPart 146 41 = 4469487224113103194890665 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_42 : alphaPart 146 42 = 4532483616570693015991491 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_43 : alphaPart 146 43 = 3663573364972626030393820 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_44 : alphaPart 146 44 = 5066615869225767505542545 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_45 : alphaPart 146 45 = 4572522714745987561473593 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_46 : alphaPart 146 46 = 5993172940860533243966105 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_47 : alphaPart 146 47 = 4570933375663190365379633 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_48 : alphaPart 146 48 = 5403507845568800423633121 := by
  rw [alpha_special_eq_146]
  decide +kernel
theorem alpha_part_146_49 : alphaPart 146 49 = 5179616007461372422137840 := by
  rw [alpha_special_eq_146]
  decide +kernel

def alphaValues146 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3655999438826181105557402 else (if b < 2 then 3735751553039513078663536 else 5768966580123405249583195)) else (if b < 4 then 5757553404522300499524510 else (if b < 5 then 4904940794401847651419882 else 4785487611788898083977202))) else (if b < 9 then (if b < 7 then 4577347202104499777646121 else (if b < 8 then 3675178980757098278629797 else 3695725929893264997921752)) else (if b < 10 then 4211633871615675111440091 else (if b < 11 then 4223820509293328608415560 else 4815370474616002421244667)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3930470787487780251660355 else (if b < 14 then 6158864710733946648983065 else 4722175206163271682982693)) else (if b < 16 then 4026824064823197771811473 else (if b < 17 then 5284082996891542652490469 else 5075870030747097448972768))) else (if b < 21 then (if b < 19 then 5949491684632615123626273 else (if b < 20 then 4582714051762610245063916 else 5137867841085279588589923)) else (if b < 23 then (if b < 22 then 5428623377287075191508862 else 5905201203723667896603969) else (if b < 24 then 5792076972696543802927688 else 5160289963916945255893571))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5051419247245016794528490 else (if b < 27 then 6861754549049737478104935 else 4751071986802439706945581)) else (if b < 29 then 5596696927088252007957594 else (if b < 30 then 5200808630877467252383891 else 6020884355469344499696668))) else (if b < 34 then (if b < 32 then 6247809960514136540137161 else (if b < 33 then 5578215271265006703660574 else 5524770753695590861771392)) else (if b < 35 then 5187430001116248082405777 else (if b < 36 then 3832026408722297739332268 else 5550826498641056054748796)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5417647815174674710099169 else (if b < 39 then 4559279376335361932379733 else 5791913276828834579209885)) else (if b < 41 then 4852654158790344126346706 else (if b < 42 then 4469487224113103194890665 else 4532483616570693015991491))) else (if b < 46 then (if b < 44 then 3663573364972626030393820 else (if b < 45 then 5066615869225767505542545 else 4572522714745987561473593)) else (if b < 48 then (if b < 47 then 5993172940860533243966105 else 4570933375663190365379633) else (if b < 49 then 5403507845568800423633121 else 5179616007461372422137840))))))

theorem alpha_row_146 : alphaRow 146 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 146 380000000000000000000000000 alphaValues146
  · intro b
    fin_cases b
    · exact alpha_part_146_0
    · exact alpha_part_146_1
    · exact alpha_part_146_2
    · exact alpha_part_146_3
    · exact alpha_part_146_4
    · exact alpha_part_146_5
    · exact alpha_part_146_6
    · exact alpha_part_146_7
    · exact alpha_part_146_8
    · exact alpha_part_146_9
    · exact alpha_part_146_10
    · exact alpha_part_146_11
    · exact alpha_part_146_12
    · exact alpha_part_146_13
    · exact alpha_part_146_14
    · exact alpha_part_146_15
    · exact alpha_part_146_16
    · exact alpha_part_146_17
    · exact alpha_part_146_18
    · exact alpha_part_146_19
    · exact alpha_part_146_20
    · exact alpha_part_146_21
    · exact alpha_part_146_22
    · exact alpha_part_146_23
    · exact alpha_part_146_24
    · exact alpha_part_146_25
    · exact alpha_part_146_26
    · exact alpha_part_146_27
    · exact alpha_part_146_28
    · exact alpha_part_146_29
    · exact alpha_part_146_30
    · exact alpha_part_146_31
    · exact alpha_part_146_32
    · exact alpha_part_146_33
    · exact alpha_part_146_34
    · exact alpha_part_146_35
    · exact alpha_part_146_36
    · exact alpha_part_146_37
    · exact alpha_part_146_38
    · exact alpha_part_146_39
    · exact alpha_part_146_40
    · exact alpha_part_146_41
    · exact alpha_part_146_42
    · exact alpha_part_146_43
    · exact alpha_part_146_44
    · exact alpha_part_146_45
    · exact alpha_part_146_46
    · exact alpha_part_146_47
    · exact alpha_part_146_48
    · exact alpha_part_146_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
