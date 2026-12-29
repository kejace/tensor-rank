module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized861 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (894745229578449776540656 * (r8 col / rDen col % 65536) + 1262458703070042925236904 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r981 col / rDen col % 65536))) + (1215752612980552489838836 * (r18 col / rDen col % 65536) + 1131266170981460518203676 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r991 col / rDen col % 65536))) + (1284339728051777931631409 * (r28 col / rDen col % 65536) + 953532796642479441087624 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1001 col / rDen col % 65536))) + (1043740528968083206922825 * (r38 col / rDen col % 65536) + 1086186292284136872715542 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1011 col / rDen col % 65536))) + (1022333819722441460929375 * (r48 col / rDen col % 65536) + 1371018600261264351693127 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1021 col / rDen col % 65536))) + (1181142525224637875306848 * (r58 col / rDen col % 65536) + 1182058866607768738872988 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1031 col / rDen col % 65536))) + (1061167583475546663663011 * (r68 col / rDen col % 65536) + 1497451454954125082618301 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1041 col / rDen col % 65536))) + (1222079593003810862571966 * (r78 col / rDen col % 65536) + 1172274913364156161214854 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1051 col / rDen col % 65536))) + (1489650268864504204381506 * (r88 col / rDen col % 65536) + 1286185773368327127346061 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1061 col / rDen col % 65536))) + (1212390069509990898058939 * (r98 col / rDen col % 65536) + 1201544880429094235503077 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1071 col / rDen col % 65536))) + (1302979764018333939696499 * (r108 col / rDen col % 65536) + 1216368550993113066162764 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1081 col / rDen col % 65536))) + (1191598372067569173800170 * (r118 col / rDen col % 65536) + 1217085897240107594857638 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1091 col / rDen col % 65536))) + (1077668358274428009396031 * (r128 col / rDen col % 65536) + 1371742629768373660558226 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1101 col / rDen col % 65536))) + (1244464463719707018617994 * (r138 col / rDen col % 65536) + 1230962412637702687028944 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1111 col / rDen col % 65536))) + (1208054765031408646982704 * (r148 col / rDen col % 65536) + 1207359203536031635311772 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1121 col / rDen col % 65536))) + (1164333624569999542314184 * (r158 col / rDen col % 65536) + 1181172621613491882734966 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1131 col / rDen col % 65536))) + (1097807032085825006283226 * (r168 col / rDen col % 65536) + 1127281131159350641559726 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1141 col / rDen col % 65536))) + (1017571163111174600906110 * (r178 col / rDen col % 65536) + 1062279164804862706454017 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1151 col / rDen col % 65536))) + (1247214309958308193925920 * (r188 col / rDen col % 65536) + 1169020174030873163747224 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1161 col / rDen col % 65536))) + (1037035037018835090039776 * (r198 col / rDen col % 65536) + 1169194156259611256832576 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1171 col / rDen col % 65536))) + (1209088100398340764673050 * (r208 col / rDen col % 65536) + 1196140890060389287938962 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1181 col / rDen col % 65536))) + (1136741230335362971960256 * (r218 col / rDen col % 65536) + 1220561608627501906406496 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1191 col / rDen col % 65536))) + (1272717619011945832697098 * (r228 col / rDen col % 65536) + 1265154266264747617802668 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1201 col / rDen col % 65536))) + (1178480842383265881634912 * (r238 col / rDen col % 65536) + 1230264697724712162739480 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1211 col / rDen col % 65536))) + (1180925737445093168647021 * (r248 col / rDen col % 65536) + 1273972442512461760757506 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1221 col / rDen col % 65536))) + (1194893774700939297000311 * (r258 col / rDen col % 65536) + 1174977922455204277000901 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1231 col / rDen col % 65536))) + (1208737602549981655105280 * (r268 col / rDen col % 65536) + 1207930743562697113134816 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1241 col / rDen col % 65536))) + (1207999611198622696730266 * (r278 col / rDen col % 65536) + 1228080458817349494838548 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1251 col / rDen col % 65536))) + (1205094217016710052510981 * (r288 col / rDen col % 65536) + 1206339669268061319817185 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1261 col / rDen col % 65536))) + (1204372677159923136886696 * (r298 col / rDen col % 65536) + 1216055184693470178648056 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1271 col / rDen col % 65536))) + (1134772244625450088631128 * (r308 col / rDen col % 65536) + 1215287374781018933075694 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1281 col / rDen col % 65536))) + (1232326948034321206066218 * (r318 col / rDen col % 65536) + 1225410418650264201619237 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1291 col / rDen col % 65536))) + (1146345477270447292204510 * (r328 col / rDen col % 65536) + 1119646121288681559503536 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1301 col / rDen col % 65536))) + (1116316462734779919988253 * (r338 col / rDen col % 65536) + 1141273284614900962725883 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1311 col / rDen col % 65536))) + (1070694867454105740410404 * (r348 col / rDen col % 65536) + 1112674128305981733605974 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1321 col / rDen col % 65536))) + (1209559175067728738442442 * (r358 col / rDen col % 65536) + 1223576466946064419397380 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1331 col / rDen col % 65536))) + (1236905495711033033515444 * (r368 col / rDen col % 65536) + 1245368678334154278407382 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1341 col / rDen col % 65536))) + (1197891829200473242571254 * (r378 col / rDen col % 65536) + 1188210437419643091558787 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1351 col / rDen col % 65536))) + (1202888313708096467921506 * (r388 col / rDen col % 65536) + 1205679656170440811327396 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1361 col / rDen col % 65536))) + (1234707306551226947035576 * (r398 col / rDen col % 65536) + 1219637060993480573403532 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1371 col / rDen col % 65536))) + (1093738531501296949908457 * (r408 col / rDen col % 65536) + 884777041878379558712356 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1381 col / rDen col % 65536))) + (1126487114938112778475269 * (r418 col / rDen col % 65536) + 1259440754109381676839815 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1391 col / rDen col % 65536))) + (1151898731435568426420160 * (r428 col / rDen col % 65536) + 1231358078141536188972781 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1401 col / rDen col % 65536))) + (1115465042649577172570942 * (r438 col / rDen col % 65536) + 1367360696470615703389776 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1411 col / rDen col % 65536))) + (1088835070120349598973205 * (r448 col / rDen col % 65536) + 1354482740663370114152809 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1421 col / rDen col % 65536))) + (1210349306568966821566552 * (r458 col / rDen col % 65536) + 1201507533170997356564503 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1431 col / rDen col % 65536))) + (1209171981614667868336724 * (r468 col / rDen col % 65536) + 1209338982160211384721128 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1441 col / rDen col % 65536))) + (1235653559291280769899084 * (r478 col / rDen col % 65536) + 1161834272604509885368692 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1451 col / rDen col % 65536))) + (1349271439775490711410228 * (r488 col / rDen col % 65536) + 1245339677301032604633752 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176570485369329935946055392 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_861 (col : Nat) : specialized861 col = jrNat 861 col := by
  rfl

def alphaSpecial861 (b : Nat) : Nat :=
  sumNat (fun j => (specialized861 (20*b+j) - if 861 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_861 (b : Nat) : alphaPart 861 b = alphaSpecial861 b := by
  unfold alphaPart alphaSpecial861
  simp only [specialized_correct_861]

theorem alpha_part_861_0 : alphaPart 861 0 = 6456830501720362793838502 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_1 : alphaPart 861 1 = 6178245342830422754777281 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_2 : alphaPart 861 2 = 4390293029086619985471498 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_3 : alphaPart 861 3 = 4089188023631399820352499 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_4 : alphaPart 861 4 = 5182826341891829392167130 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_5 : alphaPart 861 5 = 6037492529212035568137733 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_6 : alphaPart 861 6 = 6669162603102027374435324 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_7 : alphaPart 861 7 = 4388278664653543923062358 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_8 : alphaPart 861 8 = 4139423865259260009408493 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_9 : alphaPart 861 9 = 5424748181872125668157781 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_10 : alphaPart 861 10 = 6736593774113462281662730 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_11 : alphaPart 861 11 = 6136951429619225473742780 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_12 : alphaPart 861 12 = 5851055145658042828191997 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_13 : alphaPart 861 13 = 5537196318466912116673937 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_14 : alphaPart 861 14 = 4477763770666494265926332 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_15 : alphaPart 861 15 = 5165960887159735852707640 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_16 : alphaPart 861 16 = 5172576967579894902152197 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_17 : alphaPart 861 17 = 5301945422509314556580691 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_18 : alphaPart 861 18 = 5186510615259042994140393 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_19 : alphaPart 861 19 = 6362384941494696510709164 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_20 : alphaPart 861 20 = 5125330630802366586910949 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_21 : alphaPart 861 21 = 5685714489641558905765919 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_22 : alphaPart 861 22 = 7107796954403290256148993 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_23 : alphaPart 861 23 = 6318471380310516876758368 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_24 : alphaPart 861 24 = 5671213443738786578147180 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_25 : alphaPart 861 25 = 4409172244033081684588744 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_26 : alphaPart 861 26 = 5645493114952065229853578 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_27 : alphaPart 861 27 = 4765745636905860834969488 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_28 : alphaPart 861 28 = 5249327906210178899256540 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_29 : alphaPart 861 29 = 4781531413544498304276805 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_30 : alphaPart 861 30 = 5078880479796586549095580 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_31 : alphaPart 861 31 = 4746591350448137659769752 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_32 : alphaPart 861 32 = 4908112055943998882606998 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_33 : alphaPart 861 33 = 5978196884069821912849843 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_34 : alphaPart 861 34 = 6873048173142946269327730 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_35 : alphaPart 861 35 = 4492364926767459717196862 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_36 : alphaPart 861 36 = 5642797549932783699612815 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_37 : alphaPart 861 37 = 5041818725173311779622703 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_38 : alphaPart 861 38 = 4103338841803732810209612 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_39 : alphaPart 861 39 = 3316773214770529729660851 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_40 : alphaPart 861 40 = 4888388966683479165842483 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_41 : alphaPart 861 41 = 6079470635489028461496646 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_42 : alphaPart 861 42 = 6045154871086983950977785 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_43 : alphaPart 861 43 = 5249298540079301091994277 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_44 : alphaPart 861 44 = 6309813120015341604388925 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_45 : alphaPart 861 45 = 4203517052809480148707927 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_46 : alphaPart 861 46 = 5029316552757264431936319 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_47 : alphaPart 861 47 = 6118110315003493324541711 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_48 : alphaPart 861 48 = 4567739004405345638720208 := by
  rw [alpha_special_eq_861]
  decide +kernel
theorem alpha_part_861_49 : alphaPart 861 49 = 5530504484691832591185539 := by
  rw [alpha_special_eq_861]
  decide +kernel

def alphaValues861 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6456830501720362793838502 else (if b < 2 then 6178245342830422754777281 else 4390293029086619985471498)) else (if b < 4 then 4089188023631399820352499 else (if b < 5 then 5182826341891829392167130 else 6037492529212035568137733))) else (if b < 9 then (if b < 7 then 6669162603102027374435324 else (if b < 8 then 4388278664653543923062358 else 4139423865259260009408493)) else (if b < 10 then 5424748181872125668157781 else (if b < 11 then 6736593774113462281662730 else 6136951429619225473742780)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5851055145658042828191997 else (if b < 14 then 5537196318466912116673937 else 4477763770666494265926332)) else (if b < 16 then 5165960887159735852707640 else (if b < 17 then 5172576967579894902152197 else 5301945422509314556580691))) else (if b < 21 then (if b < 19 then 5186510615259042994140393 else (if b < 20 then 6362384941494696510709164 else 5125330630802366586910949)) else (if b < 23 then (if b < 22 then 5685714489641558905765919 else 7107796954403290256148993) else (if b < 24 then 6318471380310516876758368 else 5671213443738786578147180))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4409172244033081684588744 else (if b < 27 then 5645493114952065229853578 else 4765745636905860834969488)) else (if b < 29 then 5249327906210178899256540 else (if b < 30 then 4781531413544498304276805 else 5078880479796586549095580))) else (if b < 34 then (if b < 32 then 4746591350448137659769752 else (if b < 33 then 4908112055943998882606998 else 5978196884069821912849843)) else (if b < 35 then 6873048173142946269327730 else (if b < 36 then 4492364926767459717196862 else 5642797549932783699612815)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5041818725173311779622703 else (if b < 39 then 4103338841803732810209612 else 3316773214770529729660851)) else (if b < 41 then 4888388966683479165842483 else (if b < 42 then 6079470635489028461496646 else 6045154871086983950977785))) else (if b < 46 then (if b < 44 then 5249298540079301091994277 else (if b < 45 then 6309813120015341604388925 else 4203517052809480148707927)) else (if b < 48 then (if b < 47 then 5029316552757264431936319 else 6118110315003493324541711) else (if b < 49 then 4567739004405345638720208 else 5530504484691832591185539))))))

theorem alpha_row_861 : alphaRow 861 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 861 380000000000000000000000000 alphaValues861
  · intro b
    fin_cases b
    · exact alpha_part_861_0
    · exact alpha_part_861_1
    · exact alpha_part_861_2
    · exact alpha_part_861_3
    · exact alpha_part_861_4
    · exact alpha_part_861_5
    · exact alpha_part_861_6
    · exact alpha_part_861_7
    · exact alpha_part_861_8
    · exact alpha_part_861_9
    · exact alpha_part_861_10
    · exact alpha_part_861_11
    · exact alpha_part_861_12
    · exact alpha_part_861_13
    · exact alpha_part_861_14
    · exact alpha_part_861_15
    · exact alpha_part_861_16
    · exact alpha_part_861_17
    · exact alpha_part_861_18
    · exact alpha_part_861_19
    · exact alpha_part_861_20
    · exact alpha_part_861_21
    · exact alpha_part_861_22
    · exact alpha_part_861_23
    · exact alpha_part_861_24
    · exact alpha_part_861_25
    · exact alpha_part_861_26
    · exact alpha_part_861_27
    · exact alpha_part_861_28
    · exact alpha_part_861_29
    · exact alpha_part_861_30
    · exact alpha_part_861_31
    · exact alpha_part_861_32
    · exact alpha_part_861_33
    · exact alpha_part_861_34
    · exact alpha_part_861_35
    · exact alpha_part_861_36
    · exact alpha_part_861_37
    · exact alpha_part_861_38
    · exact alpha_part_861_39
    · exact alpha_part_861_40
    · exact alpha_part_861_41
    · exact alpha_part_861_42
    · exact alpha_part_861_43
    · exact alpha_part_861_44
    · exact alpha_part_861_45
    · exact alpha_part_861_46
    · exact alpha_part_861_47
    · exact alpha_part_861_48
    · exact alpha_part_861_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
