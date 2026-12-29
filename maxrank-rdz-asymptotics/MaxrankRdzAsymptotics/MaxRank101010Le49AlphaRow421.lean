module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized421 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246998119414597998441372 * (r4 col / rDen col % 65536) + 1067531162042552774945516 * (r492 col / rDen col % 65536) + 1198760419281907261189261 * (r981 col / rDen col % 65536))) + (1112446619066968333889776 * (r14 col / rDen col % 65536) + 1133913917395287750873316 * (r502 col / rDen col % 65536) + 1430178082903675854604636 * (r991 col / rDen col % 65536))) + (1364305826122236328828996 * (r24 col / rDen col % 65536) + 1127951725072110830546248 * (r512 col / rDen col % 65536) + 1111767416225206027541536 * (r1001 col / rDen col % 65536))) + (1254080697576717395549271 * (r34 col / rDen col % 65536) + 1334427213114437715517301 * (r522 col / rDen col % 65536) + 1229117614099025401788051 * (r1011 col / rDen col % 65536))) + (1289554931302499924827276 * (r44 col / rDen col % 65536) + 1142414084427585640303867 * (r532 col / rDen col % 65536) + 1194725134250906766550276 * (r1021 col / rDen col % 65536))) + (1176620524588874528379382 * (r54 col / rDen col % 65536) + 1225548217976207864952478 * (r542 col / rDen col % 65536) + 1114943141527446855941533 * (r1031 col / rDen col % 65536))) + (1379721677857624686046311 * (r64 col / rDen col % 65536) + 1355194644750141571468516 * (r552 col / rDen col % 65536) + 1274249820841200814018972 * (r1041 col / rDen col % 65536))) + (1225999751272412520900541 * (r74 col / rDen col % 65536) + 1207404315258789237907219 * (r562 col / rDen col % 65536) + 1207761884272601893394671 * (r1051 col / rDen col % 65536))) + (1163844892205464700233648 * (r84 col / rDen col % 65536) + 1140712376993219481064475 * (r572 col / rDen col % 65536) + 1217209728892520021622544 * (r1061 col / rDen col % 65536))) + (1211827990953355800840517 * (r94 col / rDen col % 65536) + 1226617632368618270502358 * (r582 col / rDen col % 65536) + 1247399838072707607209038 * (r1071 col / rDen col % 65536))) + (1119595141080205488967486 * (r104 col / rDen col % 65536) + 1315831532681227607636984 * (r592 col / rDen col % 65536) + 1057338762819082442263696 * (r1081 col / rDen col % 65536))) + (1217846070428641523270704 * (r114 col / rDen col % 65536) + 1223391596816675990679252 * (r602 col / rDen col % 65536) + 1222085424184801445583808 * (r1091 col / rDen col % 65536))) + (947881731282288200298821 * (r124 col / rDen col % 65536) + 981792229078380432520931 * (r612 col / rDen col % 65536) + 1383220192599421137518135 * (r1101 col / rDen col % 65536))) + (1204346040986135682756776 * (r134 col / rDen col % 65536) + 1170077906482646652088987 * (r622 col / rDen col % 65536) + 1232769635033069344891576 * (r1111 col / rDen col % 65536))) + (1214813244149813492877472 * (r144 col / rDen col % 65536) + 1212287622549370753661176 * (r632 col / rDen col % 65536) + 1351774429924708498976176 * (r1121 col / rDen col % 65536))) + (1181543048622393245029315 * (r154 col / rDen col % 65536) + 1195064694123495632988170 * (r642 col / rDen col % 65536) + 1269890270899055547893470 * (r1131 col / rDen col % 65536))) + (1121886320161349859611526 * (r164 col / rDen col % 65536) + 1227721345454829489241976 * (r652 col / rDen col % 65536) + 1194452072637431512258644 * (r1141 col / rDen col % 65536))) + (1048327643147615704049243 * (r174 col / rDen col % 65536) + 1399675854121666788244366 * (r662 col / rDen col % 65536) + 1116288900432732199951306 * (r1151 col / rDen col % 65536))) + (1104916679196043338016452 * (r184 col / rDen col % 65536) + 1219862108842829664915856 * (r672 col / rDen col % 65536) + 1172221905647706063337156 * (r1161 col / rDen col % 65536))) + (1348511444085212323072576 * (r194 col / rDen col % 65536) + 1017102411872678826586176 * (r682 col / rDen col % 65536) + 1007820753655803335103376 * (r1171 col / rDen col % 65536))) + (1219645608780790477624938 * (r204 col / rDen col % 65536) + 1218809130192965957400480 * (r692 col / rDen col % 65536) + 1214636649793841606382608 * (r1181 col / rDen col % 65536))) + (1146352756961914568504896 * (r214 col / rDen col % 65536) + 1309771401692849034711872 * (r702 col / rDen col % 65536) + 1015526372600458283678356 * (r1191 col / rDen col % 65536))) + (1041878877135795698597378 * (r224 col / rDen col % 65536) + 1238607197623908786811172 * (r712 col / rDen col % 65536) + 1178692045058973444079154 * (r1201 col / rDen col % 65536))) + (1274416772066189854681624 * (r234 col / rDen col % 65536) + 1181336235648839633423644 * (r722 col / rDen col % 65536) + 1062259024950795138898010 * (r1211 col / rDen col % 65536))) + (1029342669686285851866721 * (r244 col / rDen col % 65536) + 1165262842435242838069111 * (r732 col / rDen col % 65536) + 1276252119101422768578239 * (r1221 col / rDen col % 65536))) + (1138376897963645078588361 * (r254 col / rDen col % 65536) + 1191941191164742517000611 * (r742 col / rDen col % 65536) + 1228873652621806296521707 * (r1231 col / rDen col % 65536))) + (1209462192185845652724800 * (r264 col / rDen col % 65536) + 1203026191295893461504256 * (r752 col / rDen col % 65536) + 1206728211077835919583296 * (r1241 col / rDen col % 65536))) + (1223443002398575844842177 * (r274 col / rDen col % 65536) + 1217094071026671743288373 * (r762 col / rDen col % 65536) + 1422046951227109869007909 * (r1251 col / rDen col % 65536))) + (1214169416764044685250842 * (r284 col / rDen col % 65536) + 1204074619054250907095216 * (r772 col / rDen col % 65536) + 925490923730111285000416 * (r1261 col / rDen col % 65536))) + (1210989050598273024361476 * (r294 col / rDen col % 65536) + 1210282892880395742584936 * (r782 col / rDen col % 65536) + 1209345531455001747797706 * (r1271 col / rDen col % 65536))) + (1251915688956248452816142 * (r304 col / rDen col % 65536) + 1135794550249178067563492 * (r792 col / rDen col % 65536) + 1073902918645647741662510 * (r1281 col / rDen col % 65536))) + (1229609018503899690664277 * (r314 col / rDen col % 65536) + 1191163363819769417655468 * (r802 col / rDen col % 65536) + 1093960211235219587170524 * (r1291 col / rDen col % 65536))) + (1354851760211972894541583 * (r324 col / rDen col % 65536) + 1114074477940521240585586 * (r812 col / rDen col % 65536) + 1144095998728655990901806 * (r1301 col / rDen col % 65536))) + (1151619926369318247828872 * (r334 col / rDen col % 65536) + 1299463675853489264550016 * (r822 col / rDen col % 65536) + 1171620041600680873255936 * (r1311 col / rDen col % 65536))) + (1208303516278088319671602 * (r344 col / rDen col % 65536) + 1222724858906178519945664 * (r832 col / rDen col % 65536) + 1208847396557790005318368 * (r1321 col / rDen col % 65536))) + (1204157593912727669323828 * (r354 col / rDen col % 65536) + 1212936154885301002019218 * (r842 col / rDen col % 65536) + 1150577334547621107743722 * (r1331 col / rDen col % 65536))) + (1111955217127445289226208 * (r364 col / rDen col % 65536) + 1327997537963981480482862 * (r852 col / rDen col % 65536) + 1103727541950996511274384 * (r1341 col / rDen col % 65536))) + (1246052505546458260004560 * (r374 col / rDen col % 65536) + 1219316340046526139055315 * (r862 col / rDen col % 65536) + 1251727630752530852287600 * (r1351 col / rDen col % 65536))) + (1209098197782951376170046 * (r384 col / rDen col % 65536) + 1215761981381078230947466 * (r872 col / rDen col % 65536) + 1219232667763360186832323 * (r1361 col / rDen col % 65536))) + (1214027616492507762961720 * (r394 col / rDen col % 65536) + 1177669509079926088172992 * (r882 col / rDen col % 65536) + 1117687096968298474216480 * (r1371 col / rDen col % 65536))) + (1278880232579677754813149 * (r404 col / rDen col % 65536) + 1065044200674339672291634 * (r892 col / rDen col % 65536) + 1176594289434267030119242 * (r1381 col / rDen col % 65536))) + (1252865648112300263221574 * (r414 col / rDen col % 65536) + 1168162298181037300462875 * (r902 col / rDen col % 65536) + 1172294052171356621754354 * (r1391 col / rDen col % 65536))) + (1156331799869683126485952 * (r424 col / rDen col % 65536) + 1245399993983175547308498 * (r912 col / rDen col % 65536) + 1137215290957057437889408 * (r1401 col / rDen col % 65536))) + (1085738870659454005093826 * (r434 col / rDen col % 65536) + 1253648587608648537353906 * (r922 col / rDen col % 65536) + 1123546141846257806294801 * (r1411 col / rDen col % 65536))) + (1241337134988675476502832 * (r444 col / rDen col % 65536) + 1147901684938985516312685 * (r932 col / rDen col % 65536) + 1199022026835196436574832 * (r1421 col / rDen col % 65536))) + (1210079279178058763216128 * (r454 col / rDen col % 65536) + 1238024138897148121162315 * (r942 col / rDen col % 65536) + 1218085650715948140775168 * (r1431 col / rDen col % 65536))) + (1208852048999839502953347 * (r464 col / rDen col % 65536) + 1207703786042386202762394 * (r952 col / rDen col % 65536) + 1218666836500483871159438 * (r1441 col / rDen col % 65536))) + (1210814120585491286303924 * (r474 col / rDen col % 65536) + 1244629422231350072815008 * (r962 col / rDen col % 65536) + 1214833300985214260306952 * (r1451 col / rDen col % 65536))) + (1237556670111652134904496 * (r484 col / rDen col % 65536) + 1256917694866942273954240 * (r972 col / rDen col % 65536) + 1240395595724748527669056 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 175926114040036436237943379 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_421 (col : Nat) : specialized421 col = jrNat 421 col := by
  rfl

def alphaSpecial421 (b : Nat) : Nat :=
  sumNat (fun j => (specialized421 (20*b+j) - if 421 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_421 (b : Nat) : alphaPart 421 b = alphaSpecial421 b := by
  unfold alphaPart alphaSpecial421
  simp only [specialized_correct_421]

theorem alpha_part_421_0 : alphaPart 421 0 = 4884519106809360085867422 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_1 : alphaPart 421 1 = 4374529599810440774611876 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_2 : alphaPart 421 2 = 4242873610982666481789206 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_3 : alphaPart 421 3 = 5451997035022227717732867 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_4 : alphaPart 421 4 = 4220996053393691803722954 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_5 : alphaPart 421 5 = 4929767262554000679795044 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_6 : alphaPart 421 6 = 4972741526433472130055412 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_7 : alphaPart 421 7 = 4658080552132212016292486 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_8 : alphaPart 421 8 = 3912260919255500185540985 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_9 : alphaPart 421 9 = 5537886407924874348673554 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_10 : alphaPart 421 10 = 5730032245449644600458266 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_11 : alphaPart 421 11 = 4539570036265638037232146 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_12 : alphaPart 421 12 = 3003055296149057730982333 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_13 : alphaPart 421 13 = 6339269221957451271216746 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_14 : alphaPart 421 14 = 4720839344358622788088904 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_15 : alphaPart 421 15 = 5010984796839875531658137 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_16 : alphaPart 421 16 = 4969163255205577582177116 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_17 : alphaPart 421 17 = 5649417887962557087173898 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_18 : alphaPart 421 18 = 6414784815421873625180988 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_19 : alphaPart 421 19 = 5107125989851077921084807 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_20 : alphaPart 421 20 = 5360491348251854656562607 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_21 : alphaPart 421 21 = 3933000984721062971146659 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_22 : alphaPart 421 22 = 4535796897423841361262343 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_23 : alphaPart 421 23 = 4810226181872236318579073 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_24 : alphaPart 421 24 = 3786177574512266518512954 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_25 : alphaPart 421 25 = 6085787163050787972130603 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_26 : alphaPart 421 26 = 5035902336159198112438265 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_27 : alphaPart 421 27 = 4308651346228204642639233 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_28 : alphaPart 421 28 = 4173477051054577130111933 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_29 : alphaPart 421 29 = 4435812933962481609671592 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_30 : alphaPart 421 30 = 5519916942461492789745951 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_31 : alphaPart 421 31 = 5851441558931605016941389 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_32 : alphaPart 421 32 = 4871857030915391561925355 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_33 : alphaPart 421 33 = 4710821749922538281277913 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_34 : alphaPart 421 34 = 5583030713156665288839353 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_35 : alphaPart 421 35 = 5198277811597669764207019 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_36 : alphaPart 421 36 = 4200935890398705192406587 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_37 : alphaPart 421 37 = 5231728799117652426885014 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_38 : alphaPart 421 38 = 4811394564042022474780863 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_39 : alphaPart 421 39 = 5081042950882059027526560 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_40 : alphaPart 421 40 = 4834401396493661292672340 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_41 : alphaPart 421 41 = 4345360050541961766565010 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_42 : alphaPart 421 42 = 5877253347021124707157052 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_43 : alphaPart 421 43 = 4918135909014265559302821 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_44 : alphaPart 421 44 = 4756731437049009767177637 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_45 : alphaPart 421 45 = 5258675545218325336512281 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_46 : alphaPart 421 46 = 5820783771129370194305287 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_47 : alphaPart 421 47 = 4274229786470607281414693 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_48 : alphaPart 421 48 = 3787845117090461260346442 := by
  rw [alpha_special_eq_421]
  decide +kernel
theorem alpha_part_421_49 : alphaPart 421 49 = 5360457611994495427632994 := by
  rw [alpha_special_eq_421]
  decide +kernel

def alphaValues421 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4884519106809360085867422 else (if b < 2 then 4374529599810440774611876 else 4242873610982666481789206)) else (if b < 4 then 5451997035022227717732867 else (if b < 5 then 4220996053393691803722954 else 4929767262554000679795044))) else (if b < 9 then (if b < 7 then 4972741526433472130055412 else (if b < 8 then 4658080552132212016292486 else 3912260919255500185540985)) else (if b < 10 then 5537886407924874348673554 else (if b < 11 then 5730032245449644600458266 else 4539570036265638037232146)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3003055296149057730982333 else (if b < 14 then 6339269221957451271216746 else 4720839344358622788088904)) else (if b < 16 then 5010984796839875531658137 else (if b < 17 then 4969163255205577582177116 else 5649417887962557087173898))) else (if b < 21 then (if b < 19 then 6414784815421873625180988 else (if b < 20 then 5107125989851077921084807 else 5360491348251854656562607)) else (if b < 23 then (if b < 22 then 3933000984721062971146659 else 4535796897423841361262343) else (if b < 24 then 4810226181872236318579073 else 3786177574512266518512954))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6085787163050787972130603 else (if b < 27 then 5035902336159198112438265 else 4308651346228204642639233)) else (if b < 29 then 4173477051054577130111933 else (if b < 30 then 4435812933962481609671592 else 5519916942461492789745951))) else (if b < 34 then (if b < 32 then 5851441558931605016941389 else (if b < 33 then 4871857030915391561925355 else 4710821749922538281277913)) else (if b < 35 then 5583030713156665288839353 else (if b < 36 then 5198277811597669764207019 else 4200935890398705192406587)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5231728799117652426885014 else (if b < 39 then 4811394564042022474780863 else 5081042950882059027526560)) else (if b < 41 then 4834401396493661292672340 else (if b < 42 then 4345360050541961766565010 else 5877253347021124707157052))) else (if b < 46 then (if b < 44 then 4918135909014265559302821 else (if b < 45 then 4756731437049009767177637 else 5258675545218325336512281)) else (if b < 48 then (if b < 47 then 5820783771129370194305287 else 4274229786470607281414693) else (if b < 49 then 3787845117090461260346442 else 5360457611994495427632994))))))

theorem alpha_row_421 : alphaRow 421 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 421 380000000000000000000000000 alphaValues421
  · intro b
    fin_cases b
    · exact alpha_part_421_0
    · exact alpha_part_421_1
    · exact alpha_part_421_2
    · exact alpha_part_421_3
    · exact alpha_part_421_4
    · exact alpha_part_421_5
    · exact alpha_part_421_6
    · exact alpha_part_421_7
    · exact alpha_part_421_8
    · exact alpha_part_421_9
    · exact alpha_part_421_10
    · exact alpha_part_421_11
    · exact alpha_part_421_12
    · exact alpha_part_421_13
    · exact alpha_part_421_14
    · exact alpha_part_421_15
    · exact alpha_part_421_16
    · exact alpha_part_421_17
    · exact alpha_part_421_18
    · exact alpha_part_421_19
    · exact alpha_part_421_20
    · exact alpha_part_421_21
    · exact alpha_part_421_22
    · exact alpha_part_421_23
    · exact alpha_part_421_24
    · exact alpha_part_421_25
    · exact alpha_part_421_26
    · exact alpha_part_421_27
    · exact alpha_part_421_28
    · exact alpha_part_421_29
    · exact alpha_part_421_30
    · exact alpha_part_421_31
    · exact alpha_part_421_32
    · exact alpha_part_421_33
    · exact alpha_part_421_34
    · exact alpha_part_421_35
    · exact alpha_part_421_36
    · exact alpha_part_421_37
    · exact alpha_part_421_38
    · exact alpha_part_421_39
    · exact alpha_part_421_40
    · exact alpha_part_421_41
    · exact alpha_part_421_42
    · exact alpha_part_421_43
    · exact alpha_part_421_44
    · exact alpha_part_421_45
    · exact alpha_part_421_46
    · exact alpha_part_421_47
    · exact alpha_part_421_48
    · exact alpha_part_421_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
