module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized580 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r498 col / rDen col % 65536) + 1267820752054374315533110 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r508 col / rDen col % 65536) + 1223197817033493363935038 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r518 col / rDen col % 65536) + 1328953908759945809255510 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r528 col / rDen col % 65536) + 1278174560656320435763786 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r538 col / rDen col % 65536) + 1199772311097142836399316 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r548 col / rDen col % 65536) + 1263891241943382242175916 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r558 col / rDen col % 65536) + 1169953890461744252825271 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r568 col / rDen col % 65536) + 1302506272540121297918976 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r578 col / rDen col % 65536) + 1153564206995447690229328 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r588 col / rDen col % 65536) + 1204980808149525163277836 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r598 col / rDen col % 65536) + 1278452369858567045289936 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r608 col / rDen col % 65536) + 988851836441216658981910 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r618 col / rDen col % 65536) + 1220441035628327017085967 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r628 col / rDen col % 65536) + 1180408353469513279808557 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r638 col / rDen col % 65536) + 1181650591863221588283938 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r648 col / rDen col % 65536) + 1110006675850750058571368 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r658 col / rDen col % 65536) + 1497272026320339343429928 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r668 col / rDen col % 65536) + 1183491325998637148627932 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r678 col / rDen col % 65536) + 1054938814061394890446165 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r688 col / rDen col % 65536) + 1213519369272157086851142 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r698 col / rDen col % 65536) + 1210921458122602851368998 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r708 col / rDen col % 65536) + 1150406961193809976097605 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r718 col / rDen col % 65536) + 1168416785911761211511602 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r728 col / rDen col % 65536) + 1165819966145632221753366 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r738 col / rDen col % 65536) + 1053125471490052158482816 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r748 col / rDen col % 65536) + 1172839030966447703611771 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r758 col / rDen col % 65536) + 1208744251827933422724058 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r768 col / rDen col % 65536) + 1176245208284226255584704 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r778 col / rDen col % 65536) + 1282894344884692461459748 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r788 col / rDen col % 65536) + 1285507596430512723427170 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r798 col / rDen col % 65536) + 1204642302456472696173766 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r808 col / rDen col % 65536) + 1284068123951893974328513 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r818 col / rDen col % 65536) + 1163382081944934112154319 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r828 col / rDen col % 65536) + 1263872953305917610606844 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r838 col / rDen col % 65536) + 1457004303395194703446984 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r848 col / rDen col % 65536) + 1263363669718879601629836 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r858 col / rDen col % 65536) + 1214676116119599040067114 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r868 col / rDen col % 65536) + 1340290499175459612392915 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r878 col / rDen col % 65536) + 1259760586651955416282402 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r888 col / rDen col % 65536) + 1254546159059567584744969 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r898 col / rDen col % 65536) + 1227893628321804730051576 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r908 col / rDen col % 65536) + 1054902335286615665912760 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r918 col / rDen col % 65536) + 1134576039394246824832866 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r928 col / rDen col % 65536) + 1351577403149171804248060 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r938 col / rDen col % 65536) + 1208920017069364140013276 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r948 col / rDen col % 65536) + 1207225823614359416370487 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r958 col / rDen col % 65536) + 1195218120780813001978276 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r968 col / rDen col % 65536) + 1216788715809264930031741 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r978 col / rDen col % 65536) + 1175911694403054243089862 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177745821039572822864677921 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_580 (col : Nat) : specialized580 col = jrNat 580 col := by
  rfl

def alphaSpecial580 (b : Nat) : Nat :=
  sumNat (fun j => (specialized580 (20*b+j) - if 580 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_580 (b : Nat) : alphaPart 580 b = alphaSpecial580 b := by
  unfold alphaPart alphaSpecial580
  simp only [specialized_correct_580]

theorem alpha_part_580_0 : alphaPart 580 0 = 5569689899850349826298181 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_1 : alphaPart 580 1 = 5517305135950769787008466 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_2 : alphaPart 580 2 = 4484555160526546074011677 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_3 : alphaPart 580 3 = 7849329148270633698623163 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_4 : alphaPart 580 4 = 4932317596716867256182040 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_5 : alphaPart 580 5 = 6935935019261659136717500 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_6 : alphaPart 580 6 = 5422012081965642660471127 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_7 : alphaPart 580 7 = 6830391160661009286106849 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_8 : alphaPart 580 8 = 4975441512344814822352023 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_9 : alphaPart 580 9 = 6432375410803704365902651 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_10 : alphaPart 580 10 = 4045048197517823560031879 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_11 : alphaPart 580 11 = 7188753508610631724889505 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_12 : alphaPart 580 12 = 5643942622364058839414940 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_13 : alphaPart 580 13 = 4984876794375522290637174 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_14 : alphaPart 580 14 = 4958024791707636770523047 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_15 : alphaPart 580 15 = 4563790847024413360705658 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_16 : alphaPart 580 16 = 5065710971789924414093140 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_17 : alphaPart 580 17 = 5879248718243892948824122 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_18 : alphaPart 580 18 = 4338507353614241543049381 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_19 : alphaPart 580 19 = 4691853692120623501449265 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_20 : alphaPart 580 20 = 5131764980763800189675883 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_21 : alphaPart 580 21 = 5798713588222889523126683 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_22 : alphaPart 580 22 = 6191690678156660288020486 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_23 : alphaPart 580 23 = 6771199729039447395005225 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_24 : alphaPart 580 24 = 5378952744195034328559617 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_25 : alphaPart 580 25 = 4878602780594811129592810 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_26 : alphaPart 580 26 = 4347556716400052147992367 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_27 : alphaPart 580 27 = 5329473265213982648174097 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_28 : alphaPart 580 28 = 7296623652976438245743827 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_29 : alphaPart 580 29 = 5302182099511465458416032 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_30 : alphaPart 580 30 = 3258041033977200684374995 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_31 : alphaPart 580 31 = 5918950593561642999578577 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_32 : alphaPart 580 32 = 4695246979904336359970989 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_33 : alphaPart 580 33 = 5174882854711994700309044 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_34 : alphaPart 580 34 = 5008809669760395132724088 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_35 : alphaPart 580 35 = 5367971050951843046948212 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_36 : alphaPart 580 36 = 6182015666276228547914191 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_37 : alphaPart 580 37 = 5370164001329296747961244 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_38 : alphaPart 580 38 = 5283792575554550747748796 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_39 : alphaPart 580 39 = 4087862861574576423346769 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_40 : alphaPart 580 40 = 5338982081251512753426121 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_41 : alphaPart 580 41 = 3760091782481782843582756 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_42 : alphaPart 580 42 = 4751759974672493413577999 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_43 : alphaPart 580 43 = 6870325062974566278660190 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_44 : alphaPart 580 44 = 5539684795988010391599207 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_45 : alphaPart 580 45 = 5020909699339445780318191 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_46 : alphaPart 580 46 = 5367649707693058273911098 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_47 : alphaPart 580 47 = 5344471593010033394128333 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_48 : alphaPart 580 48 = 5611398222659939804283403 := by
  rw [alpha_special_eq_580]
  decide +kernel
theorem alpha_part_580_49 : alphaPart 580 49 = 5368256042826259987950896 := by
  rw [alpha_special_eq_580]
  decide +kernel

def alphaValues580 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5569689899850349826298181 else (if b < 2 then 5517305135950769787008466 else 4484555160526546074011677)) else (if b < 4 then 7849329148270633698623163 else (if b < 5 then 4932317596716867256182040 else 6935935019261659136717500))) else (if b < 9 then (if b < 7 then 5422012081965642660471127 else (if b < 8 then 6830391160661009286106849 else 4975441512344814822352023)) else (if b < 10 then 6432375410803704365902651 else (if b < 11 then 4045048197517823560031879 else 7188753508610631724889505)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5643942622364058839414940 else (if b < 14 then 4984876794375522290637174 else 4958024791707636770523047)) else (if b < 16 then 4563790847024413360705658 else (if b < 17 then 5065710971789924414093140 else 5879248718243892948824122))) else (if b < 21 then (if b < 19 then 4338507353614241543049381 else (if b < 20 then 4691853692120623501449265 else 5131764980763800189675883)) else (if b < 23 then (if b < 22 then 5798713588222889523126683 else 6191690678156660288020486) else (if b < 24 then 6771199729039447395005225 else 5378952744195034328559617))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4878602780594811129592810 else (if b < 27 then 4347556716400052147992367 else 5329473265213982648174097)) else (if b < 29 then 7296623652976438245743827 else (if b < 30 then 5302182099511465458416032 else 3258041033977200684374995))) else (if b < 34 then (if b < 32 then 5918950593561642999578577 else (if b < 33 then 4695246979904336359970989 else 5174882854711994700309044)) else (if b < 35 then 5008809669760395132724088 else (if b < 36 then 5367971050951843046948212 else 6182015666276228547914191)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5370164001329296747961244 else (if b < 39 then 5283792575554550747748796 else 4087862861574576423346769)) else (if b < 41 then 5338982081251512753426121 else (if b < 42 then 3760091782481782843582756 else 4751759974672493413577999))) else (if b < 46 then (if b < 44 then 6870325062974566278660190 else (if b < 45 then 5539684795988010391599207 else 5020909699339445780318191)) else (if b < 48 then (if b < 47 then 5367649707693058273911098 else 5344471593010033394128333) else (if b < 49 then 5611398222659939804283403 else 5368256042826259987950896))))))

theorem alpha_row_580 : alphaRow 580 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 580 380000000000000000000000000 alphaValues580
  · intro b
    fin_cases b
    · exact alpha_part_580_0
    · exact alpha_part_580_1
    · exact alpha_part_580_2
    · exact alpha_part_580_3
    · exact alpha_part_580_4
    · exact alpha_part_580_5
    · exact alpha_part_580_6
    · exact alpha_part_580_7
    · exact alpha_part_580_8
    · exact alpha_part_580_9
    · exact alpha_part_580_10
    · exact alpha_part_580_11
    · exact alpha_part_580_12
    · exact alpha_part_580_13
    · exact alpha_part_580_14
    · exact alpha_part_580_15
    · exact alpha_part_580_16
    · exact alpha_part_580_17
    · exact alpha_part_580_18
    · exact alpha_part_580_19
    · exact alpha_part_580_20
    · exact alpha_part_580_21
    · exact alpha_part_580_22
    · exact alpha_part_580_23
    · exact alpha_part_580_24
    · exact alpha_part_580_25
    · exact alpha_part_580_26
    · exact alpha_part_580_27
    · exact alpha_part_580_28
    · exact alpha_part_580_29
    · exact alpha_part_580_30
    · exact alpha_part_580_31
    · exact alpha_part_580_32
    · exact alpha_part_580_33
    · exact alpha_part_580_34
    · exact alpha_part_580_35
    · exact alpha_part_580_36
    · exact alpha_part_580_37
    · exact alpha_part_580_38
    · exact alpha_part_580_39
    · exact alpha_part_580_40
    · exact alpha_part_580_41
    · exact alpha_part_580_42
    · exact alpha_part_580_43
    · exact alpha_part_580_44
    · exact alpha_part_580_45
    · exact alpha_part_580_46
    · exact alpha_part_580_47
    · exact alpha_part_580_48
    · exact alpha_part_580_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
