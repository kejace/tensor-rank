module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized143 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1191491748085878751968678 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r983 col / rDen col % 65536))) + (1202104792860817979483461 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r993 col / rDen col % 65536))) + (966239005135817695341244 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1003 col / rDen col % 65536))) + (1153916405603135210075078 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1013 col / rDen col % 65536))) + (1224476590958331918301501 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1023 col / rDen col % 65536))) + (885977400288156263221579 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1033 col / rDen col % 65536))) + (1149276112155216202645730 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1043 col / rDen col % 65536))) + (1451666787881881867127556 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1053 col / rDen col % 65536))) + (1220085505768490025594256 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1063 col / rDen col % 65536))) + (1225678549954035137066608 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1073 col / rDen col % 65536))) + (1170811774507858686598171 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1083 col / rDen col % 65536))) + (1424624844594511479427630 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1093 col / rDen col % 65536))) + (1135358205665603636824806 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1103 col / rDen col % 65536))) + (1106192538661103854434940 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1113 col / rDen col % 65536))) + (1179890177243854164887101 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1123 col / rDen col % 65536))) + (1193552303554245222303166 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1133 col / rDen col % 65536))) + (1201252706998633563711328 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1143 col / rDen col % 65536))) + (1113364194607372014559482 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1153 col / rDen col % 65536))) + (1224832362729318791363170 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1163 col / rDen col % 65536))) + (1235947146953343703509676 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1173 col / rDen col % 65536))) + (1385503204196315245266406 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1183 col / rDen col % 65536))) + (1265510778445218351154714 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1193 col / rDen col % 65536))) + (1221215778377202762404814 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1203 col / rDen col % 65536))) + (1204370447929927905454570 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1213 col / rDen col % 65536))) + (1184224542264225577408560 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1223 col / rDen col % 65536))) + (1028499276756276626048774 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1233 col / rDen col % 65536))) + (1214713057828684796939386 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1243 col / rDen col % 65536))) + (1254870077747047371848149 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1253 col / rDen col % 65536))) + (1185011198964795463848898 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1263 col / rDen col % 65536))) + (865535789976763368318518 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1273 col / rDen col % 65536))) + (1251003160330753282409088 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1283 col / rDen col % 65536))) + (885167270155387174412648 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1293 col / rDen col % 65536))) + (1185099854449013835655852 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1303 col / rDen col % 65536))) + (1187806810495172332614590 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1313 col / rDen col % 65536))) + (1215270088183067735446084 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1323 col / rDen col % 65536))) + (1174284302528623279582681 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1333 col / rDen col % 65536))) + (1229442187218348396688404 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1343 col / rDen col % 65536))) + (1184538540943948295800124 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1353 col / rDen col % 65536))) + (1220807621364756402665632 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1363 col / rDen col % 65536))) + (1205633419041037331652311 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1373 col / rDen col % 65536))) + (1177326763049075850839266 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1383 col / rDen col % 65536))) + (1248054827917986848198500 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1393 col / rDen col % 65536))) + (1237456938011911346525560 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1403 col / rDen col % 65536))) + (1326362465091060388252879 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1413 col / rDen col % 65536))) + (1228852558501862094354264 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1423 col / rDen col % 65536))) + (1210479849724280341875648 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1433 col / rDen col % 65536))) + (1266727246054269780448550 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1443 col / rDen col % 65536))) + (1288707369772028582929786 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1453 col / rDen col % 65536))) + (1213396567636648151359509 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175949285681972322196187151 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_143 (col : Nat) : specialized143 col = jrNat 143 col := by
  rfl

def alphaSpecial143 (b : Nat) : Nat :=
  sumNat (fun j => (specialized143 (20*b+j) - if 143 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_143 (b : Nat) : alphaPart 143 b = alphaSpecial143 b := by
  unfold alphaPart alphaSpecial143
  simp only [specialized_correct_143]

theorem alpha_part_143_0 : alphaPart 143 0 = 3947420391390247783572289 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_1 : alphaPart 143 1 = 4311879637999885874793171 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_2 : alphaPart 143 2 = 6469998102284275743541034 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_3 : alphaPart 143 3 = 7340914979866956149665873 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_4 : alphaPart 143 4 = 5157870353571118114737667 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_5 : alphaPart 143 5 = 5827272524408947591352683 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_6 : alphaPart 143 6 = 5187537210494996648269998 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_7 : alphaPart 143 7 = 5387723187939472487737892 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_8 : alphaPart 143 8 = 5981859133373642123280270 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_9 : alphaPart 143 9 = 4805058084054902187208813 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_10 : alphaPart 143 10 = 4779464142110239725099810 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_11 : alphaPart 143 11 = 4467398698227127723521487 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_12 : alphaPart 143 12 = 6784240654253019718648954 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_13 : alphaPart 143 13 = 4931857792475368444333180 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_14 : alphaPart 143 14 = 5085095830138427912562492 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_15 : alphaPart 143 15 = 4385946413982513191776334 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_16 : alphaPart 143 16 = 3837174498431668910774152 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_17 : alphaPart 143 17 = 3767794018101495098385105 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_18 : alphaPart 143 18 = 6288823841866593402795287 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_19 : alphaPart 143 19 = 3397359172230510754529689 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_20 : alphaPart 143 20 = 4034639138430491734149502 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_21 : alphaPart 143 21 = 5186728790540359552079119 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_22 : alphaPart 143 22 = 6437080070329791005862528 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_23 : alphaPart 143 23 = 6810710879084766501630952 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_24 : alphaPart 143 24 = 5924281971242118343567569 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_25 : alphaPart 143 25 = 4652061535115314579781395 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_26 : alphaPart 143 26 = 5662049952479519275988829 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_27 : alphaPart 143 27 = 4929846264215559250715016 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_28 : alphaPart 143 28 = 6628734328020366652726043 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_29 : alphaPart 143 29 = 5235729328264333147738379 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_30 : alphaPart 143 30 = 4489583470696172664735294 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_31 : alphaPart 143 31 = 4431656247946051020189099 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_32 : alphaPart 143 32 = 4354622211670274132022886 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_33 : alphaPart 143 33 = 5089168663673962018227167 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_34 : alphaPart 143 34 = 5533249118912705743917880 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_35 : alphaPart 143 35 = 5311662629514942058247849 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_36 : alphaPart 143 36 = 4587151407969360142357116 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_37 : alphaPart 143 37 = 3495314687841806130096858 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_38 : alphaPart 143 38 = 4218524009745357077855614 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_39 : alphaPart 143 39 = 5126041456800232793803274 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_40 : alphaPart 143 40 = 3971317955151118775426409 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_41 : alphaPart 143 41 = 4763642759416528806773054 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_42 : alphaPart 143 42 = 6518313747029598499767238 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_43 : alphaPart 143 43 = 6335602962907208132610386 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_44 : alphaPart 143 44 = 5637733951854456655869893 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_45 : alphaPart 143 45 = 4029308470408588532231209 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_46 : alphaPart 143 46 = 7284636533443094539192804 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_47 : alphaPart 143 47 = 3661242754269641129561723 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_48 : alphaPart 143 48 = 4768926914616982000817702 := by
  rw [alpha_special_eq_143]
  decide +kernel
theorem alpha_part_143_49 : alphaPart 143 49 = 4474130464489563962253725 := by
  rw [alpha_special_eq_143]
  decide +kernel

def alphaValues143 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3947420391390247783572289 else (if b < 2 then 4311879637999885874793171 else 6469998102284275743541034)) else (if b < 4 then 7340914979866956149665873 else (if b < 5 then 5157870353571118114737667 else 5827272524408947591352683))) else (if b < 9 then (if b < 7 then 5187537210494996648269998 else (if b < 8 then 5387723187939472487737892 else 5981859133373642123280270)) else (if b < 10 then 4805058084054902187208813 else (if b < 11 then 4779464142110239725099810 else 4467398698227127723521487)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6784240654253019718648954 else (if b < 14 then 4931857792475368444333180 else 5085095830138427912562492)) else (if b < 16 then 4385946413982513191776334 else (if b < 17 then 3837174498431668910774152 else 3767794018101495098385105))) else (if b < 21 then (if b < 19 then 6288823841866593402795287 else (if b < 20 then 3397359172230510754529689 else 4034639138430491734149502)) else (if b < 23 then (if b < 22 then 5186728790540359552079119 else 6437080070329791005862528) else (if b < 24 then 6810710879084766501630952 else 5924281971242118343567569))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4652061535115314579781395 else (if b < 27 then 5662049952479519275988829 else 4929846264215559250715016)) else (if b < 29 then 6628734328020366652726043 else (if b < 30 then 5235729328264333147738379 else 4489583470696172664735294))) else (if b < 34 then (if b < 32 then 4431656247946051020189099 else (if b < 33 then 4354622211670274132022886 else 5089168663673962018227167)) else (if b < 35 then 5533249118912705743917880 else (if b < 36 then 5311662629514942058247849 else 4587151407969360142357116)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3495314687841806130096858 else (if b < 39 then 4218524009745357077855614 else 5126041456800232793803274)) else (if b < 41 then 3971317955151118775426409 else (if b < 42 then 4763642759416528806773054 else 6518313747029598499767238))) else (if b < 46 then (if b < 44 then 6335602962907208132610386 else (if b < 45 then 5637733951854456655869893 else 4029308470408588532231209)) else (if b < 48 then (if b < 47 then 7284636533443094539192804 else 3661242754269641129561723) else (if b < 49 then 4768926914616982000817702 else 4474130464489563962253725))))))

theorem alpha_row_143 : alphaRow 143 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 143 380000000000000000000000000 alphaValues143
  · intro b
    fin_cases b
    · exact alpha_part_143_0
    · exact alpha_part_143_1
    · exact alpha_part_143_2
    · exact alpha_part_143_3
    · exact alpha_part_143_4
    · exact alpha_part_143_5
    · exact alpha_part_143_6
    · exact alpha_part_143_7
    · exact alpha_part_143_8
    · exact alpha_part_143_9
    · exact alpha_part_143_10
    · exact alpha_part_143_11
    · exact alpha_part_143_12
    · exact alpha_part_143_13
    · exact alpha_part_143_14
    · exact alpha_part_143_15
    · exact alpha_part_143_16
    · exact alpha_part_143_17
    · exact alpha_part_143_18
    · exact alpha_part_143_19
    · exact alpha_part_143_20
    · exact alpha_part_143_21
    · exact alpha_part_143_22
    · exact alpha_part_143_23
    · exact alpha_part_143_24
    · exact alpha_part_143_25
    · exact alpha_part_143_26
    · exact alpha_part_143_27
    · exact alpha_part_143_28
    · exact alpha_part_143_29
    · exact alpha_part_143_30
    · exact alpha_part_143_31
    · exact alpha_part_143_32
    · exact alpha_part_143_33
    · exact alpha_part_143_34
    · exact alpha_part_143_35
    · exact alpha_part_143_36
    · exact alpha_part_143_37
    · exact alpha_part_143_38
    · exact alpha_part_143_39
    · exact alpha_part_143_40
    · exact alpha_part_143_41
    · exact alpha_part_143_42
    · exact alpha_part_143_43
    · exact alpha_part_143_44
    · exact alpha_part_143_45
    · exact alpha_part_143_46
    · exact alpha_part_143_47
    · exact alpha_part_143_48
    · exact alpha_part_143_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
