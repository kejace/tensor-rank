module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized43 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1191491748085878751968678 * (r0 col / rDen col % 65536) + 1185201079303503809189732 * (r494 col / rDen col % 65536) + 1262226335292722162299014 * (r983 col / rDen col % 65536))) + (1202104792860817979483461 * (r10 col / rDen col % 65536) + 1199845224865933623608896 * (r504 col / rDen col % 65536) + 1252557395887459999789376 * (r993 col / rDen col % 65536))) + (966239005135817695341244 * (r20 col / rDen col % 65536) + 1139173731089509252701280 * (r514 col / rDen col % 65536) + 1268927469133745541487848 * (r1003 col / rDen col % 65536))) + (1153916405603135210075078 * (r30 col / rDen col % 65536) + 1315675539328433989510738 * (r524 col / rDen col % 65536) + 1050198526639641346974892 * (r1013 col / rDen col % 65536))) + (1224476590958331918301501 * (r40 col / rDen col % 65536) + 1223378318616481948510176 * (r534 col / rDen col % 65536) + 1280305193475991947289696 * (r1023 col / rDen col % 65536))) + (885977400288156263221579 * (r50 col / rDen col % 65536) + 1364326160732792056227145 * (r544 col / rDen col % 65536) + 1003822778708697139326979 * (r1033 col / rDen col % 65536))) + (1149276112155216202645730 * (r60 col / rDen col % 65536) + 1292085902882780071688717 * (r554 col / rDen col % 65536) + 1141290414344608842670490 * (r1043 col / rDen col % 65536))) + (1451666787881881867127556 * (r70 col / rDen col % 65536) + 1381902609323205532332256 * (r564 col / rDen col % 65536) + 1324407977710899307422592 * (r1053 col / rDen col % 65536))) + (1220085505768490025594256 * (r80 col / rDen col % 65536) + 1196269378376623288617820 * (r574 col / rDen col % 65536) + 1115767037643474071568496 * (r1063 col / rDen col % 65536))) + (1225678549954035137066608 * (r90 col / rDen col % 65536) + 1133588649861764151955600 * (r584 col / rDen col % 65536) + 1158931306714782703427008 * (r1073 col / rDen col % 65536))) + (1170811774507858686598171 * (r100 col / rDen col % 65536) + 1185090959353619198624386 * (r594 col / rDen col % 65536) + 1223744066500520697496294 * (r1083 col / rDen col % 65536))) + (1424624844594511479427630 * (r110 col / rDen col % 65536) + 1265674606082326405552027 * (r604 col / rDen col % 65536) + 1336959105088312500812842 * (r1093 col / rDen col % 65536))) + (1135358205665603636824806 * (r120 col / rDen col % 65536) + 1062380450751148267385866 * (r614 col / rDen col % 65536) + 1314435582165078132311359 * (r1103 col / rDen col % 65536))) + (1106192538661103854434940 * (r130 col / rDen col % 65536) + 983860285132498023056888 * (r624 col / rDen col % 65536) + 1249583222967867291119368 * (r1113 col / rDen col % 65536))) + (1179890177243854164887101 * (r140 col / rDen col % 65536) + 1209009002436949526716810 * (r634 col / rDen col % 65536) + 1208828073816983497638226 * (r1123 col / rDen col % 65536))) + (1193552303554245222303166 * (r150 col / rDen col % 65536) + 1136057329482430948206896 * (r644 col / rDen col % 65536) + 1213743863751089545383976 * (r1133 col / rDen col % 65536))) + (1201252706998633563711328 * (r160 col / rDen col % 65536) + 1198840034276029585948096 * (r654 col / rDen col % 65536) + 1242558826896616342176416 * (r1143 col / rDen col % 65536))) + (1113364194607372014559482 * (r170 col / rDen col % 65536) + 1356810020815689333064960 * (r664 col / rDen col % 65536) + 1031056461727115485156480 * (r1153 col / rDen col % 65536))) + (1224832362729318791363170 * (r180 col / rDen col % 65536) + 1237775587295524677538042 * (r674 col / rDen col % 65536) + 1382174442193365738655540 * (r1163 col / rDen col % 65536))) + (1235947146953343703509676 * (r190 col / rDen col % 65536) + 1207998611316142553868790 * (r684 col / rDen col % 65536) + 1203119076888736954055176 * (r1173 col / rDen col % 65536))) + (1385503204196315245266406 * (r200 col / rDen col % 65536) + 1339371501610952222162023 * (r694 col / rDen col % 65536) + 1545428292761945424799786 * (r1183 col / rDen col % 65536))) + (1265510778445218351154714 * (r210 col / rDen col % 65536) + 1249844520821310134683436 * (r704 col / rDen col % 65536) + 1270876489971693657586846 * (r1193 col / rDen col % 65536))) + (1221215778377202762404814 * (r220 col / rDen col % 65536) + 1172970542293780840439694 * (r714 col / rDen col % 65536) + 1148496945966647848583105 * (r1203 col / rDen col % 65536))) + (1204370447929927905454570 * (r230 col / rDen col % 65536) + 1194855492269963176303636 * (r724 col / rDen col % 65536) + 1211169293453574246091586 * (r1213 col / rDen col % 65536))) + (1184224542264225577408560 * (r240 col / rDen col % 65536) + 1241971723409201587039760 * (r734 col / rDen col % 65536) + 1178302588575756903052032 * (r1223 col / rDen col % 65536))) + (1028499276756276626048774 * (r250 col / rDen col % 65536) + 1427244608911225886959645 * (r744 col / rDen col % 65536) + 1130057891757673590809278 * (r1233 col / rDen col % 65536))) + (1214713057828684796939386 * (r260 col / rDen col % 65536) + 1240609852489848489229936 * (r754 col / rDen col % 65536) + 1215776063561878834568032 * (r1243 col / rDen col % 65536))) + (1254870077747047371848149 * (r270 col / rDen col % 65536) + 1218503716012713872562526 * (r764 col / rDen col % 65536) + 1215148660098003725418726 * (r1253 col / rDen col % 65536))) + (1185011198964795463848898 * (r280 col / rDen col % 65536) + 1199731255960721976089098 * (r774 col / rDen col % 65536) + 1212219207870131878198877 * (r1263 col / rDen col % 65536))) + (865535789976763368318518 * (r290 col / rDen col % 65536) + 1364567917784963720332659 * (r784 col / rDen col % 65536) + 919944554385072342567090 * (r1273 col / rDen col % 65536))) + (1251003160330753282409088 * (r300 col / rDen col % 65536) + 1220756516289746042355360 * (r794 col / rDen col % 65536) + 1266758196438678981579524 * (r1283 col / rDen col % 65536))) + (885167270155387174412648 * (r310 col / rDen col % 65536) + 1382404791324474773452364 * (r804 col / rDen col % 65536) + 1018379067188735412451742 * (r1293 col / rDen col % 65536))) + (1185099854449013835655852 * (r320 col / rDen col % 65536) + 1245210822443954970189406 * (r814 col / rDen col % 65536) + 1077606315729605188694696 * (r1303 col / rDen col % 65536))) + (1187806810495172332614590 * (r330 col / rDen col % 65536) + 1267106387953957777506050 * (r824 col / rDen col % 65536) + 1103590994660542460454620 * (r1313 col / rDen col % 65536))) + (1215270088183067735446084 * (r340 col / rDen col % 65536) + 1207402964039878636882348 * (r834 col / rDen col % 65536) + 1207702941449846627453387 * (r1323 col / rDen col % 65536))) + (1174284302528623279582681 * (r350 col / rDen col % 65536) + 1178213089814602212111406 * (r844 col / rDen col % 65536) + 1222559693945902489352510 * (r1333 col / rDen col % 65536))) + (1229442187218348396688404 * (r360 col / rDen col % 65536) + 1192103271251497467458982 * (r854 col / rDen col % 65536) + 1161275726822593112810894 * (r1343 col / rDen col % 65536))) + (1184538540943948295800124 * (r370 col / rDen col % 65536) + 1251142231671399717987351 * (r864 col / rDen col % 65536) + 1001980809707596559267076 * (r1353 col / rDen col % 65536))) + (1220807621364756402665632 * (r380 col / rDen col % 65536) + 1222967136659020698544040 * (r874 col / rDen col % 65536) + 1219035656396298767276740 * (r1363 col / rDen col % 65536))) + (1205633419041037331652311 * (r390 col / rDen col % 65536) + 1179587576320724564643416 * (r884 col / rDen col % 65536) + 1213514149612151106730472 * (r1373 col / rDen col % 65536))) + (1177326763049075850839266 * (r400 col / rDen col % 65536) + 1126035995333520429126134 * (r894 col / rDen col % 65536) + 1224948593542113469627531 * (r1383 col / rDen col % 65536))) + (1248054827917986848198500 * (r410 col / rDen col % 65536) + 1180450227367034570502256 * (r904 col / rDen col % 65536) + 1181648930923769336911996 * (r1393 col / rDen col % 65536))) + (1237456938011911346525560 * (r420 col / rDen col % 65536) + 1241636726968613025232072 * (r914 col / rDen col % 65536) + 1340153269345271901844540 * (r1403 col / rDen col % 65536))) + (1326362465091060388252879 * (r430 col / rDen col % 65536) + 1247620718916306711888306 * (r924 col / rDen col % 65536) + 1239407060316496514717086 * (r1413 col / rDen col % 65536))) + (1228852558501862094354264 * (r440 col / rDen col % 65536) + 1223288886584687371067698 * (r934 col / rDen col % 65536) + 1279975074260924796390892 * (r1423 col / rDen col % 65536))) + (1210479849724280341875648 * (r450 col / rDen col % 65536) + 1123392761465695639374600 * (r944 col / rDen col % 65536) + 1205951814103911074338688 * (r1433 col / rDen col % 65536))) + (1266727246054269780448550 * (r460 col / rDen col % 65536) + 1301732106861713838927996 * (r954 col / rDen col % 65536) + 1403872554783499437540456 * (r1443 col / rDen col % 65536))) + (1288707369772028582929786 * (r470 col / rDen col % 65536) + 1010793909653061134581086 * (r964 col / rDen col % 65536) + 1167031621612720440862435 * (r1453 col / rDen col % 65536))) + (1213396567636648151359509 * (r480 col / rDen col % 65536) + 1367479673010744344580701 * (r974 col / rDen col % 65536) + 1210706643323288696090601 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177554707814096031238501744 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_43 (col : Nat) : specialized43 col = jrNat 43 col := by
  rfl

def alphaSpecial43 (b : Nat) : Nat :=
  sumNat (fun j => (specialized43 (20*b+j) - if 43 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_43 (b : Nat) : alphaPart 43 b = alphaSpecial43 b := by
  unfold alphaPart alphaSpecial43
  simp only [specialized_correct_43]

theorem alpha_part_43_0 : alphaPart 43 0 = 5888470629595052733141931 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_1 : alphaPart 43 1 = 6767252550117940178755479 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_2 : alphaPart 43 2 = 5653087682111484816743968 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_3 : alphaPart 43 3 = 5916620114029864455888330 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_4 : alphaPart 43 4 = 6303452155366167429911644 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_5 : alphaPart 43 5 = 5358573237870051057776918 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_6 : alphaPart 43 6 = 4099595268170853743177310 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_7 : alphaPart 43 7 = 7010719530185260201653495 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_8 : alphaPart 43 8 = 6470507913565306571178967 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_9 : alphaPart 43 9 = 3342395814141865399309980 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_10 : alphaPart 43 10 = 7486612311968786247964485 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_11 : alphaPart 43 11 = 6358654942765840072973757 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_12 : alphaPart 43 12 = 6696330184324210247176147 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_13 : alphaPart 43 13 = 6525410059699180599770365 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_14 : alphaPart 43 14 = 4383571880569291980980293 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_15 : alphaPart 43 15 = 4877591667079875414015611 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_16 : alphaPart 43 16 = 5481006634820874530496185 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_17 : alphaPart 43 17 = 6038211506151443118936259 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_18 : alphaPart 43 18 = 4741434829493805217144989 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_19 : alphaPart 43 19 = 5502527160977477613349970 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_20 : alphaPart 43 20 = 5819041467834505402181292 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_21 : alphaPart 43 21 = 6438218818298761991488721 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_22 : alphaPart 43 22 = 6568680574954213025852218 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_23 : alphaPart 43 23 = 4778643368444994621985777 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_24 : alphaPart 43 24 = 4109045415095085111719050 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_25 : alphaPart 43 25 = 4825869785449003007023922 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_26 : alphaPart 43 26 = 4091296881351832343811271 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_27 : alphaPart 43 27 = 4553490901192648340549450 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_28 : alphaPart 43 28 = 6191723703935906833906151 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_29 : alphaPart 43 29 = 4953828248718846869860129 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_30 : alphaPart 43 30 = 6555697587591886034052363 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_31 : alphaPart 43 31 = 6064414864047901552500755 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_32 : alphaPart 43 32 = 6700843659836687537261343 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_33 : alphaPart 43 33 = 5214597625848460978677593 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_34 : alphaPart 43 34 = 4905169900739833804948316 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_35 : alphaPart 43 35 = 5917405733436639519914336 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_36 : alphaPart 43 36 = 5896951569218421175302458 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_37 : alphaPart 43 37 = 6912475763875591862777356 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_38 : alphaPart 43 38 = 6672464989097567925817862 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_39 : alphaPart 43 39 = 6331062284216924073223672 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_40 : alphaPart 43 40 = 5356528529520040821637774 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_41 : alphaPart 43 41 = 3950540788414141271274659 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_42 : alphaPart 43 42 = 6555912514888003298592161 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_43 : alphaPart 43 43 = 5142665088052324148055246 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_44 : alphaPart 43 44 = 8366414636647444930267853 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_45 : alphaPart 43 45 = 5011236711190939079668405 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_46 : alphaPart 43 46 = 3336516196513615235010233 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_47 : alphaPart 43 47 = 6303370331201274618982696 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_48 : alphaPart 43 48 = 5900833739527052207529835 := by
  rw [alpha_special_eq_43]
  decide +kernel
theorem alpha_part_43_49 : alphaPart 43 49 = 7227438757667620603925849 := by
  rw [alpha_special_eq_43]
  decide +kernel

def alphaValues43 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5888470629595052733141931 else (if b < 2 then 6767252550117940178755479 else 5653087682111484816743968)) else (if b < 4 then 5916620114029864455888330 else (if b < 5 then 6303452155366167429911644 else 5358573237870051057776918))) else (if b < 9 then (if b < 7 then 4099595268170853743177310 else (if b < 8 then 7010719530185260201653495 else 6470507913565306571178967)) else (if b < 10 then 3342395814141865399309980 else (if b < 11 then 7486612311968786247964485 else 6358654942765840072973757)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6696330184324210247176147 else (if b < 14 then 6525410059699180599770365 else 4383571880569291980980293)) else (if b < 16 then 4877591667079875414015611 else (if b < 17 then 5481006634820874530496185 else 6038211506151443118936259))) else (if b < 21 then (if b < 19 then 4741434829493805217144989 else (if b < 20 then 5502527160977477613349970 else 5819041467834505402181292)) else (if b < 23 then (if b < 22 then 6438218818298761991488721 else 6568680574954213025852218) else (if b < 24 then 4778643368444994621985777 else 4109045415095085111719050))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4825869785449003007023922 else (if b < 27 then 4091296881351832343811271 else 4553490901192648340549450)) else (if b < 29 then 6191723703935906833906151 else (if b < 30 then 4953828248718846869860129 else 6555697587591886034052363))) else (if b < 34 then (if b < 32 then 6064414864047901552500755 else (if b < 33 then 6700843659836687537261343 else 5214597625848460978677593)) else (if b < 35 then 4905169900739833804948316 else (if b < 36 then 5917405733436639519914336 else 5896951569218421175302458)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6912475763875591862777356 else (if b < 39 then 6672464989097567925817862 else 6331062284216924073223672)) else (if b < 41 then 5356528529520040821637774 else (if b < 42 then 3950540788414141271274659 else 6555912514888003298592161))) else (if b < 46 then (if b < 44 then 5142665088052324148055246 else (if b < 45 then 8366414636647444930267853 else 5011236711190939079668405)) else (if b < 48 then (if b < 47 then 3336516196513615235010233 else 6303370331201274618982696) else (if b < 49 then 5900833739527052207529835 else 7227438757667620603925849))))))

theorem alpha_row_43 : alphaRow 43 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 43 380000000000000000000000000 alphaValues43
  · intro b
    fin_cases b
    · exact alpha_part_43_0
    · exact alpha_part_43_1
    · exact alpha_part_43_2
    · exact alpha_part_43_3
    · exact alpha_part_43_4
    · exact alpha_part_43_5
    · exact alpha_part_43_6
    · exact alpha_part_43_7
    · exact alpha_part_43_8
    · exact alpha_part_43_9
    · exact alpha_part_43_10
    · exact alpha_part_43_11
    · exact alpha_part_43_12
    · exact alpha_part_43_13
    · exact alpha_part_43_14
    · exact alpha_part_43_15
    · exact alpha_part_43_16
    · exact alpha_part_43_17
    · exact alpha_part_43_18
    · exact alpha_part_43_19
    · exact alpha_part_43_20
    · exact alpha_part_43_21
    · exact alpha_part_43_22
    · exact alpha_part_43_23
    · exact alpha_part_43_24
    · exact alpha_part_43_25
    · exact alpha_part_43_26
    · exact alpha_part_43_27
    · exact alpha_part_43_28
    · exact alpha_part_43_29
    · exact alpha_part_43_30
    · exact alpha_part_43_31
    · exact alpha_part_43_32
    · exact alpha_part_43_33
    · exact alpha_part_43_34
    · exact alpha_part_43_35
    · exact alpha_part_43_36
    · exact alpha_part_43_37
    · exact alpha_part_43_38
    · exact alpha_part_43_39
    · exact alpha_part_43_40
    · exact alpha_part_43_41
    · exact alpha_part_43_42
    · exact alpha_part_43_43
    · exact alpha_part_43_44
    · exact alpha_part_43_45
    · exact alpha_part_43_46
    · exact alpha_part_43_47
    · exact alpha_part_43_48
    · exact alpha_part_43_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
