module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized481 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r4 col / rDen col % 65536) + 1067531162042552774945516 * (r498 col / rDen col % 65536) + 1167846945297056439974311 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r14 col / rDen col % 65536) + 1133913917395287750873316 * (r508 col / rDen col % 65536) + 1267654599629562352703485 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r24 col / rDen col % 65536) + 1127951725072110830546248 * (r518 col / rDen col % 65536) + 1135488868028656181434000 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r34 col / rDen col % 65536) + 1334427213114437715517301 * (r528 col / rDen col % 65536) + 1357534360084444893954926 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r44 col / rDen col % 65536) + 1142414084427585640303867 * (r538 col / rDen col % 65536) + 1202558612579057985162596 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r54 col / rDen col % 65536) + 1225548217976207864952478 * (r548 col / rDen col % 65536) + 1231753367163117687542113 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r64 col / rDen col % 65536) + 1355194644750141571468516 * (r558 col / rDen col % 65536) + 1239482859386536307734636 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r74 col / rDen col % 65536) + 1207404315258789237907219 * (r568 col / rDen col % 65536) + 1210476524516138607545968 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r84 col / rDen col % 65536) + 1140712376993219481064475 * (r578 col / rDen col % 65536) + 1233334432731327413067590 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r94 col / rDen col % 65536) + 1226617632368618270502358 * (r588 col / rDen col % 65536) + 1126413080758637997179752 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r104 col / rDen col % 65536) + 1315831532681227607636984 * (r598 col / rDen col % 65536) + 1348322269190310795892040 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r114 col / rDen col % 65536) + 1223391596816675990679252 * (r608 col / rDen col % 65536) + 1283287928729412565668664 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r124 col / rDen col % 65536) + 981792229078380432520931 * (r618 col / rDen col % 65536) + 1151960149902229538764565 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r134 col / rDen col % 65536) + 1170077906482646652088987 * (r628 col / rDen col % 65536) + 1251004036443546342915175 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r144 col / rDen col % 65536) + 1212287622549370753661176 * (r638 col / rDen col % 65536) + 1258136987416257709713676 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r154 col / rDen col % 65536) + 1195064694123495632988170 * (r648 col / rDen col % 65536) + 1233350379155538108988842 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r164 col / rDen col % 65536) + 1227721345454829489241976 * (r658 col / rDen col % 65536) + 1173218244065301912585548 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r174 col / rDen col % 65536) + 1399675854121666788244366 * (r668 col / rDen col % 65536) + 1316154088368943012827946 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r184 col / rDen col % 65536) + 1219862108842829664915856 * (r678 col / rDen col % 65536) + 1241444674725378893141836 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r194 col / rDen col % 65536) + 1017102411872678826586176 * (r688 col / rDen col % 65536) + 1144833827501197599267276 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r204 col / rDen col % 65536) + 1218809130192965957400480 * (r698 col / rDen col % 65536) + 1192088276106583958269872 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r214 col / rDen col % 65536) + 1309771401692849034711872 * (r708 col / rDen col % 65536) + 1108080720852516626334934 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r224 col / rDen col % 65536) + 1238607197623908786811172 * (r718 col / rDen col % 65536) + 1184824866021142955315794 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r234 col / rDen col % 65536) + 1181336235648839633423644 * (r728 col / rDen col % 65536) + 1263828131808391889425161 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r244 col / rDen col % 65536) + 1165262842435242838069111 * (r738 col / rDen col % 65536) + 1260349849763286727511520 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r254 col / rDen col % 65536) + 1191941191164742517000611 * (r748 col / rDen col % 65536) + 1204856617396826151974311 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r264 col / rDen col % 65536) + 1203026191295893461504256 * (r758 col / rDen col % 65536) + 1194421655457209037126496 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r274 col / rDen col % 65536) + 1217094071026671743288373 * (r768 col / rDen col % 65536) + 1170704116316823074810272 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r284 col / rDen col % 65536) + 1204074619054250907095216 * (r778 col / rDen col % 65536) + 1344396542761393153721536 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r294 col / rDen col % 65536) + 1210282892880395742584936 * (r788 col / rDen col % 65536) + 1216770173964656959924310 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r304 col / rDen col % 65536) + 1135794550249178067563492 * (r798 col / rDen col % 65536) + 1082064932694910489711396 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r314 col / rDen col % 65536) + 1191163363819769417655468 * (r808 col / rDen col % 65536) + 1251930954176975586435828 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r324 col / rDen col % 65536) + 1114074477940521240585586 * (r818 col / rDen col % 65536) + 1146741040016618230852806 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r334 col / rDen col % 65536) + 1299463675853489264550016 * (r828 col / rDen col % 65536) + 1348345390696037184804736 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r344 col / rDen col % 65536) + 1222724858906178519945664 * (r838 col / rDen col % 65536) + 1179703444315359837580672 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r354 col / rDen col % 65536) + 1212936154885301002019218 * (r848 col / rDen col % 65536) + 1243757252692825028433212 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r364 col / rDen col % 65536) + 1327997537963981480482862 * (r858 col / rDen col % 65536) + 1159794989509740231572919 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r374 col / rDen col % 65536) + 1219316340046526139055315 * (r868 col / rDen col % 65536) + 1148016739910580707065813 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r384 col / rDen col % 65536) + 1215761981381078230947466 * (r878 col / rDen col % 65536) + 1428516177137301511002925 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r394 col / rDen col % 65536) + 1177669509079926088172992 * (r888 col / rDen col % 65536) + 1416503315339192894422000 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r404 col / rDen col % 65536) + 1065044200674339672291634 * (r898 col / rDen col % 65536) + 1192690228576371974783536 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r414 col / rDen col % 65536) + 1168162298181037300462875 * (r908 col / rDen col % 65536) + 1337008392865874082263688 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r424 col / rDen col % 65536) + 1245399993983175547308498 * (r918 col / rDen col % 65536) + 1152838453459868845117554 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r434 col / rDen col % 65536) + 1253648587608648537353906 * (r928 col / rDen col % 65536) + 1161278342370060056525116 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r444 col / rDen col % 65536) + 1147901684938985516312685 * (r938 col / rDen col % 65536) + 1209443642710669350673701 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r454 col / rDen col % 65536) + 1238024138897148121162315 * (r948 col / rDen col % 65536) + 1142930880756493497488743 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r464 col / rDen col % 65536) + 1207703786042386202762394 * (r958 col / rDen col % 65536) + 1290471323765853428761976 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r474 col / rDen col % 65536) + 1244629422231350072815008 * (r968 col / rDen col % 65536) + 1201007888835264565827448 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r484 col / rDen col % 65536) + 1256917694866942273954240 * (r978 col / rDen col % 65536) + 1219839627801176956767568 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178635031231153742537428179 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_481 (col : Nat) : specialized481 col = jrNat 481 col := by
  rfl

def alphaSpecial481 (b : Nat) : Nat :=
  sumNat (fun j => (specialized481 (20*b+j) - if 481 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_481 (b : Nat) : alphaPart 481 b = alphaSpecial481 b := by
  unfold alphaPart alphaSpecial481
  simp only [specialized_correct_481]

theorem alpha_part_481_0 : alphaPart 481 0 = 3692522114902388963795061 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_1 : alphaPart 481 1 = 5358281174180435925867202 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_2 : alphaPart 481 2 = 5144789656592596991741297 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_3 : alphaPart 481 3 = 4748993752025009055149222 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_4 : alphaPart 481 4 = 5378864697938155675866305 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_5 : alphaPart 481 5 = 5242391950781118127202292 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_6 : alphaPart 481 6 = 4688650544374882693320662 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_7 : alphaPart 481 7 = 4657441224612166106467786 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_8 : alphaPart 481 8 = 5402244713899786114637258 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_9 : alphaPart 481 9 = 4910973948842497074242088 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_10 : alphaPart 481 10 = 5990853797337471596539526 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_11 : alphaPart 481 11 = 4146977712616868621567129 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_12 : alphaPart 481 12 = 4790924857337044050301786 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_13 : alphaPart 481 13 = 5437077675956980948363954 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_14 : alphaPart 481 14 = 3422884379554301990907698 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_15 : alphaPart 481 15 = 4209936842786822507432059 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_16 : alphaPart 481 16 = 4543494829846329425097308 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_17 : alphaPart 481 17 = 5250442112255653408390684 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_18 : alphaPart 481 18 = 4835765348482908625929213 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_19 : alphaPart 481 19 = 4771807871949041756502856 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_20 : alphaPart 481 20 = 3910861466309377916055961 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_21 : alphaPart 481 21 = 3803644070806385413506945 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_22 : alphaPart 481 22 = 4938671682569551631384675 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_23 : alphaPart 481 23 = 4430913787742744374352346 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_24 : alphaPart 481 24 = 4618838144772306499737004 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_25 : alphaPart 481 25 = 4449107752659800745346885 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_26 : alphaPart 481 26 = 5528432701753059542493669 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_27 : alphaPart 481 27 = 4306024417149195839265065 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_28 : alphaPart 481 28 = 5494405211092340640513038 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_29 : alphaPart 481 29 = 5356025641123833868344399 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_30 : alphaPart 481 30 = 4274167959321250689251118 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_31 : alphaPart 481 31 = 4277414561864959417422151 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_32 : alphaPart 481 32 = 5123572412515128711602659 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_33 : alphaPart 481 33 = 3710583587378307665073928 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_34 : alphaPart 481 34 = 2687155202419491422889361 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_35 : alphaPart 481 35 = 5208783210036317713568677 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_36 : alphaPart 481 36 = 3249752800856369505615440 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_37 : alphaPart 481 37 = 6215345758608337209722027 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_38 : alphaPart 481 38 = 6561539850979845794875781 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_39 : alphaPart 481 39 = 4952824999889580704788136 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_40 : alphaPart 481 40 = 4112642287495080446212782 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_41 : alphaPart 481 41 = 4468668847027053219164796 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_42 : alphaPart 481 42 = 5304635906507700548880813 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_43 : alphaPart 481 43 = 3900765278480077797731270 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_44 : alphaPart 481 44 = 3895894114543100073635205 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_45 : alphaPart 481 45 = 2592609806734069225827197 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_46 : alphaPart 481 46 = 6351207132052463579970436 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_47 : alphaPart 481 47 = 5914552193383602067224367 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_48 : alphaPart 481 48 = 4851227631389760777037366 := by
  rw [alpha_special_eq_481]
  decide +kernel
theorem alpha_part_481_49 : alphaPart 481 49 = 4973019636762886249038979 := by
  rw [alpha_special_eq_481]
  decide +kernel

def alphaValues481 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3692522114902388963795061 else (if b < 2 then 5358281174180435925867202 else 5144789656592596991741297)) else (if b < 4 then 4748993752025009055149222 else (if b < 5 then 5378864697938155675866305 else 5242391950781118127202292))) else (if b < 9 then (if b < 7 then 4688650544374882693320662 else (if b < 8 then 4657441224612166106467786 else 5402244713899786114637258)) else (if b < 10 then 4910973948842497074242088 else (if b < 11 then 5990853797337471596539526 else 4146977712616868621567129)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4790924857337044050301786 else (if b < 14 then 5437077675956980948363954 else 3422884379554301990907698)) else (if b < 16 then 4209936842786822507432059 else (if b < 17 then 4543494829846329425097308 else 5250442112255653408390684))) else (if b < 21 then (if b < 19 then 4835765348482908625929213 else (if b < 20 then 4771807871949041756502856 else 3910861466309377916055961)) else (if b < 23 then (if b < 22 then 3803644070806385413506945 else 4938671682569551631384675) else (if b < 24 then 4430913787742744374352346 else 4618838144772306499737004))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4449107752659800745346885 else (if b < 27 then 5528432701753059542493669 else 4306024417149195839265065)) else (if b < 29 then 5494405211092340640513038 else (if b < 30 then 5356025641123833868344399 else 4274167959321250689251118))) else (if b < 34 then (if b < 32 then 4277414561864959417422151 else (if b < 33 then 5123572412515128711602659 else 3710583587378307665073928)) else (if b < 35 then 2687155202419491422889361 else (if b < 36 then 5208783210036317713568677 else 3249752800856369505615440)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6215345758608337209722027 else (if b < 39 then 6561539850979845794875781 else 4952824999889580704788136)) else (if b < 41 then 4112642287495080446212782 else (if b < 42 then 4468668847027053219164796 else 5304635906507700548880813))) else (if b < 46 then (if b < 44 then 3900765278480077797731270 else (if b < 45 then 3895894114543100073635205 else 2592609806734069225827197)) else (if b < 48 then (if b < 47 then 6351207132052463579970436 else 5914552193383602067224367) else (if b < 49 then 4851227631389760777037366 else 4973019636762886249038979))))))

theorem alpha_row_481 : alphaRow 481 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 481 380000000000000000000000000 alphaValues481
  · intro b
    fin_cases b
    · exact alpha_part_481_0
    · exact alpha_part_481_1
    · exact alpha_part_481_2
    · exact alpha_part_481_3
    · exact alpha_part_481_4
    · exact alpha_part_481_5
    · exact alpha_part_481_6
    · exact alpha_part_481_7
    · exact alpha_part_481_8
    · exact alpha_part_481_9
    · exact alpha_part_481_10
    · exact alpha_part_481_11
    · exact alpha_part_481_12
    · exact alpha_part_481_13
    · exact alpha_part_481_14
    · exact alpha_part_481_15
    · exact alpha_part_481_16
    · exact alpha_part_481_17
    · exact alpha_part_481_18
    · exact alpha_part_481_19
    · exact alpha_part_481_20
    · exact alpha_part_481_21
    · exact alpha_part_481_22
    · exact alpha_part_481_23
    · exact alpha_part_481_24
    · exact alpha_part_481_25
    · exact alpha_part_481_26
    · exact alpha_part_481_27
    · exact alpha_part_481_28
    · exact alpha_part_481_29
    · exact alpha_part_481_30
    · exact alpha_part_481_31
    · exact alpha_part_481_32
    · exact alpha_part_481_33
    · exact alpha_part_481_34
    · exact alpha_part_481_35
    · exact alpha_part_481_36
    · exact alpha_part_481_37
    · exact alpha_part_481_38
    · exact alpha_part_481_39
    · exact alpha_part_481_40
    · exact alpha_part_481_41
    · exact alpha_part_481_42
    · exact alpha_part_481_43
    · exact alpha_part_481_44
    · exact alpha_part_481_45
    · exact alpha_part_481_46
    · exact alpha_part_481_47
    · exact alpha_part_481_48
    · exact alpha_part_481_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
