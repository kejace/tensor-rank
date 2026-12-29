module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized781 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r7 col / rDen col % 65536) + 953059736774110392261640 * (r498 col / rDen col % 65536) + 1134589979494379475155722 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r17 col / rDen col % 65536) + 1182875791893788262636856 * (r508 col / rDen col % 65536) + 1229321067597098067560134 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r27 col / rDen col % 65536) + 1349358219236126805268524 * (r518 col / rDen col % 65536) + 1336286642731839362107992 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r37 col / rDen col % 65536) + 1105957643766422638997364 * (r528 col / rDen col % 65536) + 1086999282379290457595256 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r47 col / rDen col % 65536) + 1388316412297080031937095 * (r538 col / rDen col % 65536) + 1226098985231656862467956 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r57 col / rDen col % 65536) + 1187328551139841208893906 * (r548 col / rDen col % 65536) + 1179266280581726882579431 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r67 col / rDen col % 65536) + 947008291089681366292771 * (r558 col / rDen col % 65536) + 1154208593789634759303481 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r77 col / rDen col % 65536) + 1196020531809320943063438 * (r568 col / rDen col % 65536) + 1222078784296109647358304 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r87 col / rDen col % 65536) + 990021162570377603034288 * (r578 col / rDen col % 65536) + 1287255821413418714061408 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r97 col / rDen col % 65536) + 1208502353084797630504378 * (r588 col / rDen col % 65536) + 1210900822610428151169112 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r107 col / rDen col % 65536) + 1216864522891335844381999 * (r598 col / rDen col % 65536) + 1219277250041161671569785 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r117 col / rDen col % 65536) + 1213626400589177705191614 * (r608 col / rDen col % 65536) + 1233089410028754607985620 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r127 col / rDen col % 65536) + 1212382637671837589955246 * (r618 col / rDen col % 65536) + 1209792798185424790645122 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r137 col / rDen col % 65536) + 1181125492719684277326215 * (r628 col / rDen col % 65536) + 1239037815052479641117827 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r147 col / rDen col % 65536) + 1198786962641424862838716 * (r638 col / rDen col % 65536) + 1060509924480245645106086 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r157 col / rDen col % 65536) + 1203247460215747024125498 * (r648 col / rDen col % 65536) + 1218931603583715438153434 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r167 col / rDen col % 65536) + 1267837499738675084413526 * (r658 col / rDen col % 65536) + 1097005925132722442796575 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r177 col / rDen col % 65536) + 1183255721861883810799028 * (r668 col / rDen col % 65536) + 1194495624894641674814492 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r187 col / rDen col % 65536) + 1267807807638466624709788 * (r678 col / rDen col % 65536) + 1384010329289318572446445 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r197 col / rDen col % 65536) + 1063067015173322357325376 * (r688 col / rDen col % 65536) + 1160191510001577848776300 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r207 col / rDen col % 65536) + 1203823801579762196811630 * (r698 col / rDen col % 65536) + 1217617790787648887018097 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r217 col / rDen col % 65536) + 1180294705140178482296960 * (r708 col / rDen col % 65536) + 1237556796870586893847708 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r227 col / rDen col % 65536) + 1393456807403429368012656 * (r718 col / rDen col % 65536) + 1059088680251772936825016 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r237 col / rDen col % 65536) + 1297390289953401985882300 * (r728 col / rDen col % 65536) + 1032884601500662058341281 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r247 col / rDen col % 65536) + 1090661875876729882133041 * (r738 col / rDen col % 65536) + 1348211067693132924440352 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r257 col / rDen col % 65536) + 1175509609169277727910536 * (r748 col / rDen col % 65536) + 1200919914860456936757736 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r267 col / rDen col % 65536) + 1211704087795996512515984 * (r758 col / rDen col % 65536) + 1215756158001865826561958 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r277 col / rDen col % 65536) + 1211425488561399811594115 * (r768 col / rDen col % 65536) + 1197229117345481531544928 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r287 col / rDen col % 65536) + 1209336351869729879115433 * (r778 col / rDen col % 65536) + 1197461626209022444162564 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r297 col / rDen col % 65536) + 1195859047786046124445696 * (r788 col / rDen col % 65536) + 1133395344569520440863744 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r307 col / rDen col % 65536) + 1155769728620799920362736 * (r798 col / rDen col % 65536) + 1116715894815372228411376 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r317 col / rDen col % 65536) + 1228711953474287076240205 * (r808 col / rDen col % 65536) + 1161021106497796056875275 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r327 col / rDen col % 65536) + 1000495356100905056339707 * (r818 col / rDen col % 65536) + 1072278280356359693949209 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r337 col / rDen col % 65536) + 1114112720758353815668747 * (r828 col / rDen col % 65536) + 1062922787020542238948165 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r347 col / rDen col % 65536) + 1145297016580463894164768 * (r838 col / rDen col % 65536) + 1343673226504496439711040 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r357 col / rDen col % 65536) + 1211577758734829244695632 * (r848 col / rDen col % 65536) + 1231959016032948583075424 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r367 col / rDen col % 65536) + 1248263199159625834448366 * (r858 col / rDen col % 65536) + 1192694609231603092613271 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r377 col / rDen col % 65536) + 1238868149737211723889004 * (r868 col / rDen col % 65536) + 1033404315767458183938100 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r387 col / rDen col % 65536) + 1211296149597669026353936 * (r878 col / rDen col % 65536) + 1285065271284275340684232 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r397 col / rDen col % 65536) + 1204908505951760478707752 * (r888 col / rDen col % 65536) + 1235605357135620203408890 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r407 col / rDen col % 65536) + 1498603320608930936824864 * (r898 col / rDen col % 65536) + 1241613006996636566715136 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r417 col / rDen col % 65536) + 1358749803618455368322147 * (r908 col / rDen col % 65536) + 738165671053231875383624 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r427 col / rDen col % 65536) + 1224418530732280372915303 * (r918 col / rDen col % 65536) + 1185102240980455432894999 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r437 col / rDen col % 65536) + 1129809217477948079358342 * (r928 col / rDen col % 65536) + 1293216364879610361658324 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r447 col / rDen col % 65536) + 1394996468744493733427065 * (r938 col / rDen col % 65536) + 1207346908580056352869201 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r457 col / rDen col % 65536) + 1208279942390607137835598 * (r948 col / rDen col % 65536) + 1210390668064993241511142 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r467 col / rDen col % 65536) + 1208639413349744765707250 * (r958 col / rDen col % 65536) + 1228037523083790985575576 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r477 col / rDen col % 65536) + 1227882032101648543051620 * (r968 col / rDen col % 65536) + 1204721930726373018723475 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r487 col / rDen col % 65536) + 1268531133548479351017520 * (r978 col / rDen col % 65536) + 1222480634044216420463908 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176753515448601769207471330 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_781 (col : Nat) : specialized781 col = jrNat 781 col := by
  rfl

def alphaSpecial781 (b : Nat) : Nat :=
  sumNat (fun j => (specialized781 (20*b+j) - if 781 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_781 (b : Nat) : alphaPart 781 b = alphaSpecial781 b := by
  unfold alphaPart alphaSpecial781
  simp only [specialized_correct_781]

theorem alpha_part_781_0 : alphaPart 781 0 = 5285784540007451277052506 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_1 : alphaPart 781 1 = 5652767318507555270410010 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_2 : alphaPart 781 2 = 6340523405425300971753124 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_3 : alphaPart 781 3 = 4071643856782145518820987 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_4 : alphaPart 781 4 = 3720536426077497018597799 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_5 : alphaPart 781 5 = 6428417689382625708570268 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_6 : alphaPart 781 6 = 5083940354867562574270576 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_7 : alphaPart 781 7 = 4677215886216989118345539 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_8 : alphaPart 781 8 = 7386229843457092115573131 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_9 : alphaPart 781 9 = 4649681327834504481978796 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_10 : alphaPart 781 10 = 4959883126346893192900430 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_11 : alphaPart 781 11 = 6642184960828280392318552 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_12 : alphaPart 781 12 = 6456208844022790461714421 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_13 : alphaPart 781 13 = 6109457957766011739218532 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_14 : alphaPart 781 14 = 7402869969952587711484635 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_15 : alphaPart 781 15 = 4078745802923613228073710 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_16 : alphaPart 781 16 = 7317582471613251989624611 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_17 : alphaPart 781 17 = 7386726493553302841283571 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_18 : alphaPart 781 18 = 4581016718994951643609764 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_19 : alphaPart 781 19 = 6444314698514104802472477 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_20 : alphaPart 781 20 = 6055345269066122695183377 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_21 : alphaPart 781 21 = 6053172048339764953358904 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_22 : alphaPart 781 22 = 5843743188263058373655404 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_23 : alphaPart 781 23 = 4600790353215100636104025 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_24 : alphaPart 781 24 = 5330470686517185884356441 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_25 : alphaPart 781 25 = 5723993580852486005291886 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_26 : alphaPart 781 26 = 4846449634205522703377597 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_27 : alphaPart 781 27 = 5132088081089928102032038 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_28 : alphaPart 781 28 = 4242380929645968698182166 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_29 : alphaPart 781 29 = 6188214663514199436051537 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_30 : alphaPart 781 30 = 3896508437328684896749543 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_31 : alphaPart 781 31 = 5114093555338591455047824 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_32 : alphaPart 781 32 = 7174143226364990926471208 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_33 : alphaPart 781 33 = 5084827269147485607013388 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_34 : alphaPart 781 34 = 6535326630885890382151309 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_35 : alphaPart 781 35 = 6445297827145425768296841 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_36 : alphaPart 781 36 = 6924058413398886937759623 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_37 : alphaPart 781 37 = 4749210413748746625516826 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_38 : alphaPart 781 38 = 6804364375678800491561795 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_39 : alphaPart 781 39 = 6360884474179237981532563 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_40 : alphaPart 781 40 = 4997764565157997503231124 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_41 : alphaPart 781 41 = 4628413923043856438377928 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_42 : alphaPart 781 42 = 5471537415625430522433381 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_43 : alphaPart 781 43 = 4772130800129380976728459 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_44 : alphaPart 781 44 = 5840897490066346517877695 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_45 : alphaPart 781 45 = 5638633526949149900395770 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_46 : alphaPart 781 46 = 7024509403714266328153270 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_47 : alphaPart 781 47 = 4651440607697405990072577 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_48 : alphaPart 781 48 = 5932622991763486495267830 := by
  rw [alpha_special_eq_781]
  decide +kernel
theorem alpha_part_781_49 : alphaPart 781 49 = 6729294125301823335404274 := by
  rw [alpha_special_eq_781]
  decide +kernel

def alphaValues781 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5285784540007451277052506 else (if b < 2 then 5652767318507555270410010 else 6340523405425300971753124)) else (if b < 4 then 4071643856782145518820987 else (if b < 5 then 3720536426077497018597799 else 6428417689382625708570268))) else (if b < 9 then (if b < 7 then 5083940354867562574270576 else (if b < 8 then 4677215886216989118345539 else 7386229843457092115573131)) else (if b < 10 then 4649681327834504481978796 else (if b < 11 then 4959883126346893192900430 else 6642184960828280392318552)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6456208844022790461714421 else (if b < 14 then 6109457957766011739218532 else 7402869969952587711484635)) else (if b < 16 then 4078745802923613228073710 else (if b < 17 then 7317582471613251989624611 else 7386726493553302841283571))) else (if b < 21 then (if b < 19 then 4581016718994951643609764 else (if b < 20 then 6444314698514104802472477 else 6055345269066122695183377)) else (if b < 23 then (if b < 22 then 6053172048339764953358904 else 5843743188263058373655404) else (if b < 24 then 4600790353215100636104025 else 5330470686517185884356441))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5723993580852486005291886 else (if b < 27 then 4846449634205522703377597 else 5132088081089928102032038)) else (if b < 29 then 4242380929645968698182166 else (if b < 30 then 6188214663514199436051537 else 3896508437328684896749543))) else (if b < 34 then (if b < 32 then 5114093555338591455047824 else (if b < 33 then 7174143226364990926471208 else 5084827269147485607013388)) else (if b < 35 then 6535326630885890382151309 else (if b < 36 then 6445297827145425768296841 else 6924058413398886937759623)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4749210413748746625516826 else (if b < 39 then 6804364375678800491561795 else 6360884474179237981532563)) else (if b < 41 then 4997764565157997503231124 else (if b < 42 then 4628413923043856438377928 else 5471537415625430522433381))) else (if b < 46 then (if b < 44 then 4772130800129380976728459 else (if b < 45 then 5840897490066346517877695 else 5638633526949149900395770)) else (if b < 48 then (if b < 47 then 7024509403714266328153270 else 4651440607697405990072577) else (if b < 49 then 5932622991763486495267830 else 6729294125301823335404274))))))

theorem alpha_row_781 : alphaRow 781 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 781 380000000000000000000000000 alphaValues781
  · intro b
    fin_cases b
    · exact alpha_part_781_0
    · exact alpha_part_781_1
    · exact alpha_part_781_2
    · exact alpha_part_781_3
    · exact alpha_part_781_4
    · exact alpha_part_781_5
    · exact alpha_part_781_6
    · exact alpha_part_781_7
    · exact alpha_part_781_8
    · exact alpha_part_781_9
    · exact alpha_part_781_10
    · exact alpha_part_781_11
    · exact alpha_part_781_12
    · exact alpha_part_781_13
    · exact alpha_part_781_14
    · exact alpha_part_781_15
    · exact alpha_part_781_16
    · exact alpha_part_781_17
    · exact alpha_part_781_18
    · exact alpha_part_781_19
    · exact alpha_part_781_20
    · exact alpha_part_781_21
    · exact alpha_part_781_22
    · exact alpha_part_781_23
    · exact alpha_part_781_24
    · exact alpha_part_781_25
    · exact alpha_part_781_26
    · exact alpha_part_781_27
    · exact alpha_part_781_28
    · exact alpha_part_781_29
    · exact alpha_part_781_30
    · exact alpha_part_781_31
    · exact alpha_part_781_32
    · exact alpha_part_781_33
    · exact alpha_part_781_34
    · exact alpha_part_781_35
    · exact alpha_part_781_36
    · exact alpha_part_781_37
    · exact alpha_part_781_38
    · exact alpha_part_781_39
    · exact alpha_part_781_40
    · exact alpha_part_781_41
    · exact alpha_part_781_42
    · exact alpha_part_781_43
    · exact alpha_part_781_44
    · exact alpha_part_781_45
    · exact alpha_part_781_46
    · exact alpha_part_781_47
    · exact alpha_part_781_48
    · exact alpha_part_781_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
