module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized534 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198161845778221915752690 * (r5 col / rDen col % 65536) + 1292057141140389844277740 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r984 col / rDen col % 65536))) + (932642536989099790731372 * (r15 col / rDen col % 65536) + 1271023110552870114273800 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r994 col / rDen col % 65536))) + (1265375352954503778751699 * (r25 col / rDen col % 65536) + 1263791506393684886299243 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1004 col / rDen col % 65536))) + (1181906860183379065523920 * (r35 col / rDen col % 65536) + 1193468028998740207737988 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1014 col / rDen col % 65536))) + (1289420453276864621558140 * (r45 col / rDen col % 65536) + 1181098914655859396584843 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1024 col / rDen col % 65536))) + (1210078678255379123612890 * (r55 col / rDen col % 65536) + 1127208309967544496907396 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1034 col / rDen col % 65536))) + (1419187312603080109144505 * (r65 col / rDen col % 65536) + 1329891716928466563337713 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1044 col / rDen col % 65536))) + (1104365092968658814139624 * (r75 col / rDen col % 65536) + 1451604279859038978622976 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1054 col / rDen col % 65536))) + (1240835229763940697315706 * (r85 col / rDen col % 65536) + 1309478615912796869143624 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1064 col / rDen col % 65536))) + (1295199305581505290567316 * (r95 col / rDen col % 65536) + 1213012589685896420512156 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1074 col / rDen col % 65536))) + (1249075661778358421743336 * (r105 col / rDen col % 65536) + 1332644923699389889542976 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1084 col / rDen col % 65536))) + (1205238463741718825013224 * (r115 col / rDen col % 65536) + 1202120331953074200545482 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1094 col / rDen col % 65536))) + (1269739450971071261042968 * (r125 col / rDen col % 65536) + 1190093020081321408440292 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1104 col / rDen col % 65536))) + (1250277262752803013697408 * (r135 col / rDen col % 65536) + 1160757868052837198408462 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1114 col / rDen col % 65536))) + (1239593216023164760481326 * (r145 col / rDen col % 65536) + 1224813712778085433267651 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1124 col / rDen col % 65536))) + (1258231080764936533743772 * (r155 col / rDen col % 65536) + 1485310824009421728399024 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1134 col / rDen col % 65536))) + (1248753218497382685843256 * (r165 col / rDen col % 65536) + 1279464770116304440196416 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1144 col / rDen col % 65536))) + (1234940906243925299712922 * (r175 col / rDen col % 65536) + 1225887269525882993021944 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1154 col / rDen col % 65536))) + (1260400545237015966515611 * (r185 col / rDen col % 65536) + 1265770915927439606051721 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1164 col / rDen col % 65536))) + (1127676350981709308718709 * (r195 col / rDen col % 65536) + 1198415051868123919410802 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1174 col / rDen col % 65536))) + (1216721530263300701068579 * (r205 col / rDen col % 65536) + 1206150256986165445029610 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1184 col / rDen col % 65536))) + (1214486897733574187452696 * (r215 col / rDen col % 65536) + 1234892301420333597815011 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1194 col / rDen col % 65536))) + (1000506824719766110663844 * (r225 col / rDen col % 65536) + 1265451343019985058420040 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1204 col / rDen col % 65536))) + (1258510437957815929480617 * (r235 col / rDen col % 65536) + 1188485805816715290118554 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1214 col / rDen col % 65536))) + (1254367685790242360042864 * (r245 col / rDen col % 65536) + 1162306658618063322717896 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1224 col / rDen col % 65536))) + (1311173505568319096796046 * (r255 col / rDen col % 65536) + 1413738258669726280912471 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1234 col / rDen col % 65536))) + (1090085028097545971075182 * (r265 col / rDen col % 65536) + 1208199100674722427860287 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1244 col / rDen col % 65536))) + (1581304495626106716163336 * (r275 col / rDen col % 65536) + 1020657800094570896061436 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1254 col / rDen col % 65536))) + (1253474583569636074863352 * (r285 col / rDen col % 65536) + 1388786094478805113190995 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1264 col / rDen col % 65536))) + (1196537139555917252796322 * (r295 col / rDen col % 65536) + 1251138558015791779049692 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1274 col / rDen col % 65536))) + (1105501970527931372289286 * (r305 col / rDen col % 65536) + 1214186558805544455034846 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1284 col / rDen col % 65536))) + (1208542654527821311168753 * (r315 col / rDen col % 65536) + 1118281379834369792235487 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1294 col / rDen col % 65536))) + (1342267582043491920243160 * (r325 col / rDen col % 65536) + 1138636835482341903702108 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1304 col / rDen col % 65536))) + (1206986341030086785761759 * (r335 col / rDen col % 65536) + 1190448115374237142516732 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1314 col / rDen col % 65536))) + (1206713876972608877185357 * (r345 col / rDen col % 65536) + 1223060010984613574867158 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1324 col / rDen col % 65536))) + (1034103321569334976793593 * (r355 col / rDen col % 65536) + 1058475395158127950878721 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1334 col / rDen col % 65536))) + (1035631630059001297348126 * (r365 col / rDen col % 65536) + 1222379979489872166373726 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1344 col / rDen col % 65536))) + (1113752719171576257542656 * (r375 col / rDen col % 65536) + 1266086481915532102973568 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1354 col / rDen col % 65536))) + (1166148705289209336007549 * (r385 col / rDen col % 65536) + 1256300682167115410514318 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1364 col / rDen col % 65536))) + (1229385290649072214716028 * (r395 col / rDen col % 65536) + 1169474218627290895396300 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1374 col / rDen col % 65536))) + (1471691800465596994972686 * (r405 col / rDen col % 65536) + 1081980855518988371071601 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1384 col / rDen col % 65536))) + (1208303991741048090845391 * (r415 col / rDen col % 65536) + 1210125668920233783814287 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1394 col / rDen col % 65536))) + (1227199278124090084985426 * (r425 col / rDen col % 65536) + 1240303539687543500790476 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1404 col / rDen col % 65536))) + (1107835690725591307610984 * (r435 col / rDen col % 65536) + 1018911406943240399241012 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1414 col / rDen col % 65536))) + (1315216478282265943623157 * (r445 col / rDen col % 65536) + 1209210049693475666784724 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1424 col / rDen col % 65536))) + (1339783613025099728033230 * (r455 col / rDen col % 65536) + 1212980792643350860758894 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1434 col / rDen col % 65536))) + (1240713944914672077450790 * (r465 col / rDen col % 65536) + 1214424071277215595287665 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1444 col / rDen col % 65536))) + (1135714341832382902144625 * (r475 col / rDen col % 65536) + 1083533209582645251451661 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1454 col / rDen col % 65536))) + (1148460151519403829662084 * (r485 col / rDen col % 65536) + 1028660944313997817885752 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178985103257829273743301736 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_534 (col : Nat) : specialized534 col = jrNat 534 col := by
  rfl

def alphaSpecial534 (b : Nat) : Nat :=
  sumNat (fun j => (specialized534 (20*b+j) - if 534 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_534 (b : Nat) : alphaPart 534 b = alphaSpecial534 b := by
  unfold alphaPart alphaSpecial534
  simp only [specialized_correct_534]

theorem alpha_part_534_0 : alphaPart 534 0 = 5605853514313887021697229 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_1 : alphaPart 534 1 = 5140823758948679717974425 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_2 : alphaPart 534 2 = 4501962886462988582805699 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_3 : alphaPart 534 3 = 5521823651989324484327163 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_4 : alphaPart 534 4 = 5745857870830591321858206 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_5 : alphaPart 534 5 = 6193441126179124404051360 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_6 : alphaPart 534 6 = 6666422620166466642739691 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_7 : alphaPart 534 7 = 5265590921331935240164058 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_8 : alphaPart 534 8 = 5805693502909081338848227 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_9 : alphaPart 534 9 = 5343295089071330320614689 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_10 : alphaPart 534 10 = 5193440476503956663677698 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_11 : alphaPart 534 11 = 7251415610742264790611525 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_12 : alphaPart 534 12 = 4665627837829162703538601 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_13 : alphaPart 534 13 = 6739670704195576261922998 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_14 : alphaPart 534 14 = 6325082549655848232150608 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_15 : alphaPart 534 15 = 5277564276322904695763433 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_16 : alphaPart 534 16 = 6098143851720176080993743 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_17 : alphaPart 534 17 = 4439262258617721242188855 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_18 : alphaPart 534 18 = 6820852617724995705685493 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_19 : alphaPart 534 19 = 3971505780054231764280211 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_20 : alphaPart 534 20 = 5534789902794991516735718 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_21 : alphaPart 534 21 = 4345721682298827933816095 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_22 : alphaPart 534 22 = 5087599457332449804626590 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_23 : alphaPart 534 23 = 4889020916969814176765794 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_24 : alphaPart 534 24 = 7081085818620890465441068 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_25 : alphaPart 534 25 = 6675372247798400939531535 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_26 : alphaPart 534 26 = 6629156373118903966000930 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_27 : alphaPart 534 27 = 5122747969265866244588107 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_28 : alphaPart 534 28 = 5631643178175520123251029 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_29 : alphaPart 534 29 = 5021268407503292911643350 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_30 : alphaPart 534 30 = 4565164587813558079416937 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_31 : alphaPart 534 31 = 3970910056190872573278506 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_32 : alphaPart 534 32 = 4316518409134063390052065 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_33 : alphaPart 534 33 = 6194814560542005976153217 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_34 : alphaPart 534 34 = 5908925615457104294064241 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_35 : alphaPart 534 35 = 4628670295302558153795676 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_36 : alphaPart 534 36 = 7353268264759750055807595 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_37 : alphaPart 534 37 = 5607179409110825334063962 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_38 : alphaPart 534 38 = 4947471187579869619541376 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_39 : alphaPart 534 39 = 4111740993983949702383329 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_40 : alphaPart 534 40 = 6097898873038015175292460 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_41 : alphaPart 534 41 = 5495027486859518121624177 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_42 : alphaPart 534 42 = 5701531551360625771989899 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_43 : alphaPart 534 43 = 6171702955763250087688437 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_44 : alphaPart 534 44 = 5829004899254245338036235 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_45 : alphaPart 534 45 = 6945989069599585274952943 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_46 : alphaPart 534 46 = 6599755577694515225447106 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_47 : alphaPart 534 47 = 6399219919136490948003906 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_48 : alphaPart 534 48 = 5389322186709415958833934 := by
  rw [alpha_special_eq_534]
  decide +kernel
theorem alpha_part_534_49 : alphaPart 534 49 = 6520747808861947084884089 := by
  rw [alpha_special_eq_534]
  decide +kernel

def alphaValues534 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5605853514313887021697229 else (if b < 2 then 5140823758948679717974425 else 4501962886462988582805699)) else (if b < 4 then 5521823651989324484327163 else (if b < 5 then 5745857870830591321858206 else 6193441126179124404051360))) else (if b < 9 then (if b < 7 then 6666422620166466642739691 else (if b < 8 then 5265590921331935240164058 else 5805693502909081338848227)) else (if b < 10 then 5343295089071330320614689 else (if b < 11 then 5193440476503956663677698 else 7251415610742264790611525)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4665627837829162703538601 else (if b < 14 then 6739670704195576261922998 else 6325082549655848232150608)) else (if b < 16 then 5277564276322904695763433 else (if b < 17 then 6098143851720176080993743 else 4439262258617721242188855))) else (if b < 21 then (if b < 19 then 6820852617724995705685493 else (if b < 20 then 3971505780054231764280211 else 5534789902794991516735718)) else (if b < 23 then (if b < 22 then 4345721682298827933816095 else 5087599457332449804626590) else (if b < 24 then 4889020916969814176765794 else 7081085818620890465441068))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6675372247798400939531535 else (if b < 27 then 6629156373118903966000930 else 5122747969265866244588107)) else (if b < 29 then 5631643178175520123251029 else (if b < 30 then 5021268407503292911643350 else 4565164587813558079416937))) else (if b < 34 then (if b < 32 then 3970910056190872573278506 else (if b < 33 then 4316518409134063390052065 else 6194814560542005976153217)) else (if b < 35 then 5908925615457104294064241 else (if b < 36 then 4628670295302558153795676 else 7353268264759750055807595)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5607179409110825334063962 else (if b < 39 then 4947471187579869619541376 else 4111740993983949702383329)) else (if b < 41 then 6097898873038015175292460 else (if b < 42 then 5495027486859518121624177 else 5701531551360625771989899))) else (if b < 46 then (if b < 44 then 6171702955763250087688437 else (if b < 45 then 5829004899254245338036235 else 6945989069599585274952943)) else (if b < 48 then (if b < 47 then 6599755577694515225447106 else 6399219919136490948003906) else (if b < 49 then 5389322186709415958833934 else 6520747808861947084884089))))))

theorem alpha_row_534 : alphaRow 534 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 534 380000000000000000000000000 alphaValues534
  · intro b
    fin_cases b
    · exact alpha_part_534_0
    · exact alpha_part_534_1
    · exact alpha_part_534_2
    · exact alpha_part_534_3
    · exact alpha_part_534_4
    · exact alpha_part_534_5
    · exact alpha_part_534_6
    · exact alpha_part_534_7
    · exact alpha_part_534_8
    · exact alpha_part_534_9
    · exact alpha_part_534_10
    · exact alpha_part_534_11
    · exact alpha_part_534_12
    · exact alpha_part_534_13
    · exact alpha_part_534_14
    · exact alpha_part_534_15
    · exact alpha_part_534_16
    · exact alpha_part_534_17
    · exact alpha_part_534_18
    · exact alpha_part_534_19
    · exact alpha_part_534_20
    · exact alpha_part_534_21
    · exact alpha_part_534_22
    · exact alpha_part_534_23
    · exact alpha_part_534_24
    · exact alpha_part_534_25
    · exact alpha_part_534_26
    · exact alpha_part_534_27
    · exact alpha_part_534_28
    · exact alpha_part_534_29
    · exact alpha_part_534_30
    · exact alpha_part_534_31
    · exact alpha_part_534_32
    · exact alpha_part_534_33
    · exact alpha_part_534_34
    · exact alpha_part_534_35
    · exact alpha_part_534_36
    · exact alpha_part_534_37
    · exact alpha_part_534_38
    · exact alpha_part_534_39
    · exact alpha_part_534_40
    · exact alpha_part_534_41
    · exact alpha_part_534_42
    · exact alpha_part_534_43
    · exact alpha_part_534_44
    · exact alpha_part_534_45
    · exact alpha_part_534_46
    · exact alpha_part_534_47
    · exact alpha_part_534_48
    · exact alpha_part_534_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
