module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized595 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177167045752054762798177099 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_595 (col : Nat) : specialized595 col = jrNat 595 col := by
  rfl

def alphaSpecial595 (b : Nat) : Nat :=
  sumNat (fun j => (specialized595 (20*b+j) - if 595 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_595 (b : Nat) : alphaPart 595 b = alphaSpecial595 b := by
  unfold alphaPart alphaSpecial595
  simp only [specialized_correct_595]

theorem alpha_part_595_0 : alphaPart 595 0 = 4835176229598554466574842 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_1 : alphaPart 595 1 = 6571934047442863499949060 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_2 : alphaPart 595 2 = 4941015468779207964570571 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_3 : alphaPart 595 3 = 5900263328419053185839349 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_4 : alphaPart 595 4 = 5768266654614546878473115 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_5 : alphaPart 595 5 = 5224166471526701318116371 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_6 : alphaPart 595 6 = 5716485319781817325165116 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_7 : alphaPart 595 7 = 5875252434309018847013201 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_8 : alphaPart 595 8 = 7222669451896663060943161 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_9 : alphaPart 595 9 = 5119447727541380692718345 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_10 : alphaPart 595 10 = 5400831665152295354616334 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_11 : alphaPart 595 11 = 5800115230481353553277428 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_12 : alphaPart 595 12 = 5135543655932433342969612 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_13 : alphaPart 595 13 = 6507875669969364591273942 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_14 : alphaPart 595 14 = 5482599860225012552484151 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_15 : alphaPart 595 15 = 3767803631178444675896025 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_16 : alphaPart 595 16 = 4232463897676894619178754 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_17 : alphaPart 595 17 = 6442517506478889629047066 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_18 : alphaPart 595 18 = 4901154966150866713165891 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_19 : alphaPart 595 19 = 5614526897380261747155096 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_20 : alphaPart 595 20 = 6498749255228691227765016 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_21 : alphaPart 595 21 = 5895777904670427051429576 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_22 : alphaPart 595 22 = 5509756232809381645368615 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_23 : alphaPart 595 23 = 4939900110157424814993927 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_24 : alphaPart 595 24 = 6567185412312636198133431 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_25 : alphaPart 595 25 = 6936834177671710058495517 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_26 : alphaPart 595 26 = 6102145500195732615880808 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_27 : alphaPart 595 27 = 5113242432678473163650894 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_28 : alphaPart 595 28 = 6089535955548510908656816 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_29 : alphaPart 595 29 = 5528443314292216738033445 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_30 : alphaPart 595 30 = 6953319121981381927123271 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_31 : alphaPart 595 31 = 5347178133031243817054567 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_32 : alphaPart 595 32 = 5921159329107253971723102 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_33 : alphaPart 595 33 = 5091269511710434763393890 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_34 : alphaPart 595 34 = 5196459772595664171334880 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_35 : alphaPart 595 35 = 5616146595086396397438078 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_36 : alphaPart 595 36 = 6352011469699950367751964 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_37 : alphaPart 595 37 = 5086110446902581361808569 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_38 : alphaPart 595 38 = 5940899508441440136367802 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_39 : alphaPart 595 39 = 5626552520062098800507026 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_40 : alphaPart 595 40 = 6881221009471504045133216 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_41 : alphaPart 595 41 = 6240357055083688406749446 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_42 : alphaPart 595 42 = 4884812087966564627044074 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_43 : alphaPart 595 43 = 4319878766822964423447575 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_44 : alphaPart 595 44 = 5325324920856509622877525 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_45 : alphaPart 595 45 = 6104312964967303129788478 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_46 : alphaPart 595 46 = 6280411762459740941183443 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_47 : alphaPart 595 47 = 6747794195394971603528294 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_48 : alphaPart 595 48 = 6078184833907844469433981 := by
  rw [alpha_special_eq_595]
  decide +kernel
theorem alpha_part_595_49 : alphaPart 595 49 = 4810253820269350222010232 := by
  rw [alpha_special_eq_595]
  decide +kernel

def alphaValues595 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4835176229598554466574842 else (if b < 2 then 6571934047442863499949060 else 4941015468779207964570571)) else (if b < 4 then 5900263328419053185839349 else (if b < 5 then 5768266654614546878473115 else 5224166471526701318116371))) else (if b < 9 then (if b < 7 then 5716485319781817325165116 else (if b < 8 then 5875252434309018847013201 else 7222669451896663060943161)) else (if b < 10 then 5119447727541380692718345 else (if b < 11 then 5400831665152295354616334 else 5800115230481353553277428)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5135543655932433342969612 else (if b < 14 then 6507875669969364591273942 else 5482599860225012552484151)) else (if b < 16 then 3767803631178444675896025 else (if b < 17 then 4232463897676894619178754 else 6442517506478889629047066))) else (if b < 21 then (if b < 19 then 4901154966150866713165891 else (if b < 20 then 5614526897380261747155096 else 6498749255228691227765016)) else (if b < 23 then (if b < 22 then 5895777904670427051429576 else 5509756232809381645368615) else (if b < 24 then 4939900110157424814993927 else 6567185412312636198133431))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6936834177671710058495517 else (if b < 27 then 6102145500195732615880808 else 5113242432678473163650894)) else (if b < 29 then 6089535955548510908656816 else (if b < 30 then 5528443314292216738033445 else 6953319121981381927123271))) else (if b < 34 then (if b < 32 then 5347178133031243817054567 else (if b < 33 then 5921159329107253971723102 else 5091269511710434763393890)) else (if b < 35 then 5196459772595664171334880 else (if b < 36 then 5616146595086396397438078 else 6352011469699950367751964)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5086110446902581361808569 else (if b < 39 then 5940899508441440136367802 else 5626552520062098800507026)) else (if b < 41 then 6881221009471504045133216 else (if b < 42 then 6240357055083688406749446 else 4884812087966564627044074))) else (if b < 46 then (if b < 44 then 4319878766822964423447575 else (if b < 45 then 5325324920856509622877525 else 6104312964967303129788478)) else (if b < 48 then (if b < 47 then 6280411762459740941183443 else 6747794195394971603528294) else (if b < 49 then 6078184833907844469433981 else 4810253820269350222010232))))))

theorem alpha_row_595 : alphaRow 595 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 595 380000000000000000000000000 alphaValues595
  · intro b
    fin_cases b
    · exact alpha_part_595_0
    · exact alpha_part_595_1
    · exact alpha_part_595_2
    · exact alpha_part_595_3
    · exact alpha_part_595_4
    · exact alpha_part_595_5
    · exact alpha_part_595_6
    · exact alpha_part_595_7
    · exact alpha_part_595_8
    · exact alpha_part_595_9
    · exact alpha_part_595_10
    · exact alpha_part_595_11
    · exact alpha_part_595_12
    · exact alpha_part_595_13
    · exact alpha_part_595_14
    · exact alpha_part_595_15
    · exact alpha_part_595_16
    · exact alpha_part_595_17
    · exact alpha_part_595_18
    · exact alpha_part_595_19
    · exact alpha_part_595_20
    · exact alpha_part_595_21
    · exact alpha_part_595_22
    · exact alpha_part_595_23
    · exact alpha_part_595_24
    · exact alpha_part_595_25
    · exact alpha_part_595_26
    · exact alpha_part_595_27
    · exact alpha_part_595_28
    · exact alpha_part_595_29
    · exact alpha_part_595_30
    · exact alpha_part_595_31
    · exact alpha_part_595_32
    · exact alpha_part_595_33
    · exact alpha_part_595_34
    · exact alpha_part_595_35
    · exact alpha_part_595_36
    · exact alpha_part_595_37
    · exact alpha_part_595_38
    · exact alpha_part_595_39
    · exact alpha_part_595_40
    · exact alpha_part_595_41
    · exact alpha_part_595_42
    · exact alpha_part_595_43
    · exact alpha_part_595_44
    · exact alpha_part_595_45
    · exact alpha_part_595_46
    · exact alpha_part_595_47
    · exact alpha_part_595_48
    · exact alpha_part_595_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
