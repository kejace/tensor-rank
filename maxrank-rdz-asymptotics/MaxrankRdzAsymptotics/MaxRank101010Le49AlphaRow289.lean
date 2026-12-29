module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized289 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1271327754323725416581827 * (r2 col / rDen col % 65536) + 1293424828755848622186813 * (r498 col / rDen col % 65536) + 1269451858757136351910519 * (r989 col / rDen col % 65536))) + (1154773385804465368407346 * (r12 col / rDen col % 65536) + 1124830452790224406631346 * (r508 col / rDen col % 65536) + 1240062466605153854691865 * (r999 col / rDen col % 65536))) + (1235756885722926014205366 * (r22 col / rDen col % 65536) + 1193053297509978822693911 * (r518 col / rDen col % 65536) + 1145916330519438777385050 * (r1009 col / rDen col % 65536))) + (1588815885902775702974486 * (r32 col / rDen col % 65536) + 1407786348384499409446701 * (r528 col / rDen col % 65536) + 1414922109152797936588926 * (r1019 col / rDen col % 65536))) + (1195888294869442417818636 * (r42 col / rDen col % 65536) + 1163307882130562969384156 * (r538 col / rDen col % 65536) + 1221035222679605157815376 * (r1029 col / rDen col % 65536))) + (1254807617127735617251357 * (r52 col / rDen col % 65536) + 1352036083060959089490670 * (r548 col / rDen col % 65536) + 1242536792113154138440150 * (r1039 col / rDen col % 65536))) + (1199890913913825181705166 * (r62 col / rDen col % 65536) + 1209556553156190184682460 * (r558 col / rDen col % 65536) + 1207760627209408987730466 * (r1049 col / rDen col % 65536))) + (1232628201866121935448784 * (r72 col / rDen col % 65536) + 1261240970513369058711202 * (r568 col / rDen col % 65536) + 1260096982559757124861088 * (r1059 col / rDen col % 65536))) + (1105102549270027554859440 * (r82 col / rDen col % 65536) + 1395968768701542105114464 * (r578 col / rDen col % 65536) + 1123296915925447200015048 * (r1069 col / rDen col % 65536))) + (1192570199401673619296616 * (r92 col / rDen col % 65536) + 1197241195795637367360486 * (r588 col / rDen col % 65536) + 1229664107025181055638652 * (r1079 col / rDen col % 65536))) + (1224080459630311085774018 * (r102 col / rDen col % 65536) + 1198915779632389105838354 * (r598 col / rDen col % 65536) + 1138175043254356946044625 * (r1089 col / rDen col % 65536))) + (1269309523837594051721266 * (r112 col / rDen col % 65536) + 1198680502620271579491656 * (r608 col / rDen col % 65536) + 1164961384084834217960848 * (r1099 col / rDen col % 65536))) + (1242773966246322666031118 * (r122 col / rDen col % 65536) + 1162819323947982112773712 * (r618 col / rDen col % 65536) + 1179778221961055460141784 * (r1109 col / rDen col % 65536))) + (1203385488411722062949329 * (r132 col / rDen col % 65536) + 1199049543652274515026406 * (r628 col / rDen col % 65536) + 1224531157777276466199766 * (r1119 col / rDen col % 65536))) + (1155978454616651518044526 * (r142 col / rDen col % 65536) + 1219418754377393674792426 * (r638 col / rDen col % 65536) + 1203042031223729212408876 * (r1129 col / rDen col % 65536))) + (1201405028819924057156720 * (r152 col / rDen col % 65536) + 1202398221956570339502304 * (r648 col / rDen col % 65536) + 1225704027873970235572354 * (r1139 col / rDen col % 65536))) + (1500162692934942771927402 * (r162 col / rDen col % 65536) + 1341731633754578888763968 * (r658 col / rDen col % 65536) + 1394951278402159601604768 * (r1149 col / rDen col % 65536))) + (1250455991531419054704240 * (r172 col / rDen col % 65536) + 1245412192053805970708640 * (r668 col / rDen col % 65536) + 1300733164504948451994470 * (r1159 col / rDen col % 65536))) + (1198658138659889077678621 * (r182 col / rDen col % 65536) + 1200503108095167570365356 * (r678 col / rDen col % 65536) + 1433696259933591202062172 * (r1169 col / rDen col % 65536))) + (1141141669409469496966600 * (r192 col / rDen col % 65536) + 1273365053677056557506720 * (r688 col / rDen col % 65536) + 1194795700072358871306900 * (r1179 col / rDen col % 65536))) + (1193516163632076867202885 * (r202 col / rDen col % 65536) + 1197404158578278849381590 * (r698 col / rDen col % 65536) + 1249184929424242881244670 * (r1189 col / rDen col % 65536))) + (1245616767130697360914765 * (r212 col / rDen col % 65536) + 1331155919641534450774427 * (r708 col / rDen col % 65536) + 1317619460965499448373975 * (r1199 col / rDen col % 65536))) + (1349143554437404135316518 * (r222 col / rDen col % 65536) + 1401548915054066497985908 * (r718 col / rDen col % 65536) + 1357463269772155039767742 * (r1209 col / rDen col % 65536))) + (1300904694420327439776486 * (r232 col / rDen col % 65536) + 1085139837926610433504468 * (r728 col / rDen col % 65536) + 1143270639532171984955806 * (r1219 col / rDen col % 65536))) + (1380244769121141384944608 * (r242 col / rDen col % 65536) + 1098298864147203449200342 * (r738 col / rDen col % 65536) + 1104608775521447878660928 * (r1229 col / rDen col % 65536))) + (1205309819222468825035466 * (r252 col / rDen col % 65536) + 1220237429811203847932172 * (r748 col / rDen col % 65536) + 1198140001010271838767966 * (r1239 col / rDen col % 65536))) + (1236560212420742031501934 * (r262 col / rDen col % 65536) + 976967433884225254065955 * (r758 col / rDen col % 65536) + 1135872973602915225492954 * (r1249 col / rDen col % 65536))) + (1162603162902020268486304 * (r272 col / rDen col % 65536) + 1231774711129304551457555 * (r768 col / rDen col % 65536) + 1202916594339751043671264 * (r1259 col / rDen col % 65536))) + (1243466939118163488994948 * (r282 col / rDen col % 65536) + 1187422802530941831641749 * (r778 col / rDen col % 65536) + 1165356511917436848274420 * (r1269 col / rDen col % 65536))) + (1169504123776376165946298 * (r292 col / rDen col % 65536) + 1215044833425406552825750 * (r788 col / rDen col % 65536) + 1174327590302360383745903 * (r1279 col / rDen col % 65536))) + (1045750885154804797284046 * (r302 col / rDen col % 65536) + 1298550537034820336238403 * (r798 col / rDen col % 65536) + 1170441357756314397647386 * (r1289 col / rDen col % 65536))) + (1268366011961356436623100 * (r312 col / rDen col % 65536) + 1324297596742129248644164 * (r808 col / rDen col % 65536) + 1245284386290548382487279 * (r1299 col / rDen col % 65536))) + (1143036032822249836750594 * (r322 col / rDen col % 65536) + 1114589713562618016441958 * (r818 col / rDen col % 65536) + 1340309748109595999548475 * (r1309 col / rDen col % 65536))) + (1500892957029207109089763 * (r332 col / rDen col % 65536) + 1362957315177208804479228 * (r828 col / rDen col % 65536) + 1382912508301750683410740 * (r1319 col / rDen col % 65536))) + (1479223836457601287070164 * (r342 col / rDen col % 65536) + 1387422285530007094546432 * (r838 col / rDen col % 65536) + 1533211149423307578032128 * (r1329 col / rDen col % 65536))) + (1280106326556065108628712 * (r352 col / rDen col % 65536) + 1156405860400714898413444 * (r848 col / rDen col % 65536) + 1190684656475278308548904 * (r1339 col / rDen col % 65536))) + (1173744375268774364183568 * (r362 col / rDen col % 65536) + 1236172120233666828248560 * (r858 col / rDen col % 65536) + 1194453940497220676540623 * (r1349 col / rDen col % 65536))) + (1216455128521875604969434 * (r372 col / rDen col % 65536) + 1202289049078647846683792 * (r868 col / rDen col % 65536) + 935932198455605813484648 * (r1359 col / rDen col % 65536))) + (1403207799146689361091322 * (r382 col / rDen col % 65536) + 1101209653571686745714530 * (r878 col / rDen col % 65536) + 1143519614519095574404477 * (r1369 col / rDen col % 65536))) + (1071294644807855786840068 * (r392 col / rDen col % 65536) + 1272815908377914731079956 * (r888 col / rDen col % 65536) + 1173142266200507113073941 * (r1379 col / rDen col % 65536))) + (1206186074377529470173616 * (r402 col / rDen col % 65536) + 1208811023247582240838672 * (r898 col / rDen col % 65536) + 1209091907406591296756416 * (r1389 col / rDen col % 65536))) + (1493076409545637987632824 * (r412 col / rDen col % 65536) + 1033773671945806543622424 * (r908 col / rDen col % 65536) + 911364974789330764567872 * (r1399 col / rDen col % 65536))) + (1220612913672939903598801 * (r422 col / rDen col % 65536) + 1244084494327175878939426 * (r918 col / rDen col % 65536) + 1399219348607000221094722 * (r1409 col / rDen col % 65536))) + (1178013924683908769335612 * (r432 col / rDen col % 65536) + 1236339873169097203128943 * (r928 col / rDen col % 65536) + 1143971361612300493554148 * (r1419 col / rDen col % 65536))) + (1209868319517126046167776 * (r442 col / rDen col % 65536) + 1183642842997697699097568 * (r938 col / rDen col % 65536) + 1208540072039152159236601 * (r1429 col / rDen col % 65536))) + (1175906475339238473138322 * (r452 col / rDen col % 65536) + 1362383334635216481442086 * (r948 col / rDen col % 65536) + 1121329071897218186229811 * (r1439 col / rDen col % 65536))) + (1223549746521713230090976 * (r462 col / rDen col % 65536) + 1195359184293993457668272 * (r958 col / rDen col % 65536) + 1170695832036478373767976 * (r1449 col / rDen col % 65536))) + (1213338544891403598539401 * (r472 col / rDen col % 65536) + 1155019232057689650784126 * (r968 col / rDen col % 65536) + 1202069119316072906602318 * (r1459 col / rDen col % 65536))) + (1210080868458415217901415 * (r482 col / rDen col % 65536) + 1210817946847612415654164 * (r978 col / rDen col % 65536) + 1212624744363170449440364 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 180843842313263292421398565 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_289 (col : Nat) : specialized289 col = jrNat 289 col := by
  rfl

def alphaSpecial289 (b : Nat) : Nat :=
  sumNat (fun j => (specialized289 (20*b+j) - if 289 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_289 (b : Nat) : alphaPart 289 b = alphaSpecial289 b := by
  unfold alphaPart alphaSpecial289
  simp only [specialized_correct_289]

theorem alpha_part_289_0 : alphaPart 289 0 = 8576921832017946638591690 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_1 : alphaPart 289 1 = 7992591514488411231433110 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_2 : alphaPart 289 2 = 6743916925553872738421844 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_3 : alphaPart 289 3 = 7175041981241312079411325 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_4 : alphaPart 289 4 = 6047302855852564447211910 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_5 : alphaPart 289 5 = 5635466785782223482227728 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_6 : alphaPart 289 6 = 6282316428722345488341635 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_7 : alphaPart 289 7 = 6161130195644752636268930 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_8 : alphaPart 289 8 = 6190756883266468396067262 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_9 : alphaPart 289 9 = 6508722470780010385185933 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_10 : alphaPart 289 10 = 4221452211801013562471205 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_11 : alphaPart 289 11 = 5777356393021956090206633 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_12 : alphaPart 289 12 = 5161923377541415475299728 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_13 : alphaPart 289 13 = 4868483080632604419092497 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_14 : alphaPart 289 14 = 5385439957715407577398584 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_15 : alphaPart 289 15 = 6186569369661168939975809 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_16 : alphaPart 289 16 = 7780251675948609403821341 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_17 : alphaPart 289 17 = 4693657856475778070186910 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_18 : alphaPart 289 18 = 5698439062634318240557395 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_19 : alphaPart 289 19 = 6086155400788808756785930 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_20 : alphaPart 289 20 = 4869948643494755644482097 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_21 : alphaPart 289 21 = 7277030162302549220448437 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_22 : alphaPart 289 22 = 4892808594905117161092169 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_23 : alphaPart 289 23 = 7304978073408918116809648 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_24 : alphaPart 289 24 = 7680295342548830098788337 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_25 : alphaPart 289 25 = 5493971966839453233475619 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_26 : alphaPart 289 26 = 5216486145152666561419910 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_27 : alphaPart 289 27 = 7485594785476405496929896 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_28 : alphaPart 289 28 = 7491129031502831220393912 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_29 : alphaPart 289 29 = 4988744009225888135934514 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_30 : alphaPart 289 30 = 6825717120795377718263870 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_31 : alphaPart 289 31 = 5454066849076852520536606 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_32 : alphaPart 289 32 = 5150669419461292314492800 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_33 : alphaPart 289 33 = 4466993059629720531302544 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_34 : alphaPart 289 34 = 4609513659979864777934023 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_35 : alphaPart 289 35 = 7091653474161285586604615 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_36 : alphaPart 289 36 = 5647247808996353301876768 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_37 : alphaPart 289 37 = 5653299785942380016804838 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_38 : alphaPart 289 38 = 5734745214640586748941117 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_39 : alphaPart 289 39 = 8241614149803873538177264 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_40 : alphaPart 289 40 = 6800265670047519501332019 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_41 : alphaPart 289 41 = 5431796281150034387116091 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_42 : alphaPart 289 42 = 8694234700698832669002108 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_43 : alphaPart 289 43 = 6735227980353856502804037 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_44 : alphaPart 289 44 = 7424340606767930432283323 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_45 : alphaPart 289 45 = 4975643146606945239414086 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_46 : alphaPart 289 46 = 7207337023660176723604968 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_47 : alphaPart 289 47 = 6334811017154247961213200 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_48 : alphaPart 289 48 = 6297010752831532366094708 := by
  rw [alpha_special_eq_289]
  decide +kernel
theorem alpha_part_289_49 : alphaPart 289 49 = 6250819371332809395474845 := by
  rw [alpha_special_eq_289]
  decide +kernel

def alphaValues289 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8576921832017946638591690 else (if b < 2 then 7992591514488411231433110 else 6743916925553872738421844)) else (if b < 4 then 7175041981241312079411325 else (if b < 5 then 6047302855852564447211910 else 5635466785782223482227728))) else (if b < 9 then (if b < 7 then 6282316428722345488341635 else (if b < 8 then 6161130195644752636268930 else 6190756883266468396067262)) else (if b < 10 then 6508722470780010385185933 else (if b < 11 then 4221452211801013562471205 else 5777356393021956090206633)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5161923377541415475299728 else (if b < 14 then 4868483080632604419092497 else 5385439957715407577398584)) else (if b < 16 then 6186569369661168939975809 else (if b < 17 then 7780251675948609403821341 else 4693657856475778070186910))) else (if b < 21 then (if b < 19 then 5698439062634318240557395 else (if b < 20 then 6086155400788808756785930 else 4869948643494755644482097)) else (if b < 23 then (if b < 22 then 7277030162302549220448437 else 4892808594905117161092169) else (if b < 24 then 7304978073408918116809648 else 7680295342548830098788337))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5493971966839453233475619 else (if b < 27 then 5216486145152666561419910 else 7485594785476405496929896)) else (if b < 29 then 7491129031502831220393912 else (if b < 30 then 4988744009225888135934514 else 6825717120795377718263870))) else (if b < 34 then (if b < 32 then 5454066849076852520536606 else (if b < 33 then 5150669419461292314492800 else 4466993059629720531302544)) else (if b < 35 then 4609513659979864777934023 else (if b < 36 then 7091653474161285586604615 else 5647247808996353301876768)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5653299785942380016804838 else (if b < 39 then 5734745214640586748941117 else 8241614149803873538177264)) else (if b < 41 then 6800265670047519501332019 else (if b < 42 then 5431796281150034387116091 else 8694234700698832669002108))) else (if b < 46 then (if b < 44 then 6735227980353856502804037 else (if b < 45 then 7424340606767930432283323 else 4975643146606945239414086)) else (if b < 48 then (if b < 47 then 7207337023660176723604968 else 6334811017154247961213200) else (if b < 49 then 6297010752831532366094708 else 6250819371332809395474845))))))

theorem alpha_row_289 : alphaRow 289 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 289 380000000000000000000000000 alphaValues289
  · intro b
    fin_cases b
    · exact alpha_part_289_0
    · exact alpha_part_289_1
    · exact alpha_part_289_2
    · exact alpha_part_289_3
    · exact alpha_part_289_4
    · exact alpha_part_289_5
    · exact alpha_part_289_6
    · exact alpha_part_289_7
    · exact alpha_part_289_8
    · exact alpha_part_289_9
    · exact alpha_part_289_10
    · exact alpha_part_289_11
    · exact alpha_part_289_12
    · exact alpha_part_289_13
    · exact alpha_part_289_14
    · exact alpha_part_289_15
    · exact alpha_part_289_16
    · exact alpha_part_289_17
    · exact alpha_part_289_18
    · exact alpha_part_289_19
    · exact alpha_part_289_20
    · exact alpha_part_289_21
    · exact alpha_part_289_22
    · exact alpha_part_289_23
    · exact alpha_part_289_24
    · exact alpha_part_289_25
    · exact alpha_part_289_26
    · exact alpha_part_289_27
    · exact alpha_part_289_28
    · exact alpha_part_289_29
    · exact alpha_part_289_30
    · exact alpha_part_289_31
    · exact alpha_part_289_32
    · exact alpha_part_289_33
    · exact alpha_part_289_34
    · exact alpha_part_289_35
    · exact alpha_part_289_36
    · exact alpha_part_289_37
    · exact alpha_part_289_38
    · exact alpha_part_289_39
    · exact alpha_part_289_40
    · exact alpha_part_289_41
    · exact alpha_part_289_42
    · exact alpha_part_289_43
    · exact alpha_part_289_44
    · exact alpha_part_289_45
    · exact alpha_part_289_46
    · exact alpha_part_289_47
    · exact alpha_part_289_48
    · exact alpha_part_289_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
