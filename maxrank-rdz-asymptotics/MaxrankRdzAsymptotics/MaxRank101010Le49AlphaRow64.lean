module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized64 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178352471127824105038232240 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_64 (col : Nat) : specialized64 col = jrNat 64 col := by
  rfl

def alphaSpecial64 (b : Nat) : Nat :=
  sumNat (fun j => (specialized64 (20*b+j) - if 64 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_64 (b : Nat) : alphaPart 64 b = alphaSpecial64 b := by
  unfold alphaPart alphaSpecial64
  simp only [specialized_correct_64]

theorem alpha_part_64_0 : alphaPart 64 0 = 4035823032333416070040607 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_1 : alphaPart 64 1 = 4021297532911301547223632 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_2 : alphaPart 64 2 = 5248274088000594373364671 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_3 : alphaPart 64 3 = 4696112075396559554549882 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_4 : alphaPart 64 4 = 6448794039426544737109144 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_5 : alphaPart 64 5 = 5933793056405936902731562 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_6 : alphaPart 64 6 = 4704184824615316923820474 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_7 : alphaPart 64 7 = 5086633975226097905787671 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_8 : alphaPart 64 8 = 5321220819844553631769428 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_9 : alphaPart 64 9 = 4628879690466749900567113 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_10 : alphaPart 64 10 = 4962013979446197490563930 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_11 : alphaPart 64 11 = 4927400800954593053670308 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_12 : alphaPart 64 12 = 4084245923159017961289447 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_13 : alphaPart 64 13 = 4571383153637283683566519 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_14 : alphaPart 64 14 = 5569763250723297339982408 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_15 : alphaPart 64 15 = 5437551624698007944214947 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_16 : alphaPart 64 16 = 5484291396935684792760295 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_17 : alphaPart 64 17 = 5472160070065723068625866 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_18 : alphaPart 64 18 = 5552034311247528297439651 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_19 : alphaPart 64 19 = 5495232612714337651362974 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_20 : alphaPart 64 20 = 4788865373600389679372715 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_21 : alphaPart 64 21 = 6258026113582564472864187 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_22 : alphaPart 64 22 = 4921299850011796798566456 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_23 : alphaPart 64 23 = 5475172110012225128535249 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_24 : alphaPart 64 24 = 4950102960178628568599653 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_25 : alphaPart 64 25 = 5601289934867437080461940 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_26 : alphaPart 64 26 = 4329185393051891127063218 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_27 : alphaPart 64 27 = 4404404102612003339709622 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_28 : alphaPart 64 28 = 3797789791335538796107022 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_29 : alphaPart 64 29 = 5491904864144585602797508 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_30 : alphaPart 64 30 = 4173039731421860407880800 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_31 : alphaPart 64 31 = 3474057618946510677591301 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_32 : alphaPart 64 32 = 4841605873580564032661165 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_33 : alphaPart 64 33 = 5398990975433543371793945 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_34 : alphaPart 64 34 = 4610366364121165670460385 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_35 : alphaPart 64 35 = 4055568438446410510530095 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_36 : alphaPart 64 36 = 4972515472500026139415761 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_37 : alphaPart 64 37 = 5728826907155622917023535 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_38 : alphaPart 64 38 = 5235342954023284461427916 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_39 : alphaPart 64 39 = 4902627768188016416898056 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_40 : alphaPart 64 40 = 5439643122404619759601964 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_41 : alphaPart 64 41 = 6306874130123515691975693 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_42 : alphaPart 64 42 = 4329178319606344064587550 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_43 : alphaPart 64 43 = 5000767295125067465655235 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_44 : alphaPart 64 44 = 5510155935905178003496696 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_45 : alphaPart 64 45 = 6790605154994085270304984 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_46 : alphaPart 64 46 = 4855663473940404434345982 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_47 : alphaPart 64 47 = 4807092797939739124695866 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_48 : alphaPart 64 48 = 4440002164239126344842671 := by
  rw [alpha_special_eq_64]
  decide +kernel
theorem alpha_part_64_49 : alphaPart 64 49 = 4466775038631909981452997 := by
  rw [alpha_special_eq_64]
  decide +kernel

def alphaValues64 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4035823032333416070040607 else (if b < 2 then 4021297532911301547223632 else 5248274088000594373364671)) else (if b < 4 then 4696112075396559554549882 else (if b < 5 then 6448794039426544737109144 else 5933793056405936902731562))) else (if b < 9 then (if b < 7 then 4704184824615316923820474 else (if b < 8 then 5086633975226097905787671 else 5321220819844553631769428)) else (if b < 10 then 4628879690466749900567113 else (if b < 11 then 4962013979446197490563930 else 4927400800954593053670308)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4084245923159017961289447 else (if b < 14 then 4571383153637283683566519 else 5569763250723297339982408)) else (if b < 16 then 5437551624698007944214947 else (if b < 17 then 5484291396935684792760295 else 5472160070065723068625866))) else (if b < 21 then (if b < 19 then 5552034311247528297439651 else (if b < 20 then 5495232612714337651362974 else 4788865373600389679372715)) else (if b < 23 then (if b < 22 then 6258026113582564472864187 else 4921299850011796798566456) else (if b < 24 then 5475172110012225128535249 else 4950102960178628568599653))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5601289934867437080461940 else (if b < 27 then 4329185393051891127063218 else 4404404102612003339709622)) else (if b < 29 then 3797789791335538796107022 else (if b < 30 then 5491904864144585602797508 else 4173039731421860407880800))) else (if b < 34 then (if b < 32 then 3474057618946510677591301 else (if b < 33 then 4841605873580564032661165 else 5398990975433543371793945)) else (if b < 35 then 4610366364121165670460385 else (if b < 36 then 4055568438446410510530095 else 4972515472500026139415761)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5728826907155622917023535 else (if b < 39 then 5235342954023284461427916 else 4902627768188016416898056)) else (if b < 41 then 5439643122404619759601964 else (if b < 42 then 6306874130123515691975693 else 4329178319606344064587550))) else (if b < 46 then (if b < 44 then 5000767295125067465655235 else (if b < 45 then 5510155935905178003496696 else 6790605154994085270304984)) else (if b < 48 then (if b < 47 then 4855663473940404434345982 else 4807092797939739124695866) else (if b < 49 then 4440002164239126344842671 else 4466775038631909981452997))))))

theorem alpha_row_64 : alphaRow 64 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 64 380000000000000000000000000 alphaValues64
  · intro b
    fin_cases b
    · exact alpha_part_64_0
    · exact alpha_part_64_1
    · exact alpha_part_64_2
    · exact alpha_part_64_3
    · exact alpha_part_64_4
    · exact alpha_part_64_5
    · exact alpha_part_64_6
    · exact alpha_part_64_7
    · exact alpha_part_64_8
    · exact alpha_part_64_9
    · exact alpha_part_64_10
    · exact alpha_part_64_11
    · exact alpha_part_64_12
    · exact alpha_part_64_13
    · exact alpha_part_64_14
    · exact alpha_part_64_15
    · exact alpha_part_64_16
    · exact alpha_part_64_17
    · exact alpha_part_64_18
    · exact alpha_part_64_19
    · exact alpha_part_64_20
    · exact alpha_part_64_21
    · exact alpha_part_64_22
    · exact alpha_part_64_23
    · exact alpha_part_64_24
    · exact alpha_part_64_25
    · exact alpha_part_64_26
    · exact alpha_part_64_27
    · exact alpha_part_64_28
    · exact alpha_part_64_29
    · exact alpha_part_64_30
    · exact alpha_part_64_31
    · exact alpha_part_64_32
    · exact alpha_part_64_33
    · exact alpha_part_64_34
    · exact alpha_part_64_35
    · exact alpha_part_64_36
    · exact alpha_part_64_37
    · exact alpha_part_64_38
    · exact alpha_part_64_39
    · exact alpha_part_64_40
    · exact alpha_part_64_41
    · exact alpha_part_64_42
    · exact alpha_part_64_43
    · exact alpha_part_64_44
    · exact alpha_part_64_45
    · exact alpha_part_64_46
    · exact alpha_part_64_47
    · exact alpha_part_64_48
    · exact alpha_part_64_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
