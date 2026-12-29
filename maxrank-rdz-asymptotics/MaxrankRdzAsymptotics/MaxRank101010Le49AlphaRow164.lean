module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized164 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r1 col / rDen col % 65536) + 1366677650523184241042560 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r11 col / rDen col % 65536) + 1178759080013549730494736 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r21 col / rDen col % 65536) + 1201532625368486440280395 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r31 col / rDen col % 65536) + 1155604008199851625803100 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r41 col / rDen col % 65536) + 1139716781175521091365462 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r51 col / rDen col % 65536) + 1233628934706658974927127 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r61 col / rDen col % 65536) + 1116662849844916738218469 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r71 col / rDen col % 65536) + 1294367613325657552916736 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r81 col / rDen col % 65536) + 1417665281363870676222520 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r91 col / rDen col % 65536) + 1157208994278280024035364 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r101 col / rDen col % 65536) + 1247223005802748548540256 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r111 col / rDen col % 65536) + 1209464287961988258772056 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r121 col / rDen col % 65536) + 1360269002137746347475244 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r131 col / rDen col % 65536) + 1179835371040390069756836 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r141 col / rDen col % 65536) + 1208436903680318558894776 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r151 col / rDen col % 65536) + 1324117016623645540209352 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r161 col / rDen col % 65536) + 1137446955365641121266696 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r171 col / rDen col % 65536) + 1094156762649044364461300 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r181 col / rDen col % 65536) + 1144819278184756439585156 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r191 col / rDen col % 65536) + 1332948853760459558566054 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r201 col / rDen col % 65536) + 1202123644394651397595834 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r211 col / rDen col % 65536) + 1193471031009098531040271 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r221 col / rDen col % 65536) + 1463724311219251813344716 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r231 col / rDen col % 65536) + 1216007215354902689500255 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r241 col / rDen col % 65536) + 1274131225921123717776668 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r251 col / rDen col % 65536) + 1300686801827278216348831 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r261 col / rDen col % 65536) + 1262666748885117351506944 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r271 col / rDen col % 65536) + 1238392487026301271831046 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r281 col / rDen col % 65536) + 1190045507799006476589793 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r291 col / rDen col % 65536) + 1210921672875319129483636 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r301 col / rDen col % 65536) + 1378667957601400655238936 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r311 col / rDen col % 65536) + 1247537007583605074213644 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r321 col / rDen col % 65536) + 953331290016468029715356 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r331 col / rDen col % 65536) + 1133494381770344128677022 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r341 col / rDen col % 65536) + 1197383041338783716395705 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r351 col / rDen col % 65536) + 1169942876442531369022972 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r361 col / rDen col % 65536) + 1188884139309244479468451 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r371 col / rDen col % 65536) + 1158935504350224823955200 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r381 col / rDen col % 65536) + 1040100575072708221319606 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r391 col / rDen col % 65536) + 1313598465910553302569688 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r401 col / rDen col % 65536) + 1314367278627879911350041 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r411 col / rDen col % 65536) + 1208151148998568320725102 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r421 col / rDen col % 65536) + 1204033392398381246700606 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r431 col / rDen col % 65536) + 1164736926104531818937804 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r441 col / rDen col % 65536) + 1166309722862367294598387 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r451 col / rDen col % 65536) + 1088582519972548219576266 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r461 col / rDen col % 65536) + 1213992423470870376339286 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r471 col / rDen col % 65536) + 1137466298396217491597923 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r481 col / rDen col % 65536) + 1152684095207301368213100 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 180051876002039848120658797 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_164 (col : Nat) : specialized164 col = jrNat 164 col := by
  rfl

def alphaSpecial164 (b : Nat) : Nat :=
  sumNat (fun j => (specialized164 (20*b+j) - if 164 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_164 (b : Nat) : alphaPart 164 b = alphaSpecial164 b := by
  unfold alphaPart alphaSpecial164
  simp only [specialized_correct_164]

theorem alpha_part_164_0 : alphaPart 164 0 = 5131836024554981004167101 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_1 : alphaPart 164 1 = 5541941874470446505234907 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_2 : alphaPart 164 2 = 5618500053399621921306328 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_3 : alphaPart 164 3 = 5942571549825151887043630 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_4 : alphaPart 164 4 = 4844484354715896914666273 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_5 : alphaPart 164 5 = 4911353039181679873031283 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_6 : alphaPart 164 6 = 7154772425292261797797886 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_7 : alphaPart 164 7 = 5593766340926134368648821 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_8 : alphaPart 164 8 = 4949561601834285129653815 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_9 : alphaPart 164 9 = 8071410273048210729270396 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_10 : alphaPart 164 10 = 4800754775503686361705981 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_11 : alphaPart 164 11 = 5545973160840025603689211 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_12 : alphaPart 164 12 = 5082315276084776284681453 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_13 : alphaPart 164 13 = 6194093810464576178105681 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_14 : alphaPart 164 14 = 7209904471359770242544702 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_15 : alphaPart 164 15 = 5751846642184470860070268 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_16 : alphaPart 164 16 = 4977226667691042245645079 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_17 : alphaPart 164 17 = 4945193784253641107857321 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_18 : alphaPart 164 18 = 5202951540698274084216716 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_19 : alphaPart 164 19 = 5440732612443866819858469 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_20 : alphaPart 164 20 = 5658692792017758017734978 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_21 : alphaPart 164 21 = 6151709961711596311887714 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_22 : alphaPart 164 22 = 6126233010237807464849524 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_23 : alphaPart 164 23 = 6236749792807535125293780 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_24 : alphaPart 164 24 = 4183572156375706856946922 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_25 : alphaPart 164 25 = 6159168805001071436180685 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_26 : alphaPart 164 26 = 5281285611413461571813487 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_27 : alphaPart 164 27 = 5505640554745228114449364 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_28 : alphaPart 164 28 = 5869814085675725567205841 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_29 : alphaPart 164 29 = 3954445286725859837512451 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_30 : alphaPart 164 30 = 5959834323937503957999203 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_31 : alphaPart 164 31 = 6223994582091931714381196 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_32 : alphaPart 164 32 = 7509342518219622059702791 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_33 : alphaPart 164 33 = 4630765420931627213352219 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_34 : alphaPart 164 34 = 6868284847949506459789185 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_35 : alphaPart 164 35 = 6135975493967247005578069 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_36 : alphaPart 164 36 = 6105362909008335816696579 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_37 : alphaPart 164 37 = 6785181019274455574595732 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_38 : alphaPart 164 38 = 6360470886930344621893277 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_39 : alphaPart 164 39 = 6322949215326765759607388 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_40 : alphaPart 164 40 = 7423212573194644938712003 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_41 : alphaPart 164 41 = 7487969362370290125121634 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_42 : alphaPart 164 42 = 6546310769904450505902026 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_43 : alphaPart 164 43 = 6302565545847733617520960 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_44 : alphaPart 164 44 = 5030979802274207113422308 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_45 : alphaPart 164 45 = 6129171875223079134982540 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_46 : alphaPart 164 46 = 4867602518552319931552998 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_47 : alphaPart 164 47 = 4429764976947975784835686 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_48 : alphaPart 164 48 = 6069592667219831521850262 := by
  rw [alpha_special_eq_164]
  decide +kernel
theorem alpha_part_164_49 : alphaPart 164 49 = 5083323625708089031075054 := by
  rw [alpha_special_eq_164]
  decide +kernel

def alphaValues164 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5131836024554981004167101 else (if b < 2 then 5541941874470446505234907 else 5618500053399621921306328)) else (if b < 4 then 5942571549825151887043630 else (if b < 5 then 4844484354715896914666273 else 4911353039181679873031283))) else (if b < 9 then (if b < 7 then 7154772425292261797797886 else (if b < 8 then 5593766340926134368648821 else 4949561601834285129653815)) else (if b < 10 then 8071410273048210729270396 else (if b < 11 then 4800754775503686361705981 else 5545973160840025603689211)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5082315276084776284681453 else (if b < 14 then 6194093810464576178105681 else 7209904471359770242544702)) else (if b < 16 then 5751846642184470860070268 else (if b < 17 then 4977226667691042245645079 else 4945193784253641107857321))) else (if b < 21 then (if b < 19 then 5202951540698274084216716 else (if b < 20 then 5440732612443866819858469 else 5658692792017758017734978)) else (if b < 23 then (if b < 22 then 6151709961711596311887714 else 6126233010237807464849524) else (if b < 24 then 6236749792807535125293780 else 4183572156375706856946922))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6159168805001071436180685 else (if b < 27 then 5281285611413461571813487 else 5505640554745228114449364)) else (if b < 29 then 5869814085675725567205841 else (if b < 30 then 3954445286725859837512451 else 5959834323937503957999203))) else (if b < 34 then (if b < 32 then 6223994582091931714381196 else (if b < 33 then 7509342518219622059702791 else 4630765420931627213352219)) else (if b < 35 then 6868284847949506459789185 else (if b < 36 then 6135975493967247005578069 else 6105362909008335816696579)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6785181019274455574595732 else (if b < 39 then 6360470886930344621893277 else 6322949215326765759607388)) else (if b < 41 then 7423212573194644938712003 else (if b < 42 then 7487969362370290125121634 else 6546310769904450505902026))) else (if b < 46 then (if b < 44 then 6302565545847733617520960 else (if b < 45 then 5030979802274207113422308 else 6129171875223079134982540)) else (if b < 48 then (if b < 47 then 4867602518552319931552998 else 4429764976947975784835686) else (if b < 49 then 6069592667219831521850262 else 5083323625708089031075054))))))

theorem alpha_row_164 : alphaRow 164 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 164 380000000000000000000000000 alphaValues164
  · intro b
    fin_cases b
    · exact alpha_part_164_0
    · exact alpha_part_164_1
    · exact alpha_part_164_2
    · exact alpha_part_164_3
    · exact alpha_part_164_4
    · exact alpha_part_164_5
    · exact alpha_part_164_6
    · exact alpha_part_164_7
    · exact alpha_part_164_8
    · exact alpha_part_164_9
    · exact alpha_part_164_10
    · exact alpha_part_164_11
    · exact alpha_part_164_12
    · exact alpha_part_164_13
    · exact alpha_part_164_14
    · exact alpha_part_164_15
    · exact alpha_part_164_16
    · exact alpha_part_164_17
    · exact alpha_part_164_18
    · exact alpha_part_164_19
    · exact alpha_part_164_20
    · exact alpha_part_164_21
    · exact alpha_part_164_22
    · exact alpha_part_164_23
    · exact alpha_part_164_24
    · exact alpha_part_164_25
    · exact alpha_part_164_26
    · exact alpha_part_164_27
    · exact alpha_part_164_28
    · exact alpha_part_164_29
    · exact alpha_part_164_30
    · exact alpha_part_164_31
    · exact alpha_part_164_32
    · exact alpha_part_164_33
    · exact alpha_part_164_34
    · exact alpha_part_164_35
    · exact alpha_part_164_36
    · exact alpha_part_164_37
    · exact alpha_part_164_38
    · exact alpha_part_164_39
    · exact alpha_part_164_40
    · exact alpha_part_164_41
    · exact alpha_part_164_42
    · exact alpha_part_164_43
    · exact alpha_part_164_44
    · exact alpha_part_164_45
    · exact alpha_part_164_46
    · exact alpha_part_164_47
    · exact alpha_part_164_48
    · exact alpha_part_164_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
