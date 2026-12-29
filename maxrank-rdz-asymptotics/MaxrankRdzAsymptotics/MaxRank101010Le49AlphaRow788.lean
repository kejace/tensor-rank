module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized788 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1266340717295218290184456 * (r7 col / rDen col % 65536) + 1113441038593346002054096 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r988 col / rDen col % 65536))) + (1278331236386133036162430 * (r17 col / rDen col % 65536) + 1279525803649766941974164 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r998 col / rDen col % 65536))) + (1077172597022768205732048 * (r27 col / rDen col % 65536) + 1051382803087971910462688 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1008 col / rDen col % 65536))) + (1297852619159269952011836 * (r37 col / rDen col % 65536) + 1181373246916899836189384 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1018 col / rDen col % 65536))) + (1191430689623046064450436 * (r47 col / rDen col % 65536) + 1122112713175801380648693 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1028 col / rDen col % 65536))) + (1259002921529186330456212 * (r57 col / rDen col % 65536) + 1071092929403127654037356 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1038 col / rDen col % 65536))) + (1220178432845514544539161 * (r67 col / rDen col % 65536) + 1172036374752090484254193 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1048 col / rDen col % 65536))) + (1249571843551437615759664 * (r77 col / rDen col % 65536) + 1231985427600038835449410 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1058 col / rDen col % 65536))) + (1146007649875841037548194 * (r87 col / rDen col % 65536) + 1105237348671612499272112 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1068 col / rDen col % 65536))) + (1127782069829879578879908 * (r97 col / rDen col % 65536) + 1203405074960464544704774 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1078 col / rDen col % 65536))) + (1109094219491285282495706 * (r107 col / rDen col % 65536) + 1199278039929879891002746 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1088 col / rDen col % 65536))) + (1300945598429239414376296 * (r117 col / rDen col % 65536) + 1217506995390711217104456 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1098 col / rDen col % 65536))) + (1238691498868374362205065 * (r127 col / rDen col % 65536) + 1210131823246960880558370 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1108 col / rDen col % 65536))) + (1234636209020282562050926 * (r137 col / rDen col % 65536) + 1297362512766931123686426 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1118 col / rDen col % 65536))) + (1202501123651361654913074 * (r147 col / rDen col % 65536) + 1241042346353398855992771 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1128 col / rDen col % 65536))) + (1291095063084001550732911 * (r157 col / rDen col % 65536) + 1251456732005195182397446 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1138 col / rDen col % 65536))) + (986778732174547575574763 * (r167 col / rDen col % 65536) + 1269871967338966707618389 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1148 col / rDen col % 65536))) + (1229100663110579015393817 * (r177 col / rDen col % 65536) + 1206139878733064375303100 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1158 col / rDen col % 65536))) + (1176247937464435205280829 * (r187 col / rDen col % 65536) + 1188045266877688023882409 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1168 col / rDen col % 65536))) + (1217155632197733793157764 * (r197 col / rDen col % 65536) + 1181942141900850250483504 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1178 col / rDen col % 65536))) + (1324880086139197252368023 * (r207 col / rDen col % 65536) + 1227643972649337135886359 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1188 col / rDen col % 65536))) + (1210220755170146649677047 * (r217 col / rDen col % 65536) + 1210062136418825106661828 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1198 col / rDen col % 65536))) + (1146528567074731908561874 * (r227 col / rDen col % 65536) + 1295393615110182492186096 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1208 col / rDen col % 65536))) + (1206052333013918191735321 * (r237 col / rDen col % 65536) + 1219294844509606336569745 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1218 col / rDen col % 65536))) + (1013546688519759064965088 * (r247 col / rDen col % 65536) + 1040470945632021191185279 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1228 col / rDen col % 65536))) + (1190317936566803131763216 * (r257 col / rDen col % 65536) + 1252132433970387856405120 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1238 col / rDen col % 65536))) + (1232773263749542179664522 * (r267 col / rDen col % 65536) + 1227641562541326267460663 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1248 col / rDen col % 65536))) + (1250017608844622030903872 * (r277 col / rDen col % 65536) + 1169473578520348138596038 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1258 col / rDen col % 65536))) + (1134775759853592890555908 * (r287 col / rDen col % 65536) + 1221071933281508650018777 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1268 col / rDen col % 65536))) + (969592328104039376949789 * (r297 col / rDen col % 65536) + 1290025277391618059607040 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1278 col / rDen col % 65536))) + (1229999786474438335527706 * (r307 col / rDen col % 65536) + 1181191795106178384395736 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1288 col / rDen col % 65536))) + (1275960182915465909574899 * (r317 col / rDen col % 65536) + 1037495215930064943855409 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1298 col / rDen col % 65536))) + (1207492127009807059717517 * (r327 col / rDen col % 65536) + 1211060709405526561143629 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1308 col / rDen col % 65536))) + (1358992887786370310668750 * (r337 col / rDen col % 65536) + 1142489309345682711794230 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1318 col / rDen col % 65536))) + (1178306461688147742612532 * (r347 col / rDen col % 65536) + 1200523949643325030436880 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1328 col / rDen col % 65536))) + (1122464777173620694387824 * (r357 col / rDen col % 65536) + 1128372126799840188992160 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1338 col / rDen col % 65536))) + (1251649450813588605102427 * (r367 col / rDen col % 65536) + 1171816070594864844401821 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1348 col / rDen col % 65536))) + (1207559240957331618766023 * (r377 col / rDen col % 65536) + 1209700306650646713001324 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1358 col / rDen col % 65536))) + (1253465710821473723332735 * (r387 col / rDen col % 65536) + 1237672540494708293134072 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1368 col / rDen col % 65536))) + (1176017017451906873514775 * (r397 col / rDen col % 65536) + 1197535823361313590117142 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1378 col / rDen col % 65536))) + (1216829012844794217621376 * (r407 col / rDen col % 65536) + 1274097723029244188432896 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1388 col / rDen col % 65536))) + (1260424675064060251235880 * (r417 col / rDen col % 65536) + 1158704468774517525045453 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1398 col / rDen col % 65536))) + (1196739079387625464405726 * (r427 col / rDen col % 65536) + 1213515648446085239307826 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1408 col / rDen col % 65536))) + (1363504861348056796695820 * (r437 col / rDen col % 65536) + 1386822620792784099481463 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1418 col / rDen col % 65536))) + (1210396187837701618362401 * (r447 col / rDen col % 65536) + 1047479759066542022340337 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1428 col / rDen col % 65536))) + (1169790892644902443817989 * (r457 col / rDen col % 65536) + 1205884311647065111676494 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1438 col / rDen col % 65536))) + (1128605979244252461783276 * (r467 col / rDen col % 65536) + 1171675824379068187430162 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1448 col / rDen col % 65536))) + (1201407009030344739802558 * (r477 col / rDen col % 65536) + 1265240309686979631304794 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1458 col / rDen col % 65536))) + (1186741114694078615522094 * (r487 col / rDen col % 65536) + 1075751120720137736520760 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 175629463998050569976512717 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_788 (col : Nat) : specialized788 col = jrNat 788 col := by
  rfl

def alphaSpecial788 (b : Nat) : Nat :=
  sumNat (fun j => (specialized788 (20*b+j) - if 788 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_788 (b : Nat) : alphaPart 788 b = alphaSpecial788 b := by
  unfold alphaPart alphaSpecial788
  simp only [specialized_correct_788]

theorem alpha_part_788_0 : alphaPart 788 0 = 4755667678125312078503291 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_1 : alphaPart 788 1 = 3620937722522041450496756 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_2 : alphaPart 788 2 = 4925854135616629337786364 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_3 : alphaPart 788 3 = 5372192292823753719530019 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_4 : alphaPart 788 4 = 4070707398138778440663266 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_5 : alphaPart 788 5 = 4475093985729933506234542 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_6 : alphaPart 788 6 = 5963849749027925451962014 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_7 : alphaPart 788 7 = 4635593258092247026023358 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_8 : alphaPart 788 8 = 4152359032376075003248032 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_9 : alphaPart 788 9 = 5080725068481420250697573 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_10 : alphaPart 788 10 = 5270718229011010977247634 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_11 : alphaPart 788 11 = 5005017539065028320064165 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_12 : alphaPart 788 12 = 4610386635188189095197901 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_13 : alphaPart 788 13 = 3951938850597313720136881 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_14 : alphaPart 788 14 = 4481829829899007326637745 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_15 : alphaPart 788 15 = 5568159983077089836030867 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_16 : alphaPart 788 16 = 4760591481594960455889386 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_17 : alphaPart 788 17 = 4136574287151302488386337 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_18 : alphaPart 788 18 = 3966173503618334788660309 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_19 : alphaPart 788 19 = 4999561087340540816515049 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_20 : alphaPart 788 20 = 4796359886902103200980764 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_21 : alphaPart 788 21 = 5046272634378020151638343 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_22 : alphaPart 788 22 = 5592761384855890591215505 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_23 : alphaPart 788 23 = 5504625918205008231010230 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_24 : alphaPart 788 24 = 6063145530555880312814851 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_25 : alphaPart 788 25 = 4473634832460177256396196 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_26 : alphaPart 788 26 = 4430840435770455445819037 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_27 : alphaPart 788 27 = 5752105033193231647616483 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_28 : alphaPart 788 28 = 5137498300942264564043397 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_29 : alphaPart 788 29 = 5116267227579184402908141 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_30 : alphaPart 788 30 = 5618266266420285848551738 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_31 : alphaPart 788 31 = 5683115063221696444451421 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_32 : alphaPart 788 32 = 5970837241596812404507791 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_33 : alphaPart 788 33 = 4506247386516920761719986 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_34 : alphaPart 788 34 = 5543424903978529537589174 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_35 : alphaPart 788 35 = 5085004611470367751943248 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_36 : alphaPart 788 36 = 4614900602342392278389284 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_37 : alphaPart 788 37 = 4592818726138925823960749 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_38 : alphaPart 788 38 = 5681446515233109710818455 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_39 : alphaPart 788 39 = 4083481957856120941292945 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_40 : alphaPart 788 40 = 5182763487060504156378185 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_41 : alphaPart 788 41 = 5839833468109194779511766 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_42 : alphaPart 788 42 = 5978048462032638064783878 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_43 : alphaPart 788 43 = 4283422350373107937744311 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_44 : alphaPart 788 44 = 6427606405869817322734704 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_45 : alphaPart 788 45 = 5934984855315767792258280 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_46 : alphaPart 788 46 = 4935739303384431290553790 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_47 : alphaPart 788 47 = 3804794029783903588410799 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_48 : alphaPart 788 48 = 4838677773389569859642514 := by
  rw [alpha_special_eq_788]
  decide +kernel
theorem alpha_part_788_49 : alphaPart 788 49 = 4165977960334653806414303 := by
  rw [alpha_special_eq_788]
  decide +kernel

def alphaValues788 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4755667678125312078503291 else (if b < 2 then 3620937722522041450496756 else 4925854135616629337786364)) else (if b < 4 then 5372192292823753719530019 else (if b < 5 then 4070707398138778440663266 else 4475093985729933506234542))) else (if b < 9 then (if b < 7 then 5963849749027925451962014 else (if b < 8 then 4635593258092247026023358 else 4152359032376075003248032)) else (if b < 10 then 5080725068481420250697573 else (if b < 11 then 5270718229011010977247634 else 5005017539065028320064165)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4610386635188189095197901 else (if b < 14 then 3951938850597313720136881 else 4481829829899007326637745)) else (if b < 16 then 5568159983077089836030867 else (if b < 17 then 4760591481594960455889386 else 4136574287151302488386337))) else (if b < 21 then (if b < 19 then 3966173503618334788660309 else (if b < 20 then 4999561087340540816515049 else 4796359886902103200980764)) else (if b < 23 then (if b < 22 then 5046272634378020151638343 else 5592761384855890591215505) else (if b < 24 then 5504625918205008231010230 else 6063145530555880312814851))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4473634832460177256396196 else (if b < 27 then 4430840435770455445819037 else 5752105033193231647616483)) else (if b < 29 then 5137498300942264564043397 else (if b < 30 then 5116267227579184402908141 else 5618266266420285848551738))) else (if b < 34 then (if b < 32 then 5683115063221696444451421 else (if b < 33 then 5970837241596812404507791 else 4506247386516920761719986)) else (if b < 35 then 5543424903978529537589174 else (if b < 36 then 5085004611470367751943248 else 4614900602342392278389284)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4592818726138925823960749 else (if b < 39 then 5681446515233109710818455 else 4083481957856120941292945)) else (if b < 41 then 5182763487060504156378185 else (if b < 42 then 5839833468109194779511766 else 5978048462032638064783878))) else (if b < 46 then (if b < 44 then 4283422350373107937744311 else (if b < 45 then 6427606405869817322734704 else 5934984855315767792258280)) else (if b < 48 then (if b < 47 then 4935739303384431290553790 else 3804794029783903588410799) else (if b < 49 then 4838677773389569859642514 else 4165977960334653806414303))))))

theorem alpha_row_788 : alphaRow 788 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 788 380000000000000000000000000 alphaValues788
  · intro b
    fin_cases b
    · exact alpha_part_788_0
    · exact alpha_part_788_1
    · exact alpha_part_788_2
    · exact alpha_part_788_3
    · exact alpha_part_788_4
    · exact alpha_part_788_5
    · exact alpha_part_788_6
    · exact alpha_part_788_7
    · exact alpha_part_788_8
    · exact alpha_part_788_9
    · exact alpha_part_788_10
    · exact alpha_part_788_11
    · exact alpha_part_788_12
    · exact alpha_part_788_13
    · exact alpha_part_788_14
    · exact alpha_part_788_15
    · exact alpha_part_788_16
    · exact alpha_part_788_17
    · exact alpha_part_788_18
    · exact alpha_part_788_19
    · exact alpha_part_788_20
    · exact alpha_part_788_21
    · exact alpha_part_788_22
    · exact alpha_part_788_23
    · exact alpha_part_788_24
    · exact alpha_part_788_25
    · exact alpha_part_788_26
    · exact alpha_part_788_27
    · exact alpha_part_788_28
    · exact alpha_part_788_29
    · exact alpha_part_788_30
    · exact alpha_part_788_31
    · exact alpha_part_788_32
    · exact alpha_part_788_33
    · exact alpha_part_788_34
    · exact alpha_part_788_35
    · exact alpha_part_788_36
    · exact alpha_part_788_37
    · exact alpha_part_788_38
    · exact alpha_part_788_39
    · exact alpha_part_788_40
    · exact alpha_part_788_41
    · exact alpha_part_788_42
    · exact alpha_part_788_43
    · exact alpha_part_788_44
    · exact alpha_part_788_45
    · exact alpha_part_788_46
    · exact alpha_part_788_47
    · exact alpha_part_788_48
    · exact alpha_part_788_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
