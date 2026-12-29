module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized291 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (825019031024625159584308 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r981 col / rDen col % 65536))) + (1168761101721596412348016 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r991 col / rDen col % 65536))) + (1247785878534684487318618 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1001 col / rDen col % 65536))) + (1109696271073231276037488 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1011 col / rDen col % 65536))) + (1152264656602261047379813 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1021 col / rDen col % 65536))) + (1213981750832438733617110 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1031 col / rDen col % 65536))) + (817744698559699014372821 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1041 col / rDen col % 65536))) + (1122177716029483744125727 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1051 col / rDen col % 65536))) + (1496834920745200979501365 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1061 col / rDen col % 65536))) + (1198869564074789882160163 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1071 col / rDen col % 65536))) + (1113657046473770819464932 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1081 col / rDen col % 65536))) + (1204217058526101704623977 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1091 col / rDen col % 65536))) + (1293423082905804196886411 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1101 col / rDen col % 65536))) + (1256679575560240600592492 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1111 col / rDen col % 65536))) + (1212040748806236507529060 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1121 col / rDen col % 65536))) + (1234148040237221208234339 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1131 col / rDen col % 65536))) + (1197289671046859491807376 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1141 col / rDen col % 65536))) + (1270336996959641853930150 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1151 col / rDen col % 65536))) + (1205341018347910856961488 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1161 col / rDen col % 65536))) + (1404236736974650822022176 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1171 col / rDen col % 65536))) + (1175109378097896759434890 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1181 col / rDen col % 65536))) + (1212388952090150955899744 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1191 col / rDen col % 65536))) + (1149405762811250148746952 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1201 col / rDen col % 65536))) + (1237944458291197561981132 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1211 col / rDen col % 65536))) + (1196492238105525133083166 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1221 col / rDen col % 65536))) + (1365823964472137033259101 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1231 col / rDen col % 65536))) + (1226766086167092963905424 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1241 col / rDen col % 65536))) + (1204016490322650284089954 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1251 col / rDen col % 65536))) + (1211455160936415893819977 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1261 col / rDen col % 65536))) + (1213725281315220099658796 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1271 col / rDen col % 65536))) + (1273182591125865474343730 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1281 col / rDen col % 65536))) + (1203493609150525851697717 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1291 col / rDen col % 65536))) + (1275918059789106747688588 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1301 col / rDen col % 65536))) + (1129499079109420597644441 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1311 col / rDen col % 65536))) + (1166402092258143300524806 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1321 col / rDen col % 65536))) + (1218003224587743010459726 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1331 col / rDen col % 65536))) + (1138170018567387722894144 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1341 col / rDen col % 65536))) + (1199248931425765876932883 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1351 col / rDen col % 65536))) + (1207966201505346864803296 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1361 col / rDen col % 65536))) + (1215544266373389382448140 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1371 col / rDen col % 65536))) + (876823384894700959133260 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1381 col / rDen col % 65536))) + (1213372870942795650132727 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1391 col / rDen col % 65536))) + (1210262451832425047126947 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1401 col / rDen col % 65536))) + (1249394475795497055604108 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1411 col / rDen col % 65536))) + (1276572391097783275480379 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1421 col / rDen col % 65536))) + (1181383681504668236583517 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1431 col / rDen col % 65536))) + (1209135078577759181128890 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1441 col / rDen col % 65536))) + (1275041268858618904413948 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1451 col / rDen col % 65536))) + (1178220637879979087237568 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177415665773023505098616854 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_291 (col : Nat) : specialized291 col = jrNat 291 col := by
  rfl

def alphaSpecial291 (b : Nat) : Nat :=
  sumNat (fun j => (specialized291 (20*b+j) - if 291 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_291 (b : Nat) : alphaPart 291 b = alphaSpecial291 b := by
  unfold alphaPart alphaSpecial291
  simp only [specialized_correct_291]

theorem alpha_part_291_0 : alphaPart 291 0 = 5067834009661041002905247 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_1 : alphaPart 291 1 = 5493350848241636121299844 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_2 : alphaPart 291 2 = 5013181456725040458885357 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_3 : alphaPart 291 3 = 5049129345873565868081427 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_4 : alphaPart 291 4 = 6558456867314317999948970 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_5 : alphaPart 291 5 = 5121361344248741305432903 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_6 : alphaPart 291 6 = 4335554256423734561488579 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_7 : alphaPart 291 7 = 4453828525699145144503375 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_8 : alphaPart 291 8 = 6411813920595712982713026 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_9 : alphaPart 291 9 = 5808119258916467430550801 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_10 : alphaPart 291 10 = 4387396612362336349204040 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_11 : alphaPart 291 11 = 4288486667415222523098279 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_12 : alphaPart 291 12 = 6277387992558701357052601 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_13 : alphaPart 291 13 = 5606153064647622728157937 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_14 : alphaPart 291 14 = 6362431488386781416220748 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_15 : alphaPart 291 15 = 4588819088918848658876913 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_16 : alphaPart 291 16 = 5044567666444288119629200 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_17 : alphaPart 291 17 = 4884898389114426073758196 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_18 : alphaPart 291 18 = 5995743888683040270267256 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_19 : alphaPart 291 19 = 5756283576677015759751848 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_20 : alphaPart 291 20 = 4624366099981186255897160 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_21 : alphaPart 291 21 = 5569412963611875061360007 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_22 : alphaPart 291 22 = 4680391620372711259524733 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_23 : alphaPart 291 23 = 7076197614127110764825508 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_24 : alphaPart 291 24 = 4265580237950085457539704 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_25 : alphaPart 291 25 = 6012163159779989844305978 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_26 : alphaPart 291 26 = 5820509289172759420433095 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_27 : alphaPart 291 27 = 6160179925495047114624047 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_28 : alphaPart 291 28 = 6676965545885823104342896 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_29 : alphaPart 291 29 = 4967019826413099217845823 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_30 : alphaPart 291 30 = 5675251512626590505550809 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_31 : alphaPart 291 31 = 5408222265280410689950900 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_32 : alphaPart 291 32 = 4648916640581086352509984 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_33 : alphaPart 291 33 = 6403925941669741548783124 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_34 : alphaPart 291 34 = 4884242751879975967976213 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_35 : alphaPart 291 35 = 6310912255337803336096915 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_36 : alphaPart 291 36 = 5557898797560175999587019 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_37 : alphaPart 291 37 = 6340116963063294031937414 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_38 : alphaPart 291 38 = 4606530433255800802415796 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_39 : alphaPart 291 39 = 6320675765873628189838784 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_40 : alphaPart 291 40 = 5665668610986322629951002 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_41 : alphaPart 291 41 = 6415692034214328487969802 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_42 : alphaPart 291 42 = 5838571253043363444591680 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_43 : alphaPart 291 43 = 5637624512689600615508621 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_44 : alphaPart 291 44 = 5467319665810811592227987 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_45 : alphaPart 291 45 = 5008542391263468216724982 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_46 : alphaPart 291 46 = 5821179516748642165027299 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_47 : alphaPart 291 47 = 5482322310635919574054602 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_48 : alphaPart 291 48 = 5875480638322239749840753 := by
  rw [alpha_special_eq_291]
  decide +kernel
theorem alpha_part_291_49 : alphaPart 291 49 = 6270231042883866407247202 := by
  rw [alpha_special_eq_291]
  decide +kernel

def alphaValues291 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5067834009661041002905247 else (if b < 2 then 5493350848241636121299844 else 5013181456725040458885357)) else (if b < 4 then 5049129345873565868081427 else (if b < 5 then 6558456867314317999948970 else 5121361344248741305432903))) else (if b < 9 then (if b < 7 then 4335554256423734561488579 else (if b < 8 then 4453828525699145144503375 else 6411813920595712982713026)) else (if b < 10 then 5808119258916467430550801 else (if b < 11 then 4387396612362336349204040 else 4288486667415222523098279)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6277387992558701357052601 else (if b < 14 then 5606153064647622728157937 else 6362431488386781416220748)) else (if b < 16 then 4588819088918848658876913 else (if b < 17 then 5044567666444288119629200 else 4884898389114426073758196))) else (if b < 21 then (if b < 19 then 5995743888683040270267256 else (if b < 20 then 5756283576677015759751848 else 4624366099981186255897160)) else (if b < 23 then (if b < 22 then 5569412963611875061360007 else 4680391620372711259524733) else (if b < 24 then 7076197614127110764825508 else 4265580237950085457539704))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6012163159779989844305978 else (if b < 27 then 5820509289172759420433095 else 6160179925495047114624047)) else (if b < 29 then 6676965545885823104342896 else (if b < 30 then 4967019826413099217845823 else 5675251512626590505550809))) else (if b < 34 then (if b < 32 then 5408222265280410689950900 else (if b < 33 then 4648916640581086352509984 else 6403925941669741548783124)) else (if b < 35 then 4884242751879975967976213 else (if b < 36 then 6310912255337803336096915 else 5557898797560175999587019)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6340116963063294031937414 else (if b < 39 then 4606530433255800802415796 else 6320675765873628189838784)) else (if b < 41 then 5665668610986322629951002 else (if b < 42 then 6415692034214328487969802 else 5838571253043363444591680))) else (if b < 46 then (if b < 44 then 5637624512689600615508621 else (if b < 45 then 5467319665810811592227987 else 5008542391263468216724982)) else (if b < 48 then (if b < 47 then 5821179516748642165027299 else 5482322310635919574054602) else (if b < 49 then 5875480638322239749840753 else 6270231042883866407247202))))))

theorem alpha_row_291 : alphaRow 291 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 291 380000000000000000000000000 alphaValues291
  · intro b
    fin_cases b
    · exact alpha_part_291_0
    · exact alpha_part_291_1
    · exact alpha_part_291_2
    · exact alpha_part_291_3
    · exact alpha_part_291_4
    · exact alpha_part_291_5
    · exact alpha_part_291_6
    · exact alpha_part_291_7
    · exact alpha_part_291_8
    · exact alpha_part_291_9
    · exact alpha_part_291_10
    · exact alpha_part_291_11
    · exact alpha_part_291_12
    · exact alpha_part_291_13
    · exact alpha_part_291_14
    · exact alpha_part_291_15
    · exact alpha_part_291_16
    · exact alpha_part_291_17
    · exact alpha_part_291_18
    · exact alpha_part_291_19
    · exact alpha_part_291_20
    · exact alpha_part_291_21
    · exact alpha_part_291_22
    · exact alpha_part_291_23
    · exact alpha_part_291_24
    · exact alpha_part_291_25
    · exact alpha_part_291_26
    · exact alpha_part_291_27
    · exact alpha_part_291_28
    · exact alpha_part_291_29
    · exact alpha_part_291_30
    · exact alpha_part_291_31
    · exact alpha_part_291_32
    · exact alpha_part_291_33
    · exact alpha_part_291_34
    · exact alpha_part_291_35
    · exact alpha_part_291_36
    · exact alpha_part_291_37
    · exact alpha_part_291_38
    · exact alpha_part_291_39
    · exact alpha_part_291_40
    · exact alpha_part_291_41
    · exact alpha_part_291_42
    · exact alpha_part_291_43
    · exact alpha_part_291_44
    · exact alpha_part_291_45
    · exact alpha_part_291_46
    · exact alpha_part_291_47
    · exact alpha_part_291_48
    · exact alpha_part_291_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
