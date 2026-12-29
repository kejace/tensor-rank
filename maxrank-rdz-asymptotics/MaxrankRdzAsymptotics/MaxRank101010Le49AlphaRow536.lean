module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized536 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179049352198728193937417246 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_536 (col : Nat) : specialized536 col = jrNat 536 col := by
  rfl

def alphaSpecial536 (b : Nat) : Nat :=
  sumNat (fun j => (specialized536 (20*b+j) - if 536 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_536 (b : Nat) : alphaPart 536 b = alphaSpecial536 b := by
  unfold alphaPart alphaSpecial536
  simp only [specialized_correct_536]

theorem alpha_part_536_0 : alphaPart 536 0 = 4742838028089468525492073 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_1 : alphaPart 536 1 = 4849171470294362897471878 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_2 : alphaPart 536 2 = 5326345329534862936739183 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_3 : alphaPart 536 3 = 5014532463656959303199238 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_4 : alphaPart 536 4 = 5598044768271952725895942 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_5 : alphaPart 536 5 = 3627622625857236602333389 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_6 : alphaPart 536 6 = 5245999820976390481274731 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_7 : alphaPart 536 7 = 4587497462459014476644768 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_8 : alphaPart 536 8 = 4168653167149406267457236 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_9 : alphaPart 536 9 = 4355330681336019040594931 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_10 : alphaPart 536 10 = 5879513996926544563844021 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_11 : alphaPart 536 11 = 6719236672055801978662068 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_12 : alphaPart 536 12 = 5856921833295616511031421 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_13 : alphaPart 536 13 = 5473711021226589779139597 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_14 : alphaPart 536 14 = 4630251945265471016404758 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_15 : alphaPart 536 15 = 5429229455549936909741532 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_16 : alphaPart 536 16 = 4815087320329288244687709 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_17 : alphaPart 536 17 = 5322149488317131981525410 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_18 : alphaPart 536 18 = 4534257241681854410391924 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_19 : alphaPart 536 19 = 6441010782621247521068473 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_20 : alphaPart 536 20 = 4866732078391046903317645 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_21 : alphaPart 536 21 = 5082377978835022664167048 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_22 : alphaPart 536 22 = 4233292745663738491521487 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_23 : alphaPart 536 23 = 4500131629767008718476251 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_24 : alphaPart 536 24 = 5870966008897337159165496 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_25 : alphaPart 536 25 = 6515342698861700851872039 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_26 : alphaPart 536 26 = 3654088973051103167717547 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_27 : alphaPart 536 27 = 3892502387337802411005892 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_28 : alphaPart 536 28 = 5719220101365359009129910 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_29 : alphaPart 536 29 = 4683521131344716647497317 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_30 : alphaPart 536 30 = 4870113408721659090161875 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_31 : alphaPart 536 31 = 5386474879580485317598459 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_32 : alphaPart 536 32 = 3507396401563305460208752 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_33 : alphaPart 536 33 = 4751002115735165303630756 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_34 : alphaPart 536 34 = 4691527925553073337305235 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_35 : alphaPart 536 35 = 5741511369265962930196999 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_36 : alphaPart 536 36 = 4685527252438897708246367 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_37 : alphaPart 536 37 = 4310894372106275861538794 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_38 : alphaPart 536 38 = 6417253169626412042117282 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_39 : alphaPart 536 39 = 5096286169181736885064692 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_40 : alphaPart 536 40 = 6124871541250783123877885 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_41 : alphaPart 536 41 = 4505095134344558661079700 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_42 : alphaPart 536 42 = 5258556168931341238358900 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_43 : alphaPart 536 43 = 5626592853812617081049406 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_44 : alphaPart 536 44 = 5207001872129569150021155 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_45 : alphaPart 536 45 = 4578589929490042481876184 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_46 : alphaPart 536 46 = 5108310056994223581422368 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_47 : alphaPart 536 47 = 4030188991050062156882306 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_48 : alphaPart 536 48 = 6588939874772398735714082 := by
  rw [alpha_special_eq_536]
  decide +kernel
theorem alpha_part_536_49 : alphaPart 536 49 = 3856341675808700784357980 := by
  rw [alpha_special_eq_536]
  decide +kernel

def alphaValues536 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4742838028089468525492073 else (if b < 2 then 4849171470294362897471878 else 5326345329534862936739183)) else (if b < 4 then 5014532463656959303199238 else (if b < 5 then 5598044768271952725895942 else 3627622625857236602333389))) else (if b < 9 then (if b < 7 then 5245999820976390481274731 else (if b < 8 then 4587497462459014476644768 else 4168653167149406267457236)) else (if b < 10 then 4355330681336019040594931 else (if b < 11 then 5879513996926544563844021 else 6719236672055801978662068)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5856921833295616511031421 else (if b < 14 then 5473711021226589779139597 else 4630251945265471016404758)) else (if b < 16 then 5429229455549936909741532 else (if b < 17 then 4815087320329288244687709 else 5322149488317131981525410))) else (if b < 21 then (if b < 19 then 4534257241681854410391924 else (if b < 20 then 6441010782621247521068473 else 4866732078391046903317645)) else (if b < 23 then (if b < 22 then 5082377978835022664167048 else 4233292745663738491521487) else (if b < 24 then 4500131629767008718476251 else 5870966008897337159165496))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6515342698861700851872039 else (if b < 27 then 3654088973051103167717547 else 3892502387337802411005892)) else (if b < 29 then 5719220101365359009129910 else (if b < 30 then 4683521131344716647497317 else 4870113408721659090161875))) else (if b < 34 then (if b < 32 then 5386474879580485317598459 else (if b < 33 then 3507396401563305460208752 else 4751002115735165303630756)) else (if b < 35 then 4691527925553073337305235 else (if b < 36 then 5741511369265962930196999 else 4685527252438897708246367)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4310894372106275861538794 else (if b < 39 then 6417253169626412042117282 else 5096286169181736885064692)) else (if b < 41 then 6124871541250783123877885 else (if b < 42 then 4505095134344558661079700 else 5258556168931341238358900))) else (if b < 46 then (if b < 44 then 5626592853812617081049406 else (if b < 45 then 5207001872129569150021155 else 4578589929490042481876184)) else (if b < 48 then (if b < 47 then 5108310056994223581422368 else 4030188991050062156882306) else (if b < 49 then 6588939874772398735714082 else 3856341675808700784357980))))))

theorem alpha_row_536 : alphaRow 536 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 536 380000000000000000000000000 alphaValues536
  · intro b
    fin_cases b
    · exact alpha_part_536_0
    · exact alpha_part_536_1
    · exact alpha_part_536_2
    · exact alpha_part_536_3
    · exact alpha_part_536_4
    · exact alpha_part_536_5
    · exact alpha_part_536_6
    · exact alpha_part_536_7
    · exact alpha_part_536_8
    · exact alpha_part_536_9
    · exact alpha_part_536_10
    · exact alpha_part_536_11
    · exact alpha_part_536_12
    · exact alpha_part_536_13
    · exact alpha_part_536_14
    · exact alpha_part_536_15
    · exact alpha_part_536_16
    · exact alpha_part_536_17
    · exact alpha_part_536_18
    · exact alpha_part_536_19
    · exact alpha_part_536_20
    · exact alpha_part_536_21
    · exact alpha_part_536_22
    · exact alpha_part_536_23
    · exact alpha_part_536_24
    · exact alpha_part_536_25
    · exact alpha_part_536_26
    · exact alpha_part_536_27
    · exact alpha_part_536_28
    · exact alpha_part_536_29
    · exact alpha_part_536_30
    · exact alpha_part_536_31
    · exact alpha_part_536_32
    · exact alpha_part_536_33
    · exact alpha_part_536_34
    · exact alpha_part_536_35
    · exact alpha_part_536_36
    · exact alpha_part_536_37
    · exact alpha_part_536_38
    · exact alpha_part_536_39
    · exact alpha_part_536_40
    · exact alpha_part_536_41
    · exact alpha_part_536_42
    · exact alpha_part_536_43
    · exact alpha_part_536_44
    · exact alpha_part_536_45
    · exact alpha_part_536_46
    · exact alpha_part_536_47
    · exact alpha_part_536_48
    · exact alpha_part_536_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
