module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized681 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1362777824186405545495252 * (r6 col / rDen col % 65536) + 832917121497345934760232 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r981 col / rDen col % 65536))) + (1183316564094481460660116 * (r16 col / rDen col % 65536) + 1290142746861050996778016 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r991 col / rDen col % 65536))) + (1326369433519975616753714 * (r26 col / rDen col % 65536) + 1122910209265163535234697 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1001 col / rDen col % 65536))) + (1541258862832963565817686 * (r36 col / rDen col % 65536) + 1451867897825153772334070 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1011 col / rDen col % 65536))) + (1245077754120717943789996 * (r46 col / rDen col % 65536) + 1643943009762785901692956 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1021 col / rDen col % 65536))) + (1216772485333010524863022 * (r56 col / rDen col % 65536) + 1234763207749918656489604 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1031 col / rDen col % 65536))) + (1288820126993420048090651 * (r66 col / rDen col % 65536) + 1295723977653612826503011 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1041 col / rDen col % 65536))) + (1186178310750738065748560 * (r76 col / rDen col % 65536) + 1214205533382365269824750 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1051 col / rDen col % 65536))) + (1076094461959730424934082 * (r86 col / rDen col % 65536) + 969018135497201929228266 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1061 col / rDen col % 65536))) + (1202701720459283173863644 * (r96 col / rDen col % 65536) + 1205241717549311764722105 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1071 col / rDen col % 65536))) + (1291072539058363616382143 * (r106 col / rDen col % 65536) + 1175599391513940459856626 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1081 col / rDen col % 65536))) + (1259332247925273927485878 * (r116 col / rDen col % 65536) + 1148685209545445301998268 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1091 col / rDen col % 65536))) + (1294244416317760490525471 * (r126 col / rDen col % 65536) + 1029611186825815089865226 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1101 col / rDen col % 65536))) + (1200843685326290651968837 * (r136 col / rDen col % 65536) + 1253144850257840153741019 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1111 col / rDen col % 65536))) + (1210954030012276545953512 * (r146 col / rDen col % 65536) + 1206549075486811194691540 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1121 col / rDen col % 65536))) + (1197955293243865441365297 * (r156 col / rDen col % 65536) + 1198795863269120881660541 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1131 col / rDen col % 65536))) + (994194312465859724758826 * (r166 col / rDen col % 65536) + 1263731740571590262114476 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1141 col / rDen col % 65536))) + (1394820002838102430811819 * (r176 col / rDen col % 65536) + 1415983731474392931153852 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1151 col / rDen col % 65536))) + (1301075615151792967886668 * (r186 col / rDen col % 65536) + 1250071258277641684277476 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1161 col / rDen col % 65536))) + (1253411624584597968739376 * (r196 col / rDen col % 65536) + 1197661352038224271678976 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1171 col / rDen col % 65536))) + (1177320096660492171082862 * (r206 col / rDen col % 65536) + 1234360229270099991514214 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1181 col / rDen col % 65536))) + (1176298080598402843242208 * (r216 col / rDen col % 65536) + 1232929772366243554332288 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1191 col / rDen col % 65536))) + (1075763795759324646799138 * (r226 col / rDen col % 65536) + 1212003031475246766354440 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1201 col / rDen col % 65536))) + (1184410354300181421821596 * (r236 col / rDen col % 65536) + 1228582934420780702951980 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1211 col / rDen col % 65536))) + (1071759669291492992751136 * (r246 col / rDen col % 65536) + 1186065929427149235807346 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1221 col / rDen col % 65536))) + (1223317248916373736671901 * (r256 col / rDen col % 65536) + 1280610596815941095976526 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1231 col / rDen col % 65536))) + (1212465865847710042585440 * (r266 col / rDen col % 65536) + 1208385202806544809494032 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1241 col / rDen col % 65536))) + (1206322269938959499008288 * (r276 col / rDen col % 65536) + 1208094442019218032453626 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1251 col / rDen col % 65536))) + (1206419586585330430552900 * (r286 col / rDen col % 65536) + 1209959650871555701112119 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1261 col / rDen col % 65536))) + (1247487312012107796659516 * (r296 col / rDen col % 65536) + 1241823601257293657983356 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1271 col / rDen col % 65536))) + (1249316989661357178329956 * (r306 col / rDen col % 65536) + 1202481093573693112424136 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1281 col / rDen col % 65536))) + (1201188864502998073413575 * (r316 col / rDen col % 65536) + 1191014236272601170746305 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1291 col / rDen col % 65536))) + (1348898016509000372215483 * (r326 col / rDen col % 65536) + 1232439534602571443796484 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1301 col / rDen col % 65536))) + (1423090045159288201656727 * (r336 col / rDen col % 65536) + 1404175540573722076185246 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1311 col / rDen col % 65536))) + (977040167826294948023464 * (r346 col / rDen col % 65536) + 1313367172605319573307110 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1321 col / rDen col % 65536))) + (1211772236865167604609208 * (r356 col / rDen col % 65536) + 1210650277446908291519104 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1331 col / rDen col % 65536))) + (1163637566786003580208098 * (r366 col / rDen col % 65536) + 984303808757634907345942 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1341 col / rDen col % 65536))) + (1156092721844930133337543 * (r376 col / rDen col % 65536) + 1232990823415954880590636 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1351 col / rDen col % 65536))) + (1212598385957389939314466 * (r386 col / rDen col % 65536) + 1210577881610850835931086 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1361 col / rDen col % 65536))) + (1197318706002237702195940 * (r396 col / rDen col % 65536) + 1202628871432413397226200 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1371 col / rDen col % 65536))) + (1244054105652625922727256 * (r406 col / rDen col % 65536) + 1187915297108378497647223 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1381 col / rDen col % 65536))) + (1055290691008961312884568 * (r416 col / rDen col % 65536) + 1186154418001895489895607 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1391 col / rDen col % 65536))) + (1167790157973205546975505 * (r426 col / rDen col % 65536) + 1252534180500275741165788 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1401 col / rDen col % 65536))) + (1140179397742515227083768 * (r436 col / rDen col % 65536) + 1284322435388021112534936 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1411 col / rDen col % 65536))) + (1207231183221531649436201 * (r446 col / rDen col % 65536) + 1520613603385139050912284 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1421 col / rDen col % 65536))) + (1200615350510793151144453 * (r456 col / rDen col % 65536) + 1206081581793718581489781 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1431 col / rDen col % 65536))) + (1208308259657074320620076 * (r466 col / rDen col % 65536) + 1209227798831389865773436 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1441 col / rDen col % 65536))) + (1206394887151204008670732 * (r476 col / rDen col % 65536) + 1154633180635438209538724 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1451 col / rDen col % 65536))) + (1218855080294744313004364 * (r486 col / rDen col % 65536) + 1187184645710308300261224 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178950330060306401076773108 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_681 (col : Nat) : specialized681 col = jrNat 681 col := by
  rfl

def alphaSpecial681 (b : Nat) : Nat :=
  sumNat (fun j => (specialized681 (20*b+j) - if 681 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_681 (b : Nat) : alphaPart 681 b = alphaSpecial681 b := by
  unfold alphaPart alphaSpecial681
  simp only [specialized_correct_681]

theorem alpha_part_681_0 : alphaPart 681 0 = 5851316752736449311242522 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_1 : alphaPart 681 1 = 5334350974472311683050086 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_2 : alphaPart 681 2 = 5841935744564047861601886 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_3 : alphaPart 681 3 = 4414373349832256987646039 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_4 : alphaPart 681 4 = 5698309590919750581273696 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_5 : alphaPart 681 5 = 7663412138764954972327763 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_6 : alphaPart 681 6 = 5827749464504727785268964 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_7 : alphaPart 681 7 = 6952053356154240651207786 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_8 : alphaPart 681 8 = 6085572767547771202757047 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_9 : alphaPart 681 9 = 5429411055305168904397335 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_10 : alphaPart 681 10 = 5961343228899472286341819 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_11 : alphaPart 681 11 = 6868277058294037929150491 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_12 : alphaPart 681 12 = 4189241838871988231431859 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_13 : alphaPart 681 13 = 3421679685834555639200343 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_14 : alphaPart 681 14 = 6585380575723676937913106 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_15 : alphaPart 681 15 = 7844214304088429311227566 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_16 : alphaPart 681 16 = 7345536795534738121747072 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_17 : alphaPart 681 17 = 6159770733277494695981330 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_18 : alphaPart 681 18 = 6966842082407984185859539 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_19 : alphaPart 681 19 = 6222248508165672921989503 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_20 : alphaPart 681 20 = 6782108166842021218628720 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_21 : alphaPart 681 21 = 6007777072347895016009306 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_22 : alphaPart 681 22 = 4809307124023075350033130 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_23 : alphaPart 681 23 = 5081941437084606904985315 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_24 : alphaPart 681 24 = 5662224146070552953254971 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_25 : alphaPart 681 25 = 6360674184688374061161126 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_26 : alphaPart 681 26 = 5482201778143920173047159 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_27 : alphaPart 681 27 = 4936356105097140403661823 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_28 : alphaPart 681 28 = 5996778298196601776315594 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_29 : alphaPart 681 29 = 7543065582691935441525536 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_30 : alphaPart 681 30 = 6241421896839097004430041 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_31 : alphaPart 681 31 = 4233159746349476846073798 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_32 : alphaPart 681 32 = 6292241417281193239432387 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_33 : alphaPart 681 33 = 4075411608190567547129664 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_34 : alphaPart 681 34 = 5851156371535703280084188 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_35 : alphaPart 681 35 = 6844616217191688434558279 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_36 : alphaPart 681 36 = 5214200102917632623252863 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_37 : alphaPart 681 37 = 6321780211467393680209741 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_38 : alphaPart 681 38 = 5615853983267439294205211 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_39 : alphaPart 681 39 = 6625664373716974898047514 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_40 : alphaPart 681 40 = 4750274687620077102456697 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_41 : alphaPart 681 41 = 6251698633280483541535323 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_42 : alphaPart 681 42 = 7614632162762943020807111 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_43 : alphaPart 681 43 = 7333345807360650817589295 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_44 : alphaPart 681 44 = 6473753128538013291981503 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_45 : alphaPart 681 45 = 7158187238779696881319849 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_46 : alphaPart 681 46 = 5651119404339684135134559 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_47 : alphaPart 681 47 = 6523101710799369743883261 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_48 : alphaPart 681 48 = 6598861378813407284623945 := by
  rw [alpha_special_eq_681]
  decide +kernel
theorem alpha_part_681_49 : alphaPart 681 49 = 6678353180742406247031106 := by
  rw [alpha_special_eq_681]
  decide +kernel

def alphaValues681 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5851316752736449311242522 else (if b < 2 then 5334350974472311683050086 else 5841935744564047861601886)) else (if b < 4 then 4414373349832256987646039 else (if b < 5 then 5698309590919750581273696 else 7663412138764954972327763))) else (if b < 9 then (if b < 7 then 5827749464504727785268964 else (if b < 8 then 6952053356154240651207786 else 6085572767547771202757047)) else (if b < 10 then 5429411055305168904397335 else (if b < 11 then 5961343228899472286341819 else 6868277058294037929150491)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4189241838871988231431859 else (if b < 14 then 3421679685834555639200343 else 6585380575723676937913106)) else (if b < 16 then 7844214304088429311227566 else (if b < 17 then 7345536795534738121747072 else 6159770733277494695981330))) else (if b < 21 then (if b < 19 then 6966842082407984185859539 else (if b < 20 then 6222248508165672921989503 else 6782108166842021218628720)) else (if b < 23 then (if b < 22 then 6007777072347895016009306 else 4809307124023075350033130) else (if b < 24 then 5081941437084606904985315 else 5662224146070552953254971))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6360674184688374061161126 else (if b < 27 then 5482201778143920173047159 else 4936356105097140403661823)) else (if b < 29 then 5996778298196601776315594 else (if b < 30 then 7543065582691935441525536 else 6241421896839097004430041))) else (if b < 34 then (if b < 32 then 4233159746349476846073798 else (if b < 33 then 6292241417281193239432387 else 4075411608190567547129664)) else (if b < 35 then 5851156371535703280084188 else (if b < 36 then 6844616217191688434558279 else 5214200102917632623252863)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6321780211467393680209741 else (if b < 39 then 5615853983267439294205211 else 6625664373716974898047514)) else (if b < 41 then 4750274687620077102456697 else (if b < 42 then 6251698633280483541535323 else 7614632162762943020807111))) else (if b < 46 then (if b < 44 then 7333345807360650817589295 else (if b < 45 then 6473753128538013291981503 else 7158187238779696881319849)) else (if b < 48 then (if b < 47 then 5651119404339684135134559 else 6523101710799369743883261) else (if b < 49 then 6598861378813407284623945 else 6678353180742406247031106))))))

theorem alpha_row_681 : alphaRow 681 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 681 380000000000000000000000000 alphaValues681
  · intro b
    fin_cases b
    · exact alpha_part_681_0
    · exact alpha_part_681_1
    · exact alpha_part_681_2
    · exact alpha_part_681_3
    · exact alpha_part_681_4
    · exact alpha_part_681_5
    · exact alpha_part_681_6
    · exact alpha_part_681_7
    · exact alpha_part_681_8
    · exact alpha_part_681_9
    · exact alpha_part_681_10
    · exact alpha_part_681_11
    · exact alpha_part_681_12
    · exact alpha_part_681_13
    · exact alpha_part_681_14
    · exact alpha_part_681_15
    · exact alpha_part_681_16
    · exact alpha_part_681_17
    · exact alpha_part_681_18
    · exact alpha_part_681_19
    · exact alpha_part_681_20
    · exact alpha_part_681_21
    · exact alpha_part_681_22
    · exact alpha_part_681_23
    · exact alpha_part_681_24
    · exact alpha_part_681_25
    · exact alpha_part_681_26
    · exact alpha_part_681_27
    · exact alpha_part_681_28
    · exact alpha_part_681_29
    · exact alpha_part_681_30
    · exact alpha_part_681_31
    · exact alpha_part_681_32
    · exact alpha_part_681_33
    · exact alpha_part_681_34
    · exact alpha_part_681_35
    · exact alpha_part_681_36
    · exact alpha_part_681_37
    · exact alpha_part_681_38
    · exact alpha_part_681_39
    · exact alpha_part_681_40
    · exact alpha_part_681_41
    · exact alpha_part_681_42
    · exact alpha_part_681_43
    · exact alpha_part_681_44
    · exact alpha_part_681_45
    · exact alpha_part_681_46
    · exact alpha_part_681_47
    · exact alpha_part_681_48
    · exact alpha_part_681_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
