module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized498 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r4 col / rDen col % 65536) + 1156159787610831998176376 * (r499 col / rDen col % 65536) + 1311429903081376403397871 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r14 col / rDen col % 65536) + 1412220770233586389314550 * (r509 col / rDen col % 65536) + 1301034115369107469114300 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r24 col / rDen col % 65536) + 1299765990039162936334144 * (r519 col / rDen col % 65536) + 1184626803511121424317392 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r34 col / rDen col % 65536) + 1242507906891452961915426 * (r529 col / rDen col % 65536) + 1164553589163479334992176 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r44 col / rDen col % 65536) + 1241113072356722360863889 * (r539 col / rDen col % 65536) + 1218905184777376809859223 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r54 col / rDen col % 65536) + 1315009290822939543795508 * (r549 col / rDen col % 65536) + 1223634552523445306351149 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r64 col / rDen col % 65536) + 1229526868312409807749900 * (r559 col / rDen col % 65536) + 1059311441991675903088468 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r74 col / rDen col % 65536) + 1211644495441396155257077 * (r569 col / rDen col % 65536) + 1214839465378261262494789 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r84 col / rDen col % 65536) + 1176615188773443470460523 * (r579 col / rDen col % 65536) + 1156020677437808959777567 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r94 col / rDen col % 65536) + 1439574463140059678738794 * (r589 col / rDen col % 65536) + 1075610272012022442581410 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r104 col / rDen col % 65536) + 1079005008777190172338896 * (r599 col / rDen col % 65536) + 1047262288542486943400928 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r114 col / rDen col % 65536) + 1235333912056931256434736 * (r609 col / rDen col % 65536) + 1201979217413366263927220 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r124 col / rDen col % 65536) + 1129684178695735078101797 * (r619 col / rDen col % 65536) + 1152508539229729381590713 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r134 col / rDen col % 65536) + 1332506415851615593513426 * (r629 col / rDen col % 65536) + 960304251921312727470820 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r144 col / rDen col % 65536) + 1198276746042583374989926 * (r639 col / rDen col % 65536) + 1284504419998587351254926 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r154 col / rDen col % 65536) + 1312745650746504488230966 * (r649 col / rDen col % 65536) + 1152771574273021790770974 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r164 col / rDen col % 65536) + 1228370433857533584041540 * (r659 col / rDen col % 65536) + 1206990851339112121667552 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r174 col / rDen col % 65536) + 1229627662062276970839706 * (r669 col / rDen col % 65536) + 1244349274586072009434036 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r184 col / rDen col % 65536) + 1205047625762148590664796 * (r679 col / rDen col % 65536) + 1207660774669996268137936 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r194 col / rDen col % 65536) + 1173438753665515064115376 * (r689 col / rDen col % 65536) + 927535704642986465399176 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r204 col / rDen col % 65536) + 1172666183009938247327184 * (r699 col / rDen col % 65536) + 1190910544148490237636880 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r214 col / rDen col % 65536) + 1204923442073696937634714 * (r709 col / rDen col % 65536) + 1219629593368200954872318 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r224 col / rDen col % 65536) + 1222833962385045599299460 * (r719 col / rDen col % 65536) + 1198153302906272173263240 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r234 col / rDen col % 65536) + 1205692011941471709670009 * (r729 col / rDen col % 65536) + 1143938663971287723237949 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r244 col / rDen col % 65536) + 1146732381056889566764633 * (r739 col / rDen col % 65536) + 1213587209242271954374562 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r254 col / rDen col % 65536) + 1230886666809143607036400 * (r749 col / rDen col % 65536) + 1164562590248248136973031 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r264 col / rDen col % 65536) + 1169183102292726122957296 * (r759 col / rDen col % 65536) + 1135831250320297697270416 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r274 col / rDen col % 65536) + 1080006418330338115589802 * (r769 col / rDen col % 65536) + 1136853859804228856929450 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r284 col / rDen col % 65536) + 1065396942906196472510896 * (r779 col / rDen col % 65536) + 1072206011862628455376816 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r294 col / rDen col % 65536) + 1200503088471764275234158 * (r789 col / rDen col % 65536) + 1209902147965221846961838 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r304 col / rDen col % 65536) + 1170769808158651561086042 * (r799 col / rDen col % 65536) + 1007107674334792262338322 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r314 col / rDen col % 65536) + 1362822914490840747093660 * (r809 col / rDen col % 65536) + 1239120248638594325495644 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r324 col / rDen col % 65536) + 1209897353034357137859006 * (r819 col / rDen col % 65536) + 1179163496935857042567256 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r334 col / rDen col % 65536) + 1272366623557335801262336 * (r829 col / rDen col % 65536) + 1157219508415976986984576 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r344 col / rDen col % 65536) + 1210747914771664614526432 * (r839 col / rDen col % 65536) + 1203566952818207784735136 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r354 col / rDen col % 65536) + 1087110309968374403108964 * (r849 col / rDen col % 65536) + 1320005466769271804585951 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r364 col / rDen col % 65536) + 1096596995620592935489789 * (r859 col / rDen col % 65536) + 1132166593478396680239968 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r374 col / rDen col % 65536) + 1209194580373696160235475 * (r869 col / rDen col % 65536) + 1197769737937346193306553 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r384 col / rDen col % 65536) + 1291832940394139497217035 * (r879 col / rDen col % 65536) + 1151548262877525453241648 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r394 col / rDen col % 65536) + 1120307083374721938297232 * (r889 col / rDen col % 65536) + 1090563869378946052037200 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r404 col / rDen col % 65536) + 1176555204221549526721696 * (r899 col / rDen col % 65536) + 1362416920976366567625304 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r414 col / rDen col % 65536) + 1222589847607253822135189 * (r909 col / rDen col % 65536) + 1205218400727677330758837 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r424 col / rDen col % 65536) + 1219731560188309379178076 * (r919 col / rDen col % 65536) + 1210748281625019533042998 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r434 col / rDen col % 65536) + 1108364911396856651684661 * (r929 col / rDen col % 65536) + 1236974252129170761480166 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r444 col / rDen col % 65536) + 1261874020675950221883717 * (r939 col / rDen col % 65536) + 1188255334061157386328879 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r454 col / rDen col % 65536) + 1345953054279099606894667 * (r949 col / rDen col % 65536) + 990208717381471641479087 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r464 col / rDen col % 65536) + 1049988148463762265528378 * (r959 col / rDen col % 65536) + 1181294287748214212982884 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r474 col / rDen col % 65536) + 1314992903241344825003280 * (r969 col / rDen col % 65536) + 1415765614087866205543640 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r484 col / rDen col % 65536) + 1101698743464978415523680 * (r979 col / rDen col % 65536) + 1175176029516342052405504 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 175996896617659863087032072 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_498 (col : Nat) : specialized498 col = jrNat 498 col := by
  rfl

def alphaSpecial498 (b : Nat) : Nat :=
  sumNat (fun j => (specialized498 (20*b+j) - if 498 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_498 (b : Nat) : alphaPart 498 b = alphaSpecial498 b := by
  unfold alphaPart alphaSpecial498
  simp only [specialized_correct_498]

theorem alpha_part_498_0 : alphaPart 498 0 = 4111382241045082616256054 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_1 : alphaPart 498 1 = 5408600063818734180291071 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_2 : alphaPart 498 2 = 4431056228405228237943271 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_3 : alphaPart 498 3 = 5849145038323033214750460 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_4 : alphaPart 498 4 = 4667372700722480371036678 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_5 : alphaPart 498 5 = 2697618558610090889846293 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_6 : alphaPart 498 6 = 6909451820313672795776271 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_7 : alphaPart 498 7 = 6349408494353616460427890 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_8 : alphaPart 498 8 = 5772886983943699828008823 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_9 : alphaPart 498 9 = 4400528862943643632210637 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_10 : alphaPart 498 10 = 5053744085849911817902414 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_11 : alphaPart 498 11 = 4439054372614810707426032 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_12 : alphaPart 498 12 = 4124857063084220699681719 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_13 : alphaPart 498 13 = 5165777302489236077607700 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_14 : alphaPart 498 14 = 5764743094175559580274813 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_15 : alphaPart 498 15 = 4079343409350123144606573 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_16 : alphaPart 498 16 = 4034824866673072575606323 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_17 : alphaPart 498 17 = 7461616023380604938274687 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_18 : alphaPart 498 18 = 6264353457950686362076931 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_19 : alphaPart 498 19 = 4584516595230114231104801 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_20 : alphaPart 498 20 = 5783777600830445377615112 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_21 : alphaPart 498 21 = 5118552212054973563900979 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_22 : alphaPart 498 22 = 5613771430526232507220574 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_23 : alphaPart 498 23 = 4844445685019423043675486 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_24 : alphaPart 498 24 = 4411358062216809534649836 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_25 : alphaPart 498 25 = 6494436838783357086022281 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_26 : alphaPart 498 26 = 4518009353677285187583471 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_27 : alphaPart 498 27 = 4755292323574493739836834 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_28 : alphaPart 498 28 = 4657859987678680803723333 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_29 : alphaPart 498 29 = 6336607005447651790384258 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_30 : alphaPart 498 30 = 4190812295278128688453750 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_31 : alphaPart 498 31 = 4458999155352105629613322 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_32 : alphaPart 498 32 = 5129662494335249936108800 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_33 : alphaPart 498 33 = 5459513345251867078897677 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_34 : alphaPart 498 34 = 3672636257498428040307144 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_35 : alphaPart 498 35 = 4661878828075521150332161 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_36 : alphaPart 498 36 = 6194871417326392609398438 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_37 : alphaPart 498 37 = 5835272024615448261418977 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_38 : alphaPart 498 38 = 5191538343847684988137851 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_39 : alphaPart 498 39 = 4247231880760965846087581 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_40 : alphaPart 498 40 = 4540533250308321116111353 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_41 : alphaPart 498 41 = 6684456627438182335186500 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_42 : alphaPart 498 42 = 4261725504036924485749738 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_43 : alphaPart 498 43 = 5162850009468124656818774 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_44 : alphaPart 498 44 = 5618375676569700799062942 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_45 : alphaPart 498 45 = 4356797342933362728701861 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_46 : alphaPart 498 46 = 4378887610635501413321296 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_47 : alphaPart 498 47 = 5768702588212637251198427 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_48 : alphaPart 498 48 = 4864504841501082615748831 := by
  rw [alpha_special_eq_498]
  decide +kernel
theorem alpha_part_498_49 : alphaPart 498 49 = 4981058597517909557820374 := by
  rw [alpha_special_eq_498]
  decide +kernel

def alphaValues498 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4111382241045082616256054 else (if b < 2 then 5408600063818734180291071 else 4431056228405228237943271)) else (if b < 4 then 5849145038323033214750460 else (if b < 5 then 4667372700722480371036678 else 2697618558610090889846293))) else (if b < 9 then (if b < 7 then 6909451820313672795776271 else (if b < 8 then 6349408494353616460427890 else 5772886983943699828008823)) else (if b < 10 then 4400528862943643632210637 else (if b < 11 then 5053744085849911817902414 else 4439054372614810707426032)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4124857063084220699681719 else (if b < 14 then 5165777302489236077607700 else 5764743094175559580274813)) else (if b < 16 then 4079343409350123144606573 else (if b < 17 then 4034824866673072575606323 else 7461616023380604938274687))) else (if b < 21 then (if b < 19 then 6264353457950686362076931 else (if b < 20 then 4584516595230114231104801 else 5783777600830445377615112)) else (if b < 23 then (if b < 22 then 5118552212054973563900979 else 5613771430526232507220574) else (if b < 24 then 4844445685019423043675486 else 4411358062216809534649836))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6494436838783357086022281 else (if b < 27 then 4518009353677285187583471 else 4755292323574493739836834)) else (if b < 29 then 4657859987678680803723333 else (if b < 30 then 6336607005447651790384258 else 4190812295278128688453750))) else (if b < 34 then (if b < 32 then 4458999155352105629613322 else (if b < 33 then 5129662494335249936108800 else 5459513345251867078897677)) else (if b < 35 then 3672636257498428040307144 else (if b < 36 then 4661878828075521150332161 else 6194871417326392609398438)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5835272024615448261418977 else (if b < 39 then 5191538343847684988137851 else 4247231880760965846087581)) else (if b < 41 then 4540533250308321116111353 else (if b < 42 then 6684456627438182335186500 else 4261725504036924485749738))) else (if b < 46 then (if b < 44 then 5162850009468124656818774 else (if b < 45 then 5618375676569700799062942 else 4356797342933362728701861)) else (if b < 48 then (if b < 47 then 4378887610635501413321296 else 5768702588212637251198427) else (if b < 49 then 4864504841501082615748831 else 4981058597517909557820374))))))

theorem alpha_row_498 : alphaRow 498 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 498 380000000000000000000000000 alphaValues498
  · intro b
    fin_cases b
    · exact alpha_part_498_0
    · exact alpha_part_498_1
    · exact alpha_part_498_2
    · exact alpha_part_498_3
    · exact alpha_part_498_4
    · exact alpha_part_498_5
    · exact alpha_part_498_6
    · exact alpha_part_498_7
    · exact alpha_part_498_8
    · exact alpha_part_498_9
    · exact alpha_part_498_10
    · exact alpha_part_498_11
    · exact alpha_part_498_12
    · exact alpha_part_498_13
    · exact alpha_part_498_14
    · exact alpha_part_498_15
    · exact alpha_part_498_16
    · exact alpha_part_498_17
    · exact alpha_part_498_18
    · exact alpha_part_498_19
    · exact alpha_part_498_20
    · exact alpha_part_498_21
    · exact alpha_part_498_22
    · exact alpha_part_498_23
    · exact alpha_part_498_24
    · exact alpha_part_498_25
    · exact alpha_part_498_26
    · exact alpha_part_498_27
    · exact alpha_part_498_28
    · exact alpha_part_498_29
    · exact alpha_part_498_30
    · exact alpha_part_498_31
    · exact alpha_part_498_32
    · exact alpha_part_498_33
    · exact alpha_part_498_34
    · exact alpha_part_498_35
    · exact alpha_part_498_36
    · exact alpha_part_498_37
    · exact alpha_part_498_38
    · exact alpha_part_498_39
    · exact alpha_part_498_40
    · exact alpha_part_498_41
    · exact alpha_part_498_42
    · exact alpha_part_498_43
    · exact alpha_part_498_44
    · exact alpha_part_498_45
    · exact alpha_part_498_46
    · exact alpha_part_498_47
    · exact alpha_part_498_48
    · exact alpha_part_498_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
