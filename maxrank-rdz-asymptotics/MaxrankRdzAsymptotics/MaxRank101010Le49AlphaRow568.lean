module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized568 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r496 col / rDen col % 65536) + 1088656703358639345711496 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r506 col / rDen col % 65536) + 1205121258516750967548494 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r516 col / rDen col % 65536) + 1285999293630731198049395 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r526 col / rDen col % 65536) + 1174505909679991356386215 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r536 col / rDen col % 65536) + 1256170081467899869146049 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r546 col / rDen col % 65536) + 1014305510219701906641856 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r556 col / rDen col % 65536) + 1281001336625697511485663 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r566 col / rDen col % 65536) + 1154812814150858654274176 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r576 col / rDen col % 65536) + 1325926492396140089555536 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r586 col / rDen col % 65536) + 1211121559948143775105111 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r596 col / rDen col % 65536) + 1288530292386103737993616 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r606 col / rDen col % 65536) + 1284577289629706188481674 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r616 col / rDen col % 65536) + 1191210361565064967275055 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r626 col / rDen col % 65536) + 1334322409667851807691354 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r636 col / rDen col % 65536) + 1220639699086308107221052 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r646 col / rDen col % 65536) + 806846502425077116265792 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r656 col / rDen col % 65536) + 1358138579787127548319720 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r666 col / rDen col % 65536) + 1235107428446232974898904 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r676 col / rDen col % 65536) + 1144943800546564678808824 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r686 col / rDen col % 65536) + 1191176588234908260533244 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r696 col / rDen col % 65536) + 1208915572932990253177474 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r706 col / rDen col % 65536) + 1079460527578989943516186 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r716 col / rDen col % 65536) + 1228331834009247081198682 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r726 col / rDen col % 65536) + 1155394030167880203983728 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r736 col / rDen col % 65536) + 1177121890297859176112156 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r746 col / rDen col % 65536) + 1244111444925711578833873 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r756 col / rDen col % 65536) + 1208935473204892226147728 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r766 col / rDen col % 65536) + 1197299747127008923570636 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r776 col / rDen col % 65536) + 1322011071574748151877341 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r786 col / rDen col % 65536) + 1199883437756503237105708 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r796 col / rDen col % 65536) + 1216789867881547920714532 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r806 col / rDen col % 65536) + 981651047022959463068422 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r816 col / rDen col % 65536) + 1229288025525807127024742 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r826 col / rDen col % 65536) + 1185165461410078317033812 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r836 col / rDen col % 65536) + 1356809592323552430721524 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r846 col / rDen col % 65536) + 1221038769398088253919881 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r856 col / rDen col % 65536) + 1205373211076689630623748 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r866 col / rDen col % 65536) + 1236360830549463586131502 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r876 col / rDen col % 65536) + 1125356136292215696609378 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r886 col / rDen col % 65536) + 1107594840637461617227726 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r896 col / rDen col % 65536) + 1146729490306995318960581 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r906 col / rDen col % 65536) + 1126278728073764445562937 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r916 col / rDen col % 65536) + 1105853417141056266092416 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r926 col / rDen col % 65536) + 1402860681522568720529183 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r936 col / rDen col % 65536) + 1208514621075113095079212 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r946 col / rDen col % 65536) + 1209217009209172420121544 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r956 col / rDen col % 65536) + 1214389766102060781789148 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r966 col / rDen col % 65536) + 1125890240581299981754221 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r976 col / rDen col % 65536) + 742286053960587572875770 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176573450701666430712426905 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_568 (col : Nat) : specialized568 col = jrNat 568 col := by
  rfl

def alphaSpecial568 (b : Nat) : Nat :=
  sumNat (fun j => (specialized568 (20*b+j) - if 568 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_568 (b : Nat) : alphaPart 568 b = alphaSpecial568 b := by
  unfold alphaPart alphaSpecial568
  simp only [specialized_correct_568]

theorem alpha_part_568_0 : alphaPart 568 0 = 4646161196186123154717038 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_1 : alphaPart 568 1 = 5066215070955391916619174 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_2 : alphaPart 568 2 = 5431867510999119560467195 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_3 : alphaPart 568 3 = 7639663265913635328753970 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_4 : alphaPart 568 4 = 4720832704322593791685780 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_5 : alphaPart 568 5 = 6058693227260305431998436 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_6 : alphaPart 568 6 = 6637109191763425443886593 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_7 : alphaPart 568 7 = 7708047483507511570913030 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_8 : alphaPart 568 8 = 5495787960061124807120282 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_9 : alphaPart 568 9 = 6424013462059525483206104 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_10 : alphaPart 568 10 = 8214063990715601718650224 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_11 : alphaPart 568 11 = 8452703810826458814017604 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_12 : alphaPart 568 12 = 6454120260967338546370941 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_13 : alphaPart 568 13 = 5761053427405845072261319 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_14 : alphaPart 568 14 = 7390849114971336403351883 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_15 : alphaPart 568 15 = 7369178337943500417205527 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_16 : alphaPart 568 16 = 6431531680813310472920426 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_17 : alphaPart 568 17 = 6871541758474964648727964 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_18 : alphaPart 568 18 = 5356218826477643584715854 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_19 : alphaPart 568 19 = 8470040501262414825662133 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_20 : alphaPart 568 20 = 7045049245101744986953604 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_21 : alphaPart 568 21 = 6303460431433166208020902 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_22 : alphaPart 568 22 = 7051654836447102579754209 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_23 : alphaPart 568 23 = 6016485628562064380266135 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_24 : alphaPart 568 24 = 4952998641116999828132217 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_25 : alphaPart 568 25 = 5708089758370787345542670 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_26 : alphaPart 568 26 = 6857615319523696190651906 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_27 : alphaPart 568 27 = 5510748636655784071804832 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_28 : alphaPart 568 28 = 6250689616694642752300558 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_29 : alphaPart 568 29 = 6639369212380060023844334 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_30 : alphaPart 568 30 = 5426696956158280520778777 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_31 : alphaPart 568 31 = 7481972325060259622834788 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_32 : alphaPart 568 32 = 8805412698390311142874248 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_33 : alphaPart 568 33 = 4240459400496047458762762 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_34 : alphaPart 568 34 = 8176824443753821628963182 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_35 : alphaPart 568 35 = 9429121433369071132057819 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_36 : alphaPart 568 36 = 7405347030364693582327145 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_37 : alphaPart 568 37 = 3158623193492973595632202 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_38 : alphaPart 568 38 = 5922662761188711465284495 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_39 : alphaPart 568 39 = 6479296446856637789165800 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_40 : alphaPart 568 40 = 6891885768847481455843818 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_41 : alphaPart 568 41 = 6746347409079935047452094 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_42 : alphaPart 568 42 = 7552449163820464187724061 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_43 : alphaPart 568 43 = 6437999930644319377592183 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_44 : alphaPart 568 44 = 6438188140509273938466608 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_45 : alphaPart 568 45 = 8468620595088762741593649 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_46 : alphaPart 568 46 = 6409567735667242235402724 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_47 : alphaPart 568 47 = 6824165980050209753175261 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_48 : alphaPart 568 48 = 6363777782010208666077510 := by
  rw [alpha_special_eq_568]
  decide +kernel
theorem alpha_part_568_49 : alphaPart 568 49 = 5645274406539952711326503 := by
  rw [alpha_special_eq_568]
  decide +kernel

def alphaValues568 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4646161196186123154717038 else (if b < 2 then 5066215070955391916619174 else 5431867510999119560467195)) else (if b < 4 then 7639663265913635328753970 else (if b < 5 then 4720832704322593791685780 else 6058693227260305431998436))) else (if b < 9 then (if b < 7 then 6637109191763425443886593 else (if b < 8 then 7708047483507511570913030 else 5495787960061124807120282)) else (if b < 10 then 6424013462059525483206104 else (if b < 11 then 8214063990715601718650224 else 8452703810826458814017604)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6454120260967338546370941 else (if b < 14 then 5761053427405845072261319 else 7390849114971336403351883)) else (if b < 16 then 7369178337943500417205527 else (if b < 17 then 6431531680813310472920426 else 6871541758474964648727964))) else (if b < 21 then (if b < 19 then 5356218826477643584715854 else (if b < 20 then 8470040501262414825662133 else 7045049245101744986953604)) else (if b < 23 then (if b < 22 then 6303460431433166208020902 else 7051654836447102579754209) else (if b < 24 then 6016485628562064380266135 else 4952998641116999828132217))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5708089758370787345542670 else (if b < 27 then 6857615319523696190651906 else 5510748636655784071804832)) else (if b < 29 then 6250689616694642752300558 else (if b < 30 then 6639369212380060023844334 else 5426696956158280520778777))) else (if b < 34 then (if b < 32 then 7481972325060259622834788 else (if b < 33 then 8805412698390311142874248 else 4240459400496047458762762)) else (if b < 35 then 8176824443753821628963182 else (if b < 36 then 9429121433369071132057819 else 7405347030364693582327145)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3158623193492973595632202 else (if b < 39 then 5922662761188711465284495 else 6479296446856637789165800)) else (if b < 41 then 6891885768847481455843818 else (if b < 42 then 6746347409079935047452094 else 7552449163820464187724061))) else (if b < 46 then (if b < 44 then 6437999930644319377592183 else (if b < 45 then 6438188140509273938466608 else 8468620595088762741593649)) else (if b < 48 then (if b < 47 then 6409567735667242235402724 else 6824165980050209753175261) else (if b < 49 then 6363777782010208666077510 else 5645274406539952711326503))))))

theorem alpha_row_568 : alphaRow 568 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 568 380000000000000000000000000 alphaValues568
  · intro b
    fin_cases b
    · exact alpha_part_568_0
    · exact alpha_part_568_1
    · exact alpha_part_568_2
    · exact alpha_part_568_3
    · exact alpha_part_568_4
    · exact alpha_part_568_5
    · exact alpha_part_568_6
    · exact alpha_part_568_7
    · exact alpha_part_568_8
    · exact alpha_part_568_9
    · exact alpha_part_568_10
    · exact alpha_part_568_11
    · exact alpha_part_568_12
    · exact alpha_part_568_13
    · exact alpha_part_568_14
    · exact alpha_part_568_15
    · exact alpha_part_568_16
    · exact alpha_part_568_17
    · exact alpha_part_568_18
    · exact alpha_part_568_19
    · exact alpha_part_568_20
    · exact alpha_part_568_21
    · exact alpha_part_568_22
    · exact alpha_part_568_23
    · exact alpha_part_568_24
    · exact alpha_part_568_25
    · exact alpha_part_568_26
    · exact alpha_part_568_27
    · exact alpha_part_568_28
    · exact alpha_part_568_29
    · exact alpha_part_568_30
    · exact alpha_part_568_31
    · exact alpha_part_568_32
    · exact alpha_part_568_33
    · exact alpha_part_568_34
    · exact alpha_part_568_35
    · exact alpha_part_568_36
    · exact alpha_part_568_37
    · exact alpha_part_568_38
    · exact alpha_part_568_39
    · exact alpha_part_568_40
    · exact alpha_part_568_41
    · exact alpha_part_568_42
    · exact alpha_part_568_43
    · exact alpha_part_568_44
    · exact alpha_part_568_45
    · exact alpha_part_568_46
    · exact alpha_part_568_47
    · exact alpha_part_568_48
    · exact alpha_part_568_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
