module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized470 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r4 col / rDen col % 65536) + 1159485170962329390277656 * (r497 col / rDen col % 65536) + 1179696573121741015499221 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r14 col / rDen col % 65536) + 1261507564819042286830942 * (r507 col / rDen col % 65536) + 1135370118568407020675737 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r24 col / rDen col % 65536) + 1220236094018102959372792 * (r517 col / rDen col % 65536) + 1309532398224711627604504 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r34 col / rDen col % 65536) + 1101646270624350720835051 * (r527 col / rDen col % 65536) + 1087026273410522694756051 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r44 col / rDen col % 65536) + 1194684642754115170920719 * (r537 col / rDen col % 65536) + 1163627072057811657367364 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r54 col / rDen col % 65536) + 1225402631155961314742491 * (r547 col / rDen col % 65536) + 1251721668716847489500953 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r64 col / rDen col % 65536) + 1252742283569919584428060 * (r557 col / rDen col % 65536) + 1233371123092172022592792 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r74 col / rDen col % 65536) + 1210002198690272016494998 * (r567 col / rDen col % 65536) + 1208532939191364507363040 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r84 col / rDen col % 65536) + 1177294674752787818541111 * (r577 col / rDen col % 65536) + 1226716524927910612983090 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r94 col / rDen col % 65536) + 1167317319593972468804128 * (r587 col / rDen col % 65536) + 1072370615555159265902500 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r104 col / rDen col % 65536) + 1136487597175489575742128 * (r597 col / rDen col % 65536) + 1256484759547324964877896 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r114 col / rDen col % 65536) + 1228035833403683590151996 * (r607 col / rDen col % 65536) + 1178092618062696174813776 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r124 col / rDen col % 65536) + 1273213291215773296183641 * (r617 col / rDen col % 65536) + 1494371694754054696425435 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r134 col / rDen col % 65536) + 1093352315095069404211687 * (r627 col / rDen col % 65536) + 1277436853730184938093875 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r144 col / rDen col % 65536) + 1341100501748351033448676 * (r637 col / rDen col % 65536) + 1326929526528740735077426 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r154 col / rDen col % 65536) + 1181209965853858326983160 * (r647 col / rDen col % 65536) + 1154327679228510132253800 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r164 col / rDen col % 65536) + 1195589954944243049407240 * (r657 col / rDen col % 65536) + 1181456244046784630888524 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r174 col / rDen col % 65536) + 1229121723923794449271636 * (r667 col / rDen col % 65536) + 966163132224549094245016 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r184 col / rDen col % 65536) + 1241442536075593965419116 * (r677 col / rDen col % 65536) + 1228994896983980602455796 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r194 col / rDen col % 65536) + 953616738604835034326476 * (r687 col / rDen col % 65536) + 1334215332250498845927276 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r204 col / rDen col % 65536) + 1212968536076292630579728 * (r697 col / rDen col % 65536) + 1224542314683817528733008 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r214 col / rDen col % 65536) + 807189142271380858105502 * (r707 col / rDen col % 65536) + 1177571430674285753500494 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r224 col / rDen col % 65536) + 1197261056738216711499254 * (r717 col / rDen col % 65536) + 1192667172531359981220358 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r234 col / rDen col % 65536) + 1146111179782317589605144 * (r727 col / rDen col % 65536) + 1125383821972194183266321 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r244 col / rDen col % 65536) + 1238165528029051663984087 * (r737 col / rDen col % 65536) + 1267637506980300693283225 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r254 col / rDen col % 65536) + 1217038175152859625144205 * (r747 col / rDen col % 65536) + 1209837337065820727262373 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r264 col / rDen col % 65536) + 1191608163503417547317056 * (r757 col / rDen col % 65536) + 1180937328781682471061136 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r274 col / rDen col % 65536) + 1165153707136050990149989 * (r767 col / rDen col % 65536) + 1131312862099090696298642 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r284 col / rDen col % 65536) + 1082226252662737067557776 * (r777 col / rDen col % 65536) + 1252811630770928802077296 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r294 col / rDen col % 65536) + 1208136384813365647581470 * (r787 col / rDen col % 65536) + 1203986816890457182688062 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r304 col / rDen col % 65536) + 929322581037344563863590 * (r797 col / rDen col % 65536) + 1367453167364062585732952 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r314 col / rDen col % 65536) + 1217013309580531159787628 * (r807 col / rDen col % 65536) + 1287117789251157513316992 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r324 col / rDen col % 65536) + 1250477489807528453725156 * (r817 col / rDen col % 65536) + 1189196094097354647257786 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r334 col / rDen col % 65536) + 1086019372407592434829696 * (r827 col / rDen col % 65536) + 1043118719098601043260416 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r344 col / rDen col % 65536) + 1197311396540140831075360 * (r837 col / rDen col % 65536) + 1194406737249049065886624 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r354 col / rDen col % 65536) + 1179115416165310395491750 * (r847 col / rDen col % 65536) + 1240501057740313519591292 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r364 col / rDen col % 65536) + 1196703985260471749262464 * (r857 col / rDen col % 65536) + 1263348605614058749701245 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r374 col / rDen col % 65536) + 1278123739147648429200349 * (r867 col / rDen col % 65536) + 1167709188711010410273394 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r384 col / rDen col % 65536) + 1611590591791514564731387 * (r877 col / rDen col % 65536) + 1323976259122809245395166 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r394 col / rDen col % 65536) + 687980859997476978754240 * (r887 col / rDen col % 65536) + 1299100497203221718825632 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r404 col / rDen col % 65536) + 1180658192300740174483774 * (r897 col / rDen col % 65536) + 1166177656203481721600218 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r414 col / rDen col % 65536) + 1214036975011769447413472 * (r907 col / rDen col % 65536) + 1223654793190321181190244 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r424 col / rDen col % 65536) + 1051701362782365037379294 * (r917 col / rDen col % 65536) + 1179697102206236425079810 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r434 col / rDen col % 65536) + 1201936358355443436549526 * (r927 col / rDen col % 65536) + 1288273876865069235276001 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r444 col / rDen col % 65536) + 1184073902403893227503127 * (r937 col / rDen col % 65536) + 1157204647792252704153916 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r454 col / rDen col % 65536) + 1357968416014595834109849 * (r947 col / rDen col % 65536) + 1084799812158740623474029 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r464 col / rDen col % 65536) + 1249145429701226318259682 * (r957 col / rDen col % 65536) + 1299600359195282453512606 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r474 col / rDen col % 65536) + 1181272825774752154296248 * (r967 col / rDen col % 65536) + 1165471842260021463424064 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r484 col / rDen col % 65536) + 1267328693120604468526624 * (r977 col / rDen col % 65536) + 1138091517220357687941328 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177479999655313204314054652 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_470 (col : Nat) : specialized470 col = jrNat 470 col := by
  rfl

def alphaSpecial470 (b : Nat) : Nat :=
  sumNat (fun j => (specialized470 (20*b+j) - if 470 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_470 (b : Nat) : alphaPart 470 b = alphaSpecial470 b := by
  unfold alphaPart alphaSpecial470
  simp only [specialized_correct_470]

theorem alpha_part_470_0 : alphaPart 470 0 = 5301180895870283836903224 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_1 : alphaPart 470 1 = 7077157333541048674205141 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_2 : alphaPart 470 2 = 5524606094866590831765136 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_3 : alphaPart 470 3 = 6863651505194953497246082 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_4 : alphaPart 470 4 = 6242663481406864348975299 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_5 : alphaPart 470 5 = 8148687645663228929302478 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_6 : alphaPart 470 6 = 6075858446610268291042685 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_7 : alphaPart 470 7 = 7274790699142866715311419 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_8 : alphaPart 470 8 = 4452806450148267516375536 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_9 : alphaPart 470 9 = 6237193001204507877435438 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_10 : alphaPart 470 10 = 6973506032504404138089274 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_11 : alphaPart 470 11 = 4752827289377555010002295 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_12 : alphaPart 470 12 = 6711347342902242437476928 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_13 : alphaPart 470 13 = 7571630576724290456009149 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_14 : alphaPart 470 14 = 5715699307766469109913591 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_15 : alphaPart 470 15 = 5721517045719001088986850 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_16 : alphaPart 470 16 = 5847544712307380848942135 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_17 : alphaPart 470 17 = 4488727723155929968720379 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_18 : alphaPart 470 18 = 7728794781771829409545587 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_19 : alphaPart 470 19 = 4307692632598298664305429 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_20 : alphaPart 470 20 = 5129464545250364626876938 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_21 : alphaPart 470 21 = 4388819842185044556000431 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_22 : alphaPart 470 22 = 5631866476429605224923293 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_23 : alphaPart 470 23 = 5947066513838411618007257 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_24 : alphaPart 470 24 = 6783425111369224738432629 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_25 : alphaPart 470 25 = 7565257770802715575926249 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_26 : alphaPart 470 26 = 7508220315538549146822213 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_27 : alphaPart 470 27 = 5916270250307356215378258 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_28 : alphaPart 470 28 = 5745959319273504630448274 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_29 : alphaPart 470 29 = 6599646131894920033024565 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_30 : alphaPart 470 30 = 4672825902420509403464402 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_31 : alphaPart 470 31 = 5444576676126574738555720 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_32 : alphaPart 470 32 = 6451475647028747341343334 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_33 : alphaPart 470 33 = 6042658305952601992666767 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_34 : alphaPart 470 34 = 5575113215698659000962393 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_35 : alphaPart 470 35 = 5118225600831294597897148 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_36 : alphaPart 470 36 = 4575779966942106998034831 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_37 : alphaPart 470 37 = 6371955500183839792580483 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_38 : alphaPart 470 38 = 5489597795907881648861072 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_39 : alphaPart 470 39 = 5822111198521351811386730 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_40 : alphaPart 470 40 = 5458471087551401703447426 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_41 : alphaPart 470 41 = 6818442813536135787828868 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_42 : alphaPart 470 42 = 6944204692674366222899929 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_43 : alphaPart 470 43 = 4437281306941824244537200 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_44 : alphaPart 470 44 = 6294549357333498642194674 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_45 : alphaPart 470 45 = 5395910237319285912426793 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_46 : alphaPart 470 46 = 6282404476408947340290947 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_47 : alphaPart 470 47 = 5976783228458828356293943 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_48 : alphaPart 470 48 = 6226994437400699316072069 := by
  rw [alpha_special_eq_470]
  decide +kernel
theorem alpha_part_470_49 : alphaPart 470 49 = 5880739997413720037711177 := by
  rw [alpha_special_eq_470]
  decide +kernel

def alphaValues470 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5301180895870283836903224 else (if b < 2 then 7077157333541048674205141 else 5524606094866590831765136)) else (if b < 4 then 6863651505194953497246082 else (if b < 5 then 6242663481406864348975299 else 8148687645663228929302478))) else (if b < 9 then (if b < 7 then 6075858446610268291042685 else (if b < 8 then 7274790699142866715311419 else 4452806450148267516375536)) else (if b < 10 then 6237193001204507877435438 else (if b < 11 then 6973506032504404138089274 else 4752827289377555010002295)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6711347342902242437476928 else (if b < 14 then 7571630576724290456009149 else 5715699307766469109913591)) else (if b < 16 then 5721517045719001088986850 else (if b < 17 then 5847544712307380848942135 else 4488727723155929968720379))) else (if b < 21 then (if b < 19 then 7728794781771829409545587 else (if b < 20 then 4307692632598298664305429 else 5129464545250364626876938)) else (if b < 23 then (if b < 22 then 4388819842185044556000431 else 5631866476429605224923293) else (if b < 24 then 5947066513838411618007257 else 6783425111369224738432629))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7565257770802715575926249 else (if b < 27 then 7508220315538549146822213 else 5916270250307356215378258)) else (if b < 29 then 5745959319273504630448274 else (if b < 30 then 6599646131894920033024565 else 4672825902420509403464402))) else (if b < 34 then (if b < 32 then 5444576676126574738555720 else (if b < 33 then 6451475647028747341343334 else 6042658305952601992666767)) else (if b < 35 then 5575113215698659000962393 else (if b < 36 then 5118225600831294597897148 else 4575779966942106998034831)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6371955500183839792580483 else (if b < 39 then 5489597795907881648861072 else 5822111198521351811386730)) else (if b < 41 then 5458471087551401703447426 else (if b < 42 then 6818442813536135787828868 else 6944204692674366222899929))) else (if b < 46 then (if b < 44 then 4437281306941824244537200 else (if b < 45 then 6294549357333498642194674 else 5395910237319285912426793)) else (if b < 48 then (if b < 47 then 6282404476408947340290947 else 5976783228458828356293943) else (if b < 49 then 6226994437400699316072069 else 5880739997413720037711177))))))

theorem alpha_row_470 : alphaRow 470 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 470 380000000000000000000000000 alphaValues470
  · intro b
    fin_cases b
    · exact alpha_part_470_0
    · exact alpha_part_470_1
    · exact alpha_part_470_2
    · exact alpha_part_470_3
    · exact alpha_part_470_4
    · exact alpha_part_470_5
    · exact alpha_part_470_6
    · exact alpha_part_470_7
    · exact alpha_part_470_8
    · exact alpha_part_470_9
    · exact alpha_part_470_10
    · exact alpha_part_470_11
    · exact alpha_part_470_12
    · exact alpha_part_470_13
    · exact alpha_part_470_14
    · exact alpha_part_470_15
    · exact alpha_part_470_16
    · exact alpha_part_470_17
    · exact alpha_part_470_18
    · exact alpha_part_470_19
    · exact alpha_part_470_20
    · exact alpha_part_470_21
    · exact alpha_part_470_22
    · exact alpha_part_470_23
    · exact alpha_part_470_24
    · exact alpha_part_470_25
    · exact alpha_part_470_26
    · exact alpha_part_470_27
    · exact alpha_part_470_28
    · exact alpha_part_470_29
    · exact alpha_part_470_30
    · exact alpha_part_470_31
    · exact alpha_part_470_32
    · exact alpha_part_470_33
    · exact alpha_part_470_34
    · exact alpha_part_470_35
    · exact alpha_part_470_36
    · exact alpha_part_470_37
    · exact alpha_part_470_38
    · exact alpha_part_470_39
    · exact alpha_part_470_40
    · exact alpha_part_470_41
    · exact alpha_part_470_42
    · exact alpha_part_470_43
    · exact alpha_part_470_44
    · exact alpha_part_470_45
    · exact alpha_part_470_46
    · exact alpha_part_470_47
    · exact alpha_part_470_48
    · exact alpha_part_470_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
