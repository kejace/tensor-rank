module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized594 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1051491981992069303268034 * (r5 col / rDen col % 65536) + 1292057141140389844277740 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r984 col / rDen col % 65536))) + (1345747026471934186283984 * (r15 col / rDen col % 65536) + 1271023110552870114273800 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r994 col / rDen col % 65536))) + (1225035611230574459815258 * (r25 col / rDen col % 65536) + 1263791506393684886299243 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1004 col / rDen col % 65536))) + (1235154218166579578866240 * (r35 col / rDen col % 65536) + 1193468028998740207737988 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1014 col / rDen col % 65536))) + (1192436091585017130541433 * (r45 col / rDen col % 65536) + 1181098914655859396584843 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1024 col / rDen col % 65536))) + (1198603143983414860438063 * (r55 col / rDen col % 65536) + 1127208309967544496907396 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1034 col / rDen col % 65536))) + (1462583747454841057515449 * (r65 col / rDen col % 65536) + 1329891716928466563337713 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1044 col / rDen col % 65536))) + (1438203636002633776683640 * (r75 col / rDen col % 65536) + 1451604279859038978622976 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1054 col / rDen col % 65536))) + (1396043122775023744813297 * (r85 col / rDen col % 65536) + 1309478615912796869143624 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1064 col / rDen col % 65536))) + (1160339175433373707734724 * (r95 col / rDen col % 65536) + 1213012589685896420512156 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1074 col / rDen col % 65536))) + (987877379021325735256816 * (r105 col / rDen col % 65536) + 1332644923699389889542976 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1084 col / rDen col % 65536))) + (1208177293201076657803418 * (r115 col / rDen col % 65536) + 1202120331953074200545482 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1094 col / rDen col % 65536))) + (1174266719811525664327084 * (r125 col / rDen col % 65536) + 1190093020081321408440292 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1104 col / rDen col % 65536))) + (1121559425446630338262440 * (r135 col / rDen col % 65536) + 1160757868052837198408462 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1114 col / rDen col % 65536))) + (1182365241535429073014351 * (r145 col / rDen col % 65536) + 1224813712778085433267651 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1124 col / rDen col % 65536))) + (1333104114768011884656234 * (r155 col / rDen col % 65536) + 1485310824009421728399024 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1134 col / rDen col % 65536))) + (1214333735054911363491136 * (r165 col / rDen col % 65536) + 1279464770116304440196416 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1144 col / rDen col % 65536))) + (1185904406874319860218052 * (r175 col / rDen col % 65536) + 1225887269525882993021944 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1154 col / rDen col % 65536))) + (1212860770146001370373996 * (r185 col / rDen col % 65536) + 1265770915927439606051721 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1164 col / rDen col % 65536))) + (1059606943440423307184146 * (r195 col / rDen col % 65536) + 1198415051868123919410802 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1174 col / rDen col % 65536))) + (1128799840634469452279893 * (r205 col / rDen col % 65536) + 1206150256986165445029610 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1184 col / rDen col % 65536))) + (1210462502623552890532411 * (r215 col / rDen col % 65536) + 1234892301420333597815011 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1194 col / rDen col % 65536))) + (1141487581987930017311888 * (r225 col / rDen col % 65536) + 1265451343019985058420040 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1204 col / rDen col % 65536))) + (1181543675322157725699595 * (r235 col / rDen col % 65536) + 1188485805816715290118554 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1214 col / rDen col % 65536))) + (1213307543833404386240724 * (r245 col / rDen col % 65536) + 1162306658618063322717896 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1224 col / rDen col % 65536))) + (995582463006562532153101 * (r255 col / rDen col % 65536) + 1413738258669726280912471 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1234 col / rDen col % 65536))) + (1384474299508424544057217 * (r265 col / rDen col % 65536) + 1208199100674722427860287 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1244 col / rDen col % 65536))) + (1341265318489855649492356 * (r275 col / rDen col % 65536) + 1020657800094570896061436 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1254 col / rDen col % 65536))) + (1037177715744793444341019 * (r285 col / rDen col % 65536) + 1388786094478805113190995 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1264 col / rDen col % 65536))) + (1224217827981576646175638 * (r295 col / rDen col % 65536) + 1251138558015791779049692 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1274 col / rDen col % 65536))) + (1072030123788045006922266 * (r305 col / rDen col % 65536) + 1214186558805544455034846 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1284 col / rDen col % 65536))) + (1193060437055414919745789 * (r315 col / rDen col % 65536) + 1118281379834369792235487 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1294 col / rDen col % 65536))) + (1276709277321793580578960 * (r325 col / rDen col % 65536) + 1138636835482341903702108 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1304 col / rDen col % 65536))) + (1250056249120547966776471 * (r335 col / rDen col % 65536) + 1190448115374237142516732 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1314 col / rDen col % 65536))) + (1214056557826686500809141 * (r345 col / rDen col % 65536) + 1223060010984613574867158 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1324 col / rDen col % 65536))) + (991032043986921228923851 * (r355 col / rDen col % 65536) + 1058475395158127950878721 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1334 col / rDen col % 65536))) + (1277234182683357824164576 * (r365 col / rDen col % 65536) + 1222379979489872166373726 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1344 col / rDen col % 65536))) + (1233608885439274916610944 * (r375 col / rDen col % 65536) + 1266086481915532102973568 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1354 col / rDen col % 65536))) + (1180199069593453113130000 * (r385 col / rDen col % 65536) + 1256300682167115410514318 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1364 col / rDen col % 65536))) + (1246936422187183085085604 * (r395 col / rDen col % 65536) + 1169474218627290895396300 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1374 col / rDen col % 65536))) + (1459729071371954592063036 * (r405 col / rDen col % 65536) + 1081980855518988371071601 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1384 col / rDen col % 65536))) + (1209034670070632286155053 * (r415 col / rDen col % 65536) + 1210125668920233783814287 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1394 col / rDen col % 65536))) + (1209793247134509511072306 * (r425 col / rDen col % 65536) + 1240303539687543500790476 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1404 col / rDen col % 65536))) + (1266355971652956622032760 * (r435 col / rDen col % 65536) + 1018911406943240399241012 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1414 col / rDen col % 65536))) + (1237043343707282117736025 * (r445 col / rDen col % 65536) + 1209210049693475666784724 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1424 col / rDen col % 65536))) + (1059927816499666459482050 * (r455 col / rDen col % 65536) + 1212980792643350860758894 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1434 col / rDen col % 65536))) + (1214526760823012231175982 * (r465 col / rDen col % 65536) + 1214424071277215595287665 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1444 col / rDen col % 65536))) + (1442751396183340149293829 * (r475 col / rDen col % 65536) + 1083533209582645251451661 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1454 col / rDen col % 65536))) + (1170798911552357633328192 * (r485 col / rDen col % 65536) + 1028660944313997817885752 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178687902312192858652497501 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_594 (col : Nat) : specialized594 col = jrNat 594 col := by
  rfl

def alphaSpecial594 (b : Nat) : Nat :=
  sumNat (fun j => (specialized594 (20*b+j) - if 594 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_594 (b : Nat) : alphaPart 594 b = alphaSpecial594 b := by
  unfold alphaPart alphaSpecial594
  simp only [specialized_correct_594]

theorem alpha_part_594_0 : alphaPart 594 0 = 5955766103015822627556180 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_1 : alphaPart 594 1 = 6920315426090988787575734 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_2 : alphaPart 594 2 = 7510783655325616969214967 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_3 : alphaPart 594 3 = 6520184420419881671971784 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_4 : alphaPart 594 4 = 6006599448189191401600204 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_5 : alphaPart 594 5 = 5043597780918054531037687 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_6 : alphaPart 594 6 = 4734703354512545740231773 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_7 : alphaPart 594 7 = 5656806120806687096894157 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_8 : alphaPart 594 8 = 5254383104879538471745369 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_9 : alphaPart 594 9 = 6996868073609665556077335 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_10 : alphaPart 594 10 = 5851768956186959070007686 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_11 : alphaPart 594 11 = 7176437987733102670976780 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_12 : alphaPart 594 12 = 5411935891219262715806436 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_13 : alphaPart 594 13 = 4631563760817204464118022 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_14 : alphaPart 594 14 = 6553997151602515116576856 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_15 : alphaPart 594 15 = 5306076253840504608197409 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_16 : alphaPart 594 16 = 5391656017707814764936573 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_17 : alphaPart 594 17 = 7129091592731954484874663 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_18 : alphaPart 594 18 = 5781557027697858204642545 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_19 : alphaPart 594 19 = 6980567622317986943835228 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_20 : alphaPart 594 20 = 6243148004838929636793400 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_21 : alphaPart 594 21 = 5850568371013131743533515 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_22 : alphaPart 594 22 = 5622038828127782425587419 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_23 : alphaPart 594 23 = 4876272827873990352184108 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_24 : alphaPart 594 24 = 4590239950848619161219956 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_25 : alphaPart 594 25 = 6297545525923728664247296 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_26 : alphaPart 594 26 = 5485983806625127041618396 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_27 : alphaPart 594 27 = 5985851432100293039379456 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_28 : alphaPart 594 28 = 6334155737678915563542298 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_29 : alphaPart 594 29 = 6325968830854681992803982 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_30 : alphaPart 594 30 = 6752830539539486165584363 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_31 : alphaPart 594 31 = 6165272520152444202185349 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_32 : alphaPart 594 32 = 6430117576901793387163791 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_33 : alphaPart 594 33 = 5996468100164770620622876 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_34 : alphaPart 594 34 = 5468504440515078911638743 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_35 : alphaPart 594 35 = 8221146959029750579857915 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_36 : alphaPart 594 36 = 7551267183218905630994234 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_37 : alphaPart 594 37 = 3801759652182774282645818 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_38 : alphaPart 594 38 = 4437875924331571670109078 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_39 : alphaPart 594 39 = 6162466437157002718144987 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_40 : alphaPart 594 40 = 6775971893035041015566026 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_41 : alphaPart 594 41 = 7026514823460909008169995 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_42 : alphaPart 594 42 = 4348521640913551933361120 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_43 : alphaPart 594 43 = 7088516781114364096908396 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_44 : alphaPart 594 44 = 6439874891103522664872072 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_45 : alphaPart 594 45 = 7968160423972463399094384 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_46 : alphaPart 594 46 = 6863075768908836112680491 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_47 : alphaPart 594 47 = 6517968133890725831624186 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_48 : alphaPart 594 48 = 6082946643728762876254241 := by
  rw [alpha_special_eq_594]
  decide +kernel
theorem alpha_part_594_49 : alphaPart 594 49 = 4827527124189239308266938 := by
  rw [alpha_special_eq_594]
  decide +kernel

def alphaValues594 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5955766103015822627556180 else (if b < 2 then 6920315426090988787575734 else 7510783655325616969214967)) else (if b < 4 then 6520184420419881671971784 else (if b < 5 then 6006599448189191401600204 else 5043597780918054531037687))) else (if b < 9 then (if b < 7 then 4734703354512545740231773 else (if b < 8 then 5656806120806687096894157 else 5254383104879538471745369)) else (if b < 10 then 6996868073609665556077335 else (if b < 11 then 5851768956186959070007686 else 7176437987733102670976780)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5411935891219262715806436 else (if b < 14 then 4631563760817204464118022 else 6553997151602515116576856)) else (if b < 16 then 5306076253840504608197409 else (if b < 17 then 5391656017707814764936573 else 7129091592731954484874663))) else (if b < 21 then (if b < 19 then 5781557027697858204642545 else (if b < 20 then 6980567622317986943835228 else 6243148004838929636793400)) else (if b < 23 then (if b < 22 then 5850568371013131743533515 else 5622038828127782425587419) else (if b < 24 then 4876272827873990352184108 else 4590239950848619161219956))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6297545525923728664247296 else (if b < 27 then 5485983806625127041618396 else 5985851432100293039379456)) else (if b < 29 then 6334155737678915563542298 else (if b < 30 then 6325968830854681992803982 else 6752830539539486165584363))) else (if b < 34 then (if b < 32 then 6165272520152444202185349 else (if b < 33 then 6430117576901793387163791 else 5996468100164770620622876)) else (if b < 35 then 5468504440515078911638743 else (if b < 36 then 8221146959029750579857915 else 7551267183218905630994234)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3801759652182774282645818 else (if b < 39 then 4437875924331571670109078 else 6162466437157002718144987)) else (if b < 41 then 6775971893035041015566026 else (if b < 42 then 7026514823460909008169995 else 4348521640913551933361120))) else (if b < 46 then (if b < 44 then 7088516781114364096908396 else (if b < 45 then 6439874891103522664872072 else 7968160423972463399094384)) else (if b < 48 then (if b < 47 then 6863075768908836112680491 else 6517968133890725831624186) else (if b < 49 then 6082946643728762876254241 else 4827527124189239308266938))))))

theorem alpha_row_594 : alphaRow 594 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 594 380000000000000000000000000 alphaValues594
  · intro b
    fin_cases b
    · exact alpha_part_594_0
    · exact alpha_part_594_1
    · exact alpha_part_594_2
    · exact alpha_part_594_3
    · exact alpha_part_594_4
    · exact alpha_part_594_5
    · exact alpha_part_594_6
    · exact alpha_part_594_7
    · exact alpha_part_594_8
    · exact alpha_part_594_9
    · exact alpha_part_594_10
    · exact alpha_part_594_11
    · exact alpha_part_594_12
    · exact alpha_part_594_13
    · exact alpha_part_594_14
    · exact alpha_part_594_15
    · exact alpha_part_594_16
    · exact alpha_part_594_17
    · exact alpha_part_594_18
    · exact alpha_part_594_19
    · exact alpha_part_594_20
    · exact alpha_part_594_21
    · exact alpha_part_594_22
    · exact alpha_part_594_23
    · exact alpha_part_594_24
    · exact alpha_part_594_25
    · exact alpha_part_594_26
    · exact alpha_part_594_27
    · exact alpha_part_594_28
    · exact alpha_part_594_29
    · exact alpha_part_594_30
    · exact alpha_part_594_31
    · exact alpha_part_594_32
    · exact alpha_part_594_33
    · exact alpha_part_594_34
    · exact alpha_part_594_35
    · exact alpha_part_594_36
    · exact alpha_part_594_37
    · exact alpha_part_594_38
    · exact alpha_part_594_39
    · exact alpha_part_594_40
    · exact alpha_part_594_41
    · exact alpha_part_594_42
    · exact alpha_part_594_43
    · exact alpha_part_594_44
    · exact alpha_part_594_45
    · exact alpha_part_594_46
    · exact alpha_part_594_47
    · exact alpha_part_594_48
    · exact alpha_part_594_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
