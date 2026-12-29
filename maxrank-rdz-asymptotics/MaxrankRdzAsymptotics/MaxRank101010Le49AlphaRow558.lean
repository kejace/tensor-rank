module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized558 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1232776300626933250972216 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r495 col / rDen col % 65536) + 1233391115637441140849338 * (r988 col / rDen col % 65536))) + (970592630741316040118700 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r505 col / rDen col % 65536) + 1159916811173285676354348 * (r998 col / rDen col % 65536))) + (1099561524204150374444936 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r515 col / rDen col % 65536) + 1308557442588340006655271 * (r1008 col / rDen col % 65536))) + (1195544438118000591544748 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r525 col / rDen col % 65536) + 1198505520820732498373938 * (r1018 col / rDen col % 65536))) + (1224550955520433347236516 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r535 col / rDen col % 65536) + 1217100941186716332792436 * (r1028 col / rDen col % 65536))) + (1099339376467865040716876 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r545 col / rDen col % 65536) + 1088641999290019143906676 * (r1038 col / rDen col % 65536))) + (1189735985083079080792373 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r555 col / rDen col % 65536) + 1275387258968686838319195 * (r1048 col / rDen col % 65536))) + (1132689053512461785427547 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r565 col / rDen col % 65536) + 1033403827291170001443776 * (r1058 col / rDen col % 65536))) + (1155158726994345051929497 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r575 col / rDen col % 65536) + 1161616227398872615471720 * (r1068 col / rDen col % 65536))) + (1202453321773664015168592 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r585 col / rDen col % 65536) + 1208611142535270593382256 * (r1078 col / rDen col % 65536))) + (1401525135073975454589176 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r595 col / rDen col % 65536) + 1074792279065467125642176 * (r1088 col / rDen col % 65536))) + (1161656780903543586644896 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r605 col / rDen col % 65536) + 1321974185563050372350680 * (r1098 col / rDen col % 65536))) + (1202914009493139334344350 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r615 col / rDen col % 65536) + 1206600077554716994440882 * (r1108 col / rDen col % 65536))) + (1232141905129468707817926 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r625 col / rDen col % 65536) + 1183174987052522103875409 * (r1118 col / rDen col % 65536))) + (1204050064390775564865128 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r635 col / rDen col % 65536) + 1188226422327806157857064 * (r1128 col / rDen col % 65536))) + (1168935926982036461214166 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r645 col / rDen col % 65536) + 1257067505863693818815504 * (r1138 col / rDen col % 65536))) + (1192692231352075857495327 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r655 col / rDen col % 65536) + 1229996965091574212500872 * (r1148 col / rDen col % 65536))) + (1205531157755062088592114 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r665 col / rDen col % 65536) + 1213205481333588431232184 * (r1158 col / rDen col % 65536))) + (1201856932464182565036176 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r675 col / rDen col % 65536) + 1175615314365605643996176 * (r1168 col / rDen col % 65536))) + (1212498511314315761448832 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r685 col / rDen col % 65536) + 1210919952113738542555968 * (r1178 col / rDen col % 65536))) + (1513551637186979081996901 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r695 col / rDen col % 65536) + 1214168602224456995855026 * (r1188 col / rDen col % 65536))) + (1209437380152544550447842 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r705 col / rDen col % 65536) + 1185808114208829925710310 * (r1198 col / rDen col % 65536))) + (1318643132761778359683150 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r715 col / rDen col % 65536) + 1280155595849153463564014 * (r1208 col / rDen col % 65536))) + (1206875660550538349465692 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r725 col / rDen col % 65536) + 1178170897638320386700328 * (r1218 col / rDen col % 65536))) + (1225867003006808525710393 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r735 col / rDen col % 65536) + 1222435155311603962064916 * (r1228 col / rDen col % 65536))) + (1261719180302362869394624 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r745 col / rDen col % 65536) + 1311309462303529021259140 * (r1238 col / rDen col % 65536))) + (1320813844139986523835346 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r755 col / rDen col % 65536) + 1208073935410355589172066 * (r1248 col / rDen col % 65536))) + (1095050880816701464496740 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r765 col / rDen col % 65536) + 1299491421280184643628828 * (r1258 col / rDen col % 65536))) + (1364067174705179434950703 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r775 col / rDen col % 65536) + 1054164282247975385139943 * (r1268 col / rDen col % 65536))) + (1115034100278074898418962 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r785 col / rDen col % 65536) + 1238969231632346819163444 * (r1278 col / rDen col % 65536))) + (1206884812580601816831462 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r795 col / rDen col % 65536) + 1209340676898420757080634 * (r1288 col / rDen col % 65536))) + (1132349760478473839457800 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r805 col / rDen col % 65536) + 1123087732143966988047832 * (r1298 col / rDen col % 65536))) + (1212068732554662997119095 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r815 col / rDen col % 65536) + 1308765912238494325394013 * (r1308 col / rDen col % 65536))) + (1187317680919385801794460 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r825 col / rDen col % 65536) + 1201013988590192463299064 * (r1318 col / rDen col % 65536))) + (1196571824075952919002396 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r835 col / rDen col % 65536) + 1309018071360250863106136 * (r1328 col / rDen col % 65536))) + (1520228967094613982704576 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r845 col / rDen col % 65536) + 1012922236948374297984176 * (r1338 col / rDen col % 65536))) + (1031810079598076346047344 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r855 col / rDen col % 65536) + 1185087302330144688041760 * (r1348 col / rDen col % 65536))) + (1208292711599931638571339 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r865 col / rDen col % 65536) + 1269784395909536530736807 * (r1358 col / rDen col % 65536))) + (1263752027558475841236463 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r875 col / rDen col % 65536) + 1271500680774980504419394 * (r1368 col / rDen col % 65536))) + (1176898082928404809158352 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r885 col / rDen col % 65536) + 1253324768323061749077808 * (r1378 col / rDen col % 65536))) + (1166983442400945719688256 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r895 col / rDen col % 65536) + 1108263345024376366488836 * (r1388 col / rDen col % 65536))) + (1238729856918634607408100 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r905 col / rDen col % 65536) + 1119787495421916972658380 * (r1398 col / rDen col % 65536))) + (1206159696750600184606276 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r915 col / rDen col % 65536) + 1192050049460160666711356 * (r1408 col / rDen col % 65536))) + (1307368619166503963649682 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r925 col / rDen col % 65536) + 1299772684015986810696442 * (r1418 col / rDen col % 65536))) + (1208443104103621365763533 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r935 col / rDen col % 65536) + 1208927724565075467887788 * (r1428 col / rDen col % 65536))) + (1068133499626103985814879 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r945 col / rDen col % 65536) + 1202809891992371392247317 * (r1438 col / rDen col % 65536))) + (1422285127333343527846519 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r955 col / rDen col % 65536) + 1245338555497982742815869 * (r1448 col / rDen col % 65536))) + (1117320108814406958195158 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r965 col / rDen col % 65536) + 1304723710355950517086241 * (r1458 col / rDen col % 65536))) + (1253129916838226841272982 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r975 col / rDen col % 65536) + 1274708060389561607036238 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178493770822874466365078106 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_558 (col : Nat) : specialized558 col = jrNat 558 col := by
  rfl

def alphaSpecial558 (b : Nat) : Nat :=
  sumNat (fun j => (specialized558 (20*b+j) - if 558 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_558 (b : Nat) : alphaPart 558 b = alphaSpecial558 b := by
  unfold alphaPart alphaSpecial558
  simp only [specialized_correct_558]

theorem alpha_part_558_0 : alphaPart 558 0 = 4466237850019962003291563 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_1 : alphaPart 558 1 = 5691640392850662033969203 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_2 : alphaPart 558 2 = 4752427179527060098369398 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_3 : alphaPart 558 3 = 5975236063622927614196050 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_4 : alphaPart 558 4 = 4857626459859570450912982 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_5 : alphaPart 558 5 = 6018813233752282005915102 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_6 : alphaPart 558 6 = 5766142928580846023091907 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_7 : alphaPart 558 7 = 7406506115981635601507309 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_8 : alphaPart 558 8 = 5176853216385824687051986 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_9 : alphaPart 558 9 = 6300812340836730894022782 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_10 : alphaPart 558 10 = 6790769790023919955067300 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_11 : alphaPart 558 11 = 7479289181689871900425822 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_12 : alphaPart 558 12 = 5626629519946620870060473 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_13 : alphaPart 558 13 = 3634306115635218857646938 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_14 : alphaPart 558 14 = 6368756648916993400624611 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_15 : alphaPart 558 15 = 5824470801509343693499773 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_16 : alphaPart 558 16 = 6196639046587635867111612 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_17 : alphaPart 558 17 = 6702305742106054335119896 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_18 : alphaPart 558 18 = 5263193575424215658073645 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_19 : alphaPart 558 19 = 6156099959565219153209292 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_20 : alphaPart 558 20 = 5489781253228452433952937 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_21 : alphaPart 558 21 = 3898722378109586781121270 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_22 : alphaPart 558 22 = 7868527214284831065599728 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_23 : alphaPart 558 23 = 4248593949978496404843913 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_24 : alphaPart 558 24 = 6375281989181248787745721 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_25 : alphaPart 558 25 = 6141797472946565086651928 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_26 : alphaPart 558 26 = 5280062809800844529127360 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_27 : alphaPart 558 27 = 5684399739584463565697408 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_28 : alphaPart 558 28 = 5597813167844404194672444 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_29 : alphaPart 558 29 = 6362429644307459537171833 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_30 : alphaPart 558 30 = 6321823344578939109818565 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_31 : alphaPart 558 31 = 7360819858413101305286338 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_32 : alphaPart 558 32 = 5486177474756792794831465 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_33 : alphaPart 558 33 = 4450619365005696578967895 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_34 : alphaPart 558 34 = 6043420677508574794571613 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_35 : alphaPart 558 35 = 6205338389510190619048140 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_36 : alphaPart 558 36 = 5903435645503458547026845 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_37 : alphaPart 558 37 = 6772537565604322128274102 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_38 : alphaPart 558 38 = 5197611835323672155894858 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_39 : alphaPart 558 39 = 5351277526430545114022986 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_40 : alphaPart 558 40 = 5541912801583800986999199 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_41 : alphaPart 558 41 = 4421216384179509138238010 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_42 : alphaPart 558 42 = 4552794494791296549106445 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_43 : alphaPart 558 43 = 4663541266692422383312921 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_44 : alphaPart 558 44 = 4833509683730967776686937 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_45 : alphaPart 558 45 = 5448609675411801555660035 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_46 : alphaPart 558 46 = 6281440525903511627492888 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_47 : alphaPart 558 47 = 6198230816937017994865739 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_48 : alphaPart 558 48 = 5934355615341638173288882 := by
  rw [alpha_special_eq_558]
  decide +kernel
theorem alpha_part_558_49 : alphaPart 558 49 = 6119234519871645811057784 := by
  rw [alpha_special_eq_558]
  decide +kernel

def alphaValues558 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4466237850019962003291563 else (if b < 2 then 5691640392850662033969203 else 4752427179527060098369398)) else (if b < 4 then 5975236063622927614196050 else (if b < 5 then 4857626459859570450912982 else 6018813233752282005915102))) else (if b < 9 then (if b < 7 then 5766142928580846023091907 else (if b < 8 then 7406506115981635601507309 else 5176853216385824687051986)) else (if b < 10 then 6300812340836730894022782 else (if b < 11 then 6790769790023919955067300 else 7479289181689871900425822)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5626629519946620870060473 else (if b < 14 then 3634306115635218857646938 else 6368756648916993400624611)) else (if b < 16 then 5824470801509343693499773 else (if b < 17 then 6196639046587635867111612 else 6702305742106054335119896))) else (if b < 21 then (if b < 19 then 5263193575424215658073645 else (if b < 20 then 6156099959565219153209292 else 5489781253228452433952937)) else (if b < 23 then (if b < 22 then 3898722378109586781121270 else 7868527214284831065599728) else (if b < 24 then 4248593949978496404843913 else 6375281989181248787745721))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6141797472946565086651928 else (if b < 27 then 5280062809800844529127360 else 5684399739584463565697408)) else (if b < 29 then 5597813167844404194672444 else (if b < 30 then 6362429644307459537171833 else 6321823344578939109818565))) else (if b < 34 then (if b < 32 then 7360819858413101305286338 else (if b < 33 then 5486177474756792794831465 else 4450619365005696578967895)) else (if b < 35 then 6043420677508574794571613 else (if b < 36 then 6205338389510190619048140 else 5903435645503458547026845)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6772537565604322128274102 else (if b < 39 then 5197611835323672155894858 else 5351277526430545114022986)) else (if b < 41 then 5541912801583800986999199 else (if b < 42 then 4421216384179509138238010 else 4552794494791296549106445))) else (if b < 46 then (if b < 44 then 4663541266692422383312921 else (if b < 45 then 4833509683730967776686937 else 5448609675411801555660035)) else (if b < 48 then (if b < 47 then 6281440525903511627492888 else 6198230816937017994865739) else (if b < 49 then 5934355615341638173288882 else 6119234519871645811057784))))))

theorem alpha_row_558 : alphaRow 558 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 558 380000000000000000000000000 alphaValues558
  · intro b
    fin_cases b
    · exact alpha_part_558_0
    · exact alpha_part_558_1
    · exact alpha_part_558_2
    · exact alpha_part_558_3
    · exact alpha_part_558_4
    · exact alpha_part_558_5
    · exact alpha_part_558_6
    · exact alpha_part_558_7
    · exact alpha_part_558_8
    · exact alpha_part_558_9
    · exact alpha_part_558_10
    · exact alpha_part_558_11
    · exact alpha_part_558_12
    · exact alpha_part_558_13
    · exact alpha_part_558_14
    · exact alpha_part_558_15
    · exact alpha_part_558_16
    · exact alpha_part_558_17
    · exact alpha_part_558_18
    · exact alpha_part_558_19
    · exact alpha_part_558_20
    · exact alpha_part_558_21
    · exact alpha_part_558_22
    · exact alpha_part_558_23
    · exact alpha_part_558_24
    · exact alpha_part_558_25
    · exact alpha_part_558_26
    · exact alpha_part_558_27
    · exact alpha_part_558_28
    · exact alpha_part_558_29
    · exact alpha_part_558_30
    · exact alpha_part_558_31
    · exact alpha_part_558_32
    · exact alpha_part_558_33
    · exact alpha_part_558_34
    · exact alpha_part_558_35
    · exact alpha_part_558_36
    · exact alpha_part_558_37
    · exact alpha_part_558_38
    · exact alpha_part_558_39
    · exact alpha_part_558_40
    · exact alpha_part_558_41
    · exact alpha_part_558_42
    · exact alpha_part_558_43
    · exact alpha_part_558_44
    · exact alpha_part_558_45
    · exact alpha_part_558_46
    · exact alpha_part_558_47
    · exact alpha_part_558_48
    · exact alpha_part_558_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
