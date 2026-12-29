module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized75 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1238386661940209534669686 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r497 col / rDen col % 65536) + 1249440317358097092042838 * (r985 col / rDen col % 65536))) + (1215057751387928907034872 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r507 col / rDen col % 65536) + 1251668028147257712326336 * (r995 col / rDen col % 65536))) + (1396229110800625552261174 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r517 col / rDen col % 65536) + 1267640651935359044369944 * (r1005 col / rDen col % 65536))) + (1078458899033761284248038 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r527 col / rDen col % 65536) + 1494509482702415330996482 * (r1015 col / rDen col % 65536))) + (1397503755003788717589260 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r537 col / rDen col % 65536) + 1101127941139483551410816 * (r1025 col / rDen col % 65536))) + (1152865586703273056407980 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r547 col / rDen col % 65536) + 1270064097851432069806453 * (r1035 col / rDen col % 65536))) + (1175302171310703591418284 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r557 col / rDen col % 65536) + 1240662549244516706585594 * (r1045 col / rDen col % 65536))) + (1206823194160821702591808 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r567 col / rDen col % 65536) + 1219992209135073286749184 * (r1055 col / rDen col % 65536))) + (1212185922112162692641202 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r577 col / rDen col % 65536) + 1157274829665379851031372 * (r1065 col / rDen col % 65536))) + (1324488109170798512476990 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r587 col / rDen col % 65536) + 1075228450784596812342000 * (r1075 col / rDen col % 65536))) + (1217177942084364021475921 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r597 col / rDen col % 65536) + 1198176940941046651055986 * (r1085 col / rDen col % 65536))) + (1198227630150110589586176 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r607 col / rDen col % 65536) + 1247663221792546424938276 * (r1095 col / rDen col % 65536))) + (895529716417869405070821 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r617 col / rDen col % 65536) + 872888607305500845341689 * (r1105 col / rDen col % 65536))) + (1281371011079853454967232 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r627 col / rDen col % 65536) + 1163460548986998310135268 * (r1115 col / rDen col % 65536))) + (1175298237824903567337688 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r637 col / rDen col % 65536) + 1208707177235196213702334 * (r1125 col / rDen col % 65536))) + (1122322937162474998747832 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r647 col / rDen col % 65536) + 1255893340292484502567136 * (r1135 col / rDen col % 65536))) + (1455511459875153812248906 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r657 col / rDen col % 65536) + 1105615349431332185088856 * (r1145 col / rDen col % 65536))) + (864509269691359941336688 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r667 col / rDen col % 65536) + 1592896066049325354598912 * (r1155 col / rDen col % 65536))) + (1302638738247380538378802 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r677 col / rDen col % 65536) + 1390014010430375187487030 * (r1165 col / rDen col % 65536))) + (1247184435138962433203121 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r687 col / rDen col % 65536) + 1212289961996413244026198 * (r1175 col / rDen col % 65536))) + (1149777874233655502954482 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r697 col / rDen col % 65536) + 1316230160184537263954473 * (r1185 col / rDen col % 65536))) + (1222115604721011435410520 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r707 col / rDen col % 65536) + 1220812741753533461058146 * (r1195 col / rDen col % 65536))) + (1158920677664160509869822 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r717 col / rDen col % 65536) + 1115655425304283821189283 * (r1205 col / rDen col % 65536))) + (1127889794961025116534856 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r727 col / rDen col % 65536) + 1236903243919137153065126 * (r1215 col / rDen col % 65536))) + (1307963114132601217163611 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r737 col / rDen col % 65536) + 1301808112179965609366704 * (r1225 col / rDen col % 65536))) + (1210803080760896549528317 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r747 col / rDen col % 65536) + 1204862510626444014799873 * (r1235 col / rDen col % 65536))) + (1070346719068972809751465 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r757 col / rDen col % 65536) + 1174062973708204285644688 * (r1245 col / rDen col % 65536))) + (1256593055652872816943276 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r767 col / rDen col % 65536) + 1216998381453160746983076 * (r1255 col / rDen col % 65536))) + (1221049989984102997101241 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r777 col / rDen col % 65536) + 1205876220203134689960433 * (r1265 col / rDen col % 65536))) + (1278509442371216029408534 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r787 col / rDen col % 65536) + 1101343606272208738134367 * (r1275 col / rDen col % 65536))) + (1242352121994946566707056 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r797 col / rDen col % 65536) + 1166746601832264519415428 * (r1285 col / rDen col % 65536))) + (1136879765600331890594848 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r807 col / rDen col % 65536) + 1288440826990177599562208 * (r1295 col / rDen col % 65536))) + (1225482042846878433553760 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r817 col / rDen col % 65536) + 1165944366896148229823846 * (r1305 col / rDen col % 65536))) + (1120161800960173392003568 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r827 col / rDen col % 65536) + 1576832618338341767844400 * (r1315 col / rDen col % 65536))) + (1379532517261024535690726 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r837 col / rDen col % 65536) + 1202960632115666103807677 * (r1325 col / rDen col % 65536))) + (1184954324026399828686032 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r847 col / rDen col % 65536) + 1224596588462417171804808 * (r1335 col / rDen col % 65536))) + (1221504449423699758854172 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r857 col / rDen col % 65536) + 1178994923185121223820739 * (r1345 col / rDen col % 65536))) + (1084237050126496798635018 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r867 col / rDen col % 65536) + 983526642259214088058226 * (r1355 col / rDen col % 65536))) + (1169535929785425716310206 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r877 col / rDen col % 65536) + 1228595402598801417592206 * (r1365 col / rDen col % 65536))) + (1211236238260688075444704 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r887 col / rDen col % 65536) + 1233313796036998090509808 * (r1375 col / rDen col % 65536))) + (1142368670888489407448608 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r897 col / rDen col % 65536) + 1174940478337573946424033 * (r1385 col / rDen col % 65536))) + (1235309065330383608759248 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r907 col / rDen col % 65536) + 1197668856169041916375696 * (r1395 col / rDen col % 65536))) + (1252773283560677230091645 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r917 col / rDen col % 65536) + 1259764349778405575918758 * (r1405 col / rDen col % 65536))) + (1031495008825267083837931 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r927 col / rDen col % 65536) + 1254092525348482323318226 * (r1415 col / rDen col % 65536))) + (1378678577316641473901836 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r937 col / rDen col % 65536) + 1123212100845550957484836 * (r1425 col / rDen col % 65536))) + (1372863421572187111810513 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r947 col / rDen col % 65536) + 1104455130811962256728188 * (r1435 col / rDen col % 65536))) + (1212169015238643782456791 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r957 col / rDen col % 65536) + 1335213430770284809351276 * (r1445 col / rDen col % 65536))) + (1153682983475547200417968 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r967 col / rDen col % 65536) + 1250864123260249947222968 * (r1455 col / rDen col % 65536))) + (1283298759341228650092986 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r977 col / rDen col % 65536) + 1286432444906214311619701 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177239386727481327750603709 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_75 (col : Nat) : specialized75 col = jrNat 75 col := by
  rfl

def alphaSpecial75 (b : Nat) : Nat :=
  sumNat (fun j => (specialized75 (20*b+j) - if 75 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_75 (b : Nat) : alphaPart 75 b = alphaSpecial75 b := by
  unfold alphaPart alphaSpecial75
  simp only [specialized_correct_75]

theorem alpha_part_75_0 : alphaPart 75 0 = 6384873461126220487466162 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_1 : alphaPart 75 1 = 4375086479188190114313120 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_2 : alphaPart 75 2 = 5186821787025598361900431 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_3 : alphaPart 75 3 = 7611719465901555053718885 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_4 : alphaPart 75 4 = 5791227680281384509457009 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_5 : alphaPart 75 5 = 6233101291957101843997178 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_6 : alphaPart 75 6 = 6381202447508410403995460 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_7 : alphaPart 75 7 = 7529695883662784085496374 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_8 : alphaPart 75 8 = 6080713296593761561533210 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_9 : alphaPart 75 9 = 6937267630326142106674101 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_10 : alphaPart 75 10 = 6483465089319334392004375 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_11 : alphaPart 75 11 = 6307021221820704825085658 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_12 : alphaPart 75 12 = 6412916480561752424390277 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_13 : alphaPart 75 13 = 6275969596721316931493549 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_14 : alphaPart 75 14 = 5740294027675047099932847 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_15 : alphaPart 75 15 = 5824475473034784989458119 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_16 : alphaPart 75 16 = 7699139601182467858337883 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_17 : alphaPart 75 17 = 5936301315168810327906568 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_18 : alphaPart 75 18 = 7980387614568042852351813 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_19 : alphaPart 75 19 = 6489014358730351390559931 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_20 : alphaPart 75 20 = 5880106464346100202065420 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_21 : alphaPart 75 21 = 4816292347068334873857148 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_22 : alphaPart 75 22 = 5893160499237241662687257 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_23 : alphaPart 75 23 = 6823969586035384087486188 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_24 : alphaPart 75 24 = 5512554232324650595071019 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_25 : alphaPart 75 25 = 7438700178258739385245087 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_26 : alphaPart 75 26 = 4971854161023276107868611 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_27 : alphaPart 75 27 = 4110077449228407230175096 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_28 : alphaPart 75 28 = 6717815062384603893757996 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_29 : alphaPart 75 29 = 6185087829289742643266029 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_30 : alphaPart 75 30 = 6824892915947396358252753 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_31 : alphaPart 75 31 = 6093706661532552253793523 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_32 : alphaPart 75 32 = 6008771976028328935472290 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_33 : alphaPart 75 33 = 4635568776499537029468328 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_34 : alphaPart 75 34 = 5641554288683470572984588 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_35 : alphaPart 75 35 = 7333953203453195684819036 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_36 : alphaPart 75 36 = 5128519897161358570399957 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_37 : alphaPart 75 37 = 5564267964748593227568712 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_38 : alphaPart 75 38 = 6523607611652225130865106 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_39 : alphaPart 75 39 = 5087929606227337619162003 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_40 : alphaPart 75 40 = 6938616778446344280043496 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_41 : alphaPart 75 41 = 7954441384805516662045832 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_42 : alphaPart 75 42 = 4552358701415831340413005 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_43 : alphaPart 75 43 = 5377526115677486438679383 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_44 : alphaPart 75 44 = 7329737232960203126011862 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_45 : alphaPart 75 45 = 6363400120089458887445086 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_46 : alphaPart 75 46 = 4237904059352878114416802 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_47 : alphaPart 75 47 = 7263239434543852805665460 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_48 : alphaPart 75 48 = 5395973582501302365760445 := by
  rw [alpha_special_eq_75]
  decide +kernel
theorem alpha_part_75_49 : alphaPart 75 49 = 7289962998839629560579714 := by
  rw [alpha_special_eq_75]
  decide +kernel

def alphaValues75 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6384873461126220487466162 else (if b < 2 then 4375086479188190114313120 else 5186821787025598361900431)) else (if b < 4 then 7611719465901555053718885 else (if b < 5 then 5791227680281384509457009 else 6233101291957101843997178))) else (if b < 9 then (if b < 7 then 6381202447508410403995460 else (if b < 8 then 7529695883662784085496374 else 6080713296593761561533210)) else (if b < 10 then 6937267630326142106674101 else (if b < 11 then 6483465089319334392004375 else 6307021221820704825085658)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6412916480561752424390277 else (if b < 14 then 6275969596721316931493549 else 5740294027675047099932847)) else (if b < 16 then 5824475473034784989458119 else (if b < 17 then 7699139601182467858337883 else 5936301315168810327906568))) else (if b < 21 then (if b < 19 then 7980387614568042852351813 else (if b < 20 then 6489014358730351390559931 else 5880106464346100202065420)) else (if b < 23 then (if b < 22 then 4816292347068334873857148 else 5893160499237241662687257) else (if b < 24 then 6823969586035384087486188 else 5512554232324650595071019))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7438700178258739385245087 else (if b < 27 then 4971854161023276107868611 else 4110077449228407230175096)) else (if b < 29 then 6717815062384603893757996 else (if b < 30 then 6185087829289742643266029 else 6824892915947396358252753))) else (if b < 34 then (if b < 32 then 6093706661532552253793523 else (if b < 33 then 6008771976028328935472290 else 4635568776499537029468328)) else (if b < 35 then 5641554288683470572984588 else (if b < 36 then 7333953203453195684819036 else 5128519897161358570399957)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5564267964748593227568712 else (if b < 39 then 6523607611652225130865106 else 5087929606227337619162003)) else (if b < 41 then 6938616778446344280043496 else (if b < 42 then 7954441384805516662045832 else 4552358701415831340413005))) else (if b < 46 then (if b < 44 then 5377526115677486438679383 else (if b < 45 then 7329737232960203126011862 else 6363400120089458887445086)) else (if b < 48 then (if b < 47 then 4237904059352878114416802 else 7263239434543852805665460) else (if b < 49 then 5395973582501302365760445 else 7289962998839629560579714))))))

theorem alpha_row_75 : alphaRow 75 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 75 380000000000000000000000000 alphaValues75
  · intro b
    fin_cases b
    · exact alpha_part_75_0
    · exact alpha_part_75_1
    · exact alpha_part_75_2
    · exact alpha_part_75_3
    · exact alpha_part_75_4
    · exact alpha_part_75_5
    · exact alpha_part_75_6
    · exact alpha_part_75_7
    · exact alpha_part_75_8
    · exact alpha_part_75_9
    · exact alpha_part_75_10
    · exact alpha_part_75_11
    · exact alpha_part_75_12
    · exact alpha_part_75_13
    · exact alpha_part_75_14
    · exact alpha_part_75_15
    · exact alpha_part_75_16
    · exact alpha_part_75_17
    · exact alpha_part_75_18
    · exact alpha_part_75_19
    · exact alpha_part_75_20
    · exact alpha_part_75_21
    · exact alpha_part_75_22
    · exact alpha_part_75_23
    · exact alpha_part_75_24
    · exact alpha_part_75_25
    · exact alpha_part_75_26
    · exact alpha_part_75_27
    · exact alpha_part_75_28
    · exact alpha_part_75_29
    · exact alpha_part_75_30
    · exact alpha_part_75_31
    · exact alpha_part_75_32
    · exact alpha_part_75_33
    · exact alpha_part_75_34
    · exact alpha_part_75_35
    · exact alpha_part_75_36
    · exact alpha_part_75_37
    · exact alpha_part_75_38
    · exact alpha_part_75_39
    · exact alpha_part_75_40
    · exact alpha_part_75_41
    · exact alpha_part_75_42
    · exact alpha_part_75_43
    · exact alpha_part_75_44
    · exact alpha_part_75_45
    · exact alpha_part_75_46
    · exact alpha_part_75_47
    · exact alpha_part_75_48
    · exact alpha_part_75_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
