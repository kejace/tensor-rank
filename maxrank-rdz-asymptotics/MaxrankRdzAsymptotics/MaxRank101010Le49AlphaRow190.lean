module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized190 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r499 col / rDen col % 65536) + 930050369297870853642304 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r509 col / rDen col % 65536) + 1198051846710367490642256 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r519 col / rDen col % 65536) + 1203574163026621568818318 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r529 col / rDen col % 65536) + 1137601629727644535648240 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r539 col / rDen col % 65536) + 1244607018943584817220918 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r549 col / rDen col % 65536) + 1198219451445118446665369 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r559 col / rDen col % 65536) + 1063387138997810832415117 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r569 col / rDen col % 65536) + 1334572325455826316910816 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r579 col / rDen col % 65536) + 1458025930567063034960440 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r589 col / rDen col % 65536) + 1289586098834967907470865 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r599 col / rDen col % 65536) + 1183966018008567194170784 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r609 col / rDen col % 65536) + 1207299183677495160559836 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r619 col / rDen col % 65536) + 1117278660430053545320145 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r629 col / rDen col % 65536) + 1310687588763646855055336 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r639 col / rDen col % 65536) + 1210214874593020540177224 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r649 col / rDen col % 65536) + 1303711125965830334972788 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r659 col / rDen col % 65536) + 1193092339638421118040744 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r669 col / rDen col % 65536) + 1265780543859065142584820 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r679 col / rDen col % 65536) + 1202170216571035366293552 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r689 col / rDen col % 65536) + 970956267016783108767916 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r699 col / rDen col % 65536) + 1214158700334095402490562 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r709 col / rDen col % 65536) + 1205229002820417770721173 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r719 col / rDen col % 65536) + 1127307604363542645582956 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r729 col / rDen col % 65536) + 1191248727573350356214557 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r739 col / rDen col % 65536) + 1228678992810338085147852 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r749 col / rDen col % 65536) + 1032661730826289135269091 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r759 col / rDen col % 65536) + 1276591725030178643801088 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r769 col / rDen col % 65536) + 1218570790788089672339110 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r779 col / rDen col % 65536) + 1216762043939175867903355 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r789 col / rDen col % 65536) + 1209376479826777482226446 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r799 col / rDen col % 65536) + 989050808365789695837212 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r809 col / rDen col % 65536) + 1186452718049940855529180 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r819 col / rDen col % 65536) + 1129661875493757063504796 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r829 col / rDen col % 65536) + 1125736182357488364231746 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r839 col / rDen col % 65536) + 1171773500090040083703061 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r849 col / rDen col % 65536) + 1253908499081786564749876 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r859 col / rDen col % 65536) + 1195543103334591959925152 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r869 col / rDen col % 65536) + 1187883341613088020831394 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r879 col / rDen col % 65536) + 1256260456229784808115296 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r889 col / rDen col % 65536) + 1277943272668539021245110 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r899 col / rDen col % 65536) + 1357871595048244013102972 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r909 col / rDen col % 65536) + 1206047367982303178672758 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r919 col / rDen col % 65536) + 1208549136531666484405807 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r929 col / rDen col % 65536) + 1189397185673176978285498 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r939 col / rDen col % 65536) + 1174196887234830646301315 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r949 col / rDen col % 65536) + 1376132628004867856055741 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r959 col / rDen col % 65536) + 1213205997607149903781716 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r969 col / rDen col % 65536) + 1091869976106493634375407 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r979 col / rDen col % 65536) + 1240778212877412139378352 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177922534134293432001195305 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_190 (col : Nat) : specialized190 col = jrNat 190 col := by
  rfl

def alphaSpecial190 (b : Nat) : Nat :=
  sumNat (fun j => (specialized190 (20*b+j) - if 190 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_190 (b : Nat) : alphaPart 190 b = alphaSpecial190 b := by
  unfold alphaPart alphaSpecial190
  simp only [specialized_correct_190]

theorem alpha_part_190_0 : alphaPart 190 0 = 5840598234531055909908608 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_1 : alphaPart 190 1 = 6618523507317693723111850 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_2 : alphaPart 190 2 = 3813610510278421729381870 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_3 : alphaPart 190 3 = 4259842823993873232314332 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_4 : alphaPart 190 4 = 7243481227909881770555077 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_5 : alphaPart 190 5 = 4602186514924923397461098 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_6 : alphaPart 190 6 = 4675553514723450754685328 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_7 : alphaPart 190 7 = 4732260680644435905680930 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_8 : alphaPart 190 8 = 6044920639369483980088076 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_9 : alphaPart 190 9 = 4682340679474455922792642 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_10 : alphaPart 190 10 = 4393567573146340879138290 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_11 : alphaPart 190 11 = 5556144411763953764146688 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_12 : alphaPart 190 12 = 4380262004659566997512869 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_13 : alphaPart 190 13 = 6168286960130551696899288 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_14 : alphaPart 190 14 = 6678873577956868776928715 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_15 : alphaPart 190 15 = 6107406083790717854732891 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_16 : alphaPart 190 16 = 5344587865356590107449614 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_17 : alphaPart 190 17 = 5156190452397237039022930 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_18 : alphaPart 190 18 = 5451915223398906284875126 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_19 : alphaPart 190 19 = 5484322005848594094444775 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_20 : alphaPart 190 20 = 5819981472270833733454085 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_21 : alphaPart 190 21 = 6018207860113637300494619 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_22 : alphaPart 190 22 = 5265469418771660378871811 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_23 : alphaPart 190 23 = 5407516554047812976251089 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_24 : alphaPart 190 24 = 5454014291119968288005362 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_25 : alphaPart 190 25 = 4218926564015829933250388 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_26 : alphaPart 190 26 = 5907859857569690121779268 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_27 : alphaPart 190 27 = 5436123829552667735648000 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_28 : alphaPart 190 28 = 6354434380930097785205686 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_29 : alphaPart 190 29 = 6111682547029101099472627 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_30 : alphaPart 190 30 = 6103325948154764919153877 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_31 : alphaPart 190 31 = 5109514506492737472991114 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_32 : alphaPart 190 32 = 4418466254371573559214306 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_33 : alphaPart 190 33 = 6231628302056960299971345 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_34 : alphaPart 190 34 = 7367601821046391214912260 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_35 : alphaPart 190 35 = 6093950313097103331093553 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_36 : alphaPart 190 36 = 6026348808370295935068698 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_37 : alphaPart 190 37 = 6156376534924336753547105 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_38 : alphaPart 190 38 = 5107258464189507111954629 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_39 : alphaPart 190 39 = 4917439266360329113859600 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_40 : alphaPart 190 40 = 3683274030654456525781657 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_41 : alphaPart 190 41 = 6073163214621621389609041 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_42 : alphaPart 190 42 = 5904857603155442868026069 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_43 : alphaPart 190 43 = 4355748800186066125440020 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_44 : alphaPart 190 44 = 5747969841269072292496732 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_45 : alphaPart 190 45 = 5052134326587942467760822 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_46 : alphaPart 190 46 = 7260359211233014294322888 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_47 : alphaPart 190 47 = 5392699772887251111586158 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_48 : alphaPart 190 48 = 5463398733718983000423218 := by
  rw [alpha_special_eq_190]
  decide +kernel
theorem alpha_part_190_49 : alphaPart 190 49 = 4925332352999619713694225 := by
  rw [alpha_special_eq_190]
  decide +kernel

def alphaValues190 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5840598234531055909908608 else (if b < 2 then 6618523507317693723111850 else 3813610510278421729381870)) else (if b < 4 then 4259842823993873232314332 else (if b < 5 then 7243481227909881770555077 else 4602186514924923397461098))) else (if b < 9 then (if b < 7 then 4675553514723450754685328 else (if b < 8 then 4732260680644435905680930 else 6044920639369483980088076)) else (if b < 10 then 4682340679474455922792642 else (if b < 11 then 4393567573146340879138290 else 5556144411763953764146688)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4380262004659566997512869 else (if b < 14 then 6168286960130551696899288 else 6678873577956868776928715)) else (if b < 16 then 6107406083790717854732891 else (if b < 17 then 5344587865356590107449614 else 5156190452397237039022930))) else (if b < 21 then (if b < 19 then 5451915223398906284875126 else (if b < 20 then 5484322005848594094444775 else 5819981472270833733454085)) else (if b < 23 then (if b < 22 then 6018207860113637300494619 else 5265469418771660378871811) else (if b < 24 then 5407516554047812976251089 else 5454014291119968288005362))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4218926564015829933250388 else (if b < 27 then 5907859857569690121779268 else 5436123829552667735648000)) else (if b < 29 then 6354434380930097785205686 else (if b < 30 then 6111682547029101099472627 else 6103325948154764919153877))) else (if b < 34 then (if b < 32 then 5109514506492737472991114 else (if b < 33 then 4418466254371573559214306 else 6231628302056960299971345)) else (if b < 35 then 7367601821046391214912260 else (if b < 36 then 6093950313097103331093553 else 6026348808370295935068698)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6156376534924336753547105 else (if b < 39 then 5107258464189507111954629 else 4917439266360329113859600)) else (if b < 41 then 3683274030654456525781657 else (if b < 42 then 6073163214621621389609041 else 5904857603155442868026069))) else (if b < 46 then (if b < 44 then 4355748800186066125440020 else (if b < 45 then 5747969841269072292496732 else 5052134326587942467760822)) else (if b < 48 then (if b < 47 then 7260359211233014294322888 else 5392699772887251111586158) else (if b < 49 then 5463398733718983000423218 else 4925332352999619713694225))))))

theorem alpha_row_190 : alphaRow 190 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 190 380000000000000000000000000 alphaValues190
  · intro b
    fin_cases b
    · exact alpha_part_190_0
    · exact alpha_part_190_1
    · exact alpha_part_190_2
    · exact alpha_part_190_3
    · exact alpha_part_190_4
    · exact alpha_part_190_5
    · exact alpha_part_190_6
    · exact alpha_part_190_7
    · exact alpha_part_190_8
    · exact alpha_part_190_9
    · exact alpha_part_190_10
    · exact alpha_part_190_11
    · exact alpha_part_190_12
    · exact alpha_part_190_13
    · exact alpha_part_190_14
    · exact alpha_part_190_15
    · exact alpha_part_190_16
    · exact alpha_part_190_17
    · exact alpha_part_190_18
    · exact alpha_part_190_19
    · exact alpha_part_190_20
    · exact alpha_part_190_21
    · exact alpha_part_190_22
    · exact alpha_part_190_23
    · exact alpha_part_190_24
    · exact alpha_part_190_25
    · exact alpha_part_190_26
    · exact alpha_part_190_27
    · exact alpha_part_190_28
    · exact alpha_part_190_29
    · exact alpha_part_190_30
    · exact alpha_part_190_31
    · exact alpha_part_190_32
    · exact alpha_part_190_33
    · exact alpha_part_190_34
    · exact alpha_part_190_35
    · exact alpha_part_190_36
    · exact alpha_part_190_37
    · exact alpha_part_190_38
    · exact alpha_part_190_39
    · exact alpha_part_190_40
    · exact alpha_part_190_41
    · exact alpha_part_190_42
    · exact alpha_part_190_43
    · exact alpha_part_190_44
    · exact alpha_part_190_45
    · exact alpha_part_190_46
    · exact alpha_part_190_47
    · exact alpha_part_190_48
    · exact alpha_part_190_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
