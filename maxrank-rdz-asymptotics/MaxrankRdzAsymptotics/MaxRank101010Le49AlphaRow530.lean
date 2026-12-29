module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized530 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199747746717465138348008 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r493 col / rDen col % 65536) + 1198877924059645048663830 * (r980 col / rDen col % 65536))) + (1152073167484989016715278 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r503 col / rDen col % 65536) + 1163726310675949677014310 * (r990 col / rDen col % 65536))) + (1189906239313147999196965 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r513 col / rDen col % 65536) + 1348089970328910301586585 * (r1000 col / rDen col % 65536))) + (1121546984348810369375284 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r523 col / rDen col % 65536) + 1230225653582474503356148 * (r1010 col / rDen col % 65536))) + (1268148290331278088710428 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r533 col / rDen col % 65536) + 1138894071310192509468724 * (r1020 col / rDen col % 65536))) + (1208366107865395798562986 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r543 col / rDen col % 65536) + 1204970429232053247848296 * (r1030 col / rDen col % 65536))) + (1111791043401566070883947 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r553 col / rDen col % 65536) + 1367096236306182150315513 * (r1040 col / rDen col % 65536))) + (1180938675002158925162154 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r563 col / rDen col % 65536) + 1046177000866069545840576 * (r1050 col / rDen col % 65536))) + (1231692785838070127241226 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r573 col / rDen col % 65536) + 1229388774224860623624016 * (r1060 col / rDen col % 65536))) + (1166929960621600962633936 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r583 col / rDen col % 65536) + 1220243788879865569982251 * (r1070 col / rDen col % 65536))) + (1197200793212922079196892 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r593 col / rDen col % 65536) + 1223571427961993074584096 * (r1080 col / rDen col % 65536))) + (1178282641294070317451756 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r603 col / rDen col % 65536) + 1310199678523153233532324 * (r1090 col / rDen col % 65536))) + (1250889278758289183368946 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r613 col / rDen col % 65536) + 1188915469504229186170598 * (r1100 col / rDen col % 65536))) + (1141683237306739673867584 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r623 col / rDen col % 65536) + 1129174355071272035950144 * (r1110 col / rDen col % 65536))) + (1067521204078693212959068 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r633 col / rDen col % 65536) + 1257292128326283903287210 * (r1120 col / rDen col % 65536))) + (1228950272375571622384792 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r643 col / rDen col % 65536) + 1299224992703180791899088 * (r1130 col / rDen col % 65536))) + (1269729239707361949919834 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r653 col / rDen col % 65536) + 1324000500492980261883544 * (r1140 col / rDen col % 65536))) + (1201578322776187194397162 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r663 col / rDen col % 65536) + 1218420886399410003548044 * (r1150 col / rDen col % 65536))) + (1069495717801189617542119 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r673 col / rDen col % 65536) + 1287288547454869477927483 * (r1160 col / rDen col % 65536))) + (1350373880166043116680695 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r683 col / rDen col % 65536) + 1219899676667351372195738 * (r1170 col / rDen col % 65536))) + (1210271621422350588087439 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r693 col / rDen col % 65536) + 1208718076607363837057278 * (r1180 col / rDen col % 65536))) + (1158999630463878735764232 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r703 col / rDen col % 65536) + 1231403561356398672799048 * (r1190 col / rDen col % 65536))) + (1281217159913537389101003 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r713 col / rDen col % 65536) + 1152967338425817051453698 * (r1200 col / rDen col % 65536))) + (1089286956519001389720360 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r723 col / rDen col % 65536) + 1116529927612848311664314 * (r1210 col / rDen col % 65536))) + (1295276757026597118537640 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r733 col / rDen col % 65536) + 1062462511948334486407136 * (r1220 col / rDen col % 65536))) + (1244841417299973110836594 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r743 col / rDen col % 65536) + 1397480136683800054868770 * (r1230 col / rDen col % 65536))) + (1173474348542869756124824 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r753 col / rDen col % 65536) + 1209545260214772508645810 * (r1240 col / rDen col % 65536))) + (1282952093715680858860420 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r763 col / rDen col % 65536) + 1035528737709398676707960 * (r1250 col / rDen col % 65536))) + (1191791098215309685094456 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r773 col / rDen col % 65536) + 1228288998499986622138472 * (r1260 col / rDen col % 65536))) + (1211187681141547885686075 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r783 col / rDen col % 65536) + 1201203911213314363543262 * (r1270 col / rDen col % 65536))) + (1394530485694083256029565 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r793 col / rDen col % 65536) + 1203777519196418511327949 * (r1280 col / rDen col % 65536))) + (1208985553768194519300185 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r803 col / rDen col % 65536) + 1210199986756522232025583 * (r1290 col / rDen col % 65536))) + (1151194434216844228888612 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r813 col / rDen col % 65536) + 1166045909827337469751114 * (r1300 col / rDen col % 65536))) + (1203841498846754966337859 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r823 col / rDen col % 65536) + 1209886738214242634658724 * (r1310 col / rDen col % 65536))) + (1193495528467498498504157 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r833 col / rDen col % 65536) + 1189312976608967766240398 * (r1320 col / rDen col % 65536))) + (1154787922758951531268670 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r843 col / rDen col % 65536) + 1348214752474076469168561 * (r1330 col / rDen col % 65536))) + (1190501139876400052460288 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r853 col / rDen col % 65536) + 1186134112889713191236132 * (r1340 col / rDen col % 65536))) + (1457414480615742947616316 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r863 col / rDen col % 65536) + 1116152440686635901010516 * (r1350 col / rDen col % 65536))) + (1124756323054272512455117 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r873 col / rDen col % 65536) + 1189146351352064148983782 * (r1360 col / rDen col % 65536))) + (1268300304341899881418180 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r883 col / rDen col % 65536) + 1194924144276963588125413 * (r1370 col / rDen col % 65536))) + (1140567390199993176970490 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r893 col / rDen col % 65536) + 1021051147551903256859646 * (r1380 col / rDen col % 65536))) + (1212111186536154494029856 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r903 col / rDen col % 65536) + 1183457019183047927586641 * (r1390 col / rDen col % 65536))) + (1087549458484042795059701 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r913 col / rDen col % 65536) + 1259819127819989059725926 * (r1400 col / rDen col % 65536))) + (1220058573147749283701356 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r923 col / rDen col % 65536) + 1356739307743347199022994 * (r1410 col / rDen col % 65536))) + (1313066900510544854601949 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r933 col / rDen col % 65536) + 1209801419751526507517764 * (r1420 col / rDen col % 65536))) + (1332822394123514501708953 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r943 col / rDen col % 65536) + 1213873927461948444059449 * (r1430 col / rDen col % 65536))) + (1169837887979888617332298 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r953 col / rDen col % 65536) + 1235287518604600822849750 * (r1440 col / rDen col % 65536))) + (1224959020326615259196697 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r963 col / rDen col % 65536) + 1273237831860441200356541 * (r1450 col / rDen col % 65536))) + (1149666667080293669104898 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r973 col / rDen col % 65536) + 1370835129705552868695438 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177263809709386280670055373 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_530 (col : Nat) : specialized530 col = jrNat 530 col := by
  rfl

def alphaSpecial530 (b : Nat) : Nat :=
  sumNat (fun j => (specialized530 (20*b+j) - if 530 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_530 (b : Nat) : alphaPart 530 b = alphaSpecial530 b := by
  unfold alphaPart alphaSpecial530
  simp only [specialized_correct_530]

theorem alpha_part_530_0 : alphaPart 530 0 = 4078592490458913783353020 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_1 : alphaPart 530 1 = 4099683193377850687877436 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_2 : alphaPart 530 2 = 4868840038931106059447583 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_3 : alphaPart 530 3 = 5215646797179281947248032 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_4 : alphaPart 530 4 = 4549943919349314553626640 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_5 : alphaPart 530 5 = 3386469010559860667720773 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_6 : alphaPart 530 6 = 4691891411945735193194476 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_7 : alphaPart 530 7 = 4855485500682024323542087 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_8 : alphaPart 530 8 = 5095476085217555708073217 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_9 : alphaPart 530 9 = 4069610346730807099142071 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_10 : alphaPart 530 10 = 5058897622404442990754119 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_11 : alphaPart 530 11 = 3680107731938580943758518 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_12 : alphaPart 530 12 = 5045933167961994453820183 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_13 : alphaPart 530 13 = 3920772593078875413260447 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_14 : alphaPart 530 14 = 3831278125893119661262477 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_15 : alphaPart 530 15 = 4468786717732026508508984 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_16 : alphaPart 530 16 = 4952565005095162830259080 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_17 : alphaPart 530 17 = 4301565019563255826260731 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_18 : alphaPart 530 18 = 6751067682380418363527288 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_19 : alphaPart 530 19 = 4097883768569063916563885 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_20 : alphaPart 530 20 = 4678297801776406715112394 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_21 : alphaPart 530 21 = 6133812976472377284983991 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_22 : alphaPart 530 22 = 4114056635999823593896701 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_23 : alphaPart 530 23 = 3359307284462740599793646 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_24 : alphaPart 530 24 = 3716790067481915273162782 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_25 : alphaPart 530 25 = 5915012277267444726759512 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_26 : alphaPart 530 26 = 4678131279908347276744083 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_27 : alphaPart 530 27 = 5708191689823237851971371 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_28 : alphaPart 530 28 = 5756179894856558544907713 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_29 : alphaPart 530 29 = 6150527099022339714089208 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_30 : alphaPart 530 30 = 3566738970715439285252755 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_31 : alphaPart 530 31 = 4736935486037224559632119 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_32 : alphaPart 530 32 = 5569879616051335746425319 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_33 : alphaPart 530 33 = 4583898312284327697030630 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_34 : alphaPart 530 34 = 3826975644724814371735906 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_35 : alphaPart 530 35 = 4561382736153003123472403 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_36 : alphaPart 530 36 = 4768863217137711330002249 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_37 : alphaPart 530 37 = 4820360448673160918313248 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_38 : alphaPart 530 38 = 3958157162720568534424476 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_39 : alphaPart 530 39 = 4650073836348518120955884 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_40 : alphaPart 530 40 = 4795741914768159136460755 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_41 : alphaPart 530 41 = 4102580406953693300582231 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_42 : alphaPart 530 42 = 5274010281272858211804629 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_43 : alphaPart 530 43 = 3861520705025558464738612 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_44 : alphaPart 530 44 = 5355519740627248698330671 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_45 : alphaPart 530 45 = 4924205659934340907765660 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_46 : alphaPart 530 46 = 4242639825342249163185790 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_47 : alphaPart 530 47 = 3988484466240309844972741 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_48 : alphaPart 530 48 = 3885077085259758991934819 := by
  rw [alpha_special_eq_530]
  decide +kernel
theorem alpha_part_530_49 : alphaPart 530 49 = 4340930498566991559519541 := by
  rw [alpha_special_eq_530]
  decide +kernel

def alphaValues530 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4078592490458913783353020 else (if b < 2 then 4099683193377850687877436 else 4868840038931106059447583)) else (if b < 4 then 5215646797179281947248032 else (if b < 5 then 4549943919349314553626640 else 3386469010559860667720773))) else (if b < 9 then (if b < 7 then 4691891411945735193194476 else (if b < 8 then 4855485500682024323542087 else 5095476085217555708073217)) else (if b < 10 then 4069610346730807099142071 else (if b < 11 then 5058897622404442990754119 else 3680107731938580943758518)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5045933167961994453820183 else (if b < 14 then 3920772593078875413260447 else 3831278125893119661262477)) else (if b < 16 then 4468786717732026508508984 else (if b < 17 then 4952565005095162830259080 else 4301565019563255826260731))) else (if b < 21 then (if b < 19 then 6751067682380418363527288 else (if b < 20 then 4097883768569063916563885 else 4678297801776406715112394)) else (if b < 23 then (if b < 22 then 6133812976472377284983991 else 4114056635999823593896701) else (if b < 24 then 3359307284462740599793646 else 3716790067481915273162782))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5915012277267444726759512 else (if b < 27 then 4678131279908347276744083 else 5708191689823237851971371)) else (if b < 29 then 5756179894856558544907713 else (if b < 30 then 6150527099022339714089208 else 3566738970715439285252755))) else (if b < 34 then (if b < 32 then 4736935486037224559632119 else (if b < 33 then 5569879616051335746425319 else 4583898312284327697030630)) else (if b < 35 then 3826975644724814371735906 else (if b < 36 then 4561382736153003123472403 else 4768863217137711330002249)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4820360448673160918313248 else (if b < 39 then 3958157162720568534424476 else 4650073836348518120955884)) else (if b < 41 then 4795741914768159136460755 else (if b < 42 then 4102580406953693300582231 else 5274010281272858211804629))) else (if b < 46 then (if b < 44 then 3861520705025558464738612 else (if b < 45 then 5355519740627248698330671 else 4924205659934340907765660)) else (if b < 48 then (if b < 47 then 4242639825342249163185790 else 3988484466240309844972741) else (if b < 49 then 3885077085259758991934819 else 4340930498566991559519541))))))

theorem alpha_row_530 : alphaRow 530 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 530 380000000000000000000000000 alphaValues530
  · intro b
    fin_cases b
    · exact alpha_part_530_0
    · exact alpha_part_530_1
    · exact alpha_part_530_2
    · exact alpha_part_530_3
    · exact alpha_part_530_4
    · exact alpha_part_530_5
    · exact alpha_part_530_6
    · exact alpha_part_530_7
    · exact alpha_part_530_8
    · exact alpha_part_530_9
    · exact alpha_part_530_10
    · exact alpha_part_530_11
    · exact alpha_part_530_12
    · exact alpha_part_530_13
    · exact alpha_part_530_14
    · exact alpha_part_530_15
    · exact alpha_part_530_16
    · exact alpha_part_530_17
    · exact alpha_part_530_18
    · exact alpha_part_530_19
    · exact alpha_part_530_20
    · exact alpha_part_530_21
    · exact alpha_part_530_22
    · exact alpha_part_530_23
    · exact alpha_part_530_24
    · exact alpha_part_530_25
    · exact alpha_part_530_26
    · exact alpha_part_530_27
    · exact alpha_part_530_28
    · exact alpha_part_530_29
    · exact alpha_part_530_30
    · exact alpha_part_530_31
    · exact alpha_part_530_32
    · exact alpha_part_530_33
    · exact alpha_part_530_34
    · exact alpha_part_530_35
    · exact alpha_part_530_36
    · exact alpha_part_530_37
    · exact alpha_part_530_38
    · exact alpha_part_530_39
    · exact alpha_part_530_40
    · exact alpha_part_530_41
    · exact alpha_part_530_42
    · exact alpha_part_530_43
    · exact alpha_part_530_44
    · exact alpha_part_530_45
    · exact alpha_part_530_46
    · exact alpha_part_530_47
    · exact alpha_part_530_48
    · exact alpha_part_530_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
