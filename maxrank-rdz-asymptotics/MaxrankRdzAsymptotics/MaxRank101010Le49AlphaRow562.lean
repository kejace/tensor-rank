module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized562 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r496 col / rDen col % 65536) + 1088656703358639345711496 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r506 col / rDen col % 65536) + 1205121258516750967548494 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r516 col / rDen col % 65536) + 1285999293630731198049395 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r526 col / rDen col % 65536) + 1174505909679991356386215 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r536 col / rDen col % 65536) + 1256170081467899869146049 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r546 col / rDen col % 65536) + 1014305510219701906641856 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r556 col / rDen col % 65536) + 1281001336625697511485663 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r566 col / rDen col % 65536) + 1154812814150858654274176 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r576 col / rDen col % 65536) + 1325926492396140089555536 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r586 col / rDen col % 65536) + 1211121559948143775105111 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r596 col / rDen col % 65536) + 1288530292386103737993616 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r606 col / rDen col % 65536) + 1284577289629706188481674 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r616 col / rDen col % 65536) + 1191210361565064967275055 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r626 col / rDen col % 65536) + 1334322409667851807691354 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r636 col / rDen col % 65536) + 1220639699086308107221052 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r646 col / rDen col % 65536) + 806846502425077116265792 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r656 col / rDen col % 65536) + 1358138579787127548319720 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r666 col / rDen col % 65536) + 1235107428446232974898904 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r676 col / rDen col % 65536) + 1144943800546564678808824 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r686 col / rDen col % 65536) + 1191176588234908260533244 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r696 col / rDen col % 65536) + 1208915572932990253177474 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r706 col / rDen col % 65536) + 1079460527578989943516186 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r716 col / rDen col % 65536) + 1228331834009247081198682 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r726 col / rDen col % 65536) + 1155394030167880203983728 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r736 col / rDen col % 65536) + 1177121890297859176112156 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r746 col / rDen col % 65536) + 1244111444925711578833873 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r756 col / rDen col % 65536) + 1208935473204892226147728 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r766 col / rDen col % 65536) + 1197299747127008923570636 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r776 col / rDen col % 65536) + 1322011071574748151877341 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r786 col / rDen col % 65536) + 1199883437756503237105708 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r796 col / rDen col % 65536) + 1216789867881547920714532 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r806 col / rDen col % 65536) + 981651047022959463068422 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r816 col / rDen col % 65536) + 1229288025525807127024742 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r826 col / rDen col % 65536) + 1185165461410078317033812 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r836 col / rDen col % 65536) + 1356809592323552430721524 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r846 col / rDen col % 65536) + 1221038769398088253919881 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r856 col / rDen col % 65536) + 1205373211076689630623748 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r866 col / rDen col % 65536) + 1236360830549463586131502 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r876 col / rDen col % 65536) + 1125356136292215696609378 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r886 col / rDen col % 65536) + 1107594840637461617227726 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r896 col / rDen col % 65536) + 1146729490306995318960581 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r906 col / rDen col % 65536) + 1126278728073764445562937 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r916 col / rDen col % 65536) + 1105853417141056266092416 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r926 col / rDen col % 65536) + 1402860681522568720529183 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r936 col / rDen col % 65536) + 1208514621075113095079212 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r946 col / rDen col % 65536) + 1209217009209172420121544 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r956 col / rDen col % 65536) + 1214389766102060781789148 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r966 col / rDen col % 65536) + 1125890240581299981754221 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r976 col / rDen col % 65536) + 742286053960587572875770 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176111196377716071384885927 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_562 (col : Nat) : specialized562 col = jrNat 562 col := by
  rfl

def alphaSpecial562 (b : Nat) : Nat :=
  sumNat (fun j => (specialized562 (20*b+j) - if 562 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_562 (b : Nat) : alphaPart 562 b = alphaSpecial562 b := by
  unfold alphaPart alphaSpecial562
  simp only [specialized_correct_562]

theorem alpha_part_562_0 : alphaPart 562 0 = 6199098833191201729809540 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_1 : alphaPart 562 1 = 4525334627640884409100998 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_2 : alphaPart 562 2 = 5253568520649609760278282 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_3 : alphaPart 562 3 = 3795736189590511943283755 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_4 : alphaPart 562 4 = 4563080781550143327008189 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_5 : alphaPart 562 5 = 4670988681773229971092011 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_6 : alphaPart 562 6 = 6061689130356708507665003 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_7 : alphaPart 562 7 = 7283531786240093355161123 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_8 : alphaPart 562 8 = 6020776616113390981790891 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_9 : alphaPart 562 9 = 4626793932278198205009305 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_10 : alphaPart 562 10 = 4502216388092237521213721 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_11 : alphaPart 562 11 = 6659641684736214103009036 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_12 : alphaPart 562 12 = 4898541674218632847271507 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_13 : alphaPart 562 13 = 6152773027743268512147028 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_14 : alphaPart 562 14 = 5612301624104555770951626 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_15 : alphaPart 562 15 = 3754556179427646823975620 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_16 : alphaPart 562 16 = 4747054602534724454785296 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_17 : alphaPart 562 17 = 5143832553811039947814736 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_18 : alphaPart 562 18 = 5941082286925259808688381 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_19 : alphaPart 562 19 = 4914057142425854073829177 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_20 : alphaPart 562 20 = 7234180887802180158316603 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_21 : alphaPart 562 21 = 6384800136396082505297425 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_22 : alphaPart 562 22 = 4811492741449818279407553 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_23 : alphaPart 562 23 = 5263491619128711029665975 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_24 : alphaPart 562 24 = 5292306965000913781266731 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_25 : alphaPart 562 25 = 5925312988844431681177803 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_26 : alphaPart 562 26 = 5449283375328667628533295 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_27 : alphaPart 562 27 = 5628659944769692666280258 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_28 : alphaPart 562 28 = 5242788388706507303479051 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_29 : alphaPart 562 29 = 6358533272901289234683144 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_30 : alphaPart 562 30 = 4886695500176814704783296 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_31 : alphaPart 562 31 = 4380096101941880670484072 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_32 : alphaPart 562 32 = 6071050739275436897877735 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_33 : alphaPart 562 33 = 6580667748570948082549558 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_34 : alphaPart 562 34 = 5292082424828591595319864 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_35 : alphaPart 562 35 = 5373107571546363867923271 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_36 : alphaPart 562 36 = 5184099169660137985724668 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_37 : alphaPart 562 37 = 5411400101823210271526318 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_38 : alphaPart 562 38 = 4523904735218072067658364 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_39 : alphaPart 562 39 = 4962431324640151550541887 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_40 : alphaPart 562 40 = 4523054139497336590687580 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_41 : alphaPart 562 41 = 5799893402174368435723909 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_42 : alphaPart 562 42 = 5698956882124324441299140 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_43 : alphaPart 562 43 = 3682419473890586677416362 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_44 : alphaPart 562 44 = 5447059974774195917788112 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_45 : alphaPart 562 45 = 4728287552326220506209058 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_46 : alphaPart 562 46 = 6066717114874371166632765 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_47 : alphaPart 562 47 = 4576664652567758378489996 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_48 : alphaPart 562 48 = 5922819298536233092193886 := by
  rw [alpha_special_eq_562]
  decide +kernel
theorem alpha_part_562_49 : alphaPart 562 49 = 6648782469458025458404812 := by
  rw [alpha_special_eq_562]
  decide +kernel

def alphaValues562 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6199098833191201729809540 else (if b < 2 then 4525334627640884409100998 else 5253568520649609760278282)) else (if b < 4 then 3795736189590511943283755 else (if b < 5 then 4563080781550143327008189 else 4670988681773229971092011))) else (if b < 9 then (if b < 7 then 6061689130356708507665003 else (if b < 8 then 7283531786240093355161123 else 6020776616113390981790891)) else (if b < 10 then 4626793932278198205009305 else (if b < 11 then 4502216388092237521213721 else 6659641684736214103009036)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4898541674218632847271507 else (if b < 14 then 6152773027743268512147028 else 5612301624104555770951626)) else (if b < 16 then 3754556179427646823975620 else (if b < 17 then 4747054602534724454785296 else 5143832553811039947814736))) else (if b < 21 then (if b < 19 then 5941082286925259808688381 else (if b < 20 then 4914057142425854073829177 else 7234180887802180158316603)) else (if b < 23 then (if b < 22 then 6384800136396082505297425 else 4811492741449818279407553) else (if b < 24 then 5263491619128711029665975 else 5292306965000913781266731))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5925312988844431681177803 else (if b < 27 then 5449283375328667628533295 else 5628659944769692666280258)) else (if b < 29 then 5242788388706507303479051 else (if b < 30 then 6358533272901289234683144 else 4886695500176814704783296))) else (if b < 34 then (if b < 32 then 4380096101941880670484072 else (if b < 33 then 6071050739275436897877735 else 6580667748570948082549558)) else (if b < 35 then 5292082424828591595319864 else (if b < 36 then 5373107571546363867923271 else 5184099169660137985724668)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5411400101823210271526318 else (if b < 39 then 4523904735218072067658364 else 4962431324640151550541887)) else (if b < 41 then 4523054139497336590687580 else (if b < 42 then 5799893402174368435723909 else 5698956882124324441299140))) else (if b < 46 then (if b < 44 then 3682419473890586677416362 else (if b < 45 then 5447059974774195917788112 else 4728287552326220506209058)) else (if b < 48 then (if b < 47 then 6066717114874371166632765 else 4576664652567758378489996) else (if b < 49 then 5922819298536233092193886 else 6648782469458025458404812))))))

theorem alpha_row_562 : alphaRow 562 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 562 380000000000000000000000000 alphaValues562
  · intro b
    fin_cases b
    · exact alpha_part_562_0
    · exact alpha_part_562_1
    · exact alpha_part_562_2
    · exact alpha_part_562_3
    · exact alpha_part_562_4
    · exact alpha_part_562_5
    · exact alpha_part_562_6
    · exact alpha_part_562_7
    · exact alpha_part_562_8
    · exact alpha_part_562_9
    · exact alpha_part_562_10
    · exact alpha_part_562_11
    · exact alpha_part_562_12
    · exact alpha_part_562_13
    · exact alpha_part_562_14
    · exact alpha_part_562_15
    · exact alpha_part_562_16
    · exact alpha_part_562_17
    · exact alpha_part_562_18
    · exact alpha_part_562_19
    · exact alpha_part_562_20
    · exact alpha_part_562_21
    · exact alpha_part_562_22
    · exact alpha_part_562_23
    · exact alpha_part_562_24
    · exact alpha_part_562_25
    · exact alpha_part_562_26
    · exact alpha_part_562_27
    · exact alpha_part_562_28
    · exact alpha_part_562_29
    · exact alpha_part_562_30
    · exact alpha_part_562_31
    · exact alpha_part_562_32
    · exact alpha_part_562_33
    · exact alpha_part_562_34
    · exact alpha_part_562_35
    · exact alpha_part_562_36
    · exact alpha_part_562_37
    · exact alpha_part_562_38
    · exact alpha_part_562_39
    · exact alpha_part_562_40
    · exact alpha_part_562_41
    · exact alpha_part_562_42
    · exact alpha_part_562_43
    · exact alpha_part_562_44
    · exact alpha_part_562_45
    · exact alpha_part_562_46
    · exact alpha_part_562_47
    · exact alpha_part_562_48
    · exact alpha_part_562_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
