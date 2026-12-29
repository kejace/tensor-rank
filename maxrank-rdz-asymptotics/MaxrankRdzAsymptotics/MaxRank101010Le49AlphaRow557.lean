module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized557 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188065621990330301754732 * (r5 col / rDen col % 65536) + 1142759785182944097500728 * (r495 col / rDen col % 65536) + 1233391115637441140849338 * (r987 col / rDen col % 65536))) + (1256774230332427306901972 * (r15 col / rDen col % 65536) + 1199007379749361814605404 * (r505 col / rDen col % 65536) + 1159916811173285676354348 * (r997 col / rDen col % 65536))) + (1154269455834729716104151 * (r25 col / rDen col % 65536) + 1134724544639030290898481 * (r515 col / rDen col % 65536) + 1308557442588340006655271 * (r1007 col / rDen col % 65536))) + (1211167307090063221623608 * (r35 col / rDen col % 65536) + 1206304553197477867916092 * (r525 col / rDen col % 65536) + 1198505520820732498373938 * (r1017 col / rDen col % 65536))) + (1222132346012016126470256 * (r45 col / rDen col % 65536) + 1248035775755404951570828 * (r535 col / rDen col % 65536) + 1217100941186716332792436 * (r1027 col / rDen col % 65536))) + (1169383512190253954515276 * (r55 col / rDen col % 65536) + 1301094466605337769184496 * (r545 col / rDen col % 65536) + 1088641999290019143906676 * (r1037 col / rDen col % 65536))) + (1113914230622069914352151 * (r65 col / rDen col % 65536) + 1078838398243727576649701 * (r555 col / rDen col % 65536) + 1275387258968686838319195 * (r1047 col / rDen col % 65536))) + (1106201456708426560353981 * (r75 col / rDen col % 65536) + 1429992046937367809578176 * (r565 col / rDen col % 65536) + 1033403827291170001443776 * (r1057 col / rDen col % 65536))) + (1226174300353830705733961 * (r85 col / rDen col % 65536) + 1185416213085943357087336 * (r575 col / rDen col % 65536) + 1161616227398872615471720 * (r1067 col / rDen col % 65536))) + (1209161127367645138960112 * (r95 col / rDen col % 65536) + 1208524913671808396555281 * (r585 col / rDen col % 65536) + 1208611142535270593382256 * (r1077 col / rDen col % 65536))) + (1082331842771720036383276 * (r105 col / rDen col % 65536) + 1251518600385402178873936 * (r595 col / rDen col % 65536) + 1074792279065467125642176 * (r1087 col / rDen col % 65536))) + (1035271918472198374355224 * (r115 col / rDen col % 65536) + 921806900556026883220873 * (r605 col / rDen col % 65536) + 1321974185563050372350680 * (r1097 col / rDen col % 65536))) + (1217463581521626102743944 * (r125 col / rDen col % 65536) + 1186177405467447955376644 * (r615 col / rDen col % 65536) + 1206600077554716994440882 * (r1107 col / rDen col % 65536))) + (1202258284928950402272750 * (r135 col / rDen col % 65536) + 1232979425038087446259118 * (r625 col / rDen col % 65536) + 1183174987052522103875409 * (r1117 col / rDen col % 65536))) + (1140548152809474829482744 * (r145 col / rDen col % 65536) + 1291698863262589983419387 * (r635 col / rDen col % 65536) + 1188226422327806157857064 * (r1127 col / rDen col % 65536))) + (1216034502645371386597554 * (r155 col / rDen col % 65536) + 1283669217584524803725832 * (r645 col / rDen col % 65536) + 1257067505863693818815504 * (r1137 col / rDen col % 65536))) + (1222742421488565923251488 * (r165 col / rDen col % 65536) + 1342566884449456536875264 * (r655 col / rDen col % 65536) + 1229996965091574212500872 * (r1147 col / rDen col % 65536))) + (1215450221327879550675442 * (r175 col / rDen col % 65536) + 1218363537095799613290364 * (r665 col / rDen col % 65536) + 1213205481333588431232184 * (r1157 col / rDen col % 65536))) + (1287900075251435327966176 * (r185 col / rDen col % 65536) + 1003756304063288676860782 * (r675 col / rDen col % 65536) + 1175615314365605643996176 * (r1167 col / rDen col % 65536))) + (1228800443233981119598208 * (r195 col / rDen col % 65536) + 1223074570837185615411720 * (r685 col / rDen col % 65536) + 1210919952113738542555968 * (r1177 col / rDen col % 65536))) + (1109011943871147995654876 * (r205 col / rDen col % 65536) + 1207516252724046253246648 * (r695 col / rDen col % 65536) + 1214168602224456995855026 * (r1187 col / rDen col % 65536))) + (1169466741274377074118392 * (r215 col / rDen col % 65536) + 1388072598697962874704820 * (r705 col / rDen col % 65536) + 1185808114208829925710310 * (r1197 col / rDen col % 65536))) + (1174526993658599149900044 * (r225 col / rDen col % 65536) + 1201596641874489778074792 * (r715 col / rDen col % 65536) + 1280155595849153463564014 * (r1207 col / rDen col % 65536))) + (1298611309773855292146100 * (r235 col / rDen col % 65536) + 1097856418832029094023474 * (r725 col / rDen col % 65536) + 1178170897638320386700328 * (r1217 col / rDen col % 65536))) + (1192191044431608548653499 * (r245 col / rDen col % 65536) + 1022792972088923145636156 * (r735 col / rDen col % 65536) + 1222435155311603962064916 * (r1227 col / rDen col % 65536))) + (1220996468790525905717332 * (r255 col / rDen col % 65536) + 1253454453596796850523317 * (r745 col / rDen col % 65536) + 1311309462303529021259140 * (r1237 col / rDen col % 65536))) + (1266176993864618132386816 * (r265 col / rDen col % 65536) + 1208671251243639828666880 * (r755 col / rDen col % 65536) + 1208073935410355589172066 * (r1247 col / rDen col % 65536))) + (1120689442288708891341502 * (r275 col / rDen col % 65536) + 1123514009157667734759538 * (r765 col / rDen col % 65536) + 1299491421280184643628828 * (r1257 col / rDen col % 65536))) + (1228133202489837757295023 * (r285 col / rDen col % 65536) + 1199223369686875761634785 * (r775 col / rDen col % 65536) + 1054164282247975385139943 * (r1267 col / rDen col % 65536))) + (1152660016695495572569572 * (r295 col / rDen col % 65536) + 1159649484325710031020308 * (r785 col / rDen col % 65536) + 1238969231632346819163444 * (r1277 col / rDen col % 65536))) + (1204511840391298083399660 * (r305 col / rDen col % 65536) + 1206139560378206802672814 * (r795 col / rDen col % 65536) + 1209340676898420757080634 * (r1287 col / rDen col % 65536))) + (1211444963722422891601552 * (r315 col / rDen col % 65536) + 1200079663087288149662422 * (r805 col / rDen col % 65536) + 1123087732143966988047832 * (r1297 col / rDen col % 65536))) + (1114659770847974856217451 * (r325 col / rDen col % 65536) + 1187584303585755855744351 * (r815 col / rDen col % 65536) + 1308765912238494325394013 * (r1307 col / rDen col % 65536))) + (1224891952258485593933148 * (r335 col / rDen col % 65536) + 1190451334125532834273160 * (r825 col / rDen col % 65536) + 1201013988590192463299064 * (r1317 col / rDen col % 65536))) + (1214247625727005869998196 * (r345 col / rDen col % 65536) + 1215589225168695422367534 * (r835 col / rDen col % 65536) + 1309018071360250863106136 * (r1327 col / rDen col % 65536))) + (1337695436829060382789376 * (r355 col / rDen col % 65536) + 1130173727169166789633616 * (r845 col / rDen col % 65536) + 1012922236948374297984176 * (r1337 col / rDen col % 65536))) + (1535731896351804868626144 * (r365 col / rDen col % 65536) + 1184667522303232614413084 * (r855 col / rDen col % 65536) + 1185087302330144688041760 * (r1347 col / rDen col % 65536))) + (1072968517220153270113309 * (r375 col / rDen col % 65536) + 1084449379458183165410899 * (r865 col / rDen col % 65536) + 1269784395909536530736807 * (r1357 col / rDen col % 65536))) + (1097498092812725103048351 * (r385 col / rDen col % 65536) + 1169918647488090881545326 * (r875 col / rDen col % 65536) + 1271500680774980504419394 * (r1367 col / rDen col % 65536))) + (1313957036958188989596880 * (r395 col / rDen col % 65536) + 1272795676996997843611519 * (r885 col / rDen col % 65536) + 1253324768323061749077808 * (r1377 col / rDen col % 65536))) + (1162534907905553334770768 * (r405 col / rDen col % 65536) + 1250755050521244301601396 * (r895 col / rDen col % 65536) + 1108263345024376366488836 * (r1387 col / rDen col % 65536))) + (1281435748330935430529276 * (r415 col / rDen col % 65536) + 1168949940558966222439701 * (r905 col / rDen col % 65536) + 1119787495421916972658380 * (r1397 col / rDen col % 65536))) + (1176660470274501206807688 * (r425 col / rDen col % 65536) + 1376009519933102084666616 * (r915 col / rDen col % 65536) + 1192050049460160666711356 * (r1407 col / rDen col % 65536))) + (1228154401532287224024118 * (r435 col / rDen col % 65536) + 1267732839782713661748623 * (r925 col / rDen col % 65536) + 1299772684015986810696442 * (r1417 col / rDen col % 65536))) + (1208646191336659152872947 * (r445 col / rDen col % 65536) + 1208582120697838537171108 * (r935 col / rDen col % 65536) + 1208927724565075467887788 * (r1427 col / rDen col % 65536))) + (1104641589012872928435721 * (r455 col / rDen col % 65536) + 1211540290669488315570221 * (r945 col / rDen col % 65536) + 1202809891992371392247317 * (r1437 col / rDen col % 65536))) + (1120357855371367931101795 * (r465 col / rDen col % 65536) + 1197835183758120955880743 * (r955 col / rDen col % 65536) + 1245338555497982742815869 * (r1447 col / rDen col % 65536))) + (1109911067391378305709030 * (r475 col / rDen col % 65536) + 1095076923132736818673686 * (r965 col / rDen col % 65536) + 1304723710355950517086241 * (r1457 col / rDen col % 65536))) + (1178053363067727395742791 * (r485 col / rDen col % 65536) + 982390145053590301172706 * (r975 col / rDen col % 65536) + 1274708060389561607036238 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176329569646909339828499024 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_557 (col : Nat) : specialized557 col = jrNat 557 col := by
  rfl

def alphaSpecial557 (b : Nat) : Nat :=
  sumNat (fun j => (specialized557 (20*b+j) - if 557 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_557 (b : Nat) : alphaPart 557 b = alphaSpecial557 b := by
  unfold alphaPart alphaSpecial557
  simp only [specialized_correct_557]

theorem alpha_part_557_0 : alphaPart 557 0 = 3968056758306788404827391 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_1 : alphaPart 557 1 = 5326276167444939992032366 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_2 : alphaPart 557 2 = 3911606108196665272069456 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_3 : alphaPart 557 3 = 4740214586768263593161601 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_4 : alphaPart 557 4 = 4424483282475400179736078 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_5 : alphaPart 557 5 = 4497426851622757371337473 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_6 : alphaPart 557 6 = 3083574605114903380470686 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_7 : alphaPart 557 7 = 4555035486563737636884517 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_8 : alphaPart 557 8 = 4973356293363461444968675 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_9 : alphaPart 557 9 = 3919815489871620329822972 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_10 : alphaPart 557 10 = 4237964604091496796192587 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_11 : alphaPart 557 11 = 4725076586785916078233978 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_12 : alphaPart 557 12 = 6614203160998781745573654 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_13 : alphaPart 557 13 = 5417795854223071182016395 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_14 : alphaPart 557 14 = 6345390110436696720813951 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_15 : alphaPart 557 15 = 4250024719948485255105330 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_16 : alphaPart 557 16 = 4377792323737886955816595 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_17 : alphaPart 557 17 = 4083508390653698776011012 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_18 : alphaPart 557 18 = 4525727791026168838568737 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_19 : alphaPart 557 19 = 4544648033764742084418860 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_20 : alphaPart 557 20 = 4909813617327113575222339 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_21 : alphaPart 557 21 = 4737587035759885679143208 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_22 : alphaPart 557 22 = 4261475918501552347754147 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_23 : alphaPart 557 23 = 5441229439832643443794782 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_24 : alphaPart 557 24 = 4596142200022611794072599 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_25 : alphaPart 557 25 = 5664322971306093823229670 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_26 : alphaPart 557 26 = 4262189774428433146780654 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_27 : alphaPart 557 27 = 7459056154690140267223568 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_28 : alphaPart 557 28 = 4203978431173445683538228 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_29 : alphaPart 557 29 = 5389005726977114060318102 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_30 : alphaPart 557 30 = 4240625768386817621387679 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_31 : alphaPart 557 31 = 4185515852791580661023185 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_32 : alphaPart 557 32 = 4821782089973928476154335 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_33 : alphaPart 557 33 = 4102118218089170939021769 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_34 : alphaPart 557 34 = 4667472676214541014263443 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_35 : alphaPart 557 35 = 4643294715947490281824914 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_36 : alphaPart 557 36 = 6357990959968367589188956 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_37 : alphaPart 557 37 = 4456741953069817698144890 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_38 : alphaPart 557 38 = 4175025686260235682103560 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_39 : alphaPart 557 39 = 5456900070678177729229348 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_40 : alphaPart 557 40 = 5923892542429169708681337 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_41 : alphaPart 557 41 = 5136180042155278760447011 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_42 : alphaPart 557 42 = 4202807531803832728362427 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_43 : alphaPart 557 43 = 4512032613734725754502635 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_44 : alphaPart 557 44 = 5422876842814195150492147 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_45 : alphaPart 557 45 = 5751049961049706188592058 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_46 : alphaPart 557 46 = 4791052577690696144322161 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_47 : alphaPart 557 47 = 5609660123930030547511486 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_48 : alphaPart 557 48 = 4578365483447875056878586 := by
  rw [alpha_special_eq_557]
  decide +kernel
theorem alpha_part_557_49 : alphaPart 557 49 = 6025035703833362871630580 := by
  rw [alpha_special_eq_557]
  decide +kernel

def alphaValues557 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3968056758306788404827391 else (if b < 2 then 5326276167444939992032366 else 3911606108196665272069456)) else (if b < 4 then 4740214586768263593161601 else (if b < 5 then 4424483282475400179736078 else 4497426851622757371337473))) else (if b < 9 then (if b < 7 then 3083574605114903380470686 else (if b < 8 then 4555035486563737636884517 else 4973356293363461444968675)) else (if b < 10 then 3919815489871620329822972 else (if b < 11 then 4237964604091496796192587 else 4725076586785916078233978)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6614203160998781745573654 else (if b < 14 then 5417795854223071182016395 else 6345390110436696720813951)) else (if b < 16 then 4250024719948485255105330 else (if b < 17 then 4377792323737886955816595 else 4083508390653698776011012))) else (if b < 21 then (if b < 19 then 4525727791026168838568737 else (if b < 20 then 4544648033764742084418860 else 4909813617327113575222339)) else (if b < 23 then (if b < 22 then 4737587035759885679143208 else 4261475918501552347754147) else (if b < 24 then 5441229439832643443794782 else 4596142200022611794072599))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5664322971306093823229670 else (if b < 27 then 4262189774428433146780654 else 7459056154690140267223568)) else (if b < 29 then 4203978431173445683538228 else (if b < 30 then 5389005726977114060318102 else 4240625768386817621387679))) else (if b < 34 then (if b < 32 then 4185515852791580661023185 else (if b < 33 then 4821782089973928476154335 else 4102118218089170939021769)) else (if b < 35 then 4667472676214541014263443 else (if b < 36 then 4643294715947490281824914 else 6357990959968367589188956)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4456741953069817698144890 else (if b < 39 then 4175025686260235682103560 else 5456900070678177729229348)) else (if b < 41 then 5923892542429169708681337 else (if b < 42 then 5136180042155278760447011 else 4202807531803832728362427))) else (if b < 46 then (if b < 44 then 4512032613734725754502635 else (if b < 45 then 5422876842814195150492147 else 5751049961049706188592058)) else (if b < 48 then (if b < 47 then 4791052577690696144322161 else 5609660123930030547511486) else (if b < 49 then 4578365483447875056878586 else 6025035703833362871630580))))))

theorem alpha_row_557 : alphaRow 557 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 557 380000000000000000000000000 alphaValues557
  · intro b
    fin_cases b
    · exact alpha_part_557_0
    · exact alpha_part_557_1
    · exact alpha_part_557_2
    · exact alpha_part_557_3
    · exact alpha_part_557_4
    · exact alpha_part_557_5
    · exact alpha_part_557_6
    · exact alpha_part_557_7
    · exact alpha_part_557_8
    · exact alpha_part_557_9
    · exact alpha_part_557_10
    · exact alpha_part_557_11
    · exact alpha_part_557_12
    · exact alpha_part_557_13
    · exact alpha_part_557_14
    · exact alpha_part_557_15
    · exact alpha_part_557_16
    · exact alpha_part_557_17
    · exact alpha_part_557_18
    · exact alpha_part_557_19
    · exact alpha_part_557_20
    · exact alpha_part_557_21
    · exact alpha_part_557_22
    · exact alpha_part_557_23
    · exact alpha_part_557_24
    · exact alpha_part_557_25
    · exact alpha_part_557_26
    · exact alpha_part_557_27
    · exact alpha_part_557_28
    · exact alpha_part_557_29
    · exact alpha_part_557_30
    · exact alpha_part_557_31
    · exact alpha_part_557_32
    · exact alpha_part_557_33
    · exact alpha_part_557_34
    · exact alpha_part_557_35
    · exact alpha_part_557_36
    · exact alpha_part_557_37
    · exact alpha_part_557_38
    · exact alpha_part_557_39
    · exact alpha_part_557_40
    · exact alpha_part_557_41
    · exact alpha_part_557_42
    · exact alpha_part_557_43
    · exact alpha_part_557_44
    · exact alpha_part_557_45
    · exact alpha_part_557_46
    · exact alpha_part_557_47
    · exact alpha_part_557_48
    · exact alpha_part_557_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
