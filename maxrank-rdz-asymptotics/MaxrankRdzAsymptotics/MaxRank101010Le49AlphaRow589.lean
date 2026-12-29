module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized589 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1271327754323725416581827 * (r5 col / rDen col % 65536) + 1291147678257655880142482 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r989 col / rDen col % 65536))) + (1154773385804465368407346 * (r15 col / rDen col % 65536) + 1170379316562403208583036 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r999 col / rDen col % 65536))) + (1235756885722926014205366 * (r25 col / rDen col % 65536) + 1239161717818149188904561 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1009 col / rDen col % 65536))) + (1588815885902775702974486 * (r35 col / rDen col % 65536) + 1275775767694140378513727 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1019 col / rDen col % 65536))) + (1195888294869442417818636 * (r45 col / rDen col % 65536) + 1243408459020553307967367 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1029 col / rDen col % 65536))) + (1254807617127735617251357 * (r55 col / rDen col % 65536) + 1442959990159734500081116 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1039 col / rDen col % 65536))) + (1199890913913825181705166 * (r65 col / rDen col % 65536) + 1230021822975051707681538 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1049 col / rDen col % 65536))) + (1232628201866121935448784 * (r75 col / rDen col % 65536) + 1304598367084759831120576 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1059 col / rDen col % 65536))) + (1105102549270027554859440 * (r85 col / rDen col % 65536) + 1329854604690353196443584 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1069 col / rDen col % 65536))) + (1192570199401673619296616 * (r95 col / rDen col % 65536) + 1211148567039177642144526 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1079 col / rDen col % 65536))) + (1224080459630311085774018 * (r105 col / rDen col % 65536) + 1218762652276720449460896 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1089 col / rDen col % 65536))) + (1269309523837594051721266 * (r115 col / rDen col % 65536) + 1157640554771538252911611 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1099 col / rDen col % 65536))) + (1242773966246322666031118 * (r125 col / rDen col % 65536) + 1227140914510141734188898 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1109 col / rDen col % 65536))) + (1203385488411722062949329 * (r135 col / rDen col % 65536) + 1226973897936341902504933 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1119 col / rDen col % 65536))) + (1155978454616651518044526 * (r145 col / rDen col % 65536) + 1257567471288864185626351 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1129 col / rDen col % 65536))) + (1201405028819924057156720 * (r155 col / rDen col % 65536) + 1247410523177108475383168 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1139 col / rDen col % 65536))) + (1500162692934942771927402 * (r165 col / rDen col % 65536) + 1414779647285903682730128 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1149 col / rDen col % 65536))) + (1250455991531419054704240 * (r175 col / rDen col % 65536) + 1198817560760355251816512 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1159 col / rDen col % 65536))) + (1198658138659889077678621 * (r185 col / rDen col % 65536) + 1214696098498632447523921 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1169 col / rDen col % 65536))) + (1141141669409469496966600 * (r195 col / rDen col % 65536) + 1187977318742196723764272 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1179 col / rDen col % 65536))) + (1193516163632076867202885 * (r205 col / rDen col % 65536) + 1208354692469774373180958 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1189 col / rDen col % 65536))) + (1245616767130697360914765 * (r215 col / rDen col % 65536) + 1143119155771733005489297 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1199 col / rDen col % 65536))) + (1349143554437404135316518 * (r225 col / rDen col % 65536) + 1156393778322471785859628 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1209 col / rDen col % 65536))) + (1300904694420327439776486 * (r235 col / rDen col % 65536) + 1127654237060773566580772 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1219 col / rDen col % 65536))) + (1380244769121141384944608 * (r245 col / rDen col % 65536) + 1043701446899551228899796 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1229 col / rDen col % 65536))) + (1205309819222468825035466 * (r255 col / rDen col % 65536) + 1246771782114823376379454 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1239 col / rDen col % 65536))) + (1236560212420742031501934 * (r265 col / rDen col % 65536) + 1208349303120037907797027 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1249 col / rDen col % 65536))) + (1162603162902020268486304 * (r275 col / rDen col % 65536) + 1333187385584427313530950 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1259 col / rDen col % 65536))) + (1243466939118163488994948 * (r285 col / rDen col % 65536) + 1245431941621241344727425 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1269 col / rDen col % 65536))) + (1169504123776376165946298 * (r295 col / rDen col % 65536) + 1195381630813496180350804 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1279 col / rDen col % 65536))) + (1045750885154804797284046 * (r305 col / rDen col % 65536) + 1218901508407621067666509 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1289 col / rDen col % 65536))) + (1268366011961356436623100 * (r315 col / rDen col % 65536) + 1447364844621285920306428 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1299 col / rDen col % 65536))) + (1143036032822249836750594 * (r325 col / rDen col % 65536) + 1241627070947496117273550 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1309 col / rDen col % 65536))) + (1500892957029207109089763 * (r335 col / rDen col % 65536) + 1257570858170228969236500 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1319 col / rDen col % 65536))) + (1479223836457601287070164 * (r345 col / rDen col % 65536) + 1345475729691046433059450 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1329 col / rDen col % 65536))) + (1280106326556065108628712 * (r355 col / rDen col % 65536) + 1365663284508008503839886 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1339 col / rDen col % 65536))) + (1173744375268774364183568 * (r365 col / rDen col % 65536) + 1198099699112106181732512 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1349 col / rDen col % 65536))) + (1216455128521875604969434 * (r375 col / rDen col % 65536) + 1212119437220331720495918 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1359 col / rDen col % 65536))) + (1403207799146689361091322 * (r385 col / rDen col % 65536) + 1292644576863256819664980 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1369 col / rDen col % 65536))) + (1071294644807855786840068 * (r395 col / rDen col % 65536) + 1127472546855025478973412 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1379 col / rDen col % 65536))) + (1206186074377529470173616 * (r405 col / rDen col % 65536) + 1195815671633845983054586 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1389 col / rDen col % 65536))) + (1493076409545637987632824 * (r415 col / rDen col % 65536) + 1118263541493575799974193 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1399 col / rDen col % 65536))) + (1220612913672939903598801 * (r425 col / rDen col % 65536) + 1195188937695630446767426 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1409 col / rDen col % 65536))) + (1178013924683908769335612 * (r435 col / rDen col % 65536) + 1148719664857623576830425 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1419 col / rDen col % 65536))) + (1209868319517126046167776 * (r445 col / rDen col % 65536) + 1208545504544409634322560 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1429 col / rDen col % 65536))) + (1175906475339238473138322 * (r455 col / rDen col % 65536) + 1211903979974965042144302 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1439 col / rDen col % 65536))) + (1223549746521713230090976 * (r465 col / rDen col % 65536) + 1204061383004930364319288 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1449 col / rDen col % 65536))) + (1213338544891403598539401 * (r475 col / rDen col % 65536) + 1270743003348984077303301 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1459 col / rDen col % 65536))) + (1210080868458415217901415 * (r485 col / rDen col % 65536) + 1192037959051752279635962 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 181124671886868873094692426 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_589 (col : Nat) : specialized589 col = jrNat 589 col := by
  rfl

def alphaSpecial589 (b : Nat) : Nat :=
  sumNat (fun j => (specialized589 (20*b+j) - if 589 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_589 (b : Nat) : alphaPart 589 b = alphaSpecial589 b := by
  unfold alphaPart alphaSpecial589
  simp only [specialized_correct_589]

theorem alpha_part_589_0 : alphaPart 589 0 = 4823895946921898871443345 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_1 : alphaPart 589 1 = 3335476815097972382907967 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_2 : alphaPart 589 2 = 8077277888305710594286582 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_3 : alphaPart 589 3 = 5976648158525988889965606 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_4 : alphaPart 589 4 = 6237815863767197950456688 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_5 : alphaPart 589 5 = 5341137322285134870470557 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_6 : alphaPart 589 6 = 4730707107088542895396421 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_7 : alphaPart 589 7 = 5372152763441514404670701 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_8 : alphaPart 589 8 = 5995100863590402058877151 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_9 : alphaPart 589 9 = 4080735820476797305778118 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_10 : alphaPart 589 10 = 5164812309184844533444324 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_11 : alphaPart 589 11 = 6577512170366766051684659 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_12 : alphaPart 589 12 = 6074544747782391660919519 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_13 : alphaPart 589 13 = 5758268318594606997365347 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_14 : alphaPart 589 14 = 6095997191158718611437562 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_15 : alphaPart 589 15 = 5432447559590060473865107 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_16 : alphaPart 589 16 = 6235548695591099878919178 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_17 : alphaPart 589 17 = 6183869745140225487147583 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_18 : alphaPart 589 18 = 6056551054496476153177593 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_19 : alphaPart 589 19 = 6857307089693904148883851 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_20 : alphaPart 589 20 = 4909202501960120662810070 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_21 : alphaPart 589 21 = 4701370510677742771188451 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_22 : alphaPart 589 22 = 4144326847835872185205379 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_23 : alphaPart 589 23 = 5444517847833421823715065 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_24 : alphaPart 589 24 = 6227864227656319650352818 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_25 : alphaPart 589 25 = 4293635632406639985263354 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_26 : alphaPart 589 26 = 4612686705556855027577193 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_27 : alphaPart 589 27 = 5565270051391817008793984 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_28 : alphaPart 589 28 = 5411379269747355069343620 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_29 : alphaPart 589 29 = 5207856308235036702955761 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_30 : alphaPart 589 30 = 5512279747739264678392424 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_31 : alphaPart 589 31 = 4481713139546015172206826 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_32 : alphaPart 589 32 = 5251853022848082730412107 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_33 : alphaPart 589 33 = 5496411153948455721935820 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_34 : alphaPart 589 34 = 5631972722242220185648625 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_35 : alphaPart 589 35 = 5080286612377052917768626 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_36 : alphaPart 589 36 = 3683236465192225167386551 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_37 : alphaPart 589 37 = 6166556828024992897448892 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_38 : alphaPart 589 38 = 4897143372306300684328509 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_39 : alphaPart 589 39 = 5911064392632741570021819 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_40 : alphaPart 589 40 = 4851194690915544759988260 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_41 : alphaPart 589 41 = 4547404854330514523889261 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_42 : alphaPart 589 42 = 5258740909433425417711166 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_43 : alphaPart 589 43 = 6324565069578389528373303 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_44 : alphaPart 589 44 = 5072092649299722120392073 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_45 : alphaPart 589 45 = 4628606377025655532129682 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_46 : alphaPart 589 46 = 6498129816973896268594790 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_47 : alphaPart 589 47 = 4531401235841483824296671 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_48 : alphaPart 589 48 = 5963326604061334957438497 := by
  rw [alpha_special_eq_589]
  decide +kernel
theorem alpha_part_589_49 : alphaPart 589 49 = 4259163741229404676814137 := by
  rw [alpha_special_eq_589]
  decide +kernel

def alphaValues589 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4823895946921898871443345 else (if b < 2 then 3335476815097972382907967 else 8077277888305710594286582)) else (if b < 4 then 5976648158525988889965606 else (if b < 5 then 6237815863767197950456688 else 5341137322285134870470557))) else (if b < 9 then (if b < 7 then 4730707107088542895396421 else (if b < 8 then 5372152763441514404670701 else 5995100863590402058877151)) else (if b < 10 then 4080735820476797305778118 else (if b < 11 then 5164812309184844533444324 else 6577512170366766051684659)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6074544747782391660919519 else (if b < 14 then 5758268318594606997365347 else 6095997191158718611437562)) else (if b < 16 then 5432447559590060473865107 else (if b < 17 then 6235548695591099878919178 else 6183869745140225487147583))) else (if b < 21 then (if b < 19 then 6056551054496476153177593 else (if b < 20 then 6857307089693904148883851 else 4909202501960120662810070)) else (if b < 23 then (if b < 22 then 4701370510677742771188451 else 4144326847835872185205379) else (if b < 24 then 5444517847833421823715065 else 6227864227656319650352818))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4293635632406639985263354 else (if b < 27 then 4612686705556855027577193 else 5565270051391817008793984)) else (if b < 29 then 5411379269747355069343620 else (if b < 30 then 5207856308235036702955761 else 5512279747739264678392424))) else (if b < 34 then (if b < 32 then 4481713139546015172206826 else (if b < 33 then 5251853022848082730412107 else 5496411153948455721935820)) else (if b < 35 then 5631972722242220185648625 else (if b < 36 then 5080286612377052917768626 else 3683236465192225167386551)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6166556828024992897448892 else (if b < 39 then 4897143372306300684328509 else 5911064392632741570021819)) else (if b < 41 then 4851194690915544759988260 else (if b < 42 then 4547404854330514523889261 else 5258740909433425417711166))) else (if b < 46 then (if b < 44 then 6324565069578389528373303 else (if b < 45 then 5072092649299722120392073 else 4628606377025655532129682)) else (if b < 48 then (if b < 47 then 6498129816973896268594790 else 4531401235841483824296671) else (if b < 49 then 5963326604061334957438497 else 4259163741229404676814137))))))

theorem alpha_row_589 : alphaRow 589 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 589 380000000000000000000000000 alphaValues589
  · intro b
    fin_cases b
    · exact alpha_part_589_0
    · exact alpha_part_589_1
    · exact alpha_part_589_2
    · exact alpha_part_589_3
    · exact alpha_part_589_4
    · exact alpha_part_589_5
    · exact alpha_part_589_6
    · exact alpha_part_589_7
    · exact alpha_part_589_8
    · exact alpha_part_589_9
    · exact alpha_part_589_10
    · exact alpha_part_589_11
    · exact alpha_part_589_12
    · exact alpha_part_589_13
    · exact alpha_part_589_14
    · exact alpha_part_589_15
    · exact alpha_part_589_16
    · exact alpha_part_589_17
    · exact alpha_part_589_18
    · exact alpha_part_589_19
    · exact alpha_part_589_20
    · exact alpha_part_589_21
    · exact alpha_part_589_22
    · exact alpha_part_589_23
    · exact alpha_part_589_24
    · exact alpha_part_589_25
    · exact alpha_part_589_26
    · exact alpha_part_589_27
    · exact alpha_part_589_28
    · exact alpha_part_589_29
    · exact alpha_part_589_30
    · exact alpha_part_589_31
    · exact alpha_part_589_32
    · exact alpha_part_589_33
    · exact alpha_part_589_34
    · exact alpha_part_589_35
    · exact alpha_part_589_36
    · exact alpha_part_589_37
    · exact alpha_part_589_38
    · exact alpha_part_589_39
    · exact alpha_part_589_40
    · exact alpha_part_589_41
    · exact alpha_part_589_42
    · exact alpha_part_589_43
    · exact alpha_part_589_44
    · exact alpha_part_589_45
    · exact alpha_part_589_46
    · exact alpha_part_589_47
    · exact alpha_part_589_48
    · exact alpha_part_589_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
