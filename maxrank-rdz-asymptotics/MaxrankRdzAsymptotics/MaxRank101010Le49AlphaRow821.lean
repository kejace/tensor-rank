module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized821 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246998119414597998441372 * (r8 col / rDen col % 65536) + 1262458703070042925236904 * (r492 col / rDen col % 65536) + 1212774502447725801122758 * (r981 col / rDen col % 65536))) + (1112446619066968333889776 * (r18 col / rDen col % 65536) + 1131266170981460518203676 * (r502 col / rDen col % 65536) + 1437987775357038028608676 * (r991 col / rDen col % 65536))) + (1364305826122236328828996 * (r28 col / rDen col % 65536) + 953532796642479441087624 * (r512 col / rDen col % 65536) + 902487340876925233328416 * (r1001 col / rDen col % 65536))) + (1254080697576717395549271 * (r38 col / rDen col % 65536) + 1086186292284136872715542 * (r522 col / rDen col % 65536) + 1189178379033636619734746 * (r1011 col / rDen col % 65536))) + (1289554931302499924827276 * (r48 col / rDen col % 65536) + 1371018600261264351693127 * (r532 col / rDen col % 65536) + 1243533675975924864976276 * (r1021 col / rDen col % 65536))) + (1176620524588874528379382 * (r58 col / rDen col % 65536) + 1182058866607768738872988 * (r542 col / rDen col % 65536) + 1360830986408346190879818 * (r1031 col / rDen col % 65536))) + (1379721677857624686046311 * (r68 col / rDen col % 65536) + 1497451454954125082618301 * (r552 col / rDen col % 65536) + 1337782046765923895447651 * (r1041 col / rDen col % 65536))) + (1225999751272412520900541 * (r78 col / rDen col % 65536) + 1172274913364156161214854 * (r562 col / rDen col % 65536) + 1180888249469978262752446 * (r1051 col / rDen col % 65536))) + (1163844892205464700233648 * (r88 col / rDen col % 65536) + 1286185773368327127346061 * (r572 col / rDen col % 65536) + 1199543292899743812624496 * (r1061 col / rDen col % 65536))) + (1211827990953355800840517 * (r98 col / rDen col % 65536) + 1201544880429094235503077 * (r582 col / rDen col % 65536) + 1192874644169185012035817 * (r1071 col / rDen col % 65536))) + (1119595141080205488967486 * (r108 col / rDen col % 65536) + 1216368550993113066162764 * (r592 col / rDen col % 65536) + 1198372391628218441801896 * (r1081 col / rDen col % 65536))) + (1217846070428641523270704 * (r118 col / rDen col % 65536) + 1217085897240107594857638 * (r602 col / rDen col % 65536) + 1216349091334728129283360 * (r1091 col / rDen col % 65536))) + (947881731282288200298821 * (r128 col / rDen col % 65536) + 1371742629768373660558226 * (r612 col / rDen col % 65536) + 1083985894304013836553866 * (r1101 col / rDen col % 65536))) + (1204346040986135682756776 * (r138 col / rDen col % 65536) + 1230962412637702687028944 * (r622 col / rDen col % 65536) + 1195400345164860790581376 * (r1111 col / rDen col % 65536))) + (1214813244149813492877472 * (r148 col / rDen col % 65536) + 1207359203536031635311772 * (r632 col / rDen col % 65536) + 1142357691124882611890200 * (r1121 col / rDen col % 65536))) + (1181543048622393245029315 * (r158 col / rDen col % 65536) + 1181172621613491882734966 * (r642 col / rDen col % 65536) + 1330990834364669363970466 * (r1131 col / rDen col % 65536))) + (1121886320161349859611526 * (r168 col / rDen col % 65536) + 1127281131159350641559726 * (r652 col / rDen col % 65536) + 1271797407926693045367309 * (r1141 col / rDen col % 65536))) + (1048327643147615704049243 * (r178 col / rDen col % 65536) + 1062279164804862706454017 * (r662 col / rDen col % 65536) + 1280144125524852602122483 * (r1151 col / rDen col % 65536))) + (1104916679196043338016452 * (r188 col / rDen col % 65536) + 1169020174030873163747224 * (r672 col / rDen col % 65536) + 1342855469035734832849654 * (r1161 col / rDen col % 65536))) + (1348511444085212323072576 * (r198 col / rDen col % 65536) + 1169194156259611256832576 * (r682 col / rDen col % 65536) + 1167271681187406685541392 * (r1171 col / rDen col % 65536))) + (1219645608780790477624938 * (r208 col / rDen col % 65536) + 1196140890060389287938962 * (r692 col / rDen col % 65536) + 1201538359617419915894589 * (r1181 col / rDen col % 65536))) + (1146352756961914568504896 * (r218 col / rDen col % 65536) + 1220561608627501906406496 * (r702 col / rDen col % 65536) + 1186610958474577582005526 * (r1191 col / rDen col % 65536))) + (1041878877135795698597378 * (r228 col / rDen col % 65536) + 1265154266264747617802668 * (r712 col / rDen col % 65536) + 1151650912125397786515382 * (r1201 col / rDen col % 65536))) + (1274416772066189854681624 * (r238 col / rDen col % 65536) + 1230264697724712162739480 * (r722 col / rDen col % 65536) + 1322363733648015382314628 * (r1211 col / rDen col % 65536))) + (1029342669686285851866721 * (r248 col / rDen col % 65536) + 1273972442512461760757506 * (r732 col / rDen col % 65536) + 1108626923462134787514610 * (r1221 col / rDen col % 65536))) + (1138376897963645078588361 * (r258 col / rDen col % 65536) + 1174977922455204277000901 * (r742 col / rDen col % 65536) + 1248796399384983200422461 * (r1231 col / rDen col % 65536))) + (1209462192185845652724800 * (r268 col / rDen col % 65536) + 1207930743562697113134816 * (r752 col / rDen col % 65536) + 1208555154293300414414136 * (r1241 col / rDen col % 65536))) + (1223443002398575844842177 * (r278 col / rDen col % 65536) + 1228080458817349494838548 * (r762 col / rDen col % 65536) + 1708697212117804132278484 * (r1251 col / rDen col % 65536))) + (1214169416764044685250842 * (r288 col / rDen col % 65536) + 1206339669268061319817185 * (r772 col / rDen col % 65536) + 1057828118107929472050730 * (r1261 col / rDen col % 65536))) + (1210989050598273024361476 * (r298 col / rDen col % 65536) + 1216055184693470178648056 * (r782 col / rDen col % 65536) + 1211130769791905026087566 * (r1271 col / rDen col % 65536))) + (1251915688956248452816142 * (r308 col / rDen col % 65536) + 1215287374781018933075694 * (r792 col / rDen col % 65536) + 1220671214446322701066233 * (r1281 col / rDen col % 65536))) + (1229609018503899690664277 * (r318 col / rDen col % 65536) + 1225410418650264201619237 * (r802 col / rDen col % 65536) + 1315620635855683338672985 * (r1291 col / rDen col % 65536))) + (1354851760211972894541583 * (r328 col / rDen col % 65536) + 1119646121288681559503536 * (r812 col / rDen col % 65536) + 1147904154037020578968656 * (r1301 col / rDen col % 65536))) + (1151619926369318247828872 * (r338 col / rDen col % 65536) + 1141273284614900962725883 * (r822 col / rDen col % 65536) + 1236801788382017175193624 * (r1311 col / rDen col % 65536))) + (1208303516278088319671602 * (r348 col / rDen col % 65536) + 1112674128305981733605974 * (r832 col / rDen col % 65536) + 1209472839715005794580283 * (r1321 col / rDen col % 65536))) + (1204157593912727669323828 * (r358 col / rDen col % 65536) + 1223576466946064419397380 * (r842 col / rDen col % 65536) + 995765816935590260107828 * (r1331 col / rDen col % 65536))) + (1111955217127445289226208 * (r368 col / rDen col % 65536) + 1245368678334154278407382 * (r852 col / rDen col % 65536) + 1176729039190371593380944 * (r1341 col / rDen col % 65536))) + (1246052505546458260004560 * (r378 col / rDen col % 65536) + 1188210437419643091558787 * (r862 col / rDen col % 65536) + 1123592665979958780752752 * (r1351 col / rDen col % 65536))) + (1209098197782951376170046 * (r388 col / rDen col % 65536) + 1205679656170440811327396 * (r872 col / rDen col % 65536) + 1204031594634550881892222 * (r1361 col / rDen col % 65536))) + (1214027616492507762961720 * (r398 col / rDen col % 65536) + 1219637060993480573403532 * (r882 col / rDen col % 65536) + 1240192465122193942592490 * (r1371 col / rDen col % 65536))) + (1278880232579677754813149 * (r408 col / rDen col % 65536) + 884777041878379558712356 * (r892 col / rDen col % 65536) + 1136086592008660119070036 * (r1381 col / rDen col % 65536))) + (1252865648112300263221574 * (r418 col / rDen col % 65536) + 1259440754109381676839815 * (r902 col / rDen col % 65536) + 1254320605632772946095034 * (r1391 col / rDen col % 65536))) + (1156331799869683126485952 * (r428 col / rDen col % 65536) + 1231358078141536188972781 * (r912 col / rDen col % 65536) + 1164822583673117907749056 * (r1401 col / rDen col % 65536))) + (1085738870659454005093826 * (r438 col / rDen col % 65536) + 1367360696470615703389776 * (r922 col / rDen col % 65536) + 906459775137134664691176 * (r1411 col / rDen col % 65536))) + (1241337134988675476502832 * (r448 col / rDen col % 65536) + 1354482740663370114152809 * (r932 col / rDen col % 65536) + 1232548695896959295113648 * (r1421 col / rDen col % 65536))) + (1210079279178058763216128 * (r458 col / rDen col % 65536) + 1201507533170997356564503 * (r942 col / rDen col % 65536) + 1206590624573804488229632 * (r1431 col / rDen col % 65536))) + (1208852048999839502953347 * (r468 col / rDen col % 65536) + 1209338982160211384721128 * (r952 col / rDen col % 65536) + 1205632437644989784917944 * (r1441 col / rDen col % 65536))) + (1210814120585491286303924 * (r478 col / rDen col % 65536) + 1161834272604509885368692 * (r962 col / rDen col % 65536) + 1201134100676327218845489 * (r1451 col / rDen col % 65536))) + (1237556670111652134904496 * (r488 col / rDen col % 65536) + 1245339677301032604633752 * (r972 col / rDen col % 65536) + 1232803526886374783897096 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177139703688758708013228120 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_821 (col : Nat) : specialized821 col = jrNat 821 col := by
  rfl

def alphaSpecial821 (b : Nat) : Nat :=
  sumNat (fun j => (specialized821 (20*b+j) - if 821 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_821 (b : Nat) : alphaPart 821 b = alphaSpecial821 b := by
  unfold alphaPart alphaSpecial821
  simp only [specialized_correct_821]

theorem alpha_part_821_0 : alphaPart 821 0 = 6117267579440981397410261 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_1 : alphaPart 821 1 = 4307433465689648592319006 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_2 : alphaPart 821 2 = 5930459714737509443219151 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_3 : alphaPart 821 3 = 6041882196055412910225231 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_4 : alphaPart 821 4 = 6435773986363800522216064 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_5 : alphaPart 821 5 = 6502751601021720021489838 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_6 : alphaPart 821 6 = 4862848665052251731764363 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_7 : alphaPart 821 7 = 6140286455842479085335966 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_8 : alphaPart 821 8 = 4549787392236853460527396 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_9 : alphaPart 821 9 = 5807158767738404980282585 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_10 : alphaPart 821 10 = 5699795920744167656091222 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_11 : alphaPart 821 11 = 4999025910338768500765231 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_12 : alphaPart 821 12 = 4737695550610811978447894 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_13 : alphaPart 821 13 = 7200903960632214149613759 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_14 : alphaPart 821 14 = 5353986822780208394531253 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_15 : alphaPart 821 15 = 6248307112198902359717943 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_16 : alphaPart 821 16 = 6458824526103721773950005 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_17 : alphaPart 821 17 = 5777548148516609210065841 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_18 : alphaPart 821 18 = 4686498768052591837912548 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_19 : alphaPart 821 19 = 4625577875112556051262272 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_20 : alphaPart 821 20 = 6224083384517905126152085 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_21 : alphaPart 821 21 = 5475242637141213395370213 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_22 : alphaPart 821 22 = 5032648237563899265744605 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_23 : alphaPart 821 23 = 3713899291253209740255692 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_24 : alphaPart 821 24 = 5548648320623724034729743 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_25 : alphaPart 821 25 = 5736954348383292838751303 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_26 : alphaPart 821 26 = 6143415510954431062431330 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_27 : alphaPart 821 27 = 5996958864694637771137641 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_28 : alphaPart 821 28 = 4646239132835045312727730 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_29 : alphaPart 821 29 = 6986057896601450125423641 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_30 : alphaPart 821 30 = 4951935769860605318322897 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_31 : alphaPart 821 31 = 6122497020890461143055049 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_32 : alphaPart 821 32 = 4384923971748721844926751 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_33 : alphaPart 821 33 = 6360116696391547291926551 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_34 : alphaPart 821 34 = 6647030152164618374704847 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_35 : alphaPart 821 35 = 5654630493014128668626132 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_36 : alphaPart 821 36 = 4755161588083704109154040 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_37 : alphaPart 821 37 = 5183954761780311633519470 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_38 : alphaPart 821 38 = 4481954640685628008597230 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_39 : alphaPart 821 39 = 5393059742488815471219516 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_40 : alphaPart 821 40 = 5573828165812973212576688 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_41 : alphaPart 821 41 = 6997249239737149007152451 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_42 : alphaPart 821 42 = 5150077454842742920941900 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_43 : alphaPart 821 43 = 7658757445381110237385216 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_44 : alphaPart 821 44 = 5075988806501679061679142 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_45 : alphaPart 821 45 = 6413857814330088623322950 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_46 : alphaPart 821 46 = 5572081539212314877987469 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_47 : alphaPart 821 47 = 4842340476843410638566858 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_48 : alphaPart 821 48 = 4291589577749491314361804 := by
  rw [alpha_special_eq_821]
  decide +kernel
theorem alpha_part_821_49 : alphaPart 821 49 = 5586602422939835569402156 := by
  rw [alpha_special_eq_821]
  decide +kernel

def alphaValues821 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6117267579440981397410261 else (if b < 2 then 4307433465689648592319006 else 5930459714737509443219151)) else (if b < 4 then 6041882196055412910225231 else (if b < 5 then 6435773986363800522216064 else 6502751601021720021489838))) else (if b < 9 then (if b < 7 then 4862848665052251731764363 else (if b < 8 then 6140286455842479085335966 else 4549787392236853460527396)) else (if b < 10 then 5807158767738404980282585 else (if b < 11 then 5699795920744167656091222 else 4999025910338768500765231)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4737695550610811978447894 else (if b < 14 then 7200903960632214149613759 else 5353986822780208394531253)) else (if b < 16 then 6248307112198902359717943 else (if b < 17 then 6458824526103721773950005 else 5777548148516609210065841))) else (if b < 21 then (if b < 19 then 4686498768052591837912548 else (if b < 20 then 4625577875112556051262272 else 6224083384517905126152085)) else (if b < 23 then (if b < 22 then 5475242637141213395370213 else 5032648237563899265744605) else (if b < 24 then 3713899291253209740255692 else 5548648320623724034729743))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5736954348383292838751303 else (if b < 27 then 6143415510954431062431330 else 5996958864694637771137641)) else (if b < 29 then 4646239132835045312727730 else (if b < 30 then 6986057896601450125423641 else 4951935769860605318322897))) else (if b < 34 then (if b < 32 then 6122497020890461143055049 else (if b < 33 then 4384923971748721844926751 else 6360116696391547291926551)) else (if b < 35 then 6647030152164618374704847 else (if b < 36 then 5654630493014128668626132 else 4755161588083704109154040)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5183954761780311633519470 else (if b < 39 then 4481954640685628008597230 else 5393059742488815471219516)) else (if b < 41 then 5573828165812973212576688 else (if b < 42 then 6997249239737149007152451 else 5150077454842742920941900))) else (if b < 46 then (if b < 44 then 7658757445381110237385216 else (if b < 45 then 5075988806501679061679142 else 6413857814330088623322950)) else (if b < 48 then (if b < 47 then 5572081539212314877987469 else 4842340476843410638566858) else (if b < 49 then 4291589577749491314361804 else 5586602422939835569402156))))))

theorem alpha_row_821 : alphaRow 821 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 821 380000000000000000000000000 alphaValues821
  · intro b
    fin_cases b
    · exact alpha_part_821_0
    · exact alpha_part_821_1
    · exact alpha_part_821_2
    · exact alpha_part_821_3
    · exact alpha_part_821_4
    · exact alpha_part_821_5
    · exact alpha_part_821_6
    · exact alpha_part_821_7
    · exact alpha_part_821_8
    · exact alpha_part_821_9
    · exact alpha_part_821_10
    · exact alpha_part_821_11
    · exact alpha_part_821_12
    · exact alpha_part_821_13
    · exact alpha_part_821_14
    · exact alpha_part_821_15
    · exact alpha_part_821_16
    · exact alpha_part_821_17
    · exact alpha_part_821_18
    · exact alpha_part_821_19
    · exact alpha_part_821_20
    · exact alpha_part_821_21
    · exact alpha_part_821_22
    · exact alpha_part_821_23
    · exact alpha_part_821_24
    · exact alpha_part_821_25
    · exact alpha_part_821_26
    · exact alpha_part_821_27
    · exact alpha_part_821_28
    · exact alpha_part_821_29
    · exact alpha_part_821_30
    · exact alpha_part_821_31
    · exact alpha_part_821_32
    · exact alpha_part_821_33
    · exact alpha_part_821_34
    · exact alpha_part_821_35
    · exact alpha_part_821_36
    · exact alpha_part_821_37
    · exact alpha_part_821_38
    · exact alpha_part_821_39
    · exact alpha_part_821_40
    · exact alpha_part_821_41
    · exact alpha_part_821_42
    · exact alpha_part_821_43
    · exact alpha_part_821_44
    · exact alpha_part_821_45
    · exact alpha_part_821_46
    · exact alpha_part_821_47
    · exact alpha_part_821_48
    · exact alpha_part_821_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
