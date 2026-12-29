module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized372 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r3 col / rDen col % 65536) + 1155188812161357643134888 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r13 col / rDen col % 65536) + 1250003767949445667308686 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r23 col / rDen col % 65536) + 1254088401759455425437478 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r33 col / rDen col % 65536) + 1201669396111774319417110 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r43 col / rDen col % 65536) + 1196289104875104472734478 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r53 col / rDen col % 65536) + 1087676179056228584283876 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r63 col / rDen col % 65536) + 1287709916969453611080448 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r73 col / rDen col % 65536) + 1096936542442210383387584 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r83 col / rDen col % 65536) + 1141449209273860367325546 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r93 col / rDen col % 65536) + 1527226932185561392525990 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r103 col / rDen col % 65536) + 1089965278148329447690144 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r113 col / rDen col % 65536) + 1027619100964360278125395 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r123 col / rDen col % 65536) + 1250624718257285698047311 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r133 col / rDen col % 65536) + 1253937263161557100110828 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r143 col / rDen col % 65536) + 1274999287982477342393260 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r153 col / rDen col % 65536) + 1244163827106114915222247 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r163 col / rDen col % 65536) + 1240521106428724318173796 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r173 col / rDen col % 65536) + 1168461148734936131771316 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r183 col / rDen col % 65536) + 1181627343976501873454441 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r193 col / rDen col % 65536) + 1210909665370258520366216 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r203 col / rDen col % 65536) + 832566570158170992643654 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r213 col / rDen col % 65536) + 1198590579738849091982245 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r223 col / rDen col % 65536) + 1204402666986684113114156 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r233 col / rDen col % 65536) + 1197425582525507919976478 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r243 col / rDen col % 65536) + 1154402084120300460001489 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r253 col / rDen col % 65536) + 1078979418029291748346984 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r263 col / rDen col % 65536) + 1321558139322125677643731 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r273 col / rDen col % 65536) + 1191041390847245842193045 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r283 col / rDen col % 65536) + 1107436249817027541237667 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r293 col / rDen col % 65536) + 759631940438488661098292 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r303 col / rDen col % 65536) + 1222949543139952867681816 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r313 col / rDen col % 65536) + 1114282551596377397393468 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r323 col / rDen col % 65536) + 1189154007760797401119906 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r333 col / rDen col % 65536) + 1184731963645671887392876 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r343 col / rDen col % 65536) + 1116991582786726104949088 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r353 col / rDen col % 65536) + 1165548757277444234990406 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r363 col / rDen col % 65536) + 1169090813715545512631964 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r373 col / rDen col % 65536) + 1165746823862764603304331 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r383 col / rDen col % 65536) + 1220830931372113450484351 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r393 col / rDen col % 65536) + 1195916324169323571116502 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r403 col / rDen col % 65536) + 1112619830564216446364101 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r413 col / rDen col % 65536) + 1260533927103992365485220 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r423 col / rDen col % 65536) + 1199963837951329738033791 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r433 col / rDen col % 65536) + 1200989174006959637123664 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r443 col / rDen col % 65536) + 1164661195691660466672358 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r453 col / rDen col % 65536) + 1154403702797707263729811 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r463 col / rDen col % 65536) + 850263442868338987234176 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r473 col / rDen col % 65536) + 1217014897019379335845600 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r483 col / rDen col % 65536) + 1144199363258127380851762 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177077954163742892681818798 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_372 (col : Nat) : specialized372 col = jrNat 372 col := by
  rfl

def alphaSpecial372 (b : Nat) : Nat :=
  sumNat (fun j => (specialized372 (20*b+j) - if 372 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_372 (b : Nat) : alphaPart 372 b = alphaSpecial372 b := by
  unfold alphaPart alphaSpecial372
  simp only [specialized_correct_372]

theorem alpha_part_372_0 : alphaPart 372 0 = 5269807090438899685427525 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_1 : alphaPart 372 1 = 7304402256269911826907228 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_2 : alphaPart 372 2 = 6770434482116835815083186 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_3 : alphaPart 372 3 = 5536740921009786935958125 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_4 : alphaPart 372 4 = 5934337210865104867721000 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_5 : alphaPart 372 5 = 5624279464312465461345904 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_6 : alphaPart 372 6 = 6172474797068424546768518 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_7 : alphaPart 372 7 = 4072094821802816911443842 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_8 : alphaPart 372 8 = 4693254083851085270324361 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_9 : alphaPart 372 9 = 4272357317905464015166803 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_10 : alphaPart 372 10 = 5310015295998657733019247 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_11 : alphaPart 372 11 = 4984359199130313702924755 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_12 : alphaPart 372 12 = 7258375007860189485364746 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_13 : alphaPart 372 13 = 7916433284392813445003238 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_14 : alphaPart 372 14 = 3784792395244096376712339 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_15 : alphaPart 372 15 = 6953138816103446473954787 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_16 : alphaPart 372 16 = 5847795240599933985020810 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_17 : alphaPart 372 17 = 5032390685888876876211127 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_18 : alphaPart 372 18 = 5606466046057301696163965 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_19 : alphaPart 372 19 = 5076165314808332089689926 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_20 : alphaPart 372 20 = 5037696405999408356539933 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_21 : alphaPart 372 21 = 5195110280670637790034448 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_22 : alphaPart 372 22 = 6852217834249516487872780 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_23 : alphaPart 372 23 = 5642962670238950822528433 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_24 : alphaPart 372 24 = 5741528451761434465325282 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_25 : alphaPart 372 25 = 5771170622590134373347457 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_26 : alphaPart 372 26 = 5290799755916265284415426 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_27 : alphaPart 372 27 = 6292565968800535872680699 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_28 : alphaPart 372 28 = 6437860146489817547661811 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_29 : alphaPart 372 29 = 6142384470369412810739467 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_30 : alphaPart 372 30 = 6238928449148521602344457 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_31 : alphaPart 372 31 = 6462768323258801894833537 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_32 : alphaPart 372 32 = 7158415752752036008876953 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_33 : alphaPart 372 33 = 4858298733613996232302940 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_34 : alphaPart 372 34 = 5302703358006231392751770 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_35 : alphaPart 372 35 = 7142497592591150838633198 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_36 : alphaPart 372 36 = 6837633664686921139202433 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_37 : alphaPart 372 37 = 6025796865705926179613645 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_38 : alphaPart 372 38 = 7173520915255543835202778 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_39 : alphaPart 372 39 = 5058934305754415947213709 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_40 : alphaPart 372 40 = 5250961642131182249593804 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_41 : alphaPart 372 41 = 5859946451069035286600210 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_42 : alphaPart 372 42 = 4170255857711557316502169 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_43 : alphaPart 372 43 = 5247012003966696044724232 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_44 : alphaPart 372 44 = 3864172618025977412224933 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_45 : alphaPart 372 45 = 5677970358089181836931171 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_46 : alphaPart 372 46 = 5766051340889491919528540 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_47 : alphaPart 372 47 = 5735814949100999091904433 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_48 : alphaPart 372 48 = 5547161292483437699842617 := by
  rw [alpha_special_eq_372]
  decide +kernel
theorem alpha_part_372_49 : alphaPart 372 49 = 5831723348349178912860339 := by
  rw [alpha_special_eq_372]
  decide +kernel

def alphaValues372 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5269807090438899685427525 else (if b < 2 then 7304402256269911826907228 else 6770434482116835815083186)) else (if b < 4 then 5536740921009786935958125 else (if b < 5 then 5934337210865104867721000 else 5624279464312465461345904))) else (if b < 9 then (if b < 7 then 6172474797068424546768518 else (if b < 8 then 4072094821802816911443842 else 4693254083851085270324361)) else (if b < 10 then 4272357317905464015166803 else (if b < 11 then 5310015295998657733019247 else 4984359199130313702924755)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7258375007860189485364746 else (if b < 14 then 7916433284392813445003238 else 3784792395244096376712339)) else (if b < 16 then 6953138816103446473954787 else (if b < 17 then 5847795240599933985020810 else 5032390685888876876211127))) else (if b < 21 then (if b < 19 then 5606466046057301696163965 else (if b < 20 then 5076165314808332089689926 else 5037696405999408356539933)) else (if b < 23 then (if b < 22 then 5195110280670637790034448 else 6852217834249516487872780) else (if b < 24 then 5642962670238950822528433 else 5741528451761434465325282))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5771170622590134373347457 else (if b < 27 then 5290799755916265284415426 else 6292565968800535872680699)) else (if b < 29 then 6437860146489817547661811 else (if b < 30 then 6142384470369412810739467 else 6238928449148521602344457))) else (if b < 34 then (if b < 32 then 6462768323258801894833537 else (if b < 33 then 7158415752752036008876953 else 4858298733613996232302940)) else (if b < 35 then 5302703358006231392751770 else (if b < 36 then 7142497592591150838633198 else 6837633664686921139202433)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6025796865705926179613645 else (if b < 39 then 7173520915255543835202778 else 5058934305754415947213709)) else (if b < 41 then 5250961642131182249593804 else (if b < 42 then 5859946451069035286600210 else 4170255857711557316502169))) else (if b < 46 then (if b < 44 then 5247012003966696044724232 else (if b < 45 then 3864172618025977412224933 else 5677970358089181836931171)) else (if b < 48 then (if b < 47 then 5766051340889491919528540 else 5735814949100999091904433) else (if b < 49 then 5547161292483437699842617 else 5831723348349178912860339))))))

theorem alpha_row_372 : alphaRow 372 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 372 380000000000000000000000000 alphaValues372
  · intro b
    fin_cases b
    · exact alpha_part_372_0
    · exact alpha_part_372_1
    · exact alpha_part_372_2
    · exact alpha_part_372_3
    · exact alpha_part_372_4
    · exact alpha_part_372_5
    · exact alpha_part_372_6
    · exact alpha_part_372_7
    · exact alpha_part_372_8
    · exact alpha_part_372_9
    · exact alpha_part_372_10
    · exact alpha_part_372_11
    · exact alpha_part_372_12
    · exact alpha_part_372_13
    · exact alpha_part_372_14
    · exact alpha_part_372_15
    · exact alpha_part_372_16
    · exact alpha_part_372_17
    · exact alpha_part_372_18
    · exact alpha_part_372_19
    · exact alpha_part_372_20
    · exact alpha_part_372_21
    · exact alpha_part_372_22
    · exact alpha_part_372_23
    · exact alpha_part_372_24
    · exact alpha_part_372_25
    · exact alpha_part_372_26
    · exact alpha_part_372_27
    · exact alpha_part_372_28
    · exact alpha_part_372_29
    · exact alpha_part_372_30
    · exact alpha_part_372_31
    · exact alpha_part_372_32
    · exact alpha_part_372_33
    · exact alpha_part_372_34
    · exact alpha_part_372_35
    · exact alpha_part_372_36
    · exact alpha_part_372_37
    · exact alpha_part_372_38
    · exact alpha_part_372_39
    · exact alpha_part_372_40
    · exact alpha_part_372_41
    · exact alpha_part_372_42
    · exact alpha_part_372_43
    · exact alpha_part_372_44
    · exact alpha_part_372_45
    · exact alpha_part_372_46
    · exact alpha_part_372_47
    · exact alpha_part_372_48
    · exact alpha_part_372_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
