module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized538 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199130428546223082366856 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r988 col / rDen col % 65536))) + (989118411885569738583654 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r998 col / rDen col % 65536))) + (1056167199058172591190648 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1008 col / rDen col % 65536))) + (1236278317827590937998008 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1018 col / rDen col % 65536))) + (1075073915966605047038308 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1028 col / rDen col % 65536))) + (1205322199758578350136344 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1038 col / rDen col % 65536))) + (1163256268163485061412407 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1048 col / rDen col % 65536))) + (1138236993308048596093675 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1058 col / rDen col % 65536))) + (1232181855532151820305986 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1068 col / rDen col % 65536))) + (1441721712415821542620641 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1078 col / rDen col % 65536))) + (1187896522015837084946436 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1088 col / rDen col % 65536))) + (1166580068599066624248816 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1098 col / rDen col % 65536))) + (1157201070167220355282314 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1108 col / rDen col % 65536))) + (1280827060722336928034176 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1118 col / rDen col % 65536))) + (1220318532121745914848762 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1128 col / rDen col % 65536))) + (1133916934010975344629886 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1138 col / rDen col % 65536))) + (1120270222278080940721309 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1148 col / rDen col % 65536))) + (1201394256798450285987949 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1158 col / rDen col % 65536))) + (1225555326605372213263315 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1168 col / rDen col % 65536))) + (1228586603450867855573692 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1178 col / rDen col % 65536))) + (1196855152538997667334803 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1188 col / rDen col % 65536))) + (1208428420523555976839704 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1198 col / rDen col % 65536))) + (1122731330057101219576482 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1208 col / rDen col % 65536))) + (1202766601404999920437855 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1218 col / rDen col % 65536))) + (1025255666540001866288344 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1228 col / rDen col % 65536))) + (1306152444970295200114784 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1238 col / rDen col % 65536))) + (1127567361841674711298978 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1248 col / rDen col % 65536))) + (1426951004967172983062664 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1258 col / rDen col % 65536))) + (1189515119370562212909352 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1268 col / rDen col % 65536))) + (1233058340113008631598723 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1278 col / rDen col % 65536))) + (1234254330833761729152067 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1288 col / rDen col % 65536))) + (1210062502656877717094429 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1298 col / rDen col % 65536))) + (1207575982892765517377182 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1308 col / rDen col % 65536))) + (1211550201039252049753090 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1318 col / rDen col % 65536))) + (1211346556192805892415155 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1328 col / rDen col % 65536))) + (987699847015407288854004 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1338 col / rDen col % 65536))) + (1039587686934241954389838 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1348 col / rDen col % 65536))) + (1209890935352224880596996 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1358 col / rDen col % 65536))) + (1191595645486025210713405 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1368 col / rDen col % 65536))) + (1219026103155702831847867 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1378 col / rDen col % 65536))) + (1130645304490923460397536 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1388 col / rDen col % 65536))) + (1217441495504048438419091 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1398 col / rDen col % 65536))) + (1217267788138989767182426 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1408 col / rDen col % 65536))) + (1369098365786749520845514 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1418 col / rDen col % 65536))) + (987048254062536565786519 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1428 col / rDen col % 65536))) + (1322834228347616551509835 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1438 col / rDen col % 65536))) + (1363391385311404592056450 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1448 col / rDen col % 65536))) + (1147428144152459112327998 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1458 col / rDen col % 65536))) + (1317725015269152164442582 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177893587131152637299292456 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_538 (col : Nat) : specialized538 col = jrNat 538 col := by
  rfl

def alphaSpecial538 (b : Nat) : Nat :=
  sumNat (fun j => (specialized538 (20*b+j) - if 538 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_538 (b : Nat) : alphaPart 538 b = alphaSpecial538 b := by
  unfold alphaPart alphaSpecial538
  simp only [specialized_correct_538]

theorem alpha_part_538_0 : alphaPart 538 0 = 8288911233718116672979897 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_1 : alphaPart 538 1 = 4516007641570705382084431 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_2 : alphaPart 538 2 = 7123401816267657012436902 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_3 : alphaPart 538 3 = 6063895057798864542943595 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_4 : alphaPart 538 4 = 5426038754833615169156653 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_5 : alphaPart 538 5 = 5902122568211788828857002 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_6 : alphaPart 538 6 = 6798189067746541930629399 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_7 : alphaPart 538 7 = 6379093379246658530359658 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_8 : alphaPart 538 8 = 6040778427020379138647282 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_9 : alphaPart 538 9 = 5105570188244159681858366 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_10 : alphaPart 538 10 = 6485940758143876613718792 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_11 : alphaPart 538 11 = 4139159863421465973262842 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_12 : alphaPart 538 12 = 7826603260552111192781902 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_13 : alphaPart 538 13 = 6044952539470837706103992 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_14 : alphaPart 538 14 = 4774180546065951041845525 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_15 : alphaPart 538 15 = 5893972184314889221279934 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_16 : alphaPart 538 16 = 5474607859818340903703969 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_17 : alphaPart 538 17 = 5417253049396202556794413 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_18 : alphaPart 538 18 = 5509528218274879422307647 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_19 : alphaPart 538 19 = 5417030929673230589144807 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_20 : alphaPart 538 20 = 5635144807332775836490700 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_21 : alphaPart 538 21 = 5408725826599128513432438 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_22 : alphaPart 538 22 = 5426032704473624602949026 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_23 : alphaPart 538 23 = 4876297627386628302695597 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_24 : alphaPart 538 24 = 5873709531454499601451658 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_25 : alphaPart 538 25 = 4551584978921419570956553 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_26 : alphaPart 538 26 = 5359837452653932295039810 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_27 : alphaPart 538 27 = 8193487498197688534414948 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_28 : alphaPart 538 28 = 6087775235663921674166284 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_29 : alphaPart 538 29 = 7271446657115758148015480 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_30 : alphaPart 538 30 = 4647102363280353269088219 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_31 : alphaPart 538 31 = 5343614941459660558114933 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_32 : alphaPart 538 32 = 6215528913538714977456728 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_33 : alphaPart 538 33 = 4820256872483920147765761 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_34 : alphaPart 538 34 = 7816749726159168977743120 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_35 : alphaPart 538 35 = 5283439122736201731168963 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_36 : alphaPart 538 36 = 4306279648460047197552741 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_37 : alphaPart 538 37 = 6566203273425016300194665 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_38 : alphaPart 538 38 = 6918261765406073188702055 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_39 : alphaPart 538 39 = 5923125072492556121360604 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_40 : alphaPart 538 40 = 5809501973652069763810440 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_41 : alphaPart 538 41 = 6794112782146659764607440 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_42 : alphaPart 538 42 = 5632129288859325153086391 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_43 : alphaPart 538 43 = 6837728452742931192155694 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_44 : alphaPart 538 44 = 7571517562704920351162510 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_45 : alphaPart 538 45 = 6874963678474420608534148 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_46 : alphaPart 538 46 = 5721503904478273853860810 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_47 : alphaPart 538 47 = 6851706091949187456654160 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_48 : alphaPart 538 48 = 5642923150137750032139477 := by
  rw [alpha_special_eq_538]
  decide +kernel
theorem alpha_part_538_49 : alphaPart 538 49 = 5785132796509837241179050 := by
  rw [alpha_special_eq_538]
  decide +kernel

def alphaValues538 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8288911233718116672979897 else (if b < 2 then 4516007641570705382084431 else 7123401816267657012436902)) else (if b < 4 then 6063895057798864542943595 else (if b < 5 then 5426038754833615169156653 else 5902122568211788828857002))) else (if b < 9 then (if b < 7 then 6798189067746541930629399 else (if b < 8 then 6379093379246658530359658 else 6040778427020379138647282)) else (if b < 10 then 5105570188244159681858366 else (if b < 11 then 6485940758143876613718792 else 4139159863421465973262842)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7826603260552111192781902 else (if b < 14 then 6044952539470837706103992 else 4774180546065951041845525)) else (if b < 16 then 5893972184314889221279934 else (if b < 17 then 5474607859818340903703969 else 5417253049396202556794413))) else (if b < 21 then (if b < 19 then 5509528218274879422307647 else (if b < 20 then 5417030929673230589144807 else 5635144807332775836490700)) else (if b < 23 then (if b < 22 then 5408725826599128513432438 else 5426032704473624602949026) else (if b < 24 then 4876297627386628302695597 else 5873709531454499601451658))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4551584978921419570956553 else (if b < 27 then 5359837452653932295039810 else 8193487498197688534414948)) else (if b < 29 then 6087775235663921674166284 else (if b < 30 then 7271446657115758148015480 else 4647102363280353269088219))) else (if b < 34 then (if b < 32 then 5343614941459660558114933 else (if b < 33 then 6215528913538714977456728 else 4820256872483920147765761)) else (if b < 35 then 7816749726159168977743120 else (if b < 36 then 5283439122736201731168963 else 4306279648460047197552741)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6566203273425016300194665 else (if b < 39 then 6918261765406073188702055 else 5923125072492556121360604)) else (if b < 41 then 5809501973652069763810440 else (if b < 42 then 6794112782146659764607440 else 5632129288859325153086391))) else (if b < 46 then (if b < 44 then 6837728452742931192155694 else (if b < 45 then 7571517562704920351162510 else 6874963678474420608534148)) else (if b < 48 then (if b < 47 then 5721503904478273853860810 else 6851706091949187456654160) else (if b < 49 then 5642923150137750032139477 else 5785132796509837241179050))))))

theorem alpha_row_538 : alphaRow 538 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 538 380000000000000000000000000 alphaValues538
  · intro b
    fin_cases b
    · exact alpha_part_538_0
    · exact alpha_part_538_1
    · exact alpha_part_538_2
    · exact alpha_part_538_3
    · exact alpha_part_538_4
    · exact alpha_part_538_5
    · exact alpha_part_538_6
    · exact alpha_part_538_7
    · exact alpha_part_538_8
    · exact alpha_part_538_9
    · exact alpha_part_538_10
    · exact alpha_part_538_11
    · exact alpha_part_538_12
    · exact alpha_part_538_13
    · exact alpha_part_538_14
    · exact alpha_part_538_15
    · exact alpha_part_538_16
    · exact alpha_part_538_17
    · exact alpha_part_538_18
    · exact alpha_part_538_19
    · exact alpha_part_538_20
    · exact alpha_part_538_21
    · exact alpha_part_538_22
    · exact alpha_part_538_23
    · exact alpha_part_538_24
    · exact alpha_part_538_25
    · exact alpha_part_538_26
    · exact alpha_part_538_27
    · exact alpha_part_538_28
    · exact alpha_part_538_29
    · exact alpha_part_538_30
    · exact alpha_part_538_31
    · exact alpha_part_538_32
    · exact alpha_part_538_33
    · exact alpha_part_538_34
    · exact alpha_part_538_35
    · exact alpha_part_538_36
    · exact alpha_part_538_37
    · exact alpha_part_538_38
    · exact alpha_part_538_39
    · exact alpha_part_538_40
    · exact alpha_part_538_41
    · exact alpha_part_538_42
    · exact alpha_part_538_43
    · exact alpha_part_538_44
    · exact alpha_part_538_45
    · exact alpha_part_538_46
    · exact alpha_part_538_47
    · exact alpha_part_538_48
    · exact alpha_part_538_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
