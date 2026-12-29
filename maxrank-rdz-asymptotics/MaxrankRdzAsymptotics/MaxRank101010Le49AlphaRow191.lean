module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized191 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (825019031024625159584308 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r981 col / rDen col % 65536))) + (1168761101721596412348016 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r991 col / rDen col % 65536))) + (1247785878534684487318618 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1001 col / rDen col % 65536))) + (1109696271073231276037488 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1011 col / rDen col % 65536))) + (1152264656602261047379813 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1021 col / rDen col % 65536))) + (1213981750832438733617110 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1031 col / rDen col % 65536))) + (817744698559699014372821 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1041 col / rDen col % 65536))) + (1122177716029483744125727 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1051 col / rDen col % 65536))) + (1496834920745200979501365 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1061 col / rDen col % 65536))) + (1198869564074789882160163 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1071 col / rDen col % 65536))) + (1113657046473770819464932 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1081 col / rDen col % 65536))) + (1204217058526101704623977 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1091 col / rDen col % 65536))) + (1293423082905804196886411 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1101 col / rDen col % 65536))) + (1256679575560240600592492 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1111 col / rDen col % 65536))) + (1212040748806236507529060 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1121 col / rDen col % 65536))) + (1234148040237221208234339 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1131 col / rDen col % 65536))) + (1197289671046859491807376 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1141 col / rDen col % 65536))) + (1270336996959641853930150 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1151 col / rDen col % 65536))) + (1205341018347910856961488 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1161 col / rDen col % 65536))) + (1404236736974650822022176 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1171 col / rDen col % 65536))) + (1175109378097896759434890 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1181 col / rDen col % 65536))) + (1212388952090150955899744 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1191 col / rDen col % 65536))) + (1149405762811250148746952 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1201 col / rDen col % 65536))) + (1237944458291197561981132 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1211 col / rDen col % 65536))) + (1196492238105525133083166 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1221 col / rDen col % 65536))) + (1365823964472137033259101 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1231 col / rDen col % 65536))) + (1226766086167092963905424 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1241 col / rDen col % 65536))) + (1204016490322650284089954 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1251 col / rDen col % 65536))) + (1211455160936415893819977 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1261 col / rDen col % 65536))) + (1213725281315220099658796 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1271 col / rDen col % 65536))) + (1273182591125865474343730 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1281 col / rDen col % 65536))) + (1203493609150525851697717 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1291 col / rDen col % 65536))) + (1275918059789106747688588 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1301 col / rDen col % 65536))) + (1129499079109420597644441 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1311 col / rDen col % 65536))) + (1166402092258143300524806 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1321 col / rDen col % 65536))) + (1218003224587743010459726 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1331 col / rDen col % 65536))) + (1138170018567387722894144 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1341 col / rDen col % 65536))) + (1199248931425765876932883 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1351 col / rDen col % 65536))) + (1207966201505346864803296 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1361 col / rDen col % 65536))) + (1215544266373389382448140 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1371 col / rDen col % 65536))) + (876823384894700959133260 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1381 col / rDen col % 65536))) + (1213372870942795650132727 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1391 col / rDen col % 65536))) + (1210262451832425047126947 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1401 col / rDen col % 65536))) + (1249394475795497055604108 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1411 col / rDen col % 65536))) + (1276572391097783275480379 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1421 col / rDen col % 65536))) + (1181383681504668236583517 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1431 col / rDen col % 65536))) + (1209135078577759181128890 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1441 col / rDen col % 65536))) + (1275041268858618904413948 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1451 col / rDen col % 65536))) + (1178220637879979087237568 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176951926452370205009675753 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_191 (col : Nat) : specialized191 col = jrNat 191 col := by
  rfl

def alphaSpecial191 (b : Nat) : Nat :=
  sumNat (fun j => (specialized191 (20*b+j) - if 191 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_191 (b : Nat) : alphaPart 191 b = alphaSpecial191 b := by
  unfold alphaPart alphaSpecial191
  simp only [specialized_correct_191]

theorem alpha_part_191_0 : alphaPart 191 0 = 7598420247227904838116177 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_1 : alphaPart 191 1 = 5814477342250780254589587 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_2 : alphaPart 191 2 = 6158462983922054495635738 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_3 : alphaPart 191 3 = 5896169845810320677950587 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_4 : alphaPart 191 4 = 7718020585039128800703174 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_5 : alphaPart 191 5 = 6664134580139138358008405 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_6 : alphaPart 191 6 = 6427548624777246593146054 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_7 : alphaPart 191 7 = 5681203474877315396962947 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_8 : alphaPart 191 8 = 7425140479366336559956631 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_9 : alphaPart 191 9 = 5382007103184299149429588 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_10 : alphaPart 191 10 = 4915096354812362310195394 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_11 : alphaPart 191 11 = 7085297853490649691457234 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_12 : alphaPart 191 12 = 5675898130954192448741299 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_13 : alphaPart 191 13 = 6244650157279718556175792 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_14 : alphaPart 191 14 = 6882879264604481751984457 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_15 : alphaPart 191 15 = 7862874181415920953675959 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_16 : alphaPart 191 16 = 7841643899031277102813047 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_17 : alphaPart 191 17 = 6061927682068730474356711 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_18 : alphaPart 191 18 = 6399067482087983990030276 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_19 : alphaPart 191 19 = 6210223005179483887630737 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_20 : alphaPart 191 20 = 5393644782328392147357246 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_21 : alphaPart 191 21 = 5636061683228354310909614 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_22 : alphaPart 191 22 = 6906888323985275470862551 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_23 : alphaPart 191 23 = 6088003175447539367967099 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_24 : alphaPart 191 24 = 4592790556800619259598365 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_25 : alphaPart 191 25 = 8505462395925175936366736 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_26 : alphaPart 191 26 = 6938442751218508278729094 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_27 : alphaPart 191 27 = 5594311721914350595842133 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_28 : alphaPart 191 28 = 4853156073678686550131223 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_29 : alphaPart 191 29 = 6799061294674701521352340 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_30 : alphaPart 191 30 = 7642141395077183728243589 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_31 : alphaPart 191 31 = 8822412536228452769585826 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_32 : alphaPart 191 32 = 7515434291783479148909640 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_33 : alphaPart 191 33 = 5731970914358577167356274 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_34 : alphaPart 191 34 = 8136410188186670769635260 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_35 : alphaPart 191 35 = 7665371798151320219461308 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_36 : alphaPart 191 36 = 7803439656620263272537505 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_37 : alphaPart 191 37 = 7939312908503842290219513 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_38 : alphaPart 191 38 = 6251472557514507327229291 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_39 : alphaPart 191 39 = 7496738210850237202636632 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_40 : alphaPart 191 40 = 7211867063656072257180779 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_41 : alphaPart 191 41 = 5057260608140280720054191 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_42 : alphaPart 191 42 = 6445162097922557234082621 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_43 : alphaPart 191 43 = 7416915620559391629877540 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_44 : alphaPart 191 44 = 5840819213175964668012126 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_45 : alphaPart 191 45 = 7205791523817898445716002 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_46 : alphaPart 191 46 = 5439359119310316722862607 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_47 : alphaPart 191 47 = 6485868863745126115601279 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_48 : alphaPart 191 48 = 8925707562288867234151524 := by
  rw [alpha_special_eq_191]
  decide +kernel
theorem alpha_part_191_49 : alphaPart 191 49 = 7644512486436135291391687 := by
  rw [alpha_special_eq_191]
  decide +kernel

def alphaValues191 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7598420247227904838116177 else (if b < 2 then 5814477342250780254589587 else 6158462983922054495635738)) else (if b < 4 then 5896169845810320677950587 else (if b < 5 then 7718020585039128800703174 else 6664134580139138358008405))) else (if b < 9 then (if b < 7 then 6427548624777246593146054 else (if b < 8 then 5681203474877315396962947 else 7425140479366336559956631)) else (if b < 10 then 5382007103184299149429588 else (if b < 11 then 4915096354812362310195394 else 7085297853490649691457234)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5675898130954192448741299 else (if b < 14 then 6244650157279718556175792 else 6882879264604481751984457)) else (if b < 16 then 7862874181415920953675959 else (if b < 17 then 7841643899031277102813047 else 6061927682068730474356711))) else (if b < 21 then (if b < 19 then 6399067482087983990030276 else (if b < 20 then 6210223005179483887630737 else 5393644782328392147357246)) else (if b < 23 then (if b < 22 then 5636061683228354310909614 else 6906888323985275470862551) else (if b < 24 then 6088003175447539367967099 else 4592790556800619259598365))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8505462395925175936366736 else (if b < 27 then 6938442751218508278729094 else 5594311721914350595842133)) else (if b < 29 then 4853156073678686550131223 else (if b < 30 then 6799061294674701521352340 else 7642141395077183728243589))) else (if b < 34 then (if b < 32 then 8822412536228452769585826 else (if b < 33 then 7515434291783479148909640 else 5731970914358577167356274)) else (if b < 35 then 8136410188186670769635260 else (if b < 36 then 7665371798151320219461308 else 7803439656620263272537505)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7939312908503842290219513 else (if b < 39 then 6251472557514507327229291 else 7496738210850237202636632)) else (if b < 41 then 7211867063656072257180779 else (if b < 42 then 5057260608140280720054191 else 6445162097922557234082621))) else (if b < 46 then (if b < 44 then 7416915620559391629877540 else (if b < 45 then 5840819213175964668012126 else 7205791523817898445716002)) else (if b < 48 then (if b < 47 then 5439359119310316722862607 else 6485868863745126115601279) else (if b < 49 then 8925707562288867234151524 else 7644512486436135291391687))))))

theorem alpha_row_191 : alphaRow 191 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 191 380000000000000000000000000 alphaValues191
  · intro b
    fin_cases b
    · exact alpha_part_191_0
    · exact alpha_part_191_1
    · exact alpha_part_191_2
    · exact alpha_part_191_3
    · exact alpha_part_191_4
    · exact alpha_part_191_5
    · exact alpha_part_191_6
    · exact alpha_part_191_7
    · exact alpha_part_191_8
    · exact alpha_part_191_9
    · exact alpha_part_191_10
    · exact alpha_part_191_11
    · exact alpha_part_191_12
    · exact alpha_part_191_13
    · exact alpha_part_191_14
    · exact alpha_part_191_15
    · exact alpha_part_191_16
    · exact alpha_part_191_17
    · exact alpha_part_191_18
    · exact alpha_part_191_19
    · exact alpha_part_191_20
    · exact alpha_part_191_21
    · exact alpha_part_191_22
    · exact alpha_part_191_23
    · exact alpha_part_191_24
    · exact alpha_part_191_25
    · exact alpha_part_191_26
    · exact alpha_part_191_27
    · exact alpha_part_191_28
    · exact alpha_part_191_29
    · exact alpha_part_191_30
    · exact alpha_part_191_31
    · exact alpha_part_191_32
    · exact alpha_part_191_33
    · exact alpha_part_191_34
    · exact alpha_part_191_35
    · exact alpha_part_191_36
    · exact alpha_part_191_37
    · exact alpha_part_191_38
    · exact alpha_part_191_39
    · exact alpha_part_191_40
    · exact alpha_part_191_41
    · exact alpha_part_191_42
    · exact alpha_part_191_43
    · exact alpha_part_191_44
    · exact alpha_part_191_45
    · exact alpha_part_191_46
    · exact alpha_part_191_47
    · exact alpha_part_191_48
    · exact alpha_part_191_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
