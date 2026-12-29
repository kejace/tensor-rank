module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized880 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r8 col / rDen col % 65536) + 1227644352038065745117392 * (r498 col / rDen col % 65536) + 1224478533055737985211218 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r18 col / rDen col % 65536) + 1263363578640564388651426 * (r508 col / rDen col % 65536) + 1269727589542793658514051 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r28 col / rDen col % 65536) + 1244598526878196697128120 * (r518 col / rDen col % 65536) + 977305013363403786450192 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r38 col / rDen col % 65536) + 1313844504324813351067690 * (r528 col / rDen col % 65536) + 1063587656380869191635236 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r48 col / rDen col % 65536) + 1243632355995158111302699 * (r538 col / rDen col % 65536) + 1224443055639913350183796 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r58 col / rDen col % 65536) + 1182294180078959716566566 * (r548 col / rDen col % 65536) + 1172029420316154833793298 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r68 col / rDen col % 65536) + 1295356903540529337976451 * (r558 col / rDen col % 65536) + 1269201748583878876936551 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r78 col / rDen col % 65536) + 1234854282086613571319788 * (r568 col / rDen col % 65536) + 1246280126060893637917408 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r88 col / rDen col % 65536) + 1244751907483640468781201 * (r578 col / rDen col % 65536) + 1181280120348952101371786 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r98 col / rDen col % 65536) + 1226284685691512688419312 * (r588 col / rDen col % 65536) + 1243349737389288888268044 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r108 col / rDen col % 65536) + 1203882700629832577315448 * (r598 col / rDen col % 65536) + 1218630542585419835789780 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r118 col / rDen col % 65536) + 1219705689494042401893266 * (r608 col / rDen col % 65536) + 1250873139436827901268932 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r128 col / rDen col % 65536) + 1162842450641173624474326 * (r618 col / rDen col % 65536) + 1249760680759328383855166 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r138 col / rDen col % 65536) + 1274485230095578035606544 * (r628 col / rDen col % 65536) + 1185056827315217859996688 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r148 col / rDen col % 65536) + 1147331792173480313212642 * (r638 col / rDen col % 65536) + 1185993182508546374234710 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r158 col / rDen col % 65536) + 1153432232338093040324616 * (r648 col / rDen col % 65536) + 1257829470148852732950486 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r168 col / rDen col % 65536) + 1266854633394697748807410 * (r658 col / rDen col % 65536) + 1364033684433327707277083 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r178 col / rDen col % 65536) + 1193399417140044215544070 * (r668 col / rDen col % 65536) + 1126489834979027044259779 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r188 col / rDen col % 65536) + 1090274919335516911038610 * (r678 col / rDen col % 65536) + 1090267115573329913295202 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r198 col / rDen col % 65536) + 1156044606745102232450860 * (r688 col / rDen col % 65536) + 1195650685550547848170284 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r208 col / rDen col % 65536) + 1203696211098286142352669 * (r698 col / rDen col % 65536) + 1230706659740067537536015 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r218 col / rDen col % 65536) + 1162572542455964756486721 * (r708 col / rDen col % 65536) + 1197290086367850854946661 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r228 col / rDen col % 65536) + 1186828075470890907318082 * (r718 col / rDen col % 65536) + 1163268937278349433648662 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r238 col / rDen col % 65536) + 1257509152533767017546480 * (r728 col / rDen col % 65536) + 1166462194598857802540506 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r248 col / rDen col % 65536) + 1165366163133544185284674 * (r738 col / rDen col % 65536) + 1132317220910423418376768 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r258 col / rDen col % 65536) + 1225140328654088094116491 * (r748 col / rDen col % 65536) + 1200792532576972335370401 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r268 col / rDen col % 65536) + 1206004892406870009552216 * (r758 col / rDen col % 65536) + 1206479437295847255957236 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r278 col / rDen col % 65536) + 1106279735480644940932564 * (r768 col / rDen col % 65536) + 1119295505921845176364672 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r288 col / rDen col % 65536) + 1141382924839509092402411 * (r778 col / rDen col % 65536) + 1281144573149008625346532 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r298 col / rDen col % 65536) + 1204778535126661015326698 * (r788 col / rDen col % 65536) + 1250136023499643588145618 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r308 col / rDen col % 65536) + 1233247993184761915728573 * (r798 col / rDen col % 65536) + 1219961215794668462257486 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r318 col / rDen col % 65536) + 1201420155373584490014517 * (r808 col / rDen col % 65536) + 1169014536629820063178867 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r328 col / rDen col % 65536) + 1248036711609254264700256 * (r818 col / rDen col % 65536) + 1150393823493255665664656 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r338 col / rDen col % 65536) + 1300765112776481372476897 * (r828 col / rDen col % 65536) + 1104747437178137715323989 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r348 col / rDen col % 65536) + 1289939275759963926009565 * (r838 col / rDen col % 65536) + 1412759071131873607733692 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r358 col / rDen col % 65536) + 1100021780858137506473964 * (r848 col / rDen col % 65536) + 1336172797145175492353208 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r368 col / rDen col % 65536) + 1205185228743544125354624 * (r858 col / rDen col % 65536) + 1193888933231312797623179 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r378 col / rDen col % 65536) + 1070967248663367951774253 * (r868 col / rDen col % 65536) + 1330359088860785620666789 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r388 col / rDen col % 65536) + 1017719743989241659520174 * (r878 col / rDen col % 65536) + 1104652951938383530559458 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r398 col / rDen col % 65536) + 1387448719857766183615900 * (r888 col / rDen col % 65536) + 1137790979210010795547435 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r408 col / rDen col % 65536) + 1145242098853163938861756 * (r898 col / rDen col % 65536) + 1172348895962826886151776 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r418 col / rDen col % 65536) + 1202591978204493396251232 * (r908 col / rDen col % 65536) + 1050203447990125861514408 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r428 col / rDen col % 65536) + 1112230014336708619444171 * (r918 col / rDen col % 65536) + 1174431103299354270653821 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r438 col / rDen col % 65536) + 1184164954320314951528176 * (r928 col / rDen col % 65536) + 1040129867835632938746976 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r448 col / rDen col % 65536) + 1268203490172024650639563 * (r938 col / rDen col % 65536) + 1207690689679429655409601 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r458 col / rDen col % 65536) + 1170929100228098015929565 * (r948 col / rDen col % 65536) + 1225750480706781373187107 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r468 col / rDen col % 65536) + 1195327799999503192919560 * (r958 col / rDen col % 65536) + 1181355752113074696977376 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r478 col / rDen col % 65536) + 1245398952966478779935687 * (r968 col / rDen col % 65536) + 1219369236586357838036287 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r488 col / rDen col % 65536) + 1253239027071991550642708 * (r978 col / rDen col % 65536) + 1217206676656207294499954 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177167821878033791242954461 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_880 (col : Nat) : specialized880 col = jrNat 880 col := by
  rfl

def alphaSpecial880 (b : Nat) : Nat :=
  sumNat (fun j => (specialized880 (20*b+j) - if 880 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_880 (b : Nat) : alphaPart 880 b = alphaSpecial880 b := by
  unfold alphaPart alphaSpecial880
  simp only [specialized_correct_880]

theorem alpha_part_880_0 : alphaPart 880 0 = 4944504882189523654862168 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_1 : alphaPart 880 1 = 5514459405427865562510743 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_2 : alphaPart 880 2 = 4596243030133182888262734 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_3 : alphaPart 880 3 = 5256694704859555520027198 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_4 : alphaPart 880 4 = 5620947784978800174086089 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_5 : alphaPart 880 5 = 4205867358511348805737700 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_6 : alphaPart 880 6 = 4001693872849779903020917 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_7 : alphaPart 880 7 = 6659623673025319023488621 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_8 : alphaPart 880 8 = 4806900130508623494700581 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_9 : alphaPart 880 9 = 4917180322137115181106782 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_10 : alphaPart 880 10 = 6686370763964316992139368 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_11 : alphaPart 880 11 = 4439639454514620065715718 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_12 : alphaPart 880 12 = 4664330970130532428902578 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_13 : alphaPart 880 13 = 3849942882668888396312071 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_14 : alphaPart 880 14 = 4004844626509547572378155 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_15 : alphaPart 880 15 = 5792867890698039297930459 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_16 : alphaPart 880 16 = 5052553517695666718368980 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_17 : alphaPart 880 17 = 4438675465843220266485761 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_18 : alphaPart 880 18 = 5871577573532031786695713 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_19 : alphaPart 880 19 = 7366931722121500187660946 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_20 : alphaPart 880 20 = 5063985832059266767115379 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_21 : alphaPart 880 21 = 4312785613484880673273556 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_22 : alphaPart 880 22 = 4844460207179977361224842 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_23 : alphaPart 880 23 = 4422435867025324104821553 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_24 : alphaPart 880 24 = 5177169106689230735810320 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_25 : alphaPart 880 25 = 4214470471654027654549558 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_26 : alphaPart 880 26 = 4141833699106618547282000 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_27 : alphaPart 880 27 = 5330814662595095387495812 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_28 : alphaPart 880 28 = 4502933510307175320794009 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_29 : alphaPart 880 29 = 4351180488170038804922248 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_30 : alphaPart 880 30 = 4388075321901149922702667 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_31 : alphaPart 880 31 = 4537713718684575631365337 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_32 : alphaPart 880 32 = 5511298393905845044651575 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_33 : alphaPart 880 33 = 4361080458432427123335346 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_34 : alphaPart 880 34 = 5423222059647425947473261 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_35 : alphaPart 880 35 = 3862266623608755438567034 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_36 : alphaPart 880 36 = 5700534429694042451471844 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_37 : alphaPart 880 37 = 5801125890210689874696793 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_38 : alphaPart 880 38 = 5445611532925958056355087 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_39 : alphaPart 880 39 = 5516744368071318766520063 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_40 : alphaPart 880 40 = 5893187186588578438240733 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_41 : alphaPart 880 41 = 4757485705253030696961835 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_42 : alphaPart 880 42 = 5348108498824938013799614 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_43 : alphaPart 880 43 = 3550524827450187616839194 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_44 : alphaPart 880 44 = 4959015727942823145557840 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_45 : alphaPart 880 45 = 4316735304382775745406366 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_46 : alphaPart 880 46 = 4672662983370898182063260 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_47 : alphaPart 880 47 = 5913418384426632664672886 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_48 : alphaPart 880 48 = 6343656061373653410631788 := by
  rw [alpha_special_eq_880]
  decide +kernel
theorem alpha_part_880_49 : alphaPart 880 49 = 5509462876525084814420541 := by
  rw [alpha_special_eq_880]
  decide +kernel

def alphaValues880 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4944504882189523654862168 else (if b < 2 then 5514459405427865562510743 else 4596243030133182888262734)) else (if b < 4 then 5256694704859555520027198 else (if b < 5 then 5620947784978800174086089 else 4205867358511348805737700))) else (if b < 9 then (if b < 7 then 4001693872849779903020917 else (if b < 8 then 6659623673025319023488621 else 4806900130508623494700581)) else (if b < 10 then 4917180322137115181106782 else (if b < 11 then 6686370763964316992139368 else 4439639454514620065715718)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4664330970130532428902578 else (if b < 14 then 3849942882668888396312071 else 4004844626509547572378155)) else (if b < 16 then 5792867890698039297930459 else (if b < 17 then 5052553517695666718368980 else 4438675465843220266485761))) else (if b < 21 then (if b < 19 then 5871577573532031786695713 else (if b < 20 then 7366931722121500187660946 else 5063985832059266767115379)) else (if b < 23 then (if b < 22 then 4312785613484880673273556 else 4844460207179977361224842) else (if b < 24 then 4422435867025324104821553 else 5177169106689230735810320))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4214470471654027654549558 else (if b < 27 then 4141833699106618547282000 else 5330814662595095387495812)) else (if b < 29 then 4502933510307175320794009 else (if b < 30 then 4351180488170038804922248 else 4388075321901149922702667))) else (if b < 34 then (if b < 32 then 4537713718684575631365337 else (if b < 33 then 5511298393905845044651575 else 4361080458432427123335346)) else (if b < 35 then 5423222059647425947473261 else (if b < 36 then 3862266623608755438567034 else 5700534429694042451471844)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5801125890210689874696793 else (if b < 39 then 5445611532925958056355087 else 5516744368071318766520063)) else (if b < 41 then 5893187186588578438240733 else (if b < 42 then 4757485705253030696961835 else 5348108498824938013799614))) else (if b < 46 then (if b < 44 then 3550524827450187616839194 else (if b < 45 then 4959015727942823145557840 else 4316735304382775745406366)) else (if b < 48 then (if b < 47 then 4672662983370898182063260 else 5913418384426632664672886) else (if b < 49 then 6343656061373653410631788 else 5509462876525084814420541))))))

theorem alpha_row_880 : alphaRow 880 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 880 380000000000000000000000000 alphaValues880
  · intro b
    fin_cases b
    · exact alpha_part_880_0
    · exact alpha_part_880_1
    · exact alpha_part_880_2
    · exact alpha_part_880_3
    · exact alpha_part_880_4
    · exact alpha_part_880_5
    · exact alpha_part_880_6
    · exact alpha_part_880_7
    · exact alpha_part_880_8
    · exact alpha_part_880_9
    · exact alpha_part_880_10
    · exact alpha_part_880_11
    · exact alpha_part_880_12
    · exact alpha_part_880_13
    · exact alpha_part_880_14
    · exact alpha_part_880_15
    · exact alpha_part_880_16
    · exact alpha_part_880_17
    · exact alpha_part_880_18
    · exact alpha_part_880_19
    · exact alpha_part_880_20
    · exact alpha_part_880_21
    · exact alpha_part_880_22
    · exact alpha_part_880_23
    · exact alpha_part_880_24
    · exact alpha_part_880_25
    · exact alpha_part_880_26
    · exact alpha_part_880_27
    · exact alpha_part_880_28
    · exact alpha_part_880_29
    · exact alpha_part_880_30
    · exact alpha_part_880_31
    · exact alpha_part_880_32
    · exact alpha_part_880_33
    · exact alpha_part_880_34
    · exact alpha_part_880_35
    · exact alpha_part_880_36
    · exact alpha_part_880_37
    · exact alpha_part_880_38
    · exact alpha_part_880_39
    · exact alpha_part_880_40
    · exact alpha_part_880_41
    · exact alpha_part_880_42
    · exact alpha_part_880_43
    · exact alpha_part_880_44
    · exact alpha_part_880_45
    · exact alpha_part_880_46
    · exact alpha_part_880_47
    · exact alpha_part_880_48
    · exact alpha_part_880_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
