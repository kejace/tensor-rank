module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized564 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r5 col / rDen col % 65536) + 1292057141140389844277740 * (r496 col / rDen col % 65536) + 1088656703358639345711496 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r15 col / rDen col % 65536) + 1271023110552870114273800 * (r506 col / rDen col % 65536) + 1205121258516750967548494 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r25 col / rDen col % 65536) + 1263791506393684886299243 * (r516 col / rDen col % 65536) + 1285999293630731198049395 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r35 col / rDen col % 65536) + 1193468028998740207737988 * (r526 col / rDen col % 65536) + 1174505909679991356386215 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r45 col / rDen col % 65536) + 1181098914655859396584843 * (r536 col / rDen col % 65536) + 1256170081467899869146049 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r55 col / rDen col % 65536) + 1127208309967544496907396 * (r546 col / rDen col % 65536) + 1014305510219701906641856 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r65 col / rDen col % 65536) + 1329891716928466563337713 * (r556 col / rDen col % 65536) + 1281001336625697511485663 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r75 col / rDen col % 65536) + 1451604279859038978622976 * (r566 col / rDen col % 65536) + 1154812814150858654274176 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r85 col / rDen col % 65536) + 1309478615912796869143624 * (r576 col / rDen col % 65536) + 1325926492396140089555536 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r95 col / rDen col % 65536) + 1213012589685896420512156 * (r586 col / rDen col % 65536) + 1211121559948143775105111 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r105 col / rDen col % 65536) + 1332644923699389889542976 * (r596 col / rDen col % 65536) + 1288530292386103737993616 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r115 col / rDen col % 65536) + 1202120331953074200545482 * (r606 col / rDen col % 65536) + 1284577289629706188481674 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r125 col / rDen col % 65536) + 1190093020081321408440292 * (r616 col / rDen col % 65536) + 1191210361565064967275055 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r135 col / rDen col % 65536) + 1160757868052837198408462 * (r626 col / rDen col % 65536) + 1334322409667851807691354 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r145 col / rDen col % 65536) + 1224813712778085433267651 * (r636 col / rDen col % 65536) + 1220639699086308107221052 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r155 col / rDen col % 65536) + 1485310824009421728399024 * (r646 col / rDen col % 65536) + 806846502425077116265792 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r165 col / rDen col % 65536) + 1279464770116304440196416 * (r656 col / rDen col % 65536) + 1358138579787127548319720 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r175 col / rDen col % 65536) + 1225887269525882993021944 * (r666 col / rDen col % 65536) + 1235107428446232974898904 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r185 col / rDen col % 65536) + 1265770915927439606051721 * (r676 col / rDen col % 65536) + 1144943800546564678808824 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r195 col / rDen col % 65536) + 1198415051868123919410802 * (r686 col / rDen col % 65536) + 1191176588234908260533244 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r205 col / rDen col % 65536) + 1206150256986165445029610 * (r696 col / rDen col % 65536) + 1208915572932990253177474 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r215 col / rDen col % 65536) + 1234892301420333597815011 * (r706 col / rDen col % 65536) + 1079460527578989943516186 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r225 col / rDen col % 65536) + 1265451343019985058420040 * (r716 col / rDen col % 65536) + 1228331834009247081198682 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r235 col / rDen col % 65536) + 1188485805816715290118554 * (r726 col / rDen col % 65536) + 1155394030167880203983728 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r245 col / rDen col % 65536) + 1162306658618063322717896 * (r736 col / rDen col % 65536) + 1177121890297859176112156 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r255 col / rDen col % 65536) + 1413738258669726280912471 * (r746 col / rDen col % 65536) + 1244111444925711578833873 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r265 col / rDen col % 65536) + 1208199100674722427860287 * (r756 col / rDen col % 65536) + 1208935473204892226147728 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r275 col / rDen col % 65536) + 1020657800094570896061436 * (r766 col / rDen col % 65536) + 1197299747127008923570636 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r285 col / rDen col % 65536) + 1388786094478805113190995 * (r776 col / rDen col % 65536) + 1322011071574748151877341 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r295 col / rDen col % 65536) + 1251138558015791779049692 * (r786 col / rDen col % 65536) + 1199883437756503237105708 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r305 col / rDen col % 65536) + 1214186558805544455034846 * (r796 col / rDen col % 65536) + 1216789867881547920714532 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r315 col / rDen col % 65536) + 1118281379834369792235487 * (r806 col / rDen col % 65536) + 981651047022959463068422 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r325 col / rDen col % 65536) + 1138636835482341903702108 * (r816 col / rDen col % 65536) + 1229288025525807127024742 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r335 col / rDen col % 65536) + 1190448115374237142516732 * (r826 col / rDen col % 65536) + 1185165461410078317033812 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r345 col / rDen col % 65536) + 1223060010984613574867158 * (r836 col / rDen col % 65536) + 1356809592323552430721524 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r355 col / rDen col % 65536) + 1058475395158127950878721 * (r846 col / rDen col % 65536) + 1221038769398088253919881 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r365 col / rDen col % 65536) + 1222379979489872166373726 * (r856 col / rDen col % 65536) + 1205373211076689630623748 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r375 col / rDen col % 65536) + 1266086481915532102973568 * (r866 col / rDen col % 65536) + 1236360830549463586131502 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r385 col / rDen col % 65536) + 1256300682167115410514318 * (r876 col / rDen col % 65536) + 1125356136292215696609378 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r395 col / rDen col % 65536) + 1169474218627290895396300 * (r886 col / rDen col % 65536) + 1107594840637461617227726 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r405 col / rDen col % 65536) + 1081980855518988371071601 * (r896 col / rDen col % 65536) + 1146729490306995318960581 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r415 col / rDen col % 65536) + 1210125668920233783814287 * (r906 col / rDen col % 65536) + 1126278728073764445562937 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r425 col / rDen col % 65536) + 1240303539687543500790476 * (r916 col / rDen col % 65536) + 1105853417141056266092416 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r435 col / rDen col % 65536) + 1018911406943240399241012 * (r926 col / rDen col % 65536) + 1402860681522568720529183 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r445 col / rDen col % 65536) + 1209210049693475666784724 * (r936 col / rDen col % 65536) + 1208514621075113095079212 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r455 col / rDen col % 65536) + 1212980792643350860758894 * (r946 col / rDen col % 65536) + 1209217009209172420121544 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r465 col / rDen col % 65536) + 1214424071277215595287665 * (r956 col / rDen col % 65536) + 1214389766102060781789148 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r475 col / rDen col % 65536) + 1083533209582645251451661 * (r966 col / rDen col % 65536) + 1125890240581299981754221 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r485 col / rDen col % 65536) + 1028660944313997817885752 * (r976 col / rDen col % 65536) + 742286053960587572875770 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178241487185753050013877593 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_564 (col : Nat) : specialized564 col = jrNat 564 col := by
  rfl

def alphaSpecial564 (b : Nat) : Nat :=
  sumNat (fun j => (specialized564 (20*b+j) - if 564 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_564 (b : Nat) : alphaPart 564 b = alphaSpecial564 b := by
  unfold alphaPart alphaSpecial564
  simp only [specialized_correct_564]

theorem alpha_part_564_0 : alphaPart 564 0 = 4867705351929823225745286 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_1 : alphaPart 564 1 = 8218059371001708577374918 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_2 : alphaPart 564 2 = 7366940959011334131083641 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_3 : alphaPart 564 3 = 4025385554859211525199564 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_4 : alphaPart 564 4 = 5705475581852188347262261 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_5 : alphaPart 564 5 = 4847352399521025846504819 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_6 : alphaPart 564 6 = 5794922537495062975283656 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_7 : alphaPart 564 7 = 7573388102211797713228121 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_8 : alphaPart 564 8 = 6372281873534232634689747 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_9 : alphaPart 564 9 = 5592271721187268487402223 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_10 : alphaPart 564 10 = 8051333353442907934009518 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_11 : alphaPart 564 11 = 6356560179589669222291450 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_12 : alphaPart 564 12 = 4705346061574013997679519 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_13 : alphaPart 564 13 = 5315279931908141677108242 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_14 : alphaPart 564 14 = 6897951914449004261259421 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_15 : alphaPart 564 15 = 4732120629139323654325576 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_16 : alphaPart 564 16 = 7142976999157401046289746 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_17 : alphaPart 564 17 = 6709420628207062685855819 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_18 : alphaPart 564 18 = 6504615592384930270681026 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_19 : alphaPart 564 19 = 5220590736126300024621789 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_20 : alphaPart 564 20 = 4810902412242214704447534 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_21 : alphaPart 564 21 = 7250622710556060505803199 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_22 : alphaPart 564 22 = 5273255914098616134043288 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_23 : alphaPart 564 23 = 6420795823739899084757117 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_24 : alphaPart 564 24 = 4883744610709151401897707 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_25 : alphaPart 564 25 = 8689896678237588573887473 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_26 : alphaPart 564 26 = 5399707287125975823447408 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_27 : alphaPart 564 27 = 8107715697100081674259905 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_28 : alphaPart 564 28 = 8293474027053439372570376 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_29 : alphaPart 564 29 = 6792411265432890171112943 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_30 : alphaPart 564 30 = 8161468707283775005965752 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_31 : alphaPart 564 31 = 3923343070363083826163752 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_32 : alphaPart 564 32 = 5265788875749949296347613 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_33 : alphaPart 564 33 = 5479928800537514081895129 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_34 : alphaPart 564 34 = 6979664035227711952209290 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_35 : alphaPart 564 35 = 5984979247524319430419357 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_36 : alphaPart 564 36 = 5053218492836639517698517 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_37 : alphaPart 564 37 = 4586418239375210180867897 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_38 : alphaPart 564 38 = 5298560971647232100741179 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_39 : alphaPart 564 39 = 5038833752948369247708837 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_40 : alphaPart 564 40 = 5594149411545977214682442 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_41 : alphaPart 564 41 = 5690085664870172767593456 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_42 : alphaPart 564 42 = 4554642022685157184375472 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_43 : alphaPart 564 43 = 5669196821157824752409820 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_44 : alphaPart 564 44 = 5939470575363228637830671 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_45 : alphaPart 564 45 = 4589310403713420350614517 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_46 : alphaPart 564 46 = 6713964403930683988731920 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_47 : alphaPart 564 47 = 5163588137590370554734400 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_48 : alphaPart 564 48 = 5168785731741064084643498 := by
  rw [alpha_special_eq_564]
  decide +kernel
theorem alpha_part_564_49 : alphaPart 564 49 = 6494844564995298905248041 := by
  rw [alpha_special_eq_564]
  decide +kernel

def alphaValues564 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4867705351929823225745286 else (if b < 2 then 8218059371001708577374918 else 7366940959011334131083641)) else (if b < 4 then 4025385554859211525199564 else (if b < 5 then 5705475581852188347262261 else 4847352399521025846504819))) else (if b < 9 then (if b < 7 then 5794922537495062975283656 else (if b < 8 then 7573388102211797713228121 else 6372281873534232634689747)) else (if b < 10 then 5592271721187268487402223 else (if b < 11 then 8051333353442907934009518 else 6356560179589669222291450)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4705346061574013997679519 else (if b < 14 then 5315279931908141677108242 else 6897951914449004261259421)) else (if b < 16 then 4732120629139323654325576 else (if b < 17 then 7142976999157401046289746 else 6709420628207062685855819))) else (if b < 21 then (if b < 19 then 6504615592384930270681026 else (if b < 20 then 5220590736126300024621789 else 4810902412242214704447534)) else (if b < 23 then (if b < 22 then 7250622710556060505803199 else 5273255914098616134043288) else (if b < 24 then 6420795823739899084757117 else 4883744610709151401897707))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8689896678237588573887473 else (if b < 27 then 5399707287125975823447408 else 8107715697100081674259905)) else (if b < 29 then 8293474027053439372570376 else (if b < 30 then 6792411265432890171112943 else 8161468707283775005965752))) else (if b < 34 then (if b < 32 then 3923343070363083826163752 else (if b < 33 then 5265788875749949296347613 else 5479928800537514081895129)) else (if b < 35 then 6979664035227711952209290 else (if b < 36 then 5984979247524319430419357 else 5053218492836639517698517)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4586418239375210180867897 else (if b < 39 then 5298560971647232100741179 else 5038833752948369247708837)) else (if b < 41 then 5594149411545977214682442 else (if b < 42 then 5690085664870172767593456 else 4554642022685157184375472))) else (if b < 46 then (if b < 44 then 5669196821157824752409820 else (if b < 45 then 5939470575363228637830671 else 4589310403713420350614517)) else (if b < 48 then (if b < 47 then 6713964403930683988731920 else 5163588137590370554734400) else (if b < 49 then 5168785731741064084643498 else 6494844564995298905248041))))))

theorem alpha_row_564 : alphaRow 564 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 564 380000000000000000000000000 alphaValues564
  · intro b
    fin_cases b
    · exact alpha_part_564_0
    · exact alpha_part_564_1
    · exact alpha_part_564_2
    · exact alpha_part_564_3
    · exact alpha_part_564_4
    · exact alpha_part_564_5
    · exact alpha_part_564_6
    · exact alpha_part_564_7
    · exact alpha_part_564_8
    · exact alpha_part_564_9
    · exact alpha_part_564_10
    · exact alpha_part_564_11
    · exact alpha_part_564_12
    · exact alpha_part_564_13
    · exact alpha_part_564_14
    · exact alpha_part_564_15
    · exact alpha_part_564_16
    · exact alpha_part_564_17
    · exact alpha_part_564_18
    · exact alpha_part_564_19
    · exact alpha_part_564_20
    · exact alpha_part_564_21
    · exact alpha_part_564_22
    · exact alpha_part_564_23
    · exact alpha_part_564_24
    · exact alpha_part_564_25
    · exact alpha_part_564_26
    · exact alpha_part_564_27
    · exact alpha_part_564_28
    · exact alpha_part_564_29
    · exact alpha_part_564_30
    · exact alpha_part_564_31
    · exact alpha_part_564_32
    · exact alpha_part_564_33
    · exact alpha_part_564_34
    · exact alpha_part_564_35
    · exact alpha_part_564_36
    · exact alpha_part_564_37
    · exact alpha_part_564_38
    · exact alpha_part_564_39
    · exact alpha_part_564_40
    · exact alpha_part_564_41
    · exact alpha_part_564_42
    · exact alpha_part_564_43
    · exact alpha_part_564_44
    · exact alpha_part_564_45
    · exact alpha_part_564_46
    · exact alpha_part_564_47
    · exact alpha_part_564_48
    · exact alpha_part_564_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
