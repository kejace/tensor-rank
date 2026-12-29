module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized565 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1124374134793553583535576 * (r5 col / rDen col % 65536) + 1263480913724166953973356 * (r496 col / rDen col % 65536) + 1088656703358639345711496 * (r985 col / rDen col % 65536))) + (1210230943562502751205912 * (r15 col / rDen col % 65536) + 1205440850296026483881168 * (r506 col / rDen col % 65536) + 1205121258516750967548494 * (r995 col / rDen col % 65536))) + (1121133664110289251956370 * (r25 col / rDen col % 65536) + 1054855630866231650156262 * (r516 col / rDen col % 65536) + 1285999293630731198049395 * (r1005 col / rDen col % 65536))) + (1129868890761855305117914 * (r35 col / rDen col % 65536) + 1236914680834910616663478 * (r526 col / rDen col % 65536) + 1174505909679991356386215 * (r1015 col / rDen col % 65536))) + (1072116673722858855849743 * (r45 col / rDen col % 65536) + 1138819202962823758252927 * (r536 col / rDen col % 65536) + 1256170081467899869146049 * (r1025 col / rDen col % 65536))) + (1314805127981952963588544 * (r55 col / rDen col % 65536) + 1056397194947784100321936 * (r546 col / rDen col % 65536) + 1014305510219701906641856 * (r1035 col / rDen col % 65536))) + (1286657229078029018616534 * (r65 col / rDen col % 65536) + 1307063828531994774255050 * (r556 col / rDen col % 65536) + 1281001336625697511485663 * (r1045 col / rDen col % 65536))) + (1204126858831839548909436 * (r75 col / rDen col % 65536) + 1242424371130937757038976 * (r566 col / rDen col % 65536) + 1154812814150858654274176 * (r1055 col / rDen col % 65536))) + (1199473012000358062785606 * (r85 col / rDen col % 65536) + 1203716078084838445870648 * (r576 col / rDen col % 65536) + 1325926492396140089555536 * (r1065 col / rDen col % 65536))) + (1170060558055296636327727 * (r95 col / rDen col % 65536) + 1199436130537791936389041 * (r586 col / rDen col % 65536) + 1211121559948143775105111 * (r1075 col / rDen col % 65536))) + (1236618946812808676155837 * (r105 col / rDen col % 65536) + 1224625646738225438875216 * (r596 col / rDen col % 65536) + 1288530292386103737993616 * (r1085 col / rDen col % 65536))) + (1200056464786642299822976 * (r115 col / rDen col % 65536) + 1187012094296247661955776 * (r606 col / rDen col % 65536) + 1284577289629706188481674 * (r1095 col / rDen col % 65536))) + (1112706268915257953155531 * (r125 col / rDen col % 65536) + 1242583142759944160175021 * (r616 col / rDen col % 65536) + 1191210361565064967275055 * (r1105 col / rDen col % 65536))) + (1013275230012864832927104 * (r135 col / rDen col % 65536) + 1063981363791893473698240 * (r626 col / rDen col % 65536) + 1334322409667851807691354 * (r1115 col / rDen col % 65536))) + (1214948586085345340288224 * (r145 col / rDen col % 65536) + 1221809134459058410582024 * (r636 col / rDen col % 65536) + 1220639699086308107221052 * (r1125 col / rDen col % 65536))) + (1366401184064554448249968 * (r155 col / rDen col % 65536) + 1010679161789040893427248 * (r646 col / rDen col % 65536) + 806846502425077116265792 * (r1135 col / rDen col % 65536))) + (1374795847758470287238266 * (r165 col / rDen col % 65536) + 1435488713647752881737616 * (r656 col / rDen col % 65536) + 1358138579787127548319720 * (r1145 col / rDen col % 65536))) + (1052328399069818407207144 * (r175 col / rDen col % 65536) + 1171898353285140943773040 * (r666 col / rDen col % 65536) + 1235107428446232974898904 * (r1155 col / rDen col % 65536))) + (1272018818566918875932752 * (r185 col / rDen col % 65536) + 1123589925770592674293414 * (r676 col / rDen col % 65536) + 1144943800546564678808824 * (r1165 col / rDen col % 65536))) + (1284548041969193167173786 * (r195 col / rDen col % 65536) + 1202877383551380431859206 * (r686 col / rDen col % 65536) + 1191176588234908260533244 * (r1175 col / rDen col % 65536))) + (1208598376250776113902938 * (r205 col / rDen col % 65536) + 1211289423441456481771540 * (r696 col / rDen col % 65536) + 1208915572932990253177474 * (r1185 col / rDen col % 65536))) + (1302779581343527062356336 * (r215 col / rDen col % 65536) + 1132839755095558362941272 * (r706 col / rDen col % 65536) + 1079460527578989943516186 * (r1195 col / rDen col % 65536))) + (1244435678973609762261250 * (r225 col / rDen col % 65536) + 1236696455023291142244500 * (r716 col / rDen col % 65536) + 1228331834009247081198682 * (r1205 col / rDen col % 65536))) + (1275062047323381334274368 * (r235 col / rDen col % 65536) + 1161869871184980586669360 * (r726 col / rDen col % 65536) + 1155394030167880203983728 * (r1215 col / rDen col % 65536))) + (1226633132908476765477321 * (r245 col / rDen col % 65536) + 1125267521676720575361276 * (r736 col / rDen col % 65536) + 1177121890297859176112156 * (r1225 col / rDen col % 65536))) + (1217097022878789746131629 * (r255 col / rDen col % 65536) + 1296638031350699704592797 * (r746 col / rDen col % 65536) + 1244111444925711578833873 * (r1235 col / rDen col % 65536))) + (1212744040292201860092144 * (r265 col / rDen col % 65536) + 1210424029898923848150487 * (r756 col / rDen col % 65536) + 1208935473204892226147728 * (r1245 col / rDen col % 65536))) + (1217276822403353946825676 * (r275 col / rDen col % 65536) + 1145955030252797886289476 * (r766 col / rDen col % 65536) + 1197299747127008923570636 * (r1255 col / rDen col % 65536))) + (1266143778250934238289201 * (r285 col / rDen col % 65536) + 1248480933679420419133741 * (r776 col / rDen col % 65536) + 1322011071574748151877341 * (r1265 col / rDen col % 65536))) + (1221974974279003993154932 * (r295 col / rDen col % 65536) + 1170955638380908216801724 * (r786 col / rDen col % 65536) + 1199883437756503237105708 * (r1275 col / rDen col % 65536))) + (1258034418869215061090416 * (r305 col / rDen col % 65536) + 1210561134283752006921916 * (r796 col / rDen col % 65536) + 1216789867881547920714532 * (r1285 col / rDen col % 65536))) + (1328775003201413159690998 * (r315 col / rDen col % 65536) + 1049974005674057988013033 * (r806 col / rDen col % 65536) + 981651047022959463068422 * (r1295 col / rDen col % 65536))) + (1185595510921769747224640 * (r325 col / rDen col % 65536) + 1183027558883894379992672 * (r816 col / rDen col % 65536) + 1229288025525807127024742 * (r1305 col / rDen col % 65536))) + (1176650874326738016661422 * (r335 col / rDen col % 65536) + 1221361288168163277368472 * (r826 col / rDen col % 65536) + 1185165461410078317033812 * (r1315 col / rDen col % 65536))) + (1413619221727024385418276 * (r345 col / rDen col % 65536) + 1382394462501437908335476 * (r836 col / rDen col % 65536) + 1356809592323552430721524 * (r1325 col / rDen col % 65536))) + (1203041872093462196511964 * (r355 col / rDen col % 65536) + 1150697858851531310283036 * (r846 col / rDen col % 65536) + 1221038769398088253919881 * (r1335 col / rDen col % 65536))) + (1215941402885477794244104 * (r365 col / rDen col % 65536) + 1205431473985307795948872 * (r856 col / rDen col % 65536) + 1205373211076689630623748 * (r1345 col / rDen col % 65536))) + (1170443307532265649486778 * (r375 col / rDen col % 65536) + 1130769394604217266279523 * (r866 col / rDen col % 65536) + 1236360830549463586131502 * (r1355 col / rDen col % 65536))) + (1332519899495031506057757 * (r385 col / rDen col % 65536) + 1176529177154295134272298 * (r876 col / rDen col % 65536) + 1125356136292215696609378 * (r1365 col / rDen col % 65536))) + (1197112551063150543841376 * (r395 col / rDen col % 65536) + 1212073409003911331950672 * (r886 col / rDen col % 65536) + 1107594840637461617227726 * (r1375 col / rDen col % 65536))) + (1291814064610044713591968 * (r405 col / rDen col % 65536) + 1087965544950106226058016 * (r896 col / rDen col % 65536) + 1146729490306995318960581 * (r1385 col / rDen col % 65536))) + (1332033858880363426284268 * (r415 col / rDen col % 65536) + 1135723667558812657459468 * (r906 col / rDen col % 65536) + 1126278728073764445562937 * (r1395 col / rDen col % 65536))) + (1325569839241537547617984 * (r425 col / rDen col % 65536) + 1110029212294924351539146 * (r916 col / rDen col % 65536) + 1105853417141056266092416 * (r1405 col / rDen col % 65536))) + (1353773631396079843131269 * (r435 col / rDen col % 65536) + 1416440063585855393320595 * (r926 col / rDen col % 65536) + 1402860681522568720529183 * (r1415 col / rDen col % 65536))) + (1088487988543049687925037 * (r445 col / rDen col % 65536) + 1209611611149998768818780 * (r936 col / rDen col % 65536) + 1208514621075113095079212 * (r1425 col / rDen col % 65536))) + (1193996006391800989936360 * (r455 col / rDen col % 65536) + 1201064308064430659556109 * (r946 col / rDen col % 65536) + 1209217009209172420121544 * (r1435 col / rDen col % 65536))) + (1207763221293243963237284 * (r465 col / rDen col % 65536) + 1207955630608573253242087 * (r956 col / rDen col % 65536) + 1214389766102060781789148 * (r1445 col / rDen col % 65536))) + (1315227421792000798529290 * (r475 col / rDen col % 65536) + 1067912395234513367044546 * (r966 col / rDen col % 65536) + 1125890240581299981754221 * (r1455 col / rDen col % 65536))) + (1046957679629905277726966 * (r485 col / rDen col % 65536) + 1376467137927914340101916 * (r976 col / rDen col % 65536) + 742286053960587572875770 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176682174667651090967418368 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_565 (col : Nat) : specialized565 col = jrNat 565 col := by
  rfl

def alphaSpecial565 (b : Nat) : Nat :=
  sumNat (fun j => (specialized565 (20*b+j) - if 565 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_565 (b : Nat) : alphaPart 565 b = alphaSpecial565 b := by
  unfold alphaPart alphaSpecial565
  simp only [specialized_correct_565]

theorem alpha_part_565_0 : alphaPart 565 0 = 5641377071401422884919317 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_1 : alphaPart 565 1 = 5354343347240604744089878 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_2 : alphaPart 565 2 = 6265377958905061069679802 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_3 : alphaPart 565 3 = 6871350660881629513740027 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_4 : alphaPart 565 4 = 6687582505737925069462655 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_5 : alphaPart 565 5 = 4662756686696694682326488 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_6 : alphaPart 565 6 = 7927777090846970307665115 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_7 : alphaPart 565 7 = 4611710592706900014838084 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_8 : alphaPart 565 8 = 5699255036983445126912575 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_9 : alphaPart 565 9 = 4866661775590517554353724 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_10 : alphaPart 565 10 = 5303767695139348991454569 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_11 : alphaPart 565 11 = 6483822787456378770995515 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_12 : alphaPart 565 12 = 6335635129454843303186244 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_13 : alphaPart 565 13 = 5972400785062033485249113 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_14 : alphaPart 565 14 = 6701083691759639740804497 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_15 : alphaPart 565 15 = 4895958915839487784523527 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_16 : alphaPart 565 16 = 5867513659677416521537131 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_17 : alphaPart 565 17 = 7045155361218278015326012 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_18 : alphaPart 565 18 = 5970800987313494175891104 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_19 : alphaPart 565 19 = 6259523494953844263750973 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_20 : alphaPart 565 20 = 6729383947702429441093379 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_21 : alphaPart 565 21 = 4955907135456933534473762 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_22 : alphaPart 565 22 = 6553919776853096819535434 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_23 : alphaPart 565 23 = 5768202073594000060743156 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_24 : alphaPart 565 24 = 5532348428959867925516999 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_25 : alphaPart 565 25 = 5934308574033457506373080 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_26 : alphaPart 565 26 = 5892856744857386016872809 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_27 : alphaPart 565 27 = 6361914275235784167935296 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_28 : alphaPart 565 28 = 6389493485916233255950370 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_29 : alphaPart 565 29 = 6453016637891948577474215 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_30 : alphaPart 565 30 = 4312218808318807939707660 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_31 : alphaPart 565 31 = 5153200431948187520891380 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_32 : alphaPart 565 32 = 7913620765949787163382092 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_33 : alphaPart 565 33 = 6408969401053932848126088 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_34 : alphaPart 565 34 = 5923195156439382383476482 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_35 : alphaPart 565 35 = 8211013163372909496715303 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_36 : alphaPart 565 36 = 5057296808586470844492880 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_37 : alphaPart 565 37 = 5635862220100396946748377 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_38 : alphaPart 565 38 = 6018670837310835739971606 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_39 : alphaPart 565 39 = 4480862308343212432852066 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_40 : alphaPart 565 40 = 6051323885686511419895075 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_41 : alphaPart 565 41 = 6352993837280431511573449 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_42 : alphaPart 565 42 = 6686127071690389280292986 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_43 : alphaPart 565 43 = 6069236670545077186631722 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_44 : alphaPart 565 44 = 5384551651525410906834153 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_45 : alphaPart 565 45 = 4528476765500563729358422 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_46 : alphaPart 565 46 = 4238123950434871168881308 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_47 : alphaPart 565 47 = 6014525428920265002499521 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_48 : alphaPart 565 48 = 5050839640441493580816281 := by
  rw [alpha_special_eq_565]
  decide +kernel
theorem alpha_part_565_49 : alphaPart 565 49 = 4796718816274104605988373 := by
  rw [alpha_special_eq_565]
  decide +kernel

def alphaValues565 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5641377071401422884919317 else (if b < 2 then 5354343347240604744089878 else 6265377958905061069679802)) else (if b < 4 then 6871350660881629513740027 else (if b < 5 then 6687582505737925069462655 else 4662756686696694682326488))) else (if b < 9 then (if b < 7 then 7927777090846970307665115 else (if b < 8 then 4611710592706900014838084 else 5699255036983445126912575)) else (if b < 10 then 4866661775590517554353724 else (if b < 11 then 5303767695139348991454569 else 6483822787456378770995515)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6335635129454843303186244 else (if b < 14 then 5972400785062033485249113 else 6701083691759639740804497)) else (if b < 16 then 4895958915839487784523527 else (if b < 17 then 5867513659677416521537131 else 7045155361218278015326012))) else (if b < 21 then (if b < 19 then 5970800987313494175891104 else (if b < 20 then 6259523494953844263750973 else 6729383947702429441093379)) else (if b < 23 then (if b < 22 then 4955907135456933534473762 else 6553919776853096819535434) else (if b < 24 then 5768202073594000060743156 else 5532348428959867925516999))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5934308574033457506373080 else (if b < 27 then 5892856744857386016872809 else 6361914275235784167935296)) else (if b < 29 then 6389493485916233255950370 else (if b < 30 then 6453016637891948577474215 else 4312218808318807939707660))) else (if b < 34 then (if b < 32 then 5153200431948187520891380 else (if b < 33 then 7913620765949787163382092 else 6408969401053932848126088)) else (if b < 35 then 5923195156439382383476482 else (if b < 36 then 8211013163372909496715303 else 5057296808586470844492880)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5635862220100396946748377 else (if b < 39 then 6018670837310835739971606 else 4480862308343212432852066)) else (if b < 41 then 6051323885686511419895075 else (if b < 42 then 6352993837280431511573449 else 6686127071690389280292986))) else (if b < 46 then (if b < 44 then 6069236670545077186631722 else (if b < 45 then 5384551651525410906834153 else 4528476765500563729358422)) else (if b < 48 then (if b < 47 then 4238123950434871168881308 else 6014525428920265002499521) else (if b < 49 then 5050839640441493580816281 else 4796718816274104605988373))))))

theorem alpha_row_565 : alphaRow 565 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 565 380000000000000000000000000 alphaValues565
  · intro b
    fin_cases b
    · exact alpha_part_565_0
    · exact alpha_part_565_1
    · exact alpha_part_565_2
    · exact alpha_part_565_3
    · exact alpha_part_565_4
    · exact alpha_part_565_5
    · exact alpha_part_565_6
    · exact alpha_part_565_7
    · exact alpha_part_565_8
    · exact alpha_part_565_9
    · exact alpha_part_565_10
    · exact alpha_part_565_11
    · exact alpha_part_565_12
    · exact alpha_part_565_13
    · exact alpha_part_565_14
    · exact alpha_part_565_15
    · exact alpha_part_565_16
    · exact alpha_part_565_17
    · exact alpha_part_565_18
    · exact alpha_part_565_19
    · exact alpha_part_565_20
    · exact alpha_part_565_21
    · exact alpha_part_565_22
    · exact alpha_part_565_23
    · exact alpha_part_565_24
    · exact alpha_part_565_25
    · exact alpha_part_565_26
    · exact alpha_part_565_27
    · exact alpha_part_565_28
    · exact alpha_part_565_29
    · exact alpha_part_565_30
    · exact alpha_part_565_31
    · exact alpha_part_565_32
    · exact alpha_part_565_33
    · exact alpha_part_565_34
    · exact alpha_part_565_35
    · exact alpha_part_565_36
    · exact alpha_part_565_37
    · exact alpha_part_565_38
    · exact alpha_part_565_39
    · exact alpha_part_565_40
    · exact alpha_part_565_41
    · exact alpha_part_565_42
    · exact alpha_part_565_43
    · exact alpha_part_565_44
    · exact alpha_part_565_45
    · exact alpha_part_565_46
    · exact alpha_part_565_47
    · exact alpha_part_565_48
    · exact alpha_part_565_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
