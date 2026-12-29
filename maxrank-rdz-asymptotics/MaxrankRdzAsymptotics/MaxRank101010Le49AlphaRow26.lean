module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized26 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207873011304579011664876 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r492 col / rDen col % 65536) + 1223016025085431074417382 * (r986 col / rDen col % 65536))) + (1251752571706760384710036 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r502 col / rDen col % 65536) + 1080359165483036586603776 * (r996 col / rDen col % 65536))) + (1358570570028561064779316 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r512 col / rDen col % 65536) + 1152223370904300872674336 * (r1006 col / rDen col % 65536))) + (1204112187556992483990866 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r522 col / rDen col % 65536) + 1161620913134383604687746 * (r1016 col / rDen col % 65536))) + (1231158120207760274795176 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r532 col / rDen col % 65536) + 1175132307924658853954176 * (r1026 col / rDen col % 65536))) + (1299975739142049010574385 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r542 col / rDen col % 65536) + 1074661884142527712717033 * (r1036 col / rDen col % 65536))) + (1215633100873394430369824 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r552 col / rDen col % 65536) + 1293734346012131402439609 * (r1046 col / rDen col % 65536))) + (1247435702512405398144166 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r562 col / rDen col % 65536) + 1241710761568349621806816 * (r1056 col / rDen col % 65536))) + (1216495922141320336341328 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r572 col / rDen col % 65536) + 1184875501916802402956128 * (r1066 col / rDen col % 65536))) + (1248541843551867026316697 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r582 col / rDen col % 65536) + 1246594651583296023841288 * (r1076 col / rDen col % 65536))) + (1393043537709729824403766 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r592 col / rDen col % 65536) + 1243186273785530961745636 * (r1086 col / rDen col % 65536))) + (1159947632305293278021152 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r602 col / rDen col % 65536) + 1192392703717517198857648 * (r1096 col / rDen col % 65536))) + (1265085166828996477642565 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r612 col / rDen col % 65536) + 1003740177361544162700589 * (r1106 col / rDen col % 65536))) + (1207119756575568542427376 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r622 col / rDen col % 65536) + 1193102594424856167689376 * (r1116 col / rDen col % 65536))) + (995824031844081537676120 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r632 col / rDen col % 65536) + 1208661143522041505698000 * (r1126 col / rDen col % 65536))) + (1080029667266751345039550 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r642 col / rDen col % 65536) + 1156481741738244698008936 * (r1136 col / rDen col % 65536))) + (1299419967180508230383614 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r652 col / rDen col % 65536) + 1154491429034574974638056 * (r1146 col / rDen col % 65536))) + (1338570611517445381626849 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r662 col / rDen col % 65536) + 1355446774171657575392128 * (r1156 col / rDen col % 65536))) + (1091647722534150953226129 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r672 col / rDen col % 65536) + 877737431937308800867342 * (r1166 col / rDen col % 65536))) + (1273712047569621182108284 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r682 col / rDen col % 65536) + 1203525957636158396885320 * (r1176 col / rDen col % 65536))) + (1170552278462383557340033 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r692 col / rDen col % 65536) + 1248166178208035966293573 * (r1186 col / rDen col % 65536))) + (1209554634204238087335946 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r702 col / rDen col % 65536) + 1282246469324583770260876 * (r1196 col / rDen col % 65536))) + (997140061421974757435467 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r712 col / rDen col % 65536) + 1035484815584355077876729 * (r1206 col / rDen col % 65536))) + (985468137425861283521068 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r722 col / rDen col % 65536) + 1258043140979804889743516 * (r1216 col / rDen col % 65536))) + (1200356598810254644488554 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r732 col / rDen col % 65536) + 1315436487709141687925712 * (r1226 col / rDen col % 65536))) + (1185193477639060367223377 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r742 col / rDen col % 65536) + 1120003540565639122384207 * (r1236 col / rDen col % 65536))) + (1209703237338387996846820 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r752 col / rDen col % 65536) + 1206188448448811267583040 * (r1246 col / rDen col % 65536))) + (1313162210227925556369508 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r762 col / rDen col % 65536) + 1186758986019927703919626 * (r1256 col / rDen col % 65536))) + (1480981644988461681118834 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r772 col / rDen col % 65536) + 1228621545155806749161890 * (r1266 col / rDen col % 65536))) + (1210946020098755537031441 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r782 col / rDen col % 65536) + 1218068055664088311970981 * (r1276 col / rDen col % 65536))) + (1239618731138645724841972 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r792 col / rDen col % 65536) + 1244851232020941753343269 * (r1286 col / rDen col % 65536))) + (1238317893143396481027490 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r802 col / rDen col % 65536) + 1092014949601801088826197 * (r1296 col / rDen col % 65536))) + (1344764762062918840352635 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r812 col / rDen col % 65536) + 1067693247538635573236786 * (r1306 col / rDen col % 65536))) + (1149128226096911665209864 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r822 col / rDen col % 65536) + 1291703030724972523658352 * (r1316 col / rDen col % 65536))) + (1210040584792238910920264 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r832 col / rDen col % 65536) + 1208893599380146828868855 * (r1326 col / rDen col % 65536))) + (1199638064078190017206942 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r842 col / rDen col % 65536) + 1179967506823318256066668 * (r1336 col / rDen col % 65536))) + (1320068561909328668426960 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r852 col / rDen col % 65536) + 1266781710221659313774192 * (r1346 col / rDen col % 65536))) + (1323902298106793594475904 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r862 col / rDen col % 65536) + 1442993787041773837630576 * (r1356 col / rDen col % 65536))) + (1206223239494896692458833 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r872 col / rDen col % 65536) + 1210687928528192364728635 * (r1366 col / rDen col % 65536))) + (1192974006504215210153420 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r882 col / rDen col % 65536) + 1184250069434988305033264 * (r1376 col / rDen col % 65536))) + (1231697756101526828561602 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r892 col / rDen col % 65536) + 1183221836109632922367737 * (r1386 col / rDen col % 65536))) + (1087775455948800502700450 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r902 col / rDen col % 65536) + 1236922506887985129601096 * (r1396 col / rDen col % 65536))) + (1217359589646007935147904 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r912 col / rDen col % 65536) + 1333654449450829124432512 * (r1406 col / rDen col % 65536))) + (1023500355441116506771476 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r922 col / rDen col % 65536) + 1160325779298029661189426 * (r1416 col / rDen col % 65536))) + (1216521009034847225019328 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r932 col / rDen col % 65536) + 1192512987516415499729680 * (r1426 col / rDen col % 65536))) + (1212797024649372016966912 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r942 col / rDen col % 65536) + 1216635194016371333100544 * (r1436 col / rDen col % 65536))) + (1192703104857243739916699 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r952 col / rDen col % 65536) + 1222492690297741724397516 * (r1446 col / rDen col % 65536))) + (1206054033479095186794067 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r962 col / rDen col % 65536) + 1203224391055427913084135 * (r1456 col / rDen col % 65536))) + (1230417286806715778182996 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r972 col / rDen col % 65536) + 1174491709832609854294676 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177515380565602130441333771 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_26 (col : Nat) : specialized26 col = jrNat 26 col := by
  rfl

def alphaSpecial26 (b : Nat) : Nat :=
  sumNat (fun j => (specialized26 (20*b+j) - if 26 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_26 (b : Nat) : alphaPart 26 b = alphaSpecial26 b := by
  unfold alphaPart alphaSpecial26
  simp only [specialized_correct_26]

theorem alpha_part_26_0 : alphaPart 26 0 = 3537181120808296938778030 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_1 : alphaPart 26 1 = 5695623063928051289348232 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_2 : alphaPart 26 2 = 5355125660940777879427252 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_3 : alphaPart 26 3 = 5551791565471591295635187 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_4 : alphaPart 26 4 = 5717238530562233660608853 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_5 : alphaPart 26 5 = 5764360793711762880963912 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_6 : alphaPart 26 6 = 5117807908155276981841962 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_7 : alphaPart 26 7 = 3829716290192883785298844 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_8 : alphaPart 26 8 = 5769291592305316644904433 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_9 : alphaPart 26 9 = 4878599635675088545567410 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_10 : alphaPart 26 10 = 6114014748827610642623082 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_11 : alphaPart 26 11 = 6623216361661974920812123 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_12 : alphaPart 26 12 = 5971368770653268561533898 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_13 : alphaPart 26 13 = 5124791731516101038162381 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_14 : alphaPart 26 14 = 5609515924572950235391855 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_15 : alphaPart 26 15 = 6515883635700429596103081 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_16 : alphaPart 26 16 = 5679780764551638225838745 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_17 : alphaPart 26 17 = 5144314079729605468146935 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_18 : alphaPart 26 18 = 5015455057473937805213761 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_19 : alphaPart 26 19 = 5181320889404068897136516 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_20 : alphaPart 26 20 = 5543721932069812006654211 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_21 : alphaPart 26 21 = 6267958642546898973350906 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_22 : alphaPart 26 22 = 4555856852453085580446213 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_23 : alphaPart 26 23 = 4976070904470501869445944 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_24 : alphaPart 26 24 = 5119782081142622428388743 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_25 : alphaPart 26 25 = 5394351576644864718349850 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_26 : alphaPart 26 26 = 5823756606394472681424093 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_27 : alphaPart 26 27 = 5646487615115272132045197 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_28 : alphaPart 26 28 = 6507190563327882869983105 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_29 : alphaPart 26 29 = 4822549609473471427164845 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_30 : alphaPart 26 30 = 5478227851431697299839931 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_31 : alphaPart 26 31 = 6078945923648838099857868 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_32 : alphaPart 26 32 = 4615972823364420706781568 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_33 : alphaPart 26 33 = 5503759248878553876391834 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_34 : alphaPart 26 34 = 4388338087804302860786985 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_35 : alphaPart 26 35 = 4892180689897720991425397 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_36 : alphaPart 26 36 = 3383034017898625808806302 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_37 : alphaPart 26 37 = 5473409261886275781568237 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_38 : alphaPart 26 38 = 5118606114859747498191203 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_39 : alphaPart 26 39 = 4916341489828790440943106 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_40 : alphaPart 26 40 = 4734329880330680333903142 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_41 : alphaPart 26 41 = 6479804900458206970459211 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_42 : alphaPart 26 42 = 6708840529907398807862423 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_43 : alphaPart 26 43 = 4762890935438887139891764 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_44 : alphaPart 26 44 = 5957897047337835041644852 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_45 : alphaPart 26 45 = 4486327943912697831360767 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_46 : alphaPart 26 46 = 6260190350998000239903493 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_47 : alphaPart 26 47 = 7244811507970860429941884 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_48 : alphaPart 26 48 = 6008376296504441211665576 := by
  rw [alpha_special_eq_26]
  decide +kernel
theorem alpha_part_26_49 : alphaPart 26 49 = 7500914298460503834473116 := by
  rw [alpha_special_eq_26]
  decide +kernel

def alphaValues26 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3537181120808296938778030 else (if b < 2 then 5695623063928051289348232 else 5355125660940777879427252)) else (if b < 4 then 5551791565471591295635187 else (if b < 5 then 5717238530562233660608853 else 5764360793711762880963912))) else (if b < 9 then (if b < 7 then 5117807908155276981841962 else (if b < 8 then 3829716290192883785298844 else 5769291592305316644904433)) else (if b < 10 then 4878599635675088545567410 else (if b < 11 then 6114014748827610642623082 else 6623216361661974920812123)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5971368770653268561533898 else (if b < 14 then 5124791731516101038162381 else 5609515924572950235391855)) else (if b < 16 then 6515883635700429596103081 else (if b < 17 then 5679780764551638225838745 else 5144314079729605468146935))) else (if b < 21 then (if b < 19 then 5015455057473937805213761 else (if b < 20 then 5181320889404068897136516 else 5543721932069812006654211)) else (if b < 23 then (if b < 22 then 6267958642546898973350906 else 4555856852453085580446213) else (if b < 24 then 4976070904470501869445944 else 5119782081142622428388743))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5394351576644864718349850 else (if b < 27 then 5823756606394472681424093 else 5646487615115272132045197)) else (if b < 29 then 6507190563327882869983105 else (if b < 30 then 4822549609473471427164845 else 5478227851431697299839931))) else (if b < 34 then (if b < 32 then 6078945923648838099857868 else (if b < 33 then 4615972823364420706781568 else 5503759248878553876391834)) else (if b < 35 then 4388338087804302860786985 else (if b < 36 then 4892180689897720991425397 else 3383034017898625808806302)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5473409261886275781568237 else (if b < 39 then 5118606114859747498191203 else 4916341489828790440943106)) else (if b < 41 then 4734329880330680333903142 else (if b < 42 then 6479804900458206970459211 else 6708840529907398807862423))) else (if b < 46 then (if b < 44 then 4762890935438887139891764 else (if b < 45 then 5957897047337835041644852 else 4486327943912697831360767)) else (if b < 48 then (if b < 47 then 6260190350998000239903493 else 7244811507970860429941884) else (if b < 49 then 6008376296504441211665576 else 7500914298460503834473116))))))

theorem alpha_row_26 : alphaRow 26 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 26 380000000000000000000000000 alphaValues26
  · intro b
    fin_cases b
    · exact alpha_part_26_0
    · exact alpha_part_26_1
    · exact alpha_part_26_2
    · exact alpha_part_26_3
    · exact alpha_part_26_4
    · exact alpha_part_26_5
    · exact alpha_part_26_6
    · exact alpha_part_26_7
    · exact alpha_part_26_8
    · exact alpha_part_26_9
    · exact alpha_part_26_10
    · exact alpha_part_26_11
    · exact alpha_part_26_12
    · exact alpha_part_26_13
    · exact alpha_part_26_14
    · exact alpha_part_26_15
    · exact alpha_part_26_16
    · exact alpha_part_26_17
    · exact alpha_part_26_18
    · exact alpha_part_26_19
    · exact alpha_part_26_20
    · exact alpha_part_26_21
    · exact alpha_part_26_22
    · exact alpha_part_26_23
    · exact alpha_part_26_24
    · exact alpha_part_26_25
    · exact alpha_part_26_26
    · exact alpha_part_26_27
    · exact alpha_part_26_28
    · exact alpha_part_26_29
    · exact alpha_part_26_30
    · exact alpha_part_26_31
    · exact alpha_part_26_32
    · exact alpha_part_26_33
    · exact alpha_part_26_34
    · exact alpha_part_26_35
    · exact alpha_part_26_36
    · exact alpha_part_26_37
    · exact alpha_part_26_38
    · exact alpha_part_26_39
    · exact alpha_part_26_40
    · exact alpha_part_26_41
    · exact alpha_part_26_42
    · exact alpha_part_26_43
    · exact alpha_part_26_44
    · exact alpha_part_26_45
    · exact alpha_part_26_46
    · exact alpha_part_26_47
    · exact alpha_part_26_48
    · exact alpha_part_26_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
