module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized591 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (825019031024625159584308 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r981 col / rDen col % 65536))) + (1168761101721596412348016 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r991 col / rDen col % 65536))) + (1247785878534684487318618 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1001 col / rDen col % 65536))) + (1109696271073231276037488 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1011 col / rDen col % 65536))) + (1152264656602261047379813 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1021 col / rDen col % 65536))) + (1213981750832438733617110 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1031 col / rDen col % 65536))) + (817744698559699014372821 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1041 col / rDen col % 65536))) + (1122177716029483744125727 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1051 col / rDen col % 65536))) + (1496834920745200979501365 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1061 col / rDen col % 65536))) + (1198869564074789882160163 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1071 col / rDen col % 65536))) + (1113657046473770819464932 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1081 col / rDen col % 65536))) + (1204217058526101704623977 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1091 col / rDen col % 65536))) + (1293423082905804196886411 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1101 col / rDen col % 65536))) + (1256679575560240600592492 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1111 col / rDen col % 65536))) + (1212040748806236507529060 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1121 col / rDen col % 65536))) + (1234148040237221208234339 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1131 col / rDen col % 65536))) + (1197289671046859491807376 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1141 col / rDen col % 65536))) + (1270336996959641853930150 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1151 col / rDen col % 65536))) + (1205341018347910856961488 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1161 col / rDen col % 65536))) + (1404236736974650822022176 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1171 col / rDen col % 65536))) + (1175109378097896759434890 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1181 col / rDen col % 65536))) + (1212388952090150955899744 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1191 col / rDen col % 65536))) + (1149405762811250148746952 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1201 col / rDen col % 65536))) + (1237944458291197561981132 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1211 col / rDen col % 65536))) + (1196492238105525133083166 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1221 col / rDen col % 65536))) + (1365823964472137033259101 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1231 col / rDen col % 65536))) + (1226766086167092963905424 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1241 col / rDen col % 65536))) + (1204016490322650284089954 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1251 col / rDen col % 65536))) + (1211455160936415893819977 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1261 col / rDen col % 65536))) + (1213725281315220099658796 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1271 col / rDen col % 65536))) + (1273182591125865474343730 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1281 col / rDen col % 65536))) + (1203493609150525851697717 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1291 col / rDen col % 65536))) + (1275918059789106747688588 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1301 col / rDen col % 65536))) + (1129499079109420597644441 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1311 col / rDen col % 65536))) + (1166402092258143300524806 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1321 col / rDen col % 65536))) + (1218003224587743010459726 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1331 col / rDen col % 65536))) + (1138170018567387722894144 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1341 col / rDen col % 65536))) + (1199248931425765876932883 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1351 col / rDen col % 65536))) + (1207966201505346864803296 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1361 col / rDen col % 65536))) + (1215544266373389382448140 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1371 col / rDen col % 65536))) + (876823384894700959133260 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1381 col / rDen col % 65536))) + (1213372870942795650132727 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1391 col / rDen col % 65536))) + (1210262451832425047126947 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1401 col / rDen col % 65536))) + (1249394475795497055604108 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1411 col / rDen col % 65536))) + (1276572391097783275480379 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1421 col / rDen col % 65536))) + (1181383681504668236583517 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1431 col / rDen col % 65536))) + (1209135078577759181128890 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1441 col / rDen col % 65536))) + (1275041268858618904413948 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1451 col / rDen col % 65536))) + (1178220637879979087237568 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177376188508758177709829858 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_591 (col : Nat) : specialized591 col = jrNat 591 col := by
  rfl

def alphaSpecial591 (b : Nat) : Nat :=
  sumNat (fun j => (specialized591 (20*b+j) - if 591 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_591 (b : Nat) : alphaPart 591 b = alphaSpecial591 b := by
  unfold alphaPart alphaSpecial591
  simp only [specialized_correct_591]

theorem alpha_part_591_0 : alphaPart 591 0 = 6066486010301530520505091 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_1 : alphaPart 591 1 = 5886414744175022471186615 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_2 : alphaPart 591 2 = 6137803636044290118159710 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_3 : alphaPart 591 3 = 7445954296710228509094995 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_4 : alphaPart 591 4 = 7262866292839020354127431 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_5 : alphaPart 591 5 = 5420709570613241068692994 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_6 : alphaPart 591 6 = 4680767551173336157247312 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_7 : alphaPart 591 7 = 4078684962924944589209236 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_8 : alphaPart 591 8 = 5912504964905845672165449 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_9 : alphaPart 591 9 = 5169795992838827071506121 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_10 : alphaPart 591 10 = 4951379828009488350866830 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_11 : alphaPart 591 11 = 4960273417198759695140295 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_12 : alphaPart 591 12 = 5365289185985993818718939 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_13 : alphaPart 591 13 = 6591907893083463457396677 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_14 : alphaPart 591 14 = 4187174508297896916718225 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_15 : alphaPart 591 15 = 4731205146214586822291617 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_16 : alphaPart 591 16 = 6531802156837647679249499 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_17 : alphaPart 591 17 = 7104345841420745655350298 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_18 : alphaPart 591 18 = 4746943584181480317614706 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_19 : alphaPart 591 19 = 5547780710265060085904719 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_20 : alphaPart 591 20 = 4256322457982607480741406 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_21 : alphaPart 591 21 = 5742225253826757730074191 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_22 : alphaPart 591 22 = 8347872038195830804526763 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_23 : alphaPart 591 23 = 4914372881302327986780219 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_24 : alphaPart 591 24 = 4212573974393790611705815 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_25 : alphaPart 591 25 = 8234222111902839240485817 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_26 : alphaPart 591 26 = 5515638247985383623405858 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_27 : alphaPart 591 27 = 5312827320309241465933776 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_28 : alphaPart 591 28 = 6153033993399521607428906 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_29 : alphaPart 591 29 = 5599836629875334245413825 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_30 : alphaPart 591 30 = 5372186216933514401159964 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_31 : alphaPart 591 31 = 6185578207167471865547355 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_32 : alphaPart 591 32 = 5560560188831311908016986 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_33 : alphaPart 591 33 = 7016766135553946042163292 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_34 : alphaPart 591 34 = 6826463897021389260283642 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_35 : alphaPart 591 35 = 6390888852608202907342328 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_36 : alphaPart 591 36 = 6779456057104424930901551 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_37 : alphaPart 591 37 = 5263955286296169706885912 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_38 : alphaPart 591 38 = 5493976471237054359449810 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_39 : alphaPart 591 39 = 4505890749991780130604166 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_40 : alphaPart 591 40 = 4742836043740655895852458 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_41 : alphaPart 591 41 = 6038227422797012588207280 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_42 : alphaPart 591 42 = 5808319049980233969611495 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_43 : alphaPart 591 43 = 5097619018689140311212333 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_44 : alphaPart 591 44 = 5706393333326637493814775 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_45 : alphaPart 591 45 = 5981271103048106937669077 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_46 : alphaPart 591 46 = 6256282641067903355046942 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_47 : alphaPart 591 47 = 7217277912177222559763860 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_48 : alphaPart 591 48 = 5122876081965577770450386 := by
  rw [alpha_special_eq_591]
  decide +kernel
theorem alpha_part_591_49 : alphaPart 591 49 = 4942503535482724218514721 := by
  rw [alpha_special_eq_591]
  decide +kernel

def alphaValues591 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6066486010301530520505091 else (if b < 2 then 5886414744175022471186615 else 6137803636044290118159710)) else (if b < 4 then 7445954296710228509094995 else (if b < 5 then 7262866292839020354127431 else 5420709570613241068692994))) else (if b < 9 then (if b < 7 then 4680767551173336157247312 else (if b < 8 then 4078684962924944589209236 else 5912504964905845672165449)) else (if b < 10 then 5169795992838827071506121 else (if b < 11 then 4951379828009488350866830 else 4960273417198759695140295)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5365289185985993818718939 else (if b < 14 then 6591907893083463457396677 else 4187174508297896916718225)) else (if b < 16 then 4731205146214586822291617 else (if b < 17 then 6531802156837647679249499 else 7104345841420745655350298))) else (if b < 21 then (if b < 19 then 4746943584181480317614706 else (if b < 20 then 5547780710265060085904719 else 4256322457982607480741406)) else (if b < 23 then (if b < 22 then 5742225253826757730074191 else 8347872038195830804526763) else (if b < 24 then 4914372881302327986780219 else 4212573974393790611705815))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8234222111902839240485817 else (if b < 27 then 5515638247985383623405858 else 5312827320309241465933776)) else (if b < 29 then 6153033993399521607428906 else (if b < 30 then 5599836629875334245413825 else 5372186216933514401159964))) else (if b < 34 then (if b < 32 then 6185578207167471865547355 else (if b < 33 then 5560560188831311908016986 else 7016766135553946042163292)) else (if b < 35 then 6826463897021389260283642 else (if b < 36 then 6390888852608202907342328 else 6779456057104424930901551)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5263955286296169706885912 else (if b < 39 then 5493976471237054359449810 else 4505890749991780130604166)) else (if b < 41 then 4742836043740655895852458 else (if b < 42 then 6038227422797012588207280 else 5808319049980233969611495))) else (if b < 46 then (if b < 44 then 5097619018689140311212333 else (if b < 45 then 5706393333326637493814775 else 5981271103048106937669077)) else (if b < 48 then (if b < 47 then 6256282641067903355046942 else 7217277912177222559763860) else (if b < 49 then 5122876081965577770450386 else 4942503535482724218514721))))))

theorem alpha_row_591 : alphaRow 591 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 591 380000000000000000000000000 alphaValues591
  · intro b
    fin_cases b
    · exact alpha_part_591_0
    · exact alpha_part_591_1
    · exact alpha_part_591_2
    · exact alpha_part_591_3
    · exact alpha_part_591_4
    · exact alpha_part_591_5
    · exact alpha_part_591_6
    · exact alpha_part_591_7
    · exact alpha_part_591_8
    · exact alpha_part_591_9
    · exact alpha_part_591_10
    · exact alpha_part_591_11
    · exact alpha_part_591_12
    · exact alpha_part_591_13
    · exact alpha_part_591_14
    · exact alpha_part_591_15
    · exact alpha_part_591_16
    · exact alpha_part_591_17
    · exact alpha_part_591_18
    · exact alpha_part_591_19
    · exact alpha_part_591_20
    · exact alpha_part_591_21
    · exact alpha_part_591_22
    · exact alpha_part_591_23
    · exact alpha_part_591_24
    · exact alpha_part_591_25
    · exact alpha_part_591_26
    · exact alpha_part_591_27
    · exact alpha_part_591_28
    · exact alpha_part_591_29
    · exact alpha_part_591_30
    · exact alpha_part_591_31
    · exact alpha_part_591_32
    · exact alpha_part_591_33
    · exact alpha_part_591_34
    · exact alpha_part_591_35
    · exact alpha_part_591_36
    · exact alpha_part_591_37
    · exact alpha_part_591_38
    · exact alpha_part_591_39
    · exact alpha_part_591_40
    · exact alpha_part_591_41
    · exact alpha_part_591_42
    · exact alpha_part_591_43
    · exact alpha_part_591_44
    · exact alpha_part_591_45
    · exact alpha_part_591_46
    · exact alpha_part_591_47
    · exact alpha_part_591_48
    · exact alpha_part_591_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
