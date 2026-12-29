module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized24 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224538641379619907146950 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r492 col / rDen col % 65536) + 1223016025085431074417382 * (r984 col / rDen col % 65536))) + (1537582445330622257180496 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r502 col / rDen col % 65536) + 1080359165483036586603776 * (r994 col / rDen col % 65536))) + (1273340017525943372323396 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r512 col / rDen col % 65536) + 1152223370904300872674336 * (r1004 col / rDen col % 65536))) + (1196990462121188264932516 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r522 col / rDen col % 65536) + 1161620913134383604687746 * (r1014 col / rDen col % 65536))) + (1232390783133150401113276 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r532 col / rDen col % 65536) + 1175132307924658853954176 * (r1024 col / rDen col % 65536))) + (1274883418196443490754559 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r542 col / rDen col % 65536) + 1074661884142527712717033 * (r1034 col / rDen col % 65536))) + (1098174760440878200487475 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r552 col / rDen col % 65536) + 1293734346012131402439609 * (r1044 col / rDen col % 65536))) + (1163798910715551755858536 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r562 col / rDen col % 65536) + 1241710761568349621806816 * (r1054 col / rDen col % 65536))) + (1179626914065454614425584 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r572 col / rDen col % 65536) + 1184875501916802402956128 * (r1064 col / rDen col % 65536))) + (1222947615861664661805340 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r582 col / rDen col % 65536) + 1246594651583296023841288 * (r1074 col / rDen col % 65536))) + (1001655309707041116037576 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r592 col / rDen col % 65536) + 1243186273785530961745636 * (r1084 col / rDen col % 65536))) + (1210343823888846798365152 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r602 col / rDen col % 65536) + 1192392703717517198857648 * (r1094 col / rDen col % 65536))) + (1316000921909281951229332 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r612 col / rDen col % 65536) + 1003740177361544162700589 * (r1104 col / rDen col % 65536))) + (1217304610705215850758576 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r622 col / rDen col % 65536) + 1193102594424856167689376 * (r1114 col / rDen col % 65536))) + (1158724550361548239908376 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r632 col / rDen col % 65536) + 1208661143522041505698000 * (r1124 col / rDen col % 65536))) + (1074110338088565457422250 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r642 col / rDen col % 65536) + 1156481741738244698008936 * (r1134 col / rDen col % 65536))) + (1249377542129722715302456 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r652 col / rDen col % 65536) + 1154491429034574974638056 * (r1144 col / rDen col % 65536))) + (1269129793315003182838034 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r662 col / rDen col % 65536) + 1355446774171657575392128 * (r1154 col / rDen col % 65536))) + (1323094163103400556103911 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r672 col / rDen col % 65536) + 877737431937308800867342 * (r1164 col / rDen col % 65536))) + (1102209979774492675172164 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r682 col / rDen col % 65536) + 1203525957636158396885320 * (r1174 col / rDen col % 65536))) + (1234325700940835041562437 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r692 col / rDen col % 65536) + 1248166178208035966293573 * (r1184 col / rDen col % 65536))) + (1181160505156002162531826 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r702 col / rDen col % 65536) + 1282246469324583770260876 * (r1194 col / rDen col % 65536))) + (1019655983416126591080900 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r712 col / rDen col % 65536) + 1035484815584355077876729 * (r1204 col / rDen col % 65536))) + (1147128202921877865671478 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r722 col / rDen col % 65536) + 1258043140979804889743516 * (r1214 col / rDen col % 65536))) + (1272212800662591463117110 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r732 col / rDen col % 65536) + 1315436487709141687925712 * (r1224 col / rDen col % 65536))) + (1304855212302921558815161 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r742 col / rDen col % 65536) + 1120003540565639122384207 * (r1234 col / rDen col % 65536))) + (1214203733442703427846884 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r752 col / rDen col % 65536) + 1206188448448811267583040 * (r1244 col / rDen col % 65536))) + (817589940425079720533986 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r762 col / rDen col % 65536) + 1186758986019927703919626 * (r1254 col / rDen col % 65536))) + (852873490847381522379214 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r772 col / rDen col % 65536) + 1228621545155806749161890 * (r1264 col / rDen col % 65536))) + (1215499670482309264344706 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r782 col / rDen col % 65536) + 1218068055664088311970981 * (r1274 col / rDen col % 65536))) + (1117338148173872112149286 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r792 col / rDen col % 65536) + 1244851232020941753343269 * (r1284 col / rDen col % 65536))) + (1269333431781908891843869 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r802 col / rDen col % 65536) + 1092014949601801088826197 * (r1294 col / rDen col % 65536))) + (1356575230906096999893300 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r812 col / rDen col % 65536) + 1067693247538635573236786 * (r1304 col / rDen col % 65536))) + (1238601165567487489769464 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r822 col / rDen col % 65536) + 1291703030724972523658352 * (r1314 col / rDen col % 65536))) + (1209000904178160361631119 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r832 col / rDen col % 65536) + 1208893599380146828868855 * (r1324 col / rDen col % 65536))) + (1323382176283709077031218 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r842 col / rDen col % 65536) + 1179967506823318256066668 * (r1334 col / rDen col % 65536))) + (1302542216060559364397776 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r852 col / rDen col % 65536) + 1266781710221659313774192 * (r1344 col / rDen col % 65536))) + (1114225910426783950292992 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r862 col / rDen col % 65536) + 1442993787041773837630576 * (r1354 col / rDen col % 65536))) + (1214086064614802783710225 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r872 col / rDen col % 65536) + 1210687928528192364728635 * (r1364 col / rDen col % 65536))) + (1238226104197905877060264 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r882 col / rDen col % 65536) + 1184250069434988305033264 * (r1374 col / rDen col % 65536))) + (1156096353726476228642721 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r892 col / rDen col % 65536) + 1183221836109632922367737 * (r1384 col / rDen col % 65536))) + (1210001334605512356757922 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r902 col / rDen col % 65536) + 1236922506887985129601096 * (r1394 col / rDen col % 65536))) + (1174794141879727225507456 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r912 col / rDen col % 65536) + 1333654449450829124432512 * (r1404 col / rDen col % 65536))) + (1034107926576262627075476 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r922 col / rDen col % 65536) + 1160325779298029661189426 * (r1414 col / rDen col % 65536))) + (1222397691446762831620624 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r932 col / rDen col % 65536) + 1192512987516415499729680 * (r1424 col / rDen col % 65536))) + (1215165827958887278088704 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r942 col / rDen col % 65536) + 1216635194016371333100544 * (r1434 col / rDen col % 65536))) + (1206951305021978127755785 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r952 col / rDen col % 65536) + 1222492690297741724397516 * (r1444 col / rDen col % 65536))) + (1215604032775030982193503 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r962 col / rDen col % 65536) + 1203224391055427913084135 * (r1454 col / rDen col % 65536))) + (1244477011399720743267536 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r972 col / rDen col % 65536) + 1174491709832609854294676 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 176079687470102070441454414 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_24 (col : Nat) : specialized24 col = jrNat 24 col := by
  rfl

def alphaSpecial24 (b : Nat) : Nat :=
  sumNat (fun j => (specialized24 (20*b+j) - if 24 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_24 (b : Nat) : alphaPart 24 b = alphaSpecial24 b := by
  unfold alphaPart alphaSpecial24
  simp only [specialized_correct_24]

theorem alpha_part_24_0 : alphaPart 24 0 = 6055162539465604246117478 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_1 : alphaPart 24 1 = 5727406778625246162455699 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_2 : alphaPart 24 2 = 4229474756904630154804789 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_3 : alphaPart 24 3 = 6508608241823106080555347 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_4 : alphaPart 24 4 = 4499020863527935756419405 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_5 : alphaPart 24 5 = 6745476015064443928282634 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_6 : alphaPart 24 6 = 6696193324144847145067525 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_7 : alphaPart 24 7 = 5354705947229471005158329 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_8 : alphaPart 24 8 = 5140329226390822578066110 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_9 : alphaPart 24 9 = 6212391929944667561976023 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_10 : alphaPart 24 10 = 5291682109137724631198496 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_11 : alphaPart 24 11 = 5330615374953228367057392 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_12 : alphaPart 24 12 = 6481250647299153165908548 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_13 : alphaPart 24 13 = 5971102087754976171161547 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_14 : alphaPart 24 14 = 4031866394646633282164475 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_15 : alphaPart 24 15 = 5982182862254420003802920 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_16 : alphaPart 24 16 = 5566852264727216003368383 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_17 : alphaPart 24 17 = 4716162163032275043681479 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_18 : alphaPart 24 18 = 6613747543786983559063567 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_19 : alphaPart 24 19 = 6531915503256950548498831 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_20 : alphaPart 24 20 = 5572848864551560237428881 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_21 : alphaPart 24 21 = 4226038959069191655475562 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_22 : alphaPart 24 22 = 5090951199599642653778693 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_23 : alphaPart 24 23 = 7124545805045450419493752 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_24 : alphaPart 24 24 = 5069714573267670440197843 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_25 : alphaPart 24 25 = 5994244638380755711411049 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_26 : alphaPart 24 26 = 4553533409027502994693347 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_27 : alphaPart 24 27 = 5313926239850953703710602 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_28 : alphaPart 24 28 = 6603362673848899009517920 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_29 : alphaPart 24 29 = 7874941355300183160396438 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_30 : alphaPart 24 30 = 3620436447226656684739006 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_31 : alphaPart 24 31 = 4680523860842034647523598 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_32 : alphaPart 24 32 = 5654108230804859086037960 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_33 : alphaPart 24 33 = 5765700552221386587123499 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_34 : alphaPart 24 34 = 4032758290623076315980643 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_35 : alphaPart 24 35 = 5333715406053408721075468 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_36 : alphaPart 24 36 = 5531083520116997808050053 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_37 : alphaPart 24 37 = 7726275810164334732999728 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_38 : alphaPart 24 38 = 4763102515427863567685217 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_39 : alphaPart 24 39 = 6058268018130224544927543 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_40 : alphaPart 24 40 = 5424525096033256470851200 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_41 : alphaPart 24 41 = 7472133650271220516569997 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_42 : alphaPart 24 42 = 4970133288381267845895131 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_43 : alphaPart 24 43 = 4947060183056330978384869 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_44 : alphaPart 24 44 = 5901207836067017625113257 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_45 : alphaPart 24 45 = 4735284408066031357509527 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_46 : alphaPart 24 46 = 4633143863642813433405821 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_47 : alphaPart 24 47 = 5824101819618993010155778 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_48 : alphaPart 24 48 = 5948007729179844429704895 := by
  rw [alpha_special_eq_24]
  decide +kernel
theorem alpha_part_24_49 : alphaPart 24 49 = 5994061955446601616447391 := by
  rw [alpha_special_eq_24]
  decide +kernel

def alphaValues24 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6055162539465604246117478 else (if b < 2 then 5727406778625246162455699 else 4229474756904630154804789)) else (if b < 4 then 6508608241823106080555347 else (if b < 5 then 4499020863527935756419405 else 6745476015064443928282634))) else (if b < 9 then (if b < 7 then 6696193324144847145067525 else (if b < 8 then 5354705947229471005158329 else 5140329226390822578066110)) else (if b < 10 then 6212391929944667561976023 else (if b < 11 then 5291682109137724631198496 else 5330615374953228367057392)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6481250647299153165908548 else (if b < 14 then 5971102087754976171161547 else 4031866394646633282164475)) else (if b < 16 then 5982182862254420003802920 else (if b < 17 then 5566852264727216003368383 else 4716162163032275043681479))) else (if b < 21 then (if b < 19 then 6613747543786983559063567 else (if b < 20 then 6531915503256950548498831 else 5572848864551560237428881)) else (if b < 23 then (if b < 22 then 4226038959069191655475562 else 5090951199599642653778693) else (if b < 24 then 7124545805045450419493752 else 5069714573267670440197843))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5994244638380755711411049 else (if b < 27 then 4553533409027502994693347 else 5313926239850953703710602)) else (if b < 29 then 6603362673848899009517920 else (if b < 30 then 7874941355300183160396438 else 3620436447226656684739006))) else (if b < 34 then (if b < 32 then 4680523860842034647523598 else (if b < 33 then 5654108230804859086037960 else 5765700552221386587123499)) else (if b < 35 then 4032758290623076315980643 else (if b < 36 then 5333715406053408721075468 else 5531083520116997808050053)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7726275810164334732999728 else (if b < 39 then 4763102515427863567685217 else 6058268018130224544927543)) else (if b < 41 then 5424525096033256470851200 else (if b < 42 then 7472133650271220516569997 else 4970133288381267845895131))) else (if b < 46 then (if b < 44 then 4947060183056330978384869 else (if b < 45 then 5901207836067017625113257 else 4735284408066031357509527)) else (if b < 48 then (if b < 47 then 4633143863642813433405821 else 5824101819618993010155778) else (if b < 49 then 5948007729179844429704895 else 5994061955446601616447391))))))

theorem alpha_row_24 : alphaRow 24 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 24 380000000000000000000000000 alphaValues24
  · intro b
    fin_cases b
    · exact alpha_part_24_0
    · exact alpha_part_24_1
    · exact alpha_part_24_2
    · exact alpha_part_24_3
    · exact alpha_part_24_4
    · exact alpha_part_24_5
    · exact alpha_part_24_6
    · exact alpha_part_24_7
    · exact alpha_part_24_8
    · exact alpha_part_24_9
    · exact alpha_part_24_10
    · exact alpha_part_24_11
    · exact alpha_part_24_12
    · exact alpha_part_24_13
    · exact alpha_part_24_14
    · exact alpha_part_24_15
    · exact alpha_part_24_16
    · exact alpha_part_24_17
    · exact alpha_part_24_18
    · exact alpha_part_24_19
    · exact alpha_part_24_20
    · exact alpha_part_24_21
    · exact alpha_part_24_22
    · exact alpha_part_24_23
    · exact alpha_part_24_24
    · exact alpha_part_24_25
    · exact alpha_part_24_26
    · exact alpha_part_24_27
    · exact alpha_part_24_28
    · exact alpha_part_24_29
    · exact alpha_part_24_30
    · exact alpha_part_24_31
    · exact alpha_part_24_32
    · exact alpha_part_24_33
    · exact alpha_part_24_34
    · exact alpha_part_24_35
    · exact alpha_part_24_36
    · exact alpha_part_24_37
    · exact alpha_part_24_38
    · exact alpha_part_24_39
    · exact alpha_part_24_40
    · exact alpha_part_24_41
    · exact alpha_part_24_42
    · exact alpha_part_24_43
    · exact alpha_part_24_44
    · exact alpha_part_24_45
    · exact alpha_part_24_46
    · exact alpha_part_24_47
    · exact alpha_part_24_48
    · exact alpha_part_24_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
