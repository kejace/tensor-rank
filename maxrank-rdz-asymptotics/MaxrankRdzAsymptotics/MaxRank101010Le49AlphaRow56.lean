module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized56 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207158496739256829453276 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r495 col / rDen col % 65536) + 1232578693750907851087774 * (r986 col / rDen col % 65536))) + (1169889438072879679729990 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r505 col / rDen col % 65536) + 1326113715475382978988416 * (r996 col / rDen col % 65536))) + (1302813815835392120709881 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r515 col / rDen col % 65536) + 1173350369921288811806696 * (r1006 col / rDen col % 65536))) + (1214256836183905402433060 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r525 col / rDen col % 65536) + 1261315208175013630045828 * (r1016 col / rDen col % 65536))) + (1200022935877824646462376 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r535 col / rDen col % 65536) + 1222458368995825658024576 * (r1026 col / rDen col % 65536))) + (1257321728458248243100851 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r545 col / rDen col % 65536) + 1137560296000557839487451 * (r1036 col / rDen col % 65536))) + (1203575215028181489975072 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r555 col / rDen col % 65536) + 1141271449266086371596017 * (r1046 col / rDen col % 65536))) + (1305157683867467759815654 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r565 col / rDen col % 65536) + 1290851700615160691509984 * (r1056 col / rDen col % 65536))) + (1227987009323343840214663 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r575 col / rDen col % 65536) + 1148368163152675105880338 * (r1066 col / rDen col % 65536))) + (1202148761960434797037680 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r585 col / rDen col % 65536) + 1202481865359597121236864 * (r1076 col / rDen col % 65536))) + (1535567711578556590885476 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r595 col / rDen col % 65536) + 1269707039834545513380376 * (r1086 col / rDen col % 65536))) + (1351095554217469731252880 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r605 col / rDen col % 65536) + 1256916748401051930096664 * (r1096 col / rDen col % 65536))) + (1212632979779729566781330 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r615 col / rDen col % 65536) + 1195381217030349541042594 * (r1106 col / rDen col % 65536))) + (1206047792897197598596822 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r625 col / rDen col % 65536) + 1183710938479699864178532 * (r1116 col / rDen col % 65536))) + (1153211855648770580580472 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r635 col / rDen col % 65536) + 1208856621911318814773392 * (r1126 col / rDen col % 65536))) + (1234058046663750467427300 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r645 col / rDen col % 65536) + 1219151388404408444693936 * (r1136 col / rDen col % 65536))) + (1225240320204920286086122 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r655 col / rDen col % 65536) + 1199112257951937971558136 * (r1146 col / rDen col % 65536))) + (1234176123682211905859682 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r665 col / rDen col % 65536) + 1237463014210234615985920 * (r1156 col / rDen col % 65536))) + (1231402746129430497816176 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r675 col / rDen col % 65536) + 1272399709775640197126176 * (r1166 col / rDen col % 65536))) + (1217889142686405350006624 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r685 col / rDen col % 65536) + 1208178736338077578181440 * (r1176 col / rDen col % 65536))) + (1506154927478603766603601 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r695 col / rDen col % 65536) + 904982622641831436662101 * (r1186 col / rDen col % 65536))) + (1209055349820851545491578 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r705 col / rDen col % 65536) + 1224029220576103969428396 * (r1196 col / rDen col % 65536))) + (1505783510201513598106549 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r715 col / rDen col % 65536) + 1452036104030739024355335 * (r1206 col / rDen col % 65536))) + (1268606326802030439360520 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r725 col / rDen col % 65536) + 1195807690839427857382056 * (r1216 col / rDen col % 65536))) + (1209493348889362622874950 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r735 col / rDen col % 65536) + 1201871745084982857004464 * (r1226 col / rDen col % 65536))) + (1195190572177725810204028 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r745 col / rDen col % 65536) + 1157461471652317584989188 * (r1236 col / rDen col % 65536))) + (1232999283053998856668606 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r755 col / rDen col % 65536) + 1124160573510276592428256 * (r1246 col / rDen col % 65536))) + (1260731334307240024145032 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r765 col / rDen col % 65536) + 1197908897244981413596276 * (r1256 col / rDen col % 65536))) + (1480986785289962341319683 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r775 col / rDen col % 65536) + 1228621917292545290928907 * (r1266 col / rDen col % 65536))) + (1223738179958866119172550 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r785 col / rDen col % 65536) + 1275957827467663442830014 * (r1276 col / rDen col % 65536))) + (1206132911775943008207592 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r795 col / rDen col % 65536) + 1205656779274838907993354 * (r1286 col / rDen col % 65536))) + (1221485486414768058054544 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r805 col / rDen col % 65536) + 1158968079435518645380328 * (r1296 col / rDen col % 65536))) + (923291836938504064527157 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r815 col / rDen col % 65536) + 1505901203245988375933166 * (r1306 col / rDen col % 65536))) + (1176747503914516995260174 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r825 col / rDen col % 65536) + 1253469940459463019659972 * (r1316 col / rDen col % 65536))) + (1376522920596318067967456 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r835 col / rDen col % 65536) + 1204081734061320044494916 * (r1326 col / rDen col % 65536))) + (1188963289767629896560976 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r845 col / rDen col % 65536) + 1146684605238640511103776 * (r1336 col / rDen col % 65536))) + (993739042445219641926128 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r855 col / rDen col % 65536) + 1096909304789202982172624 * (r1346 col / rDen col % 65536))) + (1133125319360498072537832 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r865 col / rDen col % 65536) + 1054611917700731468005601 * (r1356 col / rDen col % 65536))) + (1138048869221612089240943 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r875 col / rDen col % 65536) + 1255138290853437113171205 * (r1366 col / rDen col % 65536))) + (1244246194061109778694112 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r885 col / rDen col % 65536) + 1263562664345698671896448 * (r1376 col / rDen col % 65536))) + (1148239297502172139401160 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r895 col / rDen col % 65536) + 1277426158364989782258500 * (r1386 col / rDen col % 65536))) + (1454077240193440840950452 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r905 col / rDen col % 65536) + 1152273677195185256370256 * (r1396 col / rDen col % 65536))) + (1210423047093851232495740 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r915 col / rDen col % 65536) + 1231068601708717790196244 * (r1406 col / rDen col % 65536))) + (1143025409108358896173192 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r925 col / rDen col % 65536) + 1191653312724808502924116 * (r1416 col / rDen col % 65536))) + (1209056191404305642216932 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r935 col / rDen col % 65536) + 1208644092566636465458663 * (r1426 col / rDen col % 65536))) + (1108583583123127606404967 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r945 col / rDen col % 65536) + 1009097636276743161209884 * (r1436 col / rDen col % 65536))) + (1569677211033420974758207 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r955 col / rDen col % 65536) + 907233559760060863720156 * (r1446 col / rDen col % 65536))) + (1255821715752031928609953 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r965 col / rDen col % 65536) + 1302029410525798470812349 * (r1456 col / rDen col % 65536))) + (1194074754659975832227497 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r975 col / rDen col % 65536) + 1232720528298675182524601 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179174712650208131610139103 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_56 (col : Nat) : specialized56 col = jrNat 56 col := by
  rfl

def alphaSpecial56 (b : Nat) : Nat :=
  sumNat (fun j => (specialized56 (20*b+j) - if 56 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_56 (b : Nat) : alphaPart 56 b = alphaSpecial56 b := by
  unfold alphaPart alphaSpecial56
  simp only [specialized_correct_56]

theorem alpha_part_56_0 : alphaPart 56 0 = 5357067987377886082583604 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_1 : alphaPart 56 1 = 5911919985349170875720942 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_2 : alphaPart 56 2 = 6390730986013217569206894 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_3 : alphaPart 56 3 = 7979080103003373371904992 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_4 : alphaPart 56 4 = 5935711347676925130778756 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_5 : alphaPart 56 5 = 6621128384785587390660875 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_6 : alphaPart 56 6 = 7281276491368901566789184 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_7 : alphaPart 56 7 = 6280620023453344314690932 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_8 : alphaPart 56 8 = 6703187893816805589714673 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_9 : alphaPart 56 9 = 6236756726935560641228449 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_10 : alphaPart 56 10 = 5005283912465298120520783 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_11 : alphaPart 56 11 = 7045240354379317482143442 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_12 : alphaPart 56 12 = 6325115049600617982476405 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_13 : alphaPart 56 13 = 7206781412092456022516648 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_14 : alphaPart 56 14 = 6040494320454300397581128 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_15 : alphaPart 56 15 = 5545536717666808373678659 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_16 : alphaPart 56 16 = 6335095382817190666860068 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_17 : alphaPart 56 17 = 7677296890999919206652268 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_18 : alphaPart 56 18 = 6302416849508849190995091 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_19 : alphaPart 56 19 = 5056274193937498698113097 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_20 : alphaPart 56 20 = 6857140422640718321874648 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_21 : alphaPart 56 21 = 6442869602795806156319813 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_22 : alphaPart 56 22 = 6403921041503441714692676 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_23 : alphaPart 56 23 = 7850585793005960932865568 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_24 : alphaPart 56 24 = 6624954646192830382194878 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_25 : alphaPart 56 25 = 6742588978274772382515217 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_26 : alphaPart 56 26 = 7600755701819069617157478 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_27 : alphaPart 56 27 = 7477942267209873171821851 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_28 : alphaPart 56 28 = 7349619190350797599902542 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_29 : alphaPart 56 29 = 4973055653558227041107472 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_30 : alphaPart 56 30 = 6047295677685404100889819 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_31 : alphaPart 56 31 = 5797841468319170847516709 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_32 : alphaPart 56 32 = 5263257262592037791344786 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_33 : alphaPart 56 33 = 7514114378031209072322565 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_34 : alphaPart 56 34 = 6370428059207983123791213 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_35 : alphaPart 56 35 = 4917203536421312608403152 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_36 : alphaPart 56 36 = 3281174657313127173646618 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_37 : alphaPart 56 37 = 6694984553712303704556338 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_38 : alphaPart 56 38 = 4883303673779846216903660 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_39 : alphaPart 56 39 = 5384858082934117115018162 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_40 : alphaPart 56 40 = 5686856652392111934061703 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_41 : alphaPart 56 41 = 5141927744508272448967540 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_42 : alphaPart 56 42 = 6461131228481181594812698 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_43 : alphaPart 56 43 = 6487738370406938892645415 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_44 : alphaPart 56 44 = 5936506950951795209088833 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_45 : alphaPart 56 45 = 6975007083226212574365849 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_46 : alphaPart 56 46 = 6489960813794750224220388 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_47 : alphaPart 56 47 = 5820736997209284706333265 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_48 : alphaPart 56 48 = 5745431138643875922060956 := by
  rw [alpha_special_eq_56]
  decide +kernel
theorem alpha_part_56_49 : alphaPart 56 49 = 7734794636844352658240999 := by
  rw [alpha_special_eq_56]
  decide +kernel

def alphaValues56 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5357067987377886082583604 else (if b < 2 then 5911919985349170875720942 else 6390730986013217569206894)) else (if b < 4 then 7979080103003373371904992 else (if b < 5 then 5935711347676925130778756 else 6621128384785587390660875))) else (if b < 9 then (if b < 7 then 7281276491368901566789184 else (if b < 8 then 6280620023453344314690932 else 6703187893816805589714673)) else (if b < 10 then 6236756726935560641228449 else (if b < 11 then 5005283912465298120520783 else 7045240354379317482143442)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6325115049600617982476405 else (if b < 14 then 7206781412092456022516648 else 6040494320454300397581128)) else (if b < 16 then 5545536717666808373678659 else (if b < 17 then 6335095382817190666860068 else 7677296890999919206652268))) else (if b < 21 then (if b < 19 then 6302416849508849190995091 else (if b < 20 then 5056274193937498698113097 else 6857140422640718321874648)) else (if b < 23 then (if b < 22 then 6442869602795806156319813 else 6403921041503441714692676) else (if b < 24 then 7850585793005960932865568 else 6624954646192830382194878))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6742588978274772382515217 else (if b < 27 then 7600755701819069617157478 else 7477942267209873171821851)) else (if b < 29 then 7349619190350797599902542 else (if b < 30 then 4973055653558227041107472 else 6047295677685404100889819))) else (if b < 34 then (if b < 32 then 5797841468319170847516709 else (if b < 33 then 5263257262592037791344786 else 7514114378031209072322565)) else (if b < 35 then 6370428059207983123791213 else (if b < 36 then 4917203536421312608403152 else 3281174657313127173646618)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6694984553712303704556338 else (if b < 39 then 4883303673779846216903660 else 5384858082934117115018162)) else (if b < 41 then 5686856652392111934061703 else (if b < 42 then 5141927744508272448967540 else 6461131228481181594812698))) else (if b < 46 then (if b < 44 then 6487738370406938892645415 else (if b < 45 then 5936506950951795209088833 else 6975007083226212574365849)) else (if b < 48 then (if b < 47 then 6489960813794750224220388 else 5820736997209284706333265) else (if b < 49 then 5745431138643875922060956 else 7734794636844352658240999))))))

theorem alpha_row_56 : alphaRow 56 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 56 380000000000000000000000000 alphaValues56
  · intro b
    fin_cases b
    · exact alpha_part_56_0
    · exact alpha_part_56_1
    · exact alpha_part_56_2
    · exact alpha_part_56_3
    · exact alpha_part_56_4
    · exact alpha_part_56_5
    · exact alpha_part_56_6
    · exact alpha_part_56_7
    · exact alpha_part_56_8
    · exact alpha_part_56_9
    · exact alpha_part_56_10
    · exact alpha_part_56_11
    · exact alpha_part_56_12
    · exact alpha_part_56_13
    · exact alpha_part_56_14
    · exact alpha_part_56_15
    · exact alpha_part_56_16
    · exact alpha_part_56_17
    · exact alpha_part_56_18
    · exact alpha_part_56_19
    · exact alpha_part_56_20
    · exact alpha_part_56_21
    · exact alpha_part_56_22
    · exact alpha_part_56_23
    · exact alpha_part_56_24
    · exact alpha_part_56_25
    · exact alpha_part_56_26
    · exact alpha_part_56_27
    · exact alpha_part_56_28
    · exact alpha_part_56_29
    · exact alpha_part_56_30
    · exact alpha_part_56_31
    · exact alpha_part_56_32
    · exact alpha_part_56_33
    · exact alpha_part_56_34
    · exact alpha_part_56_35
    · exact alpha_part_56_36
    · exact alpha_part_56_37
    · exact alpha_part_56_38
    · exact alpha_part_56_39
    · exact alpha_part_56_40
    · exact alpha_part_56_41
    · exact alpha_part_56_42
    · exact alpha_part_56_43
    · exact alpha_part_56_44
    · exact alpha_part_56_45
    · exact alpha_part_56_46
    · exact alpha_part_56_47
    · exact alpha_part_56_48
    · exact alpha_part_56_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
