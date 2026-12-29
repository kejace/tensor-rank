module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized234 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198161845778221915752690 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r984 col / rDen col % 65536))) + (932642536989099790731372 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r994 col / rDen col % 65536))) + (1265375352954503778751699 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1004 col / rDen col % 65536))) + (1181906860183379065523920 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1014 col / rDen col % 65536))) + (1289420453276864621558140 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1024 col / rDen col % 65536))) + (1210078678255379123612890 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1034 col / rDen col % 65536))) + (1419187312603080109144505 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1044 col / rDen col % 65536))) + (1104365092968658814139624 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1054 col / rDen col % 65536))) + (1240835229763940697315706 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1064 col / rDen col % 65536))) + (1295199305581505290567316 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1074 col / rDen col % 65536))) + (1249075661778358421743336 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1084 col / rDen col % 65536))) + (1205238463741718825013224 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1094 col / rDen col % 65536))) + (1269739450971071261042968 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1104 col / rDen col % 65536))) + (1250277262752803013697408 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1114 col / rDen col % 65536))) + (1239593216023164760481326 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1124 col / rDen col % 65536))) + (1258231080764936533743772 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1134 col / rDen col % 65536))) + (1248753218497382685843256 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1144 col / rDen col % 65536))) + (1234940906243925299712922 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1154 col / rDen col % 65536))) + (1260400545237015966515611 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1164 col / rDen col % 65536))) + (1127676350981709308718709 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1174 col / rDen col % 65536))) + (1216721530263300701068579 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1184 col / rDen col % 65536))) + (1214486897733574187452696 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1194 col / rDen col % 65536))) + (1000506824719766110663844 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1204 col / rDen col % 65536))) + (1258510437957815929480617 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1214 col / rDen col % 65536))) + (1254367685790242360042864 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1224 col / rDen col % 65536))) + (1311173505568319096796046 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1234 col / rDen col % 65536))) + (1090085028097545971075182 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1244 col / rDen col % 65536))) + (1581304495626106716163336 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1254 col / rDen col % 65536))) + (1253474583569636074863352 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1264 col / rDen col % 65536))) + (1196537139555917252796322 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1274 col / rDen col % 65536))) + (1105501970527931372289286 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1284 col / rDen col % 65536))) + (1208542654527821311168753 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1294 col / rDen col % 65536))) + (1342267582043491920243160 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1304 col / rDen col % 65536))) + (1206986341030086785761759 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1314 col / rDen col % 65536))) + (1206713876972608877185357 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1324 col / rDen col % 65536))) + (1034103321569334976793593 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1334 col / rDen col % 65536))) + (1035631630059001297348126 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1344 col / rDen col % 65536))) + (1113752719171576257542656 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1354 col / rDen col % 65536))) + (1166148705289209336007549 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1364 col / rDen col % 65536))) + (1229385290649072214716028 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1374 col / rDen col % 65536))) + (1471691800465596994972686 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1384 col / rDen col % 65536))) + (1208303991741048090845391 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1394 col / rDen col % 65536))) + (1227199278124090084985426 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1404 col / rDen col % 65536))) + (1107835690725591307610984 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1414 col / rDen col % 65536))) + (1315216478282265943623157 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1424 col / rDen col % 65536))) + (1339783613025099728033230 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1434 col / rDen col % 65536))) + (1240713944914672077450790 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1444 col / rDen col % 65536))) + (1135714341832382902144625 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1454 col / rDen col % 65536))) + (1148460151519403829662084 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178458354251658153386966907 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_234 (col : Nat) : specialized234 col = jrNat 234 col := by
  rfl

def alphaSpecial234 (b : Nat) : Nat :=
  sumNat (fun j => (specialized234 (20*b+j) - if 234 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_234 (b : Nat) : alphaPart 234 b = alphaSpecial234 b := by
  unfold alphaPart alphaSpecial234
  simp only [specialized_correct_234]

theorem alpha_part_234_0 : alphaPart 234 0 = 5214984743263243330145894 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_1 : alphaPart 234 1 = 4540865080255441685093218 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_2 : alphaPart 234 2 = 5019974536470550488073341 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_3 : alphaPart 234 3 = 6173338323566389219808613 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_4 : alphaPart 234 4 = 4411023790986054149191097 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_5 : alphaPart 234 5 = 4939904762240952454617633 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_6 : alphaPart 234 6 = 5400771065157520636349833 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_7 : alphaPart 234 7 = 5593137745729511631704503 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_8 : alphaPart 234 8 = 4458753599847478376864492 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_9 : alphaPart 234 9 = 5088189189335879084921956 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_10 : alphaPart 234 10 = 5570253500020561816706391 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_11 : alphaPart 234 11 = 5541723090010461382738414 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_12 : alphaPart 234 12 = 8103031012049510954306447 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_13 : alphaPart 234 13 = 4153872780179166848141797 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_14 : alphaPart 234 14 = 4827436280285663722010424 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_15 : alphaPart 234 15 = 4149303463131558281375912 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_16 : alphaPart 234 16 = 5141606760529761470710842 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_17 : alphaPart 234 17 = 5385047330896788606005973 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_18 : alphaPart 234 18 = 4631592690104173989985652 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_19 : alphaPart 234 19 = 4922466550107082599331276 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_20 : alphaPart 234 20 = 5840020585775084430794337 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_21 : alphaPart 234 21 = 4429843833309888772934851 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_22 : alphaPart 234 22 = 5161692370247773631457491 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_23 : alphaPart 234 23 = 5297588558904056516150405 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_24 : alphaPart 234 24 = 6175134066209902954470881 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_25 : alphaPart 234 25 = 5499887721875137737925370 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_26 : alphaPart 234 26 = 6056563265933390782499072 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_27 : alphaPart 234 27 = 6312830081997219929460750 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_28 : alphaPart 234 28 = 3904591428461273591790852 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_29 : alphaPart 234 29 = 5726831348416659196892467 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_30 : alphaPart 234 30 = 4632424116687783105163423 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_31 : alphaPart 234 31 = 4558175310934937138237988 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_32 : alphaPart 234 32 = 6495158488843899702737526 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_33 : alphaPart 234 33 = 5223476201828705791070508 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_34 : alphaPart 234 34 = 3326801629847872592073614 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_35 : alphaPart 234 35 = 4779080939140713700985692 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_36 : alphaPart 234 36 = 5782039072780333676250746 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_37 : alphaPart 234 37 = 3648157751206444821444150 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_38 : alphaPart 234 38 = 5361815387963919693249975 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_39 : alphaPart 234 39 = 7014286739106020671226414 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_40 : alphaPart 234 40 = 4760173581525720830861403 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_41 : alphaPart 234 41 = 5601107415577303272960606 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_42 : alphaPart 234 42 = 5170804368312578912045285 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_43 : alphaPart 234 43 = 7394167850383797605415874 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_44 : alphaPart 234 44 = 5887481179849248553291644 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_45 : alphaPart 234 45 = 4340830021911881631836521 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_46 : alphaPart 234 46 = 4169103340457133289282879 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_47 : alphaPart 234 47 = 5270826726306073774660335 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_48 : alphaPart 234 48 = 5383011982164908803206468 := by
  rw [alpha_special_eq_234]
  decide +kernel
theorem alpha_part_234_49 : alphaPart 234 49 = 5420692319191858453925978 := by
  rw [alpha_special_eq_234]
  decide +kernel

def alphaValues234 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5214984743263243330145894 else (if b < 2 then 4540865080255441685093218 else 5019974536470550488073341)) else (if b < 4 then 6173338323566389219808613 else (if b < 5 then 4411023790986054149191097 else 4939904762240952454617633))) else (if b < 9 then (if b < 7 then 5400771065157520636349833 else (if b < 8 then 5593137745729511631704503 else 4458753599847478376864492)) else (if b < 10 then 5088189189335879084921956 else (if b < 11 then 5570253500020561816706391 else 5541723090010461382738414)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8103031012049510954306447 else (if b < 14 then 4153872780179166848141797 else 4827436280285663722010424)) else (if b < 16 then 4149303463131558281375912 else (if b < 17 then 5141606760529761470710842 else 5385047330896788606005973))) else (if b < 21 then (if b < 19 then 4631592690104173989985652 else (if b < 20 then 4922466550107082599331276 else 5840020585775084430794337)) else (if b < 23 then (if b < 22 then 4429843833309888772934851 else 5161692370247773631457491) else (if b < 24 then 5297588558904056516150405 else 6175134066209902954470881))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5499887721875137737925370 else (if b < 27 then 6056563265933390782499072 else 6312830081997219929460750)) else (if b < 29 then 3904591428461273591790852 else (if b < 30 then 5726831348416659196892467 else 4632424116687783105163423))) else (if b < 34 then (if b < 32 then 4558175310934937138237988 else (if b < 33 then 6495158488843899702737526 else 5223476201828705791070508)) else (if b < 35 then 3326801629847872592073614 else (if b < 36 then 4779080939140713700985692 else 5782039072780333676250746)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3648157751206444821444150 else (if b < 39 then 5361815387963919693249975 else 7014286739106020671226414)) else (if b < 41 then 4760173581525720830861403 else (if b < 42 then 5601107415577303272960606 else 5170804368312578912045285))) else (if b < 46 then (if b < 44 then 7394167850383797605415874 else (if b < 45 then 5887481179849248553291644 else 4340830021911881631836521)) else (if b < 48 then (if b < 47 then 4169103340457133289282879 else 5270826726306073774660335) else (if b < 49 then 5383011982164908803206468 else 5420692319191858453925978))))))

theorem alpha_row_234 : alphaRow 234 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 234 380000000000000000000000000 alphaValues234
  · intro b
    fin_cases b
    · exact alpha_part_234_0
    · exact alpha_part_234_1
    · exact alpha_part_234_2
    · exact alpha_part_234_3
    · exact alpha_part_234_4
    · exact alpha_part_234_5
    · exact alpha_part_234_6
    · exact alpha_part_234_7
    · exact alpha_part_234_8
    · exact alpha_part_234_9
    · exact alpha_part_234_10
    · exact alpha_part_234_11
    · exact alpha_part_234_12
    · exact alpha_part_234_13
    · exact alpha_part_234_14
    · exact alpha_part_234_15
    · exact alpha_part_234_16
    · exact alpha_part_234_17
    · exact alpha_part_234_18
    · exact alpha_part_234_19
    · exact alpha_part_234_20
    · exact alpha_part_234_21
    · exact alpha_part_234_22
    · exact alpha_part_234_23
    · exact alpha_part_234_24
    · exact alpha_part_234_25
    · exact alpha_part_234_26
    · exact alpha_part_234_27
    · exact alpha_part_234_28
    · exact alpha_part_234_29
    · exact alpha_part_234_30
    · exact alpha_part_234_31
    · exact alpha_part_234_32
    · exact alpha_part_234_33
    · exact alpha_part_234_34
    · exact alpha_part_234_35
    · exact alpha_part_234_36
    · exact alpha_part_234_37
    · exact alpha_part_234_38
    · exact alpha_part_234_39
    · exact alpha_part_234_40
    · exact alpha_part_234_41
    · exact alpha_part_234_42
    · exact alpha_part_234_43
    · exact alpha_part_234_44
    · exact alpha_part_234_45
    · exact alpha_part_234_46
    · exact alpha_part_234_47
    · exact alpha_part_234_48
    · exact alpha_part_234_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
