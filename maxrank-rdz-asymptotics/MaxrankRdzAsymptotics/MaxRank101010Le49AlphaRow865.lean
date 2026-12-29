module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized865 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1124374134793553583535576 * (r8 col / rDen col % 65536) + 1223332487731727977252516 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r985 col / rDen col % 65536))) + (1210230943562502751205912 * (r18 col / rDen col % 65536) + 1194079102893932344607176 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r995 col / rDen col % 65536))) + (1121133664110289251956370 * (r28 col / rDen col % 65536) + 1506238403621343175748240 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1005 col / rDen col % 65536))) + (1129868890761855305117914 * (r38 col / rDen col % 65536) + 1150183240044680507739868 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1015 col / rDen col % 65536))) + (1072116673722858855849743 * (r48 col / rDen col % 65536) + 1327772152192131592797559 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1025 col / rDen col % 65536))) + (1314805127981952963588544 * (r58 col / rDen col % 65536) + 1311313044195474283159704 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1035 col / rDen col % 65536))) + (1286657229078029018616534 * (r68 col / rDen col % 65536) + 1057140681355728422235626 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1045 col / rDen col % 65536))) + (1204126858831839548909436 * (r78 col / rDen col % 65536) + 1222297363775058204157708 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1055 col / rDen col % 65536))) + (1199473012000358062785606 * (r88 col / rDen col % 65536) + 1206324252558134129857511 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1065 col / rDen col % 65536))) + (1170060558055296636327727 * (r98 col / rDen col % 65536) + 1291732239666318104935153 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1075 col / rDen col % 65536))) + (1236618946812808676155837 * (r108 col / rDen col % 65536) + 1211117248247133369176692 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1085 col / rDen col % 65536))) + (1200056464786642299822976 * (r118 col / rDen col % 65536) + 1213102697004546001512576 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1095 col / rDen col % 65536))) + (1112706268915257953155531 * (r128 col / rDen col % 65536) + 1328280255997438669303226 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1105 col / rDen col % 65536))) + (1013275230012864832927104 * (r138 col / rDen col % 65536) + 1087607954897262931938304 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1115 col / rDen col % 65536))) + (1214948586085345340288224 * (r148 col / rDen col % 65536) + 1219757933895891523453912 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1125 col / rDen col % 65536))) + (1366401184064554448249968 * (r158 col / rDen col % 65536) + 1306935010808422583967636 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1135 col / rDen col % 65536))) + (1374795847758470287238266 * (r168 col / rDen col % 65536) + 1330799060612347337357966 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1145 col / rDen col % 65536))) + (1052328399069818407207144 * (r178 col / rDen col % 65536) + 1088915738363640058554508 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1155 col / rDen col % 65536))) + (1272018818566918875932752 * (r188 col / rDen col % 65536) + 1143168020536974604127068 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1165 col / rDen col % 65536))) + (1284548041969193167173786 * (r198 col / rDen col % 65536) + 1226405504303803223878316 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1175 col / rDen col % 65536))) + (1208598376250776113902938 * (r208 col / rDen col % 65536) + 1234722714626578371670994 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1185 col / rDen col % 65536))) + (1302779581343527062356336 * (r218 col / rDen col % 65536) + 1193797070106656816649816 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1195 col / rDen col % 65536))) + (1244435678973609762261250 * (r228 col / rDen col % 65536) + 1240225520381553094794940 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1205 col / rDen col % 65536))) + (1275062047323381334274368 * (r238 col / rDen col % 65536) + 1162570951584578092342864 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1215 col / rDen col % 65536))) + (1226633132908476765477321 * (r248 col / rDen col % 65536) + 1167790192819510782711706 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1225 col / rDen col % 65536))) + (1217097022878789746131629 * (r258 col / rDen col % 65536) + 1228694511190712226197031 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1235 col / rDen col % 65536))) + (1212744040292201860092144 * (r268 col / rDen col % 65536) + 1229112193067852928753806 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1245 col / rDen col % 65536))) + (1217276822403353946825676 * (r278 col / rDen col % 65536) + 1036221228904221007906776 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1255 col / rDen col % 65536))) + (1266143778250934238289201 * (r288 col / rDen col % 65536) + 1247545232712831949035421 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1265 col / rDen col % 65536))) + (1221974974279003993154932 * (r298 col / rDen col % 65536) + 1188493296692700209746140 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1275 col / rDen col % 65536))) + (1258034418869215061090416 * (r308 col / rDen col % 65536) + 1204712845886150631245836 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1285 col / rDen col % 65536))) + (1328775003201413159690998 * (r318 col / rDen col % 65536) + 1293351907995641749925227 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1295 col / rDen col % 65536))) + (1185595510921769747224640 * (r328 col / rDen col % 65536) + 1175641838672275428788736 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1305 col / rDen col % 65536))) + (1176650874326738016661422 * (r338 col / rDen col % 65536) + 1185348484243040274472162 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1315 col / rDen col % 65536))) + (1413619221727024385418276 * (r348 col / rDen col % 65536) + 1351456026092261388573526 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1325 col / rDen col % 65536))) + (1203041872093462196511964 * (r358 col / rDen col % 65536) + 1072819562650360542229848 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1335 col / rDen col % 65536))) + (1215941402885477794244104 * (r368 col / rDen col % 65536) + 1218063448981520247013852 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1345 col / rDen col % 65536))) + (1170443307532265649486778 * (r378 col / rDen col % 65536) + 1136678163446050555064725 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1355 col / rDen col % 65536))) + (1332519899495031506057757 * (r388 col / rDen col % 65536) + 1275378190881337946269930 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1365 col / rDen col % 65536))) + (1197112551063150543841376 * (r398 col / rDen col % 65536) + 1204017849362980847255024 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1375 col / rDen col % 65536))) + (1291814064610044713591968 * (r408 col / rDen col % 65536) + 1442181795547766322487936 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1385 col / rDen col % 65536))) + (1332033858880363426284268 * (r418 col / rDen col % 65536) + 1133490445372783777560292 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1395 col / rDen col % 65536))) + (1325569839241537547617984 * (r428 col / rDen col % 65536) + 1163042558037735518038561 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1405 col / rDen col % 65536))) + (1353773631396079843131269 * (r438 col / rDen col % 65536) + 963379549107648456113976 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1415 col / rDen col % 65536))) + (1088487988543049687925037 * (r448 col / rDen col % 65536) + 1354903423571564655087073 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1425 col / rDen col % 65536))) + (1193996006391800989936360 * (r458 col / rDen col % 65536) + 1286730277674025591945969 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1435 col / rDen col % 65536))) + (1207763221293243963237284 * (r468 col / rDen col % 65536) + 1206974494544644309330568 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1445 col / rDen col % 65536))) + (1315227421792000798529290 * (r478 col / rDen col % 65536) + 1021633255531491331487254 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1455 col / rDen col % 65536))) + (1046957679629905277726966 * (r488 col / rDen col % 65536) + 1166901816354854062018196 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 179286989876125115772747494 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_865 (col : Nat) : specialized865 col = jrNat 865 col := by
  rfl

def alphaSpecial865 (b : Nat) : Nat :=
  sumNat (fun j => (specialized865 (20*b+j) - if 865 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_865 (b : Nat) : alphaPart 865 b = alphaSpecial865 b := by
  unfold alphaPart alphaSpecial865
  simp only [specialized_correct_865]

theorem alpha_part_865_0 : alphaPart 865 0 = 4037117915968383253684236 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_1 : alphaPart 865 1 = 5163648667243609288057971 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_2 : alphaPart 865 2 = 4306381530127801462611655 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_3 : alphaPart 865 3 = 5499828700222039033901106 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_4 : alphaPart 865 4 = 5119171667809884690397516 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_5 : alphaPart 865 5 = 5631250877190134078719461 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_6 : alphaPart 865 6 = 6256607676888317495558713 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_7 : alphaPart 865 7 = 6835657117834189210348091 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_8 : alphaPart 865 8 = 5091778238488595210576680 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_9 : alphaPart 865 9 = 5150198497147237268563292 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_10 : alphaPart 865 10 = 3980705687701219352653013 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_11 : alphaPart 865 11 = 5136736222368783574200603 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_12 : alphaPart 865 12 = 3979097452944453357338739 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_13 : alphaPart 865 13 = 5284777636693234863730646 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_14 : alphaPart 865 14 = 5193185001298649737968179 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_15 : alphaPart 865 15 = 5185562225790999583598115 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_16 : alphaPart 865 16 = 5451086080024709976278037 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_17 : alphaPart 865 17 = 5337564686303446594192250 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_18 : alphaPart 865 18 = 5117399485036965314732816 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_19 : alphaPart 865 19 = 4243126743053619089397335 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_20 : alphaPart 865 20 = 3336392688428489232305839 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_21 : alphaPart 865 21 = 4808653596158261369985368 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_22 : alphaPart 865 22 = 5125593169904994252619742 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_23 : alphaPart 865 23 = 5097123883803048615690340 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_24 : alphaPart 865 24 = 6463583086950895817034160 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_25 : alphaPart 865 25 = 5263293118085420615184090 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_26 : alphaPart 865 26 = 3831199411523226672131749 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_27 : alphaPart 865 27 = 5467946262704981925762230 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_28 : alphaPart 865 28 = 4831284217719073463437214 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_29 : alphaPart 865 29 = 5566353064065264700144606 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_30 : alphaPart 865 30 = 6505530438849017171211899 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_31 : alphaPart 865 31 = 5552296074599406572187904 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_32 : alphaPart 865 32 = 5328864095119802578542512 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_33 : alphaPart 865 33 = 4431285499679288219019205 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_34 : alphaPart 865 34 = 4948494725274640923112617 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_35 : alphaPart 865 35 = 4935148259415925253158863 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_36 : alphaPart 865 36 = 5155791996368237665884617 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_37 : alphaPart 865 37 = 5636790058614541791565677 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_38 : alphaPart 865 38 = 5190758038737084734058044 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_39 : alphaPart 865 39 = 4872309805077806699548938 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_40 : alphaPart 865 40 = 6272829653736919391219239 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_41 : alphaPart 865 41 = 4813728681258260734129351 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_42 : alphaPart 865 42 = 4785879087598787273379499 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_43 : alphaPart 865 43 = 6565928183149394447791056 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_44 : alphaPart 865 44 = 6061221712288426244861150 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_45 : alphaPart 865 45 = 5013494525194253285883013 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_46 : alphaPart 865 46 = 5919869205555723018203189 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_47 : alphaPart 865 47 = 4872042539548796261666006 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_48 : alphaPart 865 48 = 5235338598479718013283480 := by
  rw [alpha_special_eq_865]
  decide +kernel
theorem alpha_part_865_49 : alphaPart 865 49 = 6024018252477383091971157 := by
  rw [alpha_special_eq_865]
  decide +kernel

def alphaValues865 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4037117915968383253684236 else (if b < 2 then 5163648667243609288057971 else 4306381530127801462611655)) else (if b < 4 then 5499828700222039033901106 else (if b < 5 then 5119171667809884690397516 else 5631250877190134078719461))) else (if b < 9 then (if b < 7 then 6256607676888317495558713 else (if b < 8 then 6835657117834189210348091 else 5091778238488595210576680)) else (if b < 10 then 5150198497147237268563292 else (if b < 11 then 3980705687701219352653013 else 5136736222368783574200603)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3979097452944453357338739 else (if b < 14 then 5284777636693234863730646 else 5193185001298649737968179)) else (if b < 16 then 5185562225790999583598115 else (if b < 17 then 5451086080024709976278037 else 5337564686303446594192250))) else (if b < 21 then (if b < 19 then 5117399485036965314732816 else (if b < 20 then 4243126743053619089397335 else 3336392688428489232305839)) else (if b < 23 then (if b < 22 then 4808653596158261369985368 else 5125593169904994252619742) else (if b < 24 then 5097123883803048615690340 else 6463583086950895817034160))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5263293118085420615184090 else (if b < 27 then 3831199411523226672131749 else 5467946262704981925762230)) else (if b < 29 then 4831284217719073463437214 else (if b < 30 then 5566353064065264700144606 else 6505530438849017171211899))) else (if b < 34 then (if b < 32 then 5552296074599406572187904 else (if b < 33 then 5328864095119802578542512 else 4431285499679288219019205)) else (if b < 35 then 4948494725274640923112617 else (if b < 36 then 4935148259415925253158863 else 5155791996368237665884617)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5636790058614541791565677 else (if b < 39 then 5190758038737084734058044 else 4872309805077806699548938)) else (if b < 41 then 6272829653736919391219239 else (if b < 42 then 4813728681258260734129351 else 4785879087598787273379499))) else (if b < 46 then (if b < 44 then 6565928183149394447791056 else (if b < 45 then 6061221712288426244861150 else 5013494525194253285883013)) else (if b < 48 then (if b < 47 then 5919869205555723018203189 else 4872042539548796261666006) else (if b < 49 then 5235338598479718013283480 else 6024018252477383091971157))))))

theorem alpha_row_865 : alphaRow 865 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 865 380000000000000000000000000 alphaValues865
  · intro b
    fin_cases b
    · exact alpha_part_865_0
    · exact alpha_part_865_1
    · exact alpha_part_865_2
    · exact alpha_part_865_3
    · exact alpha_part_865_4
    · exact alpha_part_865_5
    · exact alpha_part_865_6
    · exact alpha_part_865_7
    · exact alpha_part_865_8
    · exact alpha_part_865_9
    · exact alpha_part_865_10
    · exact alpha_part_865_11
    · exact alpha_part_865_12
    · exact alpha_part_865_13
    · exact alpha_part_865_14
    · exact alpha_part_865_15
    · exact alpha_part_865_16
    · exact alpha_part_865_17
    · exact alpha_part_865_18
    · exact alpha_part_865_19
    · exact alpha_part_865_20
    · exact alpha_part_865_21
    · exact alpha_part_865_22
    · exact alpha_part_865_23
    · exact alpha_part_865_24
    · exact alpha_part_865_25
    · exact alpha_part_865_26
    · exact alpha_part_865_27
    · exact alpha_part_865_28
    · exact alpha_part_865_29
    · exact alpha_part_865_30
    · exact alpha_part_865_31
    · exact alpha_part_865_32
    · exact alpha_part_865_33
    · exact alpha_part_865_34
    · exact alpha_part_865_35
    · exact alpha_part_865_36
    · exact alpha_part_865_37
    · exact alpha_part_865_38
    · exact alpha_part_865_39
    · exact alpha_part_865_40
    · exact alpha_part_865_41
    · exact alpha_part_865_42
    · exact alpha_part_865_43
    · exact alpha_part_865_44
    · exact alpha_part_865_45
    · exact alpha_part_865_46
    · exact alpha_part_865_47
    · exact alpha_part_865_48
    · exact alpha_part_865_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
