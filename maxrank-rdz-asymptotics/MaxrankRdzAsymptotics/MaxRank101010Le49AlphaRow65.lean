module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized65 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1124374134793553583535576 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r985 col / rDen col % 65536))) + (1210230943562502751205912 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r995 col / rDen col % 65536))) + (1121133664110289251956370 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1005 col / rDen col % 65536))) + (1129868890761855305117914 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1015 col / rDen col % 65536))) + (1072116673722858855849743 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1025 col / rDen col % 65536))) + (1314805127981952963588544 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1035 col / rDen col % 65536))) + (1286657229078029018616534 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1045 col / rDen col % 65536))) + (1204126858831839548909436 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1055 col / rDen col % 65536))) + (1199473012000358062785606 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1065 col / rDen col % 65536))) + (1170060558055296636327727 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1075 col / rDen col % 65536))) + (1236618946812808676155837 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1085 col / rDen col % 65536))) + (1200056464786642299822976 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1095 col / rDen col % 65536))) + (1112706268915257953155531 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1105 col / rDen col % 65536))) + (1013275230012864832927104 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1115 col / rDen col % 65536))) + (1214948586085345340288224 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1125 col / rDen col % 65536))) + (1366401184064554448249968 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1135 col / rDen col % 65536))) + (1374795847758470287238266 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1145 col / rDen col % 65536))) + (1052328399069818407207144 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1155 col / rDen col % 65536))) + (1272018818566918875932752 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1165 col / rDen col % 65536))) + (1284548041969193167173786 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1175 col / rDen col % 65536))) + (1208598376250776113902938 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1185 col / rDen col % 65536))) + (1302779581343527062356336 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1195 col / rDen col % 65536))) + (1244435678973609762261250 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1205 col / rDen col % 65536))) + (1275062047323381334274368 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1215 col / rDen col % 65536))) + (1226633132908476765477321 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1225 col / rDen col % 65536))) + (1217097022878789746131629 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1235 col / rDen col % 65536))) + (1212744040292201860092144 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1245 col / rDen col % 65536))) + (1217276822403353946825676 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1255 col / rDen col % 65536))) + (1266143778250934238289201 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1265 col / rDen col % 65536))) + (1221974974279003993154932 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1275 col / rDen col % 65536))) + (1258034418869215061090416 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1285 col / rDen col % 65536))) + (1328775003201413159690998 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1295 col / rDen col % 65536))) + (1185595510921769747224640 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1305 col / rDen col % 65536))) + (1176650874326738016661422 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1315 col / rDen col % 65536))) + (1413619221727024385418276 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1325 col / rDen col % 65536))) + (1203041872093462196511964 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1335 col / rDen col % 65536))) + (1215941402885477794244104 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1345 col / rDen col % 65536))) + (1170443307532265649486778 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1355 col / rDen col % 65536))) + (1332519899495031506057757 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1365 col / rDen col % 65536))) + (1197112551063150543841376 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1375 col / rDen col % 65536))) + (1291814064610044713591968 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1385 col / rDen col % 65536))) + (1332033858880363426284268 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1395 col / rDen col % 65536))) + (1325569839241537547617984 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1405 col / rDen col % 65536))) + (1353773631396079843131269 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1415 col / rDen col % 65536))) + (1088487988543049687925037 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1425 col / rDen col % 65536))) + (1193996006391800989936360 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1435 col / rDen col % 65536))) + (1207763221293243963237284 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1445 col / rDen col % 65536))) + (1315227421792000798529290 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1455 col / rDen col % 65536))) + (1046957679629905277726966 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177356286049750570948723500 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_65 (col : Nat) : specialized65 col = jrNat 65 col := by
  rfl

def alphaSpecial65 (b : Nat) : Nat :=
  sumNat (fun j => (specialized65 (20*b+j) - if 65 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_65 (b : Nat) : alphaPart 65 b = alphaSpecial65 b := by
  unfold alphaPart alphaSpecial65
  simp only [specialized_correct_65]

theorem alpha_part_65_0 : alphaPart 65 0 = 4478903415864151840746826 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_1 : alphaPart 65 1 = 3635418983981519766058116 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_2 : alphaPart 65 2 = 3160022952742646708752754 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_3 : alphaPart 65 3 = 5845389482498855315694194 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_4 : alphaPart 65 4 = 5782650265266606064453845 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_5 : alphaPart 65 5 = 5292398475048449019890084 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_6 : alphaPart 65 6 = 5372380102701950496373253 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_7 : alphaPart 65 7 = 6637334780249899872375784 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_8 : alphaPart 65 8 = 6493763473849266492165266 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_9 : alphaPart 65 9 = 5974413078357667645305206 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_10 : alphaPart 65 10 = 7100910281587011062634147 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_11 : alphaPart 65 11 = 5444966678781075063987603 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_12 : alphaPart 65 12 = 4959993735189532877033018 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_13 : alphaPart 65 13 = 5201948551587350400050319 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_14 : alphaPart 65 14 = 4561140375180787294693649 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_15 : alphaPart 65 15 = 4042086076861265833958487 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_16 : alphaPart 65 16 = 3691777569621961604797254 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_17 : alphaPart 65 17 = 5146897776584530391877179 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_18 : alphaPart 65 18 = 4307898180402172246938037 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_19 : alphaPart 65 19 = 3938956501173195236032224 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_20 : alphaPart 65 20 = 3737226505849403891138946 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_21 : alphaPart 65 21 = 5131137671862563727299435 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_22 : alphaPart 65 22 = 5773859178458521624411769 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_23 : alphaPart 65 23 = 6249286177920654607915961 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_24 : alphaPart 65 24 = 4539217748865005792528108 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_25 : alphaPart 65 25 = 5732452863493178231819338 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_26 : alphaPart 65 26 = 3794477938148309505396390 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_27 : alphaPart 65 27 = 5793614235873397222159278 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_28 : alphaPart 65 28 = 4941848007378030670141946 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_29 : alphaPart 65 29 = 4510146577179464591213975 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_30 : alphaPart 65 30 = 5192012562418200747395949 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_31 : alphaPart 65 31 = 5660759309757465932119408 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_32 : alphaPart 65 32 = 5603229934302038818156674 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_33 : alphaPart 65 33 = 4443943160356414542706600 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_34 : alphaPart 65 34 = 4849804382946496369302688 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_35 : alphaPart 65 35 = 4810738460352788625535694 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_36 : alphaPart 65 36 = 5582527396628328490151262 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_37 : alphaPart 65 37 = 6742229055146873240273916 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_38 : alphaPart 65 38 = 6182193964442875594697155 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_39 : alphaPart 65 39 = 6369021026372353255078461 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_40 : alphaPart 65 40 = 4854192599916648128054028 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_41 : alphaPart 65 41 = 5544275246547205560026113 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_42 : alphaPart 65 42 = 6487933774752594025261108 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_43 : alphaPart 65 43 = 5577686463268301134596024 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_44 : alphaPart 65 44 = 4172437765874007919508355 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_45 : alphaPart 65 45 = 5438405885494241380523193 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_46 : alphaPart 65 46 = 5809796917842882289278062 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_47 : alphaPart 65 47 = 4286492956198492130090642 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_48 : alphaPart 65 48 = 4880080754329507580511418 := by
  rw [alpha_special_eq_65]
  decide +kernel
theorem alpha_part_65_49 : alphaPart 65 49 = 5913793005590674445766563 := by
  rw [alpha_special_eq_65]
  decide +kernel

def alphaValues65 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4478903415864151840746826 else (if b < 2 then 3635418983981519766058116 else 3160022952742646708752754)) else (if b < 4 then 5845389482498855315694194 else (if b < 5 then 5782650265266606064453845 else 5292398475048449019890084))) else (if b < 9 then (if b < 7 then 5372380102701950496373253 else (if b < 8 then 6637334780249899872375784 else 6493763473849266492165266)) else (if b < 10 then 5974413078357667645305206 else (if b < 11 then 7100910281587011062634147 else 5444966678781075063987603)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4959993735189532877033018 else (if b < 14 then 5201948551587350400050319 else 4561140375180787294693649)) else (if b < 16 then 4042086076861265833958487 else (if b < 17 then 3691777569621961604797254 else 5146897776584530391877179))) else (if b < 21 then (if b < 19 then 4307898180402172246938037 else (if b < 20 then 3938956501173195236032224 else 3737226505849403891138946)) else (if b < 23 then (if b < 22 then 5131137671862563727299435 else 5773859178458521624411769) else (if b < 24 then 6249286177920654607915961 else 4539217748865005792528108))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5732452863493178231819338 else (if b < 27 then 3794477938148309505396390 else 5793614235873397222159278)) else (if b < 29 then 4941848007378030670141946 else (if b < 30 then 4510146577179464591213975 else 5192012562418200747395949))) else (if b < 34 then (if b < 32 then 5660759309757465932119408 else (if b < 33 then 5603229934302038818156674 else 4443943160356414542706600)) else (if b < 35 then 4849804382946496369302688 else (if b < 36 then 4810738460352788625535694 else 5582527396628328490151262)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6742229055146873240273916 else (if b < 39 then 6182193964442875594697155 else 6369021026372353255078461)) else (if b < 41 then 4854192599916648128054028 else (if b < 42 then 5544275246547205560026113 else 6487933774752594025261108))) else (if b < 46 then (if b < 44 then 5577686463268301134596024 else (if b < 45 then 4172437765874007919508355 else 5438405885494241380523193)) else (if b < 48 then (if b < 47 then 5809796917842882289278062 else 4286492956198492130090642) else (if b < 49 then 4880080754329507580511418 else 5913793005590674445766563))))))

theorem alpha_row_65 : alphaRow 65 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 65 380000000000000000000000000 alphaValues65
  · intro b
    fin_cases b
    · exact alpha_part_65_0
    · exact alpha_part_65_1
    · exact alpha_part_65_2
    · exact alpha_part_65_3
    · exact alpha_part_65_4
    · exact alpha_part_65_5
    · exact alpha_part_65_6
    · exact alpha_part_65_7
    · exact alpha_part_65_8
    · exact alpha_part_65_9
    · exact alpha_part_65_10
    · exact alpha_part_65_11
    · exact alpha_part_65_12
    · exact alpha_part_65_13
    · exact alpha_part_65_14
    · exact alpha_part_65_15
    · exact alpha_part_65_16
    · exact alpha_part_65_17
    · exact alpha_part_65_18
    · exact alpha_part_65_19
    · exact alpha_part_65_20
    · exact alpha_part_65_21
    · exact alpha_part_65_22
    · exact alpha_part_65_23
    · exact alpha_part_65_24
    · exact alpha_part_65_25
    · exact alpha_part_65_26
    · exact alpha_part_65_27
    · exact alpha_part_65_28
    · exact alpha_part_65_29
    · exact alpha_part_65_30
    · exact alpha_part_65_31
    · exact alpha_part_65_32
    · exact alpha_part_65_33
    · exact alpha_part_65_34
    · exact alpha_part_65_35
    · exact alpha_part_65_36
    · exact alpha_part_65_37
    · exact alpha_part_65_38
    · exact alpha_part_65_39
    · exact alpha_part_65_40
    · exact alpha_part_65_41
    · exact alpha_part_65_42
    · exact alpha_part_65_43
    · exact alpha_part_65_44
    · exact alpha_part_65_45
    · exact alpha_part_65_46
    · exact alpha_part_65_47
    · exact alpha_part_65_48
    · exact alpha_part_65_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
