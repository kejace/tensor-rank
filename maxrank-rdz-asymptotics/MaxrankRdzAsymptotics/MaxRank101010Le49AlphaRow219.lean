module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized219 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1098783679404934149570610 * (r2 col / rDen col % 65536) + 1293424828755848622186813 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r989 col / rDen col % 65536))) + (1252205739920007469161446 * (r12 col / rDen col % 65536) + 1124830452790224406631346 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r999 col / rDen col % 65536))) + (1214229669820351617085471 * (r22 col / rDen col % 65536) + 1193053297509978822693911 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1009 col / rDen col % 65536))) + (1342863093300986195878247 * (r32 col / rDen col % 65536) + 1407786348384499409446701 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1019 col / rDen col % 65536))) + (1317510655657695431775159 * (r42 col / rDen col % 65536) + 1163307882130562969384156 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1029 col / rDen col % 65536))) + (1349809648540588824080413 * (r52 col / rDen col % 65536) + 1352036083060959089490670 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1039 col / rDen col % 65536))) + (1204253700513422520381920 * (r62 col / rDen col % 65536) + 1209556553156190184682460 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1049 col / rDen col % 65536))) + (1134662230158458529998812 * (r72 col / rDen col % 65536) + 1261240970513369058711202 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1059 col / rDen col % 65536))) + (1382567767444179310403880 * (r82 col / rDen col % 65536) + 1395968768701542105114464 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1069 col / rDen col % 65536))) + (1138038343365757930442986 * (r92 col / rDen col % 65536) + 1197241195795637367360486 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1079 col / rDen col % 65536))) + (1206870500498338630881988 * (r102 col / rDen col % 65536) + 1198915779632389105838354 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1089 col / rDen col % 65536))) + (1188533790831222705723186 * (r112 col / rDen col % 65536) + 1198680502620271579491656 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1099 col / rDen col % 65536))) + (1164249072242350975039582 * (r122 col / rDen col % 65536) + 1162819323947982112773712 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1109 col / rDen col % 65536))) + (1205034907955400309355486 * (r132 col / rDen col % 65536) + 1199049543652274515026406 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1119 col / rDen col % 65536))) + (1369856490816426835522351 * (r142 col / rDen col % 65536) + 1219418754377393674792426 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1129 col / rDen col % 65536))) + (1203167097215050871373328 * (r152 col / rDen col % 65536) + 1202398221956570339502304 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1139 col / rDen col % 65536))) + (1315266603364301927659598 * (r162 col / rDen col % 65536) + 1341731633754578888763968 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1149 col / rDen col % 65536))) + (1201913370063129328434800 * (r172 col / rDen col % 65536) + 1245412192053805970708640 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1159 col / rDen col % 65536))) + (1209475397342711140311001 * (r182 col / rDen col % 65536) + 1200503108095167570365356 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1169 col / rDen col % 65536))) + (1145256546506032800283504 * (r192 col / rDen col % 65536) + 1273365053677056557506720 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1179 col / rDen col % 65536))) + (1212516845111205642697765 * (r202 col / rDen col % 65536) + 1197404158578278849381590 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1189 col / rDen col % 65536))) + (1106236083942237849019745 * (r212 col / rDen col % 65536) + 1331155919641534450774427 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1199 col / rDen col % 65536))) + (1311386295717336573638716 * (r222 col / rDen col % 65536) + 1401548915054066497985908 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1209 col / rDen col % 65536))) + (1331026656030601809565816 * (r232 col / rDen col % 65536) + 1085139837926610433504468 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1219 col / rDen col % 65536))) + (1379538906343512204643807 * (r242 col / rDen col % 65536) + 1098298864147203449200342 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1229 col / rDen col % 65536))) + (1238962754830448422216538 * (r252 col / rDen col % 65536) + 1220237429811203847932172 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1239 col / rDen col % 65536))) + (1386531011554814478078319 * (r262 col / rDen col % 65536) + 976967433884225254065955 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1249 col / rDen col % 65536))) + (1296653805519749314911745 * (r272 col / rDen col % 65536) + 1231774711129304551457555 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1259 col / rDen col % 65536))) + (1191396553611751004752483 * (r282 col / rDen col % 65536) + 1187422802530941831641749 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1269 col / rDen col % 65536))) + (1215952215059016778141936 * (r292 col / rDen col % 65536) + 1215044833425406552825750 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1279 col / rDen col % 65536))) + (1145268206679132773328161 * (r302 col / rDen col % 65536) + 1298550537034820336238403 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1289 col / rDen col % 65536))) + (1398525474723204458112472 * (r312 col / rDen col % 65536) + 1324297596742129248644164 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1299 col / rDen col % 65536))) + (1125175077113534178118414 * (r322 col / rDen col % 65536) + 1114589713562618016441958 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1309 col / rDen col % 65536))) + (1251836248587165865837151 * (r332 col / rDen col % 65536) + 1362957315177208804479228 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1319 col / rDen col % 65536))) + (1141282749111758916169012 * (r342 col / rDen col % 65536) + 1387422285530007094546432 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1329 col / rDen col % 65536))) + (1098662563103924728277848 * (r352 col / rDen col % 65536) + 1156405860400714898413444 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1339 col / rDen col % 65536))) + (1295713098192186494833952 * (r362 col / rDen col % 65536) + 1236172120233666828248560 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1349 col / rDen col % 65536))) + (1209380136745696443989808 * (r372 col / rDen col % 65536) + 1202289049078647846683792 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1359 col / rDen col % 65536))) + (1063083729715972531927570 * (r382 col / rDen col % 65536) + 1101209653571686745714530 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1369 col / rDen col % 65536))) + (1302391872677871043689500 * (r392 col / rDen col % 65536) + 1272815908377914731079956 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1379 col / rDen col % 65536))) + (1205844099461736194349166 * (r402 col / rDen col % 65536) + 1208811023247582240838672 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1389 col / rDen col % 65536))) + (1110330661600458571859482 * (r412 col / rDen col % 65536) + 1033773671945806543622424 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1399 col / rDen col % 65536))) + (1186677950822354107333801 * (r422 col / rDen col % 65536) + 1244084494327175878939426 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1409 col / rDen col % 65536))) + (1182228471004444304308801 * (r432 col / rDen col % 65536) + 1236339873169097203128943 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1419 col / rDen col % 65536))) + (1318573636338603909674848 * (r442 col / rDen col % 65536) + 1183642842997697699097568 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1429 col / rDen col % 65536))) + (1091248537806215843427020 * (r452 col / rDen col % 65536) + 1362383334635216481442086 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1439 col / rDen col % 65536))) + (1250289678424369179298632 * (r462 col / rDen col % 65536) + 1195359184293993457668272 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1449 col / rDen col % 65536))) + (1225326857786269640676951 * (r472 col / rDen col % 65536) + 1155019232057689650784126 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1459 col / rDen col % 65536))) + (1207778105547554968838239 * (r482 col / rDen col % 65536) + 1210817946847612415654164 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 178356747768927622584099311 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_219 (col : Nat) : specialized219 col = jrNat 219 col := by
  rfl

def alphaSpecial219 (b : Nat) : Nat :=
  sumNat (fun j => (specialized219 (20*b+j) - if 219 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_219 (b : Nat) : alphaPart 219 b = alphaSpecial219 b := by
  unfold alphaPart alphaSpecial219
  simp only [specialized_correct_219]

theorem alpha_part_219_0 : alphaPart 219 0 = 6358517170715814165587926 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_1 : alphaPart 219 1 = 7230360921535169880577683 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_2 : alphaPart 219 2 = 4903712142331826173591646 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_3 : alphaPart 219 3 = 5152616259188834339015821 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_4 : alphaPart 219 4 = 4099785367441618835658662 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_5 : alphaPart 219 5 = 5920042779949887373092605 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_6 : alphaPart 219 6 = 6438644636062428769436032 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_7 : alphaPart 219 7 = 5859782515246180351041335 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_8 : alphaPart 219 8 = 5287038282182646399039379 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_9 : alphaPart 219 9 = 4566091518714115310407809 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_10 : alphaPart 219 10 = 4426256505522802921605667 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_11 : alphaPart 219 11 = 3850744250132799161774807 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_12 : alphaPart 219 12 = 4435267738146522707780550 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_13 : alphaPart 219 13 = 6722356313706068836905698 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_14 : alphaPart 219 14 = 5957949376391023365439868 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_15 : alphaPart 219 15 = 6500706406513418499884225 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_16 : alphaPart 219 16 = 4332695507703360332277514 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_17 : alphaPart 219 17 = 5781050423437690120294273 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_18 : alphaPart 219 18 = 6410996565262020758369881 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_19 : alphaPart 219 19 = 3974698607910085012113985 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_20 : alphaPart 219 20 = 6049558079418611002124323 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_21 : alphaPart 219 21 = 3552180429772799359502203 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_22 : alphaPart 219 22 = 6702299645660970766901150 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_23 : alphaPart 219 23 = 6200237127965755906516133 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_24 : alphaPart 219 24 = 5325125125301086565856602 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_25 : alphaPart 219 25 = 6061765811889321740561391 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_26 : alphaPart 219 26 = 6460756821857006866980698 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_27 : alphaPart 219 27 = 5666142198662683846128150 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_28 : alphaPart 219 28 = 6510672166554255639287529 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_29 : alphaPart 219 29 = 5614296636376272978434321 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_30 : alphaPart 219 30 = 4414199739957301284599263 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_31 : alphaPart 219 31 = 6992020885781341510137180 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_32 : alphaPart 219 32 = 5207237812964367269316668 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_33 : alphaPart 219 33 = 5642455723829337576320006 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_34 : alphaPart 219 34 = 4547010430475922603647912 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_35 : alphaPart 219 35 = 7384232370253745859629164 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_36 : alphaPart 219 36 = 4265040615548149562263678 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_37 : alphaPart 219 37 = 5619307152788516614368118 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_38 : alphaPart 219 38 = 6996901887966394664839506 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_39 : alphaPart 219 39 = 4205085859420434254578747 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_40 : alphaPart 219 40 = 4231493521139663849275733 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_41 : alphaPart 219 41 = 6313743472057660059869103 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_42 : alphaPart 219 42 = 5253704477965228846791950 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_43 : alphaPart 219 43 = 6083373855267052803350683 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_44 : alphaPart 219 44 = 3582518037929378746201137 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_45 : alphaPart 219 45 = 5247187309089836577350394 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_46 : alphaPart 219 46 = 6108908139260799295954182 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_47 : alphaPart 219 47 = 5939746621984319766537205 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_48 : alphaPart 219 48 = 5548295313953321949378718 := by
  rw [alpha_special_eq_219]
  decide +kernel
theorem alpha_part_219_49 : alphaPart 219 49 = 5851096159601174247654799 := by
  rw [alpha_special_eq_219]
  decide +kernel

def alphaValues219 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6358517170715814165587926 else (if b < 2 then 7230360921535169880577683 else 4903712142331826173591646)) else (if b < 4 then 5152616259188834339015821 else (if b < 5 then 4099785367441618835658662 else 5920042779949887373092605))) else (if b < 9 then (if b < 7 then 6438644636062428769436032 else (if b < 8 then 5859782515246180351041335 else 5287038282182646399039379)) else (if b < 10 then 4566091518714115310407809 else (if b < 11 then 4426256505522802921605667 else 3850744250132799161774807)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4435267738146522707780550 else (if b < 14 then 6722356313706068836905698 else 5957949376391023365439868)) else (if b < 16 then 6500706406513418499884225 else (if b < 17 then 4332695507703360332277514 else 5781050423437690120294273))) else (if b < 21 then (if b < 19 then 6410996565262020758369881 else (if b < 20 then 3974698607910085012113985 else 6049558079418611002124323)) else (if b < 23 then (if b < 22 then 3552180429772799359502203 else 6702299645660970766901150) else (if b < 24 then 6200237127965755906516133 else 5325125125301086565856602))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6061765811889321740561391 else (if b < 27 then 6460756821857006866980698 else 5666142198662683846128150)) else (if b < 29 then 6510672166554255639287529 else (if b < 30 then 5614296636376272978434321 else 4414199739957301284599263))) else (if b < 34 then (if b < 32 then 6992020885781341510137180 else (if b < 33 then 5207237812964367269316668 else 5642455723829337576320006)) else (if b < 35 then 4547010430475922603647912 else (if b < 36 then 7384232370253745859629164 else 4265040615548149562263678)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5619307152788516614368118 else (if b < 39 then 6996901887966394664839506 else 4205085859420434254578747)) else (if b < 41 then 4231493521139663849275733 else (if b < 42 then 6313743472057660059869103 else 5253704477965228846791950))) else (if b < 46 then (if b < 44 then 6083373855267052803350683 else (if b < 45 then 3582518037929378746201137 else 5247187309089836577350394)) else (if b < 48 then (if b < 47 then 6108908139260799295954182 else 5939746621984319766537205) else (if b < 49 then 5548295313953321949378718 else 5851096159601174247654799))))))

theorem alpha_row_219 : alphaRow 219 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 219 380000000000000000000000000 alphaValues219
  · intro b
    fin_cases b
    · exact alpha_part_219_0
    · exact alpha_part_219_1
    · exact alpha_part_219_2
    · exact alpha_part_219_3
    · exact alpha_part_219_4
    · exact alpha_part_219_5
    · exact alpha_part_219_6
    · exact alpha_part_219_7
    · exact alpha_part_219_8
    · exact alpha_part_219_9
    · exact alpha_part_219_10
    · exact alpha_part_219_11
    · exact alpha_part_219_12
    · exact alpha_part_219_13
    · exact alpha_part_219_14
    · exact alpha_part_219_15
    · exact alpha_part_219_16
    · exact alpha_part_219_17
    · exact alpha_part_219_18
    · exact alpha_part_219_19
    · exact alpha_part_219_20
    · exact alpha_part_219_21
    · exact alpha_part_219_22
    · exact alpha_part_219_23
    · exact alpha_part_219_24
    · exact alpha_part_219_25
    · exact alpha_part_219_26
    · exact alpha_part_219_27
    · exact alpha_part_219_28
    · exact alpha_part_219_29
    · exact alpha_part_219_30
    · exact alpha_part_219_31
    · exact alpha_part_219_32
    · exact alpha_part_219_33
    · exact alpha_part_219_34
    · exact alpha_part_219_35
    · exact alpha_part_219_36
    · exact alpha_part_219_37
    · exact alpha_part_219_38
    · exact alpha_part_219_39
    · exact alpha_part_219_40
    · exact alpha_part_219_41
    · exact alpha_part_219_42
    · exact alpha_part_219_43
    · exact alpha_part_219_44
    · exact alpha_part_219_45
    · exact alpha_part_219_46
    · exact alpha_part_219_47
    · exact alpha_part_219_48
    · exact alpha_part_219_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
