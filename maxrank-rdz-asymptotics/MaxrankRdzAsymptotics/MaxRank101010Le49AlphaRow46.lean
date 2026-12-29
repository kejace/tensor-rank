module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized46 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204943249881906769151276 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r494 col / rDen col % 65536) + 1262226335292722162299014 * (r986 col / rDen col % 65536))) + (1194391734450424293728821 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r504 col / rDen col % 65536) + 1252557395887459999789376 * (r996 col / rDen col % 65536))) + (1050574071657809799448089 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r514 col / rDen col % 65536) + 1268927469133745541487848 * (r1006 col / rDen col % 65536))) + (1192774116911118700996748 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r524 col / rDen col % 65536) + 1050198526639641346974892 * (r1016 col / rDen col % 65536))) + (1161966281630114495973286 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r534 col / rDen col % 65536) + 1280305193475991947289696 * (r1026 col / rDen col % 65536))) + (1348014662077425790479387 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r544 col / rDen col % 65536) + 1003822778708697139326979 * (r1036 col / rDen col % 65536))) + (1203576714925905789168960 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r554 col / rDen col % 65536) + 1141290414344608842670490 * (r1046 col / rDen col % 65536))) + (1344573593258625907633432 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r564 col / rDen col % 65536) + 1324407977710899307422592 * (r1056 col / rDen col % 65536))) + (1238248572837429109575496 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r574 col / rDen col % 65536) + 1115767037643474071568496 * (r1066 col / rDen col % 65536))) + (1156346970835396376451832 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r584 col / rDen col % 65536) + 1158931306714782703427008 * (r1076 col / rDen col % 65536))) + (1288559959582259540844073 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r594 col / rDen col % 65536) + 1223744066500520697496294 * (r1086 col / rDen col % 65536))) + (1588215378629644251156604 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r604 col / rDen col % 65536) + 1336959105088312500812842 * (r1096 col / rDen col % 65536))) + (1180047778614725721938375 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r614 col / rDen col % 65536) + 1314435582165078132311359 * (r1106 col / rDen col % 65536))) + (1213566455931169934619148 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r624 col / rDen col % 65536) + 1249583222967867291119368 * (r1116 col / rDen col % 65536))) + (1130226591355271045770351 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r634 col / rDen col % 65536) + 1208828073816983497638226 * (r1126 col / rDen col % 65536))) + (1220767525602783148941646 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r644 col / rDen col % 65536) + 1213743863751089545383976 * (r1136 col / rDen col % 65536))) + (1153012815140291196422200 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r654 col / rDen col % 65536) + 1242558826896616342176416 * (r1146 col / rDen col % 65536))) + (1051543307611958731747247 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r664 col / rDen col % 65536) + 1031056461727115485156480 * (r1156 col / rDen col % 65536))) + (1270275400499223648254838 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r674 col / rDen col % 65536) + 1382174442193365738655540 * (r1166 col / rDen col % 65536))) + (1278593703611579546811676 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r684 col / rDen col % 65536) + 1203119076888736954055176 * (r1176 col / rDen col % 65536))) + (879856668260834272599586 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r694 col / rDen col % 65536) + 1545428292761945424799786 * (r1186 col / rDen col % 65536))) + (1209457122671962634540473 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r704 col / rDen col % 65536) + 1270876489971693657586846 * (r1196 col / rDen col % 65536))) + (1135137185295884366808739 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r714 col / rDen col % 65536) + 1148496945966647848583105 * (r1206 col / rDen col % 65536))) + (1198719207157598063410234 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r724 col / rDen col % 65536) + 1211169293453574246091586 * (r1216 col / rDen col % 65536))) + (1211389584354914303053664 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r734 col / rDen col % 65536) + 1178302588575756903052032 * (r1226 col / rDen col % 65536))) + (1187876869286055496460418 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r744 col / rDen col % 65536) + 1130057891757673590809278 * (r1236 col / rDen col % 65536))) + (1206980339541205424204902 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r754 col / rDen col % 65536) + 1215776063561878834568032 * (r1246 col / rDen col % 65536))) + (1179663794951606963505404 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r764 col / rDen col % 65536) + 1215148660098003725418726 * (r1256 col / rDen col % 65536))) + (1254417185660223700388773 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r774 col / rDen col % 65536) + 1212219207870131878198877 * (r1266 col / rDen col % 65536))) + (1145068346589226646891498 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r784 col / rDen col % 65536) + 919944554385072342567090 * (r1276 col / rDen col % 65536))) + (1258334967796662203730832 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r794 col / rDen col % 65536) + 1266758196438678981579524 * (r1286 col / rDen col % 65536))) + (1256830382786173152683020 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r804 col / rDen col % 65536) + 1018379067188735412451742 * (r1296 col / rDen col % 65536))) + (1335230270977147689579964 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r814 col / rDen col % 65536) + 1077606315729605188694696 * (r1306 col / rDen col % 65536))) + (1285018852484123221627298 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r824 col / rDen col % 65536) + 1103590994660542460454620 * (r1316 col / rDen col % 65536))) + (1251235319109607193696168 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r834 col / rDen col % 65536) + 1207702941449846627453387 * (r1326 col / rDen col % 65536))) + (1213298591354334770178883 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r844 col / rDen col % 65536) + 1222559693945902489352510 * (r1336 col / rDen col % 65536))) + (1117388693006811246248858 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r854 col / rDen col % 65536) + 1161275726822593112810894 * (r1346 col / rDen col % 65536))) + (1107272403548448815482784 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r864 col / rDen col % 65536) + 1001980809707596559267076 * (r1356 col / rDen col % 65536))) + (1193420169714345268044748 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r874 col / rDen col % 65536) + 1219035656396298767276740 * (r1366 col / rDen col % 65536))) + (1211891977971580139192474 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r884 col / rDen col % 65536) + 1213514149612151106730472 * (r1376 col / rDen col % 65536))) + (1194730759531834228297606 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r894 col / rDen col % 65536) + 1224948593542113469627531 * (r1386 col / rDen col % 65536))) + (1326961391191518694684055 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r904 col / rDen col % 65536) + 1181648930923769336911996 * (r1396 col / rDen col % 65536))) + (1217799020052138895602548 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r914 col / rDen col % 65536) + 1340153269345271901844540 * (r1406 col / rDen col % 65536))) + (1325221982517149625004300 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r924 col / rDen col % 65536) + 1239407060316496514717086 * (r1416 col / rDen col % 65536))) + (1176047121777791210530384 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r934 col / rDen col % 65536) + 1279975074260924796390892 * (r1426 col / rDen col % 65536))) + (1207432444859883423519200 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r944 col / rDen col % 65536) + 1205951814103911074338688 * (r1436 col / rDen col % 65536))) + (975816405410160829431242 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r954 col / rDen col % 65536) + 1403872554783499437540456 * (r1446 col / rDen col % 65536))) + (1187823884243180422160767 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r964 col / rDen col % 65536) + 1167031621612720440862435 * (r1456 col / rDen col % 65536))) + (1207814348618229810854617 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r974 col / rDen col % 65536) + 1210706643323288696090601 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177474350378688439704839579 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_46 (col : Nat) : specialized46 col = jrNat 46 col := by
  rfl

def alphaSpecial46 (b : Nat) : Nat :=
  sumNat (fun j => (specialized46 (20*b+j) - if 46 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_46 (b : Nat) : alphaPart 46 b = alphaSpecial46 b := by
  unfold alphaPart alphaSpecial46
  simp only [specialized_correct_46]

theorem alpha_part_46_0 : alphaPart 46 0 = 3720687134072917943474639 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_1 : alphaPart 46 1 = 5176115708452622245124735 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_2 : alphaPart 46 2 = 5078847514495081754052793 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_3 : alphaPart 46 3 = 6921622673263842721474226 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_4 : alphaPart 46 4 = 5433698220709847290572675 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_5 : alphaPart 46 5 = 7885441561018007272770311 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_6 : alphaPart 46 6 = 5454242999888677624911114 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_7 : alphaPart 46 7 = 7046046282950525524462759 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_8 : alphaPart 46 8 = 7197378089218823093282265 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_9 : alphaPart 46 9 = 5595341138109101281646379 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_10 : alphaPart 46 10 = 5338861768929136112434587 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_11 : alphaPart 46 11 = 7750376961481506344570596 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_12 : alphaPart 46 12 = 6270439770993855405037666 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_13 : alphaPart 46 13 = 6209995922097795249280720 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_14 : alphaPart 46 14 = 6848931095741365385395231 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_15 : alphaPart 46 15 = 6483594827008544087345555 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_16 : alphaPart 46 16 = 6741821778303955983909795 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_17 : alphaPart 46 17 = 6082270138676166929958619 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_18 : alphaPart 46 18 = 6205918546821004110789562 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_19 : alphaPart 46 19 = 5423110023025162995230007 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_20 : alphaPart 46 20 = 5752983291153044114943643 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_21 : alphaPart 46 21 = 5560118461398465383426544 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_22 : alphaPart 46 22 = 6587932090051161720290356 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_23 : alphaPart 46 23 = 4732221120257916455928193 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_24 : alphaPart 46 24 = 5590888860247934483820471 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_25 : alphaPart 46 25 = 6701105587051373552688272 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_26 : alphaPart 46 26 = 5369191231120954419469699 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_27 : alphaPart 46 27 = 6601697683318686046354504 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_28 : alphaPart 46 28 = 5883413520151910657250074 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_29 : alphaPart 46 29 = 6350938544858532319553008 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_30 : alphaPart 46 30 = 6010075145058104019574889 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_31 : alphaPart 46 31 = 5654873124248414766639926 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_32 : alphaPart 46 32 = 5195957082857559874429962 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_33 : alphaPart 46 33 = 4580344669004361352807400 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_34 : alphaPart 46 34 = 5941253573338968692736653 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_35 : alphaPart 46 35 = 7477240049081566025103423 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_36 : alphaPart 46 36 = 6013642462256424687236175 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_37 : alphaPart 46 37 = 7346456177163671223310356 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_38 : alphaPart 46 38 = 6449003781912651169545683 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_39 : alphaPart 46 39 = 6074778893225271350876727 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_40 : alphaPart 46 40 = 5262737168893580320786839 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_41 : alphaPart 46 41 = 5747784534875230313252022 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_42 : alphaPart 46 42 = 4278269054685920446190048 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_43 : alphaPart 46 43 = 6234359919532585848467647 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_44 : alphaPart 46 44 = 6525751696576591848953344 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_45 : alphaPart 46 45 = 6048262756637812292765598 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_46 : alphaPart 46 46 = 5743033616358081223989053 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_47 : alphaPart 46 47 = 8073765553322571176615892 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_48 : alphaPart 46 48 = 4981164034181097982075404 := by
  rw [alpha_special_eq_46]
  decide +kernel
theorem alpha_part_46_49 : alphaPart 46 49 = 5669747476903335201866320 := by
  rw [alpha_special_eq_46]
  decide +kernel

def alphaValues46 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3720687134072917943474639 else (if b < 2 then 5176115708452622245124735 else 5078847514495081754052793)) else (if b < 4 then 6921622673263842721474226 else (if b < 5 then 5433698220709847290572675 else 7885441561018007272770311))) else (if b < 9 then (if b < 7 then 5454242999888677624911114 else (if b < 8 then 7046046282950525524462759 else 7197378089218823093282265)) else (if b < 10 then 5595341138109101281646379 else (if b < 11 then 5338861768929136112434587 else 7750376961481506344570596)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6270439770993855405037666 else (if b < 14 then 6209995922097795249280720 else 6848931095741365385395231)) else (if b < 16 then 6483594827008544087345555 else (if b < 17 then 6741821778303955983909795 else 6082270138676166929958619))) else (if b < 21 then (if b < 19 then 6205918546821004110789562 else (if b < 20 then 5423110023025162995230007 else 5752983291153044114943643)) else (if b < 23 then (if b < 22 then 5560118461398465383426544 else 6587932090051161720290356) else (if b < 24 then 4732221120257916455928193 else 5590888860247934483820471))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6701105587051373552688272 else (if b < 27 then 5369191231120954419469699 else 6601697683318686046354504)) else (if b < 29 then 5883413520151910657250074 else (if b < 30 then 6350938544858532319553008 else 6010075145058104019574889))) else (if b < 34 then (if b < 32 then 5654873124248414766639926 else (if b < 33 then 5195957082857559874429962 else 4580344669004361352807400)) else (if b < 35 then 5941253573338968692736653 else (if b < 36 then 7477240049081566025103423 else 6013642462256424687236175)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7346456177163671223310356 else (if b < 39 then 6449003781912651169545683 else 6074778893225271350876727)) else (if b < 41 then 5262737168893580320786839 else (if b < 42 then 5747784534875230313252022 else 4278269054685920446190048))) else (if b < 46 then (if b < 44 then 6234359919532585848467647 else (if b < 45 then 6525751696576591848953344 else 6048262756637812292765598)) else (if b < 48 then (if b < 47 then 5743033616358081223989053 else 8073765553322571176615892) else (if b < 49 then 4981164034181097982075404 else 5669747476903335201866320))))))

theorem alpha_row_46 : alphaRow 46 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 46 380000000000000000000000000 alphaValues46
  · intro b
    fin_cases b
    · exact alpha_part_46_0
    · exact alpha_part_46_1
    · exact alpha_part_46_2
    · exact alpha_part_46_3
    · exact alpha_part_46_4
    · exact alpha_part_46_5
    · exact alpha_part_46_6
    · exact alpha_part_46_7
    · exact alpha_part_46_8
    · exact alpha_part_46_9
    · exact alpha_part_46_10
    · exact alpha_part_46_11
    · exact alpha_part_46_12
    · exact alpha_part_46_13
    · exact alpha_part_46_14
    · exact alpha_part_46_15
    · exact alpha_part_46_16
    · exact alpha_part_46_17
    · exact alpha_part_46_18
    · exact alpha_part_46_19
    · exact alpha_part_46_20
    · exact alpha_part_46_21
    · exact alpha_part_46_22
    · exact alpha_part_46_23
    · exact alpha_part_46_24
    · exact alpha_part_46_25
    · exact alpha_part_46_26
    · exact alpha_part_46_27
    · exact alpha_part_46_28
    · exact alpha_part_46_29
    · exact alpha_part_46_30
    · exact alpha_part_46_31
    · exact alpha_part_46_32
    · exact alpha_part_46_33
    · exact alpha_part_46_34
    · exact alpha_part_46_35
    · exact alpha_part_46_36
    · exact alpha_part_46_37
    · exact alpha_part_46_38
    · exact alpha_part_46_39
    · exact alpha_part_46_40
    · exact alpha_part_46_41
    · exact alpha_part_46_42
    · exact alpha_part_46_43
    · exact alpha_part_46_44
    · exact alpha_part_46_45
    · exact alpha_part_46_46
    · exact alpha_part_46_47
    · exact alpha_part_46_48
    · exact alpha_part_46_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
