module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized406 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198319679724747157362676 * (r4 col / rDen col % 65536) + 1212835787524912890791676 * (r490 col / rDen col % 65536) + 1106518138238743437688251 * (r986 col / rDen col % 65536))) + (1237879865613684485458300 * (r14 col / rDen col % 65536) + 1242223319200769870913715 * (r500 col / rDen col % 65536) + 1358508683028714464889940 * (r996 col / rDen col % 65536))) + (1260418681530883260362563 * (r24 col / rDen col % 65536) + 1130940572734001478305320 * (r510 col / rDen col % 65536) + 1175493545940500314073464 * (r1006 col / rDen col % 65536))) + (1217904495032759575593574 * (r34 col / rDen col % 65536) + 1195547031800476093915926 * (r520 col / rDen col % 65536) + 1171262872672648193968801 * (r1016 col / rDen col % 65536))) + (1281065014206410684802166 * (r44 col / rDen col % 65536) + 1190586179518215552582266 * (r530 col / rDen col % 65536) + 1162847547125512981537807 * (r1026 col / rDen col % 65536))) + (1256385397513197003114432 * (r54 col / rDen col % 65536) + 1162076904228842484688429 * (r540 col / rDen col % 65536) + 1159937547522291931651264 * (r1036 col / rDen col % 65536))) + (1202845492912911452683168 * (r64 col / rDen col % 65536) + 1214669905915464687169408 * (r550 col / rDen col % 65536) + 1149707896048071633439660 * (r1046 col / rDen col % 65536))) + (1301828971312323666782284 * (r74 col / rDen col % 65536) + 1205494099507846262411194 * (r560 col / rDen col % 65536) + 1206117884261158840993630 * (r1056 col / rDen col % 65536))) + (1257977329992430937076028 * (r84 col / rDen col % 65536) + 1220380392180446908087285 * (r570 col / rDen col % 65536) + 1262602538058076566984844 * (r1066 col / rDen col % 65536))) + (1174159304543028918743843 * (r94 col / rDen col % 65536) + 1450427507748136783404718 * (r580 col / rDen col % 65536) + 1175161513920879326702650 * (r1076 col / rDen col % 65536))) + (1105225864592320979166221 * (r104 col / rDen col % 65536) + 988584540850394451836888 * (r590 col / rDen col % 65536) + 1294303648181583209474936 * (r1086 col / rDen col % 65536))) + (1277474142389313524712200 * (r114 col / rDen col % 65536) + 1129498955936758929366968 * (r600 col / rDen col % 65536) + 1190508053028738525250544 * (r1096 col / rDen col % 65536))) + (1223581440842179650239705 * (r124 col / rDen col % 65536) + 1257789880304375938314467 * (r610 col / rDen col % 65536) + 1254410541913983545443475 * (r1106 col / rDen col % 65536))) + (1230250154991412404328054 * (r134 col / rDen col % 65536) + 1193605913186009640586498 * (r620 col / rDen col % 65536) + 927399922872182418008227 * (r1116 col / rDen col % 65536))) + (1308909040309550267633236 * (r144 col / rDen col % 65536) + 1087241675513192201107426 * (r630 col / rDen col % 65536) + 1141904025569551755131176 * (r1126 col / rDen col % 65536))) + (1002452761907501559816944 * (r154 col / rDen col % 65536) + 1143678743505173897682980 * (r640 col / rDen col % 65536) + 1306582083504960731366384 * (r1136 col / rDen col % 65536))) + (1152524683492693565354170 * (r164 col / rDen col % 65536) + 1189384288474800252488920 * (r650 col / rDen col % 65536) + 1217946687763711336520060 * (r1146 col / rDen col % 65536))) + (1281316827845223679779952 * (r174 col / rDen col % 65536) + 1054940580970282919299786 * (r660 col / rDen col % 65536) + 1157199252889290868464736 * (r1156 col / rDen col % 65536))) + (1250918095548438235508144 * (r184 col / rDen col % 65536) + 1221257304949892020127716 * (r670 col / rDen col % 65536) + 1222067923055241538277056 * (r1166 col / rDen col % 65536))) + (1198752626136197803602364 * (r194 col / rDen col % 65536) + 1119894337553291262357276 * (r680 col / rDen col % 65536) + 1240504764863813039775376 * (r1176 col / rDen col % 65536))) + (1226943138613682123000122 * (r204 col / rDen col % 65536) + 1173546613986647498968720 * (r690 col / rDen col % 65536) + 1206244444740205635693472 * (r1186 col / rDen col % 65536))) + (1207878325521877564461048 * (r214 col / rDen col % 65536) + 1207912393539253324727762 * (r700 col / rDen col % 65536) + 1531095154799374828387824 * (r1196 col / rDen col % 65536))) + (1165769260100264065543735 * (r224 col / rDen col % 65536) + 1246556518223162960644294 * (r710 col / rDen col % 65536) + 1202764944104916504645498 * (r1206 col / rDen col % 65536))) + (1248366334451016058443238 * (r234 col / rDen col % 65536) + 1303062555373780719314398 * (r720 col / rDen col % 65536) + 1234812662413158026334725 * (r1216 col / rDen col % 65536))) + (1210973810731522834938266 * (r244 col / rDen col % 65536) + 1206842340777244804788230 * (r730 col / rDen col % 65536) + 1192835247737675463453191 * (r1226 col / rDen col % 65536))) + (1186277871496001757337878 * (r254 col / rDen col % 65536) + 1203212266504706301647227 * (r740 col / rDen col % 65536) + 1227962183050259423643538 * (r1236 col / rDen col % 65536))) + (1224866603618017608972538 * (r264 col / rDen col % 65536) + 1200374905819442731232656 * (r750 col / rDen col % 65536) + 1163864327011083106123936 * (r1246 col / rDen col % 65536))) + (1219474726700600878431228 * (r274 col / rDen col % 65536) + 1267575562990100246662580 * (r760 col / rDen col % 65536) + 1230494055066849698712339 * (r1256 col / rDen col % 65536))) + (1106196590496701746240354 * (r284 col / rDen col % 65536) + 957228876676359673843696 * (r770 col / rDen col % 65536) + 1315951825469592009026016 * (r1266 col / rDen col % 65536))) + (1207509702284134200584600 * (r294 col / rDen col % 65536) + 1210254589922088751901114 * (r780 col / rDen col % 65536) + 1208631610591497209168624 * (r1276 col / rDen col % 65536))) + (1198340001060500098566868 * (r304 col / rDen col % 65536) + 1156713249196329175426072 * (r790 col / rDen col % 65536) + 1255494485125275102746494 * (r1286 col / rDen col % 65536))) + (1223786470705925776442188 * (r314 col / rDen col % 65536) + 1183684298244120795123064 * (r800 col / rDen col % 65536) + 1150799134814630199441960 * (r1296 col / rDen col % 65536))) + (1232731750467827454963580 * (r324 col / rDen col % 65536) + 1120630990812636565776346 * (r810 col / rDen col % 65536) + 1197564318962309135610456 * (r1306 col / rDen col % 65536))) + (1152768165456525816079654 * (r334 col / rDen col % 65536) + 1303400325092822689261696 * (r820 col / rDen col % 65536) + 1173890881641990646356736 * (r1316 col / rDen col % 65536))) + (1043554241316976093392640 * (r344 col / rDen col % 65536) + 1184206864109434256561920 * (r830 col / rDen col % 65536) + 1220559610250454225175552 * (r1326 col / rDen col % 65536))) + (1218639729208039470939244 * (r354 col / rDen col % 65536) + 1216737323503445904729187 * (r840 col / rDen col % 65536) + 1269951533160775117683684 * (r1336 col / rDen col % 65536))) + (1278346606770011848192104 * (r364 col / rDen col % 65536) + 1072451909298993365743733 * (r850 col / rDen col % 65536) + 1143218000174329336851912 * (r1346 col / rDen col % 65536))) + (1157980946366672494465224 * (r374 col / rDen col % 65536) + 1241103899046604476445864 * (r860 col / rDen col % 65536) + 1189960785445905843214285 * (r1356 col / rDen col % 65536))) + (1124959638730034066903629 * (r384 col / rDen col % 65536) + 1101747079608833540352395 * (r870 col / rDen col % 65536) + 1529148213647508969662839 * (r1366 col / rDen col % 65536))) + (1288626801874185721470480 * (r394 col / rDen col % 65536) + 1306655077777092672541792 * (r880 col / rDen col % 65536) + 1664787216979702294445440 * (r1376 col / rDen col % 65536))) + (1170704271349724609927716 * (r404 col / rDen col % 65536) + 1162088701707896016357172 * (r890 col / rDen col % 65536) + 1263192664332817866363316 * (r1386 col / rDen col % 65536))) + (1057711682514455548523500 * (r414 col / rDen col % 65536) + 1321318507861949255240313 * (r900 col / rDen col % 65536) + 1163203785137971015360204 * (r1396 col / rDen col % 65536))) + (1194137090020128700704642 * (r424 col / rDen col % 65536) + 1203076964550869011134692 * (r910 col / rDen col % 65536) + 1334671199610736649313330 * (r1406 col / rDen col % 65536))) + (1106164684371186556932084 * (r434 col / rDen col % 65536) + 1276244152317494387979636 * (r920 col / rDen col % 65536) + 1161609165166418532887081 * (r1416 col / rDen col % 65536))) + (1247475010420746764941000 * (r444 col / rDen col % 65536) + 1194625571176160845531204 * (r930 col / rDen col % 65536) + 1158659371151564817167298 * (r1426 col / rDen col % 65536))) + (1157747067260138389548582 * (r454 col / rDen col % 65536) + 1306584691828677432246003 * (r940 col / rDen col % 65536) + 1087829488282102166056658 * (r1436 col / rDen col % 65536))) + (1236224397409972819228839 * (r464 col / rDen col % 65536) + 940191417400835287170410 * (r950 col / rDen col % 65536) + 1192534240816561386638598 * (r1446 col / rDen col % 65536))) + (1107318894583276403551012 * (r474 col / rDen col % 65536) + 1154626683743030182842520 * (r960 col / rDen col % 65536) + 1417938952353896134053472 * (r1456 col / rDen col % 65536))) + (1301132968682985746312236 * (r484 col / rDen col % 65536) + 1244950450199006914967440 * (r970 col / rDen col % 65536) + 1343943978728588310145216 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177516057907140450659765226 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_406 (col : Nat) : specialized406 col = jrNat 406 col := by
  rfl

def alphaSpecial406 (b : Nat) : Nat :=
  sumNat (fun j => (specialized406 (20*b+j) - if 406 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_406 (b : Nat) : alphaPart 406 b = alphaSpecial406 b := by
  unfold alphaPart alphaSpecial406
  simp only [specialized_correct_406]

theorem alpha_part_406_0 : alphaPart 406 0 = 6763358137366957239209389 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_1 : alphaPart 406 1 = 6687619072052607654163229 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_2 : alphaPart 406 2 = 5249240991192041978600802 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_3 : alphaPart 406 3 = 4113841370208791753033269 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_4 : alphaPart 406 4 = 5319125702431952566032786 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_5 : alphaPart 406 5 = 5735493461391813572844899 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_6 : alphaPart 406 6 = 5507064031896719286081261 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_7 : alphaPart 406 7 = 4505669760238149938516460 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_8 : alphaPart 406 8 = 5081542667387852540814353 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_9 : alphaPart 406 9 = 4641856141507666160887390 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_10 : alphaPart 406 10 = 5126727015548363096756213 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_11 : alphaPart 406 11 = 6455485126526813252839303 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_12 : alphaPart 406 12 = 7417578717440826693416533 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_13 : alphaPart 406 13 = 6351359206827743409417822 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_14 : alphaPart 406 14 = 5343474378455246670696571 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_15 : alphaPart 406 15 = 5457968055937697545795948 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_16 : alphaPart 406 16 = 5809655501050032003550528 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_17 : alphaPart 406 17 = 6188764699254228942165139 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_18 : alphaPart 406 18 = 6104666593708757195677771 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_19 : alphaPart 406 19 = 5773186416897119951546086 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_20 : alphaPart 406 20 = 3659568966420312603767641 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_21 : alphaPart 406 21 = 4740025648818683476171284 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_22 : alphaPart 406 22 = 4869872654853968068532913 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_23 : alphaPart 406 23 = 6064789363969038858242886 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_24 : alphaPart 406 24 = 6806155884848506497005588 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_25 : alphaPart 406 25 = 5209120957559678444264498 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_26 : alphaPart 406 26 = 4649783518328603372712279 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_27 : alphaPart 406 27 = 4758185934392557059961548 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_28 : alphaPart 406 28 = 6504772617047265033485728 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_29 : alphaPart 406 29 = 5298649857639612052256403 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_30 : alphaPart 406 30 = 4892382789656920481386198 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_31 : alphaPart 406 31 = 5444818764258627378423396 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_32 : alphaPart 406 32 = 6587073075510230875362241 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_33 : alphaPart 406 33 = 5798695309521404076804766 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_34 : alphaPart 406 34 = 5816553199124428620515247 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_35 : alphaPart 406 35 = 6864667115223614084515311 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_36 : alphaPart 406 36 = 6076651714661806814653848 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_37 : alphaPart 406 37 = 4705076536925203249171750 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_38 : alphaPart 406 38 = 6436757376419411124563217 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_39 : alphaPart 406 39 = 4967482189370100102159148 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_40 : alphaPart 406 40 = 6055254791177000077143713 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_41 : alphaPart 406 41 = 3568923461832316782663428 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_42 : alphaPart 406 42 = 3983667868831467764700547 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_43 : alphaPart 406 43 = 6191123660942458792694513 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_44 : alphaPart 406 44 = 4805388806061640691881934 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_45 : alphaPart 406 45 = 7061732057988095194888849 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_46 : alphaPart 406 46 = 5041328729530290066662562 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_47 : alphaPart 406 47 = 4318298151699236503573135 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_48 : alphaPart 406 48 = 5313342644538328131221556 := by
  rw [alpha_special_eq_406]
  decide +kernel
theorem alpha_part_406_49 : alphaPart 406 49 = 5329317437723093140888515 := by
  rw [alpha_special_eq_406]
  decide +kernel

def alphaValues406 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6763358137366957239209389 else (if b < 2 then 6687619072052607654163229 else 5249240991192041978600802)) else (if b < 4 then 4113841370208791753033269 else (if b < 5 then 5319125702431952566032786 else 5735493461391813572844899))) else (if b < 9 then (if b < 7 then 5507064031896719286081261 else (if b < 8 then 4505669760238149938516460 else 5081542667387852540814353)) else (if b < 10 then 4641856141507666160887390 else (if b < 11 then 5126727015548363096756213 else 6455485126526813252839303)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7417578717440826693416533 else (if b < 14 then 6351359206827743409417822 else 5343474378455246670696571)) else (if b < 16 then 5457968055937697545795948 else (if b < 17 then 5809655501050032003550528 else 6188764699254228942165139))) else (if b < 21 then (if b < 19 then 6104666593708757195677771 else (if b < 20 then 5773186416897119951546086 else 3659568966420312603767641)) else (if b < 23 then (if b < 22 then 4740025648818683476171284 else 4869872654853968068532913) else (if b < 24 then 6064789363969038858242886 else 6806155884848506497005588))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5209120957559678444264498 else (if b < 27 then 4649783518328603372712279 else 4758185934392557059961548)) else (if b < 29 then 6504772617047265033485728 else (if b < 30 then 5298649857639612052256403 else 4892382789656920481386198))) else (if b < 34 then (if b < 32 then 5444818764258627378423396 else (if b < 33 then 6587073075510230875362241 else 5798695309521404076804766)) else (if b < 35 then 5816553199124428620515247 else (if b < 36 then 6864667115223614084515311 else 6076651714661806814653848)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4705076536925203249171750 else (if b < 39 then 6436757376419411124563217 else 4967482189370100102159148)) else (if b < 41 then 6055254791177000077143713 else (if b < 42 then 3568923461832316782663428 else 3983667868831467764700547))) else (if b < 46 then (if b < 44 then 6191123660942458792694513 else (if b < 45 then 4805388806061640691881934 else 7061732057988095194888849)) else (if b < 48 then (if b < 47 then 5041328729530290066662562 else 4318298151699236503573135) else (if b < 49 then 5313342644538328131221556 else 5329317437723093140888515))))))

theorem alpha_row_406 : alphaRow 406 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 406 380000000000000000000000000 alphaValues406
  · intro b
    fin_cases b
    · exact alpha_part_406_0
    · exact alpha_part_406_1
    · exact alpha_part_406_2
    · exact alpha_part_406_3
    · exact alpha_part_406_4
    · exact alpha_part_406_5
    · exact alpha_part_406_6
    · exact alpha_part_406_7
    · exact alpha_part_406_8
    · exact alpha_part_406_9
    · exact alpha_part_406_10
    · exact alpha_part_406_11
    · exact alpha_part_406_12
    · exact alpha_part_406_13
    · exact alpha_part_406_14
    · exact alpha_part_406_15
    · exact alpha_part_406_16
    · exact alpha_part_406_17
    · exact alpha_part_406_18
    · exact alpha_part_406_19
    · exact alpha_part_406_20
    · exact alpha_part_406_21
    · exact alpha_part_406_22
    · exact alpha_part_406_23
    · exact alpha_part_406_24
    · exact alpha_part_406_25
    · exact alpha_part_406_26
    · exact alpha_part_406_27
    · exact alpha_part_406_28
    · exact alpha_part_406_29
    · exact alpha_part_406_30
    · exact alpha_part_406_31
    · exact alpha_part_406_32
    · exact alpha_part_406_33
    · exact alpha_part_406_34
    · exact alpha_part_406_35
    · exact alpha_part_406_36
    · exact alpha_part_406_37
    · exact alpha_part_406_38
    · exact alpha_part_406_39
    · exact alpha_part_406_40
    · exact alpha_part_406_41
    · exact alpha_part_406_42
    · exact alpha_part_406_43
    · exact alpha_part_406_44
    · exact alpha_part_406_45
    · exact alpha_part_406_46
    · exact alpha_part_406_47
    · exact alpha_part_406_48
    · exact alpha_part_406_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
