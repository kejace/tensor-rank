module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized270 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 180502598988620839342869705 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_270 (col : Nat) : specialized270 col = jrNat 270 col := by
  rfl

def alphaSpecial270 (b : Nat) : Nat :=
  sumNat (fun j => (specialized270 (20*b+j) - if 270 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_270 (b : Nat) : alphaPart 270 b = alphaSpecial270 b := by
  unfold alphaPart alphaSpecial270
  simp only [specialized_correct_270]

theorem alpha_part_270_0 : alphaPart 270 0 = 6720448950538498579213918 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_1 : alphaPart 270 1 = 4618166767796148282696448 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_2 : alphaPart 270 2 = 6561525015941311207600730 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_3 : alphaPart 270 3 = 5059619452251649365795898 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_4 : alphaPart 270 4 = 5966998089767777015298577 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_5 : alphaPart 270 5 = 4358916952258928137164341 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_6 : alphaPart 270 6 = 5227194387809764822641293 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_7 : alphaPart 270 7 = 5100494976345379386198802 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_8 : alphaPart 270 8 = 5666112730604703076283082 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_9 : alphaPart 270 9 = 4384492693400289067831824 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_10 : alphaPart 270 10 = 4334469549027132252448652 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_11 : alphaPart 270 11 = 5167147594125302008134869 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_12 : alphaPart 270 12 = 6533993078806374943564536 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_13 : alphaPart 270 13 = 5828798864090196742437081 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_14 : alphaPart 270 14 = 4607048315991973031838126 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_15 : alphaPart 270 15 = 6302662578853097215547408 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_16 : alphaPart 270 16 = 5463338497866798232857206 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_17 : alphaPart 270 17 = 7140589926273975908046564 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_18 : alphaPart 270 18 = 5471161166650941481134874 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_19 : alphaPart 270 19 = 7162393604217941828887074 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_20 : alphaPart 270 20 = 5680888915772326318450504 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_21 : alphaPart 270 21 = 7264396655344568032985618 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_22 : alphaPart 270 22 = 7129386844565829660338334 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_23 : alphaPart 270 23 = 5893537431673472598312500 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_24 : alphaPart 270 24 = 5378361779343746423188402 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_25 : alphaPart 270 25 = 3329598259632642569967374 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_26 : alphaPart 270 26 = 5044636154562098369656767 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_27 : alphaPart 270 27 = 6113590637773784528533313 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_28 : alphaPart 270 28 = 3727264151351857535506226 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_29 : alphaPart 270 29 = 5136395909201314375302661 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_30 : alphaPart 270 30 = 6584219702951837606239749 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_31 : alphaPart 270 31 = 5689537971256775439062642 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_32 : alphaPart 270 32 = 4676458312444039411906320 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_33 : alphaPart 270 33 = 6045188780476475061948365 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_34 : alphaPart 270 34 = 5758510297510561480353977 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_35 : alphaPart 270 35 = 4573506489404672337529802 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_36 : alphaPart 270 36 = 4873062105430143719439712 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_37 : alphaPart 270 37 = 5478279930648206765671025 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_38 : alphaPart 270 38 = 5458010028478884745589626 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_39 : alphaPart 270 39 = 4688768202831028436695563 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_40 : alphaPart 270 40 = 6450324164771512517422662 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_41 : alphaPart 270 41 = 5879013399934061552101293 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_42 : alphaPart 270 42 = 6811061785347561597582265 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_43 : alphaPart 270 43 = 6411642250104167952767118 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_44 : alphaPart 270 44 = 5037946159387956508927063 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_45 : alphaPart 270 45 = 6819843959923723243081078 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_46 : alphaPart 270 46 = 8112884340931017667334967 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_47 : alphaPart 270 47 = 5899543624168326514362972 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_48 : alphaPart 270 48 = 7295758224514425961008560 := by
  rw [alpha_special_eq_270]
  decide +kernel
theorem alpha_part_270_49 : alphaPart 270 49 = 5985614775677841618546971 := by
  rw [alpha_special_eq_270]
  decide +kernel

def alphaValues270 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6720448950538498579213918 else (if b < 2 then 4618166767796148282696448 else 6561525015941311207600730)) else (if b < 4 then 5059619452251649365795898 else (if b < 5 then 5966998089767777015298577 else 4358916952258928137164341))) else (if b < 9 then (if b < 7 then 5227194387809764822641293 else (if b < 8 then 5100494976345379386198802 else 5666112730604703076283082)) else (if b < 10 then 4384492693400289067831824 else (if b < 11 then 4334469549027132252448652 else 5167147594125302008134869)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6533993078806374943564536 else (if b < 14 then 5828798864090196742437081 else 4607048315991973031838126)) else (if b < 16 then 6302662578853097215547408 else (if b < 17 then 5463338497866798232857206 else 7140589926273975908046564))) else (if b < 21 then (if b < 19 then 5471161166650941481134874 else (if b < 20 then 7162393604217941828887074 else 5680888915772326318450504)) else (if b < 23 then (if b < 22 then 7264396655344568032985618 else 7129386844565829660338334) else (if b < 24 then 5893537431673472598312500 else 5378361779343746423188402))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3329598259632642569967374 else (if b < 27 then 5044636154562098369656767 else 6113590637773784528533313)) else (if b < 29 then 3727264151351857535506226 else (if b < 30 then 5136395909201314375302661 else 6584219702951837606239749))) else (if b < 34 then (if b < 32 then 5689537971256775439062642 else (if b < 33 then 4676458312444039411906320 else 6045188780476475061948365)) else (if b < 35 then 5758510297510561480353977 else (if b < 36 then 4573506489404672337529802 else 4873062105430143719439712)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5478279930648206765671025 else (if b < 39 then 5458010028478884745589626 else 4688768202831028436695563)) else (if b < 41 then 6450324164771512517422662 else (if b < 42 then 5879013399934061552101293 else 6811061785347561597582265))) else (if b < 46 then (if b < 44 then 6411642250104167952767118 else (if b < 45 then 5037946159387956508927063 else 6819843959923723243081078)) else (if b < 48 then (if b < 47 then 8112884340931017667334967 else 5899543624168326514362972) else (if b < 49 then 7295758224514425961008560 else 5985614775677841618546971))))))

theorem alpha_row_270 : alphaRow 270 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 270 380000000000000000000000000 alphaValues270
  · intro b
    fin_cases b
    · exact alpha_part_270_0
    · exact alpha_part_270_1
    · exact alpha_part_270_2
    · exact alpha_part_270_3
    · exact alpha_part_270_4
    · exact alpha_part_270_5
    · exact alpha_part_270_6
    · exact alpha_part_270_7
    · exact alpha_part_270_8
    · exact alpha_part_270_9
    · exact alpha_part_270_10
    · exact alpha_part_270_11
    · exact alpha_part_270_12
    · exact alpha_part_270_13
    · exact alpha_part_270_14
    · exact alpha_part_270_15
    · exact alpha_part_270_16
    · exact alpha_part_270_17
    · exact alpha_part_270_18
    · exact alpha_part_270_19
    · exact alpha_part_270_20
    · exact alpha_part_270_21
    · exact alpha_part_270_22
    · exact alpha_part_270_23
    · exact alpha_part_270_24
    · exact alpha_part_270_25
    · exact alpha_part_270_26
    · exact alpha_part_270_27
    · exact alpha_part_270_28
    · exact alpha_part_270_29
    · exact alpha_part_270_30
    · exact alpha_part_270_31
    · exact alpha_part_270_32
    · exact alpha_part_270_33
    · exact alpha_part_270_34
    · exact alpha_part_270_35
    · exact alpha_part_270_36
    · exact alpha_part_270_37
    · exact alpha_part_270_38
    · exact alpha_part_270_39
    · exact alpha_part_270_40
    · exact alpha_part_270_41
    · exact alpha_part_270_42
    · exact alpha_part_270_43
    · exact alpha_part_270_44
    · exact alpha_part_270_45
    · exact alpha_part_270_46
    · exact alpha_part_270_47
    · exact alpha_part_270_48
    · exact alpha_part_270_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
