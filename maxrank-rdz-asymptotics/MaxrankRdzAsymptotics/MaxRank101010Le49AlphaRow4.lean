module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized4 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1366211595319986627451306 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r984 col / rDen col % 65536))) + (1431121960905100348186864 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r994 col / rDen col % 65536))) + (1231090789580623814707327 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1004 col / rDen col % 65536))) + (1231188364746832248333004 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1014 col / rDen col % 65536))) + (1285064749198670853995137 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1024 col / rDen col % 65536))) + (1243306078313851664477248 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1034 col / rDen col % 65536))) + (1309324564852523716669447 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1044 col / rDen col % 65536))) + (1100059426168880122030288 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1054 col / rDen col % 65536))) + (1019079570566303518856884 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1064 col / rDen col % 65536))) + (1196620470866714005526004 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1074 col / rDen col % 65536))) + (1325666037651470671546876 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1084 col / rDen col % 65536))) + (1206941225655055997118200 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1094 col / rDen col % 65536))) + (1236868668311598866193892 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1104 col / rDen col % 65536))) + (1109996741612676166089582 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1114 col / rDen col % 65536))) + (1232479280312482844946676 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1124 col / rDen col % 65536))) + (992970849742299669003344 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1134 col / rDen col % 65536))) + (1183713989133772645435816 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1144 col / rDen col % 65536))) + (1242542490918519774280672 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1154 col / rDen col % 65536))) + (1168047013579803019056336 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1164 col / rDen col % 65536))) + (1225683098440326741335044 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1174 col / rDen col % 65536))) + (1196999952190075414780834 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1184 col / rDen col % 65536))) + (1255177931698878500685016 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1194 col / rDen col % 65536))) + (1170357433242093008144852 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1204 col / rDen col % 65536))) + (1219833163654673640117123 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1214 col / rDen col % 65536))) + (1193800620024127486141446 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1224 col / rDen col % 65536))) + (1300471943081603618064646 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1234 col / rDen col % 65536))) + (1317148312813059956290810 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1244 col / rDen col % 65536))) + (1169321936511149798459086 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1254 col / rDen col % 65536))) + (1343372421556130324787934 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1264 col / rDen col % 65536))) + (1204317690760607524043824 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1274 col / rDen col % 65536))) + (1240513910268994331454646 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1284 col / rDen col % 65536))) + (1239467946790437049487470 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1294 col / rDen col % 65536))) + (1234801548712403614770320 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1304 col / rDen col % 65536))) + (1236794797561859117169754 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1314 col / rDen col % 65536))) + (1197787282973605971554080 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1324 col / rDen col % 65536))) + (1089217813012548952506292 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1334 col / rDen col % 65536))) + (1267399488679719201078376 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1344 col / rDen col % 65536))) + (1250886357399725526940032 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1354 col / rDen col % 65536))) + (1369248935266162216656397 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1364 col / rDen col % 65536))) + (1062531084069041253148384 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1374 col / rDen col % 65536))) + (1297597416841987203214226 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1384 col / rDen col % 65536))) + (1210268226408663201211372 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1394 col / rDen col % 65536))) + (1268776177254221827270086 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1404 col / rDen col % 65536))) + (1112043305502765191473524 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1414 col / rDen col % 65536))) + (1277301962596665804896302 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1424 col / rDen col % 65536))) + (1126430617507113876430364 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1434 col / rDen col % 65536))) + (1212248410255075903579405 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1444 col / rDen col % 65536))) + (1445208283526646053567668 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1454 col / rDen col % 65536))) + (1361454914589247521739056 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177322814567507899845776620 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_4 (col : Nat) : specialized4 col = jrNat 4 col := by
  rfl

def alphaSpecial4 (b : Nat) : Nat :=
  sumNat (fun j => (specialized4 (20*b+j) - if 4 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_4 (b : Nat) : alphaPart 4 b = alphaSpecial4 b := by
  unfold alphaPart alphaSpecial4
  simp only [specialized_correct_4]

theorem alpha_part_4_0 : alphaPart 4 0 = 4947687381020524683394315 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_1 : alphaPart 4 1 = 5091727816530420204257368 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_2 : alphaPart 4 2 = 4913283088654054474720776 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_3 : alphaPart 4 3 = 5113647718591096158262847 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_4 : alphaPart 4 4 = 4043322141955015440267505 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_5 : alphaPart 4 5 = 5089740990932081649199787 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_6 : alphaPart 4 6 = 5075827636311643451603012 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_7 : alphaPart 4 7 = 5237414104290900735417978 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_8 : alphaPart 4 8 = 5410253003403134505852144 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_9 : alphaPart 4 9 = 4759678528494855640338132 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_10 : alphaPart 4 10 = 5412062557217658923228485 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_11 : alphaPart 4 11 = 4548127907317406213718394 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_12 : alphaPart 4 12 = 4054134957375407379019159 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_13 : alphaPart 4 13 = 3400881947290776364340952 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_14 : alphaPart 4 14 = 5279242279138683311485824 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_15 : alphaPart 4 15 = 5152275935477968654763304 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_16 : alphaPart 4 16 = 4853922763780637364384964 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_17 : alphaPart 4 17 = 4472203336884741229085400 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_18 : alphaPart 4 18 = 4297367824382809575899278 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_19 : alphaPart 4 19 = 4652005175144735904220391 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_20 : alphaPart 4 20 = 5406550006479530957475832 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_21 : alphaPart 4 21 = 6269847027967779506546529 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_22 : alphaPart 4 22 = 5391341889855357264301627 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_23 : alphaPart 4 23 = 4613371185412530924384318 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_24 : alphaPart 4 24 = 5900581653411383585204083 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_25 : alphaPart 4 25 = 4549443741834717171734235 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_26 : alphaPart 4 26 = 6621800771780547316759022 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_27 : alphaPart 4 27 = 4099936643134252277423748 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_28 : alphaPart 4 28 = 4059114264479740306254635 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_29 : alphaPart 4 29 = 6779045760494706618263035 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_30 : alphaPart 4 30 = 5121632220800478926096759 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_31 : alphaPart 4 31 = 4531813294109653694248786 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_32 : alphaPart 4 32 = 5518379826076483149614116 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_33 : alphaPart 4 33 = 5380182187991563065008161 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_34 : alphaPart 4 34 = 4427022282220555449754769 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_35 : alphaPart 4 35 = 5476381159227711316046003 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_36 : alphaPart 4 36 = 4605189226511297056923359 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_37 : alphaPart 4 37 = 4167555202436551307014461 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_38 : alphaPart 4 38 = 3777428651486001356345724 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_39 : alphaPart 4 39 = 5362363029897705510459530 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_40 : alphaPart 4 40 = 4818983422984553999378442 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_41 : alphaPart 4 41 = 4125504820444410429630473 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_42 : alphaPart 4 42 = 5185102339993133505586632 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_43 : alphaPart 4 43 = 4382279570052100222325665 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_44 : alphaPart 4 44 = 4162403305573926688411474 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_45 : alphaPart 4 45 = 6366042298113073036783957 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_46 : alphaPart 4 46 = 3568487909113453526918369 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_47 : alphaPart 4 47 = 5159146139543115040750649 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_48 : alphaPart 4 48 = 4706764832221205680788381 := by
  rw [alpha_special_eq_4]
  decide +kernel
theorem alpha_part_4_49 : alphaPart 4 49 = 5946687337291577818959418 := by
  rw [alpha_special_eq_4]
  decide +kernel

def alphaValues4 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4947687381020524683394315 else (if b < 2 then 5091727816530420204257368 else 4913283088654054474720776)) else (if b < 4 then 5113647718591096158262847 else (if b < 5 then 4043322141955015440267505 else 5089740990932081649199787))) else (if b < 9 then (if b < 7 then 5075827636311643451603012 else (if b < 8 then 5237414104290900735417978 else 5410253003403134505852144)) else (if b < 10 then 4759678528494855640338132 else (if b < 11 then 5412062557217658923228485 else 4548127907317406213718394)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4054134957375407379019159 else (if b < 14 then 3400881947290776364340952 else 5279242279138683311485824)) else (if b < 16 then 5152275935477968654763304 else (if b < 17 then 4853922763780637364384964 else 4472203336884741229085400))) else (if b < 21 then (if b < 19 then 4297367824382809575899278 else (if b < 20 then 4652005175144735904220391 else 5406550006479530957475832)) else (if b < 23 then (if b < 22 then 6269847027967779506546529 else 5391341889855357264301627) else (if b < 24 then 4613371185412530924384318 else 5900581653411383585204083))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4549443741834717171734235 else (if b < 27 then 6621800771780547316759022 else 4099936643134252277423748)) else (if b < 29 then 4059114264479740306254635 else (if b < 30 then 6779045760494706618263035 else 5121632220800478926096759))) else (if b < 34 then (if b < 32 then 4531813294109653694248786 else (if b < 33 then 5518379826076483149614116 else 5380182187991563065008161)) else (if b < 35 then 4427022282220555449754769 else (if b < 36 then 5476381159227711316046003 else 4605189226511297056923359)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4167555202436551307014461 else (if b < 39 then 3777428651486001356345724 else 5362363029897705510459530)) else (if b < 41 then 4818983422984553999378442 else (if b < 42 then 4125504820444410429630473 else 5185102339993133505586632))) else (if b < 46 then (if b < 44 then 4382279570052100222325665 else (if b < 45 then 4162403305573926688411474 else 6366042298113073036783957)) else (if b < 48 then (if b < 47 then 3568487909113453526918369 else 5159146139543115040750649) else (if b < 49 then 4706764832221205680788381 else 5946687337291577818959418))))))

theorem alpha_row_4 : alphaRow 4 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 4 380000000000000000000000000 alphaValues4
  · intro b
    fin_cases b
    · exact alpha_part_4_0
    · exact alpha_part_4_1
    · exact alpha_part_4_2
    · exact alpha_part_4_3
    · exact alpha_part_4_4
    · exact alpha_part_4_5
    · exact alpha_part_4_6
    · exact alpha_part_4_7
    · exact alpha_part_4_8
    · exact alpha_part_4_9
    · exact alpha_part_4_10
    · exact alpha_part_4_11
    · exact alpha_part_4_12
    · exact alpha_part_4_13
    · exact alpha_part_4_14
    · exact alpha_part_4_15
    · exact alpha_part_4_16
    · exact alpha_part_4_17
    · exact alpha_part_4_18
    · exact alpha_part_4_19
    · exact alpha_part_4_20
    · exact alpha_part_4_21
    · exact alpha_part_4_22
    · exact alpha_part_4_23
    · exact alpha_part_4_24
    · exact alpha_part_4_25
    · exact alpha_part_4_26
    · exact alpha_part_4_27
    · exact alpha_part_4_28
    · exact alpha_part_4_29
    · exact alpha_part_4_30
    · exact alpha_part_4_31
    · exact alpha_part_4_32
    · exact alpha_part_4_33
    · exact alpha_part_4_34
    · exact alpha_part_4_35
    · exact alpha_part_4_36
    · exact alpha_part_4_37
    · exact alpha_part_4_38
    · exact alpha_part_4_39
    · exact alpha_part_4_40
    · exact alpha_part_4_41
    · exact alpha_part_4_42
    · exact alpha_part_4_43
    · exact alpha_part_4_44
    · exact alpha_part_4_45
    · exact alpha_part_4_46
    · exact alpha_part_4_47
    · exact alpha_part_4_48
    · exact alpha_part_4_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
