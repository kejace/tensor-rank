module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized98 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1065658469623778538792136 * (r0 col / rDen col % 65536) + 1282064526254560773850896 * (r499 col / rDen col % 65536) + 1066845473502380593426978 * (r988 col / rDen col % 65536))) + (1317779002897629124161320 * (r10 col / rDen col % 65536) + 1090793913461962923839616 * (r509 col / rDen col % 65536) + 1155402952879269085199616 * (r998 col / rDen col % 65536))) + (1165330958876153529201424 * (r20 col / rDen col % 65536) + 1261940895250334199166784 * (r519 col / rDen col % 65536) + 1194744712615596488197072 * (r1008 col / rDen col % 65536))) + (1182373641454454957807968 * (r30 col / rDen col % 65536) + 1130250420096808856780332 * (r529 col / rDen col % 65536) + 1312880136970306869794848 * (r1018 col / rDen col % 65536))) + (1236346051088236922471567 * (r40 col / rDen col % 65536) + 1285522143943220070662816 * (r539 col / rDen col % 65536) + 1232673813788721280202336 * (r1028 col / rDen col % 65536))) + (1241192567295001739455620 * (r50 col / rDen col % 65536) + 1360476984391573866033508 * (r549 col / rDen col % 65536) + 1229938759513125230670649 * (r1038 col / rDen col % 65536))) + (1153830406651279495149623 * (r60 col / rDen col % 65536) + 1235671648858035611711453 * (r559 col / rDen col % 65536) + 1014685193568580922480267 * (r1048 col / rDen col % 65536))) + (1363930286956176131348233 * (r70 col / rDen col % 65536) + 1132348001282990904185248 * (r569 col / rDen col % 65536) + 1042354253226881723050912 * (r1058 col / rDen col % 65536))) + (1345299594708745103710693 * (r80 col / rDen col % 65536) + 1302731885166516460525234 * (r579 col / rDen col % 65536) + 1362523044610456368990250 * (r1068 col / rDen col % 65536))) + (1077822142933106329892989 * (r90 col / rDen col % 65536) + 1434747434952969169771544 * (r589 col / rDen col % 65536) + 1078400307523262018607160 * (r1078 col / rDen col % 65536))) + (1324704442654519223264216 * (r100 col / rDen col % 65536) + 1238289447879712313765236 * (r599 col / rDen col % 65536) + 1245463675250111100650872 * (r1088 col / rDen col % 65536))) + (1200329710578956086018236 * (r110 col / rDen col % 65536) + 1175747918968598472189436 * (r609 col / rDen col % 65536) + 1217653207939422083016625 * (r1098 col / rDen col % 65536))) + (1238404954693418681777213 * (r120 col / rDen col % 65536) + 1302211946451037861698823 * (r619 col / rDen col % 65536) + 1275342283392023200448035 * (r1108 col / rDen col % 65536))) + (1057014502981878364687176 * (r130 col / rDen col % 65536) + 1126915303720769213289176 * (r629 col / rDen col % 65536) + 1373915985140038036913328 * (r1118 col / rDen col % 65536))) + (1199058759951392402944613 * (r140 col / rDen col % 65536) + 1208945550679401940069354 * (r639 col / rDen col % 65536) + 1208785784310194298523522 * (r1128 col / rDen col % 65536))) + (1020011384961872448064381 * (r150 col / rDen col % 65536) + 1119615816911725570832776 * (r649 col / rDen col % 65536) + 1257231964486586051285096 * (r1138 col / rDen col % 65536))) + (1196887825993324098489272 * (r160 col / rDen col % 65536) + 1282055170849265489865416 * (r659 col / rDen col % 65536) + 1201648587323955094310336 * (r1148 col / rDen col % 65536))) + (1215590691373140470692514 * (r170 col / rDen col % 65536) + 1176182354662360769519488 * (r669 col / rDen col % 65536) + 1152897634718579684581120 * (r1158 col / rDen col % 65536))) + (1210197051011756295467084 * (r180 col / rDen col % 65536) + 1173931928492809596367330 * (r679 col / rDen col % 65536) + 1197511009849929863902168 * (r1168 col / rDen col % 65536))) + (1245058070034562172982616 * (r190 col / rDen col % 65536) + 1207972958197476513017560 * (r689 col / rDen col % 65536) + 1201370227836230169148036 * (r1178 col / rDen col % 65536))) + (1332990713755277292182629 * (r200 col / rDen col % 65536) + 959777955261409682322769 * (r699 col / rDen col % 65536) + 1085138936225323732166485 * (r1188 col / rDen col % 65536))) + (1208788374192076598475355 * (r210 col / rDen col % 65536) + 1210443181355917812659446 * (r709 col / rDen col % 65536) + 1204867857412168805645106 * (r1198 col / rDen col % 65536))) + (1181035825845947592499080 * (r220 col / rDen col % 65536) + 1288712160610751095847810 * (r719 col / rDen col % 65536) + 1147127511553857214262340 * (r1208 col / rDen col % 65536))) + (1212327128475728029021837 * (r230 col / rDen col % 65536) + 1210008791197117934410006 * (r729 col / rDen col % 65536) + 1230689402950986054879406 * (r1218 col / rDen col % 65536))) + (1191215456336785972775554 * (r240 col / rDen col % 65536) + 1110535372755460201724080 * (r739 col / rDen col % 65536) + 1216300170013709879311968 * (r1228 col / rDen col % 65536))) + (1006059080758088933742096 * (r250 col / rDen col % 65536) + 1111030044084513559236400 * (r749 col / rDen col % 65536) + 1406685619378961401285531 * (r1238 col / rDen col % 65536))) + (1329106385615762103216823 * (r260 col / rDen col % 65536) + 1159421748881915233945840 * (r759 col / rDen col % 65536) + 1117878227191208598741904 * (r1248 col / rDen col % 65536))) + (1286409697265143971084100 * (r270 col / rDen col % 65536) + 1222334789873822701477076 * (r769 col / rDen col % 65536) + 1216422059559835986520276 * (r1258 col / rDen col % 65536))) + (1283759567304492368187769 * (r280 col / rDen col % 65536) + 1218899557513277312036893 * (r779 col / rDen col % 65536) + 1218426399284336165535805 * (r1268 col / rDen col % 65536))) + (1179137762805684561261585 * (r290 col / rDen col % 65536) + 1025460430072967982925943 * (r789 col / rDen col % 65536) + 1230192372959833736992023 * (r1278 col / rDen col % 65536))) + (1242451589523733835177805 * (r300 col / rDen col % 65536) + 1219077952604653494018983 * (r799 col / rDen col % 65536) + 1262623377941574532682043 * (r1288 col / rDen col % 65536))) + (1255991462948902087595833 * (r310 col / rDen col % 65536) + 1365426911619871539144869 * (r809 col / rDen col % 65536) + 1239631149812878173584437 * (r1298 col / rDen col % 65536))) + (1208239638491165805898132 * (r320 col / rDen col % 65536) + 1211042317267265044065186 * (r819 col / rDen col % 65536) + 1144088229051608984752936 * (r1308 col / rDen col % 65536))) + (1153270688363173620464786 * (r330 col / rDen col % 65536) + 1068158005604374323554492 * (r829 col / rDen col % 65536) + 1323656150026922127400766 * (r1318 col / rDen col % 65536))) + (1203310770911724241665611 * (r340 col / rDen col % 65536) + 1209674430234707758684623 * (r839 col / rDen col % 65536) + 1206724120883419867291821 * (r1328 col / rDen col % 65536))) + (933196076729549463510876 * (r350 col / rDen col % 65536) + 1148468866411506684352952 * (r849 col / rDen col % 65536) + 1264054571686915542488226 * (r1338 col / rDen col % 65536))) + (1275674801090429494205920 * (r360 col / rDen col % 65536) + 1270703296369478985826627 * (r859 col / rDen col % 65536) + 1251141086718316868992160 * (r1348 col / rDen col % 65536))) + (1208675517636774304850963 * (r370 col / rDen col % 65536) + 1210395577153540409402451 * (r869 col / rDen col % 65536) + 1147917154485024237683001 * (r1358 col / rDen col % 65536))) + (1197287830753841925261328 * (r380 col / rDen col % 65536) + 1223100024416649276680899 * (r879 col / rDen col % 65536) + 1199116273310468641578160 * (r1368 col / rDen col % 65536))) + (1227690618709558928543725 * (r390 col / rDen col % 65536) + 1184958651582609597170008 * (r889 col / rDen col % 65536) + 1176914521888419057386104 * (r1378 col / rDen col % 65536))) + (1134209116643101527795136 * (r400 col / rDen col % 65536) + 1183190762861401999198096 * (r899 col / rDen col % 65536) + 1330953224923214361772764 * (r1388 col / rDen col % 65536))) + (1207435157579169421569913 * (r410 col / rDen col % 65536) + 1198482765803581106542996 * (r909 col / rDen col % 65536) + 1211759301436931644253716 * (r1398 col / rDen col % 65536))) + (1209321806672265775901626 * (r420 col / rDen col % 65536) + 1190131017214601744209876 * (r919 col / rDen col % 65536) + 1205755947717993612030082 * (r1408 col / rDen col % 65536))) + (1117930449640099467611950 * (r430 col / rDen col % 65536) + 1151684280159345829595066 * (r929 col / rDen col % 65536) + 1224891620688770944635436 * (r1418 col / rDen col % 65536))) + (1150231594992896904108323 * (r440 col / rDen col % 65536) + 1296673004281764050579395 * (r939 col / rDen col % 65536) + 1174670134309679188344553 * (r1428 col / rDen col % 65536))) + (1079226815857317774195805 * (r450 col / rDen col % 65536) + 1324254829896452934018340 * (r949 col / rDen col % 65536) + 1024842509504606762440020 * (r1438 col / rDen col % 65536))) + (1236142037747068147180122 * (r460 col / rDen col % 65536) + 987564245515511639533316 * (r959 col / rDen col % 65536) + 1170441806702966596517736 * (r1448 col / rDen col % 65536))) + (1405339412922323031874710 * (r470 col / rDen col % 65536) + 1106558353372302047945262 * (r969 col / rDen col % 65536) + 1009300592312010523318877 * (r1458 col / rDen col % 65536))) + (1277529658133973197057888 * (r480 col / rDen col % 65536) + 1326253280058643639410726 * (r979 col / rDen col % 65536) + 1245854712063623462341776 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176821978459370201559193310 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_98 (col : Nat) : specialized98 col = jrNat 98 col := by
  rfl

def alphaSpecial98 (b : Nat) : Nat :=
  sumNat (fun j => (specialized98 (20*b+j) - if 98 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_98 (b : Nat) : alphaPart 98 b = alphaSpecial98 b := by
  unfold alphaPart alphaSpecial98
  simp only [specialized_correct_98]

theorem alpha_part_98_0 : alphaPart 98 0 = 4924522307916742609696399 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_1 : alphaPart 98 1 = 5220179751773004257736679 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_2 : alphaPart 98 2 = 5075409089118876182753579 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_3 : alphaPart 98 3 = 4761936746740908145355581 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_4 : alphaPart 98 4 = 5433560200512747632026012 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_5 : alphaPart 98 5 = 5225175009251502521064114 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_6 : alphaPart 98 6 = 5306862845042842396230392 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_7 : alphaPart 98 7 = 4835303595931054749117292 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_8 : alphaPart 98 8 = 3360772459573301262910917 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_9 : alphaPart 98 9 = 4547349659497523646791700 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_10 : alphaPart 98 10 = 5628414926558683099007601 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_11 : alphaPart 98 11 = 5682563198982524342513422 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_12 : alphaPart 98 12 = 6084195722514059161436985 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_13 : alphaPart 98 13 = 6918660843248035728248973 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_14 : alphaPart 98 14 = 6320570305786972934292421 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_15 : alphaPart 98 15 = 4261497260240077527024631 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_16 : alphaPart 98 16 = 4580714034891914778240456 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_17 : alphaPart 98 17 = 5019156837988545094091182 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_18 : alphaPart 98 18 = 6313661349873085309493222 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_19 : alphaPart 98 19 = 4880643003356417452525932 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_20 : alphaPart 98 20 = 4584265229678104904183660 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_21 : alphaPart 98 21 = 4454173280393012359526713 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_22 : alphaPart 98 22 = 4552006823979149056798182 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_23 : alphaPart 98 23 = 6033520257619213350888160 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_24 : alphaPart 98 24 = 5226905517386882104944844 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_25 : alphaPart 98 25 = 3908889797950524178577520 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_26 : alphaPart 98 26 = 5956533293085326880033006 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_27 : alphaPart 98 27 = 4674814682388180967510267 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_28 : alphaPart 98 28 = 4805741129772266157259738 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_29 : alphaPart 98 29 = 6062813522998856702992109 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_30 : alphaPart 98 30 = 5356173430400675366585687 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_31 : alphaPart 98 31 = 6022511475758041355626342 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_32 : alphaPart 98 32 = 4240608501567250551586885 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_33 : alphaPart 98 33 = 6800805177639202524741195 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_34 : alphaPart 98 34 = 5398726787570935114414768 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_35 : alphaPart 98 35 = 5468110399665661857364123 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_36 : alphaPart 98 36 = 4310726539977013363618960 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_37 : alphaPart 98 37 = 4322348942797038980916331 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_38 : alphaPart 98 38 = 5199445930634165273572959 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_39 : alphaPart 98 39 = 4589404392005300723526770 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_40 : alphaPart 98 40 = 3951531615162353845625740 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_41 : alphaPart 98 41 = 5733977427307397377248530 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_42 : alphaPart 98 42 = 4575128360814685779361727 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_43 : alphaPart 98 43 = 4636913439222165064660592 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_44 : alphaPart 98 44 = 5422275148956064905609854 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_45 : alphaPart 98 45 = 5381669149327625830939936 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_46 : alphaPart 98 46 = 5761404993878035891973794 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_47 : alphaPart 98 47 = 4654373413092618695147023 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_48 : alphaPart 98 48 = 5261896926425765610985323 := by
  rw [alpha_special_eq_98]
  decide +kernel
theorem alpha_part_98_49 : alphaPart 98 49 = 3537167952267857845184305 := by
  rw [alpha_special_eq_98]
  decide +kernel

def alphaValues98 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4924522307916742609696399 else (if b < 2 then 5220179751773004257736679 else 5075409089118876182753579)) else (if b < 4 then 4761936746740908145355581 else (if b < 5 then 5433560200512747632026012 else 5225175009251502521064114))) else (if b < 9 then (if b < 7 then 5306862845042842396230392 else (if b < 8 then 4835303595931054749117292 else 3360772459573301262910917)) else (if b < 10 then 4547349659497523646791700 else (if b < 11 then 5628414926558683099007601 else 5682563198982524342513422)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6084195722514059161436985 else (if b < 14 then 6918660843248035728248973 else 6320570305786972934292421)) else (if b < 16 then 4261497260240077527024631 else (if b < 17 then 4580714034891914778240456 else 5019156837988545094091182))) else (if b < 21 then (if b < 19 then 6313661349873085309493222 else (if b < 20 then 4880643003356417452525932 else 4584265229678104904183660)) else (if b < 23 then (if b < 22 then 4454173280393012359526713 else 4552006823979149056798182) else (if b < 24 then 6033520257619213350888160 else 5226905517386882104944844))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3908889797950524178577520 else (if b < 27 then 5956533293085326880033006 else 4674814682388180967510267)) else (if b < 29 then 4805741129772266157259738 else (if b < 30 then 6062813522998856702992109 else 5356173430400675366585687))) else (if b < 34 then (if b < 32 then 6022511475758041355626342 else (if b < 33 then 4240608501567250551586885 else 6800805177639202524741195)) else (if b < 35 then 5398726787570935114414768 else (if b < 36 then 5468110399665661857364123 else 4310726539977013363618960)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4322348942797038980916331 else (if b < 39 then 5199445930634165273572959 else 4589404392005300723526770)) else (if b < 41 then 3951531615162353845625740 else (if b < 42 then 5733977427307397377248530 else 4575128360814685779361727))) else (if b < 46 then (if b < 44 then 4636913439222165064660592 else (if b < 45 then 5422275148956064905609854 else 5381669149327625830939936)) else (if b < 48 then (if b < 47 then 5761404993878035891973794 else 4654373413092618695147023) else (if b < 49 then 5261896926425765610985323 else 3537167952267857845184305))))))

theorem alpha_row_98 : alphaRow 98 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 98 380000000000000000000000000 alphaValues98
  · intro b
    fin_cases b
    · exact alpha_part_98_0
    · exact alpha_part_98_1
    · exact alpha_part_98_2
    · exact alpha_part_98_3
    · exact alpha_part_98_4
    · exact alpha_part_98_5
    · exact alpha_part_98_6
    · exact alpha_part_98_7
    · exact alpha_part_98_8
    · exact alpha_part_98_9
    · exact alpha_part_98_10
    · exact alpha_part_98_11
    · exact alpha_part_98_12
    · exact alpha_part_98_13
    · exact alpha_part_98_14
    · exact alpha_part_98_15
    · exact alpha_part_98_16
    · exact alpha_part_98_17
    · exact alpha_part_98_18
    · exact alpha_part_98_19
    · exact alpha_part_98_20
    · exact alpha_part_98_21
    · exact alpha_part_98_22
    · exact alpha_part_98_23
    · exact alpha_part_98_24
    · exact alpha_part_98_25
    · exact alpha_part_98_26
    · exact alpha_part_98_27
    · exact alpha_part_98_28
    · exact alpha_part_98_29
    · exact alpha_part_98_30
    · exact alpha_part_98_31
    · exact alpha_part_98_32
    · exact alpha_part_98_33
    · exact alpha_part_98_34
    · exact alpha_part_98_35
    · exact alpha_part_98_36
    · exact alpha_part_98_37
    · exact alpha_part_98_38
    · exact alpha_part_98_39
    · exact alpha_part_98_40
    · exact alpha_part_98_41
    · exact alpha_part_98_42
    · exact alpha_part_98_43
    · exact alpha_part_98_44
    · exact alpha_part_98_45
    · exact alpha_part_98_46
    · exact alpha_part_98_47
    · exact alpha_part_98_48
    · exact alpha_part_98_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
