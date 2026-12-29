module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized195 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r1 col / rDen col % 65536) + 1312450770538225887024256 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r11 col / rDen col % 65536) + 1210618810731690886474656 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r21 col / rDen col % 65536) + 1229686898165305472026278 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r31 col / rDen col % 65536) + 1305473690962309465426330 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r41 col / rDen col % 65536) + 1034561781146115198857534 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r51 col / rDen col % 65536) + 1255035058457647596321084 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r61 col / rDen col % 65536) + 1134074110570456113866962 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r71 col / rDen col % 65536) + 1220719929093451888463936 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r81 col / rDen col % 65536) + 1198110818114755390155592 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r91 col / rDen col % 65536) + 1329014932514212841273695 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r101 col / rDen col % 65536) + 1213785693171923336882200 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r111 col / rDen col % 65536) + 1210659692048683912914176 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r121 col / rDen col % 65536) + 938450556974466983675111 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r131 col / rDen col % 65536) + 1121388378193163426854016 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r141 col / rDen col % 65536) + 1208529363152505552910144 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r151 col / rDen col % 65536) + 1126300968574061431980040 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r161 col / rDen col % 65536) + 979344032087652792045546 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r171 col / rDen col % 65536) + 1459470874117353010457128 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r181 col / rDen col % 65536) + 1305162599372448196114648 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r191 col / rDen col % 65536) + 1280295048817756412795266 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r201 col / rDen col % 65536) + 1214718391980250162424244 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r211 col / rDen col % 65536) + 1254210893340353533483448 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r221 col / rDen col % 65536) + 1334106721740668367831566 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r231 col / rDen col % 65536) + 1225228244654980783431688 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r241 col / rDen col % 65536) + 1325937219891715655934786 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r251 col / rDen col % 65536) + 1248223035829023806832565 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r261 col / rDen col % 65536) + 1098133037839972516844544 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r271 col / rDen col % 65536) + 1218781658707778241552026 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r281 col / rDen col % 65536) + 1204773635993149956205471 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r291 col / rDen col % 65536) + 1207130557973365377313556 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r301 col / rDen col % 65536) + 1261690611432743381006896 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r311 col / rDen col % 65536) + 1276633429490614837734292 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r321 col / rDen col % 65536) + 1114750980547037067909216 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r331 col / rDen col % 65536) + 1259691069510228073001612 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r341 col / rDen col % 65536) + 1067261536866456678414526 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r351 col / rDen col % 65536) + 1193838475769273219449744 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r361 col / rDen col % 65536) + 1214131091339417009340244 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r371 col / rDen col % 65536) + 1277278147403307563497210 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r381 col / rDen col % 65536) + 1324374620751383947686306 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r391 col / rDen col % 65536) + 1200574662688580087352224 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r401 col / rDen col % 65536) + 1309396349770215068942368 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r411 col / rDen col % 65536) + 1256188051600907246722648 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r421 col / rDen col % 65536) + 1224345819924440371878873 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r431 col / rDen col % 65536) + 1257184394844557585914413 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r441 col / rDen col % 65536) + 1106101521279275328306529 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r451 col / rDen col % 65536) + 1442239391227574836063591 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r461 col / rDen col % 65536) + 1208031796630411418699066 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r471 col / rDen col % 65536) + 1128564211470405225685150 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r481 col / rDen col % 65536) + 1261197858943985786101686 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177717252641672944035838351 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_195 (col : Nat) : specialized195 col = jrNat 195 col := by
  rfl

def alphaSpecial195 (b : Nat) : Nat :=
  sumNat (fun j => (specialized195 (20*b+j) - if 195 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_195 (b : Nat) : alphaPart 195 b = alphaSpecial195 b := by
  unfold alphaPart alphaSpecial195
  simp only [specialized_correct_195]

theorem alpha_part_195_0 : alphaPart 195 0 = 6995375285334509783230268 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_1 : alphaPart 195 1 = 4639832383630428481212882 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_2 : alphaPart 195 2 = 6073472770738371940808674 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_3 : alphaPart 195 3 = 5414589323947473153909492 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_4 : alphaPart 195 4 = 4348339326597712230651815 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_5 : alphaPart 195 5 = 5523826782083047888753469 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_6 : alphaPart 195 6 = 4979092595482247656746713 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_7 : alphaPart 195 7 = 5464412040223058806099251 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_8 : alphaPart 195 8 = 3691426930361108556392243 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_9 : alphaPart 195 9 = 6664065238486622743860790 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_10 : alphaPart 195 10 = 6563046175306307021428790 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_11 : alphaPart 195 11 = 4411614174874614744936404 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_12 : alphaPart 195 12 = 5799626599681268785277313 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_13 : alphaPart 195 13 = 5632069999454985635624566 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_14 : alphaPart 195 14 = 6055510226056057663784265 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_15 : alphaPart 195 15 = 4928413082496749535758918 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_16 : alphaPart 195 16 = 8323205825834640097621712 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_17 : alphaPart 195 17 = 2783626781491144836580247 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_18 : alphaPart 195 18 = 4154782358102541991489300 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_19 : alphaPart 195 19 = 6617587692425891084652100 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_20 : alphaPart 195 20 = 6588884476542537520327287 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_21 : alphaPart 195 21 = 4942533557056256953352889 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_22 : alphaPart 195 22 = 6594624826602068405724800 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_23 : alphaPart 195 23 = 5890130998087697053553240 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_24 : alphaPart 195 24 = 5425056444163748341041714 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_25 : alphaPart 195 25 = 7196289271738821336186039 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_26 : alphaPart 195 26 = 6065534912711790178605953 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_27 : alphaPart 195 27 = 4799613867246715227119016 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_28 : alphaPart 195 28 = 4882707588591940524869063 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_29 : alphaPart 195 29 = 6845726816458963327260091 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_30 : alphaPart 195 30 = 5012780372205194702528205 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_31 : alphaPart 195 31 = 5499078485065524470857050 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_32 : alphaPart 195 32 = 6658943217403433935751132 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_33 : alphaPart 195 33 = 4099383125670760197781138 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_34 : alphaPart 195 34 = 5554975498967318323692296 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_35 : alphaPart 195 35 = 5015904018965463072821881 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_36 : alphaPart 195 36 = 6633561988445125934430312 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_37 : alphaPart 195 37 = 6735242295347623557715046 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_38 : alphaPart 195 38 = 4547288822916811444103419 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_39 : alphaPart 195 39 = 6860995869679372617494620 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_40 : alphaPart 195 40 = 6467948964067419938559262 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_41 : alphaPart 195 41 = 7750921913142654725629211 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_42 : alphaPart 195 42 = 6371333734237115452214748 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_43 : alphaPart 195 43 = 6666907428777112437520539 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_44 : alphaPart 195 44 = 5638367517660496644399231 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_45 : alphaPart 195 45 = 4800987237174193197600323 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_46 : alphaPart 195 46 = 5844828268331472694868361 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_47 : alphaPart 195 47 = 7140694802982892100749032 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_48 : alphaPart 195 48 = 6882358084470337677642446 := by
  rw [alpha_special_eq_195]
  decide +kernel
theorem alpha_part_195_49 : alphaPart 195 49 = 5898706749481868188358134 := by
  rw [alpha_special_eq_195]
  decide +kernel

def alphaValues195 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6995375285334509783230268 else (if b < 2 then 4639832383630428481212882 else 6073472770738371940808674)) else (if b < 4 then 5414589323947473153909492 else (if b < 5 then 4348339326597712230651815 else 5523826782083047888753469))) else (if b < 9 then (if b < 7 then 4979092595482247656746713 else (if b < 8 then 5464412040223058806099251 else 3691426930361108556392243)) else (if b < 10 then 6664065238486622743860790 else (if b < 11 then 6563046175306307021428790 else 4411614174874614744936404)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5799626599681268785277313 else (if b < 14 then 5632069999454985635624566 else 6055510226056057663784265)) else (if b < 16 then 4928413082496749535758918 else (if b < 17 then 8323205825834640097621712 else 2783626781491144836580247))) else (if b < 21 then (if b < 19 then 4154782358102541991489300 else (if b < 20 then 6617587692425891084652100 else 6588884476542537520327287)) else (if b < 23 then (if b < 22 then 4942533557056256953352889 else 6594624826602068405724800) else (if b < 24 then 5890130998087697053553240 else 5425056444163748341041714))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7196289271738821336186039 else (if b < 27 then 6065534912711790178605953 else 4799613867246715227119016)) else (if b < 29 then 4882707588591940524869063 else (if b < 30 then 6845726816458963327260091 else 5012780372205194702528205))) else (if b < 34 then (if b < 32 then 5499078485065524470857050 else (if b < 33 then 6658943217403433935751132 else 4099383125670760197781138)) else (if b < 35 then 5554975498967318323692296 else (if b < 36 then 5015904018965463072821881 else 6633561988445125934430312)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6735242295347623557715046 else (if b < 39 then 4547288822916811444103419 else 6860995869679372617494620)) else (if b < 41 then 6467948964067419938559262 else (if b < 42 then 7750921913142654725629211 else 6371333734237115452214748))) else (if b < 46 then (if b < 44 then 6666907428777112437520539 else (if b < 45 then 5638367517660496644399231 else 4800987237174193197600323)) else (if b < 48 then (if b < 47 then 5844828268331472694868361 else 7140694802982892100749032) else (if b < 49 then 6882358084470337677642446 else 5898706749481868188358134))))))

theorem alpha_row_195 : alphaRow 195 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 195 380000000000000000000000000 alphaValues195
  · intro b
    fin_cases b
    · exact alpha_part_195_0
    · exact alpha_part_195_1
    · exact alpha_part_195_2
    · exact alpha_part_195_3
    · exact alpha_part_195_4
    · exact alpha_part_195_5
    · exact alpha_part_195_6
    · exact alpha_part_195_7
    · exact alpha_part_195_8
    · exact alpha_part_195_9
    · exact alpha_part_195_10
    · exact alpha_part_195_11
    · exact alpha_part_195_12
    · exact alpha_part_195_13
    · exact alpha_part_195_14
    · exact alpha_part_195_15
    · exact alpha_part_195_16
    · exact alpha_part_195_17
    · exact alpha_part_195_18
    · exact alpha_part_195_19
    · exact alpha_part_195_20
    · exact alpha_part_195_21
    · exact alpha_part_195_22
    · exact alpha_part_195_23
    · exact alpha_part_195_24
    · exact alpha_part_195_25
    · exact alpha_part_195_26
    · exact alpha_part_195_27
    · exact alpha_part_195_28
    · exact alpha_part_195_29
    · exact alpha_part_195_30
    · exact alpha_part_195_31
    · exact alpha_part_195_32
    · exact alpha_part_195_33
    · exact alpha_part_195_34
    · exact alpha_part_195_35
    · exact alpha_part_195_36
    · exact alpha_part_195_37
    · exact alpha_part_195_38
    · exact alpha_part_195_39
    · exact alpha_part_195_40
    · exact alpha_part_195_41
    · exact alpha_part_195_42
    · exact alpha_part_195_43
    · exact alpha_part_195_44
    · exact alpha_part_195_45
    · exact alpha_part_195_46
    · exact alpha_part_195_47
    · exact alpha_part_195_48
    · exact alpha_part_195_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
