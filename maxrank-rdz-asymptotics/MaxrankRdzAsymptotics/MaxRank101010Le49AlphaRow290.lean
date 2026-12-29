module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized290 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179936814031178173994139600 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_290 (col : Nat) : specialized290 col = jrNat 290 col := by
  rfl

def alphaSpecial290 (b : Nat) : Nat :=
  sumNat (fun j => (specialized290 (20*b+j) - if 290 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_290 (b : Nat) : alphaPart 290 b = alphaSpecial290 b := by
  unfold alphaPart alphaSpecial290
  simp only [specialized_correct_290]

theorem alpha_part_290_0 : alphaPart 290 0 = 5893659292801264617403570 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_1 : alphaPart 290 1 = 6439467988748205822471318 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_2 : alphaPart 290 2 = 5429930687599617114144024 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_3 : alphaPart 290 3 = 5393012946528446000048596 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_4 : alphaPart 290 4 = 5537814290063076333559872 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_5 : alphaPart 290 5 = 5390601490724183789772233 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_6 : alphaPart 290 6 = 6352106484189958638368683 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_7 : alphaPart 290 7 = 6886759135561666582187456 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_8 : alphaPart 290 8 = 6727716815107970496261023 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_9 : alphaPart 290 9 = 5272449319813129660229823 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_10 : alphaPart 290 10 = 5468273426257432691001108 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_11 : alphaPart 290 11 = 4412260233545718926265129 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_12 : alphaPart 290 12 = 4794573024189710127396202 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_13 : alphaPart 290 13 = 5346623422029920481488370 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_14 : alphaPart 290 14 = 6463548573344333140607951 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_15 : alphaPart 290 15 = 6101188468500398530226960 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_16 : alphaPart 290 16 = 6092203277753649392227311 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_17 : alphaPart 290 17 = 5157738687393395894188415 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_18 : alphaPart 290 18 = 6766576778878881648089218 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_19 : alphaPart 290 19 = 4747631659364623003144773 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_20 : alphaPart 290 20 = 5431303138227558823022011 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_21 : alphaPart 290 21 = 6958442515971536681660725 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_22 : alphaPart 290 22 = 5990491107136590223603932 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_23 : alphaPart 290 23 = 6171769296943658937116086 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_24 : alphaPart 290 24 = 4802021715964292027720341 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_25 : alphaPart 290 25 = 5055176430331051847508856 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_26 : alphaPart 290 26 = 3610680799422464338263418 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_27 : alphaPart 290 27 = 4918861361163015786802893 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_28 : alphaPart 290 28 = 3673980700634668846841396 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_29 : alphaPart 290 29 = 5027588041275925494018034 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_30 : alphaPart 290 30 = 6164602369533504339089707 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_31 : alphaPart 290 31 = 7728146126442592333885728 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_32 : alphaPart 290 32 = 7497272679350236518749652 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_33 : alphaPart 290 33 = 5814119659631805355273865 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_34 : alphaPart 290 34 = 5258181913323311203611912 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_35 : alphaPart 290 35 = 7397444939719741755573427 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_36 : alphaPart 290 36 = 5872015554162783286756122 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_37 : alphaPart 290 37 = 5694944911348670454641437 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_38 : alphaPart 290 38 = 5654954318468195814805564 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_39 : alphaPart 290 39 = 5045107590189259105296779 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_40 : alphaPart 290 40 = 6855359199630888610622330 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_41 : alphaPart 290 41 = 7092052567196407298850273 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_42 : alphaPart 290 42 = 5190121022223722264132068 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_43 : alphaPart 290 43 = 6076463633138551681092359 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_44 : alphaPart 290 44 = 4685743991548594788334567 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_45 : alphaPart 290 45 = 5784102788461593778434152 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_46 : alphaPart 290 46 = 5460235585369692783947723 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_47 : alphaPart 290 47 = 4960914166404254549246058 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_48 : alphaPart 290 48 = 5522395676386266021216593 := by
  rw [alpha_special_eq_290]
  decide +kernel
theorem alpha_part_290_49 : alphaPart 290 49 = 4022002812674788573826554 := by
  rw [alpha_special_eq_290]
  decide +kernel

def alphaValues290 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5893659292801264617403570 else (if b < 2 then 6439467988748205822471318 else 5429930687599617114144024)) else (if b < 4 then 5393012946528446000048596 else (if b < 5 then 5537814290063076333559872 else 5390601490724183789772233))) else (if b < 9 then (if b < 7 then 6352106484189958638368683 else (if b < 8 then 6886759135561666582187456 else 6727716815107970496261023)) else (if b < 10 then 5272449319813129660229823 else (if b < 11 then 5468273426257432691001108 else 4412260233545718926265129)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4794573024189710127396202 else (if b < 14 then 5346623422029920481488370 else 6463548573344333140607951)) else (if b < 16 then 6101188468500398530226960 else (if b < 17 then 6092203277753649392227311 else 5157738687393395894188415))) else (if b < 21 then (if b < 19 then 6766576778878881648089218 else (if b < 20 then 4747631659364623003144773 else 5431303138227558823022011)) else (if b < 23 then (if b < 22 then 6958442515971536681660725 else 5990491107136590223603932) else (if b < 24 then 6171769296943658937116086 else 4802021715964292027720341))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5055176430331051847508856 else (if b < 27 then 3610680799422464338263418 else 4918861361163015786802893)) else (if b < 29 then 3673980700634668846841396 else (if b < 30 then 5027588041275925494018034 else 6164602369533504339089707))) else (if b < 34 then (if b < 32 then 7728146126442592333885728 else (if b < 33 then 7497272679350236518749652 else 5814119659631805355273865)) else (if b < 35 then 5258181913323311203611912 else (if b < 36 then 7397444939719741755573427 else 5872015554162783286756122)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5694944911348670454641437 else (if b < 39 then 5654954318468195814805564 else 5045107590189259105296779)) else (if b < 41 then 6855359199630888610622330 else (if b < 42 then 7092052567196407298850273 else 5190121022223722264132068))) else (if b < 46 then (if b < 44 then 6076463633138551681092359 else (if b < 45 then 4685743991548594788334567 else 5784102788461593778434152)) else (if b < 48 then (if b < 47 then 5460235585369692783947723 else 4960914166404254549246058) else (if b < 49 then 5522395676386266021216593 else 4022002812674788573826554))))))

theorem alpha_row_290 : alphaRow 290 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 290 380000000000000000000000000 alphaValues290
  · intro b
    fin_cases b
    · exact alpha_part_290_0
    · exact alpha_part_290_1
    · exact alpha_part_290_2
    · exact alpha_part_290_3
    · exact alpha_part_290_4
    · exact alpha_part_290_5
    · exact alpha_part_290_6
    · exact alpha_part_290_7
    · exact alpha_part_290_8
    · exact alpha_part_290_9
    · exact alpha_part_290_10
    · exact alpha_part_290_11
    · exact alpha_part_290_12
    · exact alpha_part_290_13
    · exact alpha_part_290_14
    · exact alpha_part_290_15
    · exact alpha_part_290_16
    · exact alpha_part_290_17
    · exact alpha_part_290_18
    · exact alpha_part_290_19
    · exact alpha_part_290_20
    · exact alpha_part_290_21
    · exact alpha_part_290_22
    · exact alpha_part_290_23
    · exact alpha_part_290_24
    · exact alpha_part_290_25
    · exact alpha_part_290_26
    · exact alpha_part_290_27
    · exact alpha_part_290_28
    · exact alpha_part_290_29
    · exact alpha_part_290_30
    · exact alpha_part_290_31
    · exact alpha_part_290_32
    · exact alpha_part_290_33
    · exact alpha_part_290_34
    · exact alpha_part_290_35
    · exact alpha_part_290_36
    · exact alpha_part_290_37
    · exact alpha_part_290_38
    · exact alpha_part_290_39
    · exact alpha_part_290_40
    · exact alpha_part_290_41
    · exact alpha_part_290_42
    · exact alpha_part_290_43
    · exact alpha_part_290_44
    · exact alpha_part_290_45
    · exact alpha_part_290_46
    · exact alpha_part_290_47
    · exact alpha_part_290_48
    · exact alpha_part_290_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
