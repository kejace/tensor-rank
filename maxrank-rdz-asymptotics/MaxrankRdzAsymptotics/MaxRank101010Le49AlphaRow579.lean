module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized579 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r5 col / rDen col % 65536) + 1291147678257655880142482 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r15 col / rDen col % 65536) + 1170379316562403208583036 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r25 col / rDen col % 65536) + 1239161717818149188904561 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r35 col / rDen col % 65536) + 1275775767694140378513727 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r45 col / rDen col % 65536) + 1243408459020553307967367 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r55 col / rDen col % 65536) + 1442959990159734500081116 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r65 col / rDen col % 65536) + 1230021822975051707681538 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r75 col / rDen col % 65536) + 1304598367084759831120576 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r85 col / rDen col % 65536) + 1329854604690353196443584 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r95 col / rDen col % 65536) + 1211148567039177642144526 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r105 col / rDen col % 65536) + 1218762652276720449460896 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r115 col / rDen col % 65536) + 1157640554771538252911611 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r125 col / rDen col % 65536) + 1227140914510141734188898 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r135 col / rDen col % 65536) + 1226973897936341902504933 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r145 col / rDen col % 65536) + 1257567471288864185626351 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r155 col / rDen col % 65536) + 1247410523177108475383168 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r165 col / rDen col % 65536) + 1414779647285903682730128 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r175 col / rDen col % 65536) + 1198817560760355251816512 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r185 col / rDen col % 65536) + 1214696098498632447523921 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r195 col / rDen col % 65536) + 1187977318742196723764272 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r205 col / rDen col % 65536) + 1208354692469774373180958 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r215 col / rDen col % 65536) + 1143119155771733005489297 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r225 col / rDen col % 65536) + 1156393778322471785859628 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r235 col / rDen col % 65536) + 1127654237060773566580772 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r245 col / rDen col % 65536) + 1043701446899551228899796 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r255 col / rDen col % 65536) + 1246771782114823376379454 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r265 col / rDen col % 65536) + 1208349303120037907797027 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r275 col / rDen col % 65536) + 1333187385584427313530950 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r285 col / rDen col % 65536) + 1245431941621241344727425 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r295 col / rDen col % 65536) + 1195381630813496180350804 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r305 col / rDen col % 65536) + 1218901508407621067666509 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r315 col / rDen col % 65536) + 1447364844621285920306428 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r325 col / rDen col % 65536) + 1241627070947496117273550 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r335 col / rDen col % 65536) + 1257570858170228969236500 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r345 col / rDen col % 65536) + 1345475729691046433059450 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r355 col / rDen col % 65536) + 1365663284508008503839886 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r365 col / rDen col % 65536) + 1198099699112106181732512 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r375 col / rDen col % 65536) + 1212119437220331720495918 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r385 col / rDen col % 65536) + 1292644576863256819664980 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r395 col / rDen col % 65536) + 1127472546855025478973412 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r405 col / rDen col % 65536) + 1195815671633845983054586 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r415 col / rDen col % 65536) + 1118263541493575799974193 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r425 col / rDen col % 65536) + 1195188937695630446767426 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r435 col / rDen col % 65536) + 1148719664857623576830425 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r445 col / rDen col % 65536) + 1208545504544409634322560 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r455 col / rDen col % 65536) + 1211903979974965042144302 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r465 col / rDen col % 65536) + 1204061383004930364319288 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r475 col / rDen col % 65536) + 1270743003348984077303301 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r485 col / rDen col % 65536) + 1192037959051752279635962 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179072336422815574357604555 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_579 (col : Nat) : specialized579 col = jrNat 579 col := by
  rfl

def alphaSpecial579 (b : Nat) : Nat :=
  sumNat (fun j => (specialized579 (20*b+j) - if 579 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_579 (b : Nat) : alphaPart 579 b = alphaSpecial579 b := by
  unfold alphaPart alphaSpecial579
  simp only [specialized_correct_579]

theorem alpha_part_579_0 : alphaPart 579 0 = 4367172731644763415620057 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_1 : alphaPart 579 1 = 4180328062623079633389449 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_2 : alphaPart 579 2 = 4047260253463205078143240 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_3 : alphaPart 579 3 = 4498730611257077587217503 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_4 : alphaPart 579 4 = 4253012743590209219334699 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_5 : alphaPart 579 5 = 4302749619002119161755430 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_6 : alphaPart 579 6 = 6725206942633281967419468 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_7 : alphaPart 579 7 = 5428626405707490787680144 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_8 : alphaPart 579 8 = 7138715226472707592036134 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_9 : alphaPart 579 9 = 5197223444475851555927195 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_10 : alphaPart 579 10 = 4379213071536464595111868 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_11 : alphaPart 579 11 = 5641677175440219064288795 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_12 : alphaPart 579 12 = 5987256860859725633283392 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_13 : alphaPart 579 13 = 5792523059184668983274020 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_14 : alphaPart 579 14 = 3804992952639126530440750 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_15 : alphaPart 579 15 = 4479534721173488908145695 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_16 : alphaPart 579 16 = 5980186841049308476953702 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_17 : alphaPart 579 17 = 5342023256448486513479076 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_18 : alphaPart 579 18 = 5178797472583278440256386 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_19 : alphaPart 579 19 = 6665673167096059158854277 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_20 : alphaPart 579 20 = 4392672359509108081045026 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_21 : alphaPart 579 21 = 5446291647237998812396405 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_22 : alphaPart 579 22 = 7116283679192223498709656 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_23 : alphaPart 579 23 = 4819748566815261764902673 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_24 : alphaPart 579 24 = 5390083769738992372425622 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_25 : alphaPart 579 25 = 5323473322993026911209614 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_26 : alphaPart 579 26 = 6354837544364353312552857 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_27 : alphaPart 579 27 = 4427208767134180422603511 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_28 : alphaPart 579 28 = 3977502096763210219085137 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_29 : alphaPart 579 29 = 5874881657386827407121125 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_30 : alphaPart 579 30 = 4870515322631180958060191 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_31 : alphaPart 579 31 = 4881986481580500828101023 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_32 : alphaPart 579 32 = 5834118275782923839670217 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_33 : alphaPart 579 33 = 8090725749894390184656045 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_34 : alphaPart 579 34 = 5100332546903326969893274 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_35 : alphaPart 579 35 = 5698974429176678235965863 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_36 : alphaPart 579 36 = 6099388778134309120030842 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_37 : alphaPart 579 37 = 2903061223130917780594292 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_38 : alphaPart 579 38 = 7660928104023449353444901 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_39 : alphaPart 579 39 = 5433524803484628668515143 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_40 : alphaPart 579 40 = 4269810666191046797914586 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_41 : alphaPart 579 41 = 4914246439490897151026831 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_42 : alphaPart 579 42 = 5836450515865041180473527 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_43 : alphaPart 579 43 = 3946306685252143363197141 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_44 : alphaPart 579 44 = 4525721302271758285512306 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_45 : alphaPart 579 45 = 4086786827137526212837981 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_46 : alphaPart 579 46 = 5287482786258413743650697 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_47 : alphaPart 579 47 = 5925047830940460300215078 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_48 : alphaPart 579 48 = 6473374737216361212267662 := by
  rw [alpha_special_eq_579]
  decide +kernel
theorem alpha_part_579_49 : alphaPart 579 49 = 3922167911936031734809238 := by
  rw [alpha_special_eq_579]
  decide +kernel

def alphaValues579 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4367172731644763415620057 else (if b < 2 then 4180328062623079633389449 else 4047260253463205078143240)) else (if b < 4 then 4498730611257077587217503 else (if b < 5 then 4253012743590209219334699 else 4302749619002119161755430))) else (if b < 9 then (if b < 7 then 6725206942633281967419468 else (if b < 8 then 5428626405707490787680144 else 7138715226472707592036134)) else (if b < 10 then 5197223444475851555927195 else (if b < 11 then 4379213071536464595111868 else 5641677175440219064288795)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5987256860859725633283392 else (if b < 14 then 5792523059184668983274020 else 3804992952639126530440750)) else (if b < 16 then 4479534721173488908145695 else (if b < 17 then 5980186841049308476953702 else 5342023256448486513479076))) else (if b < 21 then (if b < 19 then 5178797472583278440256386 else (if b < 20 then 6665673167096059158854277 else 4392672359509108081045026)) else (if b < 23 then (if b < 22 then 5446291647237998812396405 else 7116283679192223498709656) else (if b < 24 then 4819748566815261764902673 else 5390083769738992372425622))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5323473322993026911209614 else (if b < 27 then 6354837544364353312552857 else 4427208767134180422603511)) else (if b < 29 then 3977502096763210219085137 else (if b < 30 then 5874881657386827407121125 else 4870515322631180958060191))) else (if b < 34 then (if b < 32 then 4881986481580500828101023 else (if b < 33 then 5834118275782923839670217 else 8090725749894390184656045)) else (if b < 35 then 5100332546903326969893274 else (if b < 36 then 5698974429176678235965863 else 6099388778134309120030842)))) else (if b < 43 then (if b < 40 then (if b < 38 then 2903061223130917780594292 else (if b < 39 then 7660928104023449353444901 else 5433524803484628668515143)) else (if b < 41 then 4269810666191046797914586 else (if b < 42 then 4914246439490897151026831 else 5836450515865041180473527))) else (if b < 46 then (if b < 44 then 3946306685252143363197141 else (if b < 45 then 4525721302271758285512306 else 4086786827137526212837981)) else (if b < 48 then (if b < 47 then 5287482786258413743650697 else 5925047830940460300215078) else (if b < 49 then 6473374737216361212267662 else 3922167911936031734809238))))))

theorem alpha_row_579 : alphaRow 579 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 579 380000000000000000000000000 alphaValues579
  · intro b
    fin_cases b
    · exact alpha_part_579_0
    · exact alpha_part_579_1
    · exact alpha_part_579_2
    · exact alpha_part_579_3
    · exact alpha_part_579_4
    · exact alpha_part_579_5
    · exact alpha_part_579_6
    · exact alpha_part_579_7
    · exact alpha_part_579_8
    · exact alpha_part_579_9
    · exact alpha_part_579_10
    · exact alpha_part_579_11
    · exact alpha_part_579_12
    · exact alpha_part_579_13
    · exact alpha_part_579_14
    · exact alpha_part_579_15
    · exact alpha_part_579_16
    · exact alpha_part_579_17
    · exact alpha_part_579_18
    · exact alpha_part_579_19
    · exact alpha_part_579_20
    · exact alpha_part_579_21
    · exact alpha_part_579_22
    · exact alpha_part_579_23
    · exact alpha_part_579_24
    · exact alpha_part_579_25
    · exact alpha_part_579_26
    · exact alpha_part_579_27
    · exact alpha_part_579_28
    · exact alpha_part_579_29
    · exact alpha_part_579_30
    · exact alpha_part_579_31
    · exact alpha_part_579_32
    · exact alpha_part_579_33
    · exact alpha_part_579_34
    · exact alpha_part_579_35
    · exact alpha_part_579_36
    · exact alpha_part_579_37
    · exact alpha_part_579_38
    · exact alpha_part_579_39
    · exact alpha_part_579_40
    · exact alpha_part_579_41
    · exact alpha_part_579_42
    · exact alpha_part_579_43
    · exact alpha_part_579_44
    · exact alpha_part_579_45
    · exact alpha_part_579_46
    · exact alpha_part_579_47
    · exact alpha_part_579_48
    · exact alpha_part_579_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
