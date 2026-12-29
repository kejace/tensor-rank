module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized490 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r499 col / rDen col % 65536) + 1311429903081376403397871 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r509 col / rDen col % 65536) + 1301034115369107469114300 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r519 col / rDen col % 65536) + 1184626803511121424317392 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r529 col / rDen col % 65536) + 1164553589163479334992176 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r539 col / rDen col % 65536) + 1218905184777376809859223 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r549 col / rDen col % 65536) + 1223634552523445306351149 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r559 col / rDen col % 65536) + 1059311441991675903088468 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r569 col / rDen col % 65536) + 1214839465378261262494789 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r579 col / rDen col % 65536) + 1156020677437808959777567 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r589 col / rDen col % 65536) + 1075610272012022442581410 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r599 col / rDen col % 65536) + 1047262288542486943400928 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r609 col / rDen col % 65536) + 1201979217413366263927220 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r619 col / rDen col % 65536) + 1152508539229729381590713 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r629 col / rDen col % 65536) + 960304251921312727470820 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r639 col / rDen col % 65536) + 1284504419998587351254926 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r649 col / rDen col % 65536) + 1152771574273021790770974 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r659 col / rDen col % 65536) + 1206990851339112121667552 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r669 col / rDen col % 65536) + 1244349274586072009434036 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r679 col / rDen col % 65536) + 1207660774669996268137936 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r689 col / rDen col % 65536) + 927535704642986465399176 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r699 col / rDen col % 65536) + 1190910544148490237636880 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r709 col / rDen col % 65536) + 1219629593368200954872318 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r719 col / rDen col % 65536) + 1198153302906272173263240 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r729 col / rDen col % 65536) + 1143938663971287723237949 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r739 col / rDen col % 65536) + 1213587209242271954374562 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r749 col / rDen col % 65536) + 1164562590248248136973031 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r759 col / rDen col % 65536) + 1135831250320297697270416 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r769 col / rDen col % 65536) + 1136853859804228856929450 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r779 col / rDen col % 65536) + 1072206011862628455376816 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r789 col / rDen col % 65536) + 1209902147965221846961838 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r799 col / rDen col % 65536) + 1007107674334792262338322 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r809 col / rDen col % 65536) + 1239120248638594325495644 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r819 col / rDen col % 65536) + 1179163496935857042567256 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r829 col / rDen col % 65536) + 1157219508415976986984576 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r839 col / rDen col % 65536) + 1203566952818207784735136 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r849 col / rDen col % 65536) + 1320005466769271804585951 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r859 col / rDen col % 65536) + 1132166593478396680239968 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r869 col / rDen col % 65536) + 1197769737937346193306553 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r879 col / rDen col % 65536) + 1151548262877525453241648 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r889 col / rDen col % 65536) + 1090563869378946052037200 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r899 col / rDen col % 65536) + 1362416920976366567625304 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r909 col / rDen col % 65536) + 1205218400727677330758837 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r919 col / rDen col % 65536) + 1210748281625019533042998 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r929 col / rDen col % 65536) + 1236974252129170761480166 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r939 col / rDen col % 65536) + 1188255334061157386328879 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r949 col / rDen col % 65536) + 990208717381471641479087 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r959 col / rDen col % 65536) + 1181294287748214212982884 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r969 col / rDen col % 65536) + 1415765614087866205543640 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r979 col / rDen col % 65536) + 1175176029516342052405504 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 175516989783229329009827538 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_490 (col : Nat) : specialized490 col = jrNat 490 col := by
  rfl

def alphaSpecial490 (b : Nat) : Nat :=
  sumNat (fun j => (specialized490 (20*b+j) - if 490 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_490 (b : Nat) : alphaPart 490 b = alphaSpecial490 b := by
  unfold alphaPart alphaSpecial490
  simp only [specialized_correct_490]

theorem alpha_part_490_0 : alphaPart 490 0 = 5934136540951090797384388 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_1 : alphaPart 490 1 = 7029290480549378984778321 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_2 : alphaPart 490 2 = 4173135455491064311295789 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_3 : alphaPart 490 3 = 7091778282713968500566445 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_4 : alphaPart 490 4 = 8620883819911508391445732 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_5 : alphaPart 490 5 = 5469834338907587260935644 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_6 : alphaPart 490 6 = 4960322682606241128576812 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_7 : alphaPart 490 7 = 6063663147204631852924842 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_8 : alphaPart 490 8 = 5961397245298850232705474 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_9 : alphaPart 490 9 = 5424809758104625763592565 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_10 : alphaPart 490 10 = 5229897233638281815678468 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_11 : alphaPart 490 11 = 6611708399083527427266033 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_12 : alphaPart 490 12 = 5189788177369665906576002 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_13 : alphaPart 490 13 = 5043160115741334606256699 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_14 : alphaPart 490 14 = 5696795430923769890382405 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_15 : alphaPart 490 15 = 7007356491110492427248761 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_16 : alphaPart 490 16 = 5513372044229882659618752 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_17 : alphaPart 490 17 = 5310759352295921587678734 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_18 : alphaPart 490 18 = 5255787637085591385198425 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_19 : alphaPart 490 19 = 6955583191324299906881034 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_20 : alphaPart 490 20 = 7269685064699831699664807 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_21 : alphaPart 490 21 = 7692632786194522052493061 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_22 : alphaPart 490 22 = 6893655989798765930181280 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_23 : alphaPart 490 23 = 4692061698074006833498222 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_24 : alphaPart 490 24 = 6284400708914765026066294 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_25 : alphaPart 490 25 = 6298792316926031226885512 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_26 : alphaPart 490 26 = 5992224171999683886139475 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_27 : alphaPart 490 27 = 6844286111733909472078623 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_28 : alphaPart 490 28 = 4812868486218921090502887 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_29 : alphaPart 490 29 = 7002940034419328922606852 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_30 : alphaPart 490 30 = 7132955779439623587950654 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_31 : alphaPart 490 31 = 7569703755353916368641254 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_32 : alphaPart 490 32 = 7597963164711898287218230 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_33 : alphaPart 490 33 = 5481142723465499874619020 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_34 : alphaPart 490 34 = 6382840117752871853720340 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_35 : alphaPart 490 35 = 6745895681298942287969202 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_36 : alphaPart 490 36 = 6416903456004744181396180 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_37 : alphaPart 490 37 = 5070725118726051262174674 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_38 : alphaPart 490 38 = 5223672985405415266448993 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_39 : alphaPart 490 39 = 5685924404973461247844383 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_40 : alphaPart 490 40 = 6381895607253338848270961 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_41 : alphaPart 490 41 = 6915958573974774204809362 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_42 : alphaPart 490 42 = 6496919110205712343070731 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_43 : alphaPart 490 43 = 4347707287209712701371784 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_44 : alphaPart 490 44 = 5563534858438255588250684 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_45 : alphaPart 490 45 = 9236019758367513997043935 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_46 : alphaPart 490 46 = 5997830493450226967760143 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_47 : alphaPart 490 47 = 5984132111584096748029931 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_48 : alphaPart 490 48 = 5725414849588550881171064 := by
  rw [alpha_special_eq_490]
  decide +kernel
theorem alpha_part_490_49 : alphaPart 490 49 = 6784611583653762658941333 := by
  rw [alpha_special_eq_490]
  decide +kernel

def alphaValues490 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5934136540951090797384388 else (if b < 2 then 7029290480549378984778321 else 4173135455491064311295789)) else (if b < 4 then 7091778282713968500566445 else (if b < 5 then 8620883819911508391445732 else 5469834338907587260935644))) else (if b < 9 then (if b < 7 then 4960322682606241128576812 else (if b < 8 then 6063663147204631852924842 else 5961397245298850232705474)) else (if b < 10 then 5424809758104625763592565 else (if b < 11 then 5229897233638281815678468 else 6611708399083527427266033)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5189788177369665906576002 else (if b < 14 then 5043160115741334606256699 else 5696795430923769890382405)) else (if b < 16 then 7007356491110492427248761 else (if b < 17 then 5513372044229882659618752 else 5310759352295921587678734))) else (if b < 21 then (if b < 19 then 5255787637085591385198425 else (if b < 20 then 6955583191324299906881034 else 7269685064699831699664807)) else (if b < 23 then (if b < 22 then 7692632786194522052493061 else 6893655989798765930181280) else (if b < 24 then 4692061698074006833498222 else 6284400708914765026066294))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6298792316926031226885512 else (if b < 27 then 5992224171999683886139475 else 6844286111733909472078623)) else (if b < 29 then 4812868486218921090502887 else (if b < 30 then 7002940034419328922606852 else 7132955779439623587950654))) else (if b < 34 then (if b < 32 then 7569703755353916368641254 else (if b < 33 then 7597963164711898287218230 else 5481142723465499874619020)) else (if b < 35 then 6382840117752871853720340 else (if b < 36 then 6745895681298942287969202 else 6416903456004744181396180)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5070725118726051262174674 else (if b < 39 then 5223672985405415266448993 else 5685924404973461247844383)) else (if b < 41 then 6381895607253338848270961 else (if b < 42 then 6915958573974774204809362 else 6496919110205712343070731))) else (if b < 46 then (if b < 44 then 4347707287209712701371784 else (if b < 45 then 5563534858438255588250684 else 9236019758367513997043935)) else (if b < 48 then (if b < 47 then 5997830493450226967760143 else 5984132111584096748029931) else (if b < 49 then 5725414849588550881171064 else 6784611583653762658941333))))))

theorem alpha_row_490 : alphaRow 490 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 490 380000000000000000000000000 alphaValues490
  · intro b
    fin_cases b
    · exact alpha_part_490_0
    · exact alpha_part_490_1
    · exact alpha_part_490_2
    · exact alpha_part_490_3
    · exact alpha_part_490_4
    · exact alpha_part_490_5
    · exact alpha_part_490_6
    · exact alpha_part_490_7
    · exact alpha_part_490_8
    · exact alpha_part_490_9
    · exact alpha_part_490_10
    · exact alpha_part_490_11
    · exact alpha_part_490_12
    · exact alpha_part_490_13
    · exact alpha_part_490_14
    · exact alpha_part_490_15
    · exact alpha_part_490_16
    · exact alpha_part_490_17
    · exact alpha_part_490_18
    · exact alpha_part_490_19
    · exact alpha_part_490_20
    · exact alpha_part_490_21
    · exact alpha_part_490_22
    · exact alpha_part_490_23
    · exact alpha_part_490_24
    · exact alpha_part_490_25
    · exact alpha_part_490_26
    · exact alpha_part_490_27
    · exact alpha_part_490_28
    · exact alpha_part_490_29
    · exact alpha_part_490_30
    · exact alpha_part_490_31
    · exact alpha_part_490_32
    · exact alpha_part_490_33
    · exact alpha_part_490_34
    · exact alpha_part_490_35
    · exact alpha_part_490_36
    · exact alpha_part_490_37
    · exact alpha_part_490_38
    · exact alpha_part_490_39
    · exact alpha_part_490_40
    · exact alpha_part_490_41
    · exact alpha_part_490_42
    · exact alpha_part_490_43
    · exact alpha_part_490_44
    · exact alpha_part_490_45
    · exact alpha_part_490_46
    · exact alpha_part_490_47
    · exact alpha_part_490_48
    · exact alpha_part_490_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
