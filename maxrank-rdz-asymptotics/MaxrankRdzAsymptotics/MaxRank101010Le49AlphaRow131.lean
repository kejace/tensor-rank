module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized131 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177244834297794006500625684 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_131 (col : Nat) : specialized131 col = jrNat 131 col := by
  rfl

def alphaSpecial131 (b : Nat) : Nat :=
  sumNat (fun j => (specialized131 (20*b+j) - if 131 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_131 (b : Nat) : alphaPart 131 b = alphaSpecial131 b := by
  unfold alphaPart alphaSpecial131
  simp only [specialized_correct_131]

theorem alpha_part_131_0 : alphaPart 131 0 = 5553183360593118384260698 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_1 : alphaPart 131 1 = 7752522456743916381181020 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_2 : alphaPart 131 2 = 4878449144357102671554127 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_3 : alphaPart 131 3 = 5355392568395919125895761 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_4 : alphaPart 131 4 = 5337985574535558192144617 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_5 : alphaPart 131 5 = 7353717801098224486530170 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_6 : alphaPart 131 6 = 7098027643010128177498322 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_7 : alphaPart 131 7 = 5180466555390359482444973 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_8 : alphaPart 131 8 = 5666471978957873569763186 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_9 : alphaPart 131 9 = 7152020050105445636294197 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_10 : alphaPart 131 10 = 7461090873931412655655111 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_11 : alphaPart 131 11 = 6473039782163606157311285 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_12 : alphaPart 131 12 = 6690461876626292105760457 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_13 : alphaPart 131 13 = 4842029648798249745423745 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_14 : alphaPart 131 14 = 7434285290762073523568199 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_15 : alphaPart 131 15 = 7806099543808287722690308 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_16 : alphaPart 131 16 = 5902483048151975536199161 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_17 : alphaPart 131 17 = 6035814294361015711205984 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_18 : alphaPart 131 18 = 8090678382201997163248780 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_19 : alphaPart 131 19 = 4673842208156207869659828 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_20 : alphaPart 131 20 = 6269862696177838010626236 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_21 : alphaPart 131 21 = 6926692935432147312931772 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_22 : alphaPart 131 22 = 8478048041939742524598572 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_23 : alphaPart 131 23 = 5685237681403359560063524 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_24 : alphaPart 131 24 = 6319677530281437366743225 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_25 : alphaPart 131 25 = 6799726449961683309366335 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_26 : alphaPart 131 26 = 6652137189929416432549177 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_27 : alphaPart 131 27 = 4580137674515365288249271 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_28 : alphaPart 131 28 = 8055520461833316161233076 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_29 : alphaPart 131 29 = 8447015015785847951462120 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_30 : alphaPart 131 30 = 6178861286933042885967481 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_31 : alphaPart 131 31 = 6242164971953921929342964 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_32 : alphaPart 131 32 = 7406801863209951570081435 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_33 : alphaPart 131 33 = 5240493776006857568721989 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_34 : alphaPart 131 34 = 6764513789741940988213665 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_35 : alphaPart 131 35 = 6738969027134560872304292 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_36 : alphaPart 131 36 = 5366216368142177990042267 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_37 : alphaPart 131 37 = 6528390019635480060156770 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_38 : alphaPart 131 38 = 6985903404622483720466983 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_39 : alphaPart 131 39 = 7039394707525873667267956 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_40 : alphaPart 131 40 = 4887008806457185853099420 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_41 : alphaPart 131 41 = 5338702272866020196977144 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_42 : alphaPart 131 42 = 5685813875851591226236203 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_43 : alphaPart 131 43 = 7277891552685811862355704 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_44 : alphaPart 131 44 = 5583333891569161523505829 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_45 : alphaPart 131 45 = 6924640791405152221298856 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_46 : alphaPart 131 46 = 7786672553908838336267351 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_47 : alphaPart 131 47 = 6367965314238358247004557 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_48 : alphaPart 131 48 = 4924955819639749179990376 := by
  rw [alpha_special_eq_131]
  decide +kernel
theorem alpha_part_131_49 : alphaPart 131 49 = 6216282178777557879507261 := by
  rw [alpha_special_eq_131]
  decide +kernel

def alphaValues131 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5553183360593118384260698 else (if b < 2 then 7752522456743916381181020 else 4878449144357102671554127)) else (if b < 4 then 5355392568395919125895761 else (if b < 5 then 5337985574535558192144617 else 7353717801098224486530170))) else (if b < 9 then (if b < 7 then 7098027643010128177498322 else (if b < 8 then 5180466555390359482444973 else 5666471978957873569763186)) else (if b < 10 then 7152020050105445636294197 else (if b < 11 then 7461090873931412655655111 else 6473039782163606157311285)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6690461876626292105760457 else (if b < 14 then 4842029648798249745423745 else 7434285290762073523568199)) else (if b < 16 then 7806099543808287722690308 else (if b < 17 then 5902483048151975536199161 else 6035814294361015711205984))) else (if b < 21 then (if b < 19 then 8090678382201997163248780 else (if b < 20 then 4673842208156207869659828 else 6269862696177838010626236)) else (if b < 23 then (if b < 22 then 6926692935432147312931772 else 8478048041939742524598572) else (if b < 24 then 5685237681403359560063524 else 6319677530281437366743225))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6799726449961683309366335 else (if b < 27 then 6652137189929416432549177 else 4580137674515365288249271)) else (if b < 29 then 8055520461833316161233076 else (if b < 30 then 8447015015785847951462120 else 6178861286933042885967481))) else (if b < 34 then (if b < 32 then 6242164971953921929342964 else (if b < 33 then 7406801863209951570081435 else 5240493776006857568721989)) else (if b < 35 then 6764513789741940988213665 else (if b < 36 then 6738969027134560872304292 else 5366216368142177990042267)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6528390019635480060156770 else (if b < 39 then 6985903404622483720466983 else 7039394707525873667267956)) else (if b < 41 then 4887008806457185853099420 else (if b < 42 then 5338702272866020196977144 else 5685813875851591226236203))) else (if b < 46 then (if b < 44 then 7277891552685811862355704 else (if b < 45 then 5583333891569161523505829 else 6924640791405152221298856)) else (if b < 48 then (if b < 47 then 7786672553908838336267351 else 6367965314238358247004557) else (if b < 49 then 4924955819639749179990376 else 6216282178777557879507261))))))

theorem alpha_row_131 : alphaRow 131 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 131 380000000000000000000000000 alphaValues131
  · intro b
    fin_cases b
    · exact alpha_part_131_0
    · exact alpha_part_131_1
    · exact alpha_part_131_2
    · exact alpha_part_131_3
    · exact alpha_part_131_4
    · exact alpha_part_131_5
    · exact alpha_part_131_6
    · exact alpha_part_131_7
    · exact alpha_part_131_8
    · exact alpha_part_131_9
    · exact alpha_part_131_10
    · exact alpha_part_131_11
    · exact alpha_part_131_12
    · exact alpha_part_131_13
    · exact alpha_part_131_14
    · exact alpha_part_131_15
    · exact alpha_part_131_16
    · exact alpha_part_131_17
    · exact alpha_part_131_18
    · exact alpha_part_131_19
    · exact alpha_part_131_20
    · exact alpha_part_131_21
    · exact alpha_part_131_22
    · exact alpha_part_131_23
    · exact alpha_part_131_24
    · exact alpha_part_131_25
    · exact alpha_part_131_26
    · exact alpha_part_131_27
    · exact alpha_part_131_28
    · exact alpha_part_131_29
    · exact alpha_part_131_30
    · exact alpha_part_131_31
    · exact alpha_part_131_32
    · exact alpha_part_131_33
    · exact alpha_part_131_34
    · exact alpha_part_131_35
    · exact alpha_part_131_36
    · exact alpha_part_131_37
    · exact alpha_part_131_38
    · exact alpha_part_131_39
    · exact alpha_part_131_40
    · exact alpha_part_131_41
    · exact alpha_part_131_42
    · exact alpha_part_131_43
    · exact alpha_part_131_44
    · exact alpha_part_131_45
    · exact alpha_part_131_46
    · exact alpha_part_131_47
    · exact alpha_part_131_48
    · exact alpha_part_131_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
