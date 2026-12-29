module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized148 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177166700801802219693041650 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_148 (col : Nat) : specialized148 col = jrNat 148 col := by
  rfl

def alphaSpecial148 (b : Nat) : Nat :=
  sumNat (fun j => (specialized148 (20*b+j) - if 148 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_148 (b : Nat) : alphaPart 148 b = alphaSpecial148 b := by
  unfold alphaPart alphaSpecial148
  simp only [specialized_correct_148]

theorem alpha_part_148_0 : alphaPart 148 0 = 5994492717134466032891646 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_1 : alphaPart 148 1 = 7141696351359964043714919 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_2 : alphaPart 148 2 = 5230826214552316605414498 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_3 : alphaPart 148 3 = 5664001949584588615252176 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_4 : alphaPart 148 4 = 5331533038645201237968698 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_5 : alphaPart 148 5 = 4416358702265501898854354 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_6 : alphaPart 148 6 = 5923614596539970903024912 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_7 : alphaPart 148 7 = 6152141442419452563415461 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_8 : alphaPart 148 8 = 6518427550407703217664822 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_9 : alphaPart 148 9 = 4323567362992969206158725 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_10 : alphaPart 148 10 = 5365104744584906388770741 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_11 : alphaPart 148 11 = 4851461129115982317776833 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_12 : alphaPart 148 12 = 3531264624177296030777126 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_13 : alphaPart 148 13 = 5640833491219395877573772 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_14 : alphaPart 148 14 = 6289943193934514290899077 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_15 : alphaPart 148 15 = 5568936940707454391673714 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_16 : alphaPart 148 16 = 5067343576076784021435675 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_17 : alphaPart 148 17 = 5069823406221449865363050 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_18 : alphaPart 148 18 = 6411980502142573570822029 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_19 : alphaPart 148 19 = 5941783386378708420001100 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_20 : alphaPart 148 20 = 4648790488001038951974271 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_21 : alphaPart 148 21 = 5660572594632498639959780 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_22 : alphaPart 148 22 = 4441307901241653654635220 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_23 : alphaPart 148 23 = 4108946533725294648822814 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_24 : alphaPart 148 24 = 4701161871146094455190944 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_25 : alphaPart 148 25 = 3562284075103817213017444 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_26 : alphaPart 148 26 = 5271746152363733226155800 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_27 : alphaPart 148 27 = 6168736639684330056424272 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_28 : alphaPart 148 28 = 5784375905441142687020461 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_29 : alphaPart 148 29 = 4742627014285790158575518 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_30 : alphaPart 148 30 = 4882366824889904696825436 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_31 : alphaPart 148 31 = 5193812169166574602679859 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_32 : alphaPart 148 32 = 5856067697863945275507408 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_33 : alphaPart 148 33 = 5922769713317319446448598 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_34 : alphaPart 148 34 = 4134299036281616729225128 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_35 : alphaPart 148 35 = 5360149782516268397185433 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_36 : alphaPart 148 36 = 6436454327923636397325192 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_37 : alphaPart 148 37 = 3552709596060266106904654 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_38 : alphaPart 148 38 = 4288052504731873053628980 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_39 : alphaPart 148 39 = 7167983200835337842401126 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_40 : alphaPart 148 40 = 5341193914662185469872769 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_41 : alphaPart 148 41 = 5479715740760214377473796 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_42 : alphaPart 148 42 = 5557458697004672605464014 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_43 : alphaPart 148 43 = 6664843747355731212640009 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_44 : alphaPart 148 44 = 6468819969136918185843144 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_45 : alphaPart 148 45 = 4719108262719664861282219 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_46 : alphaPart 148 46 = 5475935120203630227009261 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_47 : alphaPart 148 47 = 5581541270662185160212679 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_48 : alphaPart 148 48 = 5312947329812659498145791 := by
  rw [alpha_special_eq_148]
  decide +kernel
theorem alpha_part_148_49 : alphaPart 148 49 = 6223914191944194303226898 := by
  rw [alpha_special_eq_148]
  decide +kernel

def alphaValues148 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5994492717134466032891646 else (if b < 2 then 7141696351359964043714919 else 5230826214552316605414498)) else (if b < 4 then 5664001949584588615252176 else (if b < 5 then 5331533038645201237968698 else 4416358702265501898854354))) else (if b < 9 then (if b < 7 then 5923614596539970903024912 else (if b < 8 then 6152141442419452563415461 else 6518427550407703217664822)) else (if b < 10 then 4323567362992969206158725 else (if b < 11 then 5365104744584906388770741 else 4851461129115982317776833)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3531264624177296030777126 else (if b < 14 then 5640833491219395877573772 else 6289943193934514290899077)) else (if b < 16 then 5568936940707454391673714 else (if b < 17 then 5067343576076784021435675 else 5069823406221449865363050))) else (if b < 21 then (if b < 19 then 6411980502142573570822029 else (if b < 20 then 5941783386378708420001100 else 4648790488001038951974271)) else (if b < 23 then (if b < 22 then 5660572594632498639959780 else 4441307901241653654635220) else (if b < 24 then 4108946533725294648822814 else 4701161871146094455190944))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3562284075103817213017444 else (if b < 27 then 5271746152363733226155800 else 6168736639684330056424272)) else (if b < 29 then 5784375905441142687020461 else (if b < 30 then 4742627014285790158575518 else 4882366824889904696825436))) else (if b < 34 then (if b < 32 then 5193812169166574602679859 else (if b < 33 then 5856067697863945275507408 else 5922769713317319446448598)) else (if b < 35 then 4134299036281616729225128 else (if b < 36 then 5360149782516268397185433 else 6436454327923636397325192)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3552709596060266106904654 else (if b < 39 then 4288052504731873053628980 else 7167983200835337842401126)) else (if b < 41 then 5341193914662185469872769 else (if b < 42 then 5479715740760214377473796 else 5557458697004672605464014))) else (if b < 46 then (if b < 44 then 6664843747355731212640009 else (if b < 45 then 6468819969136918185843144 else 4719108262719664861282219)) else (if b < 48 then (if b < 47 then 5475935120203630227009261 else 5581541270662185160212679) else (if b < 49 then 5312947329812659498145791 else 6223914191944194303226898))))))

theorem alpha_row_148 : alphaRow 148 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 148 380000000000000000000000000 alphaValues148
  · intro b
    fin_cases b
    · exact alpha_part_148_0
    · exact alpha_part_148_1
    · exact alpha_part_148_2
    · exact alpha_part_148_3
    · exact alpha_part_148_4
    · exact alpha_part_148_5
    · exact alpha_part_148_6
    · exact alpha_part_148_7
    · exact alpha_part_148_8
    · exact alpha_part_148_9
    · exact alpha_part_148_10
    · exact alpha_part_148_11
    · exact alpha_part_148_12
    · exact alpha_part_148_13
    · exact alpha_part_148_14
    · exact alpha_part_148_15
    · exact alpha_part_148_16
    · exact alpha_part_148_17
    · exact alpha_part_148_18
    · exact alpha_part_148_19
    · exact alpha_part_148_20
    · exact alpha_part_148_21
    · exact alpha_part_148_22
    · exact alpha_part_148_23
    · exact alpha_part_148_24
    · exact alpha_part_148_25
    · exact alpha_part_148_26
    · exact alpha_part_148_27
    · exact alpha_part_148_28
    · exact alpha_part_148_29
    · exact alpha_part_148_30
    · exact alpha_part_148_31
    · exact alpha_part_148_32
    · exact alpha_part_148_33
    · exact alpha_part_148_34
    · exact alpha_part_148_35
    · exact alpha_part_148_36
    · exact alpha_part_148_37
    · exact alpha_part_148_38
    · exact alpha_part_148_39
    · exact alpha_part_148_40
    · exact alpha_part_148_41
    · exact alpha_part_148_42
    · exact alpha_part_148_43
    · exact alpha_part_148_44
    · exact alpha_part_148_45
    · exact alpha_part_148_46
    · exact alpha_part_148_47
    · exact alpha_part_148_48
    · exact alpha_part_148_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
