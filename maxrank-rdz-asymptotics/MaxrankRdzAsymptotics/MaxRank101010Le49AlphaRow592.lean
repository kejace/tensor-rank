module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized592 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1330185228393699319236103 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r982 col / rDen col % 65536))) + (1118337416178432637409436 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r992 col / rDen col % 65536))) + (1183021233855764728590694 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1002 col / rDen col % 65536))) + (1218830238878551455113248 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1012 col / rDen col % 65536))) + (1174742199539690488809610 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1022 col / rDen col % 65536))) + (1233357880898615365511700 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1032 col / rDen col % 65536))) + (1341953241872044129483802 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1042 col / rDen col % 65536))) + (1020215841460793885360320 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1052 col / rDen col % 65536))) + (1092107235774128626907998 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1062 col / rDen col % 65536))) + (1062766257056549645007679 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1072 col / rDen col % 65536))) + (1089423832478559766395232 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1082 col / rDen col % 65536))) + (1194561541729808604149599 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1092 col / rDen col % 65536))) + (1164005091308243330884203 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1102 col / rDen col % 65536))) + (1130217493446809904659120 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1112 col / rDen col % 65536))) + (1325333545249425716290724 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1122 col / rDen col % 65536))) + (1182895464464144654162657 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1132 col / rDen col % 65536))) + (1212841973828512295953112 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1142 col / rDen col % 65536))) + (1181094136176803091008712 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1152 col / rDen col % 65536))) + (1204813113328499759446436 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1162 col / rDen col % 65536))) + (1102251605700699769338376 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1172 col / rDen col % 65536))) + (1323105019040324722808614 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1182 col / rDen col % 65536))) + (1207787709699353638234445 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1192 col / rDen col % 65536))) + (1173824962414770810935256 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1202 col / rDen col % 65536))) + (1321451193525518754459682 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1212 col / rDen col % 65536))) + (1220143051618773332861398 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1222 col / rDen col % 65536))) + (1479831349350120318549331 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1232 col / rDen col % 65536))) + (1318342720481193419060021 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1242 col / rDen col % 65536))) + (1169124639790943282285074 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1252 col / rDen col % 65536))) + (1124620598126666525601253 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1262 col / rDen col % 65536))) + (1175634841335260865814839 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1272 col / rDen col % 65536))) + (1086886485067818824022616 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1282 col / rDen col % 65536))) + (1246769460311215935560137 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1292 col / rDen col % 65536))) + (1279687951183307626261228 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1302 col / rDen col % 65536))) + (1241432222724207147000676 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1312 col / rDen col % 65536))) + (1177210114924069346818656 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1322 col / rDen col % 65536))) + (1386991024449191121895926 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1332 col / rDen col % 65536))) + (1131337277409891253216320 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1342 col / rDen col % 65536))) + (1185392692657630433248437 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1352 col / rDen col % 65536))) + (1212941289696944496190576 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1362 col / rDen col % 65536))) + (1196950114960055062195789 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1372 col / rDen col % 65536))) + (1401371321702048412129868 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1382 col / rDen col % 65536))) + (1218432159929922607032412 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1392 col / rDen col % 65536))) + (1207734652055778651865987 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1402 col / rDen col % 65536))) + (1201912086372161400707272 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1412 col / rDen col % 65536))) + (1285250297997876307035354 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1422 col / rDen col % 65536))) + (1051152203844838462558811 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1432 col / rDen col % 65536))) + (1247797605038608849170176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1442 col / rDen col % 65536))) + (1234273411623369622738364 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1452 col / rDen col % 65536))) + (1229011367294073138227440 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177563768604652177694219832 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_592 (col : Nat) : specialized592 col = jrNat 592 col := by
  rfl

def alphaSpecial592 (b : Nat) : Nat :=
  sumNat (fun j => (specialized592 (20*b+j) - if 592 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_592 (b : Nat) : alphaPart 592 b = alphaSpecial592 b := by
  unfold alphaPart alphaSpecial592
  simp only [specialized_correct_592]

theorem alpha_part_592_0 : alphaPart 592 0 = 5187456200906662849400524 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_1 : alphaPart 592 1 = 5748603195410137651645592 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_2 : alphaPart 592 2 = 6808904689165551639824196 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_3 : alphaPart 592 3 = 5590976245357561202292113 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_4 : alphaPart 592 4 = 4858994710281487459483687 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_5 : alphaPart 592 5 = 5305915919276559413053548 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_6 : alphaPart 592 6 = 5296447819753440448726532 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_7 : alphaPart 592 7 = 5530462712742846542821250 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_8 : alphaPart 592 8 = 5988127762695820841271764 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_9 : alphaPart 592 9 = 8197938168622494375113118 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_10 : alphaPart 592 10 = 4555273019951578005086487 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_11 : alphaPart 592 11 = 3625883092359607590619840 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_12 : alphaPart 592 12 = 4918960352415541146116081 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_13 : alphaPart 592 13 = 5347232503372632345743844 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_14 : alphaPart 592 14 = 6285724445297512182505950 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_15 : alphaPart 592 15 = 5682243875602636098479098 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_16 : alphaPart 592 16 = 5228947929683657341701908 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_17 : alphaPart 592 17 = 5261856770835757007349094 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_18 : alphaPart 592 18 = 3634238030838093673521044 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_19 : alphaPart 592 19 = 6859502790124709501145282 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_20 : alphaPart 592 20 = 5999038789456486600832025 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_21 : alphaPart 592 21 = 4187509609916716138530706 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_22 : alphaPart 592 22 = 4471461891102359037671556 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_23 : alphaPart 592 23 = 5152770639233085284623359 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_24 : alphaPart 592 24 = 5671299800111056934292205 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_25 : alphaPart 592 25 = 4156266795083498023141303 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_26 : alphaPart 592 26 = 5552795809744373233759594 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_27 : alphaPart 592 27 = 5086824089347929636157681 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_28 : alphaPart 592 28 = 4478319714460433381507267 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_29 : alphaPart 592 29 = 5383435982411024192487444 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_30 : alphaPart 592 30 = 6165162588116332764445452 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_31 : alphaPart 592 31 = 5268575754659523022368517 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_32 : alphaPart 592 32 = 6481907280513213097025076 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_33 : alphaPart 592 33 = 3733420115175178729299123 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_34 : alphaPart 592 34 = 3805482950803461277993689 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_35 : alphaPart 592 35 = 4590139864193447436209195 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_36 : alphaPart 592 36 = 6044873114850812524446800 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_37 : alphaPart 592 37 = 5718495991114241322703101 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_38 : alphaPart 592 38 = 4626847978308180652535318 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_39 : alphaPart 592 39 = 5252923843560624927484688 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_40 : alphaPart 592 40 = 6015325942538215365530849 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_41 : alphaPart 592 41 = 5741050351282471530951632 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_42 : alphaPart 592 42 = 5570520167982937035014620 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_43 : alphaPart 592 43 = 5858655283191656809188492 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_44 : alphaPart 592 44 = 3922993907178360204409799 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_45 : alphaPart 592 45 = 5670745383722261884149112 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_46 : alphaPart 592 46 = 4961322260446763240651077 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_47 : alphaPart 592 47 = 5758497445942060151184953 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_48 : alphaPart 592 48 = 4971317594794324413340267 := by
  rw [alpha_special_eq_592]
  decide +kernel
theorem alpha_part_592_49 : alphaPart 592 49 = 5054590095729561731155132 := by
  rw [alpha_special_eq_592]
  decide +kernel

def alphaValues592 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5187456200906662849400524 else (if b < 2 then 5748603195410137651645592 else 6808904689165551639824196)) else (if b < 4 then 5590976245357561202292113 else (if b < 5 then 4858994710281487459483687 else 5305915919276559413053548))) else (if b < 9 then (if b < 7 then 5296447819753440448726532 else (if b < 8 then 5530462712742846542821250 else 5988127762695820841271764)) else (if b < 10 then 8197938168622494375113118 else (if b < 11 then 4555273019951578005086487 else 3625883092359607590619840)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4918960352415541146116081 else (if b < 14 then 5347232503372632345743844 else 6285724445297512182505950)) else (if b < 16 then 5682243875602636098479098 else (if b < 17 then 5228947929683657341701908 else 5261856770835757007349094))) else (if b < 21 then (if b < 19 then 3634238030838093673521044 else (if b < 20 then 6859502790124709501145282 else 5999038789456486600832025)) else (if b < 23 then (if b < 22 then 4187509609916716138530706 else 4471461891102359037671556) else (if b < 24 then 5152770639233085284623359 else 5671299800111056934292205))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4156266795083498023141303 else (if b < 27 then 5552795809744373233759594 else 5086824089347929636157681)) else (if b < 29 then 4478319714460433381507267 else (if b < 30 then 5383435982411024192487444 else 6165162588116332764445452))) else (if b < 34 then (if b < 32 then 5268575754659523022368517 else (if b < 33 then 6481907280513213097025076 else 3733420115175178729299123)) else (if b < 35 then 3805482950803461277993689 else (if b < 36 then 4590139864193447436209195 else 6044873114850812524446800)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5718495991114241322703101 else (if b < 39 then 4626847978308180652535318 else 5252923843560624927484688)) else (if b < 41 then 6015325942538215365530849 else (if b < 42 then 5741050351282471530951632 else 5570520167982937035014620))) else (if b < 46 then (if b < 44 then 5858655283191656809188492 else (if b < 45 then 3922993907178360204409799 else 5670745383722261884149112)) else (if b < 48 then (if b < 47 then 4961322260446763240651077 else 5758497445942060151184953) else (if b < 49 then 4971317594794324413340267 else 5054590095729561731155132))))))

theorem alpha_row_592 : alphaRow 592 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 592 380000000000000000000000000 alphaValues592
  · intro b
    fin_cases b
    · exact alpha_part_592_0
    · exact alpha_part_592_1
    · exact alpha_part_592_2
    · exact alpha_part_592_3
    · exact alpha_part_592_4
    · exact alpha_part_592_5
    · exact alpha_part_592_6
    · exact alpha_part_592_7
    · exact alpha_part_592_8
    · exact alpha_part_592_9
    · exact alpha_part_592_10
    · exact alpha_part_592_11
    · exact alpha_part_592_12
    · exact alpha_part_592_13
    · exact alpha_part_592_14
    · exact alpha_part_592_15
    · exact alpha_part_592_16
    · exact alpha_part_592_17
    · exact alpha_part_592_18
    · exact alpha_part_592_19
    · exact alpha_part_592_20
    · exact alpha_part_592_21
    · exact alpha_part_592_22
    · exact alpha_part_592_23
    · exact alpha_part_592_24
    · exact alpha_part_592_25
    · exact alpha_part_592_26
    · exact alpha_part_592_27
    · exact alpha_part_592_28
    · exact alpha_part_592_29
    · exact alpha_part_592_30
    · exact alpha_part_592_31
    · exact alpha_part_592_32
    · exact alpha_part_592_33
    · exact alpha_part_592_34
    · exact alpha_part_592_35
    · exact alpha_part_592_36
    · exact alpha_part_592_37
    · exact alpha_part_592_38
    · exact alpha_part_592_39
    · exact alpha_part_592_40
    · exact alpha_part_592_41
    · exact alpha_part_592_42
    · exact alpha_part_592_43
    · exact alpha_part_592_44
    · exact alpha_part_592_45
    · exact alpha_part_592_46
    · exact alpha_part_592_47
    · exact alpha_part_592_48
    · exact alpha_part_592_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
