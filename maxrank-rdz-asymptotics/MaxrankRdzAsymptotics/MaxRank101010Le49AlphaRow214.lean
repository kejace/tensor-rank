module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized214 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1097565387943286521056172 * (r2 col / rDen col % 65536) + 1294359479391458580148654 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r984 col / rDen col % 65536))) + (1139203131687643350219444 * (r12 col / rDen col % 65536) + 1344401000156372111896604 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r994 col / rDen col % 65536))) + (1218550120574748164884165 * (r22 col / rDen col % 65536) + 1180123737390195682668013 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1004 col / rDen col % 65536))) + (1177955349303354999136228 * (r32 col / rDen col % 65536) + 1162943070131660627222476 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1014 col / rDen col % 65536))) + (1121299699207648526148347 * (r42 col / rDen col % 65536) + 1245738721197972794579436 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1024 col / rDen col % 65536))) + (1159733534477119731392107 * (r52 col / rDen col % 65536) + 1158956132254302467487298 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1034 col / rDen col % 65536))) + (1182135575520580897153520 * (r62 col / rDen col % 65536) + 1212542488019413404791310 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1044 col / rDen col % 65536))) + (1020552309992414171251168 * (r72 col / rDen col % 65536) + 1341625957776245627791248 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1054 col / rDen col % 65536))) + (1353309833710102627008275 * (r82 col / rDen col % 65536) + 1364452822939501552036404 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1064 col / rDen col % 65536))) + (1078591255659210340357204 * (r92 col / rDen col % 65536) + 1187442330132160152656204 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1074 col / rDen col % 65536))) + (1183075807887207075184456 * (r102 col / rDen col % 65536) + 1083028264883624022100996 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1084 col / rDen col % 65536))) + (1206219824028876778023452 * (r112 col / rDen col % 65536) + 1207566279430774332499824 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1094 col / rDen col % 65536))) + (1255117630960593277113244 * (r122 col / rDen col % 65536) + 1256595864434829580372384 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1104 col / rDen col % 65536))) + (1219310152006819397641556 * (r132 col / rDen col % 65536) + 1235284303531073347987716 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1114 col / rDen col % 65536))) + (1261490837922422476219651 * (r142 col / rDen col % 65536) + 1212353142099449803147426 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1124 col / rDen col % 65536))) + (1167568491419756561393314 * (r152 col / rDen col % 65536) + 1162046671786946095990108 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1134 col / rDen col % 65536))) + (1245365109406247930617816 * (r162 col / rDen col % 65536) + 1254433755298546679977216 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1144 col / rDen col % 65536))) + (1220692565355679205457138 * (r172 col / rDen col % 65536) + 1147702439060936189139308 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1154 col / rDen col % 65536))) + (1214339907826345001634001 * (r182 col / rDen col % 65536) + 1125950653740732874484556 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1164 col / rDen col % 65536))) + (1176980195137321983002794 * (r192 col / rDen col % 65536) + 1241257766760507144854140 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1174 col / rDen col % 65536))) + (1226377478594508350051719 * (r202 col / rDen col % 65536) + 1152932872897920867846994 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1184 col / rDen col % 65536))) + (1249445897631889027025491 * (r212 col / rDen col % 65536) + 1160695359610832939182561 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1194 col / rDen col % 65536))) + (1098676305268569708940456 * (r222 col / rDen col % 65536) + 1001659529901658825787000 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1204 col / rDen col % 65536))) + (1239634496653438801473196 * (r232 col / rDen col % 65536) + 1177793324169314583398482 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1214 col / rDen col % 65536))) + (1257065442284287548349462 * (r242 col / rDen col % 65536) + 1177711684782418697926172 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1224 col / rDen col % 65536))) + (1371477847806812470336981 * (r252 col / rDen col % 65536) + 1270141292044193546605366 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1234 col / rDen col % 65536))) + (1432803294100787449941499 * (r262 col / rDen col % 65536) + 916534268354695988626495 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1244 col / rDen col % 65536))) + (1076009627597100017930986 * (r272 col / rDen col % 65536) + 1174307588948341476417886 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1254 col / rDen col % 65536))) + (1122561713318324456803993 * (r282 col / rDen col % 65536) + 1102983628264351852978639 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1264 col / rDen col % 65536))) + (1187026878515089629506896 * (r292 col / rDen col % 65536) + 1189854885721132408419154 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1274 col / rDen col % 65536))) + (1175355596433133663426326 * (r302 col / rDen col % 65536) + 1256189950762980471691906 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1284 col / rDen col % 65536))) + (1136848044093749582742454 * (r312 col / rDen col % 65536) + 1165066346091437130563185 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1294 col / rDen col % 65536))) + (1388942007704965695024860 * (r322 col / rDen col % 65536) + 1411694484149713660787852 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1304 col / rDen col % 65536))) + (1192626393425941142654701 * (r332 col / rDen col % 65536) + 1150417315906536861645364 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1314 col / rDen col % 65536))) + (1201924129882238540290924 * (r342 col / rDen col % 65536) + 1227401871387215183785984 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1324 col / rDen col % 65536))) + (1314766205353139932018420 * (r352 col / rDen col % 65536) + 1259339102498505300086062 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1334 col / rDen col % 65536))) + (1101070940219227077100726 * (r362 col / rDen col % 65536) + 1175065482991548423661501 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1344 col / rDen col % 65536))) + (1217057371764166641374208 * (r372 col / rDen col % 65536) + 1090138210635263755860992 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1354 col / rDen col % 65536))) + (1126396537164853450349763 * (r382 col / rDen col % 65536) + 1147971276944935710830843 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1364 col / rDen col % 65536))) + (1254195767725801246871092 * (r392 col / rDen col % 65536) + 1239870755324871474495196 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1374 col / rDen col % 65536))) + (1179085664130858539295251 * (r402 col / rDen col % 65536) + 1207814251635805151382056 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1384 col / rDen col % 65536))) + (1210230654815453541859174 * (r412 col / rDen col % 65536) + 1211243830888016654563560 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1394 col / rDen col % 65536))) + (1259744295255556625194646 * (r422 col / rDen col % 65536) + 1128616542751794098358796 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1404 col / rDen col % 65536))) + (1124667307565122902286676 * (r432 col / rDen col % 65536) + 1295446297564404111353964 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1414 col / rDen col % 65536))) + (1126980059288038256236135 * (r442 col / rDen col % 65536) + 1227821159294847891096475 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1424 col / rDen col % 65536))) + (1048699993570600257102668 * (r452 col / rDen col % 65536) + 1417868928505164993640806 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1434 col / rDen col % 65536))) + (1162172428889341344130783 * (r462 col / rDen col % 65536) + 1224260128845561371587738 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1444 col / rDen col % 65536))) + (1175657254802394655969967 * (r472 col / rDen col % 65536) + 1318272239223934816384174 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1454 col / rDen col % 65536))) + (1196674857900940828005684 * (r482 col / rDen col % 65536) + 1229122817241221843647984 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 175839975656415816219743727 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_214 (col : Nat) : specialized214 col = jrNat 214 col := by
  rfl

def alphaSpecial214 (b : Nat) : Nat :=
  sumNat (fun j => (specialized214 (20*b+j) - if 214 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_214 (b : Nat) : alphaPart 214 b = alphaSpecial214 b := by
  unfold alphaPart alphaSpecial214
  simp only [specialized_correct_214]

theorem alpha_part_214_0 : alphaPart 214 0 = 5592829294849811046536324 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_1 : alphaPart 214 1 = 5467545764910284596141637 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_2 : alphaPart 214 2 = 5284781779087950143847762 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_3 : alphaPart 214 3 = 4844301204970467934823458 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_4 : alphaPart 214 4 = 6254170490316842628845564 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_5 : alphaPart 214 5 = 4950278040299922542047003 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_6 : alphaPart 214 6 = 6376514703636702341223771 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_7 : alphaPart 214 7 = 6417276639327388085954264 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_8 : alphaPart 214 8 = 5080767837573184848815717 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_9 : alphaPart 214 9 = 4004746173468476408956717 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_10 : alphaPart 214 10 = 5310399898647879588372710 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_11 : alphaPart 214 11 = 5988427664837147447072314 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_12 : alphaPart 214 12 = 4825628140648317110758855 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_13 : alphaPart 214 13 = 6555715084653382318025460 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_14 : alphaPart 214 14 = 4343575876206257872363634 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_15 : alphaPart 214 15 = 6993511924725812609362778 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_16 : alphaPart 214 16 = 6064536988906745791442656 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_17 : alphaPart 214 17 = 6429690253468006155599979 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_18 : alphaPart 214 18 = 5419636787865055095634804 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_19 : alphaPart 214 19 = 4921443718155324271484767 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_20 : alphaPart 214 20 = 6482584698331361744445510 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_21 : alphaPart 214 21 = 4797195998226294563067464 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_22 : alphaPart 214 22 = 5567573525306716420703750 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_23 : alphaPart 214 23 = 7659821517588433310517639 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_24 : alphaPart 214 24 = 7605018134643576695788931 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_25 : alphaPart 214 25 = 5152670450573264564804075 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_26 : alphaPart 214 26 = 5459626074922634336645182 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_27 : alphaPart 214 27 = 6048138395367543591509093 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_28 : alphaPart 214 28 = 5383726599716565754867646 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_29 : alphaPart 214 29 = 5473039094065778103316860 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_30 : alphaPart 214 30 = 6373566760837334164355273 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_31 : alphaPart 214 31 = 5529871101740356187372315 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_32 : alphaPart 214 32 = 5736480181152569561864374 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_33 : alphaPart 214 33 = 5067697794816887919906150 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_34 : alphaPart 214 34 = 6585372091437492680245381 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_35 : alphaPart 214 35 = 8677845784305119944961586 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_36 : alphaPart 214 36 = 5646543366324748470406291 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_37 : alphaPart 214 37 = 4917034309044971211830518 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_38 : alphaPart 214 38 = 5429793385565813700110253 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_39 : alphaPart 214 39 = 6383622780800601691398996 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_40 : alphaPart 214 40 = 5853540013102750818001140 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_41 : alphaPart 214 41 = 6009601051169632695830144 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_42 : alphaPart 214 42 = 4963453485485679730993376 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_43 : alphaPart 214 43 = 4874423641654883071834852 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_44 : alphaPart 214 44 = 4412493353799815637406775 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_45 : alphaPart 214 45 = 5559421277579593989600177 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_46 : alphaPart 214 46 = 7660455309710525380964411 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_47 : alphaPart 214 47 = 4525703060727462913488572 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_48 : alphaPart 214 48 = 4962429027718429062589157 := by
  rw [alpha_special_eq_214]
  decide +kernel
theorem alpha_part_214_49 : alphaPart 214 49 = 4438584067555892342296513 := by
  rw [alpha_special_eq_214]
  decide +kernel

def alphaValues214 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5592829294849811046536324 else (if b < 2 then 5467545764910284596141637 else 5284781779087950143847762)) else (if b < 4 then 4844301204970467934823458 else (if b < 5 then 6254170490316842628845564 else 4950278040299922542047003))) else (if b < 9 then (if b < 7 then 6376514703636702341223771 else (if b < 8 then 6417276639327388085954264 else 5080767837573184848815717)) else (if b < 10 then 4004746173468476408956717 else (if b < 11 then 5310399898647879588372710 else 5988427664837147447072314)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4825628140648317110758855 else (if b < 14 then 6555715084653382318025460 else 4343575876206257872363634)) else (if b < 16 then 6993511924725812609362778 else (if b < 17 then 6064536988906745791442656 else 6429690253468006155599979))) else (if b < 21 then (if b < 19 then 5419636787865055095634804 else (if b < 20 then 4921443718155324271484767 else 6482584698331361744445510)) else (if b < 23 then (if b < 22 then 4797195998226294563067464 else 5567573525306716420703750) else (if b < 24 then 7659821517588433310517639 else 7605018134643576695788931))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5152670450573264564804075 else (if b < 27 then 5459626074922634336645182 else 6048138395367543591509093)) else (if b < 29 then 5383726599716565754867646 else (if b < 30 then 5473039094065778103316860 else 6373566760837334164355273))) else (if b < 34 then (if b < 32 then 5529871101740356187372315 else (if b < 33 then 5736480181152569561864374 else 5067697794816887919906150)) else (if b < 35 then 6585372091437492680245381 else (if b < 36 then 8677845784305119944961586 else 5646543366324748470406291)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4917034309044971211830518 else (if b < 39 then 5429793385565813700110253 else 6383622780800601691398996)) else (if b < 41 then 5853540013102750818001140 else (if b < 42 then 6009601051169632695830144 else 4963453485485679730993376))) else (if b < 46 then (if b < 44 then 4874423641654883071834852 else (if b < 45 then 4412493353799815637406775 else 5559421277579593989600177)) else (if b < 48 then (if b < 47 then 7660455309710525380964411 else 4525703060727462913488572) else (if b < 49 then 4962429027718429062589157 else 4438584067555892342296513))))))

theorem alpha_row_214 : alphaRow 214 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 214 380000000000000000000000000 alphaValues214
  · intro b
    fin_cases b
    · exact alpha_part_214_0
    · exact alpha_part_214_1
    · exact alpha_part_214_2
    · exact alpha_part_214_3
    · exact alpha_part_214_4
    · exact alpha_part_214_5
    · exact alpha_part_214_6
    · exact alpha_part_214_7
    · exact alpha_part_214_8
    · exact alpha_part_214_9
    · exact alpha_part_214_10
    · exact alpha_part_214_11
    · exact alpha_part_214_12
    · exact alpha_part_214_13
    · exact alpha_part_214_14
    · exact alpha_part_214_15
    · exact alpha_part_214_16
    · exact alpha_part_214_17
    · exact alpha_part_214_18
    · exact alpha_part_214_19
    · exact alpha_part_214_20
    · exact alpha_part_214_21
    · exact alpha_part_214_22
    · exact alpha_part_214_23
    · exact alpha_part_214_24
    · exact alpha_part_214_25
    · exact alpha_part_214_26
    · exact alpha_part_214_27
    · exact alpha_part_214_28
    · exact alpha_part_214_29
    · exact alpha_part_214_30
    · exact alpha_part_214_31
    · exact alpha_part_214_32
    · exact alpha_part_214_33
    · exact alpha_part_214_34
    · exact alpha_part_214_35
    · exact alpha_part_214_36
    · exact alpha_part_214_37
    · exact alpha_part_214_38
    · exact alpha_part_214_39
    · exact alpha_part_214_40
    · exact alpha_part_214_41
    · exact alpha_part_214_42
    · exact alpha_part_214_43
    · exact alpha_part_214_44
    · exact alpha_part_214_45
    · exact alpha_part_214_46
    · exact alpha_part_214_47
    · exact alpha_part_214_48
    · exact alpha_part_214_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
