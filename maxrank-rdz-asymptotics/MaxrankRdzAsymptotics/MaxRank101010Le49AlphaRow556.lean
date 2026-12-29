module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized556 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207158496739256829453276 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r495 col / rDen col % 65536) + 1233391115637441140849338 * (r986 col / rDen col % 65536))) + (1169889438072879679729990 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r505 col / rDen col % 65536) + 1159916811173285676354348 * (r996 col / rDen col % 65536))) + (1302813815835392120709881 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r515 col / rDen col % 65536) + 1308557442588340006655271 * (r1006 col / rDen col % 65536))) + (1214256836183905402433060 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r525 col / rDen col % 65536) + 1198505520820732498373938 * (r1016 col / rDen col % 65536))) + (1200022935877824646462376 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r535 col / rDen col % 65536) + 1217100941186716332792436 * (r1026 col / rDen col % 65536))) + (1257321728458248243100851 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r545 col / rDen col % 65536) + 1088641999290019143906676 * (r1036 col / rDen col % 65536))) + (1203575215028181489975072 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r555 col / rDen col % 65536) + 1275387258968686838319195 * (r1046 col / rDen col % 65536))) + (1305157683867467759815654 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r565 col / rDen col % 65536) + 1033403827291170001443776 * (r1056 col / rDen col % 65536))) + (1227987009323343840214663 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r575 col / rDen col % 65536) + 1161616227398872615471720 * (r1066 col / rDen col % 65536))) + (1202148761960434797037680 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r585 col / rDen col % 65536) + 1208611142535270593382256 * (r1076 col / rDen col % 65536))) + (1535567711578556590885476 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r595 col / rDen col % 65536) + 1074792279065467125642176 * (r1086 col / rDen col % 65536))) + (1351095554217469731252880 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r605 col / rDen col % 65536) + 1321974185563050372350680 * (r1096 col / rDen col % 65536))) + (1212632979779729566781330 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r615 col / rDen col % 65536) + 1206600077554716994440882 * (r1106 col / rDen col % 65536))) + (1206047792897197598596822 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r625 col / rDen col % 65536) + 1183174987052522103875409 * (r1116 col / rDen col % 65536))) + (1153211855648770580580472 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r635 col / rDen col % 65536) + 1188226422327806157857064 * (r1126 col / rDen col % 65536))) + (1234058046663750467427300 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r645 col / rDen col % 65536) + 1257067505863693818815504 * (r1136 col / rDen col % 65536))) + (1225240320204920286086122 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r655 col / rDen col % 65536) + 1229996965091574212500872 * (r1146 col / rDen col % 65536))) + (1234176123682211905859682 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r665 col / rDen col % 65536) + 1213205481333588431232184 * (r1156 col / rDen col % 65536))) + (1231402746129430497816176 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r675 col / rDen col % 65536) + 1175615314365605643996176 * (r1166 col / rDen col % 65536))) + (1217889142686405350006624 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r685 col / rDen col % 65536) + 1210919952113738542555968 * (r1176 col / rDen col % 65536))) + (1506154927478603766603601 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r695 col / rDen col % 65536) + 1214168602224456995855026 * (r1186 col / rDen col % 65536))) + (1209055349820851545491578 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r705 col / rDen col % 65536) + 1185808114208829925710310 * (r1196 col / rDen col % 65536))) + (1505783510201513598106549 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r715 col / rDen col % 65536) + 1280155595849153463564014 * (r1206 col / rDen col % 65536))) + (1268606326802030439360520 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r725 col / rDen col % 65536) + 1178170897638320386700328 * (r1216 col / rDen col % 65536))) + (1209493348889362622874950 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r735 col / rDen col % 65536) + 1222435155311603962064916 * (r1226 col / rDen col % 65536))) + (1195190572177725810204028 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r745 col / rDen col % 65536) + 1311309462303529021259140 * (r1236 col / rDen col % 65536))) + (1232999283053998856668606 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r755 col / rDen col % 65536) + 1208073935410355589172066 * (r1246 col / rDen col % 65536))) + (1260731334307240024145032 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r765 col / rDen col % 65536) + 1299491421280184643628828 * (r1256 col / rDen col % 65536))) + (1480986785289962341319683 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r775 col / rDen col % 65536) + 1054164282247975385139943 * (r1266 col / rDen col % 65536))) + (1223738179958866119172550 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r785 col / rDen col % 65536) + 1238969231632346819163444 * (r1276 col / rDen col % 65536))) + (1206132911775943008207592 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r795 col / rDen col % 65536) + 1209340676898420757080634 * (r1286 col / rDen col % 65536))) + (1221485486414768058054544 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r805 col / rDen col % 65536) + 1123087732143966988047832 * (r1296 col / rDen col % 65536))) + (923291836938504064527157 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r815 col / rDen col % 65536) + 1308765912238494325394013 * (r1306 col / rDen col % 65536))) + (1176747503914516995260174 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r825 col / rDen col % 65536) + 1201013988590192463299064 * (r1316 col / rDen col % 65536))) + (1376522920596318067967456 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r835 col / rDen col % 65536) + 1309018071360250863106136 * (r1326 col / rDen col % 65536))) + (1188963289767629896560976 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r845 col / rDen col % 65536) + 1012922236948374297984176 * (r1336 col / rDen col % 65536))) + (993739042445219641926128 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r855 col / rDen col % 65536) + 1185087302330144688041760 * (r1346 col / rDen col % 65536))) + (1133125319360498072537832 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r865 col / rDen col % 65536) + 1269784395909536530736807 * (r1356 col / rDen col % 65536))) + (1138048869221612089240943 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r875 col / rDen col % 65536) + 1271500680774980504419394 * (r1366 col / rDen col % 65536))) + (1244246194061109778694112 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r885 col / rDen col % 65536) + 1253324768323061749077808 * (r1376 col / rDen col % 65536))) + (1148239297502172139401160 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r895 col / rDen col % 65536) + 1108263345024376366488836 * (r1386 col / rDen col % 65536))) + (1454077240193440840950452 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r905 col / rDen col % 65536) + 1119787495421916972658380 * (r1396 col / rDen col % 65536))) + (1210423047093851232495740 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r915 col / rDen col % 65536) + 1192050049460160666711356 * (r1406 col / rDen col % 65536))) + (1143025409108358896173192 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r925 col / rDen col % 65536) + 1299772684015986810696442 * (r1416 col / rDen col % 65536))) + (1209056191404305642216932 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r935 col / rDen col % 65536) + 1208927724565075467887788 * (r1426 col / rDen col % 65536))) + (1108583583123127606404967 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r945 col / rDen col % 65536) + 1202809891992371392247317 * (r1436 col / rDen col % 65536))) + (1569677211033420974758207 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r955 col / rDen col % 65536) + 1245338555497982742815869 * (r1446 col / rDen col % 65536))) + (1255821715752031928609953 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r965 col / rDen col % 65536) + 1304723710355950517086241 * (r1456 col / rDen col % 65536))) + (1194074754659975832227497 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r975 col / rDen col % 65536) + 1274708060389561607036238 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179381316841245020376969866 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_556 (col : Nat) : specialized556 col = jrNat 556 col := by
  rfl

def alphaSpecial556 (b : Nat) : Nat :=
  sumNat (fun j => (specialized556 (20*b+j) - if 556 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_556 (b : Nat) : alphaPart 556 b = alphaSpecial556 b := by
  unfold alphaPart alphaSpecial556
  simp only [specialized_correct_556]

theorem alpha_part_556_0 : alphaPart 556 0 = 5277772922248363522547054 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_1 : alphaPart 556 1 = 6404322673397910987609753 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_2 : alphaPart 556 2 = 5093486837105319514702567 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_3 : alphaPart 556 3 = 6169517122372018668895776 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_4 : alphaPart 556 4 = 5279973709299995504065474 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_5 : alphaPart 556 5 = 7479997594176399761071477 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_6 : alphaPart 556 6 = 5660268062819417208039295 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_7 : alphaPart 556 7 = 4515771507475275158759908 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_8 : alphaPart 556 8 = 5668235824551726047118645 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_9 : alphaPart 556 9 = 6508928738360037679881127 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_10 : alphaPart 556 10 = 5991031875875066952804903 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_11 : alphaPart 556 11 = 4905866679220746347360825 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_12 : alphaPart 556 12 = 5733392730372362639505170 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_13 : alphaPart 556 13 = 6308897765325920174820625 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_14 : alphaPart 556 14 = 4932901089699968408413102 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_15 : alphaPart 556 15 = 4508274733981263397619653 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_16 : alphaPart 556 16 = 5528833172792337795418452 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_17 : alphaPart 556 17 = 7998875655365683246533264 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_18 : alphaPart 556 18 = 7116374678096950340114220 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_19 : alphaPart 556 19 = 4704766182484351448135102 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_20 : alphaPart 556 20 = 5381190143059920864906292 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_21 : alphaPart 556 21 = 7290463859012656583227087 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_22 : alphaPart 556 22 = 5445446520256535022237855 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_23 : alphaPart 556 23 = 5282611032108062445549587 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_24 : alphaPart 556 24 = 6969388778448388681470279 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_25 : alphaPart 556 25 = 6948196184622182572484894 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_26 : alphaPart 556 26 = 5059388360436383528438148 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_27 : alphaPart 556 27 = 7695038866520047644004140 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_28 : alphaPart 556 28 = 6619418745298410739191229 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_29 : alphaPart 556 29 = 4541746744353354031557041 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_30 : alphaPart 556 30 = 4965955720216432182698295 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_31 : alphaPart 556 31 = 3813260172108566487793828 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_32 : alphaPart 556 32 = 7680009422282674362725624 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_33 : alphaPart 556 33 = 4897002638193142575029138 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_34 : alphaPart 556 34 = 4707157857161559382003701 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_35 : alphaPart 556 35 = 5113001036461487246994401 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_36 : alphaPart 556 36 = 6492808055113713691520212 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_37 : alphaPart 556 37 = 4560930159919117493165899 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_38 : alphaPart 556 38 = 5499788946043591733763392 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_39 : alphaPart 556 39 = 8274980813599493582946273 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_40 : alphaPart 556 40 = 4826935286603744659741377 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_41 : alphaPart 556 41 = 4949155914795902050590606 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_42 : alphaPart 556 42 = 5065789744981030631754067 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_43 : alphaPart 556 43 = 6640043924246058844560192 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_44 : alphaPart 556 44 = 6371531809439571801941498 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_45 : alphaPart 556 45 = 6360155070922893213721977 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_46 : alphaPart 556 46 = 5302077835171784912805583 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_47 : alphaPart 556 47 = 5736534233262781859152900 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_48 : alphaPart 556 48 = 5235464541136317944283114 := by
  rw [alpha_special_eq_556]
  decide +kernel
theorem alpha_part_556_49 : alphaPart 556 49 = 3059642715574043045274501 := by
  rw [alpha_special_eq_556]
  decide +kernel

def alphaValues556 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5277772922248363522547054 else (if b < 2 then 6404322673397910987609753 else 5093486837105319514702567)) else (if b < 4 then 6169517122372018668895776 else (if b < 5 then 5279973709299995504065474 else 7479997594176399761071477))) else (if b < 9 then (if b < 7 then 5660268062819417208039295 else (if b < 8 then 4515771507475275158759908 else 5668235824551726047118645)) else (if b < 10 then 6508928738360037679881127 else (if b < 11 then 5991031875875066952804903 else 4905866679220746347360825)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5733392730372362639505170 else (if b < 14 then 6308897765325920174820625 else 4932901089699968408413102)) else (if b < 16 then 4508274733981263397619653 else (if b < 17 then 5528833172792337795418452 else 7998875655365683246533264))) else (if b < 21 then (if b < 19 then 7116374678096950340114220 else (if b < 20 then 4704766182484351448135102 else 5381190143059920864906292)) else (if b < 23 then (if b < 22 then 7290463859012656583227087 else 5445446520256535022237855) else (if b < 24 then 5282611032108062445549587 else 6969388778448388681470279))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6948196184622182572484894 else (if b < 27 then 5059388360436383528438148 else 7695038866520047644004140)) else (if b < 29 then 6619418745298410739191229 else (if b < 30 then 4541746744353354031557041 else 4965955720216432182698295))) else (if b < 34 then (if b < 32 then 3813260172108566487793828 else (if b < 33 then 7680009422282674362725624 else 4897002638193142575029138)) else (if b < 35 then 4707157857161559382003701 else (if b < 36 then 5113001036461487246994401 else 6492808055113713691520212)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4560930159919117493165899 else (if b < 39 then 5499788946043591733763392 else 8274980813599493582946273)) else (if b < 41 then 4826935286603744659741377 else (if b < 42 then 4949155914795902050590606 else 5065789744981030631754067))) else (if b < 46 then (if b < 44 then 6640043924246058844560192 else (if b < 45 then 6371531809439571801941498 else 6360155070922893213721977)) else (if b < 48 then (if b < 47 then 5302077835171784912805583 else 5736534233262781859152900) else (if b < 49 then 5235464541136317944283114 else 3059642715574043045274501))))))

theorem alpha_row_556 : alphaRow 556 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 556 380000000000000000000000000 alphaValues556
  · intro b
    fin_cases b
    · exact alpha_part_556_0
    · exact alpha_part_556_1
    · exact alpha_part_556_2
    · exact alpha_part_556_3
    · exact alpha_part_556_4
    · exact alpha_part_556_5
    · exact alpha_part_556_6
    · exact alpha_part_556_7
    · exact alpha_part_556_8
    · exact alpha_part_556_9
    · exact alpha_part_556_10
    · exact alpha_part_556_11
    · exact alpha_part_556_12
    · exact alpha_part_556_13
    · exact alpha_part_556_14
    · exact alpha_part_556_15
    · exact alpha_part_556_16
    · exact alpha_part_556_17
    · exact alpha_part_556_18
    · exact alpha_part_556_19
    · exact alpha_part_556_20
    · exact alpha_part_556_21
    · exact alpha_part_556_22
    · exact alpha_part_556_23
    · exact alpha_part_556_24
    · exact alpha_part_556_25
    · exact alpha_part_556_26
    · exact alpha_part_556_27
    · exact alpha_part_556_28
    · exact alpha_part_556_29
    · exact alpha_part_556_30
    · exact alpha_part_556_31
    · exact alpha_part_556_32
    · exact alpha_part_556_33
    · exact alpha_part_556_34
    · exact alpha_part_556_35
    · exact alpha_part_556_36
    · exact alpha_part_556_37
    · exact alpha_part_556_38
    · exact alpha_part_556_39
    · exact alpha_part_556_40
    · exact alpha_part_556_41
    · exact alpha_part_556_42
    · exact alpha_part_556_43
    · exact alpha_part_556_44
    · exact alpha_part_556_45
    · exact alpha_part_556_46
    · exact alpha_part_556_47
    · exact alpha_part_556_48
    · exact alpha_part_556_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
