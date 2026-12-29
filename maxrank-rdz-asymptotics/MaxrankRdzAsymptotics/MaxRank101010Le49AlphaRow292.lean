module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized292 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1330185228393699319236103 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r982 col / rDen col % 65536))) + (1118337416178432637409436 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r992 col / rDen col % 65536))) + (1183021233855764728590694 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1002 col / rDen col % 65536))) + (1218830238878551455113248 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1012 col / rDen col % 65536))) + (1174742199539690488809610 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1022 col / rDen col % 65536))) + (1233357880898615365511700 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1032 col / rDen col % 65536))) + (1341953241872044129483802 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1042 col / rDen col % 65536))) + (1020215841460793885360320 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1052 col / rDen col % 65536))) + (1092107235774128626907998 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1062 col / rDen col % 65536))) + (1062766257056549645007679 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1072 col / rDen col % 65536))) + (1089423832478559766395232 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1082 col / rDen col % 65536))) + (1194561541729808604149599 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1092 col / rDen col % 65536))) + (1164005091308243330884203 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1102 col / rDen col % 65536))) + (1130217493446809904659120 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1112 col / rDen col % 65536))) + (1325333545249425716290724 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1122 col / rDen col % 65536))) + (1182895464464144654162657 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1132 col / rDen col % 65536))) + (1212841973828512295953112 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1142 col / rDen col % 65536))) + (1181094136176803091008712 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1152 col / rDen col % 65536))) + (1204813113328499759446436 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1162 col / rDen col % 65536))) + (1102251605700699769338376 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1172 col / rDen col % 65536))) + (1323105019040324722808614 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1182 col / rDen col % 65536))) + (1207787709699353638234445 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1192 col / rDen col % 65536))) + (1173824962414770810935256 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1202 col / rDen col % 65536))) + (1321451193525518754459682 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1212 col / rDen col % 65536))) + (1220143051618773332861398 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1222 col / rDen col % 65536))) + (1479831349350120318549331 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1232 col / rDen col % 65536))) + (1318342720481193419060021 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1242 col / rDen col % 65536))) + (1169124639790943282285074 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1252 col / rDen col % 65536))) + (1124620598126666525601253 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1262 col / rDen col % 65536))) + (1175634841335260865814839 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1272 col / rDen col % 65536))) + (1086886485067818824022616 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1282 col / rDen col % 65536))) + (1246769460311215935560137 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1292 col / rDen col % 65536))) + (1279687951183307626261228 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1302 col / rDen col % 65536))) + (1241432222724207147000676 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1312 col / rDen col % 65536))) + (1177210114924069346818656 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1322 col / rDen col % 65536))) + (1386991024449191121895926 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1332 col / rDen col % 65536))) + (1131337277409891253216320 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1342 col / rDen col % 65536))) + (1185392692657630433248437 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1352 col / rDen col % 65536))) + (1212941289696944496190576 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1362 col / rDen col % 65536))) + (1196950114960055062195789 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1372 col / rDen col % 65536))) + (1401371321702048412129868 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1382 col / rDen col % 65536))) + (1218432159929922607032412 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1392 col / rDen col % 65536))) + (1207734652055778651865987 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1402 col / rDen col % 65536))) + (1201912086372161400707272 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1412 col / rDen col % 65536))) + (1285250297997876307035354 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1422 col / rDen col % 65536))) + (1051152203844838462558811 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1432 col / rDen col % 65536))) + (1247797605038608849170176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1442 col / rDen col % 65536))) + (1234273411623369622738364 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1452 col / rDen col % 65536))) + (1229011367294073138227440 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178119995177889609708162748 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_292 (col : Nat) : specialized292 col = jrNat 292 col := by
  rfl

def alphaSpecial292 (b : Nat) : Nat :=
  sumNat (fun j => (specialized292 (20*b+j) - if 292 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_292 (b : Nat) : alphaPart 292 b = alphaSpecial292 b := by
  unfold alphaPart alphaSpecial292
  simp only [specialized_correct_292]

theorem alpha_part_292_0 : alphaPart 292 0 = 4483215377072972466230717 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_1 : alphaPart 292 1 = 4464909947102976528840393 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_2 : alphaPart 292 2 = 5254377024423074844143967 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_3 : alphaPart 292 3 = 4114910518483444411111695 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_4 : alphaPart 292 4 = 5523415241506208277587499 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_5 : alphaPart 292 5 = 5768764457352285469818008 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_6 : alphaPart 292 6 = 4554356330052055424541130 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_7 : alphaPart 292 7 = 5785573279252953360313106 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_8 : alphaPart 292 8 = 5111011232502828298566331 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_9 : alphaPart 292 9 = 6624592143521552694763147 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_10 : alphaPart 292 10 = 3500142668756629266666432 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_11 : alphaPart 292 11 = 5467839913248391226931687 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_12 : alphaPart 292 12 = 5174800187816758367288415 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_13 : alphaPart 292 13 = 5965185772517071963200588 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_14 : alphaPart 292 14 = 5871961551573428641407050 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_15 : alphaPart 292 15 = 4303070643189817416331749 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_16 : alphaPart 292 16 = 4269686700300126348330244 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_17 : alphaPart 292 17 = 4280221102496754390812742 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_18 : alphaPart 292 18 = 5347798048085521063036872 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_19 : alphaPart 292 19 = 4960491283663278786797410 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_20 : alphaPart 292 20 = 5174104456783631118055353 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_21 : alphaPart 292 21 = 5506955365074730168072126 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_22 : alphaPart 292 22 = 4199823571745912602433504 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_23 : alphaPart 292 23 = 5628953700130370432734625 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_24 : alphaPart 292 24 = 4973030736127082007840095 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_25 : alphaPart 292 25 = 7429748697292103186664245 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_26 : alphaPart 292 26 = 6503724863078393322314457 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_27 : alphaPart 292 27 = 5334703241870357707651576 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_28 : alphaPart 292 28 = 6089738555293214791329237 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_29 : alphaPart 292 29 = 4376923873187615517133966 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_30 : alphaPart 292 30 = 5747236211186348085698253 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_31 : alphaPart 292 31 = 6902665147176231121286733 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_32 : alphaPart 292 32 = 4753938315083840157882500 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_33 : alphaPart 292 33 = 5127827015563988943808934 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_34 : alphaPart 292 34 = 4721107301139642976898588 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_35 : alphaPart 292 35 = 4688453457372513776297247 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_36 : alphaPart 292 36 = 6363383160910870694089823 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_37 : alphaPart 292 37 = 4376163103973901394520441 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_38 : alphaPart 292 38 = 3047741331706669724738468 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_39 : alphaPart 292 39 = 5515940648025471384479820 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_40 : alphaPart 292 40 = 5458488223300815700804434 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_41 : alphaPart 292 41 = 5893258080271711541514615 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_42 : alphaPart 292 42 = 4394109863510356150932422 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_43 : alphaPart 292 43 = 4852469186505490980529472 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_44 : alphaPart 292 44 = 5126208232222299851395090 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_45 : alphaPart 292 45 = 5196138464001820926402260 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_46 : alphaPart 292 46 = 6583572064552637446438184 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_47 : alphaPart 292 47 = 5763389933214835310008947 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_48 : alphaPart 292 48 = 4273117279060586075902163 := by
  rw [alpha_special_eq_292]
  decide +kernel
theorem alpha_part_292_49 : alphaPart 292 49 = 5673563234382190835982981 := by
  rw [alpha_special_eq_292]
  decide +kernel

def alphaValues292 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4483215377072972466230717 else (if b < 2 then 4464909947102976528840393 else 5254377024423074844143967)) else (if b < 4 then 4114910518483444411111695 else (if b < 5 then 5523415241506208277587499 else 5768764457352285469818008))) else (if b < 9 then (if b < 7 then 4554356330052055424541130 else (if b < 8 then 5785573279252953360313106 else 5111011232502828298566331)) else (if b < 10 then 6624592143521552694763147 else (if b < 11 then 3500142668756629266666432 else 5467839913248391226931687)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5174800187816758367288415 else (if b < 14 then 5965185772517071963200588 else 5871961551573428641407050)) else (if b < 16 then 4303070643189817416331749 else (if b < 17 then 4269686700300126348330244 else 4280221102496754390812742))) else (if b < 21 then (if b < 19 then 5347798048085521063036872 else (if b < 20 then 4960491283663278786797410 else 5174104456783631118055353)) else (if b < 23 then (if b < 22 then 5506955365074730168072126 else 4199823571745912602433504) else (if b < 24 then 5628953700130370432734625 else 4973030736127082007840095))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7429748697292103186664245 else (if b < 27 then 6503724863078393322314457 else 5334703241870357707651576)) else (if b < 29 then 6089738555293214791329237 else (if b < 30 then 4376923873187615517133966 else 5747236211186348085698253))) else (if b < 34 then (if b < 32 then 6902665147176231121286733 else (if b < 33 then 4753938315083840157882500 else 5127827015563988943808934)) else (if b < 35 then 4721107301139642976898588 else (if b < 36 then 4688453457372513776297247 else 6363383160910870694089823)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4376163103973901394520441 else (if b < 39 then 3047741331706669724738468 else 5515940648025471384479820)) else (if b < 41 then 5458488223300815700804434 else (if b < 42 then 5893258080271711541514615 else 4394109863510356150932422))) else (if b < 46 then (if b < 44 then 4852469186505490980529472 else (if b < 45 then 5126208232222299851395090 else 5196138464001820926402260)) else (if b < 48 then (if b < 47 then 6583572064552637446438184 else 5763389933214835310008947) else (if b < 49 then 4273117279060586075902163 else 5673563234382190835982981))))))

theorem alpha_row_292 : alphaRow 292 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 292 380000000000000000000000000 alphaValues292
  · intro b
    fin_cases b
    · exact alpha_part_292_0
    · exact alpha_part_292_1
    · exact alpha_part_292_2
    · exact alpha_part_292_3
    · exact alpha_part_292_4
    · exact alpha_part_292_5
    · exact alpha_part_292_6
    · exact alpha_part_292_7
    · exact alpha_part_292_8
    · exact alpha_part_292_9
    · exact alpha_part_292_10
    · exact alpha_part_292_11
    · exact alpha_part_292_12
    · exact alpha_part_292_13
    · exact alpha_part_292_14
    · exact alpha_part_292_15
    · exact alpha_part_292_16
    · exact alpha_part_292_17
    · exact alpha_part_292_18
    · exact alpha_part_292_19
    · exact alpha_part_292_20
    · exact alpha_part_292_21
    · exact alpha_part_292_22
    · exact alpha_part_292_23
    · exact alpha_part_292_24
    · exact alpha_part_292_25
    · exact alpha_part_292_26
    · exact alpha_part_292_27
    · exact alpha_part_292_28
    · exact alpha_part_292_29
    · exact alpha_part_292_30
    · exact alpha_part_292_31
    · exact alpha_part_292_32
    · exact alpha_part_292_33
    · exact alpha_part_292_34
    · exact alpha_part_292_35
    · exact alpha_part_292_36
    · exact alpha_part_292_37
    · exact alpha_part_292_38
    · exact alpha_part_292_39
    · exact alpha_part_292_40
    · exact alpha_part_292_41
    · exact alpha_part_292_42
    · exact alpha_part_292_43
    · exact alpha_part_292_44
    · exact alpha_part_292_45
    · exact alpha_part_292_46
    · exact alpha_part_292_47
    · exact alpha_part_292_48
    · exact alpha_part_292_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
