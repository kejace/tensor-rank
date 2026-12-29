module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized231 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r493 col / rDen col % 65536) + 1198599645621934722609959 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r503 col / rDen col % 65536) + 1110315855454424708138949 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r513 col / rDen col % 65536) + 1135870736431085272899375 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r523 col / rDen col % 65536) + 1272287069207796188456476 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r533 col / rDen col % 65536) + 1301572553481028034865616 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r543 col / rDen col % 65536) + 1206507125975298312126388 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r553 col / rDen col % 65536) + 1213654837968750527510910 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r563 col / rDen col % 65536) + 1119932380675619639535002 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r573 col / rDen col % 65536) + 1240576277154020074841416 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r583 col / rDen col % 65536) + 1149429085168490697405671 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r593 col / rDen col % 65536) + 1194022330843663923085034 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r603 col / rDen col % 65536) + 1229157416174268596388960 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r613 col / rDen col % 65536) + 1259576509382956408963312 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r623 col / rDen col % 65536) + 1252567444955126468173696 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r633 col / rDen col % 65536) + 1219359357633157056570076 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r643 col / rDen col % 65536) + 1193609690965735259590084 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r653 col / rDen col % 65536) + 1283165812398969808619104 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r663 col / rDen col % 65536) + 1174652801082076456236958 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r673 col / rDen col % 65536) + 1094541980679877921261924 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r683 col / rDen col % 65536) + 1175169373389946448918444 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r693 col / rDen col % 65536) + 1204734906025691290130230 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r703 col / rDen col % 65536) + 1167175387955692892413208 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r713 col / rDen col % 65536) + 1414112893970479842567278 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r723 col / rDen col % 65536) + 1068196233257657157686002 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r733 col / rDen col % 65536) + 1110860446155762770073104 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r743 col / rDen col % 65536) + 1265281974793847111714484 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r753 col / rDen col % 65536) + 1458154493925133262678962 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r763 col / rDen col % 65536) + 1177042018034526421254140 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r773 col / rDen col % 65536) + 1197520423930833431570568 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r783 col / rDen col % 65536) + 1212414434905435709599089 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r793 col / rDen col % 65536) + 1162671873671514420717763 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r803 col / rDen col % 65536) + 1209542341710848807968609 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r813 col / rDen col % 65536) + 1332625175214792459275410 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r823 col / rDen col % 65536) + 1211968508723471960375980 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r833 col / rDen col % 65536) + 1183288137677639699820544 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r843 col / rDen col % 65536) + 1162252555646093313469134 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r853 col / rDen col % 65536) + 1266286135611784696613590 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r863 col / rDen col % 65536) + 1401721483908723326214496 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r873 col / rDen col % 65536) + 1234374937084017906375607 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r883 col / rDen col % 65536) + 1219908414295610696026561 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r893 col / rDen col % 65536) + 1207280732934864130719408 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r903 col / rDen col % 65536) + 1159722168585875803354136 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r913 col / rDen col % 65536) + 1078667637387489803768326 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r923 col / rDen col % 65536) + 1141620958575286859190270 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r933 col / rDen col % 65536) + 1267134866587650853642495 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r943 col / rDen col % 65536) + 1463890039948905775273981 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r953 col / rDen col % 65536) + 1282447089460400710316668 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r963 col / rDen col % 65536) + 1152843660744535975626958 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r973 col / rDen col % 65536) + 1190785391834807615490172 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178555886765765261185071246 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_231 (col : Nat) : specialized231 col = jrNat 231 col := by
  rfl

def alphaSpecial231 (b : Nat) : Nat :=
  sumNat (fun j => (specialized231 (20*b+j) - if 231 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_231 (b : Nat) : alphaPart 231 b = alphaSpecial231 b := by
  unfold alphaPart alphaSpecial231
  simp only [specialized_correct_231]

theorem alpha_part_231_0 : alphaPart 231 0 = 5421229519933009397307447 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_1 : alphaPart 231 1 = 5565347685207004499515742 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_2 : alphaPart 231 2 = 6475711766938403917061209 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_3 : alphaPart 231 3 = 5908259932628791066975309 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_4 : alphaPart 231 4 = 5736385221015977817890684 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_5 : alphaPart 231 5 = 5794920646893252432848283 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_6 : alphaPart 231 6 = 4007430388773159252729064 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_7 : alphaPart 231 7 = 6073676945726069402944286 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_8 : alphaPart 231 8 = 5498473563288450017573075 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_9 : alphaPart 231 9 = 4484052367167554756067467 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_10 : alphaPart 231 10 = 3938199352715027652179079 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_11 : alphaPart 231 11 = 5122352203329607493741936 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_12 : alphaPart 231 12 = 6080080250584045885465191 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_13 : alphaPart 231 13 = 5769085211494521353735571 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_14 : alphaPart 231 14 = 6281093620382141969758767 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_15 : alphaPart 231 15 = 5383357918030363355286001 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_16 : alphaPart 231 16 = 4612421598669782763111263 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_17 : alphaPart 231 17 = 4942106250090631422752198 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_18 : alphaPart 231 18 = 6887835338724098937973432 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_19 : alphaPart 231 19 = 5473975504400266945329553 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_20 : alphaPart 231 20 = 5222378568458528980085152 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_21 : alphaPart 231 21 = 4935484767120730906802488 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_22 : alphaPart 231 22 = 7087601443000793648841442 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_23 : alphaPart 231 23 = 4919089114322235668311076 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_24 : alphaPart 231 24 = 5158215348463121385346250 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_25 : alphaPart 231 25 = 5549621558937405968428729 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_26 : alphaPart 231 26 = 5875301169169273288036500 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_27 : alphaPart 231 27 = 4210789228772914550501396 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_28 : alphaPart 231 28 = 5457853376623951752437589 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_29 : alphaPart 231 29 = 7530199190699673227067969 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_30 : alphaPart 231 30 = 4372959779065178294146724 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_31 : alphaPart 231 31 = 4120257811378122912618711 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_32 : alphaPart 231 32 = 4390934998112333951684326 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_33 : alphaPart 231 33 = 7209967078182493596967690 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_34 : alphaPart 231 34 = 4443312215809263487334674 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_35 : alphaPart 231 35 = 4762837405597050712113409 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_36 : alphaPart 231 36 = 5693156291138649664407557 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_37 : alphaPart 231 37 = 4507436815272598535583664 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_38 : alphaPart 231 38 = 5096556451230533186131054 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_39 : alphaPart 231 39 = 5573064243037725698542922 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_40 : alphaPart 231 40 = 4094654844288375283186735 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_41 : alphaPart 231 41 = 5758891146583297247619383 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_42 : alphaPart 231 42 = 4797224866869581917831010 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_43 : alphaPart 231 43 = 6113619276097666797460279 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_44 : alphaPart 231 44 = 6272501262401022222831569 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_45 : alphaPart 231 45 = 4437112104753804419181878 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_46 : alphaPart 231 46 = 5751307154916370044402302 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_47 : alphaPart 231 47 = 7489028893134592234509752 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_48 : alphaPart 231 48 = 6017017262310763302357888 := by
  rw [alpha_special_eq_231]
  decide +kernel
theorem alpha_part_231_49 : alphaPart 231 49 = 5347446819917269884001950 := by
  rw [alpha_special_eq_231]
  decide +kernel

def alphaValues231 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5421229519933009397307447 else (if b < 2 then 5565347685207004499515742 else 6475711766938403917061209)) else (if b < 4 then 5908259932628791066975309 else (if b < 5 then 5736385221015977817890684 else 5794920646893252432848283))) else (if b < 9 then (if b < 7 then 4007430388773159252729064 else (if b < 8 then 6073676945726069402944286 else 5498473563288450017573075)) else (if b < 10 then 4484052367167554756067467 else (if b < 11 then 3938199352715027652179079 else 5122352203329607493741936)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6080080250584045885465191 else (if b < 14 then 5769085211494521353735571 else 6281093620382141969758767)) else (if b < 16 then 5383357918030363355286001 else (if b < 17 then 4612421598669782763111263 else 4942106250090631422752198))) else (if b < 21 then (if b < 19 then 6887835338724098937973432 else (if b < 20 then 5473975504400266945329553 else 5222378568458528980085152)) else (if b < 23 then (if b < 22 then 4935484767120730906802488 else 7087601443000793648841442) else (if b < 24 then 4919089114322235668311076 else 5158215348463121385346250))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5549621558937405968428729 else (if b < 27 then 5875301169169273288036500 else 4210789228772914550501396)) else (if b < 29 then 5457853376623951752437589 else (if b < 30 then 7530199190699673227067969 else 4372959779065178294146724))) else (if b < 34 then (if b < 32 then 4120257811378122912618711 else (if b < 33 then 4390934998112333951684326 else 7209967078182493596967690)) else (if b < 35 then 4443312215809263487334674 else (if b < 36 then 4762837405597050712113409 else 5693156291138649664407557)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4507436815272598535583664 else (if b < 39 then 5096556451230533186131054 else 5573064243037725698542922)) else (if b < 41 then 4094654844288375283186735 else (if b < 42 then 5758891146583297247619383 else 4797224866869581917831010))) else (if b < 46 then (if b < 44 then 6113619276097666797460279 else (if b < 45 then 6272501262401022222831569 else 4437112104753804419181878)) else (if b < 48 then (if b < 47 then 5751307154916370044402302 else 7489028893134592234509752) else (if b < 49 then 6017017262310763302357888 else 5347446819917269884001950))))))

theorem alpha_row_231 : alphaRow 231 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 231 380000000000000000000000000 alphaValues231
  · intro b
    fin_cases b
    · exact alpha_part_231_0
    · exact alpha_part_231_1
    · exact alpha_part_231_2
    · exact alpha_part_231_3
    · exact alpha_part_231_4
    · exact alpha_part_231_5
    · exact alpha_part_231_6
    · exact alpha_part_231_7
    · exact alpha_part_231_8
    · exact alpha_part_231_9
    · exact alpha_part_231_10
    · exact alpha_part_231_11
    · exact alpha_part_231_12
    · exact alpha_part_231_13
    · exact alpha_part_231_14
    · exact alpha_part_231_15
    · exact alpha_part_231_16
    · exact alpha_part_231_17
    · exact alpha_part_231_18
    · exact alpha_part_231_19
    · exact alpha_part_231_20
    · exact alpha_part_231_21
    · exact alpha_part_231_22
    · exact alpha_part_231_23
    · exact alpha_part_231_24
    · exact alpha_part_231_25
    · exact alpha_part_231_26
    · exact alpha_part_231_27
    · exact alpha_part_231_28
    · exact alpha_part_231_29
    · exact alpha_part_231_30
    · exact alpha_part_231_31
    · exact alpha_part_231_32
    · exact alpha_part_231_33
    · exact alpha_part_231_34
    · exact alpha_part_231_35
    · exact alpha_part_231_36
    · exact alpha_part_231_37
    · exact alpha_part_231_38
    · exact alpha_part_231_39
    · exact alpha_part_231_40
    · exact alpha_part_231_41
    · exact alpha_part_231_42
    · exact alpha_part_231_43
    · exact alpha_part_231_44
    · exact alpha_part_231_45
    · exact alpha_part_231_46
    · exact alpha_part_231_47
    · exact alpha_part_231_48
    · exact alpha_part_231_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
