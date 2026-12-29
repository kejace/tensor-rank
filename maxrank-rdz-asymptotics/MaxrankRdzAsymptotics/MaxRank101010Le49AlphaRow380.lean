module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized380 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262722356436451845094248 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r980 col / rDen col % 65536))) + (1226877362087150404689862 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r990 col / rDen col % 65536))) + (1192521567023603089759390 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1000 col / rDen col % 65536))) + (924844997905792763391466 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1010 col / rDen col % 65536))) + (1216666500138195202487036 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1020 col / rDen col % 65536))) + (1216703760526479762703171 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1030 col / rDen col % 65536))) + (1232859053755618773809061 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1040 col / rDen col % 65536))) + (1225018407499844728554912 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1050 col / rDen col % 65536))) + (1147330806158169615897066 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1060 col / rDen col % 65536))) + (1223563970799865434594624 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1070 col / rDen col % 65536))) + (1153264039107128681519574 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1080 col / rDen col % 65536))) + (1275515227609735571440066 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1090 col / rDen col % 65536))) + (1184777401718128422822861 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1100 col / rDen col % 65536))) + (1184881269768990854236537 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1110 col / rDen col % 65536))) + (1288668169125653683445932 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1120 col / rDen col % 65536))) + (1186989830018022296376332 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1130 col / rDen col % 65536))) + (1361282840330657244237238 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1140 col / rDen col % 65536))) + (1228607604447403031047938 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1150 col / rDen col % 65536))) + (1482913523386329557736937 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1160 col / rDen col % 65536))) + (1268134599807620380133593 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1170 col / rDen col % 65536))) + (1195997664068295372539619 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1180 col / rDen col % 65536))) + (1338904339163800207019293 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1190 col / rDen col % 65536))) + (1261258411178595003315667 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1200 col / rDen col % 65536))) + (1153110185498578663619096 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1210 col / rDen col % 65536))) + (1300781631995440207915552 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1220 col / rDen col % 65536))) + (1202052051869663368867891 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1230 col / rDen col % 65536))) + (1219317203608701242338680 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1240 col / rDen col % 65536))) + (1222877749286989862197024 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1250 col / rDen col % 65536))) + (1143470137966225043686636 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1260 col / rDen col % 65536))) + (1186493881078110334288997 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1270 col / rDen col % 65536))) + (1363353632135633656947046 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1280 col / rDen col % 65536))) + (1212448561489660799199095 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1290 col / rDen col % 65536))) + (1147607988376000337829622 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1300 col / rDen col % 65536))) + (918194790915468193376629 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1310 col / rDen col % 65536))) + (1404100136309455100453260 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1320 col / rDen col % 65536))) + (1187767277772955074418280 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1330 col / rDen col % 65536))) + (1213574325002253609697152 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1340 col / rDen col % 65536))) + (857072370876420028386345 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1350 col / rDen col % 65536))) + (1425247951862884643776687 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1360 col / rDen col % 65536))) + (1015471530588241614950932 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1370 col / rDen col % 65536))) + (1215827280031959286343656 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1380 col / rDen col % 65536))) + (1228189440350694878463744 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1390 col / rDen col % 65536))) + (1386243940448803038513927 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1400 col / rDen col % 65536))) + (1219669797993763385751016 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1410 col / rDen col % 65536))) + (1208235683432159567824651 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1420 col / rDen col % 65536))) + (1166359309827188203424215 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1430 col / rDen col % 65536))) + (1229250973736510591432476 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1440 col / rDen col % 65536))) + (1210886066051706194146777 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1450 col / rDen col % 65536))) + (1221009059797678052415242 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177890058422432516166447867 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_380 (col : Nat) : specialized380 col = jrNat 380 col := by
  rfl

def alphaSpecial380 (b : Nat) : Nat :=
  sumNat (fun j => (specialized380 (20*b+j) - if 380 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_380 (b : Nat) : alphaPart 380 b = alphaSpecial380 b := by
  unfold alphaPart alphaSpecial380
  simp only [specialized_correct_380]

theorem alpha_part_380_0 : alphaPart 380 0 = 3917734688811316618286007 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_1 : alphaPart 380 1 = 5545240060806641522969973 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_2 : alphaPart 380 2 = 4994102791493349602883786 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_3 : alphaPart 380 3 = 4535202468476258790769334 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_4 : alphaPart 380 4 = 5500442496905412965056829 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_5 : alphaPart 380 5 = 3336076210163481342965003 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_6 : alphaPart 380 6 = 4142539669807475459014839 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_7 : alphaPart 380 7 = 7108208943302135379091983 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_8 : alphaPart 380 8 = 5109500521159079643396872 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_9 : alphaPart 380 9 = 5511806719862323463702917 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_10 : alphaPart 380 10 = 4345936273901970953102673 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_11 : alphaPart 380 11 = 7295128709641910411727933 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_12 : alphaPart 380 12 = 5307040870136682729398104 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_13 : alphaPart 380 13 = 4288154528345021371635598 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_14 : alphaPart 380 14 = 5473891048809851569425042 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_15 : alphaPart 380 15 = 4849067572643754844482223 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_16 : alphaPart 380 16 = 6029473960469112100987264 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_17 : alphaPart 380 17 = 6256048205175049475786514 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_18 : alphaPart 380 18 = 7100532433761466855744716 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_19 : alphaPart 380 19 = 6461350885493874702516209 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_20 : alphaPart 380 20 = 4891379366656550089343846 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_21 : alphaPart 380 21 = 4398846143486244922367546 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_22 : alphaPart 380 22 = 5317364058400161572521993 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_23 : alphaPart 380 23 = 4436825747694522215271513 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_24 : alphaPart 380 24 = 6417177923421007213506334 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_25 : alphaPart 380 25 = 4960526575421620921806508 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_26 : alphaPart 380 26 = 5820076143371325938504684 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_27 : alphaPart 380 27 = 4851791704945462222935191 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_28 : alphaPart 380 28 = 6081695677234055318385719 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_29 : alphaPart 380 29 = 5026331107748780664109033 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_30 : alphaPart 380 30 = 4709341426780118199211506 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_31 : alphaPart 380 31 = 4493540282118668415716695 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_32 : alphaPart 380 32 = 5146054626931043792983599 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_33 : alphaPart 380 33 = 5355349991313399860126186 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_34 : alphaPart 380 34 = 4620747996182654341329016 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_35 : alphaPart 380 35 = 5403919852540836722792773 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_36 : alphaPart 380 36 = 6220645451559981943692563 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_37 : alphaPart 380 37 = 5087014642361331083494256 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_38 : alphaPart 380 38 = 5048529796512796844604233 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_39 : alphaPart 380 39 = 5679039627698368070810290 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_40 : alphaPart 380 40 = 4403613238891190002227583 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_41 : alphaPart 380 41 = 4716636788947850009822165 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_42 : alphaPart 380 42 = 4733482754026371262812245 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_43 : alphaPart 380 43 = 5963675215820810355741260 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_44 : alphaPart 380 44 = 5709781226742645617772603 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_45 : alphaPart 380 45 = 5758036350684306839390557 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_46 : alphaPart 380 46 = 6011435146555050285062314 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_47 : alphaPart 380 47 = 5220656485770016012720498 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_48 : alphaPart 380 48 = 6158002864811990439009605 := by
  rw [alpha_special_eq_380]
  decide +kernel
theorem alpha_part_380_49 : alphaPart 380 49 = 5412179436336697408740325 := by
  rw [alpha_special_eq_380]
  decide +kernel

def alphaValues380 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3917734688811316618286007 else (if b < 2 then 5545240060806641522969973 else 4994102791493349602883786)) else (if b < 4 then 4535202468476258790769334 else (if b < 5 then 5500442496905412965056829 else 3336076210163481342965003))) else (if b < 9 then (if b < 7 then 4142539669807475459014839 else (if b < 8 then 7108208943302135379091983 else 5109500521159079643396872)) else (if b < 10 then 5511806719862323463702917 else (if b < 11 then 4345936273901970953102673 else 7295128709641910411727933)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5307040870136682729398104 else (if b < 14 then 4288154528345021371635598 else 5473891048809851569425042)) else (if b < 16 then 4849067572643754844482223 else (if b < 17 then 6029473960469112100987264 else 6256048205175049475786514))) else (if b < 21 then (if b < 19 then 7100532433761466855744716 else (if b < 20 then 6461350885493874702516209 else 4891379366656550089343846)) else (if b < 23 then (if b < 22 then 4398846143486244922367546 else 5317364058400161572521993) else (if b < 24 then 4436825747694522215271513 else 6417177923421007213506334))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4960526575421620921806508 else (if b < 27 then 5820076143371325938504684 else 4851791704945462222935191)) else (if b < 29 then 6081695677234055318385719 else (if b < 30 then 5026331107748780664109033 else 4709341426780118199211506))) else (if b < 34 then (if b < 32 then 4493540282118668415716695 else (if b < 33 then 5146054626931043792983599 else 5355349991313399860126186)) else (if b < 35 then 4620747996182654341329016 else (if b < 36 then 5403919852540836722792773 else 6220645451559981943692563)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5087014642361331083494256 else (if b < 39 then 5048529796512796844604233 else 5679039627698368070810290)) else (if b < 41 then 4403613238891190002227583 else (if b < 42 then 4716636788947850009822165 else 4733482754026371262812245))) else (if b < 46 then (if b < 44 then 5963675215820810355741260 else (if b < 45 then 5709781226742645617772603 else 5758036350684306839390557)) else (if b < 48 then (if b < 47 then 6011435146555050285062314 else 5220656485770016012720498) else (if b < 49 then 6158002864811990439009605 else 5412179436336697408740325))))))

theorem alpha_row_380 : alphaRow 380 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 380 380000000000000000000000000 alphaValues380
  · intro b
    fin_cases b
    · exact alpha_part_380_0
    · exact alpha_part_380_1
    · exact alpha_part_380_2
    · exact alpha_part_380_3
    · exact alpha_part_380_4
    · exact alpha_part_380_5
    · exact alpha_part_380_6
    · exact alpha_part_380_7
    · exact alpha_part_380_8
    · exact alpha_part_380_9
    · exact alpha_part_380_10
    · exact alpha_part_380_11
    · exact alpha_part_380_12
    · exact alpha_part_380_13
    · exact alpha_part_380_14
    · exact alpha_part_380_15
    · exact alpha_part_380_16
    · exact alpha_part_380_17
    · exact alpha_part_380_18
    · exact alpha_part_380_19
    · exact alpha_part_380_20
    · exact alpha_part_380_21
    · exact alpha_part_380_22
    · exact alpha_part_380_23
    · exact alpha_part_380_24
    · exact alpha_part_380_25
    · exact alpha_part_380_26
    · exact alpha_part_380_27
    · exact alpha_part_380_28
    · exact alpha_part_380_29
    · exact alpha_part_380_30
    · exact alpha_part_380_31
    · exact alpha_part_380_32
    · exact alpha_part_380_33
    · exact alpha_part_380_34
    · exact alpha_part_380_35
    · exact alpha_part_380_36
    · exact alpha_part_380_37
    · exact alpha_part_380_38
    · exact alpha_part_380_39
    · exact alpha_part_380_40
    · exact alpha_part_380_41
    · exact alpha_part_380_42
    · exact alpha_part_380_43
    · exact alpha_part_380_44
    · exact alpha_part_380_45
    · exact alpha_part_380_46
    · exact alpha_part_380_47
    · exact alpha_part_380_48
    · exact alpha_part_380_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
