module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized49 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1267339973686138099113009 * (r0 col / rDen col % 65536) + 1288417327582529915387750 * (r494 col / rDen col % 65536) + 1262226335292722162299014 * (r989 col / rDen col % 65536))) + (1278161072704313233753526 * (r10 col / rDen col % 65536) + 1301096294577143113237376 * (r504 col / rDen col % 65536) + 1252557395887459999789376 * (r999 col / rDen col % 65536))) + (1171362407639146513073271 * (r20 col / rDen col % 65536) + 1198129491668068342325336 * (r514 col / rDen col % 65536) + 1268927469133745541487848 * (r1009 col / rDen col % 65536))) + (1382120483436516448866042 * (r30 col / rDen col % 65536) + 872829132326703619555822 * (r524 col / rDen col % 65536) + 1050198526639641346974892 * (r1019 col / rDen col % 65536))) + (1270343709150226120048093 * (r40 col / rDen col % 65536) + 1266006074194320346907616 * (r534 col / rDen col % 65536) + 1280305193475991947289696 * (r1029 col / rDen col % 65536))) + (920362111114455001770115 * (r50 col / rDen col % 65536) + 1347780497487868409773873 * (r544 col / rDen col % 65536) + 1003822778708697139326979 * (r1039 col / rDen col % 65536))) + (1224329329884280329027068 * (r60 col / rDen col % 65536) + 1187451159449403719041094 * (r554 col / rDen col % 65536) + 1141290414344608842670490 * (r1049 col / rDen col % 65536))) + (1146259792000555228123348 * (r70 col / rDen col % 65536) + 1164270117868654628050528 * (r564 col / rDen col % 65536) + 1324407977710899307422592 * (r1059 col / rDen col % 65536))) + (1072439249899169186357056 * (r80 col / rDen col % 65536) + 1363718187927163021549360 * (r574 col / rDen col % 65536) + 1115767037643474071568496 * (r1069 col / rDen col % 65536))) + (1198804112855288158026256 * (r90 col / rDen col % 65536) + 1254443220352796523562736 * (r584 col / rDen col % 65536) + 1158931306714782703427008 * (r1079 col / rDen col % 65536))) + (1201797950057417949706774 * (r100 col / rDen col % 65536) + 1204468361100873639713860 * (r594 col / rDen col % 65536) + 1223744066500520697496294 * (r1089 col / rDen col % 65536))) + (1126173710496839080238206 * (r110 col / rDen col % 65536) + 1187154363899819881262371 * (r604 col / rDen col % 65536) + 1336959105088312500812842 * (r1099 col / rDen col % 65536))) + (1262179635224421964968158 * (r120 col / rDen col % 65536) + 1315006466152007507679442 * (r614 col / rDen col % 65536) + 1314435582165078132311359 * (r1109 col / rDen col % 65536))) + (1216992573022636279185754 * (r130 col / rDen col % 65536) + 1226598263738456906216500 * (r624 col / rDen col % 65536) + 1249583222967867291119368 * (r1119 col / rDen col % 65536))) + (1152166121001799529398051 * (r140 col / rDen col % 65536) + 1209088427758935978825526 * (r634 col / rDen col % 65536) + 1208828073816983497638226 * (r1129 col / rDen col % 65536))) + (1210650417134502451631056 * (r150 col / rDen col % 65536) + 1217100190192270529522816 * (r644 col / rDen col % 65536) + 1213743863751089545383976 * (r1139 col / rDen col % 65536))) + (1135986902958711386700888 * (r160 col / rDen col % 65536) + 1113052568036378943555696 * (r654 col / rDen col % 65536) + 1242558826896616342176416 * (r1149 col / rDen col % 65536))) + (1252481011957868416811408 * (r170 col / rDen col % 65536) + 1141522980584324763879424 * (r664 col / rDen col % 65536) + 1031056461727115485156480 * (r1159 col / rDen col % 65536))) + (1202863425221908454468266 * (r180 col / rDen col % 65536) + 1197930428060417859841186 * (r674 col / rDen col % 65536) + 1382174442193365738655540 * (r1169 col / rDen col % 65536))) + (980209411862809202414176 * (r190 col / rDen col % 65536) + 1216773981498360892188208 * (r684 col / rDen col % 65536) + 1203119076888736954055176 * (r1179 col / rDen col % 65536))) + (1253745499589443548185566 * (r200 col / rDen col % 65536) + 1242036139687735433644147 * (r694 col / rDen col % 65536) + 1545428292761945424799786 * (r1189 col / rDen col % 65536))) + (1268379543936983997214735 * (r210 col / rDen col % 65536) + 1251919032501013576213106 * (r704 col / rDen col % 65536) + 1270876489971693657586846 * (r1199 col / rDen col % 65536))) + (1270210766102743311418102 * (r220 col / rDen col % 65536) + 1029631707311841848871862 * (r714 col / rDen col % 65536) + 1148496945966647848583105 * (r1209 col / rDen col % 65536))) + (1197702648266265489782162 * (r230 col / rDen col % 65536) + 1174260438687077236642916 * (r724 col / rDen col % 65536) + 1211169293453574246091586 * (r1219 col / rDen col % 65536))) + (1144437369452685233800720 * (r240 col / rDen col % 65536) + 1295199864866700205919920 * (r734 col / rDen col % 65536) + 1178302588575756903052032 * (r1229 col / rDen col % 65536))) + (1224647710063590725943684 * (r250 col / rDen col % 65536) + 1189902099302226610474750 * (r744 col / rDen col % 65536) + 1130057891757673590809278 * (r1239 col / rDen col % 65536))) + (1198447783212723578647438 * (r260 col / rDen col % 65536) + 1151560555295732275117648 * (r754 col / rDen col % 65536) + 1215776063561878834568032 * (r1249 col / rDen col % 65536))) + (1136416314144296222224427 * (r270 col / rDen col % 65536) + 1193809925714033690878626 * (r764 col / rDen col % 65536) + 1215148660098003725418726 * (r1259 col / rDen col % 65536))) + (1196841694102191261861433 * (r280 col / rDen col % 65536) + 1204279780572120385395133 * (r774 col / rDen col % 65536) + 1212219207870131878198877 * (r1269 col / rDen col % 65536))) + (1275598294739118123084028 * (r290 col / rDen col % 65536) + 1178706410129943849553774 * (r784 col / rDen col % 65536) + 919944554385072342567090 * (r1279 col / rDen col % 65536))) + (929348190682312518626580 * (r300 col / rDen col % 65536) + 1130318234896730429714229 * (r794 col / rDen col % 65536) + 1266758196438678981579524 * (r1289 col / rDen col % 65536))) + (949940888300549034633272 * (r310 col / rDen col % 65536) + 1347697257921828720607460 * (r804 col / rDen col % 65536) + 1018379067188735412451742 * (r1299 col / rDen col % 65536))) + (1145054897010664853236552 * (r320 col / rDen col % 65536) + 1306196028451377474019156 * (r814 col / rDen col % 65536) + 1077606315729605188694696 * (r1309 col / rDen col % 65536))) + (1308339812855473676108714 * (r330 col / rDen col % 65536) + 935051103480065445968534 * (r824 col / rDen col % 65536) + 1103590994660542460454620 * (r1319 col / rDen col % 65536))) + (1236457049049071629078885 * (r340 col / rDen col % 65536) + 1202317321602336552532807 * (r834 col / rDen col % 65536) + 1207702941449846627453387 * (r1329 col / rDen col % 65536))) + (1265064907228785008869318 * (r350 col / rDen col % 65536) + 1258698022859449704733108 * (r844 col / rDen col % 65536) + 1222559693945902489352510 * (r1339 col / rDen col % 65536))) + (1270967615421854312149472 * (r360 col / rDen col % 65536) + 1158054187234958615469968 * (r854 col / rDen col % 65536) + 1161275726822593112810894 * (r1349 col / rDen col % 65536))) + (1213603690158873021918152 * (r370 col / rDen col % 65536) + 1200828035802389080909026 * (r864 col / rDen col % 65536) + 1001980809707596559267076 * (r1359 col / rDen col % 65536))) + (1261244469444062193242824 * (r380 col / rDen col % 65536) + 1270753374478663439624338 * (r874 col / rDen col % 65536) + 1219035656396298767276740 * (r1369 col / rDen col % 65536))) + (1197677179410120969106820 * (r390 col / rDen col % 65536) + 1108690342287692452233632 * (r884 col / rDen col % 65536) + 1213514149612151106730472 * (r1379 col / rDen col % 65536))) + (1212326811595297134890446 * (r400 col / rDen col % 65536) + 1217847213425048805233050 * (r894 col / rDen col % 65536) + 1224948593542113469627531 * (r1389 col / rDen col % 65536))) + (1288103828551580547482153 * (r410 col / rDen col % 65536) + 1151305123480821016951516 * (r904 col / rDen col % 65536) + 1181648930923769336911996 * (r1399 col / rDen col % 65536))) + (1224646920496786919974426 * (r420 col / rDen col % 65536) + 1226950050817142517227926 * (r914 col / rDen col % 65536) + 1340153269345271901844540 * (r1409 col / rDen col % 65536))) + (1243666333603124689543447 * (r430 col / rDen col % 65536) + 1220372678344455056679586 * (r924 col / rDen col % 65536) + 1239407060316496514717086 * (r1419 col / rDen col % 65536))) + (1286958664647911149987712 * (r440 col / rDen col % 65536) + 1265171399256127561190560 * (r934 col / rDen col % 65536) + 1279975074260924796390892 * (r1429 col / rDen col % 65536))) + (1207157878031538004098240 * (r450 col / rDen col % 65536) + 1306232460773852567225064 * (r944 col / rDen col % 65536) + 1205951814103911074338688 * (r1439 col / rDen col % 65536))) + (1234027602145354054115600 * (r460 col / rDen col % 65536) + 1249229379292226464334496 * (r954 col / rDen col % 65536) + 1403872554783499437540456 * (r1449 col / rDen col % 65536))) + (1184734044060857593358851 * (r470 col / rDen col % 65536) + 1269004405282292938291601 * (r964 col / rDen col % 65536) + 1167031621612720440862435 * (r1459 col / rDen col % 65536))) + (1208753573372634551950699 * (r480 col / rDen col % 65536) + 1202817153846229653276451 * (r974 col / rDen col % 65536) + 1210706643323288696090601 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 176977358903158542612359201 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_49 (col : Nat) : specialized49 col = jrNat 49 col := by
  rfl

def alphaSpecial49 (b : Nat) : Nat :=
  sumNat (fun j => (specialized49 (20*b+j) - if 49 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_49 (b : Nat) : alphaPart 49 b = alphaSpecial49 b := by
  unfold alphaPart alphaSpecial49
  simp only [specialized_correct_49]

theorem alpha_part_49_0 : alphaPart 49 0 = 5266785764485362486732817 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_1 : alphaPart 49 1 = 7693435317623086269864976 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_2 : alphaPart 49 2 = 4227122173749834994787011 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_3 : alphaPart 49 3 = 5974554526947418971061157 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_4 : alphaPart 49 4 = 6929528243387647024434921 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_5 : alphaPart 49 5 = 6029349017151949966813476 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_6 : alphaPart 49 6 = 4673358988466151291548713 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_7 : alphaPart 49 7 = 4986646503259356544462384 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_8 : alphaPart 49 8 = 5253043683054074124755116 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_9 : alphaPart 49 9 = 4578590600950956312257746 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_10 : alphaPart 49 10 = 4608820051004658731461408 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_11 : alphaPart 49 11 = 5741958486063531129892467 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_12 : alphaPart 49 12 = 5886513617287254725306880 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_13 : alphaPart 49 13 = 5413659927540536183968949 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_14 : alphaPart 49 14 = 4347176654291811641145687 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_15 : alphaPart 49 15 = 4666784209936018623358000 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_16 : alphaPart 49 16 = 6731606526223713337668282 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_17 : alphaPart 49 17 = 7719668889919047428414148 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_18 : alphaPart 49 18 = 6860364044559578037381581 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_19 : alphaPart 49 19 = 4876852753105766703101407 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_20 : alphaPart 49 20 = 6604527100635313407140065 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_21 : alphaPart 49 21 = 6388840251628256120598093 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_22 : alphaPart 49 22 = 6740402347431404461088958 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_23 : alphaPart 49 23 = 5338682425835837409973190 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_24 : alphaPart 49 24 = 7231918037534817800605601 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_25 : alphaPart 49 25 = 7080460619391768652702714 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_26 : alphaPart 49 26 = 6352850564128586364322979 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_27 : alphaPart 49 27 = 4877402671897901844486293 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_28 : alphaPart 49 28 = 3534294218483237689373955 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_29 : alphaPart 49 29 = 7333340723623352370307360 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_30 : alphaPart 49 30 = 5597061591313140617754584 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_31 : alphaPart 49 31 = 5206360677646789548439498 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_32 : alphaPart 49 32 = 6666619771711021853710682 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_33 : alphaPart 49 33 = 7067462308966112144681039 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_34 : alphaPart 49 34 = 5227709623821355084339526 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_35 : alphaPart 49 35 = 5877292664304836589785062 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_36 : alphaPart 49 36 = 5922305842932726480601634 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_37 : alphaPart 49 37 = 6979630715721059104536684 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_38 : alphaPart 49 38 = 5140075533274592536251722 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_39 : alphaPart 49 39 = 5969705857982881947270473 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_40 : alphaPart 49 40 = 5850534145959105760578762 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_41 : alphaPart 49 41 = 4744577875165351106979415 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_42 : alphaPart 49 42 = 5233201325811911552511883 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_43 : alphaPart 49 43 = 6839560471690454340943415 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_44 : alphaPart 49 44 = 5295479395603768506735483 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_45 : alphaPart 49 45 = 4864589938389066014712705 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_46 : alphaPart 49 46 = 5523172875206706759562237 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_47 : alphaPart 49 47 = 4998045664580104576408773 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_48 : alphaPart 49 48 = 5542010347368312320614978 := by
  rw [alpha_special_eq_49]
  decide +kernel
theorem alpha_part_49_49 : alphaPart 49 49 = 4930688686253987228525620 := by
  rw [alpha_special_eq_49]
  decide +kernel

def alphaValues49 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5266785764485362486732817 else (if b < 2 then 7693435317623086269864976 else 4227122173749834994787011)) else (if b < 4 then 5974554526947418971061157 else (if b < 5 then 6929528243387647024434921 else 6029349017151949966813476))) else (if b < 9 then (if b < 7 then 4673358988466151291548713 else (if b < 8 then 4986646503259356544462384 else 5253043683054074124755116)) else (if b < 10 then 4578590600950956312257746 else (if b < 11 then 4608820051004658731461408 else 5741958486063531129892467)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5886513617287254725306880 else (if b < 14 then 5413659927540536183968949 else 4347176654291811641145687)) else (if b < 16 then 4666784209936018623358000 else (if b < 17 then 6731606526223713337668282 else 7719668889919047428414148))) else (if b < 21 then (if b < 19 then 6860364044559578037381581 else (if b < 20 then 4876852753105766703101407 else 6604527100635313407140065)) else (if b < 23 then (if b < 22 then 6388840251628256120598093 else 6740402347431404461088958) else (if b < 24 then 5338682425835837409973190 else 7231918037534817800605601))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7080460619391768652702714 else (if b < 27 then 6352850564128586364322979 else 4877402671897901844486293)) else (if b < 29 then 3534294218483237689373955 else (if b < 30 then 7333340723623352370307360 else 5597061591313140617754584))) else (if b < 34 then (if b < 32 then 5206360677646789548439498 else (if b < 33 then 6666619771711021853710682 else 7067462308966112144681039)) else (if b < 35 then 5227709623821355084339526 else (if b < 36 then 5877292664304836589785062 else 5922305842932726480601634)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6979630715721059104536684 else (if b < 39 then 5140075533274592536251722 else 5969705857982881947270473)) else (if b < 41 then 5850534145959105760578762 else (if b < 42 then 4744577875165351106979415 else 5233201325811911552511883))) else (if b < 46 then (if b < 44 then 6839560471690454340943415 else (if b < 45 then 5295479395603768506735483 else 4864589938389066014712705)) else (if b < 48 then (if b < 47 then 5523172875206706759562237 else 4998045664580104576408773) else (if b < 49 then 5542010347368312320614978 else 4930688686253987228525620))))))

theorem alpha_row_49 : alphaRow 49 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 49 380000000000000000000000000 alphaValues49
  · intro b
    fin_cases b
    · exact alpha_part_49_0
    · exact alpha_part_49_1
    · exact alpha_part_49_2
    · exact alpha_part_49_3
    · exact alpha_part_49_4
    · exact alpha_part_49_5
    · exact alpha_part_49_6
    · exact alpha_part_49_7
    · exact alpha_part_49_8
    · exact alpha_part_49_9
    · exact alpha_part_49_10
    · exact alpha_part_49_11
    · exact alpha_part_49_12
    · exact alpha_part_49_13
    · exact alpha_part_49_14
    · exact alpha_part_49_15
    · exact alpha_part_49_16
    · exact alpha_part_49_17
    · exact alpha_part_49_18
    · exact alpha_part_49_19
    · exact alpha_part_49_20
    · exact alpha_part_49_21
    · exact alpha_part_49_22
    · exact alpha_part_49_23
    · exact alpha_part_49_24
    · exact alpha_part_49_25
    · exact alpha_part_49_26
    · exact alpha_part_49_27
    · exact alpha_part_49_28
    · exact alpha_part_49_29
    · exact alpha_part_49_30
    · exact alpha_part_49_31
    · exact alpha_part_49_32
    · exact alpha_part_49_33
    · exact alpha_part_49_34
    · exact alpha_part_49_35
    · exact alpha_part_49_36
    · exact alpha_part_49_37
    · exact alpha_part_49_38
    · exact alpha_part_49_39
    · exact alpha_part_49_40
    · exact alpha_part_49_41
    · exact alpha_part_49_42
    · exact alpha_part_49_43
    · exact alpha_part_49_44
    · exact alpha_part_49_45
    · exact alpha_part_49_46
    · exact alpha_part_49_47
    · exact alpha_part_49_48
    · exact alpha_part_49_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
