module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized25 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219171764765886835564806 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r492 col / rDen col % 65536) + 1223016025085431074417382 * (r985 col / rDen col % 65536))) + (1190481242730995978120736 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r502 col / rDen col % 65536) + 1080359165483036586603776 * (r995 col / rDen col % 65536))) + (1028042134147644514756936 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r512 col / rDen col % 65536) + 1152223370904300872674336 * (r1005 col / rDen col % 65536))) + (1230536738846190547550566 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r522 col / rDen col % 65536) + 1161620913134383604687746 * (r1015 col / rDen col % 65536))) + (1268043037450352652902476 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r532 col / rDen col % 65536) + 1175132307924658853954176 * (r1025 col / rDen col % 65536))) + (1332038012355942119154140 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r542 col / rDen col % 65536) + 1074661884142527712717033 * (r1035 col / rDen col % 65536))) + (1119074971779369433305374 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r552 col / rDen col % 65536) + 1293734346012131402439609 * (r1045 col / rDen col % 65536))) + (1202696646737048534852986 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r562 col / rDen col % 65536) + 1241710761568349621806816 * (r1055 col / rDen col % 65536))) + (1210443825385093582947088 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r572 col / rDen col % 65536) + 1184875501916802402956128 * (r1065 col / rDen col % 65536))) + (1176366491743788285262033 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r582 col / rDen col % 65536) + 1246594651583296023841288 * (r1075 col / rDen col % 65536))) + (1182623404983988398813346 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r592 col / rDen col % 65536) + 1243186273785530961745636 * (r1085 col / rDen col % 65536))) + (1213491804847551623627776 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r602 col / rDen col % 65536) + 1192392703717517198857648 * (r1095 col / rDen col % 65536))) + (1017564927551025845789321 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r612 col / rDen col % 65536) + 1003740177361544162700589 * (r1105 col / rDen col % 65536))) + (1234138835233935922443776 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r622 col / rDen col % 65536) + 1193102594424856167689376 * (r1115 col / rDen col % 65536))) + (1168218171928212429570112 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r632 col / rDen col % 65536) + 1208661143522041505698000 * (r1125 col / rDen col % 65536))) + (1305626864210784687045562 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r642 col / rDen col % 65536) + 1156481741738244698008936 * (r1135 col / rDen col % 65536))) + (1338852041318577000357606 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r652 col / rDen col % 65536) + 1154491429034574974638056 * (r1145 col / rDen col % 65536))) + (1077498340197734951057860 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r662 col / rDen col % 65536) + 1355446774171657575392128 * (r1155 col / rDen col % 65536))) + (1037536231554212504263930 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r672 col / rDen col % 65536) + 877737431937308800867342 * (r1165 col / rDen col % 65536))) + (1147516039684559835702316 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r682 col / rDen col % 65536) + 1203525957636158396885320 * (r1175 col / rDen col % 65536))) + (1187295878323479466746282 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r692 col / rDen col % 65536) + 1248166178208035966293573 * (r1185 col / rDen col % 65536))) + (1290282759807708781881616 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r702 col / rDen col % 65536) + 1282246469324583770260876 * (r1195 col / rDen col % 65536))) + (1115938735227405996122010 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r712 col / rDen col % 65536) + 1035484815584355077876729 * (r1205 col / rDen col % 65536))) + (1066658525036477650814032 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r722 col / rDen col % 65536) + 1258043140979804889743516 * (r1215 col / rDen col % 65536))) + (1322494596978323388575021 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r732 col / rDen col % 65536) + 1315436487709141687925712 * (r1225 col / rDen col % 65536))) + (1250008183762075504134419 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r742 col / rDen col % 65536) + 1120003540565639122384207 * (r1235 col / rDen col % 65536))) + (1198044825130218733892484 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r752 col / rDen col % 65536) + 1206188448448811267583040 * (r1245 col / rDen col % 65536))) + (1078034076656942662249726 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r762 col / rDen col % 65536) + 1186758986019927703919626 * (r1255 col / rDen col % 65536))) + (1130622311582860990720306 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r772 col / rDen col % 65536) + 1228621545155806749161890 * (r1265 col / rDen col % 65536))) + (1203012668317095913509266 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r782 col / rDen col % 65536) + 1218068055664088311970981 * (r1275 col / rDen col % 65536))) + (1180455550098794456459596 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r792 col / rDen col % 65536) + 1244851232020941753343269 * (r1285 col / rDen col % 65536))) + (1314855091758453919543867 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r802 col / rDen col % 65536) + 1092014949601801088826197 * (r1295 col / rDen col % 65536))) + (1263327842884295963068448 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r812 col / rDen col % 65536) + 1067693247538635573236786 * (r1305 col / rDen col % 65536))) + (1188954354187375121991984 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r822 col / rDen col % 65536) + 1291703030724972523658352 * (r1315 col / rDen col % 65536))) + (1209847330933993583640626 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r832 col / rDen col % 65536) + 1208893599380146828868855 * (r1325 col / rDen col % 65536))) + (1253223203748239253889912 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r842 col / rDen col % 65536) + 1179967506823318256066668 * (r1335 col / rDen col % 65536))) + (1184611551850084311226048 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r852 col / rDen col % 65536) + 1266781710221659313774192 * (r1345 col / rDen col % 65536))) + (1338410084719369361958832 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r862 col / rDen col % 65536) + 1442993787041773837630576 * (r1355 col / rDen col % 65536))) + (1205397057666388388834035 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r872 col / rDen col % 65536) + 1210687928528192364728635 * (r1365 col / rDen col % 65536))) + (1206588138442023064530528 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r882 col / rDen col % 65536) + 1184250069434988305033264 * (r1375 col / rDen col % 65536))) + (1158586944419890644711712 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r892 col / rDen col % 65536) + 1183221836109632922367737 * (r1385 col / rDen col % 65536))) + (1143309236321055967251688 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r902 col / rDen col % 65536) + 1236922506887985129601096 * (r1395 col / rDen col % 65536))) + (1316502377830695797879488 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r912 col / rDen col % 65536) + 1333654449450829124432512 * (r1405 col / rDen col % 65536))) + (1399843984171110356640251 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r922 col / rDen col % 65536) + 1160325779298029661189426 * (r1415 col / rDen col % 65536))) + (1241430808902026518594480 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r932 col / rDen col % 65536) + 1192512987516415499729680 * (r1425 col / rDen col % 65536))) + (1196828107170118818329344 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r942 col / rDen col % 65536) + 1216635194016371333100544 * (r1435 col / rDen col % 65536))) + (1209274230794699803565967 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r952 col / rDen col % 65536) + 1222492690297741724397516 * (r1445 col / rDen col % 65536))) + (1216435972774758869083510 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r962 col / rDen col % 65536) + 1203224391055427913084135 * (r1455 col / rDen col % 65536))) + (1175883922077190199657576 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r972 col / rDen col % 65536) + 1174491709832609854294676 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 175714618119378888815162974 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_25 (col : Nat) : specialized25 col = jrNat 25 col := by
  rfl

def alphaSpecial25 (b : Nat) : Nat :=
  sumNat (fun j => (specialized25 (20*b+j) - if 25 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_25 (b : Nat) : alphaPart 25 b = alphaSpecial25 b := by
  unfold alphaPart alphaSpecial25
  simp only [specialized_correct_25]

theorem alpha_part_25_0 : alphaPart 25 0 = 7602635947245809690928090 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_1 : alphaPart 25 1 = 4486910493220834192654471 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_2 : alphaPart 25 2 = 5537145147274671016091623 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_3 : alphaPart 25 3 = 5122664019347841339984125 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_4 : alphaPart 25 4 = 5696924898404315365023337 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_5 : alphaPart 25 5 = 5656699258187947014435445 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_6 : alphaPart 25 6 = 4707743003113296374219616 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_7 : alphaPart 25 7 = 5927716905351025817719015 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_8 : alphaPart 25 8 = 4976809549685944363812786 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_9 : alphaPart 25 9 = 4533082661913387921870723 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_10 : alphaPart 25 10 = 5646753986663621660478764 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_11 : alphaPart 25 11 = 5790178406700538271161488 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_12 : alphaPart 25 12 = 5337612391022917227935318 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_13 : alphaPart 25 13 = 5055537580754083216805732 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_14 : alphaPart 25 14 = 5886740529011149654812382 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_15 : alphaPart 25 15 = 4987316146600979271133782 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_16 : alphaPart 25 16 = 4290825668262776500718841 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_17 : alphaPart 25 17 = 6167069115240520126827093 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_18 : alphaPart 25 18 = 4963050155247738636771959 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_19 : alphaPart 25 19 = 5643597665151284823369941 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_20 : alphaPart 25 20 = 6110018897296020267166431 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_21 : alphaPart 25 21 = 4957777030321688438333397 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_22 : alphaPart 25 22 = 3457764526243087778436075 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_23 : alphaPart 25 23 = 3641245542597021197092449 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_24 : alphaPart 25 24 = 5787470244299446518321313 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_25 : alphaPart 25 25 = 5160527309307438100489430 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_26 : alphaPart 25 26 = 5755407492942822322523916 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_27 : alphaPart 25 27 = 4191202303791260125819695 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_28 : alphaPart 25 28 = 4202199868076449337990654 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_29 : alphaPart 25 29 = 3990204250140099532134383 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_30 : alphaPart 25 30 = 4033595332247566127449010 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_31 : alphaPart 25 31 = 5639951497511849210265760 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_32 : alphaPart 25 32 = 5813180134191183356981581 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_33 : alphaPart 25 33 = 5083225990041308451597805 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_34 : alphaPart 25 34 = 6726532496415648591001184 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_35 : alphaPart 25 35 = 4082115101415858641155253 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_36 : alphaPart 25 36 = 5888403293810757885185637 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_37 : alphaPart 25 37 = 4414564399206667427815944 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_38 : alphaPart 25 38 = 5115261403875455423910420 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_39 : alphaPart 25 39 = 4522823729665021129170954 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_40 : alphaPart 25 40 = 4213816625853315444245839 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_41 : alphaPart 25 41 = 5182252640793401667988894 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_42 : alphaPart 25 42 = 4381787092993113725143757 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_43 : alphaPart 25 43 = 5923671142460289745744753 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_44 : alphaPart 25 44 = 6074520330799236682650209 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_45 : alphaPart 25 45 = 6713479728321850543510366 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_46 : alphaPart 25 46 = 4304271876818253450052130 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_47 : alphaPart 25 47 = 4182126945513075334670696 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_48 : alphaPart 25 48 = 6158138882992959693060328 := by
  rw [alpha_special_eq_25]
  decide +kernel
theorem alpha_part_25_49 : alphaPart 25 49 = 6338694337790108528085187 := by
  rw [alpha_special_eq_25]
  decide +kernel

def alphaValues25 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7602635947245809690928090 else (if b < 2 then 4486910493220834192654471 else 5537145147274671016091623)) else (if b < 4 then 5122664019347841339984125 else (if b < 5 then 5696924898404315365023337 else 5656699258187947014435445))) else (if b < 9 then (if b < 7 then 4707743003113296374219616 else (if b < 8 then 5927716905351025817719015 else 4976809549685944363812786)) else (if b < 10 then 4533082661913387921870723 else (if b < 11 then 5646753986663621660478764 else 5790178406700538271161488)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5337612391022917227935318 else (if b < 14 then 5055537580754083216805732 else 5886740529011149654812382)) else (if b < 16 then 4987316146600979271133782 else (if b < 17 then 4290825668262776500718841 else 6167069115240520126827093))) else (if b < 21 then (if b < 19 then 4963050155247738636771959 else (if b < 20 then 5643597665151284823369941 else 6110018897296020267166431)) else (if b < 23 then (if b < 22 then 4957777030321688438333397 else 3457764526243087778436075) else (if b < 24 then 3641245542597021197092449 else 5787470244299446518321313))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5160527309307438100489430 else (if b < 27 then 5755407492942822322523916 else 4191202303791260125819695)) else (if b < 29 then 4202199868076449337990654 else (if b < 30 then 3990204250140099532134383 else 4033595332247566127449010))) else (if b < 34 then (if b < 32 then 5639951497511849210265760 else (if b < 33 then 5813180134191183356981581 else 5083225990041308451597805)) else (if b < 35 then 6726532496415648591001184 else (if b < 36 then 4082115101415858641155253 else 5888403293810757885185637)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4414564399206667427815944 else (if b < 39 then 5115261403875455423910420 else 4522823729665021129170954)) else (if b < 41 then 4213816625853315444245839 else (if b < 42 then 5182252640793401667988894 else 4381787092993113725143757))) else (if b < 46 then (if b < 44 then 5923671142460289745744753 else (if b < 45 then 6074520330799236682650209 else 6713479728321850543510366)) else (if b < 48 then (if b < 47 then 4304271876818253450052130 else 4182126945513075334670696) else (if b < 49 then 6158138882992959693060328 else 6338694337790108528085187))))))

theorem alpha_row_25 : alphaRow 25 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 25 380000000000000000000000000 alphaValues25
  · intro b
    fin_cases b
    · exact alpha_part_25_0
    · exact alpha_part_25_1
    · exact alpha_part_25_2
    · exact alpha_part_25_3
    · exact alpha_part_25_4
    · exact alpha_part_25_5
    · exact alpha_part_25_6
    · exact alpha_part_25_7
    · exact alpha_part_25_8
    · exact alpha_part_25_9
    · exact alpha_part_25_10
    · exact alpha_part_25_11
    · exact alpha_part_25_12
    · exact alpha_part_25_13
    · exact alpha_part_25_14
    · exact alpha_part_25_15
    · exact alpha_part_25_16
    · exact alpha_part_25_17
    · exact alpha_part_25_18
    · exact alpha_part_25_19
    · exact alpha_part_25_20
    · exact alpha_part_25_21
    · exact alpha_part_25_22
    · exact alpha_part_25_23
    · exact alpha_part_25_24
    · exact alpha_part_25_25
    · exact alpha_part_25_26
    · exact alpha_part_25_27
    · exact alpha_part_25_28
    · exact alpha_part_25_29
    · exact alpha_part_25_30
    · exact alpha_part_25_31
    · exact alpha_part_25_32
    · exact alpha_part_25_33
    · exact alpha_part_25_34
    · exact alpha_part_25_35
    · exact alpha_part_25_36
    · exact alpha_part_25_37
    · exact alpha_part_25_38
    · exact alpha_part_25_39
    · exact alpha_part_25_40
    · exact alpha_part_25_41
    · exact alpha_part_25_42
    · exact alpha_part_25_43
    · exact alpha_part_25_44
    · exact alpha_part_25_45
    · exact alpha_part_25_46
    · exact alpha_part_25_47
    · exact alpha_part_25_48
    · exact alpha_part_25_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
