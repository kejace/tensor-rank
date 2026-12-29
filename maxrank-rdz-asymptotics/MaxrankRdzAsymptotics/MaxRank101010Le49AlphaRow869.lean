module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized869 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1081495067439044207509156 * (r8 col / rDen col % 65536) + 1230638604621703439837254 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r989 col / rDen col % 65536))) + (1223361517504908780486306 * (r18 col / rDen col % 65536) + 1044709449520634864129926 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r999 col / rDen col % 65536))) + (1226154815687527347485091 * (r28 col / rDen col % 65536) + 1150578951231591663867416 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1009 col / rDen col % 65536))) + (1020102432069874983511145 * (r38 col / rDen col % 65536) + 1068622205137379048062422 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1019 col / rDen col % 65536))) + (1276216764043579801667223 * (r48 col / rDen col % 65536) + 1150470064270728793158079 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1029 col / rDen col % 65536))) + (1046468601071162494599568 * (r58 col / rDen col % 65536) + 1051826722762927783240858 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1039 col / rDen col % 65536))) + (1225635166923998675820830 * (r68 col / rDen col % 65536) + 1176297688861862679589026 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1049 col / rDen col % 65536))) + (1195219889581349629479406 * (r78 col / rDen col % 65536) + 1247115222903149863907062 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1059 col / rDen col % 65536))) + (1428344870216603456267696 * (r88 col / rDen col % 65536) + 1269313526305254699482616 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1069 col / rDen col % 65536))) + (1218029137893651291996466 * (r98 col / rDen col % 65536) + 1189530267725028841253006 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1079 col / rDen col % 65536))) + (1226277135396258013110874 * (r108 col / rDen col % 65536) + 1210298874017021945180264 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1089 col / rDen col % 65536))) + (1188168636400367308575406 * (r118 col / rDen col % 65536) + 1218701075078807090030466 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1099 col / rDen col % 65536))) + (1156852508875519107421774 * (r128 col / rDen col % 65536) + 1273519559750374769498756 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1109 col / rDen col % 65536))) + (1233287683921742828317090 * (r138 col / rDen col % 65536) + 1224031980880429904471440 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1119 col / rDen col % 65536))) + (1231665100018888846349476 * (r148 col / rDen col % 65536) + 1249823052673596024114901 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1129 col / rDen col % 65536))) + (1178355858003571272585088 * (r158 col / rDen col % 65536) + 1189899750217737421880736 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1139 col / rDen col % 65536))) + (1359634435582254009999898 * (r168 col / rDen col % 65536) + 1319659191277934650402158 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1149 col / rDen col % 65536))) + (1166175736508945104736608 * (r178 col / rDen col % 65536) + 1176163843528748545028944 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1159 col / rDen col % 65536))) + (1204659570288780229439416 * (r188 col / rDen col % 65536) + 1213372258532463705536506 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1169 col / rDen col % 65536))) + (1470840168117963146373328 * (r198 col / rDen col % 65536) + 1269465963567862494416224 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1179 col / rDen col % 65536))) + (1209004941077954134137607 * (r208 col / rDen col % 65536) + 1202692411618302520655035 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1189 col / rDen col % 65536))) + (1290099724291178776316586 * (r218 col / rDen col % 65536) + 1195840998635552518331441 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1199 col / rDen col % 65536))) + (1141753953696760071494878 * (r228 col / rDen col % 65536) + 1149718057569423613839748 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1209 col / rDen col % 65536))) + (1323151460992751199472624 * (r238 col / rDen col % 65536) + 1128865091702412850381948 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1219 col / rDen col % 65536))) + (1243897601297502710728675 * (r248 col / rDen col % 65536) + 1127683333202708049260062 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1229 col / rDen col % 65536))) + (1212451520839076939145630 * (r258 col / rDen col % 65536) + 1217455591527320218887066 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1239 col / rDen col % 65536))) + (1207456555103708794911664 * (r268 col / rDen col % 65536) + 1201158033354076576612006 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1249 col / rDen col % 65536))) + (1192446612438387525026386 * (r278 col / rDen col % 65536) + 1549727373943823076586244 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1259 col / rDen col % 65536))) + (1261733296683833905016341 * (r288 col / rDen col % 65536) + 1244568366469061742405553 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1269 col / rDen col % 65536))) + (1213580530462111685141692 * (r298 col / rDen col % 65536) + 1201637417527880334150580 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1279 col / rDen col % 65536))) + (1508496362503647643936084 * (r308 col / rDen col % 65536) + 1183225986058500345843273 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1289 col / rDen col % 65536))) + (1029143520980649253896168 * (r318 col / rDen col % 65536) + 1082280682955661318428212 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1299 col / rDen col % 65536))) + (1238384565750934693266292 * (r328 col / rDen col % 65536) + 1250952882260676683446816 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1309 col / rDen col % 65536))) + (1082672759575074169939425 * (r338 col / rDen col % 65536) + 1116696050929049620147735 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1319 col / rDen col % 65536))) + (1370055031133980853734354 * (r348 col / rDen col % 65536) + 1321121813967299992052299 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1329 col / rDen col % 65536))) + (1224764172975234319491694 * (r358 col / rDen col % 65536) + 1575295333386544369015468 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1339 col / rDen col % 65536))) + (1230661376981472067870624 * (r368 col / rDen col % 65536) + 1237235863075489522038192 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1349 col / rDen col % 65536))) + (1210498286984797714333348 * (r378 col / rDen col % 65536) + 1211877993881555777938690 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1359 col / rDen col % 65536))) + (889536463648381063292218 * (r388 col / rDen col % 65536) + 1037200927274785530651604 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1369 col / rDen col % 65536))) + (1514629412587245111104376 * (r398 col / rDen col % 65536) + 1335934202907821065201644 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1379 col / rDen col % 65536))) + (1217909572014093811198834 * (r408 col / rDen col % 65536) + 1234207015200260008265416 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1389 col / rDen col % 65536))) + (1361397502227691149963993 * (r418 col / rDen col % 65536) + 1115497652715039960906467 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1399 col / rDen col % 65536))) + (1225127842794174105098176 * (r428 col / rDen col % 65536) + 1202552568161191947024301 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1409 col / rDen col % 65536))) + (1166901091068588508711279 * (r438 col / rDen col % 65536) + 1280166214872502152759976 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1419 col / rDen col % 65536))) + (1275716265134478788654432 * (r448 col / rDen col % 65536) + 1127971943930756673227488 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1429 col / rDen col % 65536))) + (1214581650257824301351024 * (r458 col / rDen col % 65536) + 1179451315714160086953222 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1439 col / rDen col % 65536))) + (1203096660758344803508512 * (r468 col / rDen col % 65536) + 1199142058874600390859840 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1449 col / rDen col % 65536))) + (1162325535266229988828601 * (r478 col / rDen col % 65536) + 1291030760310178742224151 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1459 col / rDen col % 65536))) + (1225251913925143193041657 * (r488 col / rDen col % 65536) + 1213161762810551198210254 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179206019764343425146986952 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_869 (col : Nat) : specialized869 col = jrNat 869 col := by
  rfl

def alphaSpecial869 (b : Nat) : Nat :=
  sumNat (fun j => (specialized869 (20*b+j) - if 869 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_869 (b : Nat) : alphaPart 869 b = alphaSpecial869 b := by
  unfold alphaPart alphaSpecial869
  simp only [specialized_correct_869]

theorem alpha_part_869_0 : alphaPart 869 0 = 6169582744116140236938900 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_1 : alphaPart 869 1 = 5194179685876824742662385 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_2 : alphaPart 869 2 = 3954883343715818301525278 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_3 : alphaPart 869 3 = 4724248573257262934454543 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_4 : alphaPart 869 4 = 5565949541709483062436661 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_5 : alphaPart 869 5 = 3870214012660563926869102 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_6 : alphaPart 869 6 = 6644920286158094271970558 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_7 : alphaPart 869 7 = 5106263434589011910880566 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_8 : alphaPart 869 8 = 5832198395546215171698873 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_9 : alphaPart 869 9 = 5661944275033636241742353 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_10 : alphaPart 869 10 = 4285489993210963003178023 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_11 : alphaPart 869 11 = 5332805047966733720114943 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_12 : alphaPart 869 12 = 5576727834588704036611050 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_13 : alphaPart 869 13 = 5460937620658365344925649 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_14 : alphaPart 869 14 = 7636576595349729969845622 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_15 : alphaPart 869 15 = 5799782284720453890255162 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_16 : alphaPart 869 16 = 5304473881616991046050028 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_17 : alphaPart 869 17 = 5242878505928547750839285 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_18 : alphaPart 869 18 = 4284199770509693574273280 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_19 : alphaPart 869 19 = 4179399475463421651564253 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_20 : alphaPart 869 20 = 4825298674892856682959574 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_21 : alphaPart 869 21 = 3686293620507620465124350 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_22 : alphaPart 869 22 = 6807843830307514803359653 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_23 : alphaPart 869 23 = 2923208164001044753379017 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_24 : alphaPart 869 24 = 7078119052978757280358778 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_25 : alphaPart 869 25 = 5170721575016686037819133 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_26 : alphaPart 869 26 = 4973547936642791340742414 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_27 : alphaPart 869 27 = 6421148733662221883702660 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_28 : alphaPart 869 28 = 6108888351466417233380862 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_29 : alphaPart 869 29 = 5912541539883645802330490 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_30 : alphaPart 869 30 = 5560227642592713876896692 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_31 : alphaPart 869 31 = 5973122633687894638562638 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_32 : alphaPart 869 32 = 6591595204648499777089398 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_33 : alphaPart 869 33 = 6528990887684042491939333 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_34 : alphaPart 869 34 = 5491404263150912416344770 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_35 : alphaPart 869 35 = 6337860250161216621353149 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_36 : alphaPart 869 36 = 4843228083487884583263930 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_37 : alphaPart 869 37 = 6102247394161036862178356 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_38 : alphaPart 869 38 = 5838680685351376822640357 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_39 : alphaPart 869 39 = 4708795403271392772793893 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_40 : alphaPart 869 40 = 5952049424436865005570006 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_41 : alphaPart 869 41 = 5537656682155587427485507 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_42 : alphaPart 869 42 = 6114507434362681052705125 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_43 : alphaPart 869 43 = 6243253220823239704834518 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_44 : alphaPart 869 44 = 6077180383329920658797227 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_45 : alphaPart 869 45 = 6388264079234820219216181 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_46 : alphaPart 869 46 = 4785982076532050010801685 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_47 : alphaPart 869 47 = 5609707464608589347727642 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_48 : alphaPart 869 48 = 6427777715116338701217380 := by
  rw [alpha_special_eq_869]
  decide +kernel
theorem alpha_part_869_49 : alphaPart 869 49 = 6444254844428786890660720 := by
  rw [alpha_special_eq_869]
  decide +kernel

def alphaValues869 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6169582744116140236938900 else (if b < 2 then 5194179685876824742662385 else 3954883343715818301525278)) else (if b < 4 then 4724248573257262934454543 else (if b < 5 then 5565949541709483062436661 else 3870214012660563926869102))) else (if b < 9 then (if b < 7 then 6644920286158094271970558 else (if b < 8 then 5106263434589011910880566 else 5832198395546215171698873)) else (if b < 10 then 5661944275033636241742353 else (if b < 11 then 4285489993210963003178023 else 5332805047966733720114943)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5576727834588704036611050 else (if b < 14 then 5460937620658365344925649 else 7636576595349729969845622)) else (if b < 16 then 5799782284720453890255162 else (if b < 17 then 5304473881616991046050028 else 5242878505928547750839285))) else (if b < 21 then (if b < 19 then 4284199770509693574273280 else (if b < 20 then 4179399475463421651564253 else 4825298674892856682959574)) else (if b < 23 then (if b < 22 then 3686293620507620465124350 else 6807843830307514803359653) else (if b < 24 then 2923208164001044753379017 else 7078119052978757280358778))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5170721575016686037819133 else (if b < 27 then 4973547936642791340742414 else 6421148733662221883702660)) else (if b < 29 then 6108888351466417233380862 else (if b < 30 then 5912541539883645802330490 else 5560227642592713876896692))) else (if b < 34 then (if b < 32 then 5973122633687894638562638 else (if b < 33 then 6591595204648499777089398 else 6528990887684042491939333)) else (if b < 35 then 5491404263150912416344770 else (if b < 36 then 6337860250161216621353149 else 4843228083487884583263930)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6102247394161036862178356 else (if b < 39 then 5838680685351376822640357 else 4708795403271392772793893)) else (if b < 41 then 5952049424436865005570006 else (if b < 42 then 5537656682155587427485507 else 6114507434362681052705125))) else (if b < 46 then (if b < 44 then 6243253220823239704834518 else (if b < 45 then 6077180383329920658797227 else 6388264079234820219216181)) else (if b < 48 then (if b < 47 then 4785982076532050010801685 else 5609707464608589347727642) else (if b < 49 then 6427777715116338701217380 else 6444254844428786890660720))))))

theorem alpha_row_869 : alphaRow 869 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 869 380000000000000000000000000 alphaValues869
  · intro b
    fin_cases b
    · exact alpha_part_869_0
    · exact alpha_part_869_1
    · exact alpha_part_869_2
    · exact alpha_part_869_3
    · exact alpha_part_869_4
    · exact alpha_part_869_5
    · exact alpha_part_869_6
    · exact alpha_part_869_7
    · exact alpha_part_869_8
    · exact alpha_part_869_9
    · exact alpha_part_869_10
    · exact alpha_part_869_11
    · exact alpha_part_869_12
    · exact alpha_part_869_13
    · exact alpha_part_869_14
    · exact alpha_part_869_15
    · exact alpha_part_869_16
    · exact alpha_part_869_17
    · exact alpha_part_869_18
    · exact alpha_part_869_19
    · exact alpha_part_869_20
    · exact alpha_part_869_21
    · exact alpha_part_869_22
    · exact alpha_part_869_23
    · exact alpha_part_869_24
    · exact alpha_part_869_25
    · exact alpha_part_869_26
    · exact alpha_part_869_27
    · exact alpha_part_869_28
    · exact alpha_part_869_29
    · exact alpha_part_869_30
    · exact alpha_part_869_31
    · exact alpha_part_869_32
    · exact alpha_part_869_33
    · exact alpha_part_869_34
    · exact alpha_part_869_35
    · exact alpha_part_869_36
    · exact alpha_part_869_37
    · exact alpha_part_869_38
    · exact alpha_part_869_39
    · exact alpha_part_869_40
    · exact alpha_part_869_41
    · exact alpha_part_869_42
    · exact alpha_part_869_43
    · exact alpha_part_869_44
    · exact alpha_part_869_45
    · exact alpha_part_869_46
    · exact alpha_part_869_47
    · exact alpha_part_869_48
    · exact alpha_part_869_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
