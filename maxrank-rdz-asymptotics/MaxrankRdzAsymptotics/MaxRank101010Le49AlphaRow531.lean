module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized531 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177876179392432248993532177 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_531 (col : Nat) : specialized531 col = jrNat 531 col := by
  rfl

def alphaSpecial531 (b : Nat) : Nat :=
  sumNat (fun j => (specialized531 (20*b+j) - if 531 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_531 (b : Nat) : alphaPart 531 b = alphaSpecial531 b := by
  unfold alphaPart alphaSpecial531
  simp only [specialized_correct_531]

theorem alpha_part_531_0 : alphaPart 531 0 = 4563729493998711569271196 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_1 : alphaPart 531 1 = 6028586685539529510870060 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_2 : alphaPart 531 2 = 5102167492067264366317800 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_3 : alphaPart 531 3 = 4872623324859387472322279 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_4 : alphaPart 531 4 = 6144998919265597184691119 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_5 : alphaPart 531 5 = 4567370012312245573017002 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_6 : alphaPart 531 6 = 5581673020696108593516748 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_7 : alphaPart 531 7 = 4564434897412873769150321 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_8 : alphaPart 531 8 = 4429552588810971377689930 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_9 : alphaPart 531 9 = 5500033310713054310696691 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_10 : alphaPart 531 10 = 5954584616268230683605140 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_11 : alphaPart 531 11 = 4346836176063503714899997 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_12 : alphaPart 531 12 = 6352144409466071176463020 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_13 : alphaPart 531 13 = 5954706235846825988856362 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_14 : alphaPart 531 14 = 5185125036788300521714854 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_15 : alphaPart 531 15 = 3822694551661619820177245 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_16 : alphaPart 531 16 = 6539005217800695465619813 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_17 : alphaPart 531 17 = 5174327498044275569519939 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_18 : alphaPart 531 18 = 4179344473948696363199455 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_19 : alphaPart 531 19 = 6381637773429086118534233 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_20 : alphaPart 531 20 = 3440378420087492601741198 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_21 : alphaPart 531 21 = 6536842094293399129155862 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_22 : alphaPart 531 22 = 5551289324605030503112003 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_23 : alphaPart 531 23 = 4516613846784318853286050 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_24 : alphaPart 531 24 = 4363840519316553512751229 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_25 : alphaPart 531 25 = 5280557209738617273370009 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_26 : alphaPart 531 26 = 4558724434971285345039589 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_27 : alphaPart 531 27 = 5065435892406261544973730 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_28 : alphaPart 531 28 = 3178070129736193279344301 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_29 : alphaPart 531 29 = 6356343545259532865267103 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_30 : alphaPart 531 30 = 5319564442742854743992739 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_31 : alphaPart 531 31 = 6110514673008972436606853 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_32 : alphaPart 531 32 = 6350443600658861775529404 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_33 : alphaPart 531 33 = 5108199153680952432244852 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_34 : alphaPart 531 34 = 5484904099866136103111688 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_35 : alphaPart 531 35 = 5180272532459656402818437 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_36 : alphaPart 531 36 = 4459250138047652742154527 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_37 : alphaPart 531 37 = 3796831016207576216265547 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_38 : alphaPart 531 38 = 5797201866681411760776942 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_39 : alphaPart 531 39 = 4967815903448873326386648 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_40 : alphaPart 531 40 = 3552399520001719086612943 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_41 : alphaPart 531 41 = 6308327674970139020066444 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_42 : alphaPart 531 42 = 5781497090596982271370017 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_43 : alphaPart 531 43 = 5460548499198244065089751 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_44 : alphaPart 531 44 = 3802660142069502502604608 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_45 : alphaPart 531 45 = 5164601045396554645123895 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_46 : alphaPart 531 46 = 5672727373879746252987932 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_47 : alphaPart 531 47 = 5831513383695669005846416 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_48 : alphaPart 531 48 = 3947775592585495668690740 := by
  rw [alpha_special_eq_531]
  decide +kernel
theorem alpha_part_531_49 : alphaPart 531 49 = 4685960001867251307228624 := by
  rw [alpha_special_eq_531]
  decide +kernel

def alphaValues531 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4563729493998711569271196 else (if b < 2 then 6028586685539529510870060 else 5102167492067264366317800)) else (if b < 4 then 4872623324859387472322279 else (if b < 5 then 6144998919265597184691119 else 4567370012312245573017002))) else (if b < 9 then (if b < 7 then 5581673020696108593516748 else (if b < 8 then 4564434897412873769150321 else 4429552588810971377689930)) else (if b < 10 then 5500033310713054310696691 else (if b < 11 then 5954584616268230683605140 else 4346836176063503714899997)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6352144409466071176463020 else (if b < 14 then 5954706235846825988856362 else 5185125036788300521714854)) else (if b < 16 then 3822694551661619820177245 else (if b < 17 then 6539005217800695465619813 else 5174327498044275569519939))) else (if b < 21 then (if b < 19 then 4179344473948696363199455 else (if b < 20 then 6381637773429086118534233 else 3440378420087492601741198)) else (if b < 23 then (if b < 22 then 6536842094293399129155862 else 5551289324605030503112003) else (if b < 24 then 4516613846784318853286050 else 4363840519316553512751229))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5280557209738617273370009 else (if b < 27 then 4558724434971285345039589 else 5065435892406261544973730)) else (if b < 29 then 3178070129736193279344301 else (if b < 30 then 6356343545259532865267103 else 5319564442742854743992739))) else (if b < 34 then (if b < 32 then 6110514673008972436606853 else (if b < 33 then 6350443600658861775529404 else 5108199153680952432244852)) else (if b < 35 then 5484904099866136103111688 else (if b < 36 then 5180272532459656402818437 else 4459250138047652742154527)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3796831016207576216265547 else (if b < 39 then 5797201866681411760776942 else 4967815903448873326386648)) else (if b < 41 then 3552399520001719086612943 else (if b < 42 then 6308327674970139020066444 else 5781497090596982271370017))) else (if b < 46 then (if b < 44 then 5460548499198244065089751 else (if b < 45 then 3802660142069502502604608 else 5164601045396554645123895)) else (if b < 48 then (if b < 47 then 5672727373879746252987932 else 5831513383695669005846416) else (if b < 49 then 3947775592585495668690740 else 4685960001867251307228624))))))

theorem alpha_row_531 : alphaRow 531 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 531 380000000000000000000000000 alphaValues531
  · intro b
    fin_cases b
    · exact alpha_part_531_0
    · exact alpha_part_531_1
    · exact alpha_part_531_2
    · exact alpha_part_531_3
    · exact alpha_part_531_4
    · exact alpha_part_531_5
    · exact alpha_part_531_6
    · exact alpha_part_531_7
    · exact alpha_part_531_8
    · exact alpha_part_531_9
    · exact alpha_part_531_10
    · exact alpha_part_531_11
    · exact alpha_part_531_12
    · exact alpha_part_531_13
    · exact alpha_part_531_14
    · exact alpha_part_531_15
    · exact alpha_part_531_16
    · exact alpha_part_531_17
    · exact alpha_part_531_18
    · exact alpha_part_531_19
    · exact alpha_part_531_20
    · exact alpha_part_531_21
    · exact alpha_part_531_22
    · exact alpha_part_531_23
    · exact alpha_part_531_24
    · exact alpha_part_531_25
    · exact alpha_part_531_26
    · exact alpha_part_531_27
    · exact alpha_part_531_28
    · exact alpha_part_531_29
    · exact alpha_part_531_30
    · exact alpha_part_531_31
    · exact alpha_part_531_32
    · exact alpha_part_531_33
    · exact alpha_part_531_34
    · exact alpha_part_531_35
    · exact alpha_part_531_36
    · exact alpha_part_531_37
    · exact alpha_part_531_38
    · exact alpha_part_531_39
    · exact alpha_part_531_40
    · exact alpha_part_531_41
    · exact alpha_part_531_42
    · exact alpha_part_531_43
    · exact alpha_part_531_44
    · exact alpha_part_531_45
    · exact alpha_part_531_46
    · exact alpha_part_531_47
    · exact alpha_part_531_48
    · exact alpha_part_531_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
