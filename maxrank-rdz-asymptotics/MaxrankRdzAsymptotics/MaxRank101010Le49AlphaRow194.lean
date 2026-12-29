module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized194 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1051491981992069303268034 * (r1 col / rDen col % 65536) + 1366677650523184241042560 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r984 col / rDen col % 65536))) + (1345747026471934186283984 * (r11 col / rDen col % 65536) + 1178759080013549730494736 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r994 col / rDen col % 65536))) + (1225035611230574459815258 * (r21 col / rDen col % 65536) + 1201532625368486440280395 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1004 col / rDen col % 65536))) + (1235154218166579578866240 * (r31 col / rDen col % 65536) + 1155604008199851625803100 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1014 col / rDen col % 65536))) + (1192436091585017130541433 * (r41 col / rDen col % 65536) + 1139716781175521091365462 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1024 col / rDen col % 65536))) + (1198603143983414860438063 * (r51 col / rDen col % 65536) + 1233628934706658974927127 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1034 col / rDen col % 65536))) + (1462583747454841057515449 * (r61 col / rDen col % 65536) + 1116662849844916738218469 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1044 col / rDen col % 65536))) + (1438203636002633776683640 * (r71 col / rDen col % 65536) + 1294367613325657552916736 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1054 col / rDen col % 65536))) + (1396043122775023744813297 * (r81 col / rDen col % 65536) + 1417665281363870676222520 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1064 col / rDen col % 65536))) + (1160339175433373707734724 * (r91 col / rDen col % 65536) + 1157208994278280024035364 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1074 col / rDen col % 65536))) + (987877379021325735256816 * (r101 col / rDen col % 65536) + 1247223005802748548540256 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1084 col / rDen col % 65536))) + (1208177293201076657803418 * (r111 col / rDen col % 65536) + 1209464287961988258772056 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1094 col / rDen col % 65536))) + (1174266719811525664327084 * (r121 col / rDen col % 65536) + 1360269002137746347475244 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1104 col / rDen col % 65536))) + (1121559425446630338262440 * (r131 col / rDen col % 65536) + 1179835371040390069756836 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1114 col / rDen col % 65536))) + (1182365241535429073014351 * (r141 col / rDen col % 65536) + 1208436903680318558894776 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1124 col / rDen col % 65536))) + (1333104114768011884656234 * (r151 col / rDen col % 65536) + 1324117016623645540209352 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1134 col / rDen col % 65536))) + (1214333735054911363491136 * (r161 col / rDen col % 65536) + 1137446955365641121266696 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1144 col / rDen col % 65536))) + (1185904406874319860218052 * (r171 col / rDen col % 65536) + 1094156762649044364461300 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1154 col / rDen col % 65536))) + (1212860770146001370373996 * (r181 col / rDen col % 65536) + 1144819278184756439585156 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1164 col / rDen col % 65536))) + (1059606943440423307184146 * (r191 col / rDen col % 65536) + 1332948853760459558566054 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1174 col / rDen col % 65536))) + (1128799840634469452279893 * (r201 col / rDen col % 65536) + 1202123644394651397595834 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1184 col / rDen col % 65536))) + (1210462502623552890532411 * (r211 col / rDen col % 65536) + 1193471031009098531040271 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1194 col / rDen col % 65536))) + (1141487581987930017311888 * (r221 col / rDen col % 65536) + 1463724311219251813344716 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1204 col / rDen col % 65536))) + (1181543675322157725699595 * (r231 col / rDen col % 65536) + 1216007215354902689500255 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1214 col / rDen col % 65536))) + (1213307543833404386240724 * (r241 col / rDen col % 65536) + 1274131225921123717776668 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1224 col / rDen col % 65536))) + (995582463006562532153101 * (r251 col / rDen col % 65536) + 1300686801827278216348831 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1234 col / rDen col % 65536))) + (1384474299508424544057217 * (r261 col / rDen col % 65536) + 1262666748885117351506944 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1244 col / rDen col % 65536))) + (1341265318489855649492356 * (r271 col / rDen col % 65536) + 1238392487026301271831046 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1254 col / rDen col % 65536))) + (1037177715744793444341019 * (r281 col / rDen col % 65536) + 1190045507799006476589793 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1264 col / rDen col % 65536))) + (1224217827981576646175638 * (r291 col / rDen col % 65536) + 1210921672875319129483636 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1274 col / rDen col % 65536))) + (1072030123788045006922266 * (r301 col / rDen col % 65536) + 1378667957601400655238936 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1284 col / rDen col % 65536))) + (1193060437055414919745789 * (r311 col / rDen col % 65536) + 1247537007583605074213644 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1294 col / rDen col % 65536))) + (1276709277321793580578960 * (r321 col / rDen col % 65536) + 953331290016468029715356 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1304 col / rDen col % 65536))) + (1250056249120547966776471 * (r331 col / rDen col % 65536) + 1133494381770344128677022 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1314 col / rDen col % 65536))) + (1214056557826686500809141 * (r341 col / rDen col % 65536) + 1197383041338783716395705 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1324 col / rDen col % 65536))) + (991032043986921228923851 * (r351 col / rDen col % 65536) + 1169942876442531369022972 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1334 col / rDen col % 65536))) + (1277234182683357824164576 * (r361 col / rDen col % 65536) + 1188884139309244479468451 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1344 col / rDen col % 65536))) + (1233608885439274916610944 * (r371 col / rDen col % 65536) + 1158935504350224823955200 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1354 col / rDen col % 65536))) + (1180199069593453113130000 * (r381 col / rDen col % 65536) + 1040100575072708221319606 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1364 col / rDen col % 65536))) + (1246936422187183085085604 * (r391 col / rDen col % 65536) + 1313598465910553302569688 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1374 col / rDen col % 65536))) + (1459729071371954592063036 * (r401 col / rDen col % 65536) + 1314367278627879911350041 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1384 col / rDen col % 65536))) + (1209034670070632286155053 * (r411 col / rDen col % 65536) + 1208151148998568320725102 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1394 col / rDen col % 65536))) + (1209793247134509511072306 * (r421 col / rDen col % 65536) + 1204033392398381246700606 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1404 col / rDen col % 65536))) + (1266355971652956622032760 * (r431 col / rDen col % 65536) + 1164736926104531818937804 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1414 col / rDen col % 65536))) + (1237043343707282117736025 * (r441 col / rDen col % 65536) + 1166309722862367294598387 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1424 col / rDen col % 65536))) + (1059927816499666459482050 * (r451 col / rDen col % 65536) + 1088582519972548219576266 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1434 col / rDen col % 65536))) + (1214526760823012231175982 * (r461 col / rDen col % 65536) + 1213992423470870376339286 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1444 col / rDen col % 65536))) + (1442751396183340149293829 * (r471 col / rDen col % 65536) + 1137466298396217491597923 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1454 col / rDen col % 65536))) + (1170798911552357633328192 * (r481 col / rDen col % 65536) + 1152684095207301368213100 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177709489273473530944452123 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_194 (col : Nat) : specialized194 col = jrNat 194 col := by
  rfl

def alphaSpecial194 (b : Nat) : Nat :=
  sumNat (fun j => (specialized194 (20*b+j) - if 194 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_194 (b : Nat) : alphaPart 194 b = alphaSpecial194 b := by
  unfold alphaPart alphaSpecial194
  simp only [specialized_correct_194]

theorem alpha_part_194_0 : alphaPart 194 0 = 7201508974237806494833717 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_1 : alphaPart 194 1 = 8599072649633623089124472 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_2 : alphaPart 194 2 = 5686012982103675881015411 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_3 : alphaPart 194 3 = 6499940546003746948207063 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_4 : alphaPart 194 4 = 5867133394845524398315863 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_5 : alphaPart 194 5 = 5321781376644714037444403 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_6 : alphaPart 194 6 = 6524005127605457143710879 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_7 : alphaPart 194 7 = 6029424067143339921740139 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_8 : alphaPart 194 8 = 5354694781917369525496812 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_9 : alphaPart 194 9 = 5663607488014454363176881 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_10 : alphaPart 194 10 = 6487291704405206910583926 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_11 : alphaPart 194 11 = 5481207326887382079699640 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_12 : alphaPart 194 12 = 5286748709035467653973849 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_13 : alphaPart 194 13 = 4928229353395715999162971 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_14 : alphaPart 194 14 = 4534942415452740561610302 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_15 : alphaPart 194 15 = 5856863214192299640955451 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_16 : alphaPart 194 16 = 6316105325253151699388927 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_17 : alphaPart 194 17 = 4665398502169348524091163 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_18 : alphaPart 194 18 = 5559451963327747763691846 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_19 : alphaPart 194 19 = 6273623557353921778467874 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_20 : alphaPart 194 20 = 5219253321336437115246623 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_21 : alphaPart 194 21 = 5085775810200577043407620 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_22 : alphaPart 194 22 = 3723662277083112333234784 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_23 : alphaPart 194 23 = 5983254900192553238848252 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_24 : alphaPart 194 24 = 5125026435265339545365609 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_25 : alphaPart 194 25 = 4714897978342013503628998 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_26 : alphaPart 194 26 = 6253922698540493939930926 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_27 : alphaPart 194 27 = 5550247722130778153923998 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_28 : alphaPart 194 28 = 5475804004297567021328348 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_29 : alphaPart 194 29 = 6482477871252526614026233 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_30 : alphaPart 194 30 = 4902531835194930267331411 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_31 : alphaPart 194 31 = 7178445603568200015968639 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_32 : alphaPart 194 32 = 6694844680624822620435021 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_33 : alphaPart 194 33 = 8621174677296533502223815 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_34 : alphaPart 194 34 = 6024746215915880987064328 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_35 : alphaPart 194 35 = 6897963901698305070248886 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_36 : alphaPart 194 36 = 4327113392100002704736897 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_37 : alphaPart 194 37 = 5045011719883427177780435 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_38 : alphaPart 194 38 = 5332786368276749488774057 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_39 : alphaPart 194 39 = 4946193067370561566461965 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_40 : alphaPart 194 40 = 7886115276590450698131189 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_41 : alphaPart 194 41 = 7244544661756172803605795 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_42 : alphaPart 194 42 = 5272510489687775962164196 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_43 : alphaPart 194 43 = 6504480707358181309061403 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_44 : alphaPart 194 44 = 4005867399211842480112043 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_45 : alphaPart 194 45 = 4952004435426860601216705 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_46 : alphaPart 194 46 = 6313351165601050696862743 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_47 : alphaPart 194 47 = 4537208907908053965503819 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_48 : alphaPart 194 48 = 5411666305865547557197761 := by
  rw [alpha_special_eq_194]
  decide +kernel
theorem alpha_part_194_49 : alphaPart 194 49 = 6635503145478991634692648 := by
  rw [alpha_special_eq_194]
  decide +kernel

def alphaValues194 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7201508974237806494833717 else (if b < 2 then 8599072649633623089124472 else 5686012982103675881015411)) else (if b < 4 then 6499940546003746948207063 else (if b < 5 then 5867133394845524398315863 else 5321781376644714037444403))) else (if b < 9 then (if b < 7 then 6524005127605457143710879 else (if b < 8 then 6029424067143339921740139 else 5354694781917369525496812)) else (if b < 10 then 5663607488014454363176881 else (if b < 11 then 6487291704405206910583926 else 5481207326887382079699640)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5286748709035467653973849 else (if b < 14 then 4928229353395715999162971 else 4534942415452740561610302)) else (if b < 16 then 5856863214192299640955451 else (if b < 17 then 6316105325253151699388927 else 4665398502169348524091163))) else (if b < 21 then (if b < 19 then 5559451963327747763691846 else (if b < 20 then 6273623557353921778467874 else 5219253321336437115246623)) else (if b < 23 then (if b < 22 then 5085775810200577043407620 else 3723662277083112333234784) else (if b < 24 then 5983254900192553238848252 else 5125026435265339545365609))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4714897978342013503628998 else (if b < 27 then 6253922698540493939930926 else 5550247722130778153923998)) else (if b < 29 then 5475804004297567021328348 else (if b < 30 then 6482477871252526614026233 else 4902531835194930267331411))) else (if b < 34 then (if b < 32 then 7178445603568200015968639 else (if b < 33 then 6694844680624822620435021 else 8621174677296533502223815)) else (if b < 35 then 6024746215915880987064328 else (if b < 36 then 6897963901698305070248886 else 4327113392100002704736897)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5045011719883427177780435 else (if b < 39 then 5332786368276749488774057 else 4946193067370561566461965)) else (if b < 41 then 7886115276590450698131189 else (if b < 42 then 7244544661756172803605795 else 5272510489687775962164196))) else (if b < 46 then (if b < 44 then 6504480707358181309061403 else (if b < 45 then 4005867399211842480112043 else 4952004435426860601216705)) else (if b < 48 then (if b < 47 then 6313351165601050696862743 else 4537208907908053965503819) else (if b < 49 then 5411666305865547557197761 else 6635503145478991634692648))))))

theorem alpha_row_194 : alphaRow 194 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 194 380000000000000000000000000 alphaValues194
  · intro b
    fin_cases b
    · exact alpha_part_194_0
    · exact alpha_part_194_1
    · exact alpha_part_194_2
    · exact alpha_part_194_3
    · exact alpha_part_194_4
    · exact alpha_part_194_5
    · exact alpha_part_194_6
    · exact alpha_part_194_7
    · exact alpha_part_194_8
    · exact alpha_part_194_9
    · exact alpha_part_194_10
    · exact alpha_part_194_11
    · exact alpha_part_194_12
    · exact alpha_part_194_13
    · exact alpha_part_194_14
    · exact alpha_part_194_15
    · exact alpha_part_194_16
    · exact alpha_part_194_17
    · exact alpha_part_194_18
    · exact alpha_part_194_19
    · exact alpha_part_194_20
    · exact alpha_part_194_21
    · exact alpha_part_194_22
    · exact alpha_part_194_23
    · exact alpha_part_194_24
    · exact alpha_part_194_25
    · exact alpha_part_194_26
    · exact alpha_part_194_27
    · exact alpha_part_194_28
    · exact alpha_part_194_29
    · exact alpha_part_194_30
    · exact alpha_part_194_31
    · exact alpha_part_194_32
    · exact alpha_part_194_33
    · exact alpha_part_194_34
    · exact alpha_part_194_35
    · exact alpha_part_194_36
    · exact alpha_part_194_37
    · exact alpha_part_194_38
    · exact alpha_part_194_39
    · exact alpha_part_194_40
    · exact alpha_part_194_41
    · exact alpha_part_194_42
    · exact alpha_part_194_43
    · exact alpha_part_194_44
    · exact alpha_part_194_45
    · exact alpha_part_194_46
    · exact alpha_part_194_47
    · exact alpha_part_194_48
    · exact alpha_part_194_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
