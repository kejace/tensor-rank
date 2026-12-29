module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized274 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253818396481422336625974 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r984 col / rDen col % 65536))) + (1099663350844111960001388 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r994 col / rDen col % 65536))) + (1142225546249746773357907 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1004 col / rDen col % 65536))) + (1280980567564770733885348 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1014 col / rDen col % 65536))) + (1283776675867724845166204 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1024 col / rDen col % 65536))) + (1178891439944861227379539 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1034 col / rDen col % 65536))) + (1167480972374310544570430 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1044 col / rDen col % 65536))) + (1193693462258751187264768 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1054 col / rDen col % 65536))) + (1146002847242369558766510 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1064 col / rDen col % 65536))) + (1159158487671370769157704 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1074 col / rDen col % 65536))) + (1273954892273580621519076 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1084 col / rDen col % 65536))) + (1205603408872322036647976 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1094 col / rDen col % 65536))) + (1384285160003704976862532 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1104 col / rDen col % 65536))) + (1233000810641876915936270 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1114 col / rDen col % 65536))) + (1167455791654273350829201 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1124 col / rDen col % 65536))) + (1329662977605954859954680 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1134 col / rDen col % 65536))) + (1285698727848305107557256 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1144 col / rDen col % 65536))) + (1366695298307748352614520 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1154 col / rDen col % 65536))) + (1146500506590201390608891 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1164 col / rDen col % 65536))) + (1275410348486893738588195 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1174 col / rDen col % 65536))) + (1278382817816485249124137 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1184 col / rDen col % 65536))) + (1204424439274472651375491 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1194 col / rDen col % 65536))) + (1107143243158790411026732 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1204 col / rDen col % 65536))) + (1173725647961004161793111 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1214 col / rDen col % 65536))) + (1264115032061007450470458 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1224 col / rDen col % 65536))) + (1213309319089791460362871 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1234 col / rDen col % 65536))) + (1276144726130933831321665 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1244 col / rDen col % 65536))) + (1351439772764386790091796 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1254 col / rDen col % 65536))) + (1264055394303296371831495 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1264 col / rDen col % 65536))) + (1131567345965301839839462 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1274 col / rDen col % 65536))) + (1316456842395610632396216 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1284 col / rDen col % 65536))) + (1167840574705464864939232 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1294 col / rDen col % 65536))) + (1253860115556793648604604 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1304 col / rDen col % 65536))) + (1340819143683994499568088 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1314 col / rDen col % 65536))) + (1222826820241634085620293 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1324 col / rDen col % 65536))) + (1146987849628362800824108 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1334 col / rDen col % 65536))) + (1160494749990987159885601 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1344 col / rDen col % 65536))) + (1300118484126558602757888 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1354 col / rDen col % 65536))) + (1266527178116544999142506 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1364 col / rDen col % 65536))) + (1179967241075638164612808 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1374 col / rDen col % 65536))) + (1139075656999000494992841 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1384 col / rDen col % 65536))) + (1208493374417833510131652 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1394 col / rDen col % 65536))) + (1195013982930903331759286 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1404 col / rDen col % 65536))) + (1371393757510129809661396 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1414 col / rDen col % 65536))) + (1279280784961423139258596 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1424 col / rDen col % 65536))) + (1124366692519735744351878 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1434 col / rDen col % 65536))) + (1190545992982370373346561 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1444 col / rDen col % 65536))) + (1159802529122965379980152 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1454 col / rDen col % 65536))) + (1128904790530403962543220 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178352173523272353943387654 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_274 (col : Nat) : specialized274 col = jrNat 274 col := by
  rfl

def alphaSpecial274 (b : Nat) : Nat :=
  sumNat (fun j => (specialized274 (20*b+j) - if 274 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_274 (b : Nat) : alphaPart 274 b = alphaSpecial274 b := by
  unfold alphaPart alphaSpecial274
  simp only [specialized_correct_274]

theorem alpha_part_274_0 : alphaPart 274 0 = 3817194906747642054441755 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_1 : alphaPart 274 1 = 4678440506251523177563868 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_2 : alphaPart 274 2 = 6672665590424543096097854 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_3 : alphaPart 274 3 = 3939267870271493095396403 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_4 : alphaPart 274 4 = 4382679227981333793662504 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_5 : alphaPart 274 5 = 5352781343533150074607384 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_6 : alphaPart 274 6 = 5291449689257784298679898 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_7 : alphaPart 274 7 = 4555509696067814804797685 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_8 : alphaPart 274 8 = 3364959428550684197137223 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_9 : alphaPart 274 9 = 4167216080598184517305007 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_10 : alphaPart 274 10 = 3845697268980039792839812 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_11 : alphaPart 274 11 = 3839562715651605904548464 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_12 : alphaPart 274 12 = 3685927806538948511402369 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_13 : alphaPart 274 13 = 4625020179325562752412326 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_14 : alphaPart 274 14 = 4968973651716099560904439 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_15 : alphaPart 274 15 = 4531101450996584120018650 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_16 : alphaPart 274 16 = 4059044408677159890084072 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_17 : alphaPart 274 17 = 4277615621802254843663799 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_18 : alphaPart 274 18 = 5944878354232179370074653 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_19 : alphaPart 274 19 = 5070697637486810401388674 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_20 : alphaPart 274 20 = 4952166184464016518179025 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_21 : alphaPart 274 21 = 3575129762275613010392608 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_22 : alphaPart 274 22 = 4654057694824481218630562 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_23 : alphaPart 274 23 = 6382552191709995344182013 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_24 : alphaPart 274 24 = 4830779984977907288236546 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_25 : alphaPart 274 25 = 4857465667854560120241980 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_26 : alphaPart 274 26 = 4785711631347705003297684 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_27 : alphaPart 274 27 = 3787924077977661114515428 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_28 : alphaPart 274 28 = 6167521729238121457082686 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_29 : alphaPart 274 29 = 5495896811134482471003750 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_30 : alphaPart 274 30 = 4422318848525933972082418 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_31 : alphaPart 274 31 = 5495939092488059425537343 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_32 : alphaPart 274 32 = 5947845417984281713635043 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_33 : alphaPart 274 33 = 5232860754657513007160222 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_34 : alphaPart 274 34 = 6615331824660900137017736 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_35 : alphaPart 274 35 = 3601134772466513244312388 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_36 : alphaPart 274 36 = 3812083091103225119670441 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_37 : alphaPart 274 37 = 4847819722340658425644552 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_38 : alphaPart 274 38 = 4973371172720569519919775 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_39 : alphaPart 274 39 = 4601678725847679216581614 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_40 : alphaPart 274 40 = 5076532229096965913052593 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_41 : alphaPart 274 41 = 4189818384087367095689619 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_42 : alphaPart 274 42 = 4533226265661436992277421 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_43 : alphaPart 274 43 = 6436187212427435145738056 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_44 : alphaPart 274 44 = 4650311452718322817287466 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_45 : alphaPart 274 45 = 3127748405620980527882381 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_46 : alphaPart 274 46 = 4433960906352312188721114 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_47 : alphaPart 274 47 = 5022641827846267217019953 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_48 : alphaPart 274 48 = 4940706272536935779814601 := by
  rw [alpha_special_eq_274]
  decide +kernel
theorem alpha_part_274_49 : alphaPart 274 49 = 5920803865901198565240530 := by
  rw [alpha_special_eq_274]
  decide +kernel

def alphaValues274 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3817194906747642054441755 else (if b < 2 then 4678440506251523177563868 else 6672665590424543096097854)) else (if b < 4 then 3939267870271493095396403 else (if b < 5 then 4382679227981333793662504 else 5352781343533150074607384))) else (if b < 9 then (if b < 7 then 5291449689257784298679898 else (if b < 8 then 4555509696067814804797685 else 3364959428550684197137223)) else (if b < 10 then 4167216080598184517305007 else (if b < 11 then 3845697268980039792839812 else 3839562715651605904548464)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3685927806538948511402369 else (if b < 14 then 4625020179325562752412326 else 4968973651716099560904439)) else (if b < 16 then 4531101450996584120018650 else (if b < 17 then 4059044408677159890084072 else 4277615621802254843663799))) else (if b < 21 then (if b < 19 then 5944878354232179370074653 else (if b < 20 then 5070697637486810401388674 else 4952166184464016518179025)) else (if b < 23 then (if b < 22 then 3575129762275613010392608 else 4654057694824481218630562) else (if b < 24 then 6382552191709995344182013 else 4830779984977907288236546))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4857465667854560120241980 else (if b < 27 then 4785711631347705003297684 else 3787924077977661114515428)) else (if b < 29 then 6167521729238121457082686 else (if b < 30 then 5495896811134482471003750 else 4422318848525933972082418))) else (if b < 34 then (if b < 32 then 5495939092488059425537343 else (if b < 33 then 5947845417984281713635043 else 5232860754657513007160222)) else (if b < 35 then 6615331824660900137017736 else (if b < 36 then 3601134772466513244312388 else 3812083091103225119670441)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4847819722340658425644552 else (if b < 39 then 4973371172720569519919775 else 4601678725847679216581614)) else (if b < 41 then 5076532229096965913052593 else (if b < 42 then 4189818384087367095689619 else 4533226265661436992277421))) else (if b < 46 then (if b < 44 then 6436187212427435145738056 else (if b < 45 then 4650311452718322817287466 else 3127748405620980527882381)) else (if b < 48 then (if b < 47 then 4433960906352312188721114 else 5022641827846267217019953) else (if b < 49 then 4940706272536935779814601 else 5920803865901198565240530))))))

theorem alpha_row_274 : alphaRow 274 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 274 380000000000000000000000000 alphaValues274
  · intro b
    fin_cases b
    · exact alpha_part_274_0
    · exact alpha_part_274_1
    · exact alpha_part_274_2
    · exact alpha_part_274_3
    · exact alpha_part_274_4
    · exact alpha_part_274_5
    · exact alpha_part_274_6
    · exact alpha_part_274_7
    · exact alpha_part_274_8
    · exact alpha_part_274_9
    · exact alpha_part_274_10
    · exact alpha_part_274_11
    · exact alpha_part_274_12
    · exact alpha_part_274_13
    · exact alpha_part_274_14
    · exact alpha_part_274_15
    · exact alpha_part_274_16
    · exact alpha_part_274_17
    · exact alpha_part_274_18
    · exact alpha_part_274_19
    · exact alpha_part_274_20
    · exact alpha_part_274_21
    · exact alpha_part_274_22
    · exact alpha_part_274_23
    · exact alpha_part_274_24
    · exact alpha_part_274_25
    · exact alpha_part_274_26
    · exact alpha_part_274_27
    · exact alpha_part_274_28
    · exact alpha_part_274_29
    · exact alpha_part_274_30
    · exact alpha_part_274_31
    · exact alpha_part_274_32
    · exact alpha_part_274_33
    · exact alpha_part_274_34
    · exact alpha_part_274_35
    · exact alpha_part_274_36
    · exact alpha_part_274_37
    · exact alpha_part_274_38
    · exact alpha_part_274_39
    · exact alpha_part_274_40
    · exact alpha_part_274_41
    · exact alpha_part_274_42
    · exact alpha_part_274_43
    · exact alpha_part_274_44
    · exact alpha_part_274_45
    · exact alpha_part_274_46
    · exact alpha_part_274_47
    · exact alpha_part_274_48
    · exact alpha_part_274_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
