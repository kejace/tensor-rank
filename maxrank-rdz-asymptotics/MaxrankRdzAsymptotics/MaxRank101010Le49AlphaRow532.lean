module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized532 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178924720003938004844350941 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_532 (col : Nat) : specialized532 col = jrNat 532 col := by
  rfl

def alphaSpecial532 (b : Nat) : Nat :=
  sumNat (fun j => (specialized532 (20*b+j) - if 532 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_532 (b : Nat) : alphaPart 532 b = alphaSpecial532 b := by
  unfold alphaPart alphaSpecial532
  simp only [specialized_correct_532]

theorem alpha_part_532_0 : alphaPart 532 0 = 3651503067750160095415593 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_1 : alphaPart 532 1 = 6513903405817482565192939 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_2 : alphaPart 532 2 = 5096059952029361552906516 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_3 : alphaPart 532 3 = 5608970338151314920040594 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_4 : alphaPart 532 4 = 5817480024391161886656099 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_5 : alphaPart 532 5 = 5552447754054184263188862 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_6 : alphaPart 532 6 = 5464722470411412158275296 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_7 : alphaPart 532 7 = 4648373537512272683207451 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_8 : alphaPart 532 8 = 5208444823766954836885412 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_9 : alphaPart 532 9 = 4728893031941343696577556 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_10 : alphaPart 532 10 = 4884761558610626968300989 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_11 : alphaPart 532 11 = 5575423894182432325098490 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_12 : alphaPart 532 12 = 4642944033408669260965075 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_13 : alphaPart 532 13 = 4840423453854879942542392 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_14 : alphaPart 532 14 = 4601808375676886632618354 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_15 : alphaPart 532 15 = 5783098263776680193162408 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_16 : alphaPart 532 16 = 5924144539986022427871066 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_17 : alphaPart 532 17 = 4411010986641298390918571 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_18 : alphaPart 532 18 = 4517733658896299722933140 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_19 : alphaPart 532 19 = 4833799860734665241472735 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_20 : alphaPart 532 20 = 4133796421995562182361837 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_21 : alphaPart 532 21 = 4088191410304600247552900 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_22 : alphaPart 532 22 = 5137439000805709262642642 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_23 : alphaPart 532 23 = 5539629982305486246419908 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_24 : alphaPart 532 24 = 5008774018843357312414462 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_25 : alphaPart 532 25 = 5985851683443379363695775 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_26 : alphaPart 532 26 = 5141208071499819890483395 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_27 : alphaPart 532 27 = 6992850244909477941350648 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_28 : alphaPart 532 28 = 6517289217606976908336104 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_29 : alphaPart 532 29 = 4300788997176986332960067 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_30 : alphaPart 532 30 = 5764465040262818835078139 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_31 : alphaPart 532 31 = 7293063875370478544172752 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_32 : alphaPart 532 32 = 4678164692479204845059010 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_33 : alphaPart 532 33 = 6288057331486770909244534 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_34 : alphaPart 532 34 = 4442423868397198122467668 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_35 : alphaPart 532 35 = 4574469674974740328540821 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_36 : alphaPart 532 36 = 3332681211098931936050690 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_37 : alphaPart 532 37 = 5372453665184713662096061 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_38 : alphaPart 532 38 = 5292416874752298664708636 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_39 : alphaPart 532 39 = 6575753771691534754172539 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_40 : alphaPart 532 40 = 5978484909736679478741741 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_41 : alphaPart 532 41 = 4977243773785998442688152 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_42 : alphaPart 532 42 = 5901564459300584938207960 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_43 : alphaPart 532 43 = 6421558633259300521429770 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_44 : alphaPart 532 44 = 4328685782434987672407017 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_45 : alphaPart 532 45 = 6504720267544603736777339 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_46 : alphaPart 532 46 = 4662870300799372654567177 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_47 : alphaPart 532 47 = 5636925759939847712063655 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_48 : alphaPart 532 48 = 5565702170005960309535972 := by
  rw [alpha_special_eq_532]
  decide +kernel
theorem alpha_part_532_49 : alphaPart 532 49 = 4366420068781687965531417 := by
  rw [alpha_special_eq_532]
  decide +kernel

def alphaValues532 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3651503067750160095415593 else (if b < 2 then 6513903405817482565192939 else 5096059952029361552906516)) else (if b < 4 then 5608970338151314920040594 else (if b < 5 then 5817480024391161886656099 else 5552447754054184263188862))) else (if b < 9 then (if b < 7 then 5464722470411412158275296 else (if b < 8 then 4648373537512272683207451 else 5208444823766954836885412)) else (if b < 10 then 4728893031941343696577556 else (if b < 11 then 4884761558610626968300989 else 5575423894182432325098490)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4642944033408669260965075 else (if b < 14 then 4840423453854879942542392 else 4601808375676886632618354)) else (if b < 16 then 5783098263776680193162408 else (if b < 17 then 5924144539986022427871066 else 4411010986641298390918571))) else (if b < 21 then (if b < 19 then 4517733658896299722933140 else (if b < 20 then 4833799860734665241472735 else 4133796421995562182361837)) else (if b < 23 then (if b < 22 then 4088191410304600247552900 else 5137439000805709262642642) else (if b < 24 then 5539629982305486246419908 else 5008774018843357312414462))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5985851683443379363695775 else (if b < 27 then 5141208071499819890483395 else 6992850244909477941350648)) else (if b < 29 then 6517289217606976908336104 else (if b < 30 then 4300788997176986332960067 else 5764465040262818835078139))) else (if b < 34 then (if b < 32 then 7293063875370478544172752 else (if b < 33 then 4678164692479204845059010 else 6288057331486770909244534)) else (if b < 35 then 4442423868397198122467668 else (if b < 36 then 4574469674974740328540821 else 3332681211098931936050690)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5372453665184713662096061 else (if b < 39 then 5292416874752298664708636 else 6575753771691534754172539)) else (if b < 41 then 5978484909736679478741741 else (if b < 42 then 4977243773785998442688152 else 5901564459300584938207960))) else (if b < 46 then (if b < 44 then 6421558633259300521429770 else (if b < 45 then 4328685782434987672407017 else 6504720267544603736777339)) else (if b < 48 then (if b < 47 then 4662870300799372654567177 else 5636925759939847712063655) else (if b < 49 then 5565702170005960309535972 else 4366420068781687965531417))))))

theorem alpha_row_532 : alphaRow 532 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 532 380000000000000000000000000 alphaValues532
  · intro b
    fin_cases b
    · exact alpha_part_532_0
    · exact alpha_part_532_1
    · exact alpha_part_532_2
    · exact alpha_part_532_3
    · exact alpha_part_532_4
    · exact alpha_part_532_5
    · exact alpha_part_532_6
    · exact alpha_part_532_7
    · exact alpha_part_532_8
    · exact alpha_part_532_9
    · exact alpha_part_532_10
    · exact alpha_part_532_11
    · exact alpha_part_532_12
    · exact alpha_part_532_13
    · exact alpha_part_532_14
    · exact alpha_part_532_15
    · exact alpha_part_532_16
    · exact alpha_part_532_17
    · exact alpha_part_532_18
    · exact alpha_part_532_19
    · exact alpha_part_532_20
    · exact alpha_part_532_21
    · exact alpha_part_532_22
    · exact alpha_part_532_23
    · exact alpha_part_532_24
    · exact alpha_part_532_25
    · exact alpha_part_532_26
    · exact alpha_part_532_27
    · exact alpha_part_532_28
    · exact alpha_part_532_29
    · exact alpha_part_532_30
    · exact alpha_part_532_31
    · exact alpha_part_532_32
    · exact alpha_part_532_33
    · exact alpha_part_532_34
    · exact alpha_part_532_35
    · exact alpha_part_532_36
    · exact alpha_part_532_37
    · exact alpha_part_532_38
    · exact alpha_part_532_39
    · exact alpha_part_532_40
    · exact alpha_part_532_41
    · exact alpha_part_532_42
    · exact alpha_part_532_43
    · exact alpha_part_532_44
    · exact alpha_part_532_45
    · exact alpha_part_532_46
    · exact alpha_part_532_47
    · exact alpha_part_532_48
    · exact alpha_part_532_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
