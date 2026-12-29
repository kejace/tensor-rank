module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized19 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1098783679404934149570610 * (r0 col / rDen col % 65536) + 1288417327582529915387750 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r989 col / rDen col % 65536))) + (1252205739920007469161446 * (r10 col / rDen col % 65536) + 1301096294577143113237376 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r999 col / rDen col % 65536))) + (1214229669820351617085471 * (r20 col / rDen col % 65536) + 1198129491668068342325336 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1009 col / rDen col % 65536))) + (1342863093300986195878247 * (r30 col / rDen col % 65536) + 872829132326703619555822 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1019 col / rDen col % 65536))) + (1317510655657695431775159 * (r40 col / rDen col % 65536) + 1266006074194320346907616 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1029 col / rDen col % 65536))) + (1349809648540588824080413 * (r50 col / rDen col % 65536) + 1347780497487868409773873 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1039 col / rDen col % 65536))) + (1204253700513422520381920 * (r60 col / rDen col % 65536) + 1187451159449403719041094 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1049 col / rDen col % 65536))) + (1134662230158458529998812 * (r70 col / rDen col % 65536) + 1164270117868654628050528 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1059 col / rDen col % 65536))) + (1382567767444179310403880 * (r80 col / rDen col % 65536) + 1363718187927163021549360 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1069 col / rDen col % 65536))) + (1138038343365757930442986 * (r90 col / rDen col % 65536) + 1254443220352796523562736 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1079 col / rDen col % 65536))) + (1206870500498338630881988 * (r100 col / rDen col % 65536) + 1204468361100873639713860 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1089 col / rDen col % 65536))) + (1188533790831222705723186 * (r110 col / rDen col % 65536) + 1187154363899819881262371 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1099 col / rDen col % 65536))) + (1164249072242350975039582 * (r120 col / rDen col % 65536) + 1315006466152007507679442 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1109 col / rDen col % 65536))) + (1205034907955400309355486 * (r130 col / rDen col % 65536) + 1226598263738456906216500 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1119 col / rDen col % 65536))) + (1369856490816426835522351 * (r140 col / rDen col % 65536) + 1209088427758935978825526 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1129 col / rDen col % 65536))) + (1203167097215050871373328 * (r150 col / rDen col % 65536) + 1217100190192270529522816 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1139 col / rDen col % 65536))) + (1315266603364301927659598 * (r160 col / rDen col % 65536) + 1113052568036378943555696 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1149 col / rDen col % 65536))) + (1201913370063129328434800 * (r170 col / rDen col % 65536) + 1141522980584324763879424 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1159 col / rDen col % 65536))) + (1209475397342711140311001 * (r180 col / rDen col % 65536) + 1197930428060417859841186 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1169 col / rDen col % 65536))) + (1145256546506032800283504 * (r190 col / rDen col % 65536) + 1216773981498360892188208 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1179 col / rDen col % 65536))) + (1212516845111205642697765 * (r200 col / rDen col % 65536) + 1242036139687735433644147 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1189 col / rDen col % 65536))) + (1106236083942237849019745 * (r210 col / rDen col % 65536) + 1251919032501013576213106 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1199 col / rDen col % 65536))) + (1311386295717336573638716 * (r220 col / rDen col % 65536) + 1029631707311841848871862 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1209 col / rDen col % 65536))) + (1331026656030601809565816 * (r230 col / rDen col % 65536) + 1174260438687077236642916 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1219 col / rDen col % 65536))) + (1379538906343512204643807 * (r240 col / rDen col % 65536) + 1295199864866700205919920 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1229 col / rDen col % 65536))) + (1238962754830448422216538 * (r250 col / rDen col % 65536) + 1189902099302226610474750 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1239 col / rDen col % 65536))) + (1386531011554814478078319 * (r260 col / rDen col % 65536) + 1151560555295732275117648 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1249 col / rDen col % 65536))) + (1296653805519749314911745 * (r270 col / rDen col % 65536) + 1193809925714033690878626 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1259 col / rDen col % 65536))) + (1191396553611751004752483 * (r280 col / rDen col % 65536) + 1204279780572120385395133 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1269 col / rDen col % 65536))) + (1215952215059016778141936 * (r290 col / rDen col % 65536) + 1178706410129943849553774 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1279 col / rDen col % 65536))) + (1145268206679132773328161 * (r300 col / rDen col % 65536) + 1130318234896730429714229 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1289 col / rDen col % 65536))) + (1398525474723204458112472 * (r310 col / rDen col % 65536) + 1347697257921828720607460 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1299 col / rDen col % 65536))) + (1125175077113534178118414 * (r320 col / rDen col % 65536) + 1306196028451377474019156 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1309 col / rDen col % 65536))) + (1251836248587165865837151 * (r330 col / rDen col % 65536) + 935051103480065445968534 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1319 col / rDen col % 65536))) + (1141282749111758916169012 * (r340 col / rDen col % 65536) + 1202317321602336552532807 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1329 col / rDen col % 65536))) + (1098662563103924728277848 * (r350 col / rDen col % 65536) + 1258698022859449704733108 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1339 col / rDen col % 65536))) + (1295713098192186494833952 * (r360 col / rDen col % 65536) + 1158054187234958615469968 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1349 col / rDen col % 65536))) + (1209380136745696443989808 * (r370 col / rDen col % 65536) + 1200828035802389080909026 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1359 col / rDen col % 65536))) + (1063083729715972531927570 * (r380 col / rDen col % 65536) + 1270753374478663439624338 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1369 col / rDen col % 65536))) + (1302391872677871043689500 * (r390 col / rDen col % 65536) + 1108690342287692452233632 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1379 col / rDen col % 65536))) + (1205844099461736194349166 * (r400 col / rDen col % 65536) + 1217847213425048805233050 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1389 col / rDen col % 65536))) + (1110330661600458571859482 * (r410 col / rDen col % 65536) + 1151305123480821016951516 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1399 col / rDen col % 65536))) + (1186677950822354107333801 * (r420 col / rDen col % 65536) + 1226950050817142517227926 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1409 col / rDen col % 65536))) + (1182228471004444304308801 * (r430 col / rDen col % 65536) + 1220372678344455056679586 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1419 col / rDen col % 65536))) + (1318573636338603909674848 * (r440 col / rDen col % 65536) + 1265171399256127561190560 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1429 col / rDen col % 65536))) + (1091248537806215843427020 * (r450 col / rDen col % 65536) + 1306232460773852567225064 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1439 col / rDen col % 65536))) + (1250289678424369179298632 * (r460 col / rDen col % 65536) + 1249229379292226464334496 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1449 col / rDen col % 65536))) + (1225326857786269640676951 * (r470 col / rDen col % 65536) + 1269004405282292938291601 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1459 col / rDen col % 65536))) + (1207778105547554968838239 * (r480 col / rDen col % 65536) + 1202817153846229653276451 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177802630749016971439820477 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_19 (col : Nat) : specialized19 col = jrNat 19 col := by
  rfl

def alphaSpecial19 (b : Nat) : Nat :=
  sumNat (fun j => (specialized19 (20*b+j) - if 19 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_19 (b : Nat) : alphaPart 19 b = alphaSpecial19 b := by
  unfold alphaPart alphaSpecial19
  simp only [specialized_correct_19]

theorem alpha_part_19_0 : alphaPart 19 0 = 4189664493145273823162213 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_1 : alphaPart 19 1 = 5961736364250100848262986 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_2 : alphaPart 19 2 = 4395133472452707685635622 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_3 : alphaPart 19 3 = 5077219918050413120286100 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_4 : alphaPart 19 4 = 5719535799698927774040724 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_5 : alphaPart 19 5 = 4717624619892143347713092 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_6 : alphaPart 19 6 = 5417270468866413071342486 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_7 : alphaPart 19 7 = 5740422718108331427281478 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_8 : alphaPart 19 8 = 5166365970944566187137951 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_9 : alphaPart 19 9 = 4835153417539854242640090 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_10 : alphaPart 19 10 = 4709125103442787899795755 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_11 : alphaPart 19 11 = 5238760682109147681848456 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_12 : alphaPart 19 12 = 5628866693461081723974206 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_13 : alphaPart 19 13 = 6186478064059087442697713 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_14 : alphaPart 19 14 = 5341805492657741944498613 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_15 : alphaPart 19 15 = 5055914316521274252780984 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_16 : alphaPart 19 16 = 5202693666229967711897507 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_17 : alphaPart 19 17 = 5349943494385134045834483 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_18 : alphaPart 19 18 = 5701800552533446680700078 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_19 : alphaPart 19 19 = 5293738751754662541389736 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_20 : alphaPart 19 20 = 4700365957318277337087663 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_21 : alphaPart 19 21 = 8103209507167768502561554 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_22 : alphaPart 19 22 = 4645764849588731239151742 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_23 : alphaPart 19 23 = 5043368413796102983886811 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_24 : alphaPart 19 24 = 5903623112074484548751778 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_25 : alphaPart 19 25 = 5108637066232074268115189 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_26 : alphaPart 19 26 = 5570468279081717773896916 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_27 : alphaPart 19 27 = 5835392078688929509812072 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_28 : alphaPart 19 28 = 5464773753060735588286368 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_29 : alphaPart 19 29 = 5093443163043639655902924 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_30 : alphaPart 19 30 = 4707230654499774071596740 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_31 : alphaPart 19 31 = 5255747110228011876671223 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_32 : alphaPart 19 32 = 4662433341811452924372184 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_33 : alphaPart 19 33 = 6116731019989602859575163 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_34 : alphaPart 19 34 = 5017914119971672702917423 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_35 : alphaPart 19 35 = 5836398739124950995409274 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_36 : alphaPart 19 36 = 5171727614861917417185919 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_37 : alphaPart 19 37 = 4059396044786627315436924 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_38 : alphaPart 19 38 = 5878103279411283715229872 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_39 : alphaPart 19 39 = 6325441318297952618796195 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_40 : alphaPart 19 40 = 5883747969661482704936986 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_41 : alphaPart 19 41 = 5948755258149020443768492 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_42 : alphaPart 19 42 = 5553269220724657587149760 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_43 : alphaPart 19 43 = 5287485977468104780735538 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_44 : alphaPart 19 44 = 4708813003674960035049238 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_45 : alphaPart 19 45 = 4840205746825003786517570 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_46 : alphaPart 19 46 = 5055283849716503592667033 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_47 : alphaPart 19 47 = 6386116443980094046524911 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_48 : alphaPart 19 48 = 6760138220604250762382515 := by
  rw [alpha_special_eq_19]
  decide +kernel
theorem alpha_part_19_49 : alphaPart 19 49 = 5559780545700680447649119 := by
  rw [alpha_special_eq_19]
  decide +kernel

def alphaValues19 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4189664493145273823162213 else (if b < 2 then 5961736364250100848262986 else 4395133472452707685635622)) else (if b < 4 then 5077219918050413120286100 else (if b < 5 then 5719535799698927774040724 else 4717624619892143347713092))) else (if b < 9 then (if b < 7 then 5417270468866413071342486 else (if b < 8 then 5740422718108331427281478 else 5166365970944566187137951)) else (if b < 10 then 4835153417539854242640090 else (if b < 11 then 4709125103442787899795755 else 5238760682109147681848456)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5628866693461081723974206 else (if b < 14 then 6186478064059087442697713 else 5341805492657741944498613)) else (if b < 16 then 5055914316521274252780984 else (if b < 17 then 5202693666229967711897507 else 5349943494385134045834483))) else (if b < 21 then (if b < 19 then 5701800552533446680700078 else (if b < 20 then 5293738751754662541389736 else 4700365957318277337087663)) else (if b < 23 then (if b < 22 then 8103209507167768502561554 else 4645764849588731239151742) else (if b < 24 then 5043368413796102983886811 else 5903623112074484548751778))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5108637066232074268115189 else (if b < 27 then 5570468279081717773896916 else 5835392078688929509812072)) else (if b < 29 then 5464773753060735588286368 else (if b < 30 then 5093443163043639655902924 else 4707230654499774071596740))) else (if b < 34 then (if b < 32 then 5255747110228011876671223 else (if b < 33 then 4662433341811452924372184 else 6116731019989602859575163)) else (if b < 35 then 5017914119971672702917423 else (if b < 36 then 5836398739124950995409274 else 5171727614861917417185919)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4059396044786627315436924 else (if b < 39 then 5878103279411283715229872 else 6325441318297952618796195)) else (if b < 41 then 5883747969661482704936986 else (if b < 42 then 5948755258149020443768492 else 5553269220724657587149760))) else (if b < 46 then (if b < 44 then 5287485977468104780735538 else (if b < 45 then 4708813003674960035049238 else 4840205746825003786517570)) else (if b < 48 then (if b < 47 then 5055283849716503592667033 else 6386116443980094046524911) else (if b < 49 then 6760138220604250762382515 else 5559780545700680447649119))))))

theorem alpha_row_19 : alphaRow 19 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 19 380000000000000000000000000 alphaValues19
  · intro b
    fin_cases b
    · exact alpha_part_19_0
    · exact alpha_part_19_1
    · exact alpha_part_19_2
    · exact alpha_part_19_3
    · exact alpha_part_19_4
    · exact alpha_part_19_5
    · exact alpha_part_19_6
    · exact alpha_part_19_7
    · exact alpha_part_19_8
    · exact alpha_part_19_9
    · exact alpha_part_19_10
    · exact alpha_part_19_11
    · exact alpha_part_19_12
    · exact alpha_part_19_13
    · exact alpha_part_19_14
    · exact alpha_part_19_15
    · exact alpha_part_19_16
    · exact alpha_part_19_17
    · exact alpha_part_19_18
    · exact alpha_part_19_19
    · exact alpha_part_19_20
    · exact alpha_part_19_21
    · exact alpha_part_19_22
    · exact alpha_part_19_23
    · exact alpha_part_19_24
    · exact alpha_part_19_25
    · exact alpha_part_19_26
    · exact alpha_part_19_27
    · exact alpha_part_19_28
    · exact alpha_part_19_29
    · exact alpha_part_19_30
    · exact alpha_part_19_31
    · exact alpha_part_19_32
    · exact alpha_part_19_33
    · exact alpha_part_19_34
    · exact alpha_part_19_35
    · exact alpha_part_19_36
    · exact alpha_part_19_37
    · exact alpha_part_19_38
    · exact alpha_part_19_39
    · exact alpha_part_19_40
    · exact alpha_part_19_41
    · exact alpha_part_19_42
    · exact alpha_part_19_43
    · exact alpha_part_19_44
    · exact alpha_part_19_45
    · exact alpha_part_19_46
    · exact alpha_part_19_47
    · exact alpha_part_19_48
    · exact alpha_part_19_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
