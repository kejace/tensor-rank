module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized239 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198279604458046323097907 * (r2 col / rDen col % 65536) + 1293424828755848622186813 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r989 col / rDen col % 65536))) + (1380426930791857906377866 * (r12 col / rDen col % 65536) + 1124830452790224406631346 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r999 col / rDen col % 65536))) + (1240034558863149947699241 * (r22 col / rDen col % 65536) + 1193053297509978822693911 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1009 col / rDen col % 65536))) + (1325774085969388251299788 * (r32 col / rDen col % 65536) + 1407786348384499409446701 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1019 col / rDen col % 65536))) + (1109178203744325108101548 * (r42 col / rDen col % 65536) + 1163307882130562969384156 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1029 col / rDen col % 65536))) + (1205624099861923795592854 * (r52 col / rDen col % 65536) + 1352036083060959089490670 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1039 col / rDen col % 65536))) + (1245594643317426764784530 * (r62 col / rDen col % 65536) + 1209556553156190184682460 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1049 col / rDen col % 65536))) + (1167704233349935575945685 * (r72 col / rDen col % 65536) + 1261240970513369058711202 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1059 col / rDen col % 65536))) + (1247301343159463059835056 * (r82 col / rDen col % 65536) + 1395968768701542105114464 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1069 col / rDen col % 65536))) + (1255848980300355997385226 * (r92 col / rDen col % 65536) + 1197241195795637367360486 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1079 col / rDen col % 65536))) + (1212118109776247225867540 * (r102 col / rDen col % 65536) + 1198915779632389105838354 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1089 col / rDen col % 65536))) + (1181138388071519851638156 * (r112 col / rDen col % 65536) + 1198680502620271579491656 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1099 col / rDen col % 65536))) + (1150106839242689149252140 * (r122 col / rDen col % 65536) + 1162819323947982112773712 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1109 col / rDen col % 65536))) + (1193431822874572518679360 * (r132 col / rDen col % 65536) + 1199049543652274515026406 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1119 col / rDen col % 65536))) + (1302815726760452777497126 * (r142 col / rDen col % 65536) + 1219418754377393674792426 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1129 col / rDen col % 65536))) + (1215791236801770740097760 * (r152 col / rDen col % 65536) + 1202398221956570339502304 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1139 col / rDen col % 65536))) + (1325154122529495180421510 * (r162 col / rDen col % 65536) + 1341731633754578888763968 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1149 col / rDen col % 65536))) + (1193422001772334421950768 * (r172 col / rDen col % 65536) + 1245412192053805970708640 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1159 col / rDen col % 65536))) + (1214150958484730524980211 * (r182 col / rDen col % 65536) + 1200503108095167570365356 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1169 col / rDen col % 65536))) + (1046991448540041007196344 * (r192 col / rDen col % 65536) + 1273365053677056557506720 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1179 col / rDen col % 65536))) + (1210529941935354579167545 * (r202 col / rDen col % 65536) + 1197404158578278849381590 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1189 col / rDen col % 65536))) + (1194832420242477607393928 * (r212 col / rDen col % 65536) + 1331155919641534450774427 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1199 col / rDen col % 65536))) + (1402620182555273471689750 * (r222 col / rDen col % 65536) + 1401548915054066497985908 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1209 col / rDen col % 65536))) + (1406079326599590720946538 * (r232 col / rDen col % 65536) + 1085139837926610433504468 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1219 col / rDen col % 65536))) + (1369977706293183569905624 * (r242 col / rDen col % 65536) + 1098298864147203449200342 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1229 col / rDen col % 65536))) + (1227819506473628958055484 * (r252 col / rDen col % 65536) + 1220237429811203847932172 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1239 col / rDen col % 65536))) + (1114647725598430688431222 * (r262 col / rDen col % 65536) + 976967433884225254065955 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1249 col / rDen col % 65536))) + (963146650465742487990260 * (r272 col / rDen col % 65536) + 1231774711129304551457555 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1259 col / rDen col % 65536))) + (1217967853012017086572072 * (r282 col / rDen col % 65536) + 1187422802530941831641749 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1269 col / rDen col % 65536))) + (1212900795606885681225094 * (r292 col / rDen col % 65536) + 1215044833425406552825750 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1279 col / rDen col % 65536))) + (1012808107859609932243465 * (r302 col / rDen col % 65536) + 1298550537034820336238403 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1289 col / rDen col % 65536))) + (1209933730413532415964740 * (r312 col / rDen col % 65536) + 1324297596742129248644164 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1299 col / rDen col % 65536))) + (1146889889800262940542764 * (r322 col / rDen col % 65536) + 1114589713562618016441958 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1309 col / rDen col % 65536))) + (1214031757522033570624933 * (r332 col / rDen col % 65536) + 1362957315177208804479228 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1319 col / rDen col % 65536))) + (1187556321993174669261643 * (r342 col / rDen col % 65536) + 1387422285530007094546432 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1329 col / rDen col % 65536))) + (1391053821239972019208222 * (r352 col / rDen col % 65536) + 1156405860400714898413444 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1339 col / rDen col % 65536))) + (1348369961494384049515680 * (r362 col / rDen col % 65536) + 1236172120233666828248560 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1349 col / rDen col % 65536))) + (1203608412906424722701656 * (r372 col / rDen col % 65536) + 1202289049078647846683792 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1359 col / rDen col % 65536))) + (1133331999241240639592302 * (r382 col / rDen col % 65536) + 1101209653571686745714530 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1369 col / rDen col % 65536))) + (1251167220038924982895604 * (r392 col / rDen col % 65536) + 1272815908377914731079956 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1379 col / rDen col % 65536))) + (1236062783399001349941868 * (r402 col / rDen col % 65536) + 1208811023247582240838672 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1389 col / rDen col % 65536))) + (1255911996424243755991281 * (r412 col / rDen col % 65536) + 1033773671945806543622424 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1399 col / rDen col % 65536))) + (1200925864831015970428051 * (r422 col / rDen col % 65536) + 1244084494327175878939426 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1409 col / rDen col % 65536))) + (1176895365404691831808498 * (r432 col / rDen col % 65536) + 1236339873169097203128943 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1419 col / rDen col % 65536))) + (1066703224881100738453024 * (r442 col / rDen col % 65536) + 1183642842997697699097568 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1429 col / rDen col % 65536))) + (1305033855454990787507854 * (r452 col / rDen col % 65536) + 1362383334635216481442086 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1439 col / rDen col % 65536))) + (1180802094119226533374288 * (r462 col / rDen col % 65536) + 1195359184293993457668272 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1449 col / rDen col % 65536))) + (1245018276517586862931401 * (r472 col / rDen col % 65536) + 1155019232057689650784126 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1459 col / rDen col % 65536))) + (1203261178791338496726139 * (r482 col / rDen col % 65536) + 1210817946847612415654164 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179402545960915032669823888 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_239 (col : Nat) : specialized239 col = jrNat 239 col := by
  rfl

def alphaSpecial239 (b : Nat) : Nat :=
  sumNat (fun j => (specialized239 (20*b+j) - if 239 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_239 (b : Nat) : alphaPart 239 b = alphaSpecial239 b := by
  unfold alphaPart alphaSpecial239
  simp only [specialized_correct_239]

theorem alpha_part_239_0 : alphaPart 239 0 = 4595142107001260007846225 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_1 : alphaPart 239 1 = 4497762062654951238742205 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_2 : alphaPart 239 2 = 6790793624801025814636425 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_3 : alphaPart 239 3 = 5863476847484109138680554 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_4 : alphaPart 239 4 = 4795223709056577613198465 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_5 : alphaPart 239 5 = 4208524254823391453511503 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_6 : alphaPart 239 6 = 4485086978077870365701805 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_7 : alphaPart 239 7 = 4714066649536675628653066 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_8 : alphaPart 239 8 = 5092965277507117994018523 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_9 : alphaPart 239 9 = 5370696373844395304430757 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_10 : alphaPart 239 10 = 4334785015715329626252559 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_11 : alphaPart 239 11 = 4740848017108392391856250 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_12 : alphaPart 239 12 = 3770839228506551151931907 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_13 : alphaPart 239 13 = 4044547961844857817095265 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_14 : alphaPart 239 14 = 4919901780410175633993620 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_15 : alphaPart 239 15 = 4377364454181950006504968 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_16 : alphaPart 239 16 = 4979019939993325069751253 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_17 : alphaPart 239 17 = 5394686474846714171413453 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_18 : alphaPart 239 18 = 5245559166643865047588083 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_19 : alphaPart 239 19 = 4930441056622133656601529 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_20 : alphaPart 239 20 = 3487894688859570561864298 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_21 : alphaPart 239 21 = 5704300470673577275152348 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_22 : alphaPart 239 22 = 4798241463429333586410569 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_23 : alphaPart 239 23 = 4778133124444097510694194 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_24 : alphaPart 239 24 = 4948031920269317670607920 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_25 : alphaPart 239 25 = 5445040286000233867406920 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_26 : alphaPart 239 26 = 5214112901638022543419859 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_27 : alphaPart 239 27 = 6394647825650957781717887 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_28 : alphaPart 239 28 = 5992723120823034288511438 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_29 : alphaPart 239 29 = 5278769771973849208377684 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_30 : alphaPart 239 30 = 3933171868090797784309107 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_31 : alphaPart 239 31 = 5754462599364444431882734 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_32 : alphaPart 239 32 = 6313256416989458800725412 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_33 : alphaPart 239 33 = 5095392278653636665754648 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_34 : alphaPart 239 34 = 5169018845463163732936731 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_35 : alphaPart 239 35 = 4200777092553720839427458 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_36 : alphaPart 239 36 = 3392026778111659495131719 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_37 : alphaPart 239 37 = 6275054457245385781142002 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_38 : alphaPart 239 38 = 4069656146357269369551144 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_39 : alphaPart 239 39 = 4268526088551534275270814 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_40 : alphaPart 239 40 = 5629306226627086896600204 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_41 : alphaPart 239 41 = 5341798474505459505994081 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_42 : alphaPart 239 42 = 5563829775133899558496526 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_43 : alphaPart 239 43 = 4734493758171541080669803 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_44 : alphaPart 239 44 = 3980663236393948800606369 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_45 : alphaPart 239 45 = 6228613330361409410556194 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_46 : alphaPart 239 46 = 4747389930333750409404861 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_47 : alphaPart 239 47 = 4179574137360021528881723 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_48 : alphaPart 239 48 = 5447193424351657155001418 := by
  rw [alpha_special_eq_239]
  decide +kernel
theorem alpha_part_239_49 : alphaPart 239 49 = 3840962992373973116865667 := by
  rw [alpha_special_eq_239]
  decide +kernel

def alphaValues239 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4595142107001260007846225 else (if b < 2 then 4497762062654951238742205 else 6790793624801025814636425)) else (if b < 4 then 5863476847484109138680554 else (if b < 5 then 4795223709056577613198465 else 4208524254823391453511503))) else (if b < 9 then (if b < 7 then 4485086978077870365701805 else (if b < 8 then 4714066649536675628653066 else 5092965277507117994018523)) else (if b < 10 then 5370696373844395304430757 else (if b < 11 then 4334785015715329626252559 else 4740848017108392391856250)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3770839228506551151931907 else (if b < 14 then 4044547961844857817095265 else 4919901780410175633993620)) else (if b < 16 then 4377364454181950006504968 else (if b < 17 then 4979019939993325069751253 else 5394686474846714171413453))) else (if b < 21 then (if b < 19 then 5245559166643865047588083 else (if b < 20 then 4930441056622133656601529 else 3487894688859570561864298)) else (if b < 23 then (if b < 22 then 5704300470673577275152348 else 4798241463429333586410569) else (if b < 24 then 4778133124444097510694194 else 4948031920269317670607920))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5445040286000233867406920 else (if b < 27 then 5214112901638022543419859 else 6394647825650957781717887)) else (if b < 29 then 5992723120823034288511438 else (if b < 30 then 5278769771973849208377684 else 3933171868090797784309107))) else (if b < 34 then (if b < 32 then 5754462599364444431882734 else (if b < 33 then 6313256416989458800725412 else 5095392278653636665754648)) else (if b < 35 then 5169018845463163732936731 else (if b < 36 then 4200777092553720839427458 else 3392026778111659495131719)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6275054457245385781142002 else (if b < 39 then 4069656146357269369551144 else 4268526088551534275270814)) else (if b < 41 then 5629306226627086896600204 else (if b < 42 then 5341798474505459505994081 else 5563829775133899558496526))) else (if b < 46 then (if b < 44 then 4734493758171541080669803 else (if b < 45 then 3980663236393948800606369 else 6228613330361409410556194)) else (if b < 48 then (if b < 47 then 4747389930333750409404861 else 4179574137360021528881723) else (if b < 49 then 5447193424351657155001418 else 3840962992373973116865667))))))

theorem alpha_row_239 : alphaRow 239 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 239 380000000000000000000000000 alphaValues239
  · intro b
    fin_cases b
    · exact alpha_part_239_0
    · exact alpha_part_239_1
    · exact alpha_part_239_2
    · exact alpha_part_239_3
    · exact alpha_part_239_4
    · exact alpha_part_239_5
    · exact alpha_part_239_6
    · exact alpha_part_239_7
    · exact alpha_part_239_8
    · exact alpha_part_239_9
    · exact alpha_part_239_10
    · exact alpha_part_239_11
    · exact alpha_part_239_12
    · exact alpha_part_239_13
    · exact alpha_part_239_14
    · exact alpha_part_239_15
    · exact alpha_part_239_16
    · exact alpha_part_239_17
    · exact alpha_part_239_18
    · exact alpha_part_239_19
    · exact alpha_part_239_20
    · exact alpha_part_239_21
    · exact alpha_part_239_22
    · exact alpha_part_239_23
    · exact alpha_part_239_24
    · exact alpha_part_239_25
    · exact alpha_part_239_26
    · exact alpha_part_239_27
    · exact alpha_part_239_28
    · exact alpha_part_239_29
    · exact alpha_part_239_30
    · exact alpha_part_239_31
    · exact alpha_part_239_32
    · exact alpha_part_239_33
    · exact alpha_part_239_34
    · exact alpha_part_239_35
    · exact alpha_part_239_36
    · exact alpha_part_239_37
    · exact alpha_part_239_38
    · exact alpha_part_239_39
    · exact alpha_part_239_40
    · exact alpha_part_239_41
    · exact alpha_part_239_42
    · exact alpha_part_239_43
    · exact alpha_part_239_44
    · exact alpha_part_239_45
    · exact alpha_part_239_46
    · exact alpha_part_239_47
    · exact alpha_part_239_48
    · exact alpha_part_239_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
