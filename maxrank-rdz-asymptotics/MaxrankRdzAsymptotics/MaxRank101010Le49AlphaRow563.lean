module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized563 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r496 col / rDen col % 65536) + 1088656703358639345711496 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r506 col / rDen col % 65536) + 1205121258516750967548494 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r516 col / rDen col % 65536) + 1285999293630731198049395 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r526 col / rDen col % 65536) + 1174505909679991356386215 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r536 col / rDen col % 65536) + 1256170081467899869146049 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r546 col / rDen col % 65536) + 1014305510219701906641856 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r556 col / rDen col % 65536) + 1281001336625697511485663 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r566 col / rDen col % 65536) + 1154812814150858654274176 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r576 col / rDen col % 65536) + 1325926492396140089555536 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r586 col / rDen col % 65536) + 1211121559948143775105111 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r596 col / rDen col % 65536) + 1288530292386103737993616 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r606 col / rDen col % 65536) + 1284577289629706188481674 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r616 col / rDen col % 65536) + 1191210361565064967275055 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r626 col / rDen col % 65536) + 1334322409667851807691354 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r636 col / rDen col % 65536) + 1220639699086308107221052 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r646 col / rDen col % 65536) + 806846502425077116265792 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r656 col / rDen col % 65536) + 1358138579787127548319720 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r666 col / rDen col % 65536) + 1235107428446232974898904 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r676 col / rDen col % 65536) + 1144943800546564678808824 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r686 col / rDen col % 65536) + 1191176588234908260533244 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r696 col / rDen col % 65536) + 1208915572932990253177474 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r706 col / rDen col % 65536) + 1079460527578989943516186 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r716 col / rDen col % 65536) + 1228331834009247081198682 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r726 col / rDen col % 65536) + 1155394030167880203983728 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r736 col / rDen col % 65536) + 1177121890297859176112156 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r746 col / rDen col % 65536) + 1244111444925711578833873 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r756 col / rDen col % 65536) + 1208935473204892226147728 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r766 col / rDen col % 65536) + 1197299747127008923570636 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r776 col / rDen col % 65536) + 1322011071574748151877341 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r786 col / rDen col % 65536) + 1199883437756503237105708 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r796 col / rDen col % 65536) + 1216789867881547920714532 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r806 col / rDen col % 65536) + 981651047022959463068422 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r816 col / rDen col % 65536) + 1229288025525807127024742 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r826 col / rDen col % 65536) + 1185165461410078317033812 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r836 col / rDen col % 65536) + 1356809592323552430721524 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r846 col / rDen col % 65536) + 1221038769398088253919881 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r856 col / rDen col % 65536) + 1205373211076689630623748 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r866 col / rDen col % 65536) + 1236360830549463586131502 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r876 col / rDen col % 65536) + 1125356136292215696609378 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r886 col / rDen col % 65536) + 1107594840637461617227726 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r896 col / rDen col % 65536) + 1146729490306995318960581 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r906 col / rDen col % 65536) + 1126278728073764445562937 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r916 col / rDen col % 65536) + 1105853417141056266092416 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r926 col / rDen col % 65536) + 1402860681522568720529183 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r936 col / rDen col % 65536) + 1208514621075113095079212 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r946 col / rDen col % 65536) + 1209217009209172420121544 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r956 col / rDen col % 65536) + 1214389766102060781789148 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r966 col / rDen col % 65536) + 1125890240581299981754221 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r976 col / rDen col % 65536) + 742286053960587572875770 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175909348073587536544891807 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_563 (col : Nat) : specialized563 col = jrNat 563 col := by
  rfl

def alphaSpecial563 (b : Nat) : Nat :=
  sumNat (fun j => (specialized563 (20*b+j) - if 563 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_563 (b : Nat) : alphaPart 563 b = alphaSpecial563 b := by
  unfold alphaPart alphaSpecial563
  simp only [specialized_correct_563]

theorem alpha_part_563_0 : alphaPart 563 0 = 7739233329469665439948655 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_1 : alphaPart 563 1 = 7178404513520321429425566 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_2 : alphaPart 563 2 = 6614291040376500208753772 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_3 : alphaPart 563 3 = 7179377816585481039619243 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_4 : alphaPart 563 4 = 5974931579263425654504408 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_5 : alphaPart 563 5 = 6942797884453986498199311 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_6 : alphaPart 563 6 = 5670195525704194974205058 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_7 : alphaPart 563 7 = 6076129393120116781736009 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_8 : alphaPart 563 8 = 6447043333436440170633796 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_9 : alphaPart 563 9 = 6677550116274322678979922 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_10 : alphaPart 563 10 = 5777490952169752515071912 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_11 : alphaPart 563 11 = 8106776095998441625037159 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_12 : alphaPart 563 12 = 7198671148772104879391812 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_13 : alphaPart 563 13 = 6741111933511431851215466 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_14 : alphaPart 563 14 = 7546971138961311124236073 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_15 : alphaPart 563 15 = 5512109671146250074513382 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_16 : alphaPart 563 16 = 7239834113673898979732949 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_17 : alphaPart 563 17 = 6869378026977158463002344 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_18 : alphaPart 563 18 = 8425924640234614021252907 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_19 : alphaPart 563 19 = 6644829194888484528213933 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_20 : alphaPart 563 20 = 9981653893224413863286853 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_21 : alphaPart 563 21 = 9386619712235373023108788 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_22 : alphaPart 563 22 = 5821313442029898674481783 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_23 : alphaPart 563 23 = 6348291770226318211041584 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_24 : alphaPart 563 24 = 6153696880096002533317421 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_25 : alphaPart 563 25 = 6664619901139526760930900 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_26 : alphaPart 563 26 = 7845010977092050957684333 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_27 : alphaPart 563 27 = 6605643022776970500474574 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_28 : alphaPart 563 28 = 7739247660504086096925964 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_29 : alphaPart 563 29 = 5428732513185131547020084 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_30 : alphaPart 563 30 = 7233911875759502558338319 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_31 : alphaPart 563 31 = 7274756242765978920228267 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_32 : alphaPart 563 32 = 5796702979113602926633568 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_33 : alphaPart 563 33 = 5303761011477315392269869 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_34 : alphaPart 563 34 = 5500644858227044713981251 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_35 : alphaPart 563 35 = 7883170259847220804312433 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_36 : alphaPart 563 36 = 7844080768887593320005279 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_37 : alphaPart 563 37 = 5860188200820488461042336 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_38 : alphaPart 563 38 = 6325767618230222151258052 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_39 : alphaPart 563 39 = 5440661999136925788146305 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_40 : alphaPart 563 40 = 5392989111703038574552189 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_41 : alphaPart 563 41 = 7601225057009530434561150 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_42 : alphaPart 563 42 = 6416442686963487791353525 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_43 : alphaPart 563 43 = 7494065224661363938763028 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_44 : alphaPart 563 44 = 6538621684244726024792932 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_45 : alphaPart 563 45 = 7535159716602481845802697 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_46 : alphaPart 563 46 = 8385626204770850399934233 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_47 : alphaPart 563 47 = 8346106363564819291291103 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_48 : alphaPart 563 48 = 8125641554085662339790060 := by
  rw [alpha_special_eq_563]
  decide +kernel
theorem alpha_part_563_49 : alphaPart 563 49 = 6085597825312513717366278 := by
  rw [alpha_special_eq_563]
  decide +kernel

def alphaValues563 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7739233329469665439948655 else (if b < 2 then 7178404513520321429425566 else 6614291040376500208753772)) else (if b < 4 then 7179377816585481039619243 else (if b < 5 then 5974931579263425654504408 else 6942797884453986498199311))) else (if b < 9 then (if b < 7 then 5670195525704194974205058 else (if b < 8 then 6076129393120116781736009 else 6447043333436440170633796)) else (if b < 10 then 6677550116274322678979922 else (if b < 11 then 5777490952169752515071912 else 8106776095998441625037159)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7198671148772104879391812 else (if b < 14 then 6741111933511431851215466 else 7546971138961311124236073)) else (if b < 16 then 5512109671146250074513382 else (if b < 17 then 7239834113673898979732949 else 6869378026977158463002344))) else (if b < 21 then (if b < 19 then 8425924640234614021252907 else (if b < 20 then 6644829194888484528213933 else 9981653893224413863286853)) else (if b < 23 then (if b < 22 then 9386619712235373023108788 else 5821313442029898674481783) else (if b < 24 then 6348291770226318211041584 else 6153696880096002533317421))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6664619901139526760930900 else (if b < 27 then 7845010977092050957684333 else 6605643022776970500474574)) else (if b < 29 then 7739247660504086096925964 else (if b < 30 then 5428732513185131547020084 else 7233911875759502558338319))) else (if b < 34 then (if b < 32 then 7274756242765978920228267 else (if b < 33 then 5796702979113602926633568 else 5303761011477315392269869)) else (if b < 35 then 5500644858227044713981251 else (if b < 36 then 7883170259847220804312433 else 7844080768887593320005279)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5860188200820488461042336 else (if b < 39 then 6325767618230222151258052 else 5440661999136925788146305)) else (if b < 41 then 5392989111703038574552189 else (if b < 42 then 7601225057009530434561150 else 6416442686963487791353525))) else (if b < 46 then (if b < 44 then 7494065224661363938763028 else (if b < 45 then 6538621684244726024792932 else 7535159716602481845802697)) else (if b < 48 then (if b < 47 then 8385626204770850399934233 else 8346106363564819291291103) else (if b < 49 then 8125641554085662339790060 else 6085597825312513717366278))))))

theorem alpha_row_563 : alphaRow 563 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 563 380000000000000000000000000 alphaValues563
  · intro b
    fin_cases b
    · exact alpha_part_563_0
    · exact alpha_part_563_1
    · exact alpha_part_563_2
    · exact alpha_part_563_3
    · exact alpha_part_563_4
    · exact alpha_part_563_5
    · exact alpha_part_563_6
    · exact alpha_part_563_7
    · exact alpha_part_563_8
    · exact alpha_part_563_9
    · exact alpha_part_563_10
    · exact alpha_part_563_11
    · exact alpha_part_563_12
    · exact alpha_part_563_13
    · exact alpha_part_563_14
    · exact alpha_part_563_15
    · exact alpha_part_563_16
    · exact alpha_part_563_17
    · exact alpha_part_563_18
    · exact alpha_part_563_19
    · exact alpha_part_563_20
    · exact alpha_part_563_21
    · exact alpha_part_563_22
    · exact alpha_part_563_23
    · exact alpha_part_563_24
    · exact alpha_part_563_25
    · exact alpha_part_563_26
    · exact alpha_part_563_27
    · exact alpha_part_563_28
    · exact alpha_part_563_29
    · exact alpha_part_563_30
    · exact alpha_part_563_31
    · exact alpha_part_563_32
    · exact alpha_part_563_33
    · exact alpha_part_563_34
    · exact alpha_part_563_35
    · exact alpha_part_563_36
    · exact alpha_part_563_37
    · exact alpha_part_563_38
    · exact alpha_part_563_39
    · exact alpha_part_563_40
    · exact alpha_part_563_41
    · exact alpha_part_563_42
    · exact alpha_part_563_43
    · exact alpha_part_563_44
    · exact alpha_part_563_45
    · exact alpha_part_563_46
    · exact alpha_part_563_47
    · exact alpha_part_563_48
    · exact alpha_part_563_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
