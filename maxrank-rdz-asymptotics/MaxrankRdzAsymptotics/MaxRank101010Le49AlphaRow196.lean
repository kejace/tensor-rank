module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized196 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219541943658508402439076 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r986 col / rDen col % 65536))) + (1226754785923336896379060 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r996 col / rDen col % 65536))) + (1246351508729127067933810 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1006 col / rDen col % 65536))) + (1219503957735713791194400 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1016 col / rDen col % 65536))) + (1193302331005156238340806 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1026 col / rDen col % 65536))) + (1194676077268963145810177 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1036 col / rDen col % 65536))) + (1193563844043174598143072 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1046 col / rDen col % 65536))) + (1013267351628127968384802 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1056 col / rDen col % 65536))) + (1160579400426215289593275 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1066 col / rDen col % 65536))) + (1071653131793222455021423 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1076 col / rDen col % 65536))) + (1405282428611563379667060 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1086 col / rDen col % 65536))) + (1234780090688098517042918 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1096 col / rDen col % 65536))) + (1190747621524996321272203 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1106 col / rDen col % 65536))) + (1227757798316198258432008 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1116 col / rDen col % 65536))) + (1096177541391576282783127 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1126 col / rDen col % 65536))) + (1327651831413917342510334 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1136 col / rDen col % 65536))) + (1221023813654168297712592 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1146 col / rDen col % 65536))) + (1159350914827111777614482 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1156 col / rDen col % 65536))) + (1204883687651222564666612 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1166 col / rDen col % 65536))) + (1299575968311364132394446 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1176 col / rDen col % 65536))) + (1329978257311920396577105 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1186 col / rDen col % 65536))) + (1208891017606639846206239 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1196 col / rDen col % 65536))) + (1133464993030684190366284 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1206 col / rDen col % 65536))) + (1109913093486765697832950 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1216 col / rDen col % 65536))) + (1208332522830475346816492 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1226 col / rDen col % 65536))) + (1261705654400931235125381 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1236 col / rDen col % 65536))) + (1234783479306309108425089 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1246 col / rDen col % 65536))) + (1173675814614079800678472 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1256 col / rDen col % 65536))) + (1340156732543844080787589 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1266 col / rDen col % 65536))) + (1213625184313949433253307 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1276 col / rDen col % 65536))) + (1254802381535322745775500 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1286 col / rDen col % 65536))) + (1201206320796315810071650 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1296 col / rDen col % 65536))) + (1271287282013237879517820 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1306 col / rDen col % 65536))) + (1126045548944451237943721 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1316 col / rDen col % 65536))) + (1285100841819525935678616 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1326 col / rDen col % 65536))) + (1226607180264549157982701 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1336 col / rDen col % 65536))) + (1290022497988757349831392 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1346 col / rDen col % 65536))) + (1178957765671951109898920 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1356 col / rDen col % 65536))) + (1223970908270137415995408 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1366 col / rDen col % 65536))) + (1188231889945506746414590 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1376 col / rDen col % 65536))) + (1100818050139602637080184 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1386 col / rDen col % 65536))) + (1196664463481285811391789 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1396 col / rDen col % 65536))) + (1208711482532274761087014 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1406 col / rDen col % 65536))) + (1269840708898446235717240 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1416 col / rDen col % 65536))) + (1224777953911353756268252 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1426 col / rDen col % 65536))) + (1116489754147500162127989 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1436 col / rDen col % 65536))) + (1254943444368918347179658 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1446 col / rDen col % 65536))) + (1108375412972193823506625 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1456 col / rDen col % 65536))) + (1185877276018416215137168 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176638846030119950389248304 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_196 (col : Nat) : specialized196 col = jrNat 196 col := by
  rfl

def alphaSpecial196 (b : Nat) : Nat :=
  sumNat (fun j => (specialized196 (20*b+j) - if 196 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_196 (b : Nat) : alphaPart 196 b = alphaSpecial196 b := by
  unfold alphaPart alphaSpecial196
  simp only [specialized_correct_196]

theorem alpha_part_196_0 : alphaPart 196 0 = 4039489038882227447254055 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_1 : alphaPart 196 1 = 3777232385412344873488676 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_2 : alphaPart 196 2 = 3838979466148273295078563 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_3 : alphaPart 196 3 = 6122339658301344091489559 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_4 : alphaPart 196 4 = 5506211924865234655579394 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_5 : alphaPart 196 5 = 4677382342920203220273583 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_6 : alphaPart 196 6 = 3856509102036618711458972 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_7 : alphaPart 196 7 = 5689553513165586545826572 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_8 : alphaPart 196 8 = 4537210955488619938195431 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_9 : alphaPart 196 9 = 5369496949549805357580134 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_10 : alphaPart 196 10 = 3977732476168110472534566 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_11 : alphaPart 196 11 = 4789611213949928997927088 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_12 : alphaPart 196 12 = 5797667506529076506970459 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_13 : alphaPart 196 13 = 5844058811935874226954913 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_14 : alphaPart 196 14 = 5024818385516327446804537 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_15 : alphaPart 196 15 = 4371900441095412005793606 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_16 : alphaPart 196 16 = 6406006791901240454866311 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_17 : alphaPart 196 17 = 5743577605918817428961599 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_18 : alphaPart 196 18 = 6049243306874502193903377 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_19 : alphaPart 196 19 = 3909798663335033382222237 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_20 : alphaPart 196 20 = 3825740478325632154789598 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_21 : alphaPart 196 21 = 3981398868512688792545445 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_22 : alphaPart 196 22 = 5060374963574315276855186 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_23 : alphaPart 196 23 = 5263409615970759013151112 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_24 : alphaPart 196 24 = 4239379445817140648089718 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_25 : alphaPart 196 25 = 4968619132319657478926462 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_26 : alphaPart 196 26 = 4600298371816992157566006 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_27 : alphaPart 196 27 = 4855790696358651402897146 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_28 : alphaPart 196 28 = 5038588318230010269931868 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_29 : alphaPart 196 29 = 5814694834226032000753545 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_30 : alphaPart 196 30 = 3553007187209717985298451 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_31 : alphaPart 196 31 = 3212764386379043555076492 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_32 : alphaPart 196 32 = 4178916053648411396561545 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_33 : alphaPart 196 33 = 5163244909569805858413977 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_34 : alphaPart 196 34 = 4183034859603181654224760 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_35 : alphaPart 196 35 = 3905114179325659695093634 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_36 : alphaPart 196 36 = 5347799626126398832717466 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_37 : alphaPart 196 37 = 4840638229778735893606763 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_38 : alphaPart 196 38 = 5283233576648050315981691 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_39 : alphaPart 196 39 = 6019352115370294183012393 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_40 : alphaPart 196 40 = 4905386653253854068618760 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_41 : alphaPart 196 41 = 4680274818890894984471585 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_42 : alphaPart 196 42 = 4731815649071005342291738 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_43 : alphaPart 196 43 = 3677283513714510694258052 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_44 : alphaPart 196 44 = 5011916859556300823355123 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_45 : alphaPart 196 45 = 5817681325231603509117251 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_46 : alphaPart 196 46 = 5397374017999951433338679 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_47 : alphaPart 196 47 = 4867383334227682765349378 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_48 : alphaPart 196 48 = 4849927289912328018872140 := by
  rw [alpha_special_eq_196]
  decide +kernel
theorem alpha_part_196_49 : alphaPart 196 49 = 6249514167156016578546301 := by
  rw [alpha_special_eq_196]
  decide +kernel

def alphaValues196 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4039489038882227447254055 else (if b < 2 then 3777232385412344873488676 else 3838979466148273295078563)) else (if b < 4 then 6122339658301344091489559 else (if b < 5 then 5506211924865234655579394 else 4677382342920203220273583))) else (if b < 9 then (if b < 7 then 3856509102036618711458972 else (if b < 8 then 5689553513165586545826572 else 4537210955488619938195431)) else (if b < 10 then 5369496949549805357580134 else (if b < 11 then 3977732476168110472534566 else 4789611213949928997927088)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5797667506529076506970459 else (if b < 14 then 5844058811935874226954913 else 5024818385516327446804537)) else (if b < 16 then 4371900441095412005793606 else (if b < 17 then 6406006791901240454866311 else 5743577605918817428961599))) else (if b < 21 then (if b < 19 then 6049243306874502193903377 else (if b < 20 then 3909798663335033382222237 else 3825740478325632154789598)) else (if b < 23 then (if b < 22 then 3981398868512688792545445 else 5060374963574315276855186) else (if b < 24 then 5263409615970759013151112 else 4239379445817140648089718))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4968619132319657478926462 else (if b < 27 then 4600298371816992157566006 else 4855790696358651402897146)) else (if b < 29 then 5038588318230010269931868 else (if b < 30 then 5814694834226032000753545 else 3553007187209717985298451))) else (if b < 34 then (if b < 32 then 3212764386379043555076492 else (if b < 33 then 4178916053648411396561545 else 5163244909569805858413977)) else (if b < 35 then 4183034859603181654224760 else (if b < 36 then 3905114179325659695093634 else 5347799626126398832717466)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4840638229778735893606763 else (if b < 39 then 5283233576648050315981691 else 6019352115370294183012393)) else (if b < 41 then 4905386653253854068618760 else (if b < 42 then 4680274818890894984471585 else 4731815649071005342291738))) else (if b < 46 then (if b < 44 then 3677283513714510694258052 else (if b < 45 then 5011916859556300823355123 else 5817681325231603509117251)) else (if b < 48 then (if b < 47 then 5397374017999951433338679 else 4867383334227682765349378) else (if b < 49 then 4849927289912328018872140 else 6249514167156016578546301))))))

theorem alpha_row_196 : alphaRow 196 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 196 380000000000000000000000000 alphaValues196
  · intro b
    fin_cases b
    · exact alpha_part_196_0
    · exact alpha_part_196_1
    · exact alpha_part_196_2
    · exact alpha_part_196_3
    · exact alpha_part_196_4
    · exact alpha_part_196_5
    · exact alpha_part_196_6
    · exact alpha_part_196_7
    · exact alpha_part_196_8
    · exact alpha_part_196_9
    · exact alpha_part_196_10
    · exact alpha_part_196_11
    · exact alpha_part_196_12
    · exact alpha_part_196_13
    · exact alpha_part_196_14
    · exact alpha_part_196_15
    · exact alpha_part_196_16
    · exact alpha_part_196_17
    · exact alpha_part_196_18
    · exact alpha_part_196_19
    · exact alpha_part_196_20
    · exact alpha_part_196_21
    · exact alpha_part_196_22
    · exact alpha_part_196_23
    · exact alpha_part_196_24
    · exact alpha_part_196_25
    · exact alpha_part_196_26
    · exact alpha_part_196_27
    · exact alpha_part_196_28
    · exact alpha_part_196_29
    · exact alpha_part_196_30
    · exact alpha_part_196_31
    · exact alpha_part_196_32
    · exact alpha_part_196_33
    · exact alpha_part_196_34
    · exact alpha_part_196_35
    · exact alpha_part_196_36
    · exact alpha_part_196_37
    · exact alpha_part_196_38
    · exact alpha_part_196_39
    · exact alpha_part_196_40
    · exact alpha_part_196_41
    · exact alpha_part_196_42
    · exact alpha_part_196_43
    · exact alpha_part_196_44
    · exact alpha_part_196_45
    · exact alpha_part_196_46
    · exact alpha_part_196_47
    · exact alpha_part_196_48
    · exact alpha_part_196_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
