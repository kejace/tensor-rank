module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized272 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 179885548538695832014528020 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_272 (col : Nat) : specialized272 col = jrNat 272 col := by
  rfl

def alphaSpecial272 (b : Nat) : Nat :=
  sumNat (fun j => (specialized272 (20*b+j) - if 272 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_272 (b : Nat) : alphaPart 272 b = alphaSpecial272 b := by
  unfold alphaPart alphaSpecial272
  simp only [specialized_correct_272]

theorem alpha_part_272_0 : alphaPart 272 0 = 5038530384219705090094663 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_1 : alphaPart 272 1 = 5707156974831200102033108 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_2 : alphaPart 272 2 = 5377722282551220292230654 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_3 : alphaPart 272 3 = 4732113754871633475668994 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_4 : alphaPart 272 4 = 5757438588660281073661350 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_5 : alphaPart 272 5 = 4707669613184722129176097 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_6 : alphaPart 272 6 = 5822968742501485053006796 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_7 : alphaPart 272 7 = 5210234011320783056153063 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_8 : alphaPart 272 8 = 4569985133356571217446942 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_9 : alphaPart 272 9 = 5164089109367765022410340 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_10 : alphaPart 272 10 = 4539926148168677550019452 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_11 : alphaPart 272 11 = 4980915644169345670152035 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_12 : alphaPart 272 12 = 5037999395209434068539819 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_13 : alphaPart 272 13 = 4210749292909571427475740 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_14 : alphaPart 272 14 = 3787444462527599209263743 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_15 : alphaPart 272 15 = 4107699288221634236606426 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_16 : alphaPart 272 16 = 4722166235526962936787691 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_17 : alphaPart 272 17 = 4932791156292447737402537 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_18 : alphaPart 272 18 = 4481109715957478014899442 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_19 : alphaPart 272 19 = 5479053472230902505782988 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_20 : alphaPart 272 20 = 4787914106621354918886093 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_21 : alphaPart 272 21 = 3533289135537087152929743 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_22 : alphaPart 272 22 = 5697255054063291715252898 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_23 : alphaPart 272 23 = 7198779108201974817919328 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_24 : alphaPart 272 24 = 5688120710392675777233953 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_25 : alphaPart 272 25 = 5467502288812820444557544 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_26 : alphaPart 272 26 = 4855785629224930643265104 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_27 : alphaPart 272 27 = 6062956276415157585936204 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_28 : alphaPart 272 28 = 6077780323110938235589841 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_29 : alphaPart 272 29 = 5796988873327681637585720 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_30 : alphaPart 272 30 = 4266354597099794528723165 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_31 : alphaPart 272 31 = 5011428280391794388903828 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_32 : alphaPart 272 32 = 5220796782036473965438878 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_33 : alphaPart 272 33 = 5078470903515380127298715 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_34 : alphaPart 272 34 = 5268310888804937810493032 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_35 : alphaPart 272 35 = 4348604728593570415567475 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_36 : alphaPart 272 36 = 5594192489997647678003467 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_37 : alphaPart 272 37 = 4589053619995284394661432 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_38 : alphaPart 272 38 = 5481507868481774252920906 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_39 : alphaPart 272 39 = 6497396310796294939062520 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_40 : alphaPart 272 40 = 4587398846095299553401647 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_41 : alphaPart 272 41 = 4269797848653698634559137 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_42 : alphaPart 272 42 = 4988367982891023712363637 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_43 : alphaPart 272 43 = 6087509119636206203799556 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_44 : alphaPart 272 44 = 3946342544112554136219395 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_45 : alphaPart 272 45 = 5262816035660124870364204 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_46 : alphaPart 272 46 = 4012089206960330261248952 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_47 : alphaPart 272 47 = 5920459940938712912447819 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_48 : alphaPart 272 48 = 4481736092727603819709591 := by
  rw [alpha_special_eq_272]
  decide +kernel
theorem alpha_part_272_49 : alphaPart 272 49 = 4599317129376231751543040 := by
  rw [alpha_special_eq_272]
  decide +kernel

def alphaValues272 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5038530384219705090094663 else (if b < 2 then 5707156974831200102033108 else 5377722282551220292230654)) else (if b < 4 then 4732113754871633475668994 else (if b < 5 then 5757438588660281073661350 else 4707669613184722129176097))) else (if b < 9 then (if b < 7 then 5822968742501485053006796 else (if b < 8 then 5210234011320783056153063 else 4569985133356571217446942)) else (if b < 10 then 5164089109367765022410340 else (if b < 11 then 4539926148168677550019452 else 4980915644169345670152035)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5037999395209434068539819 else (if b < 14 then 4210749292909571427475740 else 3787444462527599209263743)) else (if b < 16 then 4107699288221634236606426 else (if b < 17 then 4722166235526962936787691 else 4932791156292447737402537))) else (if b < 21 then (if b < 19 then 4481109715957478014899442 else (if b < 20 then 5479053472230902505782988 else 4787914106621354918886093)) else (if b < 23 then (if b < 22 then 3533289135537087152929743 else 5697255054063291715252898) else (if b < 24 then 7198779108201974817919328 else 5688120710392675777233953))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5467502288812820444557544 else (if b < 27 then 4855785629224930643265104 else 6062956276415157585936204)) else (if b < 29 then 6077780323110938235589841 else (if b < 30 then 5796988873327681637585720 else 4266354597099794528723165))) else (if b < 34 then (if b < 32 then 5011428280391794388903828 else (if b < 33 then 5220796782036473965438878 else 5078470903515380127298715)) else (if b < 35 then 5268310888804937810493032 else (if b < 36 then 4348604728593570415567475 else 5594192489997647678003467)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4589053619995284394661432 else (if b < 39 then 5481507868481774252920906 else 6497396310796294939062520)) else (if b < 41 then 4587398846095299553401647 else (if b < 42 then 4269797848653698634559137 else 4988367982891023712363637))) else (if b < 46 then (if b < 44 then 6087509119636206203799556 else (if b < 45 then 3946342544112554136219395 else 5262816035660124870364204)) else (if b < 48 then (if b < 47 then 4012089206960330261248952 else 5920459940938712912447819) else (if b < 49 then 4481736092727603819709591 else 4599317129376231751543040))))))

theorem alpha_row_272 : alphaRow 272 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 272 380000000000000000000000000 alphaValues272
  · intro b
    fin_cases b
    · exact alpha_part_272_0
    · exact alpha_part_272_1
    · exact alpha_part_272_2
    · exact alpha_part_272_3
    · exact alpha_part_272_4
    · exact alpha_part_272_5
    · exact alpha_part_272_6
    · exact alpha_part_272_7
    · exact alpha_part_272_8
    · exact alpha_part_272_9
    · exact alpha_part_272_10
    · exact alpha_part_272_11
    · exact alpha_part_272_12
    · exact alpha_part_272_13
    · exact alpha_part_272_14
    · exact alpha_part_272_15
    · exact alpha_part_272_16
    · exact alpha_part_272_17
    · exact alpha_part_272_18
    · exact alpha_part_272_19
    · exact alpha_part_272_20
    · exact alpha_part_272_21
    · exact alpha_part_272_22
    · exact alpha_part_272_23
    · exact alpha_part_272_24
    · exact alpha_part_272_25
    · exact alpha_part_272_26
    · exact alpha_part_272_27
    · exact alpha_part_272_28
    · exact alpha_part_272_29
    · exact alpha_part_272_30
    · exact alpha_part_272_31
    · exact alpha_part_272_32
    · exact alpha_part_272_33
    · exact alpha_part_272_34
    · exact alpha_part_272_35
    · exact alpha_part_272_36
    · exact alpha_part_272_37
    · exact alpha_part_272_38
    · exact alpha_part_272_39
    · exact alpha_part_272_40
    · exact alpha_part_272_41
    · exact alpha_part_272_42
    · exact alpha_part_272_43
    · exact alpha_part_272_44
    · exact alpha_part_272_45
    · exact alpha_part_272_46
    · exact alpha_part_272_47
    · exact alpha_part_272_48
    · exact alpha_part_272_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
