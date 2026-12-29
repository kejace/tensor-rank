module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized515 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1135845316160509932081196 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r491 col / rDen col % 65536) + 1104973691581115632000132 * (r985 col / rDen col % 65536))) + (1212838734728393377525320 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r501 col / rDen col % 65536) + 1197519297923427307544298 * (r995 col / rDen col % 65536))) + (1181899494919775205026938 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r511 col / rDen col % 65536) + 1232652458084242693865263 * (r1005 col / rDen col % 65536))) + (1265002927722051212936518 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r521 col / rDen col % 65536) + 1233340744890147146474377 * (r1015 col / rDen col % 65536))) + (988162107618657190747439 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r531 col / rDen col % 65536) + 1285162086928868268807073 * (r1025 col / rDen col % 65536))) + (1117106677931922724294924 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r541 col / rDen col % 65536) + 1377701664850315916938156 * (r1035 col / rDen col % 65536))) + (1187191254152935523290464 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r551 col / rDen col % 65536) + 1188772704503548032269808 * (r1045 col / rDen col % 65536))) + (1182923348237349292521208 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r561 col / rDen col % 65536) + 915722365909313642603776 * (r1055 col / rDen col % 65536))) + (1201445138597657944915037 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r571 col / rDen col % 65536) + 1301516798672336318828248 * (r1065 col / rDen col % 65536))) + (1511569341597396074136115 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r581 col / rDen col % 65536) + 1191827604879087168712891 * (r1075 col / rDen col % 65536))) + (1205645479700549138686210 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r591 col / rDen col % 65536) + 1199496413989802100101536 * (r1085 col / rDen col % 65536))) + (1200212491940270874907776 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r601 col / rDen col % 65536) + 1283246450604411593498902 * (r1095 col / rDen col % 65536))) + (1126373423812353202322611 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r611 col / rDen col % 65536) + 1193726689145858473531639 * (r1105 col / rDen col % 65536))) + (1240173804194947986631296 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r621 col / rDen col % 65536) + 1188898327132325278795046 * (r1115 col / rDen col % 65536))) + (1251550204968638384139784 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r631 col / rDen col % 65536) + 1291827408945535003783897 * (r1125 col / rDen col % 65536))) + (1238590786819282425267058 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r641 col / rDen col % 65536) + 1133182735610589622113112 * (r1135 col / rDen col % 65536))) + (1325964574699378212134766 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r651 col / rDen col % 65536) + 1314211119730476975624120 * (r1145 col / rDen col % 65536))) + (1183238582732521616254852 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r661 col / rDen col % 65536) + 1213220482870717987230172 * (r1155 col / rDen col % 65536))) + (1200798187033010824258006 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r671 col / rDen col % 65536) + 1217167975661270154494641 * (r1165 col / rDen col % 65536))) + (1190542665138041009129966 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r681 col / rDen col % 65536) + 1213240515111996073077428 * (r1175 col / rDen col % 65536))) + (1194064397455995082393454 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r691 col / rDen col % 65536) + 1208460761291964639656038 * (r1185 col / rDen col % 65536))) + (1090195323376909090850520 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r701 col / rDen col % 65536) + 1372706983904604202851385 * (r1195 col / rDen col % 65536))) + (1154760924140236032097156 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r711 col / rDen col % 65536) + 1179324892992169491231796 * (r1205 col / rDen col % 65536))) + (1279621756386865570776736 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r721 col / rDen col % 65536) + 1151703323969761658516536 * (r1215 col / rDen col % 65536))) + (1295312592989067297861181 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r731 col / rDen col % 65536) + 1053767395029739908222796 * (r1225 col / rDen col % 65536))) + (1278539745315132948526535 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r741 col / rDen col % 65536) + 1508686996389502068745267 * (r1235 col / rDen col % 65536))) + (747378010305955481530099 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r751 col / rDen col % 65536) + 1207758890352513439605973 * (r1245 col / rDen col % 65536))) + (1164468786754511270884726 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r761 col / rDen col % 65536) + 1270817870149457540478070 * (r1255 col / rDen col % 65536))) + (1189932508955931263722471 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r771 col / rDen col % 65536) + 1171387547145872534536283 * (r1265 col / rDen col % 65536))) + (1228623825332097531408336 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r781 col / rDen col % 65536) + 1195276131636972700587696 * (r1275 col / rDen col % 65536))) + (1198490427092371165874476 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r791 col / rDen col % 65536) + 1207254738954114986858821 * (r1285 col / rDen col % 65536))) + (1082532041997171820468762 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r801 col / rDen col % 65536) + 1448611366109894421896074 * (r1295 col / rDen col % 65536))) + (1275253512815347816684128 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r811 col / rDen col % 65536) + 1151036394989063271134889 * (r1305 col / rDen col % 65536))) + (1219895310151608342223826 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r821 col / rDen col % 65536) + 1217001403388828225756076 * (r1315 col / rDen col % 65536))) + (1122994224095723526166376 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r831 col / rDen col % 65536) + 1146843268789394516060552 * (r1325 col / rDen col % 65536))) + (1249888614171017937802928 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r841 col / rDen col % 65536) + 1124598032586154908486996 * (r1335 col / rDen col % 65536))) + (1236938139217714089684712 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r851 col / rDen col % 65536) + 1194740711698808945281140 * (r1345 col / rDen col % 65536))) + (1197807455687212964736888 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r861 col / rDen col % 65536) + 1216852340504774703395432 * (r1355 col / rDen col % 65536))) + (1265362324376435406214793 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r871 col / rDen col % 65536) + 1170765570876729237665690 * (r1365 col / rDen col % 65536))) + (1205314021746811069521840 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r881 col / rDen col % 65536) + 1177944807694109891786047 * (r1375 col / rDen col % 65536))) + (1180492447491024679747936 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r891 col / rDen col % 65536) + 1230261189618228755161451 * (r1385 col / rDen col % 65536))) + (1129318535322877289269432 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r901 col / rDen col % 65536) + 1262369206020762429683674 * (r1395 col / rDen col % 65536))) + (1048755647327793586149389 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r911 col / rDen col % 65536) + 1350460074992791527842066 * (r1405 col / rDen col % 65536))) + (1300944320633981117175051 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r921 col / rDen col % 65536) + 1332128200573544945574801 * (r1415 col / rDen col % 65536))) + (1011206742803786074680733 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r931 col / rDen col % 65536) + 1208250767640546659257708 * (r1425 col / rDen col % 65536))) + (1519560976288487656933378 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r941 col / rDen col % 65536) + 1202867222365439774994330 * (r1435 col / rDen col % 65536))) + (1217175646734432856957769 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r951 col / rDen col % 65536) + 1170153517019643915002263 * (r1445 col / rDen col % 65536))) + (1171512815393819038402198 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r961 col / rDen col % 65536) + 1238150312992139731018211 * (r1455 col / rDen col % 65536))) + (1220312077046610101624346 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r971 col / rDen col % 65536) + 1241730298941472675390838 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176982545276234195446193522 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_515 (col : Nat) : specialized515 col = jrNat 515 col := by
  rfl

def alphaSpecial515 (b : Nat) : Nat :=
  sumNat (fun j => (specialized515 (20*b+j) - if 515 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_515 (b : Nat) : alphaPart 515 b = alphaSpecial515 b := by
  unfold alphaPart alphaSpecial515
  simp only [specialized_correct_515]

theorem alpha_part_515_0 : alphaPart 515 0 = 5320475619871836386107781 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_1 : alphaPart 515 1 = 6485110955963373964740204 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_2 : alphaPart 515 2 = 6550386202146866331696171 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_3 : alphaPart 515 3 = 5928187323659660460311332 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_4 : alphaPart 515 4 = 5688874130658423505161190 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_5 : alphaPart 515 5 = 4844730878574557419485728 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_6 : alphaPart 515 6 = 4970975374492119984921594 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_7 : alphaPart 515 7 = 5334200028992891795339371 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_8 : alphaPart 515 8 = 6796273227669782617385289 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_9 : alphaPart 515 9 = 8424948225794804212949927 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_10 : alphaPart 515 10 = 5662486542169702373018941 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_11 : alphaPart 515 11 = 7198955727686192844744253 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_12 : alphaPart 515 12 = 5702010791717880223649047 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_13 : alphaPart 515 13 = 5884015081901446817958570 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_14 : alphaPart 515 14 = 5491804045959922431224836 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_15 : alphaPart 515 15 = 4959356587497309313138020 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_16 : alphaPart 515 16 = 6091894058741064819654316 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_17 : alphaPart 515 17 = 4409332853677252669607699 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_18 : alphaPart 515 18 = 5120600204307574304240750 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_19 : alphaPart 515 19 = 6682333926987772803265562 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_20 : alphaPart 515 20 = 4637124399552624182316877 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_21 : alphaPart 515 21 = 6105310649687435574148764 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_22 : alphaPart 515 22 = 6763828861821366218807180 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_23 : alphaPart 515 23 = 5706088796263531010356047 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_24 : alphaPart 515 24 = 6787099979280285486257550 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_25 : alphaPart 515 25 = 6781644460708943277226303 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_26 : alphaPart 515 26 = 4978078480320428739634045 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_27 : alphaPart 515 27 = 7345430664505296459753775 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_28 : alphaPart 515 28 = 4501865177548505854907838 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_29 : alphaPart 515 29 = 6299613815759036121337035 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_30 : alphaPart 515 30 = 5085372417328075682799927 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_31 : alphaPart 515 31 = 5725810872838876477508188 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_32 : alphaPart 515 32 = 6440469821685383694453029 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_33 : alphaPart 515 33 = 4700581118015050309788756 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_34 : alphaPart 515 34 = 4512933209113254604209249 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_35 : alphaPart 515 35 = 5421026293315196723753354 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_36 : alphaPart 515 36 = 3900501574592805127010245 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_37 : alphaPart 515 37 = 5262125640494664856926492 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_38 : alphaPart 515 38 = 6308008446905303607960503 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_39 : alphaPart 515 39 = 6294563866572065700284711 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_40 : alphaPart 515 40 = 7388067090677891843617683 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_41 : alphaPart 515 41 = 5194511311082994000854432 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_42 : alphaPart 515 42 = 4645242605198656219534759 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_43 : alphaPart 515 43 = 5558358557373852234536577 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_44 : alphaPart 515 44 = 6253670707125669219855564 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_45 : alphaPart 515 45 = 6911627280717038325646780 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_46 : alphaPart 515 46 = 4944058113974899657926651 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_47 : alphaPart 515 47 = 4480804388699862883745069 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_48 : alphaPart 515 48 = 4708646790057852396625492 := by
  rw [alpha_special_eq_515]
  decide +kernel
theorem alpha_part_515_49 : alphaPart 515 49 = 7925108545468083313876624 := by
  rw [alpha_special_eq_515]
  decide +kernel

def alphaValues515 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5320475619871836386107781 else (if b < 2 then 6485110955963373964740204 else 6550386202146866331696171)) else (if b < 4 then 5928187323659660460311332 else (if b < 5 then 5688874130658423505161190 else 4844730878574557419485728))) else (if b < 9 then (if b < 7 then 4970975374492119984921594 else (if b < 8 then 5334200028992891795339371 else 6796273227669782617385289)) else (if b < 10 then 8424948225794804212949927 else (if b < 11 then 5662486542169702373018941 else 7198955727686192844744253)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5702010791717880223649047 else (if b < 14 then 5884015081901446817958570 else 5491804045959922431224836)) else (if b < 16 then 4959356587497309313138020 else (if b < 17 then 6091894058741064819654316 else 4409332853677252669607699))) else (if b < 21 then (if b < 19 then 5120600204307574304240750 else (if b < 20 then 6682333926987772803265562 else 4637124399552624182316877)) else (if b < 23 then (if b < 22 then 6105310649687435574148764 else 6763828861821366218807180) else (if b < 24 then 5706088796263531010356047 else 6787099979280285486257550))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6781644460708943277226303 else (if b < 27 then 4978078480320428739634045 else 7345430664505296459753775)) else (if b < 29 then 4501865177548505854907838 else (if b < 30 then 6299613815759036121337035 else 5085372417328075682799927))) else (if b < 34 then (if b < 32 then 5725810872838876477508188 else (if b < 33 then 6440469821685383694453029 else 4700581118015050309788756)) else (if b < 35 then 4512933209113254604209249 else (if b < 36 then 5421026293315196723753354 else 3900501574592805127010245)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5262125640494664856926492 else (if b < 39 then 6308008446905303607960503 else 6294563866572065700284711)) else (if b < 41 then 7388067090677891843617683 else (if b < 42 then 5194511311082994000854432 else 4645242605198656219534759))) else (if b < 46 then (if b < 44 then 5558358557373852234536577 else (if b < 45 then 6253670707125669219855564 else 6911627280717038325646780)) else (if b < 48 then (if b < 47 then 4944058113974899657926651 else 4480804388699862883745069) else (if b < 49 then 4708646790057852396625492 else 7925108545468083313876624))))))

theorem alpha_row_515 : alphaRow 515 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 515 380000000000000000000000000 alphaValues515
  · intro b
    fin_cases b
    · exact alpha_part_515_0
    · exact alpha_part_515_1
    · exact alpha_part_515_2
    · exact alpha_part_515_3
    · exact alpha_part_515_4
    · exact alpha_part_515_5
    · exact alpha_part_515_6
    · exact alpha_part_515_7
    · exact alpha_part_515_8
    · exact alpha_part_515_9
    · exact alpha_part_515_10
    · exact alpha_part_515_11
    · exact alpha_part_515_12
    · exact alpha_part_515_13
    · exact alpha_part_515_14
    · exact alpha_part_515_15
    · exact alpha_part_515_16
    · exact alpha_part_515_17
    · exact alpha_part_515_18
    · exact alpha_part_515_19
    · exact alpha_part_515_20
    · exact alpha_part_515_21
    · exact alpha_part_515_22
    · exact alpha_part_515_23
    · exact alpha_part_515_24
    · exact alpha_part_515_25
    · exact alpha_part_515_26
    · exact alpha_part_515_27
    · exact alpha_part_515_28
    · exact alpha_part_515_29
    · exact alpha_part_515_30
    · exact alpha_part_515_31
    · exact alpha_part_515_32
    · exact alpha_part_515_33
    · exact alpha_part_515_34
    · exact alpha_part_515_35
    · exact alpha_part_515_36
    · exact alpha_part_515_37
    · exact alpha_part_515_38
    · exact alpha_part_515_39
    · exact alpha_part_515_40
    · exact alpha_part_515_41
    · exact alpha_part_515_42
    · exact alpha_part_515_43
    · exact alpha_part_515_44
    · exact alpha_part_515_45
    · exact alpha_part_515_46
    · exact alpha_part_515_47
    · exact alpha_part_515_48
    · exact alpha_part_515_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
