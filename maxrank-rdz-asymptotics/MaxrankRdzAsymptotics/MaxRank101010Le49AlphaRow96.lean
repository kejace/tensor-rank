module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized96 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1219541943658508402439076 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r499 col / rDen col % 65536) + 1066845473502380593426978 * (r986 col / rDen col % 65536))) + (1226754785923336896379060 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r509 col / rDen col % 65536) + 1155402952879269085199616 * (r996 col / rDen col % 65536))) + (1246351508729127067933810 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r519 col / rDen col % 65536) + 1194744712615596488197072 * (r1006 col / rDen col % 65536))) + (1219503957735713791194400 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r529 col / rDen col % 65536) + 1312880136970306869794848 * (r1016 col / rDen col % 65536))) + (1193302331005156238340806 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r539 col / rDen col % 65536) + 1232673813788721280202336 * (r1026 col / rDen col % 65536))) + (1194676077268963145810177 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r549 col / rDen col % 65536) + 1229938759513125230670649 * (r1036 col / rDen col % 65536))) + (1193563844043174598143072 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r559 col / rDen col % 65536) + 1014685193568580922480267 * (r1046 col / rDen col % 65536))) + (1013267351628127968384802 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r569 col / rDen col % 65536) + 1042354253226881723050912 * (r1056 col / rDen col % 65536))) + (1160579400426215289593275 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r579 col / rDen col % 65536) + 1362523044610456368990250 * (r1066 col / rDen col % 65536))) + (1071653131793222455021423 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r589 col / rDen col % 65536) + 1078400307523262018607160 * (r1076 col / rDen col % 65536))) + (1405282428611563379667060 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r599 col / rDen col % 65536) + 1245463675250111100650872 * (r1086 col / rDen col % 65536))) + (1234780090688098517042918 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r609 col / rDen col % 65536) + 1217653207939422083016625 * (r1096 col / rDen col % 65536))) + (1190747621524996321272203 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r619 col / rDen col % 65536) + 1275342283392023200448035 * (r1106 col / rDen col % 65536))) + (1227757798316198258432008 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r629 col / rDen col % 65536) + 1373915985140038036913328 * (r1116 col / rDen col % 65536))) + (1096177541391576282783127 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r639 col / rDen col % 65536) + 1208785784310194298523522 * (r1126 col / rDen col % 65536))) + (1327651831413917342510334 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r649 col / rDen col % 65536) + 1257231964486586051285096 * (r1136 col / rDen col % 65536))) + (1221023813654168297712592 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r659 col / rDen col % 65536) + 1201648587323955094310336 * (r1146 col / rDen col % 65536))) + (1159350914827111777614482 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r669 col / rDen col % 65536) + 1152897634718579684581120 * (r1156 col / rDen col % 65536))) + (1204883687651222564666612 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r679 col / rDen col % 65536) + 1197511009849929863902168 * (r1166 col / rDen col % 65536))) + (1299575968311364132394446 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r689 col / rDen col % 65536) + 1201370227836230169148036 * (r1176 col / rDen col % 65536))) + (1329978257311920396577105 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r699 col / rDen col % 65536) + 1085138936225323732166485 * (r1186 col / rDen col % 65536))) + (1208891017606639846206239 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r709 col / rDen col % 65536) + 1204867857412168805645106 * (r1196 col / rDen col % 65536))) + (1133464993030684190366284 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r719 col / rDen col % 65536) + 1147127511553857214262340 * (r1206 col / rDen col % 65536))) + (1109913093486765697832950 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r729 col / rDen col % 65536) + 1230689402950986054879406 * (r1216 col / rDen col % 65536))) + (1208332522830475346816492 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r739 col / rDen col % 65536) + 1216300170013709879311968 * (r1226 col / rDen col % 65536))) + (1261705654400931235125381 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r749 col / rDen col % 65536) + 1406685619378961401285531 * (r1236 col / rDen col % 65536))) + (1234783479306309108425089 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r759 col / rDen col % 65536) + 1117878227191208598741904 * (r1246 col / rDen col % 65536))) + (1173675814614079800678472 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r769 col / rDen col % 65536) + 1216422059559835986520276 * (r1256 col / rDen col % 65536))) + (1340156732543844080787589 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r779 col / rDen col % 65536) + 1218426399284336165535805 * (r1266 col / rDen col % 65536))) + (1213625184313949433253307 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r789 col / rDen col % 65536) + 1230192372959833736992023 * (r1276 col / rDen col % 65536))) + (1254802381535322745775500 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r799 col / rDen col % 65536) + 1262623377941574532682043 * (r1286 col / rDen col % 65536))) + (1201206320796315810071650 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r809 col / rDen col % 65536) + 1239631149812878173584437 * (r1296 col / rDen col % 65536))) + (1271287282013237879517820 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r819 col / rDen col % 65536) + 1144088229051608984752936 * (r1306 col / rDen col % 65536))) + (1126045548944451237943721 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r829 col / rDen col % 65536) + 1323656150026922127400766 * (r1316 col / rDen col % 65536))) + (1285100841819525935678616 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r839 col / rDen col % 65536) + 1206724120883419867291821 * (r1326 col / rDen col % 65536))) + (1226607180264549157982701 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r849 col / rDen col % 65536) + 1264054571686915542488226 * (r1336 col / rDen col % 65536))) + (1290022497988757349831392 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r859 col / rDen col % 65536) + 1251141086718316868992160 * (r1346 col / rDen col % 65536))) + (1178957765671951109898920 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r869 col / rDen col % 65536) + 1147917154485024237683001 * (r1356 col / rDen col % 65536))) + (1223970908270137415995408 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r879 col / rDen col % 65536) + 1199116273310468641578160 * (r1366 col / rDen col % 65536))) + (1188231889945506746414590 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r889 col / rDen col % 65536) + 1176914521888419057386104 * (r1376 col / rDen col % 65536))) + (1100818050139602637080184 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r899 col / rDen col % 65536) + 1330953224923214361772764 * (r1386 col / rDen col % 65536))) + (1196664463481285811391789 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r909 col / rDen col % 65536) + 1211759301436931644253716 * (r1396 col / rDen col % 65536))) + (1208711482532274761087014 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r919 col / rDen col % 65536) + 1205755947717993612030082 * (r1406 col / rDen col % 65536))) + (1269840708898446235717240 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r929 col / rDen col % 65536) + 1224891620688770944635436 * (r1416 col / rDen col % 65536))) + (1224777953911353756268252 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r939 col / rDen col % 65536) + 1174670134309679188344553 * (r1426 col / rDen col % 65536))) + (1116489754147500162127989 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r949 col / rDen col % 65536) + 1024842509504606762440020 * (r1436 col / rDen col % 65536))) + (1254943444368918347179658 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r959 col / rDen col % 65536) + 1170441806702966596517736 * (r1446 col / rDen col % 65536))) + (1108375412972193823506625 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r969 col / rDen col % 65536) + 1009300592312010523318877 * (r1456 col / rDen col % 65536))) + (1185877276018416215137168 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r979 col / rDen col % 65536) + 1245854712063623462341776 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177431857935017034990424855 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_96 (col : Nat) : specialized96 col = jrNat 96 col := by
  rfl

def alphaSpecial96 (b : Nat) : Nat :=
  sumNat (fun j => (specialized96 (20*b+j) - if 96 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_96 (b : Nat) : alphaPart 96 b = alphaSpecial96 b := by
  unfold alphaPart alphaSpecial96
  simp only [specialized_correct_96]

theorem alpha_part_96_0 : alphaPart 96 0 = 5121446530901682260610350 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_1 : alphaPart 96 1 = 5102837713687876957689782 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_2 : alphaPart 96 2 = 5532622917904947779330167 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_3 : alphaPart 96 3 = 6520544516072726711856583 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_4 : alphaPart 96 4 = 5196357793679040280049335 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_5 : alphaPart 96 5 = 5713163440332872891971698 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_6 : alphaPart 96 6 = 4182949242689581739527614 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_7 : alphaPart 96 7 = 6435336609568512659741866 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_8 : alphaPart 96 8 = 4805629671489940322508055 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_9 : alphaPart 96 9 = 4424893607683077113316261 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_10 : alphaPart 96 10 = 3977507658826036342444515 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_11 : alphaPart 96 11 = 4739209247284957231547277 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_12 : alphaPart 96 12 = 4212602412792702794681146 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_13 : alphaPart 96 13 = 5625617488001218124683983 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_14 : alphaPart 96 14 = 5745504298438681302223396 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_15 : alphaPart 96 15 = 3717533163570728630101148 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_16 : alphaPart 96 16 = 4676384541088322922420135 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_17 : alphaPart 96 17 = 5174472196712271271665339 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_18 : alphaPart 96 18 = 5111276724038283616904074 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_19 : alphaPart 96 19 = 4349602280918637784538380 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_20 : alphaPart 96 20 = 4696752549605411454850803 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_21 : alphaPart 96 21 = 4296083077078955060698682 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_22 : alphaPart 96 22 = 5592129180507559214658522 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_23 : alphaPart 96 23 = 4841586745038095470059768 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_24 : alphaPart 96 24 = 7179787361659320934549632 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_25 : alphaPart 96 25 = 4208465952911204547188546 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_26 : alphaPart 96 26 = 5874892320622099363459076 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_27 : alphaPart 96 27 = 4891678206330744477768476 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_28 : alphaPart 96 28 = 4769777049957496119070396 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_29 : alphaPart 96 29 = 5747179677521618584203737 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_30 : alphaPart 96 30 = 4823758024050892534560089 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_31 : alphaPart 96 31 = 3837687093140426029295549 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_32 : alphaPart 96 32 = 3915696026426720320813416 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_33 : alphaPart 96 33 = 4852065598593411824032639 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_34 : alphaPart 96 34 = 5584514010916731504474082 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_35 : alphaPart 96 35 = 4047122947807212893279493 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_36 : alphaPart 96 36 = 5351151904042831262931048 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_37 : alphaPart 96 37 = 4657203954548070047010472 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_38 : alphaPart 96 38 = 3895061642963171562863513 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_39 : alphaPart 96 39 = 5185919759939060314270083 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_40 : alphaPart 96 40 = 4787191852304557643795568 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_41 : alphaPart 96 41 = 6185354855951898800484110 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_42 : alphaPart 96 42 = 6159106345810533583616688 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_43 : alphaPart 96 43 = 6195994668394496529496639 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_44 : alphaPart 96 44 = 4216543115890247562261045 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_45 : alphaPart 96 45 = 4892799605378614510347625 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_46 : alphaPart 96 46 = 7509030395472661294780535 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_47 : alphaPart 96 47 = 5158824155659644280605050 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_48 : alphaPart 96 48 = 5286512083682194909019048 := by
  rw [alpha_special_eq_96]
  decide +kernel
theorem alpha_part_96_49 : alphaPart 96 49 = 4993910619319204355876787 := by
  rw [alpha_special_eq_96]
  decide +kernel

def alphaValues96 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5121446530901682260610350 else (if b < 2 then 5102837713687876957689782 else 5532622917904947779330167)) else (if b < 4 then 6520544516072726711856583 else (if b < 5 then 5196357793679040280049335 else 5713163440332872891971698))) else (if b < 9 then (if b < 7 then 4182949242689581739527614 else (if b < 8 then 6435336609568512659741866 else 4805629671489940322508055)) else (if b < 10 then 4424893607683077113316261 else (if b < 11 then 3977507658826036342444515 else 4739209247284957231547277)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4212602412792702794681146 else (if b < 14 then 5625617488001218124683983 else 5745504298438681302223396)) else (if b < 16 then 3717533163570728630101148 else (if b < 17 then 4676384541088322922420135 else 5174472196712271271665339))) else (if b < 21 then (if b < 19 then 5111276724038283616904074 else (if b < 20 then 4349602280918637784538380 else 4696752549605411454850803)) else (if b < 23 then (if b < 22 then 4296083077078955060698682 else 5592129180507559214658522) else (if b < 24 then 4841586745038095470059768 else 7179787361659320934549632))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4208465952911204547188546 else (if b < 27 then 5874892320622099363459076 else 4891678206330744477768476)) else (if b < 29 then 4769777049957496119070396 else (if b < 30 then 5747179677521618584203737 else 4823758024050892534560089))) else (if b < 34 then (if b < 32 then 3837687093140426029295549 else (if b < 33 then 3915696026426720320813416 else 4852065598593411824032639)) else (if b < 35 then 5584514010916731504474082 else (if b < 36 then 4047122947807212893279493 else 5351151904042831262931048)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4657203954548070047010472 else (if b < 39 then 3895061642963171562863513 else 5185919759939060314270083)) else (if b < 41 then 4787191852304557643795568 else (if b < 42 then 6185354855951898800484110 else 6159106345810533583616688))) else (if b < 46 then (if b < 44 then 6195994668394496529496639 else (if b < 45 then 4216543115890247562261045 else 4892799605378614510347625)) else (if b < 48 then (if b < 47 then 7509030395472661294780535 else 5158824155659644280605050) else (if b < 49 then 5286512083682194909019048 else 4993910619319204355876787))))))

theorem alpha_row_96 : alphaRow 96 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 96 380000000000000000000000000 alphaValues96
  · intro b
    fin_cases b
    · exact alpha_part_96_0
    · exact alpha_part_96_1
    · exact alpha_part_96_2
    · exact alpha_part_96_3
    · exact alpha_part_96_4
    · exact alpha_part_96_5
    · exact alpha_part_96_6
    · exact alpha_part_96_7
    · exact alpha_part_96_8
    · exact alpha_part_96_9
    · exact alpha_part_96_10
    · exact alpha_part_96_11
    · exact alpha_part_96_12
    · exact alpha_part_96_13
    · exact alpha_part_96_14
    · exact alpha_part_96_15
    · exact alpha_part_96_16
    · exact alpha_part_96_17
    · exact alpha_part_96_18
    · exact alpha_part_96_19
    · exact alpha_part_96_20
    · exact alpha_part_96_21
    · exact alpha_part_96_22
    · exact alpha_part_96_23
    · exact alpha_part_96_24
    · exact alpha_part_96_25
    · exact alpha_part_96_26
    · exact alpha_part_96_27
    · exact alpha_part_96_28
    · exact alpha_part_96_29
    · exact alpha_part_96_30
    · exact alpha_part_96_31
    · exact alpha_part_96_32
    · exact alpha_part_96_33
    · exact alpha_part_96_34
    · exact alpha_part_96_35
    · exact alpha_part_96_36
    · exact alpha_part_96_37
    · exact alpha_part_96_38
    · exact alpha_part_96_39
    · exact alpha_part_96_40
    · exact alpha_part_96_41
    · exact alpha_part_96_42
    · exact alpha_part_96_43
    · exact alpha_part_96_44
    · exact alpha_part_96_45
    · exact alpha_part_96_46
    · exact alpha_part_96_47
    · exact alpha_part_96_48
    · exact alpha_part_96_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
