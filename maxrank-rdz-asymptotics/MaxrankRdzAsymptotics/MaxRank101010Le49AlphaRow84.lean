module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized84 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r498 col / rDen col % 65536) + 1265865021288830570256562 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r508 col / rDen col % 65536) + 1174799331435449950753216 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r518 col / rDen col % 65536) + 1166067406595464602533520 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r528 col / rDen col % 65536) + 860768893070879767709236 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r538 col / rDen col % 65536) + 1193773713932552859483776 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r548 col / rDen col % 65536) + 1241537322430003760787613 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r558 col / rDen col % 65536) + 1248597264496532339861381 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r568 col / rDen col % 65536) + 1165246614810360148057600 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r578 col / rDen col % 65536) + 1138061342430325877914372 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r588 col / rDen col % 65536) + 1128139912142356902502752 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r598 col / rDen col % 65536) + 1177420585769265912290098 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r608 col / rDen col % 65536) + 1115500719962694404207974 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r618 col / rDen col % 65536) + 1275987867150356068064599 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r628 col / rDen col % 65536) + 1181001886771518397955668 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r638 col / rDen col % 65536) + 1208834639031372971258260 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r648 col / rDen col % 65536) + 1187914829182127160941816 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r658 col / rDen col % 65536) + 1074633012286916211428696 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r668 col / rDen col % 65536) + 1039326178001656440793984 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r678 col / rDen col % 65536) + 1502351398231318225776298 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r688 col / rDen col % 65536) + 1207204888768418537732998 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r698 col / rDen col % 65536) + 1093231389145870232705767 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r708 col / rDen col % 65536) + 1247157718802845829150746 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r718 col / rDen col % 65536) + 1070666748401195908879369 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r728 col / rDen col % 65536) + 1190539554898794312593526 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r738 col / rDen col % 65536) + 1290278988420828787218944 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r748 col / rDen col % 65536) + 1227065270400489500286811 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r758 col / rDen col % 65536) + 1190859234923096080970080 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r768 col / rDen col % 65536) + 1212901277751033438112576 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r778 col / rDen col % 65536) + 1199512038105345156666772 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r788 col / rDen col % 65536) + 1379792905613192234309355 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r798 col / rDen col % 65536) + 1242679572852892599589366 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r808 col / rDen col % 65536) + 1252658617340624057011655 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r818 col / rDen col % 65536) + 1073455502921126258133786 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r828 col / rDen col % 65536) + 899569899896127612080482 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r838 col / rDen col % 65536) + 1196919761419212094203628 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r848 col / rDen col % 65536) + 1226212635765719526096648 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r858 col / rDen col % 65536) + 1235946299370674654800137 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r868 col / rDen col % 65536) + 875835604383996168476501 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r878 col / rDen col % 65536) + 1246468055683263722706229 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r888 col / rDen col % 65536) + 1265065693988690231081704 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r898 col / rDen col % 65536) + 1196018315332796459343736 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r908 col / rDen col % 65536) + 1111035709506377745357856 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r918 col / rDen col % 65536) + 1306480536649417787290870 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r928 col / rDen col % 65536) + 1181803799766386676231736 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r938 col / rDen col % 65536) + 1209783969994101409447651 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r948 col / rDen col % 65536) + 1153381160914078622169844 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r958 col / rDen col % 65536) + 1322498901621642505312176 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r968 col / rDen col % 65536) + 1216567573154476056113449 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r978 col / rDen col % 65536) + 1196983972048874051592701 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 176197279121280962236942746 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_84 (col : Nat) : specialized84 col = jrNat 84 col := by
  rfl

def alphaSpecial84 (b : Nat) : Nat :=
  sumNat (fun j => (specialized84 (20*b+j) - if 84 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_84 (b : Nat) : alphaPart 84 b = alphaSpecial84 b := by
  unfold alphaPart alphaSpecial84
  simp only [specialized_correct_84]

theorem alpha_part_84_0 : alphaPart 84 0 = 4536338633226837239075722 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_1 : alphaPart 84 1 = 5064858455348431463998343 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_2 : alphaPart 84 2 = 4512697867354179344092852 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_3 : alphaPart 84 3 = 4730053433715977778550391 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_4 : alphaPart 84 4 = 5705029093346315713901939 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_5 : alphaPart 84 5 = 6442609643874527122914612 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_6 : alphaPart 84 6 = 5479184266831057990165335 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_7 : alphaPart 84 7 = 6124498856861475315532273 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_8 : alphaPart 84 8 = 4502278222716641870786406 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_9 : alphaPart 84 9 = 6503193523949362926505770 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_10 : alphaPart 84 10 = 7109645408612216378721536 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_11 : alphaPart 84 11 = 5470777925213285308796274 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_12 : alphaPart 84 12 = 4363555614970325954006590 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_13 : alphaPart 84 13 = 5675492069465110455931029 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_14 : alphaPart 84 14 = 5428990044620477539493564 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_15 : alphaPart 84 15 = 4182430029804391079099908 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_16 : alphaPart 84 16 = 5032635980217708299954038 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_17 : alphaPart 84 17 = 5506778873403924898146598 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_18 : alphaPart 84 18 = 5952866444659703523040010 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_19 : alphaPart 84 19 = 4734536959695032095900283 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_20 : alphaPart 84 20 = 5545285229280312328722371 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_21 : alphaPart 84 21 = 3023836923093423991132138 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_22 : alphaPart 84 22 = 4002019723895681064611469 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_23 : alphaPart 84 23 = 4545783129475174128102336 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_24 : alphaPart 84 24 = 4546771386443754557285162 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_25 : alphaPart 84 25 = 5562491917290063183432444 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_26 : alphaPart 84 26 = 5158429764019828623035943 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_27 : alphaPart 84 27 = 5870237771866262363415501 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_28 : alphaPart 84 28 = 6638964132844071300844950 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_29 : alphaPart 84 29 = 6018459063972873425355021 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_30 : alphaPart 84 30 = 5661488990565461157450590 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_31 : alphaPart 84 31 = 4344202466593805813489010 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_32 : alphaPart 84 32 = 5422892784804791751527170 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_33 : alphaPart 84 33 = 3836455015971705024579148 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_34 : alphaPart 84 34 = 3850074538805274103152274 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_35 : alphaPart 84 35 = 6080281868448341574389374 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_36 : alphaPart 84 36 = 5832296720926483311305006 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_37 : alphaPart 84 37 = 5721859844259083196827584 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_38 : alphaPart 84 38 = 6237764163070505933544431 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_39 : alphaPart 84 39 = 4568153751145798334285005 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_40 : alphaPart 84 40 = 4140097479644891534777441 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_41 : alphaPart 84 41 = 5378482199686452744294684 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_42 : alphaPart 84 42 = 5389689367096456785659457 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_43 : alphaPart 84 43 = 5182701082759106338665338 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_44 : alphaPart 84 44 = 4708487381690169768153329 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_45 : alphaPart 84 45 = 4401042441080736020505492 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_46 : alphaPart 84 46 = 5601475731507156321406999 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_47 : alphaPart 84 47 = 5780945323647757553042836 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_48 : alphaPart 84 48 = 6485296400422899591103768 := by
  rw [alpha_special_eq_84]
  decide +kernel
theorem alpha_part_84_49 : alphaPart 84 49 = 5438855559663900968857911 := by
  rw [alpha_special_eq_84]
  decide +kernel

def alphaValues84 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4536338633226837239075722 else (if b < 2 then 5064858455348431463998343 else 4512697867354179344092852)) else (if b < 4 then 4730053433715977778550391 else (if b < 5 then 5705029093346315713901939 else 6442609643874527122914612))) else (if b < 9 then (if b < 7 then 5479184266831057990165335 else (if b < 8 then 6124498856861475315532273 else 4502278222716641870786406)) else (if b < 10 then 6503193523949362926505770 else (if b < 11 then 7109645408612216378721536 else 5470777925213285308796274)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4363555614970325954006590 else (if b < 14 then 5675492069465110455931029 else 5428990044620477539493564)) else (if b < 16 then 4182430029804391079099908 else (if b < 17 then 5032635980217708299954038 else 5506778873403924898146598))) else (if b < 21 then (if b < 19 then 5952866444659703523040010 else (if b < 20 then 4734536959695032095900283 else 5545285229280312328722371)) else (if b < 23 then (if b < 22 then 3023836923093423991132138 else 4002019723895681064611469) else (if b < 24 then 4545783129475174128102336 else 4546771386443754557285162))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5562491917290063183432444 else (if b < 27 then 5158429764019828623035943 else 5870237771866262363415501)) else (if b < 29 then 6638964132844071300844950 else (if b < 30 then 6018459063972873425355021 else 5661488990565461157450590))) else (if b < 34 then (if b < 32 then 4344202466593805813489010 else (if b < 33 then 5422892784804791751527170 else 3836455015971705024579148)) else (if b < 35 then 3850074538805274103152274 else (if b < 36 then 6080281868448341574389374 else 5832296720926483311305006)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5721859844259083196827584 else (if b < 39 then 6237764163070505933544431 else 4568153751145798334285005)) else (if b < 41 then 4140097479644891534777441 else (if b < 42 then 5378482199686452744294684 else 5389689367096456785659457))) else (if b < 46 then (if b < 44 then 5182701082759106338665338 else (if b < 45 then 4708487381690169768153329 else 4401042441080736020505492)) else (if b < 48 then (if b < 47 then 5601475731507156321406999 else 5780945323647757553042836) else (if b < 49 then 6485296400422899591103768 else 5438855559663900968857911))))))

theorem alpha_row_84 : alphaRow 84 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 84 380000000000000000000000000 alphaValues84
  · intro b
    fin_cases b
    · exact alpha_part_84_0
    · exact alpha_part_84_1
    · exact alpha_part_84_2
    · exact alpha_part_84_3
    · exact alpha_part_84_4
    · exact alpha_part_84_5
    · exact alpha_part_84_6
    · exact alpha_part_84_7
    · exact alpha_part_84_8
    · exact alpha_part_84_9
    · exact alpha_part_84_10
    · exact alpha_part_84_11
    · exact alpha_part_84_12
    · exact alpha_part_84_13
    · exact alpha_part_84_14
    · exact alpha_part_84_15
    · exact alpha_part_84_16
    · exact alpha_part_84_17
    · exact alpha_part_84_18
    · exact alpha_part_84_19
    · exact alpha_part_84_20
    · exact alpha_part_84_21
    · exact alpha_part_84_22
    · exact alpha_part_84_23
    · exact alpha_part_84_24
    · exact alpha_part_84_25
    · exact alpha_part_84_26
    · exact alpha_part_84_27
    · exact alpha_part_84_28
    · exact alpha_part_84_29
    · exact alpha_part_84_30
    · exact alpha_part_84_31
    · exact alpha_part_84_32
    · exact alpha_part_84_33
    · exact alpha_part_84_34
    · exact alpha_part_84_35
    · exact alpha_part_84_36
    · exact alpha_part_84_37
    · exact alpha_part_84_38
    · exact alpha_part_84_39
    · exact alpha_part_84_40
    · exact alpha_part_84_41
    · exact alpha_part_84_42
    · exact alpha_part_84_43
    · exact alpha_part_84_44
    · exact alpha_part_84_45
    · exact alpha_part_84_46
    · exact alpha_part_84_47
    · exact alpha_part_84_48
    · exact alpha_part_84_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
