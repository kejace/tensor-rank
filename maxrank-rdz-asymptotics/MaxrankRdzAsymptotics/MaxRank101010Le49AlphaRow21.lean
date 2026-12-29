module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized21 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246998119414597998441372 * (r0 col / rDen col % 65536) + 1404912176516991742876200 * (r492 col / rDen col % 65536) + 1223016025085431074417382 * (r981 col / rDen col % 65536))) + (1112446619066968333889776 * (r10 col / rDen col % 65536) + 1252514206666687633144576 * (r502 col / rDen col % 65536) + 1080359165483036586603776 * (r991 col / rDen col % 65536))) + (1364305826122236328828996 * (r20 col / rDen col % 65536) + 1161668667556876718612808 * (r512 col / rDen col % 65536) + 1152223370904300872674336 * (r1001 col / rDen col % 65536))) + (1254080697576717395549271 * (r30 col / rDen col % 65536) + 914903825322007251856942 * (r522 col / rDen col % 65536) + 1161620913134383604687746 * (r1011 col / rDen col % 65536))) + (1289554931302499924827276 * (r40 col / rDen col % 65536) + 1050647184253442049938656 * (r532 col / rDen col % 65536) + 1175132307924658853954176 * (r1021 col / rDen col % 65536))) + (1176620524588874528379382 * (r50 col / rDen col % 65536) + 1232672627711970948045478 * (r542 col / rDen col % 65536) + 1074661884142527712717033 * (r1031 col / rDen col % 65536))) + (1379721677857624686046311 * (r60 col / rDen col % 65536) + 1398822998059216875976871 * (r552 col / rDen col % 65536) + 1293734346012131402439609 * (r1041 col / rDen col % 65536))) + (1225999751272412520900541 * (r70 col / rDen col % 65536) + 1251782523236724327851872 * (r562 col / rDen col % 65536) + 1241710761568349621806816 * (r1051 col / rDen col % 65536))) + (1163844892205464700233648 * (r80 col / rDen col % 65536) + 1406966975218047333751762 * (r572 col / rDen col % 65536) + 1184875501916802402956128 * (r1061 col / rDen col % 65536))) + (1211827990953355800840517 * (r90 col / rDen col % 65536) + 1226247377085348776869608 * (r582 col / rDen col % 65536) + 1246594651583296023841288 * (r1071 col / rDen col % 65536))) + (1119595141080205488967486 * (r100 col / rDen col % 65536) + 1184763873597920368430110 * (r592 col / rDen col % 65536) + 1243186273785530961745636 * (r1081 col / rDen col % 65536))) + (1217846070428641523270704 * (r110 col / rDen col % 65536) + 1190751689096655005945497 * (r602 col / rDen col % 65536) + 1192392703717517198857648 * (r1091 col / rDen col % 65536))) + (947881731282288200298821 * (r120 col / rDen col % 65536) + 1476315700614952146570961 * (r612 col / rDen col % 65536) + 1003740177361544162700589 * (r1101 col / rDen col % 65536))) + (1204346040986135682756776 * (r130 col / rDen col % 65536) + 1234706059347768000916164 * (r622 col / rDen col % 65536) + 1193102594424856167689376 * (r1111 col / rDen col % 65536))) + (1214813244149813492877472 * (r140 col / rDen col % 65536) + 1208919590720537130630472 * (r632 col / rDen col % 65536) + 1208661143522041505698000 * (r1121 col / rDen col % 65536))) + (1181543048622393245029315 * (r150 col / rDen col % 65536) + 1220849718368673137346936 * (r642 col / rDen col % 65536) + 1156481741738244698008936 * (r1131 col / rDen col % 65536))) + (1121886320161349859611526 * (r160 col / rDen col % 65536) + 1279614010886372511384176 * (r652 col / rDen col % 65536) + 1154491429034574974638056 * (r1141 col / rDen col % 65536))) + (1048327643147615704049243 * (r170 col / rDen col % 65536) + 907222380158937491009152 * (r662 col / rDen col % 65536) + 1355446774171657575392128 * (r1151 col / rDen col % 65536))) + (1104916679196043338016452 * (r180 col / rDen col % 65536) + 1307606630601833998928632 * (r672 col / rDen col % 65536) + 877737431937308800867342 * (r1161 col / rDen col % 65536))) + (1348511444085212323072576 * (r190 col / rDen col % 65536) + 1203775178972595184223776 * (r682 col / rDen col % 65536) + 1203525957636158396885320 * (r1171 col / rDen col % 65536))) + (1219645608780790477624938 * (r200 col / rDen col % 65536) + 1276836200244688477690210 * (r692 col / rDen col % 65536) + 1248166178208035966293573 * (r1181 col / rDen col % 65536))) + (1146352756961914568504896 * (r210 col / rDen col % 65536) + 1170693737193980626190016 * (r702 col / rDen col % 65536) + 1282246469324583770260876 * (r1191 col / rDen col % 65536))) + (1041878877135795698597378 * (r220 col / rDen col % 65536) + 1379197910300988449482322 * (r712 col / rDen col % 65536) + 1035484815584355077876729 * (r1201 col / rDen col % 65536))) + (1274416772066189854681624 * (r230 col / rDen col % 65536) + 1218165310155655766418856 * (r722 col / rDen col % 65536) + 1258043140979804889743516 * (r1211 col / rDen col % 65536))) + (1029342669686285851866721 * (r240 col / rDen col % 65536) + 1139850689898282199932496 * (r732 col / rDen col % 65536) + 1315436487709141687925712 * (r1221 col / rDen col % 65536))) + (1138376897963645078588361 * (r250 col / rDen col % 65536) + 1284638899327139036563111 * (r742 col / rDen col % 65536) + 1120003540565639122384207 * (r1231 col / rDen col % 65536))) + (1209462192185845652724800 * (r260 col / rDen col % 65536) + 1201577162117914501226752 * (r752 col / rDen col % 65536) + 1206188448448811267583040 * (r1241 col / rDen col % 65536))) + (1223443002398575844842177 * (r270 col / rDen col % 65536) + 1208076235772611748317226 * (r762 col / rDen col % 65536) + 1186758986019927703919626 * (r1251 col / rDen col % 65536))) + (1214169416764044685250842 * (r280 col / rDen col % 65536) + 1209262926711072751104045 * (r772 col / rDen col % 65536) + 1228621545155806749161890 * (r1261 col / rDen col % 65536))) + (1210989050598273024361476 * (r290 col / rDen col % 65536) + 1238485824691052786941236 * (r782 col / rDen col % 65536) + 1218068055664088311970981 * (r1271 col / rDen col % 65536))) + (1251915688956248452816142 * (r300 col / rDen col % 65536) + 1228383785581117499860758 * (r792 col / rDen col % 65536) + 1244851232020941753343269 * (r1281 col / rDen col % 65536))) + (1229609018503899690664277 * (r310 col / rDen col % 65536) + 1190862816340744193283185 * (r802 col / rDen col % 65536) + 1092014949601801088826197 * (r1291 col / rDen col % 65536))) + (1354851760211972894541583 * (r320 col / rDen col % 65536) + 1002290990666774204390446 * (r812 col / rDen col % 65536) + 1067693247538635573236786 * (r1301 col / rDen col % 65536))) + (1151619926369318247828872 * (r330 col / rDen col % 65536) + 1008032777347559403154110 * (r822 col / rDen col % 65536) + 1291703030724972523658352 * (r1311 col / rDen col % 65536))) + (1208303516278088319671602 * (r340 col / rDen col % 65536) + 1214595176300337427496782 * (r832 col / rDen col % 65536) + 1208893599380146828868855 * (r1321 col / rDen col % 65536))) + (1204157593912727669323828 * (r350 col / rDen col % 65536) + 1210916146236353344108060 * (r842 col / rDen col % 65536) + 1179967506823318256066668 * (r1331 col / rDen col % 65536))) + (1111955217127445289226208 * (r360 col / rDen col % 65536) + 1143439953646000518620498 * (r852 col / rDen col % 65536) + 1266781710221659313774192 * (r1341 col / rDen col % 65536))) + (1246052505546458260004560 * (r370 col / rDen col % 65536) + 1265747901048718012506451 * (r862 col / rDen col % 65536) + 1442993787041773837630576 * (r1351 col / rDen col % 65536))) + (1209098197782951376170046 * (r380 col / rDen col % 65536) + 1210094563095603315745306 * (r872 col / rDen col % 65536) + 1210687928528192364728635 * (r1361 col / rDen col % 65536))) + (1214027616492507762961720 * (r390 col / rDen col % 65536) + 1200472469020481763437728 * (r882 col / rDen col % 65536) + 1184250069434988305033264 * (r1371 col / rDen col % 65536))) + (1278880232579677754813149 * (r400 col / rDen col % 65536) + 1094538076774060258939069 * (r892 col / rDen col % 65536) + 1183221836109632922367737 * (r1381 col / rDen col % 65536))) + (1252865648112300263221574 * (r410 col / rDen col % 65536) + 1240080296763577236469036 * (r902 col / rDen col % 65536) + 1236922506887985129601096 * (r1391 col / rDen col % 65536))) + (1156331799869683126485952 * (r420 col / rDen col % 65536) + 1145485012824327044386582 * (r912 col / rDen col % 65536) + 1333654449450829124432512 * (r1401 col / rDen col % 65536))) + (1085738870659454005093826 * (r430 col / rDen col % 65536) + 1234383028922397774296196 * (r922 col / rDen col % 65536) + 1160325779298029661189426 * (r1411 col / rDen col % 65536))) + (1241337134988675476502832 * (r440 col / rDen col % 65536) + 1107794980281025301106907 * (r932 col / rDen col % 65536) + 1192512987516415499729680 * (r1421 col / rDen col % 65536))) + (1210079279178058763216128 * (r450 col / rDen col % 65536) + 1233416428156316098698532 * (r942 col / rDen col % 65536) + 1216635194016371333100544 * (r1431 col / rDen col % 65536))) + (1208852048999839502953347 * (r460 col / rDen col % 65536) + 1207223823648569642698436 * (r952 col / rDen col % 65536) + 1222492690297741724397516 * (r1441 col / rDen col % 65536))) + (1210814120585491286303924 * (r470 col / rDen col % 65536) + 1174467557818166769344364 * (r962 col / rDen col % 65536) + 1203224391055427913084135 * (r1451 col / rDen col % 65536))) + (1237556670111652134904496 * (r480 col / rDen col % 65536) + 1156413291552768174516476 * (r972 col / rDen col % 65536) + 1174491709832609854294676 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176453311279266125203936168 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_21 (col : Nat) : specialized21 col = jrNat 21 col := by
  rfl

def alphaSpecial21 (b : Nat) : Nat :=
  sumNat (fun j => (specialized21 (20*b+j) - if 21 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_21 (b : Nat) : alphaPart 21 b = alphaSpecial21 b := by
  unfold alphaPart alphaSpecial21
  simp only [specialized_correct_21]

theorem alpha_part_21_0 : alphaPart 21 0 = 5464664839150636860103496 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_1 : alphaPart 21 1 = 5118272773085161119960868 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_2 : alphaPart 21 2 = 5864494640323238118827070 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_3 : alphaPart 21 3 = 4146628244386074673691229 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_4 : alphaPart 21 4 = 4554565379631937290815215 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_5 : alphaPart 21 5 = 4852022588650360039154137 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_6 : alphaPart 21 6 = 4412860888560136117493318 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_7 : alphaPart 21 7 = 4780715630799270677197485 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_8 : alphaPart 21 8 = 4300139139586720099852206 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_9 : alphaPart 21 9 = 4580437215502855142356523 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_10 : alphaPart 21 10 = 6349098677024819922533564 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_11 : alphaPart 21 11 = 3110604850488867468432608 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_12 : alphaPart 21 12 = 5384989452907478408834760 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_13 : alphaPart 21 13 = 5911454088868484142928214 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_14 : alphaPart 21 14 = 5229665776283572933893303 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_15 : alphaPart 21 15 = 5786781168311378195604903 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_16 : alphaPart 21 16 = 3510439937491032147537474 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_17 : alphaPart 21 17 = 4899611748205652923584108 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_18 : alphaPart 21 18 = 5001991233907975543896535 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_19 : alphaPart 21 19 = 4583313522764703475298079 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_20 : alphaPart 21 20 = 5558238080658095698771613 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_21 : alphaPart 21 21 = 5208532043982271601201139 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_22 : alphaPart 21 22 = 7157080100902052989428137 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_23 : alphaPart 21 23 = 5367498840986269944164923 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_24 : alphaPart 21 24 = 7803939941631643166293509 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_25 : alphaPart 21 25 = 4568781693763937570728023 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_26 : alphaPart 21 26 = 5426605258330782518665876 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_27 : alphaPart 21 27 = 5482902999700778063729788 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_28 : alphaPart 21 28 = 4447305734255274022599333 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_29 : alphaPart 21 29 = 5829203079451744548543561 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_30 : alphaPart 21 30 = 5887181114665084209667509 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_31 : alphaPart 21 31 = 4998997963474097178108988 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_32 : alphaPart 21 32 = 4394364017717403692181870 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_33 : alphaPart 21 33 = 6721213816445330022432277 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_34 : alphaPart 21 34 = 3448069417462742337629754 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_35 : alphaPart 21 35 = 4664605967328329490222512 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_36 : alphaPart 21 36 = 6573321140934573340847860 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_37 : alphaPart 21 37 = 5184845610653617618611415 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_38 : alphaPart 21 38 = 4796911777906597317940518 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_39 : alphaPart 21 39 = 4881814934234664282268872 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_40 : alphaPart 21 40 = 7025463508363081777269124 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_41 : alphaPart 21 41 = 4649220676012871959016171 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_42 : alphaPart 21 42 = 7614175473508620563547466 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_43 : alphaPart 21 43 = 4530991542252417875967608 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_44 : alphaPart 21 44 = 4449905935303679965342859 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_45 : alphaPart 21 45 = 5697874227451844369639601 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_46 : alphaPart 21 46 = 5789518080824373331351803 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_47 : alphaPart 21 47 = 4433130248909871643033938 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_48 : alphaPart 21 48 = 5795008772159779768981867 := by
  rw [alpha_special_eq_21]
  decide +kernel
theorem alpha_part_21_49 : alphaPart 21 49 = 5659654703525434518836072 := by
  rw [alpha_special_eq_21]
  decide +kernel

def alphaValues21 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5464664839150636860103496 else (if b < 2 then 5118272773085161119960868 else 5864494640323238118827070)) else (if b < 4 then 4146628244386074673691229 else (if b < 5 then 4554565379631937290815215 else 4852022588650360039154137))) else (if b < 9 then (if b < 7 then 4412860888560136117493318 else (if b < 8 then 4780715630799270677197485 else 4300139139586720099852206)) else (if b < 10 then 4580437215502855142356523 else (if b < 11 then 6349098677024819922533564 else 3110604850488867468432608)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5384989452907478408834760 else (if b < 14 then 5911454088868484142928214 else 5229665776283572933893303)) else (if b < 16 then 5786781168311378195604903 else (if b < 17 then 3510439937491032147537474 else 4899611748205652923584108))) else (if b < 21 then (if b < 19 then 5001991233907975543896535 else (if b < 20 then 4583313522764703475298079 else 5558238080658095698771613)) else (if b < 23 then (if b < 22 then 5208532043982271601201139 else 7157080100902052989428137) else (if b < 24 then 5367498840986269944164923 else 7803939941631643166293509))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4568781693763937570728023 else (if b < 27 then 5426605258330782518665876 else 5482902999700778063729788)) else (if b < 29 then 4447305734255274022599333 else (if b < 30 then 5829203079451744548543561 else 5887181114665084209667509))) else (if b < 34 then (if b < 32 then 4998997963474097178108988 else (if b < 33 then 4394364017717403692181870 else 6721213816445330022432277)) else (if b < 35 then 3448069417462742337629754 else (if b < 36 then 4664605967328329490222512 else 6573321140934573340847860)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5184845610653617618611415 else (if b < 39 then 4796911777906597317940518 else 4881814934234664282268872)) else (if b < 41 then 7025463508363081777269124 else (if b < 42 then 4649220676012871959016171 else 7614175473508620563547466))) else (if b < 46 then (if b < 44 then 4530991542252417875967608 else (if b < 45 then 4449905935303679965342859 else 5697874227451844369639601)) else (if b < 48 then (if b < 47 then 5789518080824373331351803 else 4433130248909871643033938) else (if b < 49 then 5795008772159779768981867 else 5659654703525434518836072))))))

theorem alpha_row_21 : alphaRow 21 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 21 380000000000000000000000000 alphaValues21
  · intro b
    fin_cases b
    · exact alpha_part_21_0
    · exact alpha_part_21_1
    · exact alpha_part_21_2
    · exact alpha_part_21_3
    · exact alpha_part_21_4
    · exact alpha_part_21_5
    · exact alpha_part_21_6
    · exact alpha_part_21_7
    · exact alpha_part_21_8
    · exact alpha_part_21_9
    · exact alpha_part_21_10
    · exact alpha_part_21_11
    · exact alpha_part_21_12
    · exact alpha_part_21_13
    · exact alpha_part_21_14
    · exact alpha_part_21_15
    · exact alpha_part_21_16
    · exact alpha_part_21_17
    · exact alpha_part_21_18
    · exact alpha_part_21_19
    · exact alpha_part_21_20
    · exact alpha_part_21_21
    · exact alpha_part_21_22
    · exact alpha_part_21_23
    · exact alpha_part_21_24
    · exact alpha_part_21_25
    · exact alpha_part_21_26
    · exact alpha_part_21_27
    · exact alpha_part_21_28
    · exact alpha_part_21_29
    · exact alpha_part_21_30
    · exact alpha_part_21_31
    · exact alpha_part_21_32
    · exact alpha_part_21_33
    · exact alpha_part_21_34
    · exact alpha_part_21_35
    · exact alpha_part_21_36
    · exact alpha_part_21_37
    · exact alpha_part_21_38
    · exact alpha_part_21_39
    · exact alpha_part_21_40
    · exact alpha_part_21_41
    · exact alpha_part_21_42
    · exact alpha_part_21_43
    · exact alpha_part_21_44
    · exact alpha_part_21_45
    · exact alpha_part_21_46
    · exact alpha_part_21_47
    · exact alpha_part_21_48
    · exact alpha_part_21_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
