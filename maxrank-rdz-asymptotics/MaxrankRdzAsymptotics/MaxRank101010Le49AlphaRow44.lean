module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized44 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1267986097549440550091878 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r494 col / rDen col % 65536) + 1262226335292722162299014 * (r984 col / rDen col % 65536))) + (1097389848414653340848916 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r504 col / rDen col % 65536) + 1252557395887459999789376 * (r994 col / rDen col % 65536))) + (1140763717006427825190925 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r514 col / rDen col % 65536) + 1268927469133745541487848 * (r1004 col / rDen col % 65536))) + (1168877817693015882943768 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r524 col / rDen col % 65536) + 1050198526639641346974892 * (r1014 col / rDen col % 65536))) + (1159362624791971309007305 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r534 col / rDen col % 65536) + 1280305193475991947289696 * (r1024 col / rDen col % 65536))) + (1309683361037909550457333 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r544 col / rDen col % 65536) + 1003822778708697139326979 * (r1034 col / rDen col % 65536))) + (1297250579983549644697118 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r554 col / rDen col % 65536) + 1141290414344608842670490 * (r1044 col / rDen col % 65536))) + (1049970136995589129772960 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r564 col / rDen col % 65536) + 1324407977710899307422592 * (r1054 col / rDen col % 65536))) + (1095436659581801122666456 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r574 col / rDen col % 65536) + 1115767037643474071568496 * (r1064 col / rDen col % 65536))) + (1190315928181453305755680 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r584 col / rDen col % 65536) + 1158931306714782703427008 * (r1074 col / rDen col % 65536))) + (1119277691406688922190796 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r594 col / rDen col % 65536) + 1223744066500520697496294 * (r1084 col / rDen col % 65536))) + (1197944722816322582313604 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r604 col / rDen col % 65536) + 1336959105088312500812842 * (r1094 col / rDen col % 65536))) + (1153866077158385325116572 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r614 col / rDen col % 65536) + 1314435582165078132311359 * (r1104 col / rDen col % 65536))) + (1187396713828870757316220 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r624 col / rDen col % 65536) + 1249583222967867291119368 * (r1114 col / rDen col % 65536))) + (1190386317017346198680551 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r634 col / rDen col % 65536) + 1208828073816983497638226 * (r1124 col / rDen col % 65536))) + (1221311335130828633885146 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r644 col / rDen col % 65536) + 1213743863751089545383976 * (r1134 col / rDen col % 65536))) + (1183932188503462050267616 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r654 col / rDen col % 65536) + 1242558826896616342176416 * (r1144 col / rDen col % 65536))) + (1135841105030720414249742 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r664 col / rDen col % 65536) + 1031056461727115485156480 * (r1154 col / rDen col % 65536))) + (1149202988176477876827866 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r674 col / rDen col % 65536) + 1382174442193365738655540 * (r1164 col / rDen col % 65536))) + (1094168918567932300416676 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r684 col / rDen col % 65536) + 1203119076888736954055176 * (r1174 col / rDen col % 65536))) + (1426740416379112010136106 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r694 col / rDen col % 65536) + 1545428292761945424799786 * (r1184 col / rDen col % 65536))) + (1185466127833514111974141 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r704 col / rDen col % 65536) + 1270876489971693657586846 * (r1194 col / rDen col % 65536))) + (1142981995771121873729508 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r714 col / rDen col % 65536) + 1148496945966647848583105 * (r1204 col / rDen col % 65536))) + (1206103162912147841783949 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r724 col / rDen col % 65536) + 1211169293453574246091586 * (r1214 col / rDen col % 65536))) + (1190729972409307500193440 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r734 col / rDen col % 65536) + 1178302588575756903052032 * (r1224 col / rDen col % 65536))) + (1294008573934652817406546 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r744 col / rDen col % 65536) + 1130057891757673590809278 * (r1234 col / rDen col % 65536))) + (1195717893080461829779558 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r754 col / rDen col % 65536) + 1215776063561878834568032 * (r1244 col / rDen col % 65536))) + (1318784575093345383033166 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r764 col / rDen col % 65536) + 1215148660098003725418726 * (r1254 col / rDen col % 65536))) + (1149389116818133367336443 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r774 col / rDen col % 65536) + 1212219207870131878198877 * (r1264 col / rDen col % 65536))) + (1001129856909750055779220 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r784 col / rDen col % 65536) + 919944554385072342567090 * (r1274 col / rDen col % 65536))) + (1061488883684885473918136 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r794 col / rDen col % 65536) + 1266758196438678981579524 * (r1284 col / rDen col % 65536))) + (1307380944608695724651854 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r804 col / rDen col % 65536) + 1018379067188735412451742 * (r1294 col / rDen col % 65536))) + (1346211766862538530169744 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r814 col / rDen col % 65536) + 1077606315729605188694696 * (r1304 col / rDen col % 65536))) + (1171163646554347020607198 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r824 col / rDen col % 65536) + 1103590994660542460454620 * (r1314 col / rDen col % 65536))) + (1211775559063447469503363 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r834 col / rDen col % 65536) + 1207702941449846627453387 * (r1324 col / rDen col % 65536))) + (1155038578514385849668485 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r844 col / rDen col % 65536) + 1222559693945902489352510 * (r1334 col / rDen col % 65536))) + (1131823385779437850179226 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r854 col / rDen col % 65536) + 1161275726822593112810894 * (r1344 col / rDen col % 65536))) + (1292652242586938000932352 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r864 col / rDen col % 65536) + 1001980809707596559267076 * (r1354 col / rDen col % 65536))) + (1238531954799366127154380 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r874 col / rDen col % 65536) + 1219035656396298767276740 * (r1364 col / rDen col % 65536))) + (1203477581011520796076972 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r884 col / rDen col % 65536) + 1213514149612151106730472 * (r1374 col / rDen col % 65536))) + (1241857469624094949963651 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r894 col / rDen col % 65536) + 1224948593542113469627531 * (r1384 col / rDen col % 65536))) + (1207877956258324480450967 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r904 col / rDen col % 65536) + 1181648930923769336911996 * (r1394 col / rDen col % 65536))) + (1173015756062568886898396 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r914 col / rDen col % 65536) + 1340153269345271901844540 * (r1404 col / rDen col % 65536))) + (1318569067685675011700620 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r924 col / rDen col % 65536) + 1239407060316496514717086 * (r1414 col / rDen col % 65536))) + (1150607642310683163309868 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r934 col / rDen col % 65536) + 1279975074260924796390892 * (r1424 col / rDen col % 65536))) + (1206518643852279787816128 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r944 col / rDen col % 65536) + 1205951814103911074338688 * (r1434 col / rDen col % 65536))) + (1180553383378485824227054 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r954 col / rDen col % 65536) + 1403872554783499437540456 * (r1444 col / rDen col % 65536))) + (1257997448161005524793403 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r964 col / rDen col % 65536) + 1167031621612720440862435 * (r1454 col / rDen col % 65536))) + (1207087223942989309135044 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r974 col / rDen col % 65536) + 1210706643323288696090601 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 176439220736513038260789288 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_44 (col : Nat) : specialized44 col = jrNat 44 col := by
  rfl

def alphaSpecial44 (b : Nat) : Nat :=
  sumNat (fun j => (specialized44 (20*b+j) - if 44 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_44 (b : Nat) : alphaPart 44 b = alphaSpecial44 b := by
  unfold alphaPart alphaSpecial44
  simp only [specialized_correct_44]

theorem alpha_part_44_0 : alphaPart 44 0 = 4175448260620146159188585 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_1 : alphaPart 44 1 = 5324146584877485307034345 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_2 : alphaPart 44 2 = 4407662433970015731912991 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_3 : alphaPart 44 3 = 5784265206556977295651257 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_4 : alphaPart 44 4 = 4527958286799988312971306 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_5 : alphaPart 44 5 = 4026311541943435140004125 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_6 : alphaPart 44 6 = 5602655930276246466785334 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_7 : alphaPart 44 7 = 5812437387391128881553251 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_8 : alphaPart 44 8 = 5870616318360258698098345 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_9 : alphaPart 44 9 = 5598589958213810546528577 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_10 : alphaPart 44 10 = 3941979387322937698345602 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_11 : alphaPart 44 11 = 6940795837039889866604202 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_12 : alphaPart 44 12 = 5638957262205667110943001 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_13 : alphaPart 44 13 = 5269029783042054207415664 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_14 : alphaPart 44 14 = 4116321194952491073857428 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_15 : alphaPart 44 15 = 4097361023408169319703758 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_16 : alphaPart 44 16 = 5601711438908514150902571 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_17 : alphaPart 44 17 = 5533361654403332010920387 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_18 : alphaPart 44 18 = 5220956157381048616135274 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_19 : alphaPart 44 19 = 4886204939600638792800998 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_20 : alphaPart 44 20 = 4899094050041946896406131 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_21 : alphaPart 44 21 = 4045076342333018092719815 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_22 : alphaPart 44 22 = 4795726730533633436279189 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_23 : alphaPart 44 23 = 4871514829729642315537764 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_24 : alphaPart 44 24 = 6063628440268152215099979 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_25 : alphaPart 44 25 = 5926297089377732564193092 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_26 : alphaPart 44 26 = 4586525351347859794499855 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_27 : alphaPart 44 27 = 8092385270243725278699306 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_28 : alphaPart 44 28 = 6448325726165064025571023 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_29 : alphaPart 44 29 = 4598829729146520752872122 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_30 : alphaPart 44 30 = 5771287502000238264236182 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_31 : alphaPart 44 31 = 4010584209331074370809573 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_32 : alphaPart 44 32 = 5745345236236930880617596 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_33 : alphaPart 44 33 = 3750148550881887876994626 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_34 : alphaPart 44 34 = 4892049217337530570496750 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_35 : alphaPart 44 35 = 6324731905243279179613503 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_36 : alphaPart 44 36 = 2955322800365508001108924 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_37 : alphaPart 44 37 = 4776110287285740599385377 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_38 : alphaPart 44 38 = 5671251521558367101315176 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_39 : alphaPart 44 39 = 5363132104157307269255468 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_40 : alphaPart 44 40 = 6377573717151705388384327 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_41 : alphaPart 44 41 = 5990869794146300850635062 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_42 : alphaPart 44 42 = 6595004320890130111354164 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_43 : alphaPart 44 43 = 3251778089311475856624853 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_44 : alphaPart 44 44 = 5556411307756690153229084 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_45 : alphaPart 44 45 = 5412062166280939363552056 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_46 : alphaPart 44 46 = 5100477061870625617550267 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_47 : alphaPart 44 47 = 4604804500926686292427064 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_48 : alphaPart 44 48 = 5574897682168720017893062 := by
  rw [alpha_special_eq_44]
  decide +kernel
theorem alpha_part_44_49 : alphaPart 44 49 = 5139583255155224058335310 := by
  rw [alpha_special_eq_44]
  decide +kernel

def alphaValues44 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4175448260620146159188585 else (if b < 2 then 5324146584877485307034345 else 4407662433970015731912991)) else (if b < 4 then 5784265206556977295651257 else (if b < 5 then 4527958286799988312971306 else 4026311541943435140004125))) else (if b < 9 then (if b < 7 then 5602655930276246466785334 else (if b < 8 then 5812437387391128881553251 else 5870616318360258698098345)) else (if b < 10 then 5598589958213810546528577 else (if b < 11 then 3941979387322937698345602 else 6940795837039889866604202)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5638957262205667110943001 else (if b < 14 then 5269029783042054207415664 else 4116321194952491073857428)) else (if b < 16 then 4097361023408169319703758 else (if b < 17 then 5601711438908514150902571 else 5533361654403332010920387))) else (if b < 21 then (if b < 19 then 5220956157381048616135274 else (if b < 20 then 4886204939600638792800998 else 4899094050041946896406131)) else (if b < 23 then (if b < 22 then 4045076342333018092719815 else 4795726730533633436279189) else (if b < 24 then 4871514829729642315537764 else 6063628440268152215099979))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5926297089377732564193092 else (if b < 27 then 4586525351347859794499855 else 8092385270243725278699306)) else (if b < 29 then 6448325726165064025571023 else (if b < 30 then 4598829729146520752872122 else 5771287502000238264236182))) else (if b < 34 then (if b < 32 then 4010584209331074370809573 else (if b < 33 then 5745345236236930880617596 else 3750148550881887876994626)) else (if b < 35 then 4892049217337530570496750 else (if b < 36 then 6324731905243279179613503 else 2955322800365508001108924)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4776110287285740599385377 else (if b < 39 then 5671251521558367101315176 else 5363132104157307269255468)) else (if b < 41 then 6377573717151705388384327 else (if b < 42 then 5990869794146300850635062 else 6595004320890130111354164))) else (if b < 46 then (if b < 44 then 3251778089311475856624853 else (if b < 45 then 5556411307756690153229084 else 5412062166280939363552056)) else (if b < 48 then (if b < 47 then 5100477061870625617550267 else 4604804500926686292427064) else (if b < 49 then 5574897682168720017893062 else 5139583255155224058335310))))))

theorem alpha_row_44 : alphaRow 44 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 44 380000000000000000000000000 alphaValues44
  · intro b
    fin_cases b
    · exact alpha_part_44_0
    · exact alpha_part_44_1
    · exact alpha_part_44_2
    · exact alpha_part_44_3
    · exact alpha_part_44_4
    · exact alpha_part_44_5
    · exact alpha_part_44_6
    · exact alpha_part_44_7
    · exact alpha_part_44_8
    · exact alpha_part_44_9
    · exact alpha_part_44_10
    · exact alpha_part_44_11
    · exact alpha_part_44_12
    · exact alpha_part_44_13
    · exact alpha_part_44_14
    · exact alpha_part_44_15
    · exact alpha_part_44_16
    · exact alpha_part_44_17
    · exact alpha_part_44_18
    · exact alpha_part_44_19
    · exact alpha_part_44_20
    · exact alpha_part_44_21
    · exact alpha_part_44_22
    · exact alpha_part_44_23
    · exact alpha_part_44_24
    · exact alpha_part_44_25
    · exact alpha_part_44_26
    · exact alpha_part_44_27
    · exact alpha_part_44_28
    · exact alpha_part_44_29
    · exact alpha_part_44_30
    · exact alpha_part_44_31
    · exact alpha_part_44_32
    · exact alpha_part_44_33
    · exact alpha_part_44_34
    · exact alpha_part_44_35
    · exact alpha_part_44_36
    · exact alpha_part_44_37
    · exact alpha_part_44_38
    · exact alpha_part_44_39
    · exact alpha_part_44_40
    · exact alpha_part_44_41
    · exact alpha_part_44_42
    · exact alpha_part_44_43
    · exact alpha_part_44_44
    · exact alpha_part_44_45
    · exact alpha_part_44_46
    · exact alpha_part_44_47
    · exact alpha_part_44_48
    · exact alpha_part_44_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
