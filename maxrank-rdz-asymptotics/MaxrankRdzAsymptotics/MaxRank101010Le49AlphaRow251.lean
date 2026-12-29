module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized251 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272836833340682396826444 * (r2 col / rDen col % 65536) + 1417258173432024940479788 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r981 col / rDen col % 65536))) + (1296866153621733099679816 * (r12 col / rDen col % 65536) + 1169156236134476812628116 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r991 col / rDen col % 65536))) + (1306412149228034534863341 * (r22 col / rDen col % 65536) + 1139449401859234871953773 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1001 col / rDen col % 65536))) + (1158917551488352133742318 * (r32 col / rDen col % 65536) + 1382891739144545070274701 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1011 col / rDen col % 65536))) + (1176638040662021727084556 * (r42 col / rDen col % 65536) + 1335420435767565925667836 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1021 col / rDen col % 65536))) + (1191754534660754958782626 * (r52 col / rDen col % 65536) + 1233400414312277315615380 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1031 col / rDen col % 65536))) + (1072676709549804906369071 * (r62 col / rDen col % 65536) + 1203348338109857692336086 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1041 col / rDen col % 65536))) + (1251591653678978654118429 * (r72 col / rDen col % 65536) + 1158718235155057035477074 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1051 col / rDen col % 65536))) + (1095414000380858369761833 * (r82 col / rDen col % 65536) + 1448228326504719589793028 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1061 col / rDen col % 65536))) + (1208429349233955425789360 * (r92 col / rDen col % 65536) + 1204479258964809548309033 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1071 col / rDen col % 65536))) + (1050444918651942276729876 * (r102 col / rDen col % 65536) + 1154665741830482687811479 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1081 col / rDen col % 65536))) + (1183032870926894172729688 * (r112 col / rDen col % 65536) + 1200373349320839048696920 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1091 col / rDen col % 65536))) + (1191693919786686969312146 * (r122 col / rDen col % 65536) + 1092708481277587136690536 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1101 col / rDen col % 65536))) + (1201627776873229651845449 * (r132 col / rDen col % 65536) + 1194518488053917350614686 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1111 col / rDen col % 65536))) + (1210465045361332669611040 * (r142 col / rDen col % 65536) + 1208523875544542072529976 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1121 col / rDen col % 65536))) + (1214264924043081078147690 * (r152 col / rDen col % 65536) + 1199404057315924276455778 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1131 col / rDen col % 65536))) + (1193234131219250737234626 * (r162 col / rDen col % 65536) + 1111006925268355907174976 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1141 col / rDen col % 65536))) + (1177646870965992318060950 * (r172 col / rDen col % 65536) + 1372243332890468389048994 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1151 col / rDen col % 65536))) + (1228859685052878602826176 * (r182 col / rDen col % 65536) + 1284517489029385305352784 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1161 col / rDen col % 65536))) + (1228237810570093613144576 * (r192 col / rDen col % 65536) + 1166635237078166119805376 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1171 col / rDen col % 65536))) + (1125893780488848207641226 * (r202 col / rDen col % 65536) + 1185294505125929665560932 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1181 col / rDen col % 65536))) + (1196036325885782379510848 * (r212 col / rDen col % 65536) + 1100231657332268208044064 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1191 col / rDen col % 65536))) + (1443073620614340496054782 * (r222 col / rDen col % 65536) + 1025995455902729288626428 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1201 col / rDen col % 65536))) + (1191434663256919561773712 * (r232 col / rDen col % 65536) + 1241918949253343612986120 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1211 col / rDen col % 65536))) + (1220819397474258133589911 * (r242 col / rDen col % 65536) + 1297499054782983984520906 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1221 col / rDen col % 65536))) + (1168095171873225608208796 * (r252 col / rDen col % 65536) + 1163906400151668434038166 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1231 col / rDen col % 65536))) + (1225535095539841273695456 * (r262 col / rDen col % 65536) + 1179211274576578091601008 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1241 col / rDen col % 65536))) + (1216140863435545327170034 * (r272 col / rDen col % 65536) + 1210210034042603728742367 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1251 col / rDen col % 65536))) + (1214169515838086782901215 * (r282 col / rDen col % 65536) + 1210486034582160788349317 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1261 col / rDen col % 65536))) + (1224053684914762203573656 * (r292 col / rDen col % 65536) + 1202940326105864505537956 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1271 col / rDen col % 65536))) + (1205013947553409015840412 * (r302 col / rDen col % 65536) + 1186740750481966610513914 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1281 col / rDen col % 65536))) + (1217764055751864884909288 * (r312 col / rDen col % 65536) + 1193908602719069729380489 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1291 col / rDen col % 65536))) + (902081502091721778417889 * (r322 col / rDen col % 65536) + 1409327621674908152319169 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1301 col / rDen col % 65536))) + (1178088339110030310884142 * (r332 col / rDen col % 65536) + 1321911261225491629084172 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1311 col / rDen col % 65536))) + (1115366891483136830463736 * (r342 col / rDen col % 65536) + 1055795693747863036076032 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1321 col / rDen col % 65536))) + (1198677288899324485751776 * (r352 col / rDen col % 65536) + 1206825613753113507959692 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1331 col / rDen col % 65536))) + (1396673494348656196391072 * (r362 col / rDen col % 65536) + 1243999346981765302987870 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1341 col / rDen col % 65536))) + (1184449323175381874681419 * (r372 col / rDen col % 65536) + 1255495983081437127161560 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1351 col / rDen col % 65536))) + (1213446551043017391470146 * (r382 col / rDen col % 65536) + 1206889630942198751225386 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1361 col / rDen col % 65536))) + (1197629462590554114949312 * (r392 col / rDen col % 65536) + 1214313984905104738584436 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1371 col / rDen col % 65536))) + (1022499424489647382503508 * (r402 col / rDen col % 65536) + 1210397708154899608250248 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1381 col / rDen col % 65536))) + (1120012249318581320881628 * (r412 col / rDen col % 65536) + 1303627445042160649702968 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1391 col / rDen col % 65536))) + (1199588926231017745205214 * (r422 col / rDen col % 65536) + 1085176037203342131098530 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1401 col / rDen col % 65536))) + (1165145044728368206775284 * (r432 col / rDen col % 65536) + 1269893226986580368479550 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1411 col / rDen col % 65536))) + (1209482161393260090255669 * (r442 col / rDen col % 65536) + 1254385190153957213586529 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1421 col / rDen col % 65536))) + (1179027968362034803175263 * (r452 col / rDen col % 65536) + 1247548753089432507370471 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1431 col / rDen col % 65536))) + (1210566288076856078681863 * (r462 col / rDen col % 65536) + 1209498730761273065778654 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1441 col / rDen col % 65536))) + (1178090109005823525361532 * (r472 col / rDen col % 65536) + 1239844112479681190978728 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1451 col / rDen col % 65536))) + (1189141287612327360564572 * (r482 col / rDen col % 65536) + 1225191300193488279651472 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176103928633135914046132309 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_251 (col : Nat) : specialized251 col = jrNat 251 col := by
  rfl

def alphaSpecial251 (b : Nat) : Nat :=
  sumNat (fun j => (specialized251 (20*b+j) - if 251 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_251 (b : Nat) : alphaPart 251 b = alphaSpecial251 b := by
  unfold alphaPart alphaSpecial251
  simp only [specialized_correct_251]

theorem alpha_part_251_0 : alphaPart 251 0 = 5177895920419693290628453 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_1 : alphaPart 251 1 = 5590284838470321763003323 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_2 : alphaPart 251 2 = 3824425097017215730614518 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_3 : alphaPart 251 3 = 4644616203998901748627130 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_4 : alphaPart 251 4 = 5742356900993445992228624 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_5 : alphaPart 251 5 = 6508960782397696643918429 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_6 : alphaPart 251 6 = 5910291435814474956571473 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_7 : alphaPart 251 7 = 5981128597535079877015832 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_8 : alphaPart 251 8 = 6866137044816131085104460 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_9 : alphaPart 251 9 = 5224186854669185518075286 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_10 : alphaPart 251 10 = 3601516295503035026963700 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_11 : alphaPart 251 11 = 4576825574881644444596574 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_12 : alphaPart 251 12 = 4282494560459776368432607 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_13 : alphaPart 251 13 = 5263845352753574873588305 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_14 : alphaPart 251 14 = 4626694340225137111881412 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_15 : alphaPart 251 15 = 5295772126393846118941167 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_16 : alphaPart 251 16 = 6197546170534380040678984 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_17 : alphaPart 251 17 = 4925985294658335007298957 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_18 : alphaPart 251 18 = 6458589501566374698866777 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_19 : alphaPart 251 19 = 5688507631794005219132199 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_20 : alphaPart 251 20 = 7227994765166157591959918 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_21 : alphaPart 251 21 = 6083298561581781098248714 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_22 : alphaPart 251 22 = 5353730102625560743779310 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_23 : alphaPart 251 23 = 3841528258240737065966671 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_24 : alphaPart 251 24 = 5823026149688500954962375 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_25 : alphaPart 251 25 = 4830972022924462337285634 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_26 : alphaPart 251 26 = 4468311539073563687189013 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_27 : alphaPart 251 27 = 7787445569744366071126891 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_28 : alphaPart 251 28 = 5605089655020650124600408 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_29 : alphaPart 251 29 = 6405563343953301861556003 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_30 : alphaPart 251 30 = 6613200297330423968052841 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_31 : alphaPart 251 31 = 6019214622445725766230220 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_32 : alphaPart 251 32 = 5244665532385310701317861 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_33 : alphaPart 251 33 = 3996446725864013963816019 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_34 : alphaPart 251 34 = 4631140721777301484103540 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_35 : alphaPart 251 35 = 6651467245909964223239215 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_36 : alphaPart 251 36 = 7213066553931442335901722 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_37 : alphaPart 251 37 = 5677799958278862634632265 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_38 : alphaPart 251 38 = 4459511970921339018299251 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_39 : alphaPart 251 39 = 5314452659990648007170236 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_40 : alphaPart 251 40 = 5430170896361104214178428 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_41 : alphaPart 251 41 = 5131661696422682288854834 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_42 : alphaPart 251 42 = 4618848202783162866218755 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_43 : alphaPart 251 43 = 5082357078656559273572508 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_44 : alphaPart 251 44 = 4376585642286605629187979 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_45 : alphaPart 251 45 = 5652073338180846577424493 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_46 : alphaPart 251 46 = 6313359068970686431359657 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_47 : alphaPart 251 47 = 5817363602631576613042732 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_48 : alphaPart 251 48 = 5234340162439777232654866 := by
  rw [alpha_special_eq_251]
  decide +kernel
theorem alpha_part_251_49 : alphaPart 251 49 = 4489040210350282058196453 := by
  rw [alpha_special_eq_251]
  decide +kernel

def alphaValues251 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5177895920419693290628453 else (if b < 2 then 5590284838470321763003323 else 3824425097017215730614518)) else (if b < 4 then 4644616203998901748627130 else (if b < 5 then 5742356900993445992228624 else 6508960782397696643918429))) else (if b < 9 then (if b < 7 then 5910291435814474956571473 else (if b < 8 then 5981128597535079877015832 else 6866137044816131085104460)) else (if b < 10 then 5224186854669185518075286 else (if b < 11 then 3601516295503035026963700 else 4576825574881644444596574)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4282494560459776368432607 else (if b < 14 then 5263845352753574873588305 else 4626694340225137111881412)) else (if b < 16 then 5295772126393846118941167 else (if b < 17 then 6197546170534380040678984 else 4925985294658335007298957))) else (if b < 21 then (if b < 19 then 6458589501566374698866777 else (if b < 20 then 5688507631794005219132199 else 7227994765166157591959918)) else (if b < 23 then (if b < 22 then 6083298561581781098248714 else 5353730102625560743779310) else (if b < 24 then 3841528258240737065966671 else 5823026149688500954962375))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4830972022924462337285634 else (if b < 27 then 4468311539073563687189013 else 7787445569744366071126891)) else (if b < 29 then 5605089655020650124600408 else (if b < 30 then 6405563343953301861556003 else 6613200297330423968052841))) else (if b < 34 then (if b < 32 then 6019214622445725766230220 else (if b < 33 then 5244665532385310701317861 else 3996446725864013963816019)) else (if b < 35 then 4631140721777301484103540 else (if b < 36 then 6651467245909964223239215 else 7213066553931442335901722)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5677799958278862634632265 else (if b < 39 then 4459511970921339018299251 else 5314452659990648007170236)) else (if b < 41 then 5430170896361104214178428 else (if b < 42 then 5131661696422682288854834 else 4618848202783162866218755))) else (if b < 46 then (if b < 44 then 5082357078656559273572508 else (if b < 45 then 4376585642286605629187979 else 5652073338180846577424493)) else (if b < 48 then (if b < 47 then 6313359068970686431359657 else 5817363602631576613042732) else (if b < 49 then 5234340162439777232654866 else 4489040210350282058196453))))))

theorem alpha_row_251 : alphaRow 251 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 251 380000000000000000000000000 alphaValues251
  · intro b
    fin_cases b
    · exact alpha_part_251_0
    · exact alpha_part_251_1
    · exact alpha_part_251_2
    · exact alpha_part_251_3
    · exact alpha_part_251_4
    · exact alpha_part_251_5
    · exact alpha_part_251_6
    · exact alpha_part_251_7
    · exact alpha_part_251_8
    · exact alpha_part_251_9
    · exact alpha_part_251_10
    · exact alpha_part_251_11
    · exact alpha_part_251_12
    · exact alpha_part_251_13
    · exact alpha_part_251_14
    · exact alpha_part_251_15
    · exact alpha_part_251_16
    · exact alpha_part_251_17
    · exact alpha_part_251_18
    · exact alpha_part_251_19
    · exact alpha_part_251_20
    · exact alpha_part_251_21
    · exact alpha_part_251_22
    · exact alpha_part_251_23
    · exact alpha_part_251_24
    · exact alpha_part_251_25
    · exact alpha_part_251_26
    · exact alpha_part_251_27
    · exact alpha_part_251_28
    · exact alpha_part_251_29
    · exact alpha_part_251_30
    · exact alpha_part_251_31
    · exact alpha_part_251_32
    · exact alpha_part_251_33
    · exact alpha_part_251_34
    · exact alpha_part_251_35
    · exact alpha_part_251_36
    · exact alpha_part_251_37
    · exact alpha_part_251_38
    · exact alpha_part_251_39
    · exact alpha_part_251_40
    · exact alpha_part_251_41
    · exact alpha_part_251_42
    · exact alpha_part_251_43
    · exact alpha_part_251_44
    · exact alpha_part_251_45
    · exact alpha_part_251_46
    · exact alpha_part_251_47
    · exact alpha_part_251_48
    · exact alpha_part_251_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
