module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized906 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r9 col / rDen col % 65536) + 1209055915234820290490976 * (r490 col / rDen col % 65536) + 1205518428268554597672696 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r19 col / rDen col % 65536) + 1252312149260219285067520 * (r500 col / rDen col % 65536) + 1403830887625082232325120 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r29 col / rDen col % 65536) + 1176824304131670653087205 * (r510 col / rDen col % 65536) + 1195163900611880537225359 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r39 col / rDen col % 65536) + 1221586691321046999598490 * (r520 col / rDen col % 65536) + 1244567743676957131547239 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r49 col / rDen col % 65536) + 1246261666388417829727506 * (r530 col / rDen col % 65536) + 1302731985505035481931923 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r59 col / rDen col % 65536) + 1190933485361742409343427 * (r540 col / rDen col % 65536) + 1190111865039618783831872 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r69 col / rDen col % 65536) + 1199562575742857333228736 * (r550 col / rDen col % 65536) + 1305454985594076922071646 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r79 col / rDen col % 65536) + 1061097088956810220579144 * (r560 col / rDen col % 65536) + 1087967959953438546307480 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r89 col / rDen col % 65536) + 1198459495868041404465232 * (r570 col / rDen col % 65536) + 1159880086161418226001088 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r99 col / rDen col % 65536) + 1124139903580352531908480 * (r580 col / rDen col % 65536) + 1220779722623055919694464 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r109 col / rDen col % 65536) + 1592886463787328762877562 * (r590 col / rDen col % 65536) + 1060148766860431232458706 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r119 col / rDen col % 65536) + 1263449940026743990365086 * (r600 col / rDen col % 65536) + 1221569054869694624980316 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r129 col / rDen col % 65536) + 1213814832305982600252774 * (r610 col / rDen col % 65536) + 1213476718198276585766598 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r139 col / rDen col % 65536) + 1203712958199400394565088 * (r620 col / rDen col % 65536) + 1113131795587510961637072 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r149 col / rDen col % 65536) + 1096830067215924984425323 * (r630 col / rDen col % 65536) + 1147185167321170460358556 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r159 col / rDen col % 65536) + 1235199527006290535438382 * (r640 col / rDen col % 65536) + 1169601573143979817780488 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r169 col / rDen col % 65536) + 1030515878835715652195440 * (r650 col / rDen col % 65536) + 1291284389203471815000280 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r179 col / rDen col % 65536) + 1280313150908903180666264 * (r660 col / rDen col % 65536) + 1232906180252091320132224 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r189 col / rDen col % 65536) + 1259448102723896176162925 * (r670 col / rDen col % 65536) + 1262769217439481493749104 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r199 col / rDen col % 65536) + 1307419340307214745760719 * (r680 col / rDen col % 65536) + 1173990744680038360387972 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r209 col / rDen col % 65536) + 1221964322941243131334105 * (r690 col / rDen col % 65536) + 1209914002209447510273562 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r219 col / rDen col % 65536) + 1208473712501749481550755 * (r700 col / rDen col % 65536) + 1352651199815376744718248 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r229 col / rDen col % 65536) + 1337692607374955157901687 * (r710 col / rDen col % 65536) + 1187844197999529647957545 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r239 col / rDen col % 65536) + 1326251947299252201265486 * (r720 col / rDen col % 65536) + 1241189558090781903235821 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r249 col / rDen col % 65536) + 1200967693182461980460154 * (r730 col / rDen col % 65536) + 1147465725533026549396281 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r259 col / rDen col % 65536) + 1172526972691715224184287 * (r740 col / rDen col % 65536) + 1330199161321925419273258 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r269 col / rDen col % 65536) + 1195017988632994621431046 * (r750 col / rDen col % 65536) + 1135634515559723824617116 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r279 col / rDen col % 65536) + 1263903670360215143389184 * (r760 col / rDen col % 65536) + 1229143729554091237489152 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r289 col / rDen col % 65536) + 1534494010319901520820827 * (r770 col / rDen col % 65536) + 1070488448553042849653718 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r299 col / rDen col % 65536) + 1217917741143478243356029 * (r780 col / rDen col % 65536) + 1206934877738346727737464 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r309 col / rDen col % 65536) + 1271774511476991654359728 * (r790 col / rDen col % 65536) + 1152870741581271040740892 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r319 col / rDen col % 65536) + 1202310225656561285400160 * (r800 col / rDen col % 65536) + 1193691296341611225120288 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r329 col / rDen col % 65536) + 1184466866514762334325335 * (r810 col / rDen col % 65536) + 1205778518517048576542532 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r339 col / rDen col % 65536) + 1218286387731279692195024 * (r820 col / rDen col % 65536) + 1205454545309507725604320 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r349 col / rDen col % 65536) + 934100691072904126218696 * (r830 col / rDen col % 65536) + 1338270200943613856268256 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r359 col / rDen col % 65536) + 1219911561163834812271021 * (r840 col / rDen col % 65536) + 1294749590096726378735836 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r369 col / rDen col % 65536) + 995154571928286551434144 * (r850 col / rDen col % 65536) + 1106001806431337867280640 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r379 col / rDen col % 65536) + 1270940950709511300700512 * (r860 col / rDen col % 65536) + 1172375500237159157774924 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r389 col / rDen col % 65536) + 1194924672544881161228198 * (r870 col / rDen col % 65536) + 1250757630976086743758270 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r399 col / rDen col % 65536) + 1234847789200697505059404 * (r880 col / rDen col % 65536) + 1329839714799589453133488 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r409 col / rDen col % 65536) + 1245646222430741783453968 * (r890 col / rDen col % 65536) + 1166380494738333631517456 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r419 col / rDen col % 65536) + 1452282232860907254772326 * (r900 col / rDen col % 65536) + 1109926939081780048016776 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r429 col / rDen col % 65536) + 1204006323141992741838856 * (r910 col / rDen col % 65536) + 1314690784996329882782596 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r439 col / rDen col % 65536) + 1225489594441799648211584 * (r920 col / rDen col % 65536) + 1197283487156477883109920 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r449 col / rDen col % 65536) + 1240954438390973870777716 * (r930 col / rDen col % 65536) + 1321508822769552416935386 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r459 col / rDen col % 65536) + 1238271560718031474619699 * (r940 col / rDen col % 65536) + 1172537302040237542771794 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r469 col / rDen col % 65536) + 1345623388677466608653276 * (r950 col / rDen col % 65536) + 1217263750881855670465476 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r479 col / rDen col % 65536) + 1180099253519436699793438 * (r960 col / rDen col % 65536) + 1319887638600465829867384 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r489 col / rDen col % 65536) + 1202754155774194879464247 * (r970 col / rDen col % 65536) + 1185794792956246598925236 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178596276402032733096399262 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_906 (col : Nat) : specialized906 col = jrNat 906 col := by
  rfl

def alphaSpecial906 (b : Nat) : Nat :=
  sumNat (fun j => (specialized906 (20*b+j) - if 906 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_906 (b : Nat) : alphaPart 906 b = alphaSpecial906 b := by
  unfold alphaPart alphaSpecial906
  simp only [specialized_correct_906]

theorem alpha_part_906_0 : alphaPart 906 0 = 4582831706956893439148607 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_1 : alphaPart 906 1 = 4837950018768056352654808 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_2 : alphaPart 906 2 = 5041665957899298293655170 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_3 : alphaPart 906 3 = 5503657801575169202993502 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_4 : alphaPart 906 4 = 3886546431290569154775414 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_5 : alphaPart 906 5 = 4989561739858441388212749 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_6 : alphaPart 906 6 = 5989056055688706839941633 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_7 : alphaPart 906 7 = 3055046227065938350867177 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_8 : alphaPart 906 8 = 4433486925719328994990195 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_9 : alphaPart 906 9 = 5484993027822511230270910 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_10 : alphaPart 906 10 = 4228900205214585869754138 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_11 : alphaPart 906 11 = 3680205395505972233763350 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_12 : alphaPart 906 12 = 3652294987214289167460565 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_13 : alphaPart 906 13 = 4764444367818141839479675 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_14 : alphaPart 906 14 = 5136207487725027659079958 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_15 : alphaPart 906 15 = 5461843773317414227582519 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_16 : alphaPart 906 16 = 4303302332163532649535911 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_17 : alphaPart 906 17 = 5162044817701923517622111 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_18 : alphaPart 906 18 = 6336457845779053025671021 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_19 : alphaPart 906 19 = 4784953062551109634377036 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_20 : alphaPart 906 20 = 3904239675771337431278784 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_21 : alphaPart 906 21 = 3712172616973485474511806 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_22 : alphaPart 906 22 = 5912987699056088394718315 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_23 : alphaPart 906 23 = 4301600714430462721899767 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_24 : alphaPart 906 24 = 4950945828130046443537887 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_25 : alphaPart 906 25 = 4886702665910310301398308 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_26 : alphaPart 906 26 = 5340260588645136385593661 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_27 : alphaPart 906 27 = 4273915750846995604962608 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_28 : alphaPart 906 28 = 6494947573639365700094417 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_29 : alphaPart 906 29 = 6432850129517822357614016 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_30 : alphaPart 906 30 = 5113003255907315044652217 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_31 : alphaPart 906 31 = 4730997291126407259925721 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_32 : alphaPart 906 32 = 6018778839928624556516585 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_33 : alphaPart 906 33 = 3859644697540348509854996 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_34 : alphaPart 906 34 = 4281325757284480166617193 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_35 : alphaPart 906 35 = 4838722867948151292079641 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_36 : alphaPart 906 36 = 5158782784151713478098084 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_37 : alphaPart 906 37 = 5008665263897312423239872 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_38 : alphaPart 906 38 = 5334542715215257853454551 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_39 : alphaPart 906 39 = 3461215200351159283596847 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_40 : alphaPart 906 40 = 4567714698844680468772846 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_41 : alphaPart 906 41 = 5204286123776789037452592 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_42 : alphaPart 906 42 = 5477186146012044359909328 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_43 : alphaPart 906 43 = 3173962485578766584768411 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_44 : alphaPart 906 44 = 5155186398821259558858050 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_45 : alphaPart 906 45 = 4256514118385751342728750 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_46 : alphaPart 906 46 = 3910718412613274043940269 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_47 : alphaPart 906 47 = 5136273185041053421191430 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_48 : alphaPart 906 48 = 3052264540036262509734886 := by
  rw [alpha_special_eq_906]
  decide +kernel
theorem alpha_part_906_49 : alphaPart 906 49 = 3720688556942347910954171 := by
  rw [alpha_special_eq_906]
  decide +kernel

def alphaValues906 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4582831706956893439148607 else (if b < 2 then 4837950018768056352654808 else 5041665957899298293655170)) else (if b < 4 then 5503657801575169202993502 else (if b < 5 then 3886546431290569154775414 else 4989561739858441388212749))) else (if b < 9 then (if b < 7 then 5989056055688706839941633 else (if b < 8 then 3055046227065938350867177 else 4433486925719328994990195)) else (if b < 10 then 5484993027822511230270910 else (if b < 11 then 4228900205214585869754138 else 3680205395505972233763350)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3652294987214289167460565 else (if b < 14 then 4764444367818141839479675 else 5136207487725027659079958)) else (if b < 16 then 5461843773317414227582519 else (if b < 17 then 4303302332163532649535911 else 5162044817701923517622111))) else (if b < 21 then (if b < 19 then 6336457845779053025671021 else (if b < 20 then 4784953062551109634377036 else 3904239675771337431278784)) else (if b < 23 then (if b < 22 then 3712172616973485474511806 else 5912987699056088394718315) else (if b < 24 then 4301600714430462721899767 else 4950945828130046443537887))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4886702665910310301398308 else (if b < 27 then 5340260588645136385593661 else 4273915750846995604962608)) else (if b < 29 then 6494947573639365700094417 else (if b < 30 then 6432850129517822357614016 else 5113003255907315044652217))) else (if b < 34 then (if b < 32 then 4730997291126407259925721 else (if b < 33 then 6018778839928624556516585 else 3859644697540348509854996)) else (if b < 35 then 4281325757284480166617193 else (if b < 36 then 4838722867948151292079641 else 5158782784151713478098084)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5008665263897312423239872 else (if b < 39 then 5334542715215257853454551 else 3461215200351159283596847)) else (if b < 41 then 4567714698844680468772846 else (if b < 42 then 5204286123776789037452592 else 5477186146012044359909328))) else (if b < 46 then (if b < 44 then 3173962485578766584768411 else (if b < 45 then 5155186398821259558858050 else 4256514118385751342728750)) else (if b < 48 then (if b < 47 then 3910718412613274043940269 else 5136273185041053421191430) else (if b < 49 then 3052264540036262509734886 else 3720688556942347910954171))))))

theorem alpha_row_906 : alphaRow 906 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 906 380000000000000000000000000 alphaValues906
  · intro b
    fin_cases b
    · exact alpha_part_906_0
    · exact alpha_part_906_1
    · exact alpha_part_906_2
    · exact alpha_part_906_3
    · exact alpha_part_906_4
    · exact alpha_part_906_5
    · exact alpha_part_906_6
    · exact alpha_part_906_7
    · exact alpha_part_906_8
    · exact alpha_part_906_9
    · exact alpha_part_906_10
    · exact alpha_part_906_11
    · exact alpha_part_906_12
    · exact alpha_part_906_13
    · exact alpha_part_906_14
    · exact alpha_part_906_15
    · exact alpha_part_906_16
    · exact alpha_part_906_17
    · exact alpha_part_906_18
    · exact alpha_part_906_19
    · exact alpha_part_906_20
    · exact alpha_part_906_21
    · exact alpha_part_906_22
    · exact alpha_part_906_23
    · exact alpha_part_906_24
    · exact alpha_part_906_25
    · exact alpha_part_906_26
    · exact alpha_part_906_27
    · exact alpha_part_906_28
    · exact alpha_part_906_29
    · exact alpha_part_906_30
    · exact alpha_part_906_31
    · exact alpha_part_906_32
    · exact alpha_part_906_33
    · exact alpha_part_906_34
    · exact alpha_part_906_35
    · exact alpha_part_906_36
    · exact alpha_part_906_37
    · exact alpha_part_906_38
    · exact alpha_part_906_39
    · exact alpha_part_906_40
    · exact alpha_part_906_41
    · exact alpha_part_906_42
    · exact alpha_part_906_43
    · exact alpha_part_906_44
    · exact alpha_part_906_45
    · exact alpha_part_906_46
    · exact alpha_part_906_47
    · exact alpha_part_906_48
    · exact alpha_part_906_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
