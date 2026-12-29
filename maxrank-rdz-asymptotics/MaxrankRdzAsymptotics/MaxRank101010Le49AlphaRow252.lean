module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized252 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188739118130773109978649 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r982 col / rDen col % 65536))) + (1407268416631383135498386 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r992 col / rDen col % 65536))) + (1143940252017250161364211 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1002 col / rDen col % 65536))) + (1213917305129436811620228 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1012 col / rDen col % 65536))) + (1189446636518111835181336 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1022 col / rDen col % 65536))) + (1125948051871261268090876 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1032 col / rDen col % 65536))) + (1255259517539292738288302 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1042 col / rDen col % 65536))) + (1301740166919591688467008 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1052 col / rDen col % 65536))) + (1254983029754833198253462 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1062 col / rDen col % 65536))) + (1201710023101220567010672 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1072 col / rDen col % 65536))) + (1010132637297123952977376 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1082 col / rDen col % 65536))) + (1129938267854100751854952 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1092 col / rDen col % 65536))) + (1218086701993818529605330 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1102 col / rDen col % 65536))) + (1220954543159034449742308 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1112 col / rDen col % 65536))) + (1266448080118990063498784 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1122 col / rDen col % 65536))) + (1203415647194138898089294 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1132 col / rDen col % 65536))) + (1214206868689811321088867 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1142 col / rDen col % 65536))) + (1223101509361889453819912 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1152 col / rDen col % 65536))) + (1231795186029966421056176 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1162 col / rDen col % 65536))) + (1198378065899000141219456 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1172 col / rDen col % 65536))) + (1489278551269546861599526 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1182 col / rDen col % 65536))) + (1213161770944637751698702 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1192 col / rDen col % 65536))) + (1347010172485830230202906 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1202 col / rDen col % 65536))) + (1141100483932209148447512 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1212 col / rDen col % 65536))) + (1198195763909189558643859 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1222 col / rDen col % 65536))) + (1138426271861060770655908 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1232 col / rDen col % 65536))) + (1310792879281591683959126 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1242 col / rDen col % 65536))) + (1267420012909270432408354 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1252 col / rDen col % 65536))) + (1034148707594844776207779 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1262 col / rDen col % 65536))) + (1103992919523368786458878 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1272 col / rDen col % 65536))) + (1216355422004473586829136 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1282 col / rDen col % 65536))) + (1147354009210860674862728 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1292 col / rDen col % 65536))) + (884814282052858951990249 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1302 col / rDen col % 65536))) + (1221546450472576909281976 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1312 col / rDen col % 65536))) + (1139146251353637112919936 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1322 col / rDen col % 65536))) + (1007887447251692871918176 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1332 col / rDen col % 65536))) + (1414803898434152166906144 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1342 col / rDen col % 65536))) + (1149401674359934899608765 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1352 col / rDen col % 65536))) + (1190009063432889480128201 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1362 col / rDen col % 65536))) + (1229365938017619571143888 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1372 col / rDen col % 65536))) + (1316955504017367123678292 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1382 col / rDen col % 65536))) + (1018857705822362497403248 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1392 col / rDen col % 65536))) + (1217246586053540886386334 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1402 col / rDen col % 65536))) + (1216513585188765952262200 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1412 col / rDen col % 65536))) + (1209553530600209381549894 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1422 col / rDen col % 65536))) + (1037657631319429663434121 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1432 col / rDen col % 65536))) + (1513657990245107630018176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1442 col / rDen col % 65536))) + (1197103907780873495907900 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1452 col / rDen col % 65536))) + (1221867712103064777399583 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176718166079440029434802975 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_252 (col : Nat) : specialized252 col = jrNat 252 col := by
  rfl

def alphaSpecial252 (b : Nat) : Nat :=
  sumNat (fun j => (specialized252 (20*b+j) - if 252 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_252 (b : Nat) : alphaPart 252 b = alphaSpecial252 b := by
  unfold alphaPart alphaSpecial252
  simp only [specialized_correct_252]

theorem alpha_part_252_0 : alphaPart 252 0 = 5168578167118637186846009 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_1 : alphaPart 252 1 = 5096178547536083671574783 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_2 : alphaPart 252 2 = 5359836517819336017205264 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_3 : alphaPart 252 3 = 6206864040177173990640487 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_4 : alphaPart 252 4 = 3807830062851242430469421 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_5 : alphaPart 252 5 = 4866444147574118548093698 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_6 : alphaPart 252 6 = 5788317729906322473396624 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_7 : alphaPart 252 7 = 6508425083902764215441810 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_8 : alphaPart 252 8 = 5894705521533945622516235 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_9 : alphaPart 252 9 = 6149556441478619012937951 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_10 : alphaPart 252 10 = 6704906525102940765306370 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_11 : alphaPart 252 11 = 5495150033620331133227083 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_12 : alphaPart 252 12 = 5857614064172507069839652 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_13 : alphaPart 252 13 = 5698387243880660996446533 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_14 : alphaPart 252 14 = 6920874252976365385259140 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_15 : alphaPart 252 15 = 4935124743527420465671488 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_16 : alphaPart 252 16 = 5254807795830420310755919 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_17 : alphaPart 252 17 = 7292229385391313387746264 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_18 : alphaPart 252 18 = 5440113518627171776079809 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_19 : alphaPart 252 19 = 5815207892007329411071888 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_20 : alphaPart 252 20 = 4624123434202533873627848 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_21 : alphaPart 252 21 = 6407814246889567238556733 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_22 : alphaPart 252 22 = 4510225005225484349018190 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_23 : alphaPart 252 23 = 5623132733958379893811902 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_24 : alphaPart 252 24 = 5963594690267025844127032 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_25 : alphaPart 252 25 = 6818488340094669136442587 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_26 : alphaPart 252 26 = 6727932041041810126192861 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_27 : alphaPart 252 27 = 5620298140628373195658265 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_28 : alphaPart 252 28 = 7694876966734845571477720 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_29 : alphaPart 252 29 = 5038156026383947252011597 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_30 : alphaPart 252 30 = 4646132636314107920734883 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_31 : alphaPart 252 31 = 8682056887317263796706016 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_32 : alphaPart 252 32 = 7433656997351830175470991 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_33 : alphaPart 252 33 = 6313824884668342444828049 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_34 : alphaPart 252 34 = 4681335003872146866200370 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_35 : alphaPart 252 35 = 5712984384786528974783327 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_36 : alphaPart 252 36 = 4824452169185169527902289 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_37 : alphaPart 252 37 = 7768554790739153696050527 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_38 : alphaPart 252 38 = 5686965177607690043047780 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_39 : alphaPart 252 39 = 4742121833384867443894898 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_40 : alphaPart 252 40 = 6852297072002302358617441 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_41 : alphaPart 252 41 = 5940326134177556586949650 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_42 : alphaPart 252 42 = 5309725194599771008981481 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_43 : alphaPart 252 43 = 5238494279610935915544272 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_44 : alphaPart 252 44 = 5968294294581252544543593 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_45 : alphaPart 252 45 = 4473396691244327563445882 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_46 : alphaPart 252 46 = 5599300087085891756368223 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_47 : alphaPart 252 47 = 5347882084594219309316548 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_48 : alphaPart 252 48 = 5228069842659384575235052 := by
  rw [alpha_special_eq_252]
  decide +kernel
theorem alpha_part_252_49 : alphaPart 252 49 = 4501623768355117494369458 := by
  rw [alpha_special_eq_252]
  decide +kernel

def alphaValues252 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5168578167118637186846009 else (if b < 2 then 5096178547536083671574783 else 5359836517819336017205264)) else (if b < 4 then 6206864040177173990640487 else (if b < 5 then 3807830062851242430469421 else 4866444147574118548093698))) else (if b < 9 then (if b < 7 then 5788317729906322473396624 else (if b < 8 then 6508425083902764215441810 else 5894705521533945622516235)) else (if b < 10 then 6149556441478619012937951 else (if b < 11 then 6704906525102940765306370 else 5495150033620331133227083)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5857614064172507069839652 else (if b < 14 then 5698387243880660996446533 else 6920874252976365385259140)) else (if b < 16 then 4935124743527420465671488 else (if b < 17 then 5254807795830420310755919 else 7292229385391313387746264))) else (if b < 21 then (if b < 19 then 5440113518627171776079809 else (if b < 20 then 5815207892007329411071888 else 4624123434202533873627848)) else (if b < 23 then (if b < 22 then 6407814246889567238556733 else 4510225005225484349018190) else (if b < 24 then 5623132733958379893811902 else 5963594690267025844127032))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6818488340094669136442587 else (if b < 27 then 6727932041041810126192861 else 5620298140628373195658265)) else (if b < 29 then 7694876966734845571477720 else (if b < 30 then 5038156026383947252011597 else 4646132636314107920734883))) else (if b < 34 then (if b < 32 then 8682056887317263796706016 else (if b < 33 then 7433656997351830175470991 else 6313824884668342444828049)) else (if b < 35 then 4681335003872146866200370 else (if b < 36 then 5712984384786528974783327 else 4824452169185169527902289)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7768554790739153696050527 else (if b < 39 then 5686965177607690043047780 else 4742121833384867443894898)) else (if b < 41 then 6852297072002302358617441 else (if b < 42 then 5940326134177556586949650 else 5309725194599771008981481))) else (if b < 46 then (if b < 44 then 5238494279610935915544272 else (if b < 45 then 5968294294581252544543593 else 4473396691244327563445882)) else (if b < 48 then (if b < 47 then 5599300087085891756368223 else 5347882084594219309316548) else (if b < 49 then 5228069842659384575235052 else 4501623768355117494369458))))))

theorem alpha_row_252 : alphaRow 252 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 252 380000000000000000000000000 alphaValues252
  · intro b
    fin_cases b
    · exact alpha_part_252_0
    · exact alpha_part_252_1
    · exact alpha_part_252_2
    · exact alpha_part_252_3
    · exact alpha_part_252_4
    · exact alpha_part_252_5
    · exact alpha_part_252_6
    · exact alpha_part_252_7
    · exact alpha_part_252_8
    · exact alpha_part_252_9
    · exact alpha_part_252_10
    · exact alpha_part_252_11
    · exact alpha_part_252_12
    · exact alpha_part_252_13
    · exact alpha_part_252_14
    · exact alpha_part_252_15
    · exact alpha_part_252_16
    · exact alpha_part_252_17
    · exact alpha_part_252_18
    · exact alpha_part_252_19
    · exact alpha_part_252_20
    · exact alpha_part_252_21
    · exact alpha_part_252_22
    · exact alpha_part_252_23
    · exact alpha_part_252_24
    · exact alpha_part_252_25
    · exact alpha_part_252_26
    · exact alpha_part_252_27
    · exact alpha_part_252_28
    · exact alpha_part_252_29
    · exact alpha_part_252_30
    · exact alpha_part_252_31
    · exact alpha_part_252_32
    · exact alpha_part_252_33
    · exact alpha_part_252_34
    · exact alpha_part_252_35
    · exact alpha_part_252_36
    · exact alpha_part_252_37
    · exact alpha_part_252_38
    · exact alpha_part_252_39
    · exact alpha_part_252_40
    · exact alpha_part_252_41
    · exact alpha_part_252_42
    · exact alpha_part_252_43
    · exact alpha_part_252_44
    · exact alpha_part_252_45
    · exact alpha_part_252_46
    · exact alpha_part_252_47
    · exact alpha_part_252_48
    · exact alpha_part_252_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
