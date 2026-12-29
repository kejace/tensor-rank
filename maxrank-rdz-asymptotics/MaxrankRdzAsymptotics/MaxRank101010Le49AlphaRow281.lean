module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized281 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 179186591313960863109592532 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_281 (col : Nat) : specialized281 col = jrNat 281 col := by
  rfl

def alphaSpecial281 (b : Nat) : Nat :=
  sumNat (fun j => (specialized281 (20*b+j) - if 281 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_281 (b : Nat) : alphaPart 281 b = alphaSpecial281 b := by
  unfold alphaPart alphaSpecial281
  simp only [specialized_correct_281]

theorem alpha_part_281_0 : alphaPart 281 0 = 5921649322142743576391917 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_1 : alphaPart 281 1 = 5194914512594587801822801 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_2 : alphaPart 281 2 = 5121277581258756939905127 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_3 : alphaPart 281 3 = 6784566749388593594756176 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_4 : alphaPart 281 4 = 4940601790755282049398979 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_5 : alphaPart 281 5 = 4564224205347728934681384 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_6 : alphaPart 281 6 = 5067723467064704105846027 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_7 : alphaPart 281 7 = 6483846558042870470568657 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_8 : alphaPart 281 8 = 7690913843542004577645646 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_9 : alphaPart 281 9 = 5601284885801224943926060 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_10 : alphaPart 281 10 = 6344116688243675373035371 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_11 : alphaPart 281 11 = 5791039117207458155763333 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_12 : alphaPart 281 12 = 5881131903315078731018419 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_13 : alphaPart 281 13 = 3276580655745364668607344 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_14 : alphaPart 281 14 = 4452664529787786255318328 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_15 : alphaPart 281 15 = 5634067968433031119306877 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_16 : alphaPart 281 16 = 3924278596116397100378098 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_17 : alphaPart 281 17 = 7280946867472219844056063 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_18 : alphaPart 281 18 = 6241849835466594994653106 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_19 : alphaPart 281 19 = 6920768366836538830300510 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_20 : alphaPart 281 20 = 5822037577734720302552980 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_21 : alphaPart 281 21 = 7023625528656733160022241 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_22 : alphaPart 281 22 = 5222828843242396250523281 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_23 : alphaPart 281 23 = 6373508621864631573789817 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_24 : alphaPart 281 24 = 4503162625972463245305238 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_25 : alphaPart 281 25 = 5679942283633829012954744 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_26 : alphaPart 281 26 = 5702359351808185332279053 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_27 : alphaPart 281 27 = 6885240515934974308563837 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_28 : alphaPart 281 28 = 5246837150974369065531787 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_29 : alphaPart 281 29 = 2950076633519728457213731 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_30 : alphaPart 281 30 = 5825219742124848599878558 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_31 : alphaPart 281 31 = 4831924403264590879637631 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_32 : alphaPart 281 32 = 5035768331498718919054868 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_33 : alphaPart 281 33 = 8401546609176891499920269 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_34 : alphaPart 281 34 = 4785622741703020190249287 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_35 : alphaPart 281 35 = 5025689055310090448343319 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_36 : alphaPart 281 36 = 4945872170250702357424086 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_37 : alphaPart 281 37 = 6222354925050682072224559 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_38 : alphaPart 281 38 = 6031707619454113876984477 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_39 : alphaPart 281 39 = 6977217239307382721151863 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_40 : alphaPart 281 40 = 5421585438655541642245468 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_41 : alphaPart 281 41 = 4591317120908664159819940 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_42 : alphaPart 281 42 = 4692380867007179017583293 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_43 : alphaPart 281 43 = 6232003829696203474599384 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_44 : alphaPart 281 44 = 4914813304240503798839353 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_45 : alphaPart 281 45 = 5322957193418033325315315 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_46 : alphaPart 281 46 = 6449901022741594756247681 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_47 : alphaPart 281 47 = 3516455276447239898781433 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_48 : alphaPart 281 48 = 3512655217810059122839126 := by
  rw [alpha_special_eq_281]
  decide +kernel
theorem alpha_part_281_49 : alphaPart 281 49 = 5159353884412988458240721 := by
  rw [alpha_special_eq_281]
  decide +kernel

def alphaValues281 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5921649322142743576391917 else (if b < 2 then 5194914512594587801822801 else 5121277581258756939905127)) else (if b < 4 then 6784566749388593594756176 else (if b < 5 then 4940601790755282049398979 else 4564224205347728934681384))) else (if b < 9 then (if b < 7 then 5067723467064704105846027 else (if b < 8 then 6483846558042870470568657 else 7690913843542004577645646)) else (if b < 10 then 5601284885801224943926060 else (if b < 11 then 6344116688243675373035371 else 5791039117207458155763333)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5881131903315078731018419 else (if b < 14 then 3276580655745364668607344 else 4452664529787786255318328)) else (if b < 16 then 5634067968433031119306877 else (if b < 17 then 3924278596116397100378098 else 7280946867472219844056063))) else (if b < 21 then (if b < 19 then 6241849835466594994653106 else (if b < 20 then 6920768366836538830300510 else 5822037577734720302552980)) else (if b < 23 then (if b < 22 then 7023625528656733160022241 else 5222828843242396250523281) else (if b < 24 then 6373508621864631573789817 else 4503162625972463245305238))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5679942283633829012954744 else (if b < 27 then 5702359351808185332279053 else 6885240515934974308563837)) else (if b < 29 then 5246837150974369065531787 else (if b < 30 then 2950076633519728457213731 else 5825219742124848599878558))) else (if b < 34 then (if b < 32 then 4831924403264590879637631 else (if b < 33 then 5035768331498718919054868 else 8401546609176891499920269)) else (if b < 35 then 4785622741703020190249287 else (if b < 36 then 5025689055310090448343319 else 4945872170250702357424086)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6222354925050682072224559 else (if b < 39 then 6031707619454113876984477 else 6977217239307382721151863)) else (if b < 41 then 5421585438655541642245468 else (if b < 42 then 4591317120908664159819940 else 4692380867007179017583293))) else (if b < 46 then (if b < 44 then 6232003829696203474599384 else (if b < 45 then 4914813304240503798839353 else 5322957193418033325315315)) else (if b < 48 then (if b < 47 then 6449901022741594756247681 else 3516455276447239898781433) else (if b < 49 then 3512655217810059122839126 else 5159353884412988458240721))))))

theorem alpha_row_281 : alphaRow 281 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 281 380000000000000000000000000 alphaValues281
  · intro b
    fin_cases b
    · exact alpha_part_281_0
    · exact alpha_part_281_1
    · exact alpha_part_281_2
    · exact alpha_part_281_3
    · exact alpha_part_281_4
    · exact alpha_part_281_5
    · exact alpha_part_281_6
    · exact alpha_part_281_7
    · exact alpha_part_281_8
    · exact alpha_part_281_9
    · exact alpha_part_281_10
    · exact alpha_part_281_11
    · exact alpha_part_281_12
    · exact alpha_part_281_13
    · exact alpha_part_281_14
    · exact alpha_part_281_15
    · exact alpha_part_281_16
    · exact alpha_part_281_17
    · exact alpha_part_281_18
    · exact alpha_part_281_19
    · exact alpha_part_281_20
    · exact alpha_part_281_21
    · exact alpha_part_281_22
    · exact alpha_part_281_23
    · exact alpha_part_281_24
    · exact alpha_part_281_25
    · exact alpha_part_281_26
    · exact alpha_part_281_27
    · exact alpha_part_281_28
    · exact alpha_part_281_29
    · exact alpha_part_281_30
    · exact alpha_part_281_31
    · exact alpha_part_281_32
    · exact alpha_part_281_33
    · exact alpha_part_281_34
    · exact alpha_part_281_35
    · exact alpha_part_281_36
    · exact alpha_part_281_37
    · exact alpha_part_281_38
    · exact alpha_part_281_39
    · exact alpha_part_281_40
    · exact alpha_part_281_41
    · exact alpha_part_281_42
    · exact alpha_part_281_43
    · exact alpha_part_281_44
    · exact alpha_part_281_45
    · exact alpha_part_281_46
    · exact alpha_part_281_47
    · exact alpha_part_281_48
    · exact alpha_part_281_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
