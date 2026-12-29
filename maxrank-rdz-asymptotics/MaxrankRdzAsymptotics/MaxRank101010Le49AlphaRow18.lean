module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized18 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1107586017572579207611696 * (r0 col / rDen col % 65536) + 1282064526254560773850896 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r988 col / rDen col % 65536))) + (1153455350509536762407850 * (r10 col / rDen col % 65536) + 1090793913461962923839616 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r998 col / rDen col % 65536))) + (1182881406995022150150472 * (r20 col / rDen col % 65536) + 1261940895250334199166784 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1008 col / rDen col % 65536))) + (1240278608607085122251382 * (r30 col / rDen col % 65536) + 1130250420096808856780332 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1018 col / rDen col % 65536))) + (1354636440213031015835549 * (r40 col / rDen col % 65536) + 1285522143943220070662816 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1028 col / rDen col % 65536))) + (1362691675392685677465748 * (r50 col / rDen col % 65536) + 1360476984391573866033508 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1038 col / rDen col % 65536))) + (1214744756851553725662992 * (r60 col / rDen col % 65536) + 1235671648858035611711453 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1048 col / rDen col % 65536))) + (1081574922871803986196772 * (r70 col / rDen col % 65536) + 1132348001282990904185248 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1058 col / rDen col % 65536))) + (1314154960548557545295599 * (r80 col / rDen col % 65536) + 1302731885166516460525234 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1068 col / rDen col % 65536))) + (857237802852386522164369 * (r90 col / rDen col % 65536) + 1434747434952969169771544 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1078 col / rDen col % 65536))) + (1222465289765754991456756 * (r100 col / rDen col % 65536) + 1238289447879712313765236 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1088 col / rDen col % 65536))) + (1177850051700467697578856 * (r110 col / rDen col % 65536) + 1175747918968598472189436 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1098 col / rDen col % 65536))) + (1169637590724168895049953 * (r120 col / rDen col % 65536) + 1302211946451037861698823 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1108 col / rDen col % 65536))) + (1226981933994448186288676 * (r130 col / rDen col % 65536) + 1126915303720769213289176 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1118 col / rDen col % 65536))) + (1228453337814554955261985 * (r140 col / rDen col % 65536) + 1208945550679401940069354 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1128 col / rDen col % 65536))) + (1271843387173697437042681 * (r150 col / rDen col % 65536) + 1119615816911725570832776 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1138 col / rDen col % 65536))) + (1127812136732504747111865 * (r160 col / rDen col % 65536) + 1282055170849265489865416 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1148 col / rDen col % 65536))) + (1205519258415985128226457 * (r170 col / rDen col % 65536) + 1176182354662360769519488 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1158 col / rDen col % 65536))) + (1210674903590825668335481 * (r180 col / rDen col % 65536) + 1173931928492809596367330 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1168 col / rDen col % 65536))) + (1216656036537026551317112 * (r190 col / rDen col % 65536) + 1207972958197476513017560 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1178 col / rDen col % 65536))) + (1181904143855091577643063 * (r200 col / rDen col % 65536) + 959777955261409682322769 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1188 col / rDen col % 65536))) + (1205301585330392283409267 * (r210 col / rDen col % 65536) + 1210443181355917812659446 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1198 col / rDen col % 65536))) + (1163330644290913175928436 * (r220 col / rDen col % 65536) + 1288712160610751095847810 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1208 col / rDen col % 65536))) + (1205111301138315254085556 * (r230 col / rDen col % 65536) + 1210008791197117934410006 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1218 col / rDen col % 65536))) + (1014351683276980352219647 * (r240 col / rDen col % 65536) + 1110535372755460201724080 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1228 col / rDen col % 65536))) + (1363495431615464066745488 * (r250 col / rDen col % 65536) + 1111030044084513559236400 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1238 col / rDen col % 65536))) + (1362192436420017192225517 * (r260 col / rDen col % 65536) + 1159421748881915233945840 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1248 col / rDen col % 65536))) + (1131104292046592764463434 * (r270 col / rDen col % 65536) + 1222334789873822701477076 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1258 col / rDen col % 65536))) + (1246556218986818610442243 * (r280 col / rDen col % 65536) + 1218899557513277312036893 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1268 col / rDen col % 65536))) + (1251583846335224726724216 * (r290 col / rDen col % 65536) + 1025460430072967982925943 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1278 col / rDen col % 65536))) + (1217147170705212931074891 * (r300 col / rDen col % 65536) + 1219077952604653494018983 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1288 col / rDen col % 65536))) + (1422749020053201922139518 * (r310 col / rDen col % 65536) + 1365426911619871539144869 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1298 col / rDen col % 65536))) + (1207103491359864379398107 * (r320 col / rDen col % 65536) + 1211042317267265044065186 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1308 col / rDen col % 65536))) + (1230981186279942097313126 * (r330 col / rDen col % 65536) + 1068158005604374323554492 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1318 col / rDen col % 65536))) + (1216588426285461116994708 * (r340 col / rDen col % 65536) + 1209674430234707758684623 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1328 col / rDen col % 65536))) + (1342859624113935845248272 * (r350 col / rDen col % 65536) + 1148468866411506684352952 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1338 col / rDen col % 65536))) + (1103533111849185085394854 * (r360 col / rDen col % 65536) + 1270703296369478985826627 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1348 col / rDen col % 65536))) + (1208843360506813362763464 * (r370 col / rDen col % 65536) + 1210395577153540409402451 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1358 col / rDen col % 65536))) + (1175490959453586388321027 * (r380 col / rDen col % 65536) + 1223100024416649276680899 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1368 col / rDen col % 65536))) + (1231274359860013725844129 * (r390 col / rDen col % 65536) + 1184958651582609597170008 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1378 col / rDen col % 65536))) + (1217815489179449607315376 * (r400 col / rDen col % 65536) + 1183190762861401999198096 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1388 col / rDen col % 65536))) + (1191056640487398069156814 * (r410 col / rDen col % 65536) + 1198482765803581106542996 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1398 col / rDen col % 65536))) + (1232124828386456277799726 * (r420 col / rDen col % 65536) + 1190131017214601744209876 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1408 col / rDen col % 65536))) + (1342429461957963713932301 * (r430 col / rDen col % 65536) + 1151684280159345829595066 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1418 col / rDen col % 65536))) + (1379984368281947328122653 * (r440 col / rDen col % 65536) + 1296673004281764050579395 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1428 col / rDen col % 65536))) + (1069453279180186657458958 * (r450 col / rDen col % 65536) + 1324254829896452934018340 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1438 col / rDen col % 65536))) + (981740703208465675420613 * (r460 col / rDen col % 65536) + 987564245515511639533316 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1448 col / rDen col % 65536))) + (1180980209665322730387074 * (r470 col / rDen col % 65536) + 1106558353372302047945262 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1458 col / rDen col % 65536))) + (1230969647499645140682782 * (r480 col / rDen col % 65536) + 1326253280058643639410726 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176622618543814967782758064 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_18 (col : Nat) : specialized18 col = jrNat 18 col := by
  rfl

def alphaSpecial18 (b : Nat) : Nat :=
  sumNat (fun j => (specialized18 (20*b+j) - if 18 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_18 (b : Nat) : alphaPart 18 b = alphaSpecial18 b := by
  unfold alphaPart alphaSpecial18
  simp only [specialized_correct_18]

theorem alpha_part_18_0 : alphaPart 18 0 = 6492433721743109188729489 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_1 : alphaPart 18 1 = 6485092743503655773186166 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_2 : alphaPart 18 2 = 6469690313510464165061517 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_3 : alphaPart 18 3 = 4994324225926294504359397 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_4 : alphaPart 18 4 = 4451036144563601964344920 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_5 : alphaPart 18 5 = 5882684308670048203078944 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_6 : alphaPart 18 6 = 3946704419039145894876224 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_7 : alphaPart 18 7 = 6015903567412097228411447 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_8 : alphaPart 18 8 = 5206406693198295404271978 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_9 : alphaPart 18 9 = 4583027012975257466032109 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_10 : alphaPart 18 10 = 6119779045270349123722231 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_11 : alphaPart 18 11 = 5623501283286788120491750 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_12 : alphaPart 18 12 = 6014927533768119573754301 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_13 : alphaPart 18 13 = 5584053760513908143470180 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_14 : alphaPart 18 14 = 6002394806645564149421892 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_15 : alphaPart 18 15 = 6336208242017278116326391 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_16 : alphaPart 18 16 = 5781509116524612549539344 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_17 : alphaPart 18 17 = 6149473447187526441339488 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_18 : alphaPart 18 18 = 6751561731100933560026807 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_19 : alphaPart 18 19 = 6692059890859843024751257 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_20 : alphaPart 18 20 = 5322452336887214647359535 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_21 : alphaPart 18 21 = 6451380792248555326297325 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_22 : alphaPart 18 22 = 5365030983577171538476017 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_23 : alphaPart 18 23 = 7045165991152735407627417 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_24 : alphaPart 18 24 = 5467621475089896575479870 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_25 : alphaPart 18 25 = 4919744643965933164390318 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_26 : alphaPart 18 26 = 7373797098240226464300390 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_27 : alphaPart 18 27 = 5079551725034234831928564 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_28 : alphaPart 18 28 = 6945729754023300404774092 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_29 : alphaPart 18 29 = 6758839803379557858595890 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_30 : alphaPart 18 30 = 6228453122654840888322848 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_31 : alphaPart 18 31 = 6242974450150087504314569 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_32 : alphaPart 18 32 = 7433908572449214163904186 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_33 : alphaPart 18 33 = 6053728206067924285164570 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_34 : alphaPart 18 34 = 7033517418896734403880553 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_35 : alphaPart 18 35 = 6530904591029338672864027 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_36 : alphaPart 18 36 = 4520022855122718652717441 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_37 : alphaPart 18 37 = 5672564024311872662199927 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_38 : alphaPart 18 38 = 6125258168369869308571839 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_39 : alphaPart 18 39 = 6684923317788007463727042 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_40 : alphaPart 18 40 = 6584527307529051740566480 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_41 : alphaPart 18 41 = 5713124617308818921816510 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_42 : alphaPart 18 42 = 5046089652371246400594179 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_43 : alphaPart 18 43 = 6376753631875800982868807 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_44 : alphaPart 18 44 = 6129607359385966767039939 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_45 : alphaPart 18 45 = 3950047424459349728975628 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_46 : alphaPart 18 46 = 6338964931680514754761204 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_47 : alphaPart 18 47 = 4989403431809315190237996 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_48 : alphaPart 18 48 = 4245361530919563997974591 := by
  rw [alpha_special_eq_18]
  decide +kernel
theorem alpha_part_18_49 : alphaPart 18 49 = 6002848462193355120269486 := by
  rw [alpha_special_eq_18]
  decide +kernel

def alphaValues18 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6492433721743109188729489 else (if b < 2 then 6485092743503655773186166 else 6469690313510464165061517)) else (if b < 4 then 4994324225926294504359397 else (if b < 5 then 4451036144563601964344920 else 5882684308670048203078944))) else (if b < 9 then (if b < 7 then 3946704419039145894876224 else (if b < 8 then 6015903567412097228411447 else 5206406693198295404271978)) else (if b < 10 then 4583027012975257466032109 else (if b < 11 then 6119779045270349123722231 else 5623501283286788120491750)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6014927533768119573754301 else (if b < 14 then 5584053760513908143470180 else 6002394806645564149421892)) else (if b < 16 then 6336208242017278116326391 else (if b < 17 then 5781509116524612549539344 else 6149473447187526441339488))) else (if b < 21 then (if b < 19 then 6751561731100933560026807 else (if b < 20 then 6692059890859843024751257 else 5322452336887214647359535)) else (if b < 23 then (if b < 22 then 6451380792248555326297325 else 5365030983577171538476017) else (if b < 24 then 7045165991152735407627417 else 5467621475089896575479870))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4919744643965933164390318 else (if b < 27 then 7373797098240226464300390 else 5079551725034234831928564)) else (if b < 29 then 6945729754023300404774092 else (if b < 30 then 6758839803379557858595890 else 6228453122654840888322848))) else (if b < 34 then (if b < 32 then 6242974450150087504314569 else (if b < 33 then 7433908572449214163904186 else 6053728206067924285164570)) else (if b < 35 then 7033517418896734403880553 else (if b < 36 then 6530904591029338672864027 else 4520022855122718652717441)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5672564024311872662199927 else (if b < 39 then 6125258168369869308571839 else 6684923317788007463727042)) else (if b < 41 then 6584527307529051740566480 else (if b < 42 then 5713124617308818921816510 else 5046089652371246400594179))) else (if b < 46 then (if b < 44 then 6376753631875800982868807 else (if b < 45 then 6129607359385966767039939 else 3950047424459349728975628)) else (if b < 48 then (if b < 47 then 6338964931680514754761204 else 4989403431809315190237996) else (if b < 49 then 4245361530919563997974591 else 6002848462193355120269486))))))

theorem alpha_row_18 : alphaRow 18 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 18 380000000000000000000000000 alphaValues18
  · intro b
    fin_cases b
    · exact alpha_part_18_0
    · exact alpha_part_18_1
    · exact alpha_part_18_2
    · exact alpha_part_18_3
    · exact alpha_part_18_4
    · exact alpha_part_18_5
    · exact alpha_part_18_6
    · exact alpha_part_18_7
    · exact alpha_part_18_8
    · exact alpha_part_18_9
    · exact alpha_part_18_10
    · exact alpha_part_18_11
    · exact alpha_part_18_12
    · exact alpha_part_18_13
    · exact alpha_part_18_14
    · exact alpha_part_18_15
    · exact alpha_part_18_16
    · exact alpha_part_18_17
    · exact alpha_part_18_18
    · exact alpha_part_18_19
    · exact alpha_part_18_20
    · exact alpha_part_18_21
    · exact alpha_part_18_22
    · exact alpha_part_18_23
    · exact alpha_part_18_24
    · exact alpha_part_18_25
    · exact alpha_part_18_26
    · exact alpha_part_18_27
    · exact alpha_part_18_28
    · exact alpha_part_18_29
    · exact alpha_part_18_30
    · exact alpha_part_18_31
    · exact alpha_part_18_32
    · exact alpha_part_18_33
    · exact alpha_part_18_34
    · exact alpha_part_18_35
    · exact alpha_part_18_36
    · exact alpha_part_18_37
    · exact alpha_part_18_38
    · exact alpha_part_18_39
    · exact alpha_part_18_40
    · exact alpha_part_18_41
    · exact alpha_part_18_42
    · exact alpha_part_18_43
    · exact alpha_part_18_44
    · exact alpha_part_18_45
    · exact alpha_part_18_46
    · exact alpha_part_18_47
    · exact alpha_part_18_48
    · exact alpha_part_18_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
