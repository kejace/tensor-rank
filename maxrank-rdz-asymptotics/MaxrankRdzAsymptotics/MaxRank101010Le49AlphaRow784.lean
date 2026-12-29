module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized784 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r7 col / rDen col % 65536) + 1103999362109200394924692 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r17 col / rDen col % 65536) + 1297665300890805977993192 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r27 col / rDen col % 65536) + 1267143350851101633328684 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r37 col / rDen col % 65536) + 1236142413804689054616112 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r47 col / rDen col % 65536) + 1261132691608393685368035 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r57 col / rDen col % 65536) + 1253020880916130524929941 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r67 col / rDen col % 65536) + 1378763917556320524114079 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r77 col / rDen col % 65536) + 1243034878897470846015344 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r87 col / rDen col % 65536) + 1066655745780474957410544 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r97 col / rDen col % 65536) + 1206879847579999966718584 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r107 col / rDen col % 65536) + 1227345685031121582789796 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r117 col / rDen col % 65536) + 1209673045679477650379372 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r127 col / rDen col % 65536) + 1207507901478829977286072 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r137 col / rDen col % 65536) + 1259787040253886207224082 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r147 col / rDen col % 65536) + 1295378475744406990549801 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r157 col / rDen col % 65536) + 1180969161873328840163628 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r167 col / rDen col % 65536) + 1181546538342968882984056 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r177 col / rDen col % 65536) + 1218548854719948333461624 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r187 col / rDen col % 65536) + 1144292470978609374165121 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r197 col / rDen col % 65536) + 1320437623735350896017540 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r207 col / rDen col % 65536) + 1196836901577056519765863 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r217 col / rDen col % 65536) + 1196221440717656907788356 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r227 col / rDen col % 65536) + 1418005670547905530355936 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r237 col / rDen col % 65536) + 1125450267278354195037927 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r247 col / rDen col % 65536) + 1250603270806370596727574 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r257 col / rDen col % 65536) + 1254363746927328523171336 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r267 col / rDen col % 65536) + 1236264018544677109940737 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r277 col / rDen col % 65536) + 1141542901074192906249766 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r287 col / rDen col % 65536) + 1181049733542881869204027 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r297 col / rDen col % 65536) + 1167292570596914669283328 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r307 col / rDen col % 65536) + 1322172095343701722873776 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r317 col / rDen col % 65536) + 1266713452315107016495573 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r327 col / rDen col % 65536) + 998033670439273309094468 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r337 col / rDen col % 65536) + 1258023937628045726451589 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r347 col / rDen col % 65536) + 1216603009536811940507632 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r357 col / rDen col % 65536) + 1145268746987957810716552 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r367 col / rDen col % 65536) + 1170949117148382808881301 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r377 col / rDen col % 65536) + 1132551215409783727349248 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r387 col / rDen col % 65536) + 1279883085043279368391928 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r397 col / rDen col % 65536) + 1185853863517607211006328 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r407 col / rDen col % 65536) + 990161813046666568705696 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r417 col / rDen col % 65536) + 1212593060618960764709393 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r427 col / rDen col % 65536) + 1218980046800000699270986 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r437 col / rDen col % 65536) + 1096649334100550143447868 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r447 col / rDen col % 65536) + 1286266708371236978812963 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r457 col / rDen col % 65536) + 1205431740242413892238284 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r467 col / rDen col % 65536) + 1201259984768962125662422 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r477 col / rDen col % 65536) + 1275966842023461057064707 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r487 col / rDen col % 65536) + 1282938289041383942667088 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177000596846567504368905480 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_784 (col : Nat) : specialized784 col = jrNat 784 col := by
  rfl

def alphaSpecial784 (b : Nat) : Nat :=
  sumNat (fun j => (specialized784 (20*b+j) - if 784 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_784 (b : Nat) : alphaPart 784 b = alphaSpecial784 b := by
  unfold alphaPart alphaSpecial784
  simp only [specialized_correct_784]

theorem alpha_part_784_0 : alphaPart 784 0 = 4170840357325116738716586 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_1 : alphaPart 784 1 = 4107118239482124951814456 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_2 : alphaPart 784 2 = 4160983210856412294699914 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_3 : alphaPart 784 3 = 5351666083876455278978076 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_4 : alphaPart 784 4 = 4986646260079032952962273 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_5 : alphaPart 784 5 = 5007702900970551238100167 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_6 : alphaPart 784 6 = 5987111611033601761972792 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_7 : alphaPart 784 7 = 5650711022999426366684262 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_8 : alphaPart 784 8 = 4104147352482569016491397 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_9 : alphaPart 784 9 = 4359931460827304340776809 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_10 : alphaPart 784 10 = 3471108122993316727771078 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_11 : alphaPart 784 11 = 4502426054097149819421103 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_12 : alphaPart 784 12 = 4970032380983505690333292 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_13 : alphaPart 784 13 = 5061845842298590746459775 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_14 : alphaPart 784 14 = 6064713612977886309049838 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_15 : alphaPart 784 15 = 4641709894995929796335920 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_16 : alphaPart 784 16 = 4318375116948351367045440 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_17 : alphaPart 784 17 = 4390487884463584356429350 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_18 : alphaPart 784 18 = 5151800943694157515528767 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_19 : alphaPart 784 19 = 4729421887471421591824560 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_20 : alphaPart 784 20 = 5161706943019899860173405 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_21 : alphaPart 784 21 = 4972840300439794572628156 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_22 : alphaPart 784 22 = 5209326688000858347606635 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_23 : alphaPart 784 23 = 4906813547272993713984898 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_24 : alphaPart 784 24 = 6169341127573673089357750 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_25 : alphaPart 784 25 = 6555560990541076773977810 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_26 : alphaPart 784 26 = 5642806026178321375662756 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_27 : alphaPart 784 27 = 4858455052481742237565357 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_28 : alphaPart 784 28 = 3261122735615876387097617 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_29 : alphaPart 784 29 = 4310752669793063593670606 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_30 : alphaPart 784 30 = 4235557641041758861984559 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_31 : alphaPart 784 31 = 3482396553965452823237842 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_32 : alphaPart 784 32 = 5636444548516314920829631 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_33 : alphaPart 784 33 = 3565583624648299205972568 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_34 : alphaPart 784 34 = 5815420095237898736506397 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_35 : alphaPart 784 35 = 4984800439909626048528107 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_36 : alphaPart 784 36 = 3780715621957395911990078 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_37 : alphaPart 784 37 = 5553654014637279900172060 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_38 : alphaPart 784 38 = 5235266018080736433319818 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_39 : alphaPart 784 39 = 5876230876912148062451779 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_40 : alphaPart 784 40 = 4347413385444339955195165 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_41 : alphaPart 784 41 = 5644780725934264495056644 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_42 : alphaPart 784 42 = 5041375760677572638530995 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_43 : alphaPart 784 43 = 5261323538823664658044599 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_44 : alphaPart 784 44 = 4812003174362412762571660 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_45 : alphaPart 784 45 = 3207503060581253940963351 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_46 : alphaPart 784 46 = 4889876125403665113223788 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_47 : alphaPart 784 47 = 4537065256461281557218472 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_48 : alphaPart 784 48 = 5981418806395049095659600 := by
  rw [alpha_special_eq_784]
  decide +kernel
theorem alpha_part_784_49 : alphaPart 784 49 = 5427521518718059886792017 := by
  rw [alpha_special_eq_784]
  decide +kernel

def alphaValues784 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4170840357325116738716586 else (if b < 2 then 4107118239482124951814456 else 4160983210856412294699914)) else (if b < 4 then 5351666083876455278978076 else (if b < 5 then 4986646260079032952962273 else 5007702900970551238100167))) else (if b < 9 then (if b < 7 then 5987111611033601761972792 else (if b < 8 then 5650711022999426366684262 else 4104147352482569016491397)) else (if b < 10 then 4359931460827304340776809 else (if b < 11 then 3471108122993316727771078 else 4502426054097149819421103)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4970032380983505690333292 else (if b < 14 then 5061845842298590746459775 else 6064713612977886309049838)) else (if b < 16 then 4641709894995929796335920 else (if b < 17 then 4318375116948351367045440 else 4390487884463584356429350))) else (if b < 21 then (if b < 19 then 5151800943694157515528767 else (if b < 20 then 4729421887471421591824560 else 5161706943019899860173405)) else (if b < 23 then (if b < 22 then 4972840300439794572628156 else 5209326688000858347606635) else (if b < 24 then 4906813547272993713984898 else 6169341127573673089357750))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6555560990541076773977810 else (if b < 27 then 5642806026178321375662756 else 4858455052481742237565357)) else (if b < 29 then 3261122735615876387097617 else (if b < 30 then 4310752669793063593670606 else 4235557641041758861984559))) else (if b < 34 then (if b < 32 then 3482396553965452823237842 else (if b < 33 then 5636444548516314920829631 else 3565583624648299205972568)) else (if b < 35 then 5815420095237898736506397 else (if b < 36 then 4984800439909626048528107 else 3780715621957395911990078)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5553654014637279900172060 else (if b < 39 then 5235266018080736433319818 else 5876230876912148062451779)) else (if b < 41 then 4347413385444339955195165 else (if b < 42 then 5644780725934264495056644 else 5041375760677572638530995))) else (if b < 46 then (if b < 44 then 5261323538823664658044599 else (if b < 45 then 4812003174362412762571660 else 3207503060581253940963351)) else (if b < 48 then (if b < 47 then 4889876125403665113223788 else 4537065256461281557218472) else (if b < 49 then 5981418806395049095659600 else 5427521518718059886792017))))))

theorem alpha_row_784 : alphaRow 784 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 784 380000000000000000000000000 alphaValues784
  · intro b
    fin_cases b
    · exact alpha_part_784_0
    · exact alpha_part_784_1
    · exact alpha_part_784_2
    · exact alpha_part_784_3
    · exact alpha_part_784_4
    · exact alpha_part_784_5
    · exact alpha_part_784_6
    · exact alpha_part_784_7
    · exact alpha_part_784_8
    · exact alpha_part_784_9
    · exact alpha_part_784_10
    · exact alpha_part_784_11
    · exact alpha_part_784_12
    · exact alpha_part_784_13
    · exact alpha_part_784_14
    · exact alpha_part_784_15
    · exact alpha_part_784_16
    · exact alpha_part_784_17
    · exact alpha_part_784_18
    · exact alpha_part_784_19
    · exact alpha_part_784_20
    · exact alpha_part_784_21
    · exact alpha_part_784_22
    · exact alpha_part_784_23
    · exact alpha_part_784_24
    · exact alpha_part_784_25
    · exact alpha_part_784_26
    · exact alpha_part_784_27
    · exact alpha_part_784_28
    · exact alpha_part_784_29
    · exact alpha_part_784_30
    · exact alpha_part_784_31
    · exact alpha_part_784_32
    · exact alpha_part_784_33
    · exact alpha_part_784_34
    · exact alpha_part_784_35
    · exact alpha_part_784_36
    · exact alpha_part_784_37
    · exact alpha_part_784_38
    · exact alpha_part_784_39
    · exact alpha_part_784_40
    · exact alpha_part_784_41
    · exact alpha_part_784_42
    · exact alpha_part_784_43
    · exact alpha_part_784_44
    · exact alpha_part_784_45
    · exact alpha_part_784_46
    · exact alpha_part_784_47
    · exact alpha_part_784_48
    · exact alpha_part_784_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
