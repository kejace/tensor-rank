module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized851 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272836833340682396826444 * (r8 col / rDen col % 65536) + 1262458703070042925236904 * (r495 col / rDen col % 65536) + 1215386506850903388777982 * (r981 col / rDen col % 65536))) + (1296866153621733099679816 * (r18 col / rDen col % 65536) + 1131266170981460518203676 * (r505 col / rDen col % 65536) + 1000136932663220019740926 * (r991 col / rDen col % 65536))) + (1306412149228034534863341 * (r28 col / rDen col % 65536) + 953532796642479441087624 * (r515 col / rDen col % 65536) + 1016664516401260116284456 * (r1001 col / rDen col % 65536))) + (1158917551488352133742318 * (r38 col / rDen col % 65536) + 1086186292284136872715542 * (r525 col / rDen col % 65536) + 1230795778032214286815028 * (r1011 col / rDen col % 65536))) + (1176638040662021727084556 * (r48 col / rDen col % 65536) + 1371018600261264351693127 * (r535 col / rDen col % 65536) + 1195067167412893460788756 * (r1021 col / rDen col % 65536))) + (1191754534660754958782626 * (r58 col / rDen col % 65536) + 1182058866607768738872988 * (r545 col / rDen col % 65536) + 1289668215030031335031326 * (r1031 col / rDen col % 65536))) + (1072676709549804906369071 * (r68 col / rDen col % 65536) + 1497451454954125082618301 * (r555 col / rDen col % 65536) + 1106133243399481046962251 * (r1041 col / rDen col % 65536))) + (1251591653678978654118429 * (r78 col / rDen col % 65536) + 1172274913364156161214854 * (r565 col / rDen col % 65536) + 1138863086593561216188670 * (r1051 col / rDen col % 65536))) + (1095414000380858369761833 * (r88 col / rDen col % 65536) + 1286185773368327127346061 * (r575 col / rDen col % 65536) + 1185301024437953554306221 * (r1061 col / rDen col % 65536))) + (1208429349233955425789360 * (r98 col / rDen col % 65536) + 1201544880429094235503077 * (r585 col / rDen col % 65536) + 1211671671686601359176560 * (r1071 col / rDen col % 65536))) + (1050444918651942276729876 * (r108 col / rDen col % 65536) + 1216368550993113066162764 * (r595 col / rDen col % 65536) + 1190203060502408828190576 * (r1081 col / rDen col % 65536))) + (1183032870926894172729688 * (r118 col / rDen col % 65536) + 1217085897240107594857638 * (r605 col / rDen col % 65536) + 1187378175075116510916112 * (r1091 col / rDen col % 65536))) + (1191693919786686969312146 * (r128 col / rDen col % 65536) + 1371742629768373660558226 * (r615 col / rDen col % 65536) + 1200678353482693126004516 * (r1101 col / rDen col % 65536))) + (1201627776873229651845449 * (r138 col / rDen col % 65536) + 1230962412637702687028944 * (r625 col / rDen col % 65536) + 1187372487316428741869392 * (r1111 col / rDen col % 65536))) + (1210465045361332669611040 * (r148 col / rDen col % 65536) + 1207359203536031635311772 * (r635 col / rDen col % 65536) + 1191522050501506009243192 * (r1121 col / rDen col % 65536))) + (1214264924043081078147690 * (r158 col / rDen col % 65536) + 1181172621613491882734966 * (r645 col / rDen col % 65536) + 1185125530703190167866716 * (r1131 col / rDen col % 65536))) + (1193234131219250737234626 * (r168 col / rDen col % 65536) + 1127281131159350641559726 * (r655 col / rDen col % 65536) + 1220260459392113021292687 * (r1141 col / rDen col % 65536))) + (1177646870965992318060950 * (r178 col / rDen col % 65536) + 1062279164804862706454017 * (r665 col / rDen col % 65536) + 1222796672836093620428230 * (r1151 col / rDen col % 65536))) + (1228859685052878602826176 * (r188 col / rDen col % 65536) + 1169020174030873163747224 * (r675 col / rDen col % 65536) + 1183257540855590664566176 * (r1161 col / rDen col % 65536))) + (1228237810570093613144576 * (r198 col / rDen col % 65536) + 1169194156259611256832576 * (r685 col / rDen col % 65536) + 1203162874127834349843072 * (r1171 col / rDen col % 65536))) + (1125893780488848207641226 * (r208 col / rDen col % 65536) + 1196140890060389287938962 * (r695 col / rDen col % 65536) + 1266146708759044557975501 * (r1181 col / rDen col % 65536))) + (1196036325885782379510848 * (r218 col / rDen col % 65536) + 1220561608627501906406496 * (r705 col / rDen col % 65536) + 1204329156920953209624486 * (r1191 col / rDen col % 65536))) + (1443073620614340496054782 * (r228 col / rDen col % 65536) + 1265154266264747617802668 * (r715 col / rDen col % 65536) + 1289207406586894224158794 * (r1201 col / rDen col % 65536))) + (1191434663256919561773712 * (r238 col / rDen col % 65536) + 1230264697724712162739480 * (r725 col / rDen col % 65536) + 1178629111184286347708440 * (r1211 col / rDen col % 65536))) + (1220819397474258133589911 * (r248 col / rDen col % 65536) + 1273972442512461760757506 * (r735 col / rDen col % 65536) + 1215568495896343375190398 * (r1221 col / rDen col % 65536))) + (1168095171873225608208796 * (r258 col / rDen col % 65536) + 1174977922455204277000901 * (r745 col / rDen col % 65536) + 1232001177249470471521996 * (r1231 col / rDen col % 65536))) + (1225535095539841273695456 * (r268 col / rDen col % 65536) + 1207930743562697113134816 * (r755 col / rDen col % 65536) + 1197447822923086849199876 * (r1241 col / rDen col % 65536))) + (1216140863435545327170034 * (r278 col / rDen col % 65536) + 1228080458817349494838548 * (r765 col / rDen col % 65536) + 1457312338611836010446440 * (r1251 col / rDen col % 65536))) + (1214169515838086782901215 * (r288 col / rDen col % 65536) + 1206339669268061319817185 * (r775 col / rDen col % 65536) + 1057825263224227812851767 * (r1261 col / rDen col % 65536))) + (1224053684914762203573656 * (r298 col / rDen col % 65536) + 1216055184693470178648056 * (r785 col / rDen col % 65536) + 1225092787607918768446100 * (r1271 col / rDen col % 65536))) + (1205013947553409015840412 * (r308 col / rDen col % 65536) + 1215287374781018933075694 * (r795 col / rDen col % 65536) + 1207857044980191755582898 * (r1281 col / rDen col % 65536))) + (1217764055751864884909288 * (r318 col / rDen col % 65536) + 1225410418650264201619237 * (r805 col / rDen col % 65536) + 1254518089243994388670984 * (r1291 col / rDen col % 65536))) + (902081502091721778417889 * (r328 col / rDen col % 65536) + 1119646121288681559503536 * (r815 col / rDen col % 65536) + 1337238518862107828920496 * (r1301 col / rDen col % 65536))) + (1178088339110030310884142 * (r338 col / rDen col % 65536) + 1141273284614900962725883 * (r825 col / rDen col % 65536) + 1223926452092886083262634 * (r1311 col / rDen col % 65536))) + (1115366891483136830463736 * (r348 col / rDen col % 65536) + 1112674128305981733605974 * (r835 col / rDen col % 65536) + 1291166442880607700476596 * (r1321 col / rDen col % 65536))) + (1198677288899324485751776 * (r358 col / rDen col % 65536) + 1223576466946064419397380 * (r845 col / rDen col % 65536) + 750772835400945720951776 * (r1331 col / rDen col % 65536))) + (1396673494348656196391072 * (r368 col / rDen col % 65536) + 1245368678334154278407382 * (r855 col / rDen col % 65536) + 1271262966167630337325680 * (r1341 col / rDen col % 65536))) + (1184449323175381874681419 * (r378 col / rDen col % 65536) + 1188210437419643091558787 * (r865 col / rDen col % 65536) + 1265183376104424191162353 * (r1351 col / rDen col % 65536))) + (1213446551043017391470146 * (r388 col / rDen col % 65536) + 1205679656170440811327396 * (r875 col / rDen col % 65536) + 1080571533799927317420802 * (r1361 col / rDen col % 65536))) + (1197629462590554114949312 * (r398 col / rDen col % 65536) + 1219637060993480573403532 * (r885 col / rDen col % 65536) + 1139695468220178861314192 * (r1371 col / rDen col % 65536))) + (1022499424489647382503508 * (r408 col / rDen col % 65536) + 884777041878379558712356 * (r895 col / rDen col % 65536) + 1403040158520645589982416 * (r1381 col / rDen col % 65536))) + (1120012249318581320881628 * (r418 col / rDen col % 65536) + 1259440754109381676839815 * (r905 col / rDen col % 65536) + 1117068098824658295237668 * (r1391 col / rDen col % 65536))) + (1199588926231017745205214 * (r428 col / rDen col % 65536) + 1231358078141536188972781 * (r915 col / rDen col % 65536) + 1201096275231919760623366 * (r1401 col / rDen col % 65536))) + (1165145044728368206775284 * (r438 col / rDen col % 65536) + 1367360696470615703389776 * (r925 col / rDen col % 65536) + 1101429060288074958495376 * (r1411 col / rDen col % 65536))) + (1209482161393260090255669 * (r448 col / rDen col % 65536) + 1354482740663370114152809 * (r935 col / rDen col % 65536) + 1209331307415899144673517 * (r1421 col / rDen col % 65536))) + (1179027968362034803175263 * (r458 col / rDen col % 65536) + 1201507533170997356564503 * (r945 col / rDen col % 65536) + 1269454438206844286512537 * (r1431 col / rDen col % 65536))) + (1210566288076856078681863 * (r468 col / rDen col % 65536) + 1209338982160211384721128 * (r955 col / rDen col % 65536) + 1282162151867841531888472 * (r1441 col / rDen col % 65536))) + (1178090109005823525361532 * (r478 col / rDen col % 65536) + 1161834272604509885368692 * (r965 col / rDen col % 65536) + 1336163582044490321488587 * (r1451 col / rDen col % 65536))) + (1189141287612327360564572 * (r488 col / rDen col % 65536) + 1245339677301032604633752 * (r975 col / rDen col % 65536) + 1192425811565320023870602 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176366536273864560124026005 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_851 (col : Nat) : specialized851 col = jrNat 851 col := by
  rfl

def alphaSpecial851 (b : Nat) : Nat :=
  sumNat (fun j => (specialized851 (20*b+j) - if 851 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_851 (b : Nat) : alphaPart 851 b = alphaSpecial851 b := by
  unfold alphaPart alphaSpecial851
  simp only [specialized_correct_851]

theorem alpha_part_851_0 : alphaPart 851 0 = 6112849888733389902944280 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_1 : alphaPart 851 1 = 6015080215921204007604831 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_2 : alphaPart 851 2 = 5353502542526355638178379 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_3 : alphaPart 851 3 = 4782557435429128972602137 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_4 : alphaPart 851 4 = 4970164970435487426685990 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_5 : alphaPart 851 5 = 6485966446883014493789866 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_6 : alphaPart 851 6 = 4158141561236562004929372 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_7 : alphaPart 851 7 = 4717651138054615498313826 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_8 : alphaPart 851 8 = 4766150458767260917800615 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_9 : alphaPart 851 9 = 4706918066767474806184727 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_10 : alphaPart 851 10 = 5164295115007992850379992 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_11 : alphaPart 851 11 = 5614377517546175538637864 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_12 : alphaPart 851 12 = 4905353934018200234358922 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_13 : alphaPart 851 13 = 5854978268495650625862537 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_14 : alphaPart 851 14 = 4491717060422476315062820 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_15 : alphaPart 851 15 = 6690131339873278580732594 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_16 : alphaPart 851 16 = 5840716550971950024028627 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_17 : alphaPart 851 17 = 5101833114991005286023573 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_18 : alphaPart 851 18 = 4707690049916159077414897 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_19 : alphaPart 851 19 = 3498197326639887973507591 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_20 : alphaPart 851 20 = 5571116738701143680718231 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_21 : alphaPart 851 21 = 5547635988947862073347061 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_22 : alphaPart 851 22 = 5475239821122898378017204 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_23 : alphaPart 851 23 = 3948359095958629651881040 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_24 : alphaPart 851 24 = 5304351232492050068086375 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_25 : alphaPart 851 25 = 4700071959332363165276150 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_26 : alphaPart 851 26 = 5487625711454397590817757 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_27 : alphaPart 851 27 = 4715773756128281605453946 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_28 : alphaPart 851 28 = 6857060898620990119281429 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_29 : alphaPart 851 29 = 5745671841098894943031608 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_30 : alphaPart 851 30 = 5008618777621748964718519 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_31 : alphaPart 851 31 = 5580383430521763355751682 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_32 : alphaPart 851 32 = 5301078923051827004227453 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_33 : alphaPart 851 33 = 3948863850443488695671410 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_34 : alphaPart 851 34 = 6287834301822311608115600 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_35 : alphaPart 851 35 = 4924317819097752778234147 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_36 : alphaPart 851 36 = 6501491064550083920981762 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_37 : alphaPart 851 37 = 5730131973297226544246802 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_38 : alphaPart 851 38 = 4796753301267416352803849 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_39 : alphaPart 851 39 = 4536279902444274812025965 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_40 : alphaPart 851 40 = 4880009320307239915611902 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_41 : alphaPart 851 41 = 4690711395621278891198927 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_42 : alphaPart 851 42 = 5744166978321349270290227 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_43 : alphaPart 851 43 = 3711836827371026357310935 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_44 : alphaPart 851 44 = 4915430114734269695928989 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_45 : alphaPart 851 45 = 4243404873177704011058407 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_46 : alphaPart 851 46 = 4865564678494034460231726 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_47 : alphaPart 851 47 = 5204663532475346802922948 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_48 : alphaPart 851 48 = 7028495224572003014362000 := by
  rw [alpha_special_eq_851]
  decide +kernel
theorem alpha_part_851_49 : alphaPart 851 49 = 7141890035688810867682389 := by
  rw [alpha_special_eq_851]
  decide +kernel

def alphaValues851 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6112849888733389902944280 else (if b < 2 then 6015080215921204007604831 else 5353502542526355638178379)) else (if b < 4 then 4782557435429128972602137 else (if b < 5 then 4970164970435487426685990 else 6485966446883014493789866))) else (if b < 9 then (if b < 7 then 4158141561236562004929372 else (if b < 8 then 4717651138054615498313826 else 4766150458767260917800615)) else (if b < 10 then 4706918066767474806184727 else (if b < 11 then 5164295115007992850379992 else 5614377517546175538637864)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4905353934018200234358922 else (if b < 14 then 5854978268495650625862537 else 4491717060422476315062820)) else (if b < 16 then 6690131339873278580732594 else (if b < 17 then 5840716550971950024028627 else 5101833114991005286023573))) else (if b < 21 then (if b < 19 then 4707690049916159077414897 else (if b < 20 then 3498197326639887973507591 else 5571116738701143680718231)) else (if b < 23 then (if b < 22 then 5547635988947862073347061 else 5475239821122898378017204) else (if b < 24 then 3948359095958629651881040 else 5304351232492050068086375))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4700071959332363165276150 else (if b < 27 then 5487625711454397590817757 else 4715773756128281605453946)) else (if b < 29 then 6857060898620990119281429 else (if b < 30 then 5745671841098894943031608 else 5008618777621748964718519))) else (if b < 34 then (if b < 32 then 5580383430521763355751682 else (if b < 33 then 5301078923051827004227453 else 3948863850443488695671410)) else (if b < 35 then 6287834301822311608115600 else (if b < 36 then 4924317819097752778234147 else 6501491064550083920981762)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5730131973297226544246802 else (if b < 39 then 4796753301267416352803849 else 4536279902444274812025965)) else (if b < 41 then 4880009320307239915611902 else (if b < 42 then 4690711395621278891198927 else 5744166978321349270290227))) else (if b < 46 then (if b < 44 then 3711836827371026357310935 else (if b < 45 then 4915430114734269695928989 else 4243404873177704011058407)) else (if b < 48 then (if b < 47 then 4865564678494034460231726 else 5204663532475346802922948) else (if b < 49 then 7028495224572003014362000 else 7141890035688810867682389))))))

theorem alpha_row_851 : alphaRow 851 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 851 380000000000000000000000000 alphaValues851
  · intro b
    fin_cases b
    · exact alpha_part_851_0
    · exact alpha_part_851_1
    · exact alpha_part_851_2
    · exact alpha_part_851_3
    · exact alpha_part_851_4
    · exact alpha_part_851_5
    · exact alpha_part_851_6
    · exact alpha_part_851_7
    · exact alpha_part_851_8
    · exact alpha_part_851_9
    · exact alpha_part_851_10
    · exact alpha_part_851_11
    · exact alpha_part_851_12
    · exact alpha_part_851_13
    · exact alpha_part_851_14
    · exact alpha_part_851_15
    · exact alpha_part_851_16
    · exact alpha_part_851_17
    · exact alpha_part_851_18
    · exact alpha_part_851_19
    · exact alpha_part_851_20
    · exact alpha_part_851_21
    · exact alpha_part_851_22
    · exact alpha_part_851_23
    · exact alpha_part_851_24
    · exact alpha_part_851_25
    · exact alpha_part_851_26
    · exact alpha_part_851_27
    · exact alpha_part_851_28
    · exact alpha_part_851_29
    · exact alpha_part_851_30
    · exact alpha_part_851_31
    · exact alpha_part_851_32
    · exact alpha_part_851_33
    · exact alpha_part_851_34
    · exact alpha_part_851_35
    · exact alpha_part_851_36
    · exact alpha_part_851_37
    · exact alpha_part_851_38
    · exact alpha_part_851_39
    · exact alpha_part_851_40
    · exact alpha_part_851_41
    · exact alpha_part_851_42
    · exact alpha_part_851_43
    · exact alpha_part_851_44
    · exact alpha_part_851_45
    · exact alpha_part_851_46
    · exact alpha_part_851_47
    · exact alpha_part_851_48
    · exact alpha_part_851_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
