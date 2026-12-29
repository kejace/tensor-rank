module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized541 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352945948816748262392284 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r494 col / rDen col % 65536) + 1264057085553806767526898 * (r981 col / rDen col % 65536))) + (1241667899012047345978876 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r504 col / rDen col % 65536) + 1190678710780068913567386 * (r991 col / rDen col % 65536))) + (1044505112841003046978445 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r514 col / rDen col % 65536) + 1040886855266459087566343 * (r1001 col / rDen col % 65536))) + (1360438888275514333445562 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r524 col / rDen col % 65536) + 1240496827885499752026022 * (r1011 col / rDen col % 65536))) + (1038619295685474429538165 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r534 col / rDen col % 65536) + 1252046671615134318918379 * (r1021 col / rDen col % 65536))) + (1159575901307472533199250 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r544 col / rDen col % 65536) + 863232604305606973601236 * (r1031 col / rDen col % 65536))) + (1072714903314046359428006 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r554 col / rDen col % 65536) + 1275368628296202968230302 * (r1041 col / rDen col % 65536))) + (1269067285712460555447732 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r564 col / rDen col % 65536) + 961511227066780713541376 * (r1051 col / rDen col % 65536))) + (1034305079035085225296696 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r574 col / rDen col % 65536) + 1136147177839730683470016 * (r1061 col / rDen col % 65536))) + (1205074023982839425907352 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r584 col / rDen col % 65536) + 1206484441746219655538296 * (r1071 col / rDen col % 65536))) + (1170288735517490422136149 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r594 col / rDen col % 65536) + 1176224536021692437445616 * (r1081 col / rDen col % 65536))) + (1139846946274921893810010 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r604 col / rDen col % 65536) + 1510523518926139441384954 * (r1091 col / rDen col % 65536))) + (1343158894954137286780871 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r614 col / rDen col % 65536) + 1227042888090284054872887 * (r1101 col / rDen col % 65536))) + (1220693452618269106566562 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r624 col / rDen col % 65536) + 1250447410795519761823282 * (r1111 col / rDen col % 65536))) + (1211100065885397686671876 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r634 col / rDen col % 65536) + 1179686711930510931173701 * (r1121 col / rDen col % 65536))) + (1211441478284997140948971 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r644 col / rDen col % 65536) + 1231609034007892048737016 * (r1131 col / rDen col % 65536))) + (1262704324117723888837976 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r654 col / rDen col % 65536) + 1136710856930881357071200 * (r1141 col / rDen col % 65536))) + (1403884244588410864688085 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r664 col / rDen col % 65536) + 1182251134428711162285604 * (r1151 col / rDen col % 65536))) + (1263334249932768480651480 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r674 col / rDen col % 65536) + 1118006559157201753629594 * (r1161 col / rDen col % 65536))) + (1359029250547733014106176 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r684 col / rDen col % 65536) + 1224425315784744390503176 * (r1171 col / rDen col % 65536))) + (1300852491422291431817236 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r694 col / rDen col % 65536) + 1203121414936544881437796 * (r1181 col / rDen col % 65536))) + (1156056086559004483185568 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r704 col / rDen col % 65536) + 1114102319221605662670775 * (r1191 col / rDen col % 65536))) + (1150724711769490970514962 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r714 col / rDen col % 65536) + 1191220541705930294645154 * (r1201 col / rDen col % 65536))) + (1211917172449615890747028 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r724 col / rDen col % 65536) + 1214185553228700724550690 * (r1211 col / rDen col % 65536))) + (1260558359240276578656496 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r734 col / rDen col % 65536) + 1267572706104342212533056 * (r1221 col / rDen col % 65536))) + (1146353792416693563640946 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r744 col / rDen col % 65536) + 1365826393799185138063870 * (r1231 col / rDen col % 65536))) + (1207583552623098062431072 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r754 col / rDen col % 65536) + 1208994664039464544482874 * (r1241 col / rDen col % 65536))) + (1204850446722666612903255 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r764 col / rDen col % 65536) + 1157770399476762564891602 * (r1251 col / rDen col % 65536))) + (1209802619061918792071145 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r774 col / rDen col % 65536) + 1183048113385625211075233 * (r1261 col / rDen col % 65536))) + (1143708175168717439032616 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r784 col / rDen col % 65536) + 1079405856021595917526380 * (r1271 col / rDen col % 65536))) + (1278130489981734888020952 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r794 col / rDen col % 65536) + 1201586606796602022636004 * (r1281 col / rDen col % 65536))) + (1242636255416679997611422 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r804 col / rDen col % 65536) + 881525726188792118431474 * (r1291 col / rDen col % 65536))) + (1344609266014568590007500 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r814 col / rDen col % 65536) + 1164777542842047679268252 * (r1301 col / rDen col % 65536))) + (1281848139089561880005250 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r824 col / rDen col % 65536) + 1227635164870951793080008 * (r1311 col / rDen col % 65536))) + (1185307085165502007046410 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r834 col / rDen col % 65536) + 1234193876459748945906770 * (r1321 col / rDen col % 65536))) + (1211170749782742387397330 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r844 col / rDen col % 65536) + 1251860203870183987545821 * (r1331 col / rDen col % 65536))) + (1288790776460570343647612 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r854 col / rDen col % 65536) + 1198785283083917490045420 * (r1341 col / rDen col % 65536))) + (1176101241042727386294700 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r864 col / rDen col % 65536) + 1290541140840222766413084 * (r1351 col / rDen col % 65536))) + (1209914813616672244222696 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r874 col / rDen col % 65536) + 1222615233229790485381864 * (r1361 col / rDen col % 65536))) + (1207977166484101543732324 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r884 col / rDen col % 65536) + 1212654384637372777257577 * (r1371 col / rDen col % 65536))) + (1165319203389133229291191 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r894 col / rDen col % 65536) + 1185380066370711643676251 * (r1381 col / rDen col % 65536))) + (1166115689997362622053909 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r904 col / rDen col % 65536) + 1166007475431057953486217 * (r1391 col / rDen col % 65536))) + (1153591458199161773597850 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r914 col / rDen col % 65536) + 1108912900271372312443316 * (r1401 col / rDen col % 65536))) + (1286186888082279059018638 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r924 col / rDen col % 65536) + 1048606002781345204239175 * (r1411 col / rDen col % 65536))) + (1068620978521260409180100 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r934 col / rDen col % 65536) + 1208445406710324859121392 * (r1421 col / rDen col % 65536))) + (1208480855481449329080544 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r944 col / rDen col % 65536) + 1208834797406710722269600 * (r1431 col / rDen col % 65536))) + (1207865785886840485016058 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r954 col / rDen col % 65536) + 1185396730792635457130974 * (r1441 col / rDen col % 65536))) + (1222801088582583498731524 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r964 col / rDen col % 65536) + 1165819256660346110531071 * (r1451 col / rDen col % 65536))) + (1207445122198986715585692 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r974 col / rDen col % 65536) + 1213849039122640792752878 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176697324249738282704092737 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_541 (col : Nat) : specialized541 col = jrNat 541 col := by
  rfl

def alphaSpecial541 (b : Nat) : Nat :=
  sumNat (fun j => (specialized541 (20*b+j) - if 541 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_541 (b : Nat) : alphaPart 541 b = alphaSpecial541 b := by
  unfold alphaPart alphaSpecial541
  simp only [specialized_correct_541]

theorem alpha_part_541_0 : alphaPart 541 0 = 5583568516086518066715619 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_1 : alphaPart 541 1 = 6184105663651062772935318 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_2 : alphaPart 541 2 = 3999051625832163915737400 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_3 : alphaPart 541 3 = 5426346375591256456330999 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_4 : alphaPart 541 4 = 4870759148871202972631556 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_5 : alphaPart 541 5 = 4263871013970056100367645 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_6 : alphaPart 541 6 = 4014360865963564743629727 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_7 : alphaPart 541 7 = 6113010792569601060646992 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_8 : alphaPart 541 8 = 3950683274994200570095417 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_9 : alphaPart 541 9 = 5895475695330129208548007 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_10 : alphaPart 541 10 = 4340880594508574411269975 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_11 : alphaPart 541 11 = 6854930866635065697825878 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_12 : alphaPart 541 12 = 4822516292499074951387148 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_13 : alphaPart 541 13 = 5303823483801225625133541 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_14 : alphaPart 541 14 = 4871686436087792241368524 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_15 : alphaPart 541 15 = 5237921381184554419176891 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_16 : alphaPart 541 16 = 6990735657433703390834608 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_17 : alphaPart 541 17 = 4454135545074576439912850 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_18 : alphaPart 541 18 = 5108302321439290097239167 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_19 : alphaPart 541 19 = 5874205889681776994041128 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_20 : alphaPart 541 20 = 6737846912583380660957446 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_21 : alphaPart 541 21 = 4667536693820156074601691 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_22 : alphaPart 541 22 = 5628857736654390458636149 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_23 : alphaPart 541 23 = 4095269298850237422932333 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_24 : alphaPart 541 24 = 5145768601484599584591013 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_25 : alphaPart 541 25 = 5759117275482567252245286 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_26 : alphaPart 541 26 = 5479607264009595850688616 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_27 : alphaPart 541 27 = 4360335913380051735934949 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_28 : alphaPart 541 28 = 6147728491814882960730192 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_29 : alphaPart 541 29 = 4350149152373338660889738 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_30 : alphaPart 541 30 = 5248948081401626446554074 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_31 : alphaPart 541 31 = 3813546134168049507679449 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_32 : alphaPart 541 32 = 3371853429461933404417304 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_33 : alphaPart 541 33 = 5252433086161209904498342 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_34 : alphaPart 541 34 = 3922813692272340395646843 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_35 : alphaPart 541 35 = 5395056737747996741785928 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_36 : alphaPart 541 36 = 6213166160080459573680911 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_37 : alphaPart 541 37 = 4459583310480849102374518 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_38 : alphaPart 541 38 = 3729043731238058054440050 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_39 : alphaPart 541 39 = 4742771381104403364156839 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_40 : alphaPart 541 40 = 6215800334490799848766521 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_41 : alphaPart 541 41 = 4157571573053763969322682 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_42 : alphaPart 541 42 = 4834096740274170825523237 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_43 : alphaPart 541 43 = 4889237431759513062263350 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_44 : alphaPart 541 44 = 5856767633314126119456240 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_45 : alphaPart 541 45 = 5498049864916463535729242 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_46 : alphaPart 541 46 = 4283064263881459696254586 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_47 : alphaPart 541 47 = 4070736118601439972587957 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_48 : alphaPart 541 48 = 6239353994239043961731201 := by
  rw [alpha_special_eq_541]
  decide +kernel
theorem alpha_part_541_49 : alphaPart 541 49 = 3897340224156175825731025 := by
  rw [alpha_special_eq_541]
  decide +kernel

def alphaValues541 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5583568516086518066715619 else (if b < 2 then 6184105663651062772935318 else 3999051625832163915737400)) else (if b < 4 then 5426346375591256456330999 else (if b < 5 then 4870759148871202972631556 else 4263871013970056100367645))) else (if b < 9 then (if b < 7 then 4014360865963564743629727 else (if b < 8 then 6113010792569601060646992 else 3950683274994200570095417)) else (if b < 10 then 5895475695330129208548007 else (if b < 11 then 4340880594508574411269975 else 6854930866635065697825878)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4822516292499074951387148 else (if b < 14 then 5303823483801225625133541 else 4871686436087792241368524)) else (if b < 16 then 5237921381184554419176891 else (if b < 17 then 6990735657433703390834608 else 4454135545074576439912850))) else (if b < 21 then (if b < 19 then 5108302321439290097239167 else (if b < 20 then 5874205889681776994041128 else 6737846912583380660957446)) else (if b < 23 then (if b < 22 then 4667536693820156074601691 else 5628857736654390458636149) else (if b < 24 then 4095269298850237422932333 else 5145768601484599584591013))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5759117275482567252245286 else (if b < 27 then 5479607264009595850688616 else 4360335913380051735934949)) else (if b < 29 then 6147728491814882960730192 else (if b < 30 then 4350149152373338660889738 else 5248948081401626446554074))) else (if b < 34 then (if b < 32 then 3813546134168049507679449 else (if b < 33 then 3371853429461933404417304 else 5252433086161209904498342)) else (if b < 35 then 3922813692272340395646843 else (if b < 36 then 5395056737747996741785928 else 6213166160080459573680911)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4459583310480849102374518 else (if b < 39 then 3729043731238058054440050 else 4742771381104403364156839)) else (if b < 41 then 6215800334490799848766521 else (if b < 42 then 4157571573053763969322682 else 4834096740274170825523237))) else (if b < 46 then (if b < 44 then 4889237431759513062263350 else (if b < 45 then 5856767633314126119456240 else 5498049864916463535729242)) else (if b < 48 then (if b < 47 then 4283064263881459696254586 else 4070736118601439972587957) else (if b < 49 then 6239353994239043961731201 else 3897340224156175825731025))))))

theorem alpha_row_541 : alphaRow 541 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 541 380000000000000000000000000 alphaValues541
  · intro b
    fin_cases b
    · exact alpha_part_541_0
    · exact alpha_part_541_1
    · exact alpha_part_541_2
    · exact alpha_part_541_3
    · exact alpha_part_541_4
    · exact alpha_part_541_5
    · exact alpha_part_541_6
    · exact alpha_part_541_7
    · exact alpha_part_541_8
    · exact alpha_part_541_9
    · exact alpha_part_541_10
    · exact alpha_part_541_11
    · exact alpha_part_541_12
    · exact alpha_part_541_13
    · exact alpha_part_541_14
    · exact alpha_part_541_15
    · exact alpha_part_541_16
    · exact alpha_part_541_17
    · exact alpha_part_541_18
    · exact alpha_part_541_19
    · exact alpha_part_541_20
    · exact alpha_part_541_21
    · exact alpha_part_541_22
    · exact alpha_part_541_23
    · exact alpha_part_541_24
    · exact alpha_part_541_25
    · exact alpha_part_541_26
    · exact alpha_part_541_27
    · exact alpha_part_541_28
    · exact alpha_part_541_29
    · exact alpha_part_541_30
    · exact alpha_part_541_31
    · exact alpha_part_541_32
    · exact alpha_part_541_33
    · exact alpha_part_541_34
    · exact alpha_part_541_35
    · exact alpha_part_541_36
    · exact alpha_part_541_37
    · exact alpha_part_541_38
    · exact alpha_part_541_39
    · exact alpha_part_541_40
    · exact alpha_part_541_41
    · exact alpha_part_541_42
    · exact alpha_part_541_43
    · exact alpha_part_541_44
    · exact alpha_part_541_45
    · exact alpha_part_541_46
    · exact alpha_part_541_47
    · exact alpha_part_541_48
    · exact alpha_part_541_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
