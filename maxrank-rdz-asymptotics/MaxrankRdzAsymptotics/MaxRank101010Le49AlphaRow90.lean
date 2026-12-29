module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized90 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r499 col / rDen col % 65536) + 1066845473502380593426978 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r509 col / rDen col % 65536) + 1155402952879269085199616 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r519 col / rDen col % 65536) + 1194744712615596488197072 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r529 col / rDen col % 65536) + 1312880136970306869794848 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r539 col / rDen col % 65536) + 1232673813788721280202336 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r549 col / rDen col % 65536) + 1229938759513125230670649 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r559 col / rDen col % 65536) + 1014685193568580922480267 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r569 col / rDen col % 65536) + 1042354253226881723050912 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r579 col / rDen col % 65536) + 1362523044610456368990250 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r589 col / rDen col % 65536) + 1078400307523262018607160 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r599 col / rDen col % 65536) + 1245463675250111100650872 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r609 col / rDen col % 65536) + 1217653207939422083016625 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r619 col / rDen col % 65536) + 1275342283392023200448035 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r629 col / rDen col % 65536) + 1373915985140038036913328 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r639 col / rDen col % 65536) + 1208785784310194298523522 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r649 col / rDen col % 65536) + 1257231964486586051285096 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r659 col / rDen col % 65536) + 1201648587323955094310336 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r669 col / rDen col % 65536) + 1152897634718579684581120 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r679 col / rDen col % 65536) + 1197511009849929863902168 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r689 col / rDen col % 65536) + 1201370227836230169148036 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r699 col / rDen col % 65536) + 1085138936225323732166485 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r709 col / rDen col % 65536) + 1204867857412168805645106 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r719 col / rDen col % 65536) + 1147127511553857214262340 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r729 col / rDen col % 65536) + 1230689402950986054879406 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r739 col / rDen col % 65536) + 1216300170013709879311968 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r749 col / rDen col % 65536) + 1406685619378961401285531 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r759 col / rDen col % 65536) + 1117878227191208598741904 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r769 col / rDen col % 65536) + 1216422059559835986520276 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r779 col / rDen col % 65536) + 1218426399284336165535805 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r789 col / rDen col % 65536) + 1230192372959833736992023 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r799 col / rDen col % 65536) + 1262623377941574532682043 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r809 col / rDen col % 65536) + 1239631149812878173584437 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r819 col / rDen col % 65536) + 1144088229051608984752936 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r829 col / rDen col % 65536) + 1323656150026922127400766 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r839 col / rDen col % 65536) + 1206724120883419867291821 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r849 col / rDen col % 65536) + 1264054571686915542488226 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r859 col / rDen col % 65536) + 1251141086718316868992160 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r869 col / rDen col % 65536) + 1147917154485024237683001 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r879 col / rDen col % 65536) + 1199116273310468641578160 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r889 col / rDen col % 65536) + 1176914521888419057386104 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r899 col / rDen col % 65536) + 1330953224923214361772764 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r909 col / rDen col % 65536) + 1211759301436931644253716 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r919 col / rDen col % 65536) + 1205755947717993612030082 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r929 col / rDen col % 65536) + 1224891620688770944635436 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r939 col / rDen col % 65536) + 1174670134309679188344553 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r949 col / rDen col % 65536) + 1024842509504606762440020 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r959 col / rDen col % 65536) + 1170441806702966596517736 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r969 col / rDen col % 65536) + 1009300592312010523318877 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r979 col / rDen col % 65536) + 1245854712063623462341776 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179996941515982710161274063 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_90 (col : Nat) : specialized90 col = jrNat 90 col := by
  rfl

def alphaSpecial90 (b : Nat) : Nat :=
  sumNat (fun j => (specialized90 (20*b+j) - if 90 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_90 (b : Nat) : alphaPart 90 b = alphaSpecial90 b := by
  unfold alphaPart alphaSpecial90
  simp only [specialized_correct_90]

theorem alpha_part_90_0 : alphaPart 90 0 = 4538282718819394549593855 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_1 : alphaPart 90 1 = 5177711500322847019749750 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_2 : alphaPart 90 2 = 6062353668295376407076070 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_3 : alphaPart 90 3 = 6215562359124604424223043 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_4 : alphaPart 90 4 = 4473221556968608525356371 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_5 : alphaPart 90 5 = 4584511614077598933611161 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_6 : alphaPart 90 6 = 5705824542305875180672190 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_7 : alphaPart 90 7 = 5167755677773096173136991 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_8 : alphaPart 90 8 = 5434732504225089305322458 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_9 : alphaPart 90 9 = 4282653744753768071856362 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_10 : alphaPart 90 10 = 5117442661397123678568394 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_11 : alphaPart 90 11 = 4836922493214340036348418 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_12 : alphaPart 90 12 = 4364588941520489215328990 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_13 : alphaPart 90 13 = 6479715749223924762354956 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_14 : alphaPart 90 14 = 4441114943266978272745514 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_15 : alphaPart 90 15 = 4478946673632278083648161 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_16 : alphaPart 90 16 = 4473183604411686147345699 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_17 : alphaPart 90 17 = 4797657677889364076098727 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_18 : alphaPart 90 18 = 6161866793522580123793014 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_19 : alphaPart 90 19 = 4509236114237558877902398 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_20 : alphaPart 90 20 = 6311415924500346506043866 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_21 : alphaPart 90 21 = 5267140050421461656631966 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_22 : alphaPart 90 22 = 5150245719001488477483265 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_23 : alphaPart 90 23 = 3495902570871042499460317 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_24 : alphaPart 90 24 = 4806050533662897406385724 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_25 : alphaPart 90 25 = 6292525497880127734528550 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_26 : alphaPart 90 26 = 3706597835142337196163260 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_27 : alphaPart 90 27 = 6701461331049543882232555 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_28 : alphaPart 90 28 = 6237082367485149099040705 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_29 : alphaPart 90 29 = 4379296594228832597027210 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_30 : alphaPart 90 30 = 4438086990581053821408508 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_31 : alphaPart 90 31 = 4910595231409842701132450 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_32 : alphaPart 90 32 = 5301656773140927425733039 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_33 : alphaPart 90 33 = 3244408118200128975621166 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_34 : alphaPart 90 34 = 4545432843376328055781180 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_35 : alphaPart 90 35 = 6225605867007648805915658 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_36 : alphaPart 90 36 = 5286764144978812382742007 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_37 : alphaPart 90 37 = 5022599172518054855441775 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_38 : alphaPart 90 38 = 4324682794996656836401235 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_39 : alphaPart 90 39 = 3885170815521516995199978 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_40 : alphaPart 90 40 = 3815634634281909245633338 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_41 : alphaPart 90 41 = 4935403957514993740212215 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_42 : alphaPart 90 42 = 5633897352230539461232415 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_43 : alphaPart 90 43 = 4828824088939503266525442 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_44 : alphaPart 90 44 = 4890089589507406741653332 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_45 : alphaPart 90 45 = 4946239532507657915144024 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_46 : alphaPart 90 46 = 5181486409222898282925317 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_47 : alphaPart 90 47 = 4791013054166286943548337 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_48 : alphaPart 90 48 = 4748755970836310300267218 := by
  rw [alpha_special_eq_90]
  decide +kernel
theorem alpha_part_90_49 : alphaPart 90 49 = 4567487820134354281865822 := by
  rw [alpha_special_eq_90]
  decide +kernel

def alphaValues90 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4538282718819394549593855 else (if b < 2 then 5177711500322847019749750 else 6062353668295376407076070)) else (if b < 4 then 6215562359124604424223043 else (if b < 5 then 4473221556968608525356371 else 4584511614077598933611161))) else (if b < 9 then (if b < 7 then 5705824542305875180672190 else (if b < 8 then 5167755677773096173136991 else 5434732504225089305322458)) else (if b < 10 then 4282653744753768071856362 else (if b < 11 then 5117442661397123678568394 else 4836922493214340036348418)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4364588941520489215328990 else (if b < 14 then 6479715749223924762354956 else 4441114943266978272745514)) else (if b < 16 then 4478946673632278083648161 else (if b < 17 then 4473183604411686147345699 else 4797657677889364076098727))) else (if b < 21 then (if b < 19 then 6161866793522580123793014 else (if b < 20 then 4509236114237558877902398 else 6311415924500346506043866)) else (if b < 23 then (if b < 22 then 5267140050421461656631966 else 5150245719001488477483265) else (if b < 24 then 3495902570871042499460317 else 4806050533662897406385724))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6292525497880127734528550 else (if b < 27 then 3706597835142337196163260 else 6701461331049543882232555)) else (if b < 29 then 6237082367485149099040705 else (if b < 30 then 4379296594228832597027210 else 4438086990581053821408508))) else (if b < 34 then (if b < 32 then 4910595231409842701132450 else (if b < 33 then 5301656773140927425733039 else 3244408118200128975621166)) else (if b < 35 then 4545432843376328055781180 else (if b < 36 then 6225605867007648805915658 else 5286764144978812382742007)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5022599172518054855441775 else (if b < 39 then 4324682794996656836401235 else 3885170815521516995199978)) else (if b < 41 then 3815634634281909245633338 else (if b < 42 then 4935403957514993740212215 else 5633897352230539461232415))) else (if b < 46 then (if b < 44 then 4828824088939503266525442 else (if b < 45 then 4890089589507406741653332 else 4946239532507657915144024)) else (if b < 48 then (if b < 47 then 5181486409222898282925317 else 4791013054166286943548337) else (if b < 49 then 4748755970836310300267218 else 4567487820134354281865822))))))

theorem alpha_row_90 : alphaRow 90 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 90 380000000000000000000000000 alphaValues90
  · intro b
    fin_cases b
    · exact alpha_part_90_0
    · exact alpha_part_90_1
    · exact alpha_part_90_2
    · exact alpha_part_90_3
    · exact alpha_part_90_4
    · exact alpha_part_90_5
    · exact alpha_part_90_6
    · exact alpha_part_90_7
    · exact alpha_part_90_8
    · exact alpha_part_90_9
    · exact alpha_part_90_10
    · exact alpha_part_90_11
    · exact alpha_part_90_12
    · exact alpha_part_90_13
    · exact alpha_part_90_14
    · exact alpha_part_90_15
    · exact alpha_part_90_16
    · exact alpha_part_90_17
    · exact alpha_part_90_18
    · exact alpha_part_90_19
    · exact alpha_part_90_20
    · exact alpha_part_90_21
    · exact alpha_part_90_22
    · exact alpha_part_90_23
    · exact alpha_part_90_24
    · exact alpha_part_90_25
    · exact alpha_part_90_26
    · exact alpha_part_90_27
    · exact alpha_part_90_28
    · exact alpha_part_90_29
    · exact alpha_part_90_30
    · exact alpha_part_90_31
    · exact alpha_part_90_32
    · exact alpha_part_90_33
    · exact alpha_part_90_34
    · exact alpha_part_90_35
    · exact alpha_part_90_36
    · exact alpha_part_90_37
    · exact alpha_part_90_38
    · exact alpha_part_90_39
    · exact alpha_part_90_40
    · exact alpha_part_90_41
    · exact alpha_part_90_42
    · exact alpha_part_90_43
    · exact alpha_part_90_44
    · exact alpha_part_90_45
    · exact alpha_part_90_46
    · exact alpha_part_90_47
    · exact alpha_part_90_48
    · exact alpha_part_90_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
