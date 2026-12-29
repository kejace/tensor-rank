module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized255 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1226125430477090208379966 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r985 col / rDen col % 65536))) + (1225737964020460257367920 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r995 col / rDen col % 65536))) + (1095438331877532892515146 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1005 col / rDen col % 65536))) + (1184992089923351780507980 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1015 col / rDen col % 65536))) + (1185252438849104475552716 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1025 col / rDen col % 65536))) + (1274363839641130599987476 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1035 col / rDen col % 65536))) + (1280602604883666230437422 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1045 col / rDen col % 65536))) + (1193359817496315297651258 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1055 col / rDen col % 65536))) + (1212748092281046142977723 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1065 col / rDen col % 65536))) + (1214495698169632173589744 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1075 col / rDen col % 65536))) + (1162262898918781129932076 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1085 col / rDen col % 65536))) + (1195672064332400957272576 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1095 col / rDen col % 65536))) + (1196293808891492099145146 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1105 col / rDen col % 65536))) + (1249103671112617989646784 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1115 col / rDen col % 65536))) + (1198283091366953051732800 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1125 col / rDen col % 65536))) + (1190071008478617812592812 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1135 col / rDen col % 65536))) + (1232349228505687445077986 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1145 col / rDen col % 65536))) + (1183328309915973381602824 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1155 col / rDen col % 65536))) + (1241773480619842572686176 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1165 col / rDen col % 65536))) + (1200429635863010170082016 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1175 col / rDen col % 65536))) + (1376464388119723911866826 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1185 col / rDen col % 65536))) + (1225684624857021602418320 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1195 col / rDen col % 65536))) + (1339264759122017755928678 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1205 col / rDen col % 65536))) + (1246922205388607656127968 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1215 col / rDen col % 65536))) + (1201404294925163980168811 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1225 col / rDen col % 65536))) + (1232702505347501036161012 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1235 col / rDen col % 65536))) + (871985697336557203176686 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1245 col / rDen col % 65536))) + (1143872587504048988322076 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1255 col / rDen col % 65536))) + (1130620832093718313569571 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1265 col / rDen col % 65536))) + (1165569861393021129611820 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1275 col / rDen col % 65536))) + (1211516477683612429209496 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1285 col / rDen col % 65536))) + (1254190960953007907945368 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1295 col / rDen col % 65536))) + (1094532507269242836179424 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1305 col / rDen col % 65536))) + (1198178763057551411975444 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1315 col / rDen col % 65536))) + (1347468562740531178173176 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1325 col / rDen col % 65536))) + (1304135889414787968326976 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1335 col / rDen col % 65536))) + (1256001398383536311766592 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1345 col / rDen col % 65536))) + (1123560776271031534304013 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1355 col / rDen col % 65536))) + (1116381704556539537718605 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1365 col / rDen col % 65536))) + (1214101894195081236971264 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1375 col / rDen col % 65536))) + (1343077399757117943222400 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1385 col / rDen col % 65536))) + (1341702958049951624658064 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1395 col / rDen col % 65536))) + (1228023634528002508471382 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1405 col / rDen col % 65536))) + (1276778341777402342943710 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1415 col / rDen col % 65536))) + (1209483769310463190516813 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1425 col / rDen col % 65536))) + (1522500407428699285160809 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1435 col / rDen col % 65536))) + (1201178052371226096628003 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1445 col / rDen col % 65536))) + (1086285989922735689095474 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1455 col / rDen col % 65536))) + (1231758479766105032713346 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178270683050066254609096768 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_255 (col : Nat) : specialized255 col = jrNat 255 col := by
  rfl

def alphaSpecial255 (b : Nat) : Nat :=
  sumNat (fun j => (specialized255 (20*b+j) - if 255 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_255 (b : Nat) : alphaPart 255 b = alphaSpecial255 b := by
  unfold alphaPart alphaSpecial255
  simp only [specialized_correct_255]

theorem alpha_part_255_0 : alphaPart 255 0 = 5811361186557107681390838 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_1 : alphaPart 255 1 = 7560545665170183313963266 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_2 : alphaPart 255 2 = 7094247330597440589506971 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_3 : alphaPart 255 3 = 7320357602990663289399756 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_4 : alphaPart 255 4 = 5459395955541087263788440 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_5 : alphaPart 255 5 = 6787919569278839891073221 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_6 : alphaPart 255 6 = 6384050398299130275527483 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_7 : alphaPart 255 7 = 7074940063651303282185306 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_8 : alphaPart 255 8 = 6366485636623644847504695 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_9 : alphaPart 255 9 = 6581610033504323041642826 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_10 : alphaPart 255 10 = 7080930629812446655572904 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_11 : alphaPart 255 11 = 7554819705517154980255131 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_12 : alphaPart 255 12 = 4762372095097652936149572 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_13 : alphaPart 255 13 = 6115505292474716786374922 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_14 : alphaPart 255 14 = 5996816047631083415522981 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_15 : alphaPart 255 15 = 5550577035378566883986287 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_16 : alphaPart 255 16 = 7547181652743878101158155 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_17 : alphaPart 255 17 = 6790753045739239349191131 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_18 : alphaPart 255 18 = 5511072920718331908717207 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_19 : alphaPart 255 19 = 6206074630958647283493435 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_20 : alphaPart 255 20 = 5801892402353617125784973 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_21 : alphaPart 255 21 = 5503184713924000502769904 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_22 : alphaPart 255 22 = 6988296380047642250193617 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_23 : alphaPart 255 23 = 5961507134841407042139731 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_24 : alphaPart 255 24 = 5400058868177680795886518 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_25 : alphaPart 255 25 = 7732528089771754881340875 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_26 : alphaPart 255 26 = 6036652058206196853564019 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_27 : alphaPart 255 27 = 4622679140540634708259051 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_28 : alphaPart 255 28 = 6607865299779367956886461 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_29 : alphaPart 255 29 = 4376782037858144678694903 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_30 : alphaPart 255 30 = 8096817978374147747297818 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_31 : alphaPart 255 31 = 6636192315603514694703924 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_32 : alphaPart 255 32 = 7094028284601238890486870 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_33 : alphaPart 255 33 = 5890518839584343958199314 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_34 : alphaPart 255 34 = 6500790657920290037610610 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_35 : alphaPart 255 35 = 6291124654490224776226597 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_36 : alphaPart 255 36 = 8246232575782061762931119 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_37 : alphaPart 255 37 = 6621383218459548891981697 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_38 : alphaPart 255 38 = 6511459500320811300465612 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_39 : alphaPart 255 39 = 5315162753261393414756042 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_40 : alphaPart 255 40 = 5305907805114462585914529 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_41 : alphaPart 255 41 = 6454682729553638033162130 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_42 : alphaPart 255 42 = 7167455607666655920761794 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_43 : alphaPart 255 43 = 8879644823905975047578302 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_44 : alphaPart 255 44 = 6452702966322229479734683 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_45 : alphaPart 255 45 = 5120492365020250162996540 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_46 : alphaPart 255 46 = 6795869285916633618682947 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_47 : alphaPart 255 47 = 5060025093414126174384940 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_48 : alphaPart 255 48 = 6610590931767503042738820 := by
  rw [alpha_special_eq_255]
  decide +kernel
theorem alpha_part_255_49 : alphaPart 255 49 = 5673109932604481762954664 := by
  rw [alpha_special_eq_255]
  decide +kernel

def alphaValues255 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5811361186557107681390838 else (if b < 2 then 7560545665170183313963266 else 7094247330597440589506971)) else (if b < 4 then 7320357602990663289399756 else (if b < 5 then 5459395955541087263788440 else 6787919569278839891073221))) else (if b < 9 then (if b < 7 then 6384050398299130275527483 else (if b < 8 then 7074940063651303282185306 else 6366485636623644847504695)) else (if b < 10 then 6581610033504323041642826 else (if b < 11 then 7080930629812446655572904 else 7554819705517154980255131)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4762372095097652936149572 else (if b < 14 then 6115505292474716786374922 else 5996816047631083415522981)) else (if b < 16 then 5550577035378566883986287 else (if b < 17 then 7547181652743878101158155 else 6790753045739239349191131))) else (if b < 21 then (if b < 19 then 5511072920718331908717207 else (if b < 20 then 6206074630958647283493435 else 5801892402353617125784973)) else (if b < 23 then (if b < 22 then 5503184713924000502769904 else 6988296380047642250193617) else (if b < 24 then 5961507134841407042139731 else 5400058868177680795886518))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7732528089771754881340875 else (if b < 27 then 6036652058206196853564019 else 4622679140540634708259051)) else (if b < 29 then 6607865299779367956886461 else (if b < 30 then 4376782037858144678694903 else 8096817978374147747297818))) else (if b < 34 then (if b < 32 then 6636192315603514694703924 else (if b < 33 then 7094028284601238890486870 else 5890518839584343958199314)) else (if b < 35 then 6500790657920290037610610 else (if b < 36 then 6291124654490224776226597 else 8246232575782061762931119)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6621383218459548891981697 else (if b < 39 then 6511459500320811300465612 else 5315162753261393414756042)) else (if b < 41 then 5305907805114462585914529 else (if b < 42 then 6454682729553638033162130 else 7167455607666655920761794))) else (if b < 46 then (if b < 44 then 8879644823905975047578302 else (if b < 45 then 6452702966322229479734683 else 5120492365020250162996540)) else (if b < 48 then (if b < 47 then 6795869285916633618682947 else 5060025093414126174384940) else (if b < 49 then 6610590931767503042738820 else 5673109932604481762954664))))))

theorem alpha_row_255 : alphaRow 255 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 255 380000000000000000000000000 alphaValues255
  · intro b
    fin_cases b
    · exact alpha_part_255_0
    · exact alpha_part_255_1
    · exact alpha_part_255_2
    · exact alpha_part_255_3
    · exact alpha_part_255_4
    · exact alpha_part_255_5
    · exact alpha_part_255_6
    · exact alpha_part_255_7
    · exact alpha_part_255_8
    · exact alpha_part_255_9
    · exact alpha_part_255_10
    · exact alpha_part_255_11
    · exact alpha_part_255_12
    · exact alpha_part_255_13
    · exact alpha_part_255_14
    · exact alpha_part_255_15
    · exact alpha_part_255_16
    · exact alpha_part_255_17
    · exact alpha_part_255_18
    · exact alpha_part_255_19
    · exact alpha_part_255_20
    · exact alpha_part_255_21
    · exact alpha_part_255_22
    · exact alpha_part_255_23
    · exact alpha_part_255_24
    · exact alpha_part_255_25
    · exact alpha_part_255_26
    · exact alpha_part_255_27
    · exact alpha_part_255_28
    · exact alpha_part_255_29
    · exact alpha_part_255_30
    · exact alpha_part_255_31
    · exact alpha_part_255_32
    · exact alpha_part_255_33
    · exact alpha_part_255_34
    · exact alpha_part_255_35
    · exact alpha_part_255_36
    · exact alpha_part_255_37
    · exact alpha_part_255_38
    · exact alpha_part_255_39
    · exact alpha_part_255_40
    · exact alpha_part_255_41
    · exact alpha_part_255_42
    · exact alpha_part_255_43
    · exact alpha_part_255_44
    · exact alpha_part_255_45
    · exact alpha_part_255_46
    · exact alpha_part_255_47
    · exact alpha_part_255_48
    · exact alpha_part_255_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
