module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized560 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r496 col / rDen col % 65536) + 1088656703358639345711496 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r506 col / rDen col % 65536) + 1205121258516750967548494 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r516 col / rDen col % 65536) + 1285999293630731198049395 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r526 col / rDen col % 65536) + 1174505909679991356386215 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r536 col / rDen col % 65536) + 1256170081467899869146049 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r546 col / rDen col % 65536) + 1014305510219701906641856 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r556 col / rDen col % 65536) + 1281001336625697511485663 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r566 col / rDen col % 65536) + 1154812814150858654274176 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r576 col / rDen col % 65536) + 1325926492396140089555536 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r586 col / rDen col % 65536) + 1211121559948143775105111 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r596 col / rDen col % 65536) + 1288530292386103737993616 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r606 col / rDen col % 65536) + 1284577289629706188481674 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r616 col / rDen col % 65536) + 1191210361565064967275055 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r626 col / rDen col % 65536) + 1334322409667851807691354 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r636 col / rDen col % 65536) + 1220639699086308107221052 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r646 col / rDen col % 65536) + 806846502425077116265792 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r656 col / rDen col % 65536) + 1358138579787127548319720 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r666 col / rDen col % 65536) + 1235107428446232974898904 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r676 col / rDen col % 65536) + 1144943800546564678808824 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r686 col / rDen col % 65536) + 1191176588234908260533244 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r696 col / rDen col % 65536) + 1208915572932990253177474 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r706 col / rDen col % 65536) + 1079460527578989943516186 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r716 col / rDen col % 65536) + 1228331834009247081198682 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r726 col / rDen col % 65536) + 1155394030167880203983728 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r736 col / rDen col % 65536) + 1177121890297859176112156 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r746 col / rDen col % 65536) + 1244111444925711578833873 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r756 col / rDen col % 65536) + 1208935473204892226147728 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r766 col / rDen col % 65536) + 1197299747127008923570636 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r776 col / rDen col % 65536) + 1322011071574748151877341 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r786 col / rDen col % 65536) + 1199883437756503237105708 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r796 col / rDen col % 65536) + 1216789867881547920714532 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r806 col / rDen col % 65536) + 981651047022959463068422 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r816 col / rDen col % 65536) + 1229288025525807127024742 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r826 col / rDen col % 65536) + 1185165461410078317033812 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r836 col / rDen col % 65536) + 1356809592323552430721524 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r846 col / rDen col % 65536) + 1221038769398088253919881 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r856 col / rDen col % 65536) + 1205373211076689630623748 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r866 col / rDen col % 65536) + 1236360830549463586131502 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r876 col / rDen col % 65536) + 1125356136292215696609378 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r886 col / rDen col % 65536) + 1107594840637461617227726 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r896 col / rDen col % 65536) + 1146729490306995318960581 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r906 col / rDen col % 65536) + 1126278728073764445562937 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r916 col / rDen col % 65536) + 1105853417141056266092416 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r926 col / rDen col % 65536) + 1402860681522568720529183 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r936 col / rDen col % 65536) + 1208514621075113095079212 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r946 col / rDen col % 65536) + 1209217009209172420121544 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r956 col / rDen col % 65536) + 1214389766102060781789148 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r966 col / rDen col % 65536) + 1125890240581299981754221 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r976 col / rDen col % 65536) + 742286053960587572875770 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 176346902938652482700725794 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_560 (col : Nat) : specialized560 col = jrNat 560 col := by
  rfl

def alphaSpecial560 (b : Nat) : Nat :=
  sumNat (fun j => (specialized560 (20*b+j) - if 560 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_560 (b : Nat) : alphaPart 560 b = alphaSpecial560 b := by
  unfold alphaPart alphaSpecial560
  simp only [specialized_correct_560]

theorem alpha_part_560_0 : alphaPart 560 0 = 5335660870640314295491655 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_1 : alphaPart 560 1 = 8638704341069488872570351 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_2 : alphaPart 560 2 = 7051071343552775942984795 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_3 : alphaPart 560 3 = 6803224266717530022430644 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_4 : alphaPart 560 4 = 6786216345724264153104081 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_5 : alphaPart 560 5 = 7015953371860104165028170 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_6 : alphaPart 560 6 = 5727157487777294358171992 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_7 : alphaPart 560 7 = 7108020054409793787856864 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_8 : alphaPart 560 8 = 6047034414892830802127852 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_9 : alphaPart 560 9 = 6300825302572887569719152 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_10 : alphaPart 560 10 = 5440152001217562771475552 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_11 : alphaPart 560 11 = 7991234410241630369414582 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_12 : alphaPart 560 12 = 4032380037396676980711256 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_13 : alphaPart 560 13 = 6969523355600731984818820 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_14 : alphaPart 560 14 = 6058301692725167408999916 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_15 : alphaPart 560 15 = 6235397267145636566480209 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_16 : alphaPart 560 16 = 4916238877624539770949919 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_17 : alphaPart 560 17 = 4926827439084997824676115 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_18 : alphaPart 560 18 = 8218307479198714000982604 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_19 : alphaPart 560 19 = 6828067849301354645626755 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_20 : alphaPart 560 20 = 6572315100281695846454900 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_21 : alphaPart 560 21 = 6690340483016453070007595 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_22 : alphaPart 560 22 = 5076252293642931084233607 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_23 : alphaPart 560 23 = 7348341940736892608402877 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_24 : alphaPart 560 24 = 4135923076331098858029300 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_25 : alphaPart 560 25 = 5502223583661376163420495 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_26 : alphaPart 560 26 = 6574212922772842962402632 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_27 : alphaPart 560 27 = 5956122217537570159617525 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_28 : alphaPart 560 28 = 7488462998732333586169755 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_29 : alphaPart 560 29 = 6882448374241581520684356 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_30 : alphaPart 560 30 = 9418965898966449711599529 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_31 : alphaPart 560 31 = 6196749891309336847115284 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_32 : alphaPart 560 32 = 6190360650055557797424749 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_33 : alphaPart 560 33 = 7266516484862448785833787 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_34 : alphaPart 560 34 = 6828495248723701020796556 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_35 : alphaPart 560 35 = 7058071040482502962646556 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_36 : alphaPart 560 36 = 5747404299166422324675318 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_37 : alphaPart 560 37 = 7711916378720793229036510 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_38 : alphaPart 560 38 = 5785644523486774854926611 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_39 : alphaPart 560 39 = 7330379156138180180357220 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_40 : alphaPart 560 40 = 7110897038590327590290923 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_41 : alphaPart 560 41 = 5621844160282740856631140 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_42 : alphaPart 560 42 = 5668013052230086061849641 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_43 : alphaPart 560 43 = 5630053551961827231165938 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_44 : alphaPart 560 44 = 7125247905326139211671023 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_45 : alphaPart 560 45 = 5709725597087321120739697 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_46 : alphaPart 560 46 = 7739662811068706551412181 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_47 : alphaPart 560 47 = 6272786839875633318547547 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_48 : alphaPart 560 48 = 6599160966794847128389115 := by
  rw [alpha_special_eq_560]
  decide +kernel
theorem alpha_part_560_49 : alphaPart 560 49 = 7230764127130159910818282 := by
  rw [alpha_special_eq_560]
  decide +kernel

def alphaValues560 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5335660870640314295491655 else (if b < 2 then 8638704341069488872570351 else 7051071343552775942984795)) else (if b < 4 then 6803224266717530022430644 else (if b < 5 then 6786216345724264153104081 else 7015953371860104165028170))) else (if b < 9 then (if b < 7 then 5727157487777294358171992 else (if b < 8 then 7108020054409793787856864 else 6047034414892830802127852)) else (if b < 10 then 6300825302572887569719152 else (if b < 11 then 5440152001217562771475552 else 7991234410241630369414582)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4032380037396676980711256 else (if b < 14 then 6969523355600731984818820 else 6058301692725167408999916)) else (if b < 16 then 6235397267145636566480209 else (if b < 17 then 4916238877624539770949919 else 4926827439084997824676115))) else (if b < 21 then (if b < 19 then 8218307479198714000982604 else (if b < 20 then 6828067849301354645626755 else 6572315100281695846454900)) else (if b < 23 then (if b < 22 then 6690340483016453070007595 else 5076252293642931084233607) else (if b < 24 then 7348341940736892608402877 else 4135923076331098858029300))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5502223583661376163420495 else (if b < 27 then 6574212922772842962402632 else 5956122217537570159617525)) else (if b < 29 then 7488462998732333586169755 else (if b < 30 then 6882448374241581520684356 else 9418965898966449711599529))) else (if b < 34 then (if b < 32 then 6196749891309336847115284 else (if b < 33 then 6190360650055557797424749 else 7266516484862448785833787)) else (if b < 35 then 6828495248723701020796556 else (if b < 36 then 7058071040482502962646556 else 5747404299166422324675318)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7711916378720793229036510 else (if b < 39 then 5785644523486774854926611 else 7330379156138180180357220)) else (if b < 41 then 7110897038590327590290923 else (if b < 42 then 5621844160282740856631140 else 5668013052230086061849641))) else (if b < 46 then (if b < 44 then 5630053551961827231165938 else (if b < 45 then 7125247905326139211671023 else 5709725597087321120739697)) else (if b < 48 then (if b < 47 then 7739662811068706551412181 else 6272786839875633318547547) else (if b < 49 then 6599160966794847128389115 else 7230764127130159910818282))))))

theorem alpha_row_560 : alphaRow 560 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 560 380000000000000000000000000 alphaValues560
  · intro b
    fin_cases b
    · exact alpha_part_560_0
    · exact alpha_part_560_1
    · exact alpha_part_560_2
    · exact alpha_part_560_3
    · exact alpha_part_560_4
    · exact alpha_part_560_5
    · exact alpha_part_560_6
    · exact alpha_part_560_7
    · exact alpha_part_560_8
    · exact alpha_part_560_9
    · exact alpha_part_560_10
    · exact alpha_part_560_11
    · exact alpha_part_560_12
    · exact alpha_part_560_13
    · exact alpha_part_560_14
    · exact alpha_part_560_15
    · exact alpha_part_560_16
    · exact alpha_part_560_17
    · exact alpha_part_560_18
    · exact alpha_part_560_19
    · exact alpha_part_560_20
    · exact alpha_part_560_21
    · exact alpha_part_560_22
    · exact alpha_part_560_23
    · exact alpha_part_560_24
    · exact alpha_part_560_25
    · exact alpha_part_560_26
    · exact alpha_part_560_27
    · exact alpha_part_560_28
    · exact alpha_part_560_29
    · exact alpha_part_560_30
    · exact alpha_part_560_31
    · exact alpha_part_560_32
    · exact alpha_part_560_33
    · exact alpha_part_560_34
    · exact alpha_part_560_35
    · exact alpha_part_560_36
    · exact alpha_part_560_37
    · exact alpha_part_560_38
    · exact alpha_part_560_39
    · exact alpha_part_560_40
    · exact alpha_part_560_41
    · exact alpha_part_560_42
    · exact alpha_part_560_43
    · exact alpha_part_560_44
    · exact alpha_part_560_45
    · exact alpha_part_560_46
    · exact alpha_part_560_47
    · exact alpha_part_560_48
    · exact alpha_part_560_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
