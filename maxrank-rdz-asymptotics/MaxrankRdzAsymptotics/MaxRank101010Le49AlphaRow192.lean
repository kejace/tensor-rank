module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized192 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1330185228393699319236103 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r982 col / rDen col % 65536))) + (1118337416178432637409436 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r992 col / rDen col % 65536))) + (1183021233855764728590694 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1002 col / rDen col % 65536))) + (1218830238878551455113248 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1012 col / rDen col % 65536))) + (1174742199539690488809610 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1022 col / rDen col % 65536))) + (1233357880898615365511700 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1032 col / rDen col % 65536))) + (1341953241872044129483802 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1042 col / rDen col % 65536))) + (1020215841460793885360320 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1052 col / rDen col % 65536))) + (1092107235774128626907998 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1062 col / rDen col % 65536))) + (1062766257056549645007679 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1072 col / rDen col % 65536))) + (1089423832478559766395232 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1082 col / rDen col % 65536))) + (1194561541729808604149599 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1092 col / rDen col % 65536))) + (1164005091308243330884203 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1102 col / rDen col % 65536))) + (1130217493446809904659120 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1112 col / rDen col % 65536))) + (1325333545249425716290724 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1122 col / rDen col % 65536))) + (1182895464464144654162657 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1132 col / rDen col % 65536))) + (1212841973828512295953112 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1142 col / rDen col % 65536))) + (1181094136176803091008712 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1152 col / rDen col % 65536))) + (1204813113328499759446436 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1162 col / rDen col % 65536))) + (1102251605700699769338376 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1172 col / rDen col % 65536))) + (1323105019040324722808614 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1182 col / rDen col % 65536))) + (1207787709699353638234445 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1192 col / rDen col % 65536))) + (1173824962414770810935256 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1202 col / rDen col % 65536))) + (1321451193525518754459682 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1212 col / rDen col % 65536))) + (1220143051618773332861398 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1222 col / rDen col % 65536))) + (1479831349350120318549331 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1232 col / rDen col % 65536))) + (1318342720481193419060021 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1242 col / rDen col % 65536))) + (1169124639790943282285074 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1252 col / rDen col % 65536))) + (1124620598126666525601253 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1262 col / rDen col % 65536))) + (1175634841335260865814839 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1272 col / rDen col % 65536))) + (1086886485067818824022616 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1282 col / rDen col % 65536))) + (1246769460311215935560137 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1292 col / rDen col % 65536))) + (1279687951183307626261228 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1302 col / rDen col % 65536))) + (1241432222724207147000676 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1312 col / rDen col % 65536))) + (1177210114924069346818656 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1322 col / rDen col % 65536))) + (1386991024449191121895926 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1332 col / rDen col % 65536))) + (1131337277409891253216320 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1342 col / rDen col % 65536))) + (1185392692657630433248437 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1352 col / rDen col % 65536))) + (1212941289696944496190576 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1362 col / rDen col % 65536))) + (1196950114960055062195789 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1372 col / rDen col % 65536))) + (1401371321702048412129868 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1382 col / rDen col % 65536))) + (1218432159929922607032412 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1392 col / rDen col % 65536))) + (1207734652055778651865987 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1402 col / rDen col % 65536))) + (1201912086372161400707272 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1412 col / rDen col % 65536))) + (1285250297997876307035354 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1422 col / rDen col % 65536))) + (1051152203844838462558811 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1432 col / rDen col % 65536))) + (1247797605038608849170176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1442 col / rDen col % 65536))) + (1234273411623369622738364 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1452 col / rDen col % 65536))) + (1229011367294073138227440 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176662573543786716049359997 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_192 (col : Nat) : specialized192 col = jrNat 192 col := by
  rfl

def alphaSpecial192 (b : Nat) : Nat :=
  sumNat (fun j => (specialized192 (20*b+j) - if 192 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_192 (b : Nat) : alphaPart 192 b = alphaSpecial192 b := by
  unfold alphaPart alphaSpecial192
  simp only [specialized_correct_192]

theorem alpha_part_192_0 : alphaPart 192 0 = 4870992082091092070707926 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_1 : alphaPart 192 1 = 4446099378576166046109538 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_2 : alphaPart 192 2 = 5309808177136568627337081 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_3 : alphaPart 192 3 = 5743160316182484282734291 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_4 : alphaPart 192 4 = 5219971778775750602795035 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_5 : alphaPart 192 5 = 5439764312987733017151350 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_6 : alphaPart 192 6 = 5293235878829455209290749 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_7 : alphaPart 192 7 = 4365492407075383424320763 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_8 : alphaPart 192 8 = 4282573146466460163562926 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_9 : alphaPart 192 9 = 4518763251078142067292249 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_10 : alphaPart 192 10 = 4284000417609033987410152 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_11 : alphaPart 192 11 = 3401348108644902442593633 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_12 : alphaPart 192 12 = 5560979473063496730842057 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_13 : alphaPart 192 13 = 4316192673513936302002193 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_14 : alphaPart 192 14 = 5746396773480822657376006 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_15 : alphaPart 192 15 = 4772089381122207041241861 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_16 : alphaPart 192 16 = 5156019070665816570072390 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_17 : alphaPart 192 17 = 5922882313114067747003485 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_18 : alphaPart 192 18 = 6577052105747411338515041 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_19 : alphaPart 192 19 = 5919936122488233795172406 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_20 : alphaPart 192 20 = 5656420878203120853768181 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_21 : alphaPart 192 21 = 5550750717857372058821573 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_22 : alphaPart 192 22 = 5571945990347006008041005 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_23 : alphaPart 192 23 = 5236270851419494057306157 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_24 : alphaPart 192 24 = 4791926819554430514999745 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_25 : alphaPart 192 25 = 5857971262389866423250332 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_26 : alphaPart 192 26 = 5088138929460806720526015 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_27 : alphaPart 192 27 = 4003875199000487206967022 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_28 : alphaPart 192 28 = 4834938670340240187353105 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_29 : alphaPart 192 29 = 5371925369017247385282201 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_30 : alphaPart 192 30 = 4820300065026062432413776 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_31 : alphaPart 192 31 = 6469975972676473845922085 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_32 : alphaPart 192 32 = 4670039250865286610496685 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_33 : alphaPart 192 33 = 6364832385535184083232595 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_34 : alphaPart 192 34 = 3586281874278386036351944 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_35 : alphaPart 192 35 = 3964031819633354865795120 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_36 : alphaPart 192 36 = 5305092624686005998923163 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_37 : alphaPart 192 37 = 6087463000301147650905985 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_38 : alphaPart 192 38 = 6596802427426878084773844 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_39 : alphaPart 192 39 = 5149205236933160151402819 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_40 : alphaPart 192 40 = 5881866316945460142775388 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_41 : alphaPart 192 41 = 3515189234734838457349172 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_42 : alphaPart 192 42 = 5253831280623683441246793 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_43 : alphaPart 192 43 = 5194196991654570377626305 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_44 : alphaPart 192 44 = 5196411454610889450988568 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_45 : alphaPart 192 45 = 4213705279022130353294685 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_46 : alphaPart 192 46 = 4031720259794581179336489 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_47 : alphaPart 192 47 = 6004577843814021928215527 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_48 : alphaPart 192 48 = 4989173587035938157727746 := by
  rw [alpha_special_eq_192]
  decide +kernel
theorem alpha_part_192_49 : alphaPart 192 49 = 5757545710531713888200745 := by
  rw [alpha_special_eq_192]
  decide +kernel

def alphaValues192 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4870992082091092070707926 else (if b < 2 then 4446099378576166046109538 else 5309808177136568627337081)) else (if b < 4 then 5743160316182484282734291 else (if b < 5 then 5219971778775750602795035 else 5439764312987733017151350))) else (if b < 9 then (if b < 7 then 5293235878829455209290749 else (if b < 8 then 4365492407075383424320763 else 4282573146466460163562926)) else (if b < 10 then 4518763251078142067292249 else (if b < 11 then 4284000417609033987410152 else 3401348108644902442593633)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5560979473063496730842057 else (if b < 14 then 4316192673513936302002193 else 5746396773480822657376006)) else (if b < 16 then 4772089381122207041241861 else (if b < 17 then 5156019070665816570072390 else 5922882313114067747003485))) else (if b < 21 then (if b < 19 then 6577052105747411338515041 else (if b < 20 then 5919936122488233795172406 else 5656420878203120853768181)) else (if b < 23 then (if b < 22 then 5550750717857372058821573 else 5571945990347006008041005) else (if b < 24 then 5236270851419494057306157 else 4791926819554430514999745))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5857971262389866423250332 else (if b < 27 then 5088138929460806720526015 else 4003875199000487206967022)) else (if b < 29 then 4834938670340240187353105 else (if b < 30 then 5371925369017247385282201 else 4820300065026062432413776))) else (if b < 34 then (if b < 32 then 6469975972676473845922085 else (if b < 33 then 4670039250865286610496685 else 6364832385535184083232595)) else (if b < 35 then 3586281874278386036351944 else (if b < 36 then 3964031819633354865795120 else 5305092624686005998923163)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6087463000301147650905985 else (if b < 39 then 6596802427426878084773844 else 5149205236933160151402819)) else (if b < 41 then 5881866316945460142775388 else (if b < 42 then 3515189234734838457349172 else 5253831280623683441246793))) else (if b < 46 then (if b < 44 then 5194196991654570377626305 else (if b < 45 then 5196411454610889450988568 else 4213705279022130353294685)) else (if b < 48 then (if b < 47 then 4031720259794581179336489 else 6004577843814021928215527) else (if b < 49 then 4989173587035938157727746 else 5757545710531713888200745))))))

theorem alpha_row_192 : alphaRow 192 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 192 380000000000000000000000000 alphaValues192
  · intro b
    fin_cases b
    · exact alpha_part_192_0
    · exact alpha_part_192_1
    · exact alpha_part_192_2
    · exact alpha_part_192_3
    · exact alpha_part_192_4
    · exact alpha_part_192_5
    · exact alpha_part_192_6
    · exact alpha_part_192_7
    · exact alpha_part_192_8
    · exact alpha_part_192_9
    · exact alpha_part_192_10
    · exact alpha_part_192_11
    · exact alpha_part_192_12
    · exact alpha_part_192_13
    · exact alpha_part_192_14
    · exact alpha_part_192_15
    · exact alpha_part_192_16
    · exact alpha_part_192_17
    · exact alpha_part_192_18
    · exact alpha_part_192_19
    · exact alpha_part_192_20
    · exact alpha_part_192_21
    · exact alpha_part_192_22
    · exact alpha_part_192_23
    · exact alpha_part_192_24
    · exact alpha_part_192_25
    · exact alpha_part_192_26
    · exact alpha_part_192_27
    · exact alpha_part_192_28
    · exact alpha_part_192_29
    · exact alpha_part_192_30
    · exact alpha_part_192_31
    · exact alpha_part_192_32
    · exact alpha_part_192_33
    · exact alpha_part_192_34
    · exact alpha_part_192_35
    · exact alpha_part_192_36
    · exact alpha_part_192_37
    · exact alpha_part_192_38
    · exact alpha_part_192_39
    · exact alpha_part_192_40
    · exact alpha_part_192_41
    · exact alpha_part_192_42
    · exact alpha_part_192_43
    · exact alpha_part_192_44
    · exact alpha_part_192_45
    · exact alpha_part_192_46
    · exact alpha_part_192_47
    · exact alpha_part_192_48
    · exact alpha_part_192_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
