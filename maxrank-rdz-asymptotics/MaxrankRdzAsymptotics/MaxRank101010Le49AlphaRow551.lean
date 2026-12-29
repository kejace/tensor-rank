module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized551 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272836833340682396826444 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r495 col / rDen col % 65536) + 1233391115637441140849338 * (r981 col / rDen col % 65536))) + (1296866153621733099679816 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r505 col / rDen col % 65536) + 1159916811173285676354348 * (r991 col / rDen col % 65536))) + (1306412149228034534863341 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r515 col / rDen col % 65536) + 1308557442588340006655271 * (r1001 col / rDen col % 65536))) + (1158917551488352133742318 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r525 col / rDen col % 65536) + 1198505520820732498373938 * (r1011 col / rDen col % 65536))) + (1176638040662021727084556 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r535 col / rDen col % 65536) + 1217100941186716332792436 * (r1021 col / rDen col % 65536))) + (1191754534660754958782626 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r545 col / rDen col % 65536) + 1088641999290019143906676 * (r1031 col / rDen col % 65536))) + (1072676709549804906369071 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r555 col / rDen col % 65536) + 1275387258968686838319195 * (r1041 col / rDen col % 65536))) + (1251591653678978654118429 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r565 col / rDen col % 65536) + 1033403827291170001443776 * (r1051 col / rDen col % 65536))) + (1095414000380858369761833 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r575 col / rDen col % 65536) + 1161616227398872615471720 * (r1061 col / rDen col % 65536))) + (1208429349233955425789360 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r585 col / rDen col % 65536) + 1208611142535270593382256 * (r1071 col / rDen col % 65536))) + (1050444918651942276729876 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r595 col / rDen col % 65536) + 1074792279065467125642176 * (r1081 col / rDen col % 65536))) + (1183032870926894172729688 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r605 col / rDen col % 65536) + 1321974185563050372350680 * (r1091 col / rDen col % 65536))) + (1191693919786686969312146 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r615 col / rDen col % 65536) + 1206600077554716994440882 * (r1101 col / rDen col % 65536))) + (1201627776873229651845449 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r625 col / rDen col % 65536) + 1183174987052522103875409 * (r1111 col / rDen col % 65536))) + (1210465045361332669611040 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r635 col / rDen col % 65536) + 1188226422327806157857064 * (r1121 col / rDen col % 65536))) + (1214264924043081078147690 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r645 col / rDen col % 65536) + 1257067505863693818815504 * (r1131 col / rDen col % 65536))) + (1193234131219250737234626 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r655 col / rDen col % 65536) + 1229996965091574212500872 * (r1141 col / rDen col % 65536))) + (1177646870965992318060950 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r665 col / rDen col % 65536) + 1213205481333588431232184 * (r1151 col / rDen col % 65536))) + (1228859685052878602826176 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r675 col / rDen col % 65536) + 1175615314365605643996176 * (r1161 col / rDen col % 65536))) + (1228237810570093613144576 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r685 col / rDen col % 65536) + 1210919952113738542555968 * (r1171 col / rDen col % 65536))) + (1125893780488848207641226 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r695 col / rDen col % 65536) + 1214168602224456995855026 * (r1181 col / rDen col % 65536))) + (1196036325885782379510848 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r705 col / rDen col % 65536) + 1185808114208829925710310 * (r1191 col / rDen col % 65536))) + (1443073620614340496054782 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r715 col / rDen col % 65536) + 1280155595849153463564014 * (r1201 col / rDen col % 65536))) + (1191434663256919561773712 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r725 col / rDen col % 65536) + 1178170897638320386700328 * (r1211 col / rDen col % 65536))) + (1220819397474258133589911 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r735 col / rDen col % 65536) + 1222435155311603962064916 * (r1221 col / rDen col % 65536))) + (1168095171873225608208796 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r745 col / rDen col % 65536) + 1311309462303529021259140 * (r1231 col / rDen col % 65536))) + (1225535095539841273695456 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r755 col / rDen col % 65536) + 1208073935410355589172066 * (r1241 col / rDen col % 65536))) + (1216140863435545327170034 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r765 col / rDen col % 65536) + 1299491421280184643628828 * (r1251 col / rDen col % 65536))) + (1214169515838086782901215 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r775 col / rDen col % 65536) + 1054164282247975385139943 * (r1261 col / rDen col % 65536))) + (1224053684914762203573656 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r785 col / rDen col % 65536) + 1238969231632346819163444 * (r1271 col / rDen col % 65536))) + (1205013947553409015840412 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r795 col / rDen col % 65536) + 1209340676898420757080634 * (r1281 col / rDen col % 65536))) + (1217764055751864884909288 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r805 col / rDen col % 65536) + 1123087732143966988047832 * (r1291 col / rDen col % 65536))) + (902081502091721778417889 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r815 col / rDen col % 65536) + 1308765912238494325394013 * (r1301 col / rDen col % 65536))) + (1178088339110030310884142 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r825 col / rDen col % 65536) + 1201013988590192463299064 * (r1311 col / rDen col % 65536))) + (1115366891483136830463736 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r835 col / rDen col % 65536) + 1309018071360250863106136 * (r1321 col / rDen col % 65536))) + (1198677288899324485751776 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r845 col / rDen col % 65536) + 1012922236948374297984176 * (r1331 col / rDen col % 65536))) + (1396673494348656196391072 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r855 col / rDen col % 65536) + 1185087302330144688041760 * (r1341 col / rDen col % 65536))) + (1184449323175381874681419 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r865 col / rDen col % 65536) + 1269784395909536530736807 * (r1351 col / rDen col % 65536))) + (1213446551043017391470146 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r875 col / rDen col % 65536) + 1271500680774980504419394 * (r1361 col / rDen col % 65536))) + (1197629462590554114949312 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r885 col / rDen col % 65536) + 1253324768323061749077808 * (r1371 col / rDen col % 65536))) + (1022499424489647382503508 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r895 col / rDen col % 65536) + 1108263345024376366488836 * (r1381 col / rDen col % 65536))) + (1120012249318581320881628 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r905 col / rDen col % 65536) + 1119787495421916972658380 * (r1391 col / rDen col % 65536))) + (1199588926231017745205214 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r915 col / rDen col % 65536) + 1192050049460160666711356 * (r1401 col / rDen col % 65536))) + (1165145044728368206775284 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r925 col / rDen col % 65536) + 1299772684015986810696442 * (r1411 col / rDen col % 65536))) + (1209482161393260090255669 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r935 col / rDen col % 65536) + 1208927724565075467887788 * (r1421 col / rDen col % 65536))) + (1179027968362034803175263 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r945 col / rDen col % 65536) + 1202809891992371392247317 * (r1431 col / rDen col % 65536))) + (1210566288076856078681863 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r955 col / rDen col % 65536) + 1245338555497982742815869 * (r1441 col / rDen col % 65536))) + (1178090109005823525361532 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r965 col / rDen col % 65536) + 1304723710355950517086241 * (r1451 col / rDen col % 65536))) + (1189141287612327360564572 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r975 col / rDen col % 65536) + 1274708060389561607036238 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176855815612943471562165672 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_551 (col : Nat) : specialized551 col = jrNat 551 col := by
  rfl

def alphaSpecial551 (b : Nat) : Nat :=
  sumNat (fun j => (specialized551 (20*b+j) - if 551 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_551 (b : Nat) : alphaPart 551 b = alphaSpecial551 b := by
  unfold alphaPart alphaSpecial551
  simp only [specialized_correct_551]

theorem alpha_part_551_0 : alphaPart 551 0 = 5168329523818995918941366 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_1 : alphaPart 551 1 = 2937299220944263892366414 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_2 : alphaPart 551 2 = 2867185711111051589674575 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_3 : alphaPart 551 3 = 5300051669226880513900886 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_4 : alphaPart 551 4 = 4961872342467629809903973 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_5 : alphaPart 551 5 = 3671667514433434456465120 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_6 : alphaPart 551 6 = 4128558487519525014908724 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_7 : alphaPart 551 7 = 4723974271757573526157447 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_8 : alphaPart 551 8 = 3439701769055398310064297 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_9 : alphaPart 551 9 = 3860278749222658890218704 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_10 : alphaPart 551 10 = 3759928967222628145095488 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_11 : alphaPart 551 11 = 3755538981119860668421905 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_12 : alphaPart 551 12 = 5237469621852891009707939 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_13 : alphaPart 551 13 = 3574934580179459123806818 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_14 : alphaPart 551 14 = 4483147299132194509402056 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_15 : alphaPart 551 15 = 4654370629873784415119896 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_16 : alphaPart 551 16 = 4331281048297982177971628 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_17 : alphaPart 551 17 = 5142195252502292473802741 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_18 : alphaPart 551 18 = 3136817387267604124620099 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_19 : alphaPart 551 19 = 5174865234901036428075314 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_20 : alphaPart 551 20 = 5708247664408484332520748 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_21 : alphaPart 551 21 = 4632024056700146910833740 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_22 : alphaPart 551 22 = 4861861772421991867301096 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_23 : alphaPart 551 23 = 4597667608085087215196566 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_24 : alphaPart 551 24 = 4758373427734417918172730 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_25 : alphaPart 551 25 = 4106269185733359254888792 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_26 : alphaPart 551 26 = 4198159140212329731014926 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_27 : alphaPart 551 27 = 5293695226547802044599258 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_28 : alphaPart 551 28 = 2567590366816504836574999 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_29 : alphaPart 551 29 = 4319644541105728398426143 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_30 : alphaPart 551 30 = 2148086809519128054718266 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_31 : alphaPart 551 31 = 4128841609456035833739648 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_32 : alphaPart 551 32 = 4064812705561825108872723 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_33 : alphaPart 551 33 = 4746714477657382187028855 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_34 : alphaPart 551 34 = 4416242168602248639256008 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_35 : alphaPart 551 35 = 3584313009909694899712370 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_36 : alphaPart 551 36 = 4803548549256342913489104 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_37 : alphaPart 551 37 = 4522058667170612549402241 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_38 : alphaPart 551 38 = 3992681850459146285028708 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_39 : alphaPart 551 39 = 4278411805244312927658266 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_40 : alphaPart 551 40 = 5149079038313508885540477 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_41 : alphaPart 551 41 = 3714756786037421700497286 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_42 : alphaPart 551 42 = 4941765701103987170920423 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_43 : alphaPart 551 43 = 4621606012182999171982099 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_44 : alphaPart 551 44 = 6359964918010334979030254 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_45 : alphaPart 551 45 = 4211558762102282941057843 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_46 : alphaPart 551 46 = 3968999538168795827417625 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_47 : alphaPart 551 47 = 4293964030880252172689715 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_48 : alphaPart 551 48 = 3754028777385773757297767 := by
  rw [alpha_special_eq_551]
  decide +kernel
theorem alpha_part_551_49 : alphaPart 551 49 = 4416331553145749074098640 := by
  rw [alpha_special_eq_551]
  decide +kernel

def alphaValues551 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5168329523818995918941366 else (if b < 2 then 2937299220944263892366414 else 2867185711111051589674575)) else (if b < 4 then 5300051669226880513900886 else (if b < 5 then 4961872342467629809903973 else 3671667514433434456465120))) else (if b < 9 then (if b < 7 then 4128558487519525014908724 else (if b < 8 then 4723974271757573526157447 else 3439701769055398310064297)) else (if b < 10 then 3860278749222658890218704 else (if b < 11 then 3759928967222628145095488 else 3755538981119860668421905)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5237469621852891009707939 else (if b < 14 then 3574934580179459123806818 else 4483147299132194509402056)) else (if b < 16 then 4654370629873784415119896 else (if b < 17 then 4331281048297982177971628 else 5142195252502292473802741))) else (if b < 21 then (if b < 19 then 3136817387267604124620099 else (if b < 20 then 5174865234901036428075314 else 5708247664408484332520748)) else (if b < 23 then (if b < 22 then 4632024056700146910833740 else 4861861772421991867301096) else (if b < 24 then 4597667608085087215196566 else 4758373427734417918172730))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4106269185733359254888792 else (if b < 27 then 4198159140212329731014926 else 5293695226547802044599258)) else (if b < 29 then 2567590366816504836574999 else (if b < 30 then 4319644541105728398426143 else 2148086809519128054718266))) else (if b < 34 then (if b < 32 then 4128841609456035833739648 else (if b < 33 then 4064812705561825108872723 else 4746714477657382187028855)) else (if b < 35 then 4416242168602248639256008 else (if b < 36 then 3584313009909694899712370 else 4803548549256342913489104)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4522058667170612549402241 else (if b < 39 then 3992681850459146285028708 else 4278411805244312927658266)) else (if b < 41 then 5149079038313508885540477 else (if b < 42 then 3714756786037421700497286 else 4941765701103987170920423))) else (if b < 46 then (if b < 44 then 4621606012182999171982099 else (if b < 45 then 6359964918010334979030254 else 4211558762102282941057843)) else (if b < 48 then (if b < 47 then 3968999538168795827417625 else 4293964030880252172689715) else (if b < 49 then 3754028777385773757297767 else 4416331553145749074098640))))))

theorem alpha_row_551 : alphaRow 551 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 551 380000000000000000000000000 alphaValues551
  · intro b
    fin_cases b
    · exact alpha_part_551_0
    · exact alpha_part_551_1
    · exact alpha_part_551_2
    · exact alpha_part_551_3
    · exact alpha_part_551_4
    · exact alpha_part_551_5
    · exact alpha_part_551_6
    · exact alpha_part_551_7
    · exact alpha_part_551_8
    · exact alpha_part_551_9
    · exact alpha_part_551_10
    · exact alpha_part_551_11
    · exact alpha_part_551_12
    · exact alpha_part_551_13
    · exact alpha_part_551_14
    · exact alpha_part_551_15
    · exact alpha_part_551_16
    · exact alpha_part_551_17
    · exact alpha_part_551_18
    · exact alpha_part_551_19
    · exact alpha_part_551_20
    · exact alpha_part_551_21
    · exact alpha_part_551_22
    · exact alpha_part_551_23
    · exact alpha_part_551_24
    · exact alpha_part_551_25
    · exact alpha_part_551_26
    · exact alpha_part_551_27
    · exact alpha_part_551_28
    · exact alpha_part_551_29
    · exact alpha_part_551_30
    · exact alpha_part_551_31
    · exact alpha_part_551_32
    · exact alpha_part_551_33
    · exact alpha_part_551_34
    · exact alpha_part_551_35
    · exact alpha_part_551_36
    · exact alpha_part_551_37
    · exact alpha_part_551_38
    · exact alpha_part_551_39
    · exact alpha_part_551_40
    · exact alpha_part_551_41
    · exact alpha_part_551_42
    · exact alpha_part_551_43
    · exact alpha_part_551_44
    · exact alpha_part_551_45
    · exact alpha_part_551_46
    · exact alpha_part_551_47
    · exact alpha_part_551_48
    · exact alpha_part_551_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
