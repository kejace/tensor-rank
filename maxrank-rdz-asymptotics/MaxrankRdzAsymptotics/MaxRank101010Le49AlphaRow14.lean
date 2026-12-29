module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized14 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1097565387943286521056172 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r984 col / rDen col % 65536))) + (1139203131687643350219444 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r994 col / rDen col % 65536))) + (1218550120574748164884165 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1004 col / rDen col % 65536))) + (1177955349303354999136228 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1014 col / rDen col % 65536))) + (1121299699207648526148347 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1024 col / rDen col % 65536))) + (1159733534477119731392107 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1034 col / rDen col % 65536))) + (1182135575520580897153520 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1044 col / rDen col % 65536))) + (1020552309992414171251168 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1054 col / rDen col % 65536))) + (1353309833710102627008275 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1064 col / rDen col % 65536))) + (1078591255659210340357204 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1074 col / rDen col % 65536))) + (1183075807887207075184456 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1084 col / rDen col % 65536))) + (1206219824028876778023452 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1094 col / rDen col % 65536))) + (1255117630960593277113244 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1104 col / rDen col % 65536))) + (1219310152006819397641556 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1114 col / rDen col % 65536))) + (1261490837922422476219651 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1124 col / rDen col % 65536))) + (1167568491419756561393314 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1134 col / rDen col % 65536))) + (1245365109406247930617816 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1144 col / rDen col % 65536))) + (1220692565355679205457138 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1154 col / rDen col % 65536))) + (1214339907826345001634001 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1164 col / rDen col % 65536))) + (1176980195137321983002794 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1174 col / rDen col % 65536))) + (1226377478594508350051719 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1184 col / rDen col % 65536))) + (1249445897631889027025491 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1194 col / rDen col % 65536))) + (1098676305268569708940456 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1204 col / rDen col % 65536))) + (1239634496653438801473196 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1214 col / rDen col % 65536))) + (1257065442284287548349462 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1224 col / rDen col % 65536))) + (1371477847806812470336981 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1234 col / rDen col % 65536))) + (1432803294100787449941499 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1244 col / rDen col % 65536))) + (1076009627597100017930986 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1254 col / rDen col % 65536))) + (1122561713318324456803993 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1264 col / rDen col % 65536))) + (1187026878515089629506896 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1274 col / rDen col % 65536))) + (1175355596433133663426326 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1284 col / rDen col % 65536))) + (1136848044093749582742454 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1294 col / rDen col % 65536))) + (1388942007704965695024860 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1304 col / rDen col % 65536))) + (1192626393425941142654701 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1314 col / rDen col % 65536))) + (1201924129882238540290924 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1324 col / rDen col % 65536))) + (1314766205353139932018420 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1334 col / rDen col % 65536))) + (1101070940219227077100726 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1344 col / rDen col % 65536))) + (1217057371764166641374208 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1354 col / rDen col % 65536))) + (1126396537164853450349763 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1364 col / rDen col % 65536))) + (1254195767725801246871092 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1374 col / rDen col % 65536))) + (1179085664130858539295251 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1384 col / rDen col % 65536))) + (1210230654815453541859174 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1394 col / rDen col % 65536))) + (1259744295255556625194646 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1404 col / rDen col % 65536))) + (1124667307565122902286676 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1414 col / rDen col % 65536))) + (1126980059288038256236135 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1424 col / rDen col % 65536))) + (1048699993570600257102668 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1434 col / rDen col % 65536))) + (1162172428889341344130783 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1444 col / rDen col % 65536))) + (1175657254802394655969967 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1454 col / rDen col % 65536))) + (1196674857900940828005684 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 175815836932260534843567220 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_14 (col : Nat) : specialized14 col = jrNat 14 col := by
  rfl

def alphaSpecial14 (b : Nat) : Nat :=
  sumNat (fun j => (specialized14 (20*b+j) - if 14 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_14 (b : Nat) : alphaPart 14 b = alphaSpecial14 b := by
  unfold alphaPart alphaSpecial14
  simp only [specialized_correct_14]

theorem alpha_part_14_0 : alphaPart 14 0 = 4738283936687526664466286 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_1 : alphaPart 14 1 = 6421957105640643727583979 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_2 : alphaPart 14 2 = 3601705557038636132859220 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_3 : alphaPart 14 3 = 5450581587630061304158414 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_4 : alphaPart 14 4 = 5294357695516984203165131 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_5 : alphaPart 14 5 = 4732442410482262345987056 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_6 : alphaPart 14 6 = 5144101121808979989451065 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_7 : alphaPart 14 7 = 4238695441228648518595763 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_8 : alphaPart 14 8 = 5264770909669054558134303 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_9 : alphaPart 14 9 = 5099959709182103521398100 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_10 : alphaPart 14 10 = 3875390443491421674886366 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_11 : alphaPart 14 11 = 5063378867360142334373109 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_12 : alphaPart 14 12 = 5610806929938383554609774 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_13 : alphaPart 14 13 = 4850130221949785257903101 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_14 : alphaPart 14 14 = 4920162503351972911094383 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_15 : alphaPart 14 15 = 5331413545010434383125515 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_16 : alphaPart 14 16 = 5008828909082123628362415 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_17 : alphaPart 14 17 = 4622794322118102031888084 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_18 : alphaPart 14 18 = 4989204825940802622941582 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_19 : alphaPart 14 19 = 5813469152058169999710218 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_20 : alphaPart 14 20 = 5488341663208735447795149 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_21 : alphaPart 14 21 = 4479617906288715598483416 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_22 : alphaPart 14 22 = 5081320485331260775529560 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_23 : alphaPart 14 23 = 4681199418280987633592881 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_24 : alphaPart 14 24 = 6559350292120066993804619 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_25 : alphaPart 14 25 = 6171084797982655524720190 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_26 : alphaPart 14 26 = 4261093271584019954296268 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_27 : alphaPart 14 27 = 4845699053778996538832935 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_28 : alphaPart 14 28 = 7192219813620119812373916 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_29 : alphaPart 14 29 = 4499812417808648729121412 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_30 : alphaPart 14 30 = 7007194884326566867914019 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_31 : alphaPart 14 31 = 4827123485124649538738930 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_32 : alphaPart 14 32 = 5473731780535988050058339 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_33 : alphaPart 14 33 = 5116797872009487145075774 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_34 : alphaPart 14 34 = 4088104947170151388423571 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_35 : alphaPart 14 35 = 5057560336065446510926039 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_36 : alphaPart 14 36 = 6170024981189190610108743 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_37 : alphaPart 14 37 = 4649681357113784757399397 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_38 : alphaPart 14 38 = 4957470809201888109266369 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_39 : alphaPart 14 39 = 4014773110634679963649998 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_40 : alphaPart 14 40 = 4847898413351613447149204 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_41 : alphaPart 14 41 = 5257857026829951457773514 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_42 : alphaPart 14 42 = 5006896084598083497701062 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_43 : alphaPart 14 43 = 5752132724129475329422756 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_44 : alphaPart 14 44 = 5419597895956088401058010 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_45 : alphaPart 14 45 = 5163015881027342130048803 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_46 : alphaPart 14 46 = 4215223681166482647879827 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_47 : alphaPart 14 47 = 4415314477817054619140425 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_48 : alphaPart 14 48 = 5639316771116758147139635 := by
  rw [alpha_special_eq_14]
  decide +kernel
theorem alpha_part_14_49 : alphaPart 14 49 = 4463697005404931148162640 := by
  rw [alpha_special_eq_14]
  decide +kernel

def alphaValues14 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4738283936687526664466286 else (if b < 2 then 6421957105640643727583979 else 3601705557038636132859220)) else (if b < 4 then 5450581587630061304158414 else (if b < 5 then 5294357695516984203165131 else 4732442410482262345987056))) else (if b < 9 then (if b < 7 then 5144101121808979989451065 else (if b < 8 then 4238695441228648518595763 else 5264770909669054558134303)) else (if b < 10 then 5099959709182103521398100 else (if b < 11 then 3875390443491421674886366 else 5063378867360142334373109)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5610806929938383554609774 else (if b < 14 then 4850130221949785257903101 else 4920162503351972911094383)) else (if b < 16 then 5331413545010434383125515 else (if b < 17 then 5008828909082123628362415 else 4622794322118102031888084))) else (if b < 21 then (if b < 19 then 4989204825940802622941582 else (if b < 20 then 5813469152058169999710218 else 5488341663208735447795149)) else (if b < 23 then (if b < 22 then 4479617906288715598483416 else 5081320485331260775529560) else (if b < 24 then 4681199418280987633592881 else 6559350292120066993804619))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6171084797982655524720190 else (if b < 27 then 4261093271584019954296268 else 4845699053778996538832935)) else (if b < 29 then 7192219813620119812373916 else (if b < 30 then 4499812417808648729121412 else 7007194884326566867914019))) else (if b < 34 then (if b < 32 then 4827123485124649538738930 else (if b < 33 then 5473731780535988050058339 else 5116797872009487145075774)) else (if b < 35 then 4088104947170151388423571 else (if b < 36 then 5057560336065446510926039 else 6170024981189190610108743)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4649681357113784757399397 else (if b < 39 then 4957470809201888109266369 else 4014773110634679963649998)) else (if b < 41 then 4847898413351613447149204 else (if b < 42 then 5257857026829951457773514 else 5006896084598083497701062))) else (if b < 46 then (if b < 44 then 5752132724129475329422756 else (if b < 45 then 5419597895956088401058010 else 5163015881027342130048803)) else (if b < 48 then (if b < 47 then 4215223681166482647879827 else 4415314477817054619140425) else (if b < 49 then 5639316771116758147139635 else 4463697005404931148162640))))))

theorem alpha_row_14 : alphaRow 14 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 14 380000000000000000000000000 alphaValues14
  · intro b
    fin_cases b
    · exact alpha_part_14_0
    · exact alpha_part_14_1
    · exact alpha_part_14_2
    · exact alpha_part_14_3
    · exact alpha_part_14_4
    · exact alpha_part_14_5
    · exact alpha_part_14_6
    · exact alpha_part_14_7
    · exact alpha_part_14_8
    · exact alpha_part_14_9
    · exact alpha_part_14_10
    · exact alpha_part_14_11
    · exact alpha_part_14_12
    · exact alpha_part_14_13
    · exact alpha_part_14_14
    · exact alpha_part_14_15
    · exact alpha_part_14_16
    · exact alpha_part_14_17
    · exact alpha_part_14_18
    · exact alpha_part_14_19
    · exact alpha_part_14_20
    · exact alpha_part_14_21
    · exact alpha_part_14_22
    · exact alpha_part_14_23
    · exact alpha_part_14_24
    · exact alpha_part_14_25
    · exact alpha_part_14_26
    · exact alpha_part_14_27
    · exact alpha_part_14_28
    · exact alpha_part_14_29
    · exact alpha_part_14_30
    · exact alpha_part_14_31
    · exact alpha_part_14_32
    · exact alpha_part_14_33
    · exact alpha_part_14_34
    · exact alpha_part_14_35
    · exact alpha_part_14_36
    · exact alpha_part_14_37
    · exact alpha_part_14_38
    · exact alpha_part_14_39
    · exact alpha_part_14_40
    · exact alpha_part_14_41
    · exact alpha_part_14_42
    · exact alpha_part_14_43
    · exact alpha_part_14_44
    · exact alpha_part_14_45
    · exact alpha_part_14_46
    · exact alpha_part_14_47
    · exact alpha_part_14_48
    · exact alpha_part_14_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
