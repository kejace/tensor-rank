module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized244 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1267986097549440550091878 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r494 col / rDen col % 65536) + 1265583956774809530992045 * (r984 col / rDen col % 65536))) + (1097389848414653340848916 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r504 col / rDen col % 65536) + 1169116830746089809870171 * (r994 col / rDen col % 65536))) + (1140763717006427825190925 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r514 col / rDen col % 65536) + 1297138915124666670136113 * (r1004 col / rDen col % 65536))) + (1168877817693015882943768 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r524 col / rDen col % 65536) + 1302841036887138610207826 * (r1014 col / rDen col % 65536))) + (1159362624791971309007305 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r534 col / rDen col % 65536) + 1151880176801081414641516 * (r1024 col / rDen col % 65536))) + (1309683361037909550457333 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r544 col / rDen col % 65536) + 997536828856340535848682 * (r1034 col / rDen col % 65536))) + (1297250579983549644697118 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r554 col / rDen col % 65536) + 1210912343190445968046308 * (r1044 col / rDen col % 65536))) + (1049970136995589129772960 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r564 col / rDen col % 65536) + 1073635894908360034382184 * (r1054 col / rDen col % 65536))) + (1095436659581801122666456 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r574 col / rDen col % 65536) + 1096357651666915992872416 * (r1064 col / rDen col % 65536))) + (1190315928181453305755680 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r584 col / rDen col % 65536) + 1221759748327052382510808 * (r1074 col / rDen col % 65536))) + (1119277691406688922190796 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r594 col / rDen col % 65536) + 1242202908641197649106907 * (r1084 col / rDen col % 65536))) + (1197944722816322582313604 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r604 col / rDen col % 65536) + 1269176342716522519126000 * (r1094 col / rDen col % 65536))) + (1153866077158385325116572 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r614 col / rDen col % 65536) + 1163067450830016555070744 * (r1104 col / rDen col % 65536))) + (1187396713828870757316220 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r624 col / rDen col % 65536) + 1186204359435392139067516 * (r1114 col / rDen col % 65536))) + (1190386317017346198680551 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r634 col / rDen col % 65536) + 1202618384753953793414926 * (r1124 col / rDen col % 65536))) + (1221311335130828633885146 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r644 col / rDen col % 65536) + 1205078397562635842866486 * (r1134 col / rDen col % 65536))) + (1183932188503462050267616 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r654 col / rDen col % 65536) + 1162336611044671090769280 * (r1144 col / rDen col % 65536))) + (1135841105030720414249742 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r664 col / rDen col % 65536) + 1305209711076281505599898 * (r1154 col / rDen col % 65536))) + (1149202988176477876827866 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r674 col / rDen col % 65536) + 1341638071100196978830328 * (r1164 col / rDen col % 65536))) + (1094168918567932300416676 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r684 col / rDen col % 65536) + 1161248152003095806264176 * (r1174 col / rDen col % 65536))) + (1426740416379112010136106 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r694 col / rDen col % 65536) + 1091830381547689747692916 * (r1184 col / rDen col % 65536))) + (1185466127833514111974141 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r704 col / rDen col % 65536) + 1385052145751001566597245 * (r1194 col / rDen col % 65536))) + (1142981995771121873729508 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r714 col / rDen col % 65536) + 1273847062964413446266574 * (r1204 col / rDen col % 65536))) + (1206103162912147841783949 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r724 col / rDen col % 65536) + 1216936999763654456983354 * (r1214 col / rDen col % 65536))) + (1190729972409307500193440 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r734 col / rDen col % 65536) + 1248193189152105314840160 * (r1224 col / rDen col % 65536))) + (1294008573934652817406546 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r744 col / rDen col % 65536) + 1255821129379451169452684 * (r1234 col / rDen col % 65536))) + (1195717893080461829779558 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r754 col / rDen col % 65536) + 1236625012614600630620218 * (r1244 col / rDen col % 65536))) + (1318784575093345383033166 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r764 col / rDen col % 65536) + 1199519494851251874381497 * (r1254 col / rDen col % 65536))) + (1149389116818133367336443 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r774 col / rDen col % 65536) + 1224168434511608038707765 * (r1264 col / rDen col % 65536))) + (1001129856909750055779220 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r784 col / rDen col % 65536) + 1267440541879196016552458 * (r1274 col / rDen col % 65536))) + (1061488883684885473918136 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r794 col / rDen col % 65536) + 1142988029397634088297308 * (r1284 col / rDen col % 65536))) + (1307380944608695724651854 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r804 col / rDen col % 65536) + 1050509089764329563958638 * (r1294 col / rDen col % 65536))) + (1346211766862538530169744 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r814 col / rDen col % 65536) + 1336284142305048980759244 * (r1304 col / rDen col % 65536))) + (1171163646554347020607198 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r824 col / rDen col % 65536) + 1268167800223487890865112 * (r1314 col / rDen col % 65536))) + (1211775559063447469503363 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r834 col / rDen col % 65536) + 1241955931790306788544512 * (r1324 col / rDen col % 65536))) + (1155038578514385849668485 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r844 col / rDen col % 65536) + 1194539264928995040322742 * (r1334 col / rDen col % 65536))) + (1131823385779437850179226 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r854 col / rDen col % 65536) + 1234446698186940901338562 * (r1344 col / rDen col % 65536))) + (1292652242586938000932352 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r864 col / rDen col % 65536) + 1039318112596896267817760 * (r1354 col / rDen col % 65536))) + (1238531954799366127154380 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r874 col / rDen col % 65536) + 1191312429277000812996964 * (r1364 col / rDen col % 65536))) + (1203477581011520796076972 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r884 col / rDen col % 65536) + 1206001218279507454689781 * (r1374 col / rDen col % 65536))) + (1241857469624094949963651 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r894 col / rDen col % 65536) + 1208719645974503427079096 * (r1384 col / rDen col % 65536))) + (1207877956258324480450967 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r904 col / rDen col % 65536) + 1126011069247281124443480 * (r1394 col / rDen col % 65536))) + (1173015756062568886898396 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r914 col / rDen col % 65536) + 1464902519347230537499252 * (r1404 col / rDen col % 65536))) + (1318569067685675011700620 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r924 col / rDen col % 65536) + 1281925267299813668430193 * (r1414 col / rDen col % 65536))) + (1150607642310683163309868 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r934 col / rDen col % 65536) + 1176988436173613797198084 * (r1424 col / rDen col % 65536))) + (1206518643852279787816128 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r944 col / rDen col % 65536) + 1204235661883405573162016 * (r1434 col / rDen col % 65536))) + (1180553383378485824227054 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r954 col / rDen col % 65536) + 1143304537421664293430860 * (r1444 col / rDen col % 65536))) + (1257997448161005524793403 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r964 col / rDen col % 65536) + 1246516139486842536206362 * (r1454 col / rDen col % 65536))) + (1207087223942989309135044 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r974 col / rDen col % 65536) + 1208374218796373944037692 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177103564339754100242247413 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_244 (col : Nat) : specialized244 col = jrNat 244 col := by
  rfl

def alphaSpecial244 (b : Nat) : Nat :=
  sumNat (fun j => (specialized244 (20*b+j) - if 244 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_244 (b : Nat) : alphaPart 244 b = alphaSpecial244 b := by
  unfold alphaPart alphaSpecial244
  simp only [specialized_correct_244]

theorem alpha_part_244_0 : alphaPart 244 0 = 4089461026332710863696668 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_1 : alphaPart 244 1 = 6107411735517100702815018 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_2 : alphaPart 244 2 = 4093987267090635370866171 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_3 : alphaPart 244 3 = 4991862722396954882684996 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_4 : alphaPart 244 4 = 4172944243523965219982174 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_5 : alphaPart 244 5 = 6109259841895092219497994 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_6 : alphaPart 244 6 = 5189845974456028163229568 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_7 : alphaPart 244 7 = 6176787938341820473831219 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_8 : alphaPart 244 8 = 3654234480593524252534639 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_9 : alphaPart 244 9 = 4462748427731181753505848 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_10 : alphaPart 244 10 = 5768130947837234146240364 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_11 : alphaPart 244 11 = 4413882497369403570980736 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_12 : alphaPart 244 12 = 5781430472249174844766755 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_13 : alphaPart 244 13 = 5125180705090234107057636 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_14 : alphaPart 244 14 = 4686927261149741524236554 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_15 : alphaPart 244 15 = 4758321834832675090399651 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_16 : alphaPart 244 16 = 4898804581356745418133489 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_17 : alphaPart 244 17 = 4220452873806137314829964 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_18 : alphaPart 244 18 = 4139758950331638647211699 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_19 : alphaPart 244 19 = 3805020148394702524539800 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_20 : alphaPart 244 20 = 5530763490725840240803284 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_21 : alphaPart 244 21 = 4003452894113187052002884 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_22 : alphaPart 244 22 = 4349644918267442976553544 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_23 : alphaPart 244 23 = 3670200827878456505371811 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_24 : alphaPart 244 24 = 4597160910140542414534883 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_25 : alphaPart 244 25 = 5299932879217724244941079 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_26 : alphaPart 244 26 = 3211969637513834102170749 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_27 : alphaPart 244 27 = 4917906180545500717849837 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_28 : alphaPart 244 28 = 6267901147262972668876417 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_29 : alphaPart 244 29 = 4628763087239326473716556 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_30 : alphaPart 244 30 = 3675390662208237855680011 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_31 : alphaPart 244 31 = 6571901572499551400006525 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_32 : alphaPart 244 32 = 4238794202318865090716900 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_33 : alphaPart 244 33 = 6125081119397271302686429 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_34 : alphaPart 244 34 = 4015167883969100557702954 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_35 : alphaPart 244 35 = 4622310412492843641680785 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_36 : alphaPart 244 36 = 4067231237340435816995714 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_37 : alphaPart 244 37 = 6513927612784329484682998 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_38 : alphaPart 244 38 = 4325758682423564274526751 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_39 : alphaPart 244 39 = 5337099616339488832405956 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_40 : alphaPart 244 40 = 5834482507760520240911471 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_41 : alphaPart 244 41 = 4016426609588635638358626 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_42 : alphaPart 244 42 = 4278819184003741468771938 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_43 : alphaPart 244 43 = 3957652520276390123397498 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_44 : alphaPart 244 44 = 6329572015582966324060505 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_45 : alphaPart 244 45 = 6198421454697725007390970 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_46 : alphaPart 244 46 = 4942548041772532887264627 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_47 : alphaPart 244 47 = 4413589176612593118073254 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_48 : alphaPart 244 48 = 4353992809971306400646125 := by
  rw [alpha_special_eq_244]
  decide +kernel
theorem alpha_part_244_49 : alphaPart 244 49 = 4419582212735590740260008 := by
  rw [alpha_special_eq_244]
  decide +kernel

def alphaValues244 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4089461026332710863696668 else (if b < 2 then 6107411735517100702815018 else 4093987267090635370866171)) else (if b < 4 then 4991862722396954882684996 else (if b < 5 then 4172944243523965219982174 else 6109259841895092219497994))) else (if b < 9 then (if b < 7 then 5189845974456028163229568 else (if b < 8 then 6176787938341820473831219 else 3654234480593524252534639)) else (if b < 10 then 4462748427731181753505848 else (if b < 11 then 5768130947837234146240364 else 4413882497369403570980736)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5781430472249174844766755 else (if b < 14 then 5125180705090234107057636 else 4686927261149741524236554)) else (if b < 16 then 4758321834832675090399651 else (if b < 17 then 4898804581356745418133489 else 4220452873806137314829964))) else (if b < 21 then (if b < 19 then 4139758950331638647211699 else (if b < 20 then 3805020148394702524539800 else 5530763490725840240803284)) else (if b < 23 then (if b < 22 then 4003452894113187052002884 else 4349644918267442976553544) else (if b < 24 then 3670200827878456505371811 else 4597160910140542414534883))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5299932879217724244941079 else (if b < 27 then 3211969637513834102170749 else 4917906180545500717849837)) else (if b < 29 then 6267901147262972668876417 else (if b < 30 then 4628763087239326473716556 else 3675390662208237855680011))) else (if b < 34 then (if b < 32 then 6571901572499551400006525 else (if b < 33 then 4238794202318865090716900 else 6125081119397271302686429)) else (if b < 35 then 4015167883969100557702954 else (if b < 36 then 4622310412492843641680785 else 4067231237340435816995714)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6513927612784329484682998 else (if b < 39 then 4325758682423564274526751 else 5337099616339488832405956)) else (if b < 41 then 5834482507760520240911471 else (if b < 42 then 4016426609588635638358626 else 4278819184003741468771938))) else (if b < 46 then (if b < 44 then 3957652520276390123397498 else (if b < 45 then 6329572015582966324060505 else 6198421454697725007390970)) else (if b < 48 then (if b < 47 then 4942548041772532887264627 else 4413589176612593118073254) else (if b < 49 then 4353992809971306400646125 else 4419582212735590740260008))))))

theorem alpha_row_244 : alphaRow 244 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 244 380000000000000000000000000 alphaValues244
  · intro b
    fin_cases b
    · exact alpha_part_244_0
    · exact alpha_part_244_1
    · exact alpha_part_244_2
    · exact alpha_part_244_3
    · exact alpha_part_244_4
    · exact alpha_part_244_5
    · exact alpha_part_244_6
    · exact alpha_part_244_7
    · exact alpha_part_244_8
    · exact alpha_part_244_9
    · exact alpha_part_244_10
    · exact alpha_part_244_11
    · exact alpha_part_244_12
    · exact alpha_part_244_13
    · exact alpha_part_244_14
    · exact alpha_part_244_15
    · exact alpha_part_244_16
    · exact alpha_part_244_17
    · exact alpha_part_244_18
    · exact alpha_part_244_19
    · exact alpha_part_244_20
    · exact alpha_part_244_21
    · exact alpha_part_244_22
    · exact alpha_part_244_23
    · exact alpha_part_244_24
    · exact alpha_part_244_25
    · exact alpha_part_244_26
    · exact alpha_part_244_27
    · exact alpha_part_244_28
    · exact alpha_part_244_29
    · exact alpha_part_244_30
    · exact alpha_part_244_31
    · exact alpha_part_244_32
    · exact alpha_part_244_33
    · exact alpha_part_244_34
    · exact alpha_part_244_35
    · exact alpha_part_244_36
    · exact alpha_part_244_37
    · exact alpha_part_244_38
    · exact alpha_part_244_39
    · exact alpha_part_244_40
    · exact alpha_part_244_41
    · exact alpha_part_244_42
    · exact alpha_part_244_43
    · exact alpha_part_244_44
    · exact alpha_part_244_45
    · exact alpha_part_244_46
    · exact alpha_part_244_47
    · exact alpha_part_244_48
    · exact alpha_part_244_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
