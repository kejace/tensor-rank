module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized104 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1366211595319986627451306 * (r1 col / rDen col % 65536) + 1366677650523184241042560 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r984 col / rDen col % 65536))) + (1431121960905100348186864 * (r11 col / rDen col % 65536) + 1178759080013549730494736 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r994 col / rDen col % 65536))) + (1231090789580623814707327 * (r21 col / rDen col % 65536) + 1201532625368486440280395 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1004 col / rDen col % 65536))) + (1231188364746832248333004 * (r31 col / rDen col % 65536) + 1155604008199851625803100 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1014 col / rDen col % 65536))) + (1285064749198670853995137 * (r41 col / rDen col % 65536) + 1139716781175521091365462 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1024 col / rDen col % 65536))) + (1243306078313851664477248 * (r51 col / rDen col % 65536) + 1233628934706658974927127 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1034 col / rDen col % 65536))) + (1309324564852523716669447 * (r61 col / rDen col % 65536) + 1116662849844916738218469 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1044 col / rDen col % 65536))) + (1100059426168880122030288 * (r71 col / rDen col % 65536) + 1294367613325657552916736 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1054 col / rDen col % 65536))) + (1019079570566303518856884 * (r81 col / rDen col % 65536) + 1417665281363870676222520 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1064 col / rDen col % 65536))) + (1196620470866714005526004 * (r91 col / rDen col % 65536) + 1157208994278280024035364 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1074 col / rDen col % 65536))) + (1325666037651470671546876 * (r101 col / rDen col % 65536) + 1247223005802748548540256 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1084 col / rDen col % 65536))) + (1206941225655055997118200 * (r111 col / rDen col % 65536) + 1209464287961988258772056 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1094 col / rDen col % 65536))) + (1236868668311598866193892 * (r121 col / rDen col % 65536) + 1360269002137746347475244 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1104 col / rDen col % 65536))) + (1109996741612676166089582 * (r131 col / rDen col % 65536) + 1179835371040390069756836 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1114 col / rDen col % 65536))) + (1232479280312482844946676 * (r141 col / rDen col % 65536) + 1208436903680318558894776 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1124 col / rDen col % 65536))) + (992970849742299669003344 * (r151 col / rDen col % 65536) + 1324117016623645540209352 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1134 col / rDen col % 65536))) + (1183713989133772645435816 * (r161 col / rDen col % 65536) + 1137446955365641121266696 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1144 col / rDen col % 65536))) + (1242542490918519774280672 * (r171 col / rDen col % 65536) + 1094156762649044364461300 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1154 col / rDen col % 65536))) + (1168047013579803019056336 * (r181 col / rDen col % 65536) + 1144819278184756439585156 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1164 col / rDen col % 65536))) + (1225683098440326741335044 * (r191 col / rDen col % 65536) + 1332948853760459558566054 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1174 col / rDen col % 65536))) + (1196999952190075414780834 * (r201 col / rDen col % 65536) + 1202123644394651397595834 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1184 col / rDen col % 65536))) + (1255177931698878500685016 * (r211 col / rDen col % 65536) + 1193471031009098531040271 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1194 col / rDen col % 65536))) + (1170357433242093008144852 * (r221 col / rDen col % 65536) + 1463724311219251813344716 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1204 col / rDen col % 65536))) + (1219833163654673640117123 * (r231 col / rDen col % 65536) + 1216007215354902689500255 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1214 col / rDen col % 65536))) + (1193800620024127486141446 * (r241 col / rDen col % 65536) + 1274131225921123717776668 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1224 col / rDen col % 65536))) + (1300471943081603618064646 * (r251 col / rDen col % 65536) + 1300686801827278216348831 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1234 col / rDen col % 65536))) + (1317148312813059956290810 * (r261 col / rDen col % 65536) + 1262666748885117351506944 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1244 col / rDen col % 65536))) + (1169321936511149798459086 * (r271 col / rDen col % 65536) + 1238392487026301271831046 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1254 col / rDen col % 65536))) + (1343372421556130324787934 * (r281 col / rDen col % 65536) + 1190045507799006476589793 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1264 col / rDen col % 65536))) + (1204317690760607524043824 * (r291 col / rDen col % 65536) + 1210921672875319129483636 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1274 col / rDen col % 65536))) + (1240513910268994331454646 * (r301 col / rDen col % 65536) + 1378667957601400655238936 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1284 col / rDen col % 65536))) + (1239467946790437049487470 * (r311 col / rDen col % 65536) + 1247537007583605074213644 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1294 col / rDen col % 65536))) + (1234801548712403614770320 * (r321 col / rDen col % 65536) + 953331290016468029715356 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1304 col / rDen col % 65536))) + (1236794797561859117169754 * (r331 col / rDen col % 65536) + 1133494381770344128677022 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1314 col / rDen col % 65536))) + (1197787282973605971554080 * (r341 col / rDen col % 65536) + 1197383041338783716395705 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1324 col / rDen col % 65536))) + (1089217813012548952506292 * (r351 col / rDen col % 65536) + 1169942876442531369022972 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1334 col / rDen col % 65536))) + (1267399488679719201078376 * (r361 col / rDen col % 65536) + 1188884139309244479468451 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1344 col / rDen col % 65536))) + (1250886357399725526940032 * (r371 col / rDen col % 65536) + 1158935504350224823955200 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1354 col / rDen col % 65536))) + (1369248935266162216656397 * (r381 col / rDen col % 65536) + 1040100575072708221319606 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1364 col / rDen col % 65536))) + (1062531084069041253148384 * (r391 col / rDen col % 65536) + 1313598465910553302569688 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1374 col / rDen col % 65536))) + (1297597416841987203214226 * (r401 col / rDen col % 65536) + 1314367278627879911350041 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1384 col / rDen col % 65536))) + (1210268226408663201211372 * (r411 col / rDen col % 65536) + 1208151148998568320725102 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1394 col / rDen col % 65536))) + (1268776177254221827270086 * (r421 col / rDen col % 65536) + 1204033392398381246700606 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1404 col / rDen col % 65536))) + (1112043305502765191473524 * (r431 col / rDen col % 65536) + 1164736926104531818937804 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1414 col / rDen col % 65536))) + (1277301962596665804896302 * (r441 col / rDen col % 65536) + 1166309722862367294598387 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1424 col / rDen col % 65536))) + (1126430617507113876430364 * (r451 col / rDen col % 65536) + 1088582519972548219576266 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1434 col / rDen col % 65536))) + (1212248410255075903579405 * (r461 col / rDen col % 65536) + 1213992423470870376339286 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1444 col / rDen col % 65536))) + (1445208283526646053567668 * (r471 col / rDen col % 65536) + 1137466298396217491597923 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1454 col / rDen col % 65536))) + (1361454914589247521739056 * (r481 col / rDen col % 65536) + 1152684095207301368213100 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177979577350244765066200145 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_104 (col : Nat) : specialized104 col = jrNat 104 col := by
  rfl

def alphaSpecial104 (b : Nat) : Nat :=
  sumNat (fun j => (specialized104 (20*b+j) - if 104 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_104 (b : Nat) : alphaPart 104 b = alphaSpecial104 b := by
  unfold alphaPart alphaSpecial104
  simp only [specialized_correct_104]

theorem alpha_part_104_0 : alphaPart 104 0 = 4554615778621657334065456 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_1 : alphaPart 104 1 = 4728969398831536221808005 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_2 : alphaPart 104 2 = 6149516775423005138244159 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_3 : alphaPart 104 3 = 5492717613915972527731323 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_4 : alphaPart 104 4 = 4789909412273041223362422 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_5 : alphaPart 104 5 = 5612595808826761866036258 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_6 : alphaPart 104 6 = 4621626849408307612755690 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_7 : alphaPart 104 7 = 4638560881067825785304948 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_8 : alphaPart 104 8 = 5162582286780775317576457 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_9 : alphaPart 104 9 = 6106348214524567626064925 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_10 : alphaPart 104 10 = 4695103056392120516638682 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_11 : alphaPart 104 11 = 7928467063612226430709077 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_12 : alphaPart 104 12 = 5932166681387686486971731 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_13 : alphaPart 104 13 = 5514970766529200688809726 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_14 : alphaPart 104 14 = 4986806777909554128174399 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_15 : alphaPart 104 15 = 6495919021767470249742647 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_16 : alphaPart 104 16 = 3764430502056487072487995 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_17 : alphaPart 104 17 = 5411507882132512470546076 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_18 : alphaPart 104 18 = 5235828552941467255794608 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_19 : alphaPart 104 19 = 5011973727950227202006100 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_20 : alphaPart 104 20 = 5289393634071736516161241 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_21 : alphaPart 104 21 = 5779410841860261530819876 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_22 : alphaPart 104 22 = 4834141914934405502451343 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_23 : alphaPart 104 23 = 6317356019233193778775735 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_24 : alphaPart 104 24 = 4859457383304678736544397 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_25 : alphaPart 104 25 = 6356029199063925640125336 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_26 : alphaPart 104 26 = 5397484712985904874570549 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_27 : alphaPart 104 27 = 4741592180398428681325604 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_28 : alphaPart 104 28 = 4348002617876046115406004 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_29 : alphaPart 104 29 = 4528218725710099193880559 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_30 : alphaPart 104 30 = 6771161380269318492562988 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_31 : alphaPart 104 31 = 4996057223687162024279627 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_32 : alphaPart 104 32 = 5854889602033907293930568 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_33 : alphaPart 104 33 = 5775667011212534930013215 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_34 : alphaPart 104 34 = 6465401519676012066946286 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_35 : alphaPart 104 35 = 4423802835949842577671167 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_36 : alphaPart 104 36 = 7101113174235804128331467 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_37 : alphaPart 104 37 = 5652985880576853592781104 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_38 : alphaPart 104 38 = 6615291092300638116552161 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_39 : alphaPart 104 39 = 3538326313617515613217418 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_40 : alphaPart 104 40 = 3768271305545969941735576 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_41 : alphaPart 104 41 = 4688359282875589462061110 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_42 : alphaPart 104 42 = 5078442412296686113466465 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_43 : alphaPart 104 43 = 5735751586009019339044530 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_44 : alphaPart 104 44 = 4714614242064390979195314 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_45 : alphaPart 104 45 = 5465512001716079422873753 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_46 : alphaPart 104 46 = 5598711359347226111045796 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_47 : alphaPart 104 47 = 6768439234079648148815594 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_48 : alphaPart 104 48 = 5937196107026650713649847 := by
  rw [alpha_special_eq_104]
  decide +kernel
theorem alpha_part_104_49 : alphaPart 104 49 = 5172260815586347815921745 := by
  rw [alpha_special_eq_104]
  decide +kernel

def alphaValues104 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4554615778621657334065456 else (if b < 2 then 4728969398831536221808005 else 6149516775423005138244159)) else (if b < 4 then 5492717613915972527731323 else (if b < 5 then 4789909412273041223362422 else 5612595808826761866036258))) else (if b < 9 then (if b < 7 then 4621626849408307612755690 else (if b < 8 then 4638560881067825785304948 else 5162582286780775317576457)) else (if b < 10 then 6106348214524567626064925 else (if b < 11 then 4695103056392120516638682 else 7928467063612226430709077)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5932166681387686486971731 else (if b < 14 then 5514970766529200688809726 else 4986806777909554128174399)) else (if b < 16 then 6495919021767470249742647 else (if b < 17 then 3764430502056487072487995 else 5411507882132512470546076))) else (if b < 21 then (if b < 19 then 5235828552941467255794608 else (if b < 20 then 5011973727950227202006100 else 5289393634071736516161241)) else (if b < 23 then (if b < 22 then 5779410841860261530819876 else 4834141914934405502451343) else (if b < 24 then 6317356019233193778775735 else 4859457383304678736544397))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6356029199063925640125336 else (if b < 27 then 5397484712985904874570549 else 4741592180398428681325604)) else (if b < 29 then 4348002617876046115406004 else (if b < 30 then 4528218725710099193880559 else 6771161380269318492562988))) else (if b < 34 then (if b < 32 then 4996057223687162024279627 else (if b < 33 then 5854889602033907293930568 else 5775667011212534930013215)) else (if b < 35 then 6465401519676012066946286 else (if b < 36 then 4423802835949842577671167 else 7101113174235804128331467)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5652985880576853592781104 else (if b < 39 then 6615291092300638116552161 else 3538326313617515613217418)) else (if b < 41 then 3768271305545969941735576 else (if b < 42 then 4688359282875589462061110 else 5078442412296686113466465))) else (if b < 46 then (if b < 44 then 5735751586009019339044530 else (if b < 45 then 4714614242064390979195314 else 5465512001716079422873753)) else (if b < 48 then (if b < 47 then 5598711359347226111045796 else 6768439234079648148815594) else (if b < 49 then 5937196107026650713649847 else 5172260815586347815921745))))))

theorem alpha_row_104 : alphaRow 104 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 104 380000000000000000000000000 alphaValues104
  · intro b
    fin_cases b
    · exact alpha_part_104_0
    · exact alpha_part_104_1
    · exact alpha_part_104_2
    · exact alpha_part_104_3
    · exact alpha_part_104_4
    · exact alpha_part_104_5
    · exact alpha_part_104_6
    · exact alpha_part_104_7
    · exact alpha_part_104_8
    · exact alpha_part_104_9
    · exact alpha_part_104_10
    · exact alpha_part_104_11
    · exact alpha_part_104_12
    · exact alpha_part_104_13
    · exact alpha_part_104_14
    · exact alpha_part_104_15
    · exact alpha_part_104_16
    · exact alpha_part_104_17
    · exact alpha_part_104_18
    · exact alpha_part_104_19
    · exact alpha_part_104_20
    · exact alpha_part_104_21
    · exact alpha_part_104_22
    · exact alpha_part_104_23
    · exact alpha_part_104_24
    · exact alpha_part_104_25
    · exact alpha_part_104_26
    · exact alpha_part_104_27
    · exact alpha_part_104_28
    · exact alpha_part_104_29
    · exact alpha_part_104_30
    · exact alpha_part_104_31
    · exact alpha_part_104_32
    · exact alpha_part_104_33
    · exact alpha_part_104_34
    · exact alpha_part_104_35
    · exact alpha_part_104_36
    · exact alpha_part_104_37
    · exact alpha_part_104_38
    · exact alpha_part_104_39
    · exact alpha_part_104_40
    · exact alpha_part_104_41
    · exact alpha_part_104_42
    · exact alpha_part_104_43
    · exact alpha_part_104_44
    · exact alpha_part_104_45
    · exact alpha_part_104_46
    · exact alpha_part_104_47
    · exact alpha_part_104_48
    · exact alpha_part_104_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
