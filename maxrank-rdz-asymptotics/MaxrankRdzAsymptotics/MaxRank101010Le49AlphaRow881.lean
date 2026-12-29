module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized881 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r8 col / rDen col % 65536) + 1262458703070042925236904 * (r498 col / rDen col % 65536) + 1224478533055737985211218 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r18 col / rDen col % 65536) + 1131266170981460518203676 * (r508 col / rDen col % 65536) + 1269727589542793658514051 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r28 col / rDen col % 65536) + 953532796642479441087624 * (r518 col / rDen col % 65536) + 977305013363403786450192 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r38 col / rDen col % 65536) + 1086186292284136872715542 * (r528 col / rDen col % 65536) + 1063587656380869191635236 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r48 col / rDen col % 65536) + 1371018600261264351693127 * (r538 col / rDen col % 65536) + 1224443055639913350183796 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r58 col / rDen col % 65536) + 1182058866607768738872988 * (r548 col / rDen col % 65536) + 1172029420316154833793298 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r68 col / rDen col % 65536) + 1497451454954125082618301 * (r558 col / rDen col % 65536) + 1269201748583878876936551 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r78 col / rDen col % 65536) + 1172274913364156161214854 * (r568 col / rDen col % 65536) + 1246280126060893637917408 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r88 col / rDen col % 65536) + 1286185773368327127346061 * (r578 col / rDen col % 65536) + 1181280120348952101371786 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r98 col / rDen col % 65536) + 1201544880429094235503077 * (r588 col / rDen col % 65536) + 1243349737389288888268044 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r108 col / rDen col % 65536) + 1216368550993113066162764 * (r598 col / rDen col % 65536) + 1218630542585419835789780 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r118 col / rDen col % 65536) + 1217085897240107594857638 * (r608 col / rDen col % 65536) + 1250873139436827901268932 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r128 col / rDen col % 65536) + 1371742629768373660558226 * (r618 col / rDen col % 65536) + 1249760680759328383855166 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r138 col / rDen col % 65536) + 1230962412637702687028944 * (r628 col / rDen col % 65536) + 1185056827315217859996688 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r148 col / rDen col % 65536) + 1207359203536031635311772 * (r638 col / rDen col % 65536) + 1185993182508546374234710 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r158 col / rDen col % 65536) + 1181172621613491882734966 * (r648 col / rDen col % 65536) + 1257829470148852732950486 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r168 col / rDen col % 65536) + 1127281131159350641559726 * (r658 col / rDen col % 65536) + 1364033684433327707277083 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r178 col / rDen col % 65536) + 1062279164804862706454017 * (r668 col / rDen col % 65536) + 1126489834979027044259779 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r188 col / rDen col % 65536) + 1169020174030873163747224 * (r678 col / rDen col % 65536) + 1090267115573329913295202 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r198 col / rDen col % 65536) + 1169194156259611256832576 * (r688 col / rDen col % 65536) + 1195650685550547848170284 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r208 col / rDen col % 65536) + 1196140890060389287938962 * (r698 col / rDen col % 65536) + 1230706659740067537536015 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r218 col / rDen col % 65536) + 1220561608627501906406496 * (r708 col / rDen col % 65536) + 1197290086367850854946661 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r228 col / rDen col % 65536) + 1265154266264747617802668 * (r718 col / rDen col % 65536) + 1163268937278349433648662 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r238 col / rDen col % 65536) + 1230264697724712162739480 * (r728 col / rDen col % 65536) + 1166462194598857802540506 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r248 col / rDen col % 65536) + 1273972442512461760757506 * (r738 col / rDen col % 65536) + 1132317220910423418376768 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r258 col / rDen col % 65536) + 1174977922455204277000901 * (r748 col / rDen col % 65536) + 1200792532576972335370401 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r268 col / rDen col % 65536) + 1207930743562697113134816 * (r758 col / rDen col % 65536) + 1206479437295847255957236 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r278 col / rDen col % 65536) + 1228080458817349494838548 * (r768 col / rDen col % 65536) + 1119295505921845176364672 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r288 col / rDen col % 65536) + 1206339669268061319817185 * (r778 col / rDen col % 65536) + 1281144573149008625346532 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r298 col / rDen col % 65536) + 1216055184693470178648056 * (r788 col / rDen col % 65536) + 1250136023499643588145618 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r308 col / rDen col % 65536) + 1215287374781018933075694 * (r798 col / rDen col % 65536) + 1219961215794668462257486 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r318 col / rDen col % 65536) + 1225410418650264201619237 * (r808 col / rDen col % 65536) + 1169014536629820063178867 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r328 col / rDen col % 65536) + 1119646121288681559503536 * (r818 col / rDen col % 65536) + 1150393823493255665664656 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r338 col / rDen col % 65536) + 1141273284614900962725883 * (r828 col / rDen col % 65536) + 1104747437178137715323989 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r348 col / rDen col % 65536) + 1112674128305981733605974 * (r838 col / rDen col % 65536) + 1412759071131873607733692 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r358 col / rDen col % 65536) + 1223576466946064419397380 * (r848 col / rDen col % 65536) + 1336172797145175492353208 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r368 col / rDen col % 65536) + 1245368678334154278407382 * (r858 col / rDen col % 65536) + 1193888933231312797623179 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r378 col / rDen col % 65536) + 1188210437419643091558787 * (r868 col / rDen col % 65536) + 1330359088860785620666789 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r388 col / rDen col % 65536) + 1205679656170440811327396 * (r878 col / rDen col % 65536) + 1104652951938383530559458 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r398 col / rDen col % 65536) + 1219637060993480573403532 * (r888 col / rDen col % 65536) + 1137790979210010795547435 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r408 col / rDen col % 65536) + 884777041878379558712356 * (r898 col / rDen col % 65536) + 1172348895962826886151776 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r418 col / rDen col % 65536) + 1259440754109381676839815 * (r908 col / rDen col % 65536) + 1050203447990125861514408 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r428 col / rDen col % 65536) + 1231358078141536188972781 * (r918 col / rDen col % 65536) + 1174431103299354270653821 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r438 col / rDen col % 65536) + 1367360696470615703389776 * (r928 col / rDen col % 65536) + 1040129867835632938746976 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r448 col / rDen col % 65536) + 1354482740663370114152809 * (r938 col / rDen col % 65536) + 1207690689679429655409601 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r458 col / rDen col % 65536) + 1201507533170997356564503 * (r948 col / rDen col % 65536) + 1225750480706781373187107 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r468 col / rDen col % 65536) + 1209338982160211384721128 * (r958 col / rDen col % 65536) + 1181355752113074696977376 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r478 col / rDen col % 65536) + 1161834272604509885368692 * (r968 col / rDen col % 65536) + 1219369236586357838036287 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r488 col / rDen col % 65536) + 1245339677301032604633752 * (r978 col / rDen col % 65536) + 1217206676656207294499954 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177319022408164635315424782 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_881 (col : Nat) : specialized881 col = jrNat 881 col := by
  rfl

def alphaSpecial881 (b : Nat) : Nat :=
  sumNat (fun j => (specialized881 (20*b+j) - if 881 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_881 (b : Nat) : alphaPart 881 b = alphaSpecial881 b := by
  unfold alphaPart alphaSpecial881
  simp only [specialized_correct_881]

theorem alpha_part_881_0 : alphaPart 881 0 = 6053641715393510581423985 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_1 : alphaPart 881 1 = 4846991890166716269572487 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_2 : alphaPart 881 2 = 4687404816261678349696371 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_3 : alphaPart 881 3 = 5173060665324355093802361 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_4 : alphaPart 881 4 = 4577181514078227752243659 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_5 : alphaPart 881 5 = 3966029219236515524620492 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_6 : alphaPart 881 6 = 5426756317976668074811838 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_7 : alphaPart 881 7 = 6282681505003565527620788 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_8 : alphaPart 881 8 = 4772885325256544263351194 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_9 : alphaPart 881 9 = 5090207319605483416210930 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_10 : alphaPart 881 10 = 4777249101887505141760177 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_11 : alphaPart 881 11 = 4928402600420294338156926 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_12 : alphaPart 881 12 = 5505580919788312687354971 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_13 : alphaPart 881 13 = 4645830070941254060399302 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_14 : alphaPart 881 14 = 4602604046398224299879067 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_15 : alphaPart 881 15 = 4853225348203431374952891 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_16 : alphaPart 881 16 = 4613290903561331958545017 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_17 : alphaPart 881 17 = 5990154910944314199234450 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_18 : alphaPart 881 18 = 4403526409366484185467508 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_19 : alphaPart 881 19 = 6501918387543960834363558 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_20 : alphaPart 881 20 = 4334742441134716376013489 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_21 : alphaPart 881 21 = 5448486230615574329152546 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_22 : alphaPart 881 22 = 4011517131427603891665270 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_23 : alphaPart 881 23 = 6293950229355595420561977 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_24 : alphaPart 881 24 = 5639331352069370282129111 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_25 : alphaPart 881 25 = 5126263910824570489847821 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_26 : alphaPart 881 26 = 5924728846721405878908739 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_27 : alphaPart 881 27 = 6641571874756466850528211 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_28 : alphaPart 881 28 = 5854699138447047742315348 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_29 : alphaPart 881 29 = 5540938952792130340714124 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_30 : alphaPart 881 30 = 5200643702160751443176466 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_31 : alphaPart 881 31 = 5069101509697796576271340 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_32 : alphaPart 881 32 = 6813686908667495552944672 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_33 : alphaPart 881 33 = 5786409453974875178977666 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_34 : alphaPart 881 34 = 6828255957939397666216524 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_35 : alphaPart 881 35 = 5944294704423761871250496 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_36 : alphaPart 881 36 = 5494732950454782289466494 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_37 : alphaPart 881 37 = 4977885490810555345347477 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_38 : alphaPart 881 38 = 5942034208001218311717939 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_39 : alphaPart 881 39 = 4720449756287622289726118 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_40 : alphaPart 881 40 = 4866665262750585554680271 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_41 : alphaPart 881 41 = 6623347922669852601114355 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_42 : alphaPart 881 42 = 5035848960104812308698972 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_43 : alphaPart 881 43 = 6472593077643404397698581 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_44 : alphaPart 881 44 = 6092856068754043756509470 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_45 : alphaPart 881 45 = 3743985373121418671492912 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_46 : alphaPart 881 46 = 4833186852967849525691564 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_47 : alphaPart 881 47 = 4194446505639304908726895 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_48 : alphaPart 881 48 = 5864868602633071342190347 := by
  rw [alpha_special_eq_881]
  decide +kernel
theorem alpha_part_881_49 : alphaPart 881 49 = 5689270449952615970403762 := by
  rw [alpha_special_eq_881]
  decide +kernel

def alphaValues881 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6053641715393510581423985 else (if b < 2 then 4846991890166716269572487 else 4687404816261678349696371)) else (if b < 4 then 5173060665324355093802361 else (if b < 5 then 4577181514078227752243659 else 3966029219236515524620492))) else (if b < 9 then (if b < 7 then 5426756317976668074811838 else (if b < 8 then 6282681505003565527620788 else 4772885325256544263351194)) else (if b < 10 then 5090207319605483416210930 else (if b < 11 then 4777249101887505141760177 else 4928402600420294338156926)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5505580919788312687354971 else (if b < 14 then 4645830070941254060399302 else 4602604046398224299879067)) else (if b < 16 then 4853225348203431374952891 else (if b < 17 then 4613290903561331958545017 else 5990154910944314199234450))) else (if b < 21 then (if b < 19 then 4403526409366484185467508 else (if b < 20 then 6501918387543960834363558 else 4334742441134716376013489)) else (if b < 23 then (if b < 22 then 5448486230615574329152546 else 4011517131427603891665270) else (if b < 24 then 6293950229355595420561977 else 5639331352069370282129111))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5126263910824570489847821 else (if b < 27 then 5924728846721405878908739 else 6641571874756466850528211)) else (if b < 29 then 5854699138447047742315348 else (if b < 30 then 5540938952792130340714124 else 5200643702160751443176466))) else (if b < 34 then (if b < 32 then 5069101509697796576271340 else (if b < 33 then 6813686908667495552944672 else 5786409453974875178977666)) else (if b < 35 then 6828255957939397666216524 else (if b < 36 then 5944294704423761871250496 else 5494732950454782289466494)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4977885490810555345347477 else (if b < 39 then 5942034208001218311717939 else 4720449756287622289726118)) else (if b < 41 then 4866665262750585554680271 else (if b < 42 then 6623347922669852601114355 else 5035848960104812308698972))) else (if b < 46 then (if b < 44 then 6472593077643404397698581 else (if b < 45 then 6092856068754043756509470 else 3743985373121418671492912)) else (if b < 48 then (if b < 47 then 4833186852967849525691564 else 4194446505639304908726895) else (if b < 49 then 5864868602633071342190347 else 5689270449952615970403762))))))

theorem alpha_row_881 : alphaRow 881 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 881 380000000000000000000000000 alphaValues881
  · intro b
    fin_cases b
    · exact alpha_part_881_0
    · exact alpha_part_881_1
    · exact alpha_part_881_2
    · exact alpha_part_881_3
    · exact alpha_part_881_4
    · exact alpha_part_881_5
    · exact alpha_part_881_6
    · exact alpha_part_881_7
    · exact alpha_part_881_8
    · exact alpha_part_881_9
    · exact alpha_part_881_10
    · exact alpha_part_881_11
    · exact alpha_part_881_12
    · exact alpha_part_881_13
    · exact alpha_part_881_14
    · exact alpha_part_881_15
    · exact alpha_part_881_16
    · exact alpha_part_881_17
    · exact alpha_part_881_18
    · exact alpha_part_881_19
    · exact alpha_part_881_20
    · exact alpha_part_881_21
    · exact alpha_part_881_22
    · exact alpha_part_881_23
    · exact alpha_part_881_24
    · exact alpha_part_881_25
    · exact alpha_part_881_26
    · exact alpha_part_881_27
    · exact alpha_part_881_28
    · exact alpha_part_881_29
    · exact alpha_part_881_30
    · exact alpha_part_881_31
    · exact alpha_part_881_32
    · exact alpha_part_881_33
    · exact alpha_part_881_34
    · exact alpha_part_881_35
    · exact alpha_part_881_36
    · exact alpha_part_881_37
    · exact alpha_part_881_38
    · exact alpha_part_881_39
    · exact alpha_part_881_40
    · exact alpha_part_881_41
    · exact alpha_part_881_42
    · exact alpha_part_881_43
    · exact alpha_part_881_44
    · exact alpha_part_881_45
    · exact alpha_part_881_46
    · exact alpha_part_881_47
    · exact alpha_part_881_48
    · exact alpha_part_881_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
