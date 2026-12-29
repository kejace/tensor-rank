module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized539 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198279604458046323097907 * (r5 col / rDen col % 65536) + 1291147678257655880142482 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r989 col / rDen col % 65536))) + (1380426930791857906377866 * (r15 col / rDen col % 65536) + 1170379316562403208583036 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r999 col / rDen col % 65536))) + (1240034558863149947699241 * (r25 col / rDen col % 65536) + 1239161717818149188904561 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1009 col / rDen col % 65536))) + (1325774085969388251299788 * (r35 col / rDen col % 65536) + 1275775767694140378513727 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1019 col / rDen col % 65536))) + (1109178203744325108101548 * (r45 col / rDen col % 65536) + 1243408459020553307967367 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1029 col / rDen col % 65536))) + (1205624099861923795592854 * (r55 col / rDen col % 65536) + 1442959990159734500081116 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1039 col / rDen col % 65536))) + (1245594643317426764784530 * (r65 col / rDen col % 65536) + 1230021822975051707681538 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1049 col / rDen col % 65536))) + (1167704233349935575945685 * (r75 col / rDen col % 65536) + 1304598367084759831120576 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1059 col / rDen col % 65536))) + (1247301343159463059835056 * (r85 col / rDen col % 65536) + 1329854604690353196443584 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1069 col / rDen col % 65536))) + (1255848980300355997385226 * (r95 col / rDen col % 65536) + 1211148567039177642144526 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1079 col / rDen col % 65536))) + (1212118109776247225867540 * (r105 col / rDen col % 65536) + 1218762652276720449460896 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1089 col / rDen col % 65536))) + (1181138388071519851638156 * (r115 col / rDen col % 65536) + 1157640554771538252911611 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1099 col / rDen col % 65536))) + (1150106839242689149252140 * (r125 col / rDen col % 65536) + 1227140914510141734188898 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1109 col / rDen col % 65536))) + (1193431822874572518679360 * (r135 col / rDen col % 65536) + 1226973897936341902504933 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1119 col / rDen col % 65536))) + (1302815726760452777497126 * (r145 col / rDen col % 65536) + 1257567471288864185626351 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1129 col / rDen col % 65536))) + (1215791236801770740097760 * (r155 col / rDen col % 65536) + 1247410523177108475383168 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1139 col / rDen col % 65536))) + (1325154122529495180421510 * (r165 col / rDen col % 65536) + 1414779647285903682730128 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1149 col / rDen col % 65536))) + (1193422001772334421950768 * (r175 col / rDen col % 65536) + 1198817560760355251816512 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1159 col / rDen col % 65536))) + (1214150958484730524980211 * (r185 col / rDen col % 65536) + 1214696098498632447523921 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1169 col / rDen col % 65536))) + (1046991448540041007196344 * (r195 col / rDen col % 65536) + 1187977318742196723764272 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1179 col / rDen col % 65536))) + (1210529941935354579167545 * (r205 col / rDen col % 65536) + 1208354692469774373180958 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1189 col / rDen col % 65536))) + (1194832420242477607393928 * (r215 col / rDen col % 65536) + 1143119155771733005489297 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1199 col / rDen col % 65536))) + (1402620182555273471689750 * (r225 col / rDen col % 65536) + 1156393778322471785859628 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1209 col / rDen col % 65536))) + (1406079326599590720946538 * (r235 col / rDen col % 65536) + 1127654237060773566580772 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1219 col / rDen col % 65536))) + (1369977706293183569905624 * (r245 col / rDen col % 65536) + 1043701446899551228899796 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1229 col / rDen col % 65536))) + (1227819506473628958055484 * (r255 col / rDen col % 65536) + 1246771782114823376379454 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1239 col / rDen col % 65536))) + (1114647725598430688431222 * (r265 col / rDen col % 65536) + 1208349303120037907797027 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1249 col / rDen col % 65536))) + (963146650465742487990260 * (r275 col / rDen col % 65536) + 1333187385584427313530950 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1259 col / rDen col % 65536))) + (1217967853012017086572072 * (r285 col / rDen col % 65536) + 1245431941621241344727425 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1269 col / rDen col % 65536))) + (1212900795606885681225094 * (r295 col / rDen col % 65536) + 1195381630813496180350804 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1279 col / rDen col % 65536))) + (1012808107859609932243465 * (r305 col / rDen col % 65536) + 1218901508407621067666509 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1289 col / rDen col % 65536))) + (1209933730413532415964740 * (r315 col / rDen col % 65536) + 1447364844621285920306428 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1299 col / rDen col % 65536))) + (1146889889800262940542764 * (r325 col / rDen col % 65536) + 1241627070947496117273550 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1309 col / rDen col % 65536))) + (1214031757522033570624933 * (r335 col / rDen col % 65536) + 1257570858170228969236500 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1319 col / rDen col % 65536))) + (1187556321993174669261643 * (r345 col / rDen col % 65536) + 1345475729691046433059450 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1329 col / rDen col % 65536))) + (1391053821239972019208222 * (r355 col / rDen col % 65536) + 1365663284508008503839886 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1339 col / rDen col % 65536))) + (1348369961494384049515680 * (r365 col / rDen col % 65536) + 1198099699112106181732512 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1349 col / rDen col % 65536))) + (1203608412906424722701656 * (r375 col / rDen col % 65536) + 1212119437220331720495918 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1359 col / rDen col % 65536))) + (1133331999241240639592302 * (r385 col / rDen col % 65536) + 1292644576863256819664980 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1369 col / rDen col % 65536))) + (1251167220038924982895604 * (r395 col / rDen col % 65536) + 1127472546855025478973412 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1379 col / rDen col % 65536))) + (1236062783399001349941868 * (r405 col / rDen col % 65536) + 1195815671633845983054586 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1389 col / rDen col % 65536))) + (1255911996424243755991281 * (r415 col / rDen col % 65536) + 1118263541493575799974193 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1399 col / rDen col % 65536))) + (1200925864831015970428051 * (r425 col / rDen col % 65536) + 1195188937695630446767426 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1409 col / rDen col % 65536))) + (1176895365404691831808498 * (r435 col / rDen col % 65536) + 1148719664857623576830425 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1419 col / rDen col % 65536))) + (1066703224881100738453024 * (r445 col / rDen col % 65536) + 1208545504544409634322560 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1429 col / rDen col % 65536))) + (1305033855454990787507854 * (r455 col / rDen col % 65536) + 1211903979974965042144302 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1439 col / rDen col % 65536))) + (1180802094119226533374288 * (r465 col / rDen col % 65536) + 1204061383004930364319288 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1449 col / rDen col % 65536))) + (1245018276517586862931401 * (r475 col / rDen col % 65536) + 1270743003348984077303301 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1459 col / rDen col % 65536))) + (1203261178791338496726139 * (r485 col / rDen col % 65536) + 1192037959051752279635962 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179739266440923563998848635 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_539 (col : Nat) : specialized539 col = jrNat 539 col := by
  rfl

def alphaSpecial539 (b : Nat) : Nat :=
  sumNat (fun j => (specialized539 (20*b+j) - if 539 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_539 (b : Nat) : alphaPart 539 b = alphaSpecial539 b := by
  unfold alphaPart alphaSpecial539
  simp only [specialized_correct_539]

theorem alpha_part_539_0 : alphaPart 539 0 = 4116419225988248405152273 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_1 : alphaPart 539 1 = 3028045130954697035268276 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_2 : alphaPart 539 2 = 5298776782202700054665510 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_3 : alphaPart 539 3 = 3868845193788005104752716 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_4 : alphaPart 539 4 = 5997425877625386805725653 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_5 : alphaPart 539 5 = 4165864988646908778473742 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_6 : alphaPart 539 6 = 5254221487095294123339040 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_7 : alphaPart 539 7 = 5685105223801734387254246 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_8 : alphaPart 539 8 = 5004896346463806138437918 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_9 : alphaPart 539 9 = 4913782345656113777007429 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_10 : alphaPart 539 10 = 4817121363680828969730952 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_11 : alphaPart 539 11 = 5420235411514750445165180 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_12 : alphaPart 539 12 = 5088719347438736450797715 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_13 : alphaPart 539 13 = 5031886204572122135625601 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_14 : alphaPart 539 14 = 3807199713546716849907470 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_15 : alphaPart 539 15 = 5301323524695456622574435 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_16 : alphaPart 539 16 = 4753789499178832183386322 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_17 : alphaPart 539 17 = 3456814810796244371448433 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_18 : alphaPart 539 18 = 5310464991119574538879448 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_19 : alphaPart 539 19 = 4304359163723695876508860 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_20 : alphaPart 539 20 = 4944936723532180397643962 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_21 : alphaPart 539 21 = 4502143689733339885892497 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_22 : alphaPart 539 22 = 5064336946830801639226351 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_23 : alphaPart 539 23 = 3672684798604639119014574 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_24 : alphaPart 539 24 = 4808120299696683567880881 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_25 : alphaPart 539 25 = 5682686160910876633742733 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_26 : alphaPart 539 26 = 4634518730516650627536304 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_27 : alphaPart 539 27 = 3756056264671997643196505 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_28 : alphaPart 539 28 = 6178927330564794934289243 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_29 : alphaPart 539 29 = 4096156810788477275024908 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_30 : alphaPart 539 30 = 4104786183933979157387524 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_31 : alphaPart 539 31 = 4844262168814466333517868 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_32 : alphaPart 539 32 = 4744262797302489099672305 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_33 : alphaPart 539 33 = 5268072402893721217246332 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_34 : alphaPart 539 34 = 6173186301789325160386672 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_35 : alphaPart 539 35 = 5526758989465986386488660 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_36 : alphaPart 539 36 = 3730970965420155212129993 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_37 : alphaPart 539 37 = 7068966971933975790980320 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_38 : alphaPart 539 38 = 4329662257416893941859537 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_39 : alphaPart 539 39 = 4259435428783093976348062 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_40 : alphaPart 539 40 = 5865284959938119065024168 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_41 : alphaPart 539 41 = 3010261218396467250950854 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_42 : alphaPart 539 42 = 4045427464729663347208760 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_43 : alphaPart 539 43 = 3695757993650817600886806 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_44 : alphaPart 539 44 = 4083289750636406411259764 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_45 : alphaPart 539 45 = 5189204132968500969388554 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_46 : alphaPart 539 46 = 3568231102195989851928452 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_47 : alphaPart 539 47 = 4735027277664891326420273 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_48 : alphaPart 539 48 = 5751356905828836981573674 := by
  rw [alpha_special_eq_539]
  decide +kernel
theorem alpha_part_539_49 : alphaPart 539 49 = 5874755244765744844952561 := by
  rw [alpha_special_eq_539]
  decide +kernel

def alphaValues539 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4116419225988248405152273 else (if b < 2 then 3028045130954697035268276 else 5298776782202700054665510)) else (if b < 4 then 3868845193788005104752716 else (if b < 5 then 5997425877625386805725653 else 4165864988646908778473742))) else (if b < 9 then (if b < 7 then 5254221487095294123339040 else (if b < 8 then 5685105223801734387254246 else 5004896346463806138437918)) else (if b < 10 then 4913782345656113777007429 else (if b < 11 then 4817121363680828969730952 else 5420235411514750445165180)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5088719347438736450797715 else (if b < 14 then 5031886204572122135625601 else 3807199713546716849907470)) else (if b < 16 then 5301323524695456622574435 else (if b < 17 then 4753789499178832183386322 else 3456814810796244371448433))) else (if b < 21 then (if b < 19 then 5310464991119574538879448 else (if b < 20 then 4304359163723695876508860 else 4944936723532180397643962)) else (if b < 23 then (if b < 22 then 4502143689733339885892497 else 5064336946830801639226351) else (if b < 24 then 3672684798604639119014574 else 4808120299696683567880881))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5682686160910876633742733 else (if b < 27 then 4634518730516650627536304 else 3756056264671997643196505)) else (if b < 29 then 6178927330564794934289243 else (if b < 30 then 4096156810788477275024908 else 4104786183933979157387524))) else (if b < 34 then (if b < 32 then 4844262168814466333517868 else (if b < 33 then 4744262797302489099672305 else 5268072402893721217246332)) else (if b < 35 then 6173186301789325160386672 else (if b < 36 then 5526758989465986386488660 else 3730970965420155212129993)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7068966971933975790980320 else (if b < 39 then 4329662257416893941859537 else 4259435428783093976348062)) else (if b < 41 then 5865284959938119065024168 else (if b < 42 then 3010261218396467250950854 else 4045427464729663347208760))) else (if b < 46 then (if b < 44 then 3695757993650817600886806 else (if b < 45 then 4083289750636406411259764 else 5189204132968500969388554)) else (if b < 48 then (if b < 47 then 3568231102195989851928452 else 4735027277664891326420273) else (if b < 49 then 5751356905828836981573674 else 5874755244765744844952561))))))

theorem alpha_row_539 : alphaRow 539 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 539 380000000000000000000000000 alphaValues539
  · intro b
    fin_cases b
    · exact alpha_part_539_0
    · exact alpha_part_539_1
    · exact alpha_part_539_2
    · exact alpha_part_539_3
    · exact alpha_part_539_4
    · exact alpha_part_539_5
    · exact alpha_part_539_6
    · exact alpha_part_539_7
    · exact alpha_part_539_8
    · exact alpha_part_539_9
    · exact alpha_part_539_10
    · exact alpha_part_539_11
    · exact alpha_part_539_12
    · exact alpha_part_539_13
    · exact alpha_part_539_14
    · exact alpha_part_539_15
    · exact alpha_part_539_16
    · exact alpha_part_539_17
    · exact alpha_part_539_18
    · exact alpha_part_539_19
    · exact alpha_part_539_20
    · exact alpha_part_539_21
    · exact alpha_part_539_22
    · exact alpha_part_539_23
    · exact alpha_part_539_24
    · exact alpha_part_539_25
    · exact alpha_part_539_26
    · exact alpha_part_539_27
    · exact alpha_part_539_28
    · exact alpha_part_539_29
    · exact alpha_part_539_30
    · exact alpha_part_539_31
    · exact alpha_part_539_32
    · exact alpha_part_539_33
    · exact alpha_part_539_34
    · exact alpha_part_539_35
    · exact alpha_part_539_36
    · exact alpha_part_539_37
    · exact alpha_part_539_38
    · exact alpha_part_539_39
    · exact alpha_part_539_40
    · exact alpha_part_539_41
    · exact alpha_part_539_42
    · exact alpha_part_539_43
    · exact alpha_part_539_44
    · exact alpha_part_539_45
    · exact alpha_part_539_46
    · exact alpha_part_539_47
    · exact alpha_part_539_48
    · exact alpha_part_539_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
