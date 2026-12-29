module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized561 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r496 col / rDen col % 65536) + 1088656703358639345711496 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r506 col / rDen col % 65536) + 1205121258516750967548494 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r516 col / rDen col % 65536) + 1285999293630731198049395 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r526 col / rDen col % 65536) + 1174505909679991356386215 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r536 col / rDen col % 65536) + 1256170081467899869146049 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r546 col / rDen col % 65536) + 1014305510219701906641856 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r556 col / rDen col % 65536) + 1281001336625697511485663 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r566 col / rDen col % 65536) + 1154812814150858654274176 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r576 col / rDen col % 65536) + 1325926492396140089555536 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r586 col / rDen col % 65536) + 1211121559948143775105111 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r596 col / rDen col % 65536) + 1288530292386103737993616 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r606 col / rDen col % 65536) + 1284577289629706188481674 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r616 col / rDen col % 65536) + 1191210361565064967275055 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r626 col / rDen col % 65536) + 1334322409667851807691354 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r636 col / rDen col % 65536) + 1220639699086308107221052 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r646 col / rDen col % 65536) + 806846502425077116265792 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r656 col / rDen col % 65536) + 1358138579787127548319720 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r666 col / rDen col % 65536) + 1235107428446232974898904 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r676 col / rDen col % 65536) + 1144943800546564678808824 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r686 col / rDen col % 65536) + 1191176588234908260533244 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r696 col / rDen col % 65536) + 1208915572932990253177474 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r706 col / rDen col % 65536) + 1079460527578989943516186 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r716 col / rDen col % 65536) + 1228331834009247081198682 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r726 col / rDen col % 65536) + 1155394030167880203983728 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r736 col / rDen col % 65536) + 1177121890297859176112156 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r746 col / rDen col % 65536) + 1244111444925711578833873 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r756 col / rDen col % 65536) + 1208935473204892226147728 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r766 col / rDen col % 65536) + 1197299747127008923570636 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r776 col / rDen col % 65536) + 1322011071574748151877341 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r786 col / rDen col % 65536) + 1199883437756503237105708 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r796 col / rDen col % 65536) + 1216789867881547920714532 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r806 col / rDen col % 65536) + 981651047022959463068422 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r816 col / rDen col % 65536) + 1229288025525807127024742 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r826 col / rDen col % 65536) + 1185165461410078317033812 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r836 col / rDen col % 65536) + 1356809592323552430721524 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r846 col / rDen col % 65536) + 1221038769398088253919881 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r856 col / rDen col % 65536) + 1205373211076689630623748 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r866 col / rDen col % 65536) + 1236360830549463586131502 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r876 col / rDen col % 65536) + 1125356136292215696609378 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r886 col / rDen col % 65536) + 1107594840637461617227726 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r896 col / rDen col % 65536) + 1146729490306995318960581 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r906 col / rDen col % 65536) + 1126278728073764445562937 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r916 col / rDen col % 65536) + 1105853417141056266092416 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r926 col / rDen col % 65536) + 1402860681522568720529183 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r936 col / rDen col % 65536) + 1208514621075113095079212 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r946 col / rDen col % 65536) + 1209217009209172420121544 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r956 col / rDen col % 65536) + 1214389766102060781789148 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r966 col / rDen col % 65536) + 1125890240581299981754221 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r976 col / rDen col % 65536) + 742286053960587572875770 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 174997520702614787047090554 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_561 (col : Nat) : specialized561 col = jrNat 561 col := by
  rfl

def alphaSpecial561 (b : Nat) : Nat :=
  sumNat (fun j => (specialized561 (20*b+j) - if 561 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_561 (b : Nat) : alphaPart 561 b = alphaSpecial561 b := by
  unfold alphaPart alphaSpecial561
  simp only [specialized_correct_561]

theorem alpha_part_561_0 : alphaPart 561 0 = 5506505646292924903752344 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_1 : alphaPart 561 1 = 6607870631234723548527383 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_2 : alphaPart 561 2 = 7010368198696423066258950 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_3 : alphaPart 561 3 = 7012858063334082622014073 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_4 : alphaPart 561 4 = 5976889736808658859758003 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_5 : alphaPart 561 5 = 5968637509073727921876661 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_6 : alphaPart 561 6 = 5088005572005200970551143 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_7 : alphaPart 561 7 = 4924967442713755804274951 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_8 : alphaPart 561 8 = 5362150871699067867911939 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_9 : alphaPart 561 9 = 5862243430705385034599639 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_10 : alphaPart 561 10 = 4901841369887094015243075 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_11 : alphaPart 561 11 = 5108076846487168550258541 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_12 : alphaPart 561 12 = 6040518942790829932887931 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_13 : alphaPart 561 13 = 3943230179380088097124678 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_14 : alphaPart 561 14 = 4318997720589744604298028 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_15 : alphaPart 561 15 = 6066375034661334290085864 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_16 : alphaPart 561 16 = 5964152824851748838535848 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_17 : alphaPart 561 17 = 7234058327131050526064086 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_18 : alphaPart 561 18 = 6001573380331903763320438 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_19 : alphaPart 561 19 = 6530170335455037163603083 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_20 : alphaPart 561 20 = 6365649594515556507439072 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_21 : alphaPart 561 21 = 3874610495035775287156031 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_22 : alphaPart 561 22 = 6765587691131614074170980 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_23 : alphaPart 561 23 = 4594282721575438617974838 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_24 : alphaPart 561 24 = 6016238688941107882004429 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_25 : alphaPart 561 25 = 6842188369244094533356475 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_26 : alphaPart 561 26 = 4840422973093348348368265 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_27 : alphaPart 561 27 = 5659476978479475986294205 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_28 : alphaPart 561 28 = 6079266560040262260908559 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_29 : alphaPart 561 29 = 5552473891068128086706627 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_30 : alphaPart 561 30 = 4248753230898832539301173 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_31 : alphaPart 561 31 = 7115260346564599878520908 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_32 : alphaPart 561 32 = 5309657011429620565005304 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_33 : alphaPart 561 33 = 5066062907400790473738221 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_34 : alphaPart 561 34 = 5723464595183495461722084 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_35 : alphaPart 561 35 = 6601166183631275410073110 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_36 : alphaPart 561 36 = 6728502397123705709423475 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_37 : alphaPart 561 37 = 5576098037479040105594686 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_38 : alphaPart 561 38 = 6149393456145637117624998 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_39 : alphaPart 561 39 = 7462481456795655586079874 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_40 : alphaPart 561 40 = 4700496980682898917521409 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_41 : alphaPart 561 41 = 6905665656768537202536433 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_42 : alphaPart 561 42 = 5895333302058620436662888 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_43 : alphaPart 561 43 = 7519255841744930738798141 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_44 : alphaPart 561 44 = 5470745433743646593572763 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_45 : alphaPart 561 45 = 5569056207827971735631334 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_46 : alphaPart 561 46 = 5342135013741676648486158 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_47 : alphaPart 561 47 = 6330134364532764930635906 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_48 : alphaPart 561 48 = 5982645577817093280827881 := by
  rw [alpha_special_eq_561]
  decide +kernel
theorem alpha_part_561_49 : alphaPart 561 49 = 5358461453553219905355346 := by
  rw [alpha_special_eq_561]
  decide +kernel

def alphaValues561 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5506505646292924903752344 else (if b < 2 then 6607870631234723548527383 else 7010368198696423066258950)) else (if b < 4 then 7012858063334082622014073 else (if b < 5 then 5976889736808658859758003 else 5968637509073727921876661))) else (if b < 9 then (if b < 7 then 5088005572005200970551143 else (if b < 8 then 4924967442713755804274951 else 5362150871699067867911939)) else (if b < 10 then 5862243430705385034599639 else (if b < 11 then 4901841369887094015243075 else 5108076846487168550258541)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6040518942790829932887931 else (if b < 14 then 3943230179380088097124678 else 4318997720589744604298028)) else (if b < 16 then 6066375034661334290085864 else (if b < 17 then 5964152824851748838535848 else 7234058327131050526064086))) else (if b < 21 then (if b < 19 then 6001573380331903763320438 else (if b < 20 then 6530170335455037163603083 else 6365649594515556507439072)) else (if b < 23 then (if b < 22 then 3874610495035775287156031 else 6765587691131614074170980) else (if b < 24 then 4594282721575438617974838 else 6016238688941107882004429))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6842188369244094533356475 else (if b < 27 then 4840422973093348348368265 else 5659476978479475986294205)) else (if b < 29 then 6079266560040262260908559 else (if b < 30 then 5552473891068128086706627 else 4248753230898832539301173))) else (if b < 34 then (if b < 32 then 7115260346564599878520908 else (if b < 33 then 5309657011429620565005304 else 5066062907400790473738221)) else (if b < 35 then 5723464595183495461722084 else (if b < 36 then 6601166183631275410073110 else 6728502397123705709423475)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5576098037479040105594686 else (if b < 39 then 6149393456145637117624998 else 7462481456795655586079874)) else (if b < 41 then 4700496980682898917521409 else (if b < 42 then 6905665656768537202536433 else 5895333302058620436662888))) else (if b < 46 then (if b < 44 then 7519255841744930738798141 else (if b < 45 then 5470745433743646593572763 else 5569056207827971735631334)) else (if b < 48 then (if b < 47 then 5342135013741676648486158 else 6330134364532764930635906) else (if b < 49 then 5982645577817093280827881 else 5358461453553219905355346))))))

theorem alpha_row_561 : alphaRow 561 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 561 380000000000000000000000000 alphaValues561
  · intro b
    fin_cases b
    · exact alpha_part_561_0
    · exact alpha_part_561_1
    · exact alpha_part_561_2
    · exact alpha_part_561_3
    · exact alpha_part_561_4
    · exact alpha_part_561_5
    · exact alpha_part_561_6
    · exact alpha_part_561_7
    · exact alpha_part_561_8
    · exact alpha_part_561_9
    · exact alpha_part_561_10
    · exact alpha_part_561_11
    · exact alpha_part_561_12
    · exact alpha_part_561_13
    · exact alpha_part_561_14
    · exact alpha_part_561_15
    · exact alpha_part_561_16
    · exact alpha_part_561_17
    · exact alpha_part_561_18
    · exact alpha_part_561_19
    · exact alpha_part_561_20
    · exact alpha_part_561_21
    · exact alpha_part_561_22
    · exact alpha_part_561_23
    · exact alpha_part_561_24
    · exact alpha_part_561_25
    · exact alpha_part_561_26
    · exact alpha_part_561_27
    · exact alpha_part_561_28
    · exact alpha_part_561_29
    · exact alpha_part_561_30
    · exact alpha_part_561_31
    · exact alpha_part_561_32
    · exact alpha_part_561_33
    · exact alpha_part_561_34
    · exact alpha_part_561_35
    · exact alpha_part_561_36
    · exact alpha_part_561_37
    · exact alpha_part_561_38
    · exact alpha_part_561_39
    · exact alpha_part_561_40
    · exact alpha_part_561_41
    · exact alpha_part_561_42
    · exact alpha_part_561_43
    · exact alpha_part_561_44
    · exact alpha_part_561_45
    · exact alpha_part_561_46
    · exact alpha_part_561_47
    · exact alpha_part_561_48
    · exact alpha_part_561_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
