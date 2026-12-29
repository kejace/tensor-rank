module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized542 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1163436142853573405472389 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r494 col / rDen col % 65536) + 1264057085553806767526898 * (r982 col / rDen col % 65536))) + (1282773038103565884908351 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r504 col / rDen col % 65536) + 1190678710780068913567386 * (r992 col / rDen col % 65536))) + (1318530653408443706316627 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r514 col / rDen col % 65536) + 1040886855266459087566343 * (r1002 col / rDen col % 65536))) + (1193802814642427880370092 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r524 col / rDen col % 65536) + 1240496827885499752026022 * (r1012 col / rDen col % 65536))) + (1106180072779060209173674 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r534 col / rDen col % 65536) + 1252046671615134318918379 * (r1022 col / rDen col % 65536))) + (970449428916709118067740 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r544 col / rDen col % 65536) + 863232604305606973601236 * (r1032 col / rDen col % 65536))) + (1255246529136402419670380 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r554 col / rDen col % 65536) + 1275368628296202968230302 * (r1042 col / rDen col % 65536))) + (1339756284886089192823040 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r564 col / rDen col % 65536) + 961511227066780713541376 * (r1052 col / rDen col % 65536))) + (1279777861261032259821136 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r574 col / rDen col % 65536) + 1136147177839730683470016 * (r1062 col / rDen col % 65536))) + (1152943077094294603014520 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r584 col / rDen col % 65536) + 1206484441746219655538296 * (r1072 col / rDen col % 65536))) + (1160460743656058823090424 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r594 col / rDen col % 65536) + 1176224536021692437445616 * (r1082 col / rDen col % 65536))) + (998197750390759931850358 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r604 col / rDen col % 65536) + 1510523518926139441384954 * (r1092 col / rDen col % 65536))) + (1137564366329710432782375 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r614 col / rDen col % 65536) + 1227042888090284054872887 * (r1102 col / rDen col % 65536))) + (1189530262588107884629000 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r624 col / rDen col % 65536) + 1250447410795519761823282 * (r1112 col / rDen col % 65536))) + (1290179372354137513419076 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r634 col / rDen col % 65536) + 1179686711930510931173701 * (r1122 col / rDen col % 65536))) + (1206329557786341977958841 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r644 col / rDen col % 65536) + 1231609034007892048737016 * (r1132 col / rDen col % 65536))) + (1190826625040105645790980 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r654 col / rDen col % 65536) + 1136710856930881357071200 * (r1142 col / rDen col % 65536))) + (1120570223744456255837052 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r664 col / rDen col % 65536) + 1182251134428711162285604 * (r1152 col / rDen col % 65536))) + (1271346544430063858346846 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r674 col / rDen col % 65536) + 1118006559157201753629594 * (r1162 col / rDen col % 65536))) + (1126942867934273233436176 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r684 col / rDen col % 65536) + 1224425315784744390503176 * (r1172 col / rDen col % 65536))) + (898540890801996893541196 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r694 col / rDen col % 65536) + 1203121414936544881437796 * (r1182 col / rDen col % 65536))) + (1226300715849146265638587 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r704 col / rDen col % 65536) + 1114102319221605662670775 * (r1192 col / rDen col % 65536))) + (1174602788269172293014806 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r714 col / rDen col % 65536) + 1191220541705930294645154 * (r1202 col / rDen col % 65536))) + (1220525367753600832224878 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r724 col / rDen col % 65536) + 1214185553228700724550690 * (r1212 col / rDen col % 65536))) + (1162344376004035228868272 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r734 col / rDen col % 65536) + 1267572706104342212533056 * (r1222 col / rDen col % 65536))) + (1100886886521602452076398 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r744 col / rDen col % 65536) + 1365826393799185138063870 * (r1232 col / rDen col % 65536))) + (1200693504591929110222366 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r754 col / rDen col % 65536) + 1208994664039464544482874 * (r1242 col / rDen col % 65536))) + (1175885736199040233828415 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r764 col / rDen col % 65536) + 1157770399476762564891602 * (r1252 col / rDen col % 65536))) + (1179701305324063429424389 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r774 col / rDen col % 65536) + 1183048113385625211075233 * (r1262 col / rDen col % 65536))) + (1661301381735083810976882 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r784 col / rDen col % 65536) + 1079405856021595917526380 * (r1272 col / rDen col % 65536))) + (1077489214249915422293536 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r794 col / rDen col % 65536) + 1201586606796602022636004 * (r1282 col / rDen col % 65536))) + (974081159480728105505942 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r804 col / rDen col % 65536) + 881525726188792118431474 * (r1292 col / rDen col % 65536))) + (1352244655659495278932780 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r814 col / rDen col % 65536) + 1164777542842047679268252 * (r1302 col / rDen col % 65536))) + (1179081433486482017082376 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r824 col / rDen col % 65536) + 1227635164870951793080008 * (r1312 col / rDen col % 65536))) + (1191310129421868676871840 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r834 col / rDen col % 65536) + 1234193876459748945906770 * (r1322 col / rDen col % 65536))) + (1252963069402245738702506 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r844 col / rDen col % 65536) + 1251860203870183987545821 * (r1332 col / rDen col % 65536))) + (1296503169926635366337964 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r854 col / rDen col % 65536) + 1198785283083917490045420 * (r1342 col / rDen col % 65536))) + (1129100057472255661338228 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r864 col / rDen col % 65536) + 1290541140840222766413084 * (r1352 col / rDen col % 65536))) + (1204787427697699505181076 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r874 col / rDen col % 65536) + 1222615233229790485381864 * (r1362 col / rDen col % 65536))) + (1210642353738862909431767 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r884 col / rDen col % 65536) + 1212654384637372777257577 * (r1372 col / rDen col % 65536))) + (1234194821815489593234871 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r894 col / rDen col % 65536) + 1185380066370711643676251 * (r1382 col / rDen col % 65536))) + (1117411773328288765367764 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r904 col / rDen col % 65536) + 1166007475431057953486217 * (r1392 col / rDen col % 65536))) + (1258238184923693481275610 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r914 col / rDen col % 65536) + 1108912900271372312443316 * (r1402 col / rDen col % 65536))) + (1195535492991519805486612 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r924 col / rDen col % 65536) + 1048606002781345204239175 * (r1412 col / rDen col % 65536))) + (1050622248919069026617400 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r934 col / rDen col % 65536) + 1208445406710324859121392 * (r1422 col / rDen col % 65536))) + (1206376867173124098202656 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r944 col / rDen col % 65536) + 1208834797406710722269600 * (r1432 col / rDen col % 65536))) + (1012014762652239832338176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r954 col / rDen col % 65536) + 1185396730792635457130974 * (r1442 col / rDen col % 65536))) + (1214245372923770688262468 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r964 col / rDen col % 65536) + 1165819256660346110531071 * (r1452 col / rDen col % 65536))) + (1209894405920280460544623 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r974 col / rDen col % 65536) + 1213849039122640792752878 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 174873464932346194707184684 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_542 (col : Nat) : specialized542 col = jrNat 542 col := by
  rfl

def alphaSpecial542 (b : Nat) : Nat :=
  sumNat (fun j => (specialized542 (20*b+j) - if 542 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_542 (b : Nat) : alphaPart 542 b = alphaSpecial542 b := by
  unfold alphaPart alphaSpecial542
  simp only [specialized_correct_542]

theorem alpha_part_542_0 : alphaPart 542 0 = 4171857193836332690915373 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_1 : alphaPart 542 1 = 6009097939078107930656406 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_2 : alphaPart 542 2 = 6206609173644423285541034 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_3 : alphaPart 542 3 = 6402801054760226753359392 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_4 : alphaPart 542 4 = 4212013853909968788740810 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_5 : alphaPart 542 5 = 6395459394456909978048068 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_6 : alphaPart 542 6 = 4180920614794696398066677 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_7 : alphaPart 542 7 = 4205834251391306285161155 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_8 : alphaPart 542 8 = 7904261062265942097830504 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_9 : alphaPart 542 9 = 5552744865424585135242293 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_10 : alphaPart 542 10 = 5412773945611351787780377 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_11 : alphaPart 542 11 = 6149849561977415490731181 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_12 : alphaPart 542 12 = 4469171554520627616118285 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_13 : alphaPart 542 13 = 7052369024770906701669095 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_14 : alphaPart 542 14 = 5555995042678133204420951 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_15 : alphaPart 542 15 = 5992671256388066355788043 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_16 : alphaPart 542 16 = 5575425967850137898900919 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_17 : alphaPart 542 17 = 5833127309693568665371698 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_18 : alphaPart 542 18 = 5364388965226057440941593 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_19 : alphaPart 542 19 = 4867043482090724684362124 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_20 : alphaPart 542 20 = 5952863359511103384094088 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_21 : alphaPart 542 21 = 5976416452014953398278806 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_22 : alphaPart 542 22 = 6073060712388847324593175 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_23 : alphaPart 542 23 = 4594362464558297401784681 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_24 : alphaPart 542 24 = 4737465460981030226116473 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_25 : alphaPart 542 25 = 7719664904617493634873085 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_26 : alphaPart 542 26 = 6728679825852665693590318 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_27 : alphaPart 542 27 = 7000100248225853519391263 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_28 : alphaPart 542 28 = 5850657040395908402856471 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_29 : alphaPart 542 29 = 4614608835860299382282411 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_30 : alphaPart 542 30 = 5266149071002782600522993 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_31 : alphaPart 542 31 = 5406041232807398575651264 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_32 : alphaPart 542 32 = 6613680852316915803885686 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_33 : alphaPart 542 33 = 5184405802685697022443020 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_34 : alphaPart 542 34 = 5832717603957695069810614 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_35 : alphaPart 542 35 = 6306510111575076613168902 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_36 : alphaPart 542 36 = 6457627460805613635130037 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_37 : alphaPart 542 37 = 5469539355217518075452948 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_38 : alphaPart 542 38 = 5758740827439856579190400 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_39 : alphaPart 542 39 = 5924286436066670242150944 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_40 : alphaPart 542 40 = 6392564960013559404485845 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_41 : alphaPart 542 41 = 6393843590933976921476963 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_42 : alphaPart 542 42 = 3611082004592933614258448 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_43 : alphaPart 542 43 = 7365498342815708594255597 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_44 : alphaPart 542 44 = 6688809801960846516130087 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_45 : alphaPart 542 45 = 5705720495142308448234163 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_46 : alphaPart 542 46 = 6460882046636733513287243 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_47 : alphaPart 542 47 = 4865420271176107426365731 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_48 : alphaPart 542 48 = 6103389938071046935504059 := by
  rw [alpha_special_eq_542]
  decide +kernel
theorem alpha_part_542_49 : alphaPart 542 49 = 6243170995150384351077554 := by
  rw [alpha_special_eq_542]
  decide +kernel

def alphaValues542 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4171857193836332690915373 else (if b < 2 then 6009097939078107930656406 else 6206609173644423285541034)) else (if b < 4 then 6402801054760226753359392 else (if b < 5 then 4212013853909968788740810 else 6395459394456909978048068))) else (if b < 9 then (if b < 7 then 4180920614794696398066677 else (if b < 8 then 4205834251391306285161155 else 7904261062265942097830504)) else (if b < 10 then 5552744865424585135242293 else (if b < 11 then 5412773945611351787780377 else 6149849561977415490731181)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4469171554520627616118285 else (if b < 14 then 7052369024770906701669095 else 5555995042678133204420951)) else (if b < 16 then 5992671256388066355788043 else (if b < 17 then 5575425967850137898900919 else 5833127309693568665371698))) else (if b < 21 then (if b < 19 then 5364388965226057440941593 else (if b < 20 then 4867043482090724684362124 else 5952863359511103384094088)) else (if b < 23 then (if b < 22 then 5976416452014953398278806 else 6073060712388847324593175) else (if b < 24 then 4594362464558297401784681 else 4737465460981030226116473))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7719664904617493634873085 else (if b < 27 then 6728679825852665693590318 else 7000100248225853519391263)) else (if b < 29 then 5850657040395908402856471 else (if b < 30 then 4614608835860299382282411 else 5266149071002782600522993))) else (if b < 34 then (if b < 32 then 5406041232807398575651264 else (if b < 33 then 6613680852316915803885686 else 5184405802685697022443020)) else (if b < 35 then 5832717603957695069810614 else (if b < 36 then 6306510111575076613168902 else 6457627460805613635130037)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5469539355217518075452948 else (if b < 39 then 5758740827439856579190400 else 5924286436066670242150944)) else (if b < 41 then 6392564960013559404485845 else (if b < 42 then 6393843590933976921476963 else 3611082004592933614258448))) else (if b < 46 then (if b < 44 then 7365498342815708594255597 else (if b < 45 then 6688809801960846516130087 else 5705720495142308448234163)) else (if b < 48 then (if b < 47 then 6460882046636733513287243 else 4865420271176107426365731) else (if b < 49 then 6103389938071046935504059 else 6243170995150384351077554))))))

theorem alpha_row_542 : alphaRow 542 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 542 380000000000000000000000000 alphaValues542
  · intro b
    fin_cases b
    · exact alpha_part_542_0
    · exact alpha_part_542_1
    · exact alpha_part_542_2
    · exact alpha_part_542_3
    · exact alpha_part_542_4
    · exact alpha_part_542_5
    · exact alpha_part_542_6
    · exact alpha_part_542_7
    · exact alpha_part_542_8
    · exact alpha_part_542_9
    · exact alpha_part_542_10
    · exact alpha_part_542_11
    · exact alpha_part_542_12
    · exact alpha_part_542_13
    · exact alpha_part_542_14
    · exact alpha_part_542_15
    · exact alpha_part_542_16
    · exact alpha_part_542_17
    · exact alpha_part_542_18
    · exact alpha_part_542_19
    · exact alpha_part_542_20
    · exact alpha_part_542_21
    · exact alpha_part_542_22
    · exact alpha_part_542_23
    · exact alpha_part_542_24
    · exact alpha_part_542_25
    · exact alpha_part_542_26
    · exact alpha_part_542_27
    · exact alpha_part_542_28
    · exact alpha_part_542_29
    · exact alpha_part_542_30
    · exact alpha_part_542_31
    · exact alpha_part_542_32
    · exact alpha_part_542_33
    · exact alpha_part_542_34
    · exact alpha_part_542_35
    · exact alpha_part_542_36
    · exact alpha_part_542_37
    · exact alpha_part_542_38
    · exact alpha_part_542_39
    · exact alpha_part_542_40
    · exact alpha_part_542_41
    · exact alpha_part_542_42
    · exact alpha_part_542_43
    · exact alpha_part_542_44
    · exact alpha_part_542_45
    · exact alpha_part_542_46
    · exact alpha_part_542_47
    · exact alpha_part_542_48
    · exact alpha_part_542_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
