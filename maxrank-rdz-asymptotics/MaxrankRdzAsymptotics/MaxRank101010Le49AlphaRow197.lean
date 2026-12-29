module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized197 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1334230849411595321830420 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r987 col / rDen col % 65536))) + (1187072162361575297300952 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r997 col / rDen col % 65536))) + (1187138667249106066172206 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1007 col / rDen col % 65536))) + (1213373519936641441812928 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1017 col / rDen col % 65536))) + (1232101682721467466500868 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1027 col / rDen col % 65536))) + (1220568698238340695145348 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1037 col / rDen col % 65536))) + (936140625805755903245901 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1047 col / rDen col % 65536))) + (1417784825175504113050111 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1057 col / rDen col % 65536))) + (1165177119091520434993621 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1067 col / rDen col % 65536))) + (1213692095684558368040599 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1077 col / rDen col % 65536))) + (1132825464382008891717724 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1087 col / rDen col % 65536))) + (1177345996766650466095505 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1097 col / rDen col % 65536))) + (1167060585776449764072460 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1107 col / rDen col % 65536))) + (1252553931345548490892584 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1117 col / rDen col % 65536))) + (1070550022015393648384359 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1127 col / rDen col % 65536))) + (1242507626102996388471327 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1137 col / rDen col % 65536))) + (1219171500516258859651328 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1147 col / rDen col % 65536))) + (1196116207783255017038242 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1157 col / rDen col % 65536))) + (1194723505842523110227752 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1167 col / rDen col % 65536))) + (1409926896108113344926856 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1177 col / rDen col % 65536))) + (1168233915966794707272412 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1187 col / rDen col % 65536))) + (1219527633660161218820180 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1197 col / rDen col % 65536))) + (1217669955011719579796304 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1207 col / rDen col % 65536))) + (1060133436753425099884255 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1217 col / rDen col % 65536))) + (1226420403139481945109158 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1227 col / rDen col % 65536))) + (1162542463785484029892791 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1237 col / rDen col % 65536))) + (1270420144452170897958400 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1247 col / rDen col % 65536))) + (1268964461454678028737742 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1257 col / rDen col % 65536))) + (1218190663556639505222649 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1267 col / rDen col % 65536))) + (1191074948998997496226050 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1277 col / rDen col % 65536))) + (1281430249711063175384202 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1287 col / rDen col % 65536))) + (1207377487937306362659394 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1297 col / rDen col % 65536))) + (1229506594354911824854276 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1307 col / rDen col % 65536))) + (1250049084343931663184306 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1317 col / rDen col % 65536))) + (1211344648439268220842761 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1327 col / rDen col % 65536))) + (1094871034967043561361776 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1337 col / rDen col % 65536))) + (1085763571243761432976320 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1347 col / rDen col % 65536))) + (1155174515092907427849493 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1357 col / rDen col % 65536))) + (1232578643545687644744976 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1367 col / rDen col % 65536))) + (1147388855218530832689997 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1377 col / rDen col % 65536))) + (1126284438724693258040880 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1387 col / rDen col % 65536))) + (1205299203635432137468351 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1397 col / rDen col % 65536))) + (1213544797648816893035380 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1407 col / rDen col % 65536))) + (1191151925194237065725194 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1417 col / rDen col % 65536))) + (1174925327433438123116317 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1427 col / rDen col % 65536))) + (1112858357854301140507611 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1437 col / rDen col % 65536))) + (1197628046575505169800994 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1447 col / rDen col % 65536))) + (1421225283313485118763174 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1457 col / rDen col % 65536))) + (1161012409847978174284656 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176958567538939917972886488 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_197 (col : Nat) : specialized197 col = jrNat 197 col := by
  rfl

def alphaSpecial197 (b : Nat) : Nat :=
  sumNat (fun j => (specialized197 (20*b+j) - if 197 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_197 (b : Nat) : alphaPart 197 b = alphaSpecial197 b := by
  unfold alphaPart alphaSpecial197
  simp only [specialized_correct_197]

theorem alpha_part_197_0 : alphaPart 197 0 = 3315745212209342034841581 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_1 : alphaPart 197 1 = 4575222805486789481124357 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_2 : alphaPart 197 2 = 6958744042953801751717637 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_3 : alphaPart 197 3 = 5349149519951672541944926 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_4 : alphaPart 197 4 = 5623002540278162083161301 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_5 : alphaPart 197 5 = 5344199515826332718598043 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_6 : alphaPart 197 6 = 6201802371920560695505948 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_7 : alphaPart 197 7 = 3965456842678973862536747 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_8 : alphaPart 197 8 = 4064165126416417174547270 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_9 : alphaPart 197 9 = 6392495445687992457433473 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_10 : alphaPart 197 10 = 6655938619778807868097242 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_11 : alphaPart 197 11 = 5038688987668715670991758 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_12 : alphaPart 197 12 = 4079766588403826385663820 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_13 : alphaPart 197 13 = 4528039305893096281051996 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_14 : alphaPart 197 14 = 3600907331794738087359408 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_15 : alphaPart 197 15 = 6463515644237517630829569 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_16 : alphaPart 197 16 = 5096801982438145979325327 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_17 : alphaPart 197 17 = 6141465157590371081438329 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_18 : alphaPart 197 18 = 5220467197055107025295486 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_19 : alphaPart 197 19 = 4901799874678563460397002 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_20 : alphaPart 197 20 = 4853275318900459696079987 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_21 : alphaPart 197 21 = 3908576572256481608060973 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_22 : alphaPart 197 22 = 5252576084023379321718311 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_23 : alphaPart 197 23 = 4878287648785920256965087 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_24 : alphaPart 197 24 = 5296332768344010819006035 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_25 : alphaPart 197 25 = 3775762124209696682712389 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_26 : alphaPart 197 26 = 4894739146363658887030393 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_27 : alphaPart 197 27 = 5079365067726133646273720 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_28 : alphaPart 197 28 = 5322704583823637171498230 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_29 : alphaPart 197 29 = 4172510183763978711692278 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_30 : alphaPart 197 30 = 5871180915213483824620334 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_31 : alphaPart 197 31 = 4950109800172006005605459 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_32 : alphaPart 197 32 = 6271277794729768149838937 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_33 : alphaPart 197 33 = 5190381142755716018200730 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_34 : alphaPart 197 34 = 4135329258943354832172230 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_35 : alphaPart 197 35 = 4318990481005815768112856 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_36 : alphaPart 197 36 = 5779838881961462243340015 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_37 : alphaPart 197 37 = 6154713739607344945682037 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_38 : alphaPart 197 38 = 4844659688287397067288450 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_39 : alphaPart 197 39 = 4646419168366322298578670 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_40 : alphaPart 197 40 = 5647385389634734027782322 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_41 : alphaPart 197 41 = 4180692547688430000100529 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_42 : alphaPart 197 42 = 5619464695188065195782844 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_43 : alphaPart 197 43 = 6467281649045136697012713 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_44 : alphaPart 197 44 = 6057517061725603530133872 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_45 : alphaPart 197 45 = 5414413223668870132196898 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_46 : alphaPart 197 46 = 4350477205010809909915078 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_47 : alphaPart 197 47 = 5821017957614654075132228 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_48 : alphaPart 197 48 = 4552594688210899843673232 := by
  rw [alpha_special_eq_197]
  decide +kernel
theorem alpha_part_197_49 : alphaPart 197 49 = 4321074203269286246282844 := by
  rw [alpha_special_eq_197]
  decide +kernel

def alphaValues197 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3315745212209342034841581 else (if b < 2 then 4575222805486789481124357 else 6958744042953801751717637)) else (if b < 4 then 5349149519951672541944926 else (if b < 5 then 5623002540278162083161301 else 5344199515826332718598043))) else (if b < 9 then (if b < 7 then 6201802371920560695505948 else (if b < 8 then 3965456842678973862536747 else 4064165126416417174547270)) else (if b < 10 then 6392495445687992457433473 else (if b < 11 then 6655938619778807868097242 else 5038688987668715670991758)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4079766588403826385663820 else (if b < 14 then 4528039305893096281051996 else 3600907331794738087359408)) else (if b < 16 then 6463515644237517630829569 else (if b < 17 then 5096801982438145979325327 else 6141465157590371081438329))) else (if b < 21 then (if b < 19 then 5220467197055107025295486 else (if b < 20 then 4901799874678563460397002 else 4853275318900459696079987)) else (if b < 23 then (if b < 22 then 3908576572256481608060973 else 5252576084023379321718311) else (if b < 24 then 4878287648785920256965087 else 5296332768344010819006035))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3775762124209696682712389 else (if b < 27 then 4894739146363658887030393 else 5079365067726133646273720)) else (if b < 29 then 5322704583823637171498230 else (if b < 30 then 4172510183763978711692278 else 5871180915213483824620334))) else (if b < 34 then (if b < 32 then 4950109800172006005605459 else (if b < 33 then 6271277794729768149838937 else 5190381142755716018200730)) else (if b < 35 then 4135329258943354832172230 else (if b < 36 then 4318990481005815768112856 else 5779838881961462243340015)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6154713739607344945682037 else (if b < 39 then 4844659688287397067288450 else 4646419168366322298578670)) else (if b < 41 then 5647385389634734027782322 else (if b < 42 then 4180692547688430000100529 else 5619464695188065195782844))) else (if b < 46 then (if b < 44 then 6467281649045136697012713 else (if b < 45 then 6057517061725603530133872 else 5414413223668870132196898)) else (if b < 48 then (if b < 47 then 4350477205010809909915078 else 5821017957614654075132228) else (if b < 49 then 4552594688210899843673232 else 4321074203269286246282844))))))

theorem alpha_row_197 : alphaRow 197 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 197 380000000000000000000000000 alphaValues197
  · intro b
    fin_cases b
    · exact alpha_part_197_0
    · exact alpha_part_197_1
    · exact alpha_part_197_2
    · exact alpha_part_197_3
    · exact alpha_part_197_4
    · exact alpha_part_197_5
    · exact alpha_part_197_6
    · exact alpha_part_197_7
    · exact alpha_part_197_8
    · exact alpha_part_197_9
    · exact alpha_part_197_10
    · exact alpha_part_197_11
    · exact alpha_part_197_12
    · exact alpha_part_197_13
    · exact alpha_part_197_14
    · exact alpha_part_197_15
    · exact alpha_part_197_16
    · exact alpha_part_197_17
    · exact alpha_part_197_18
    · exact alpha_part_197_19
    · exact alpha_part_197_20
    · exact alpha_part_197_21
    · exact alpha_part_197_22
    · exact alpha_part_197_23
    · exact alpha_part_197_24
    · exact alpha_part_197_25
    · exact alpha_part_197_26
    · exact alpha_part_197_27
    · exact alpha_part_197_28
    · exact alpha_part_197_29
    · exact alpha_part_197_30
    · exact alpha_part_197_31
    · exact alpha_part_197_32
    · exact alpha_part_197_33
    · exact alpha_part_197_34
    · exact alpha_part_197_35
    · exact alpha_part_197_36
    · exact alpha_part_197_37
    · exact alpha_part_197_38
    · exact alpha_part_197_39
    · exact alpha_part_197_40
    · exact alpha_part_197_41
    · exact alpha_part_197_42
    · exact alpha_part_197_43
    · exact alpha_part_197_44
    · exact alpha_part_197_45
    · exact alpha_part_197_46
    · exact alpha_part_197_47
    · exact alpha_part_197_48
    · exact alpha_part_197_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
