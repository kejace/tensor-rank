module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized415 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1135845316160509932081196 * (r4 col / rDen col % 65536) + 1170873957400475781090126 * (r491 col / rDen col % 65536) + 1281431826933710004608266 * (r985 col / rDen col % 65536))) + (1212838734728393377525320 * (r14 col / rDen col % 65536) + 1194585290362536783870520 * (r501 col / rDen col % 65536) + 1161988373966501383269055 * (r995 col / rDen col % 65536))) + (1181899494919775205026938 * (r24 col / rDen col % 65536) + 1303190796025771743891472 * (r511 col / rDen col % 65536) + 1194409117624302776343208 * (r1005 col / rDen col % 65536))) + (1265002927722051212936518 * (r34 col / rDen col % 65536) + 1268990215772446542433426 * (r521 col / rDen col % 65536) + 1261320510930243684626051 * (r1015 col / rDen col % 65536))) + (988162107618657190747439 * (r44 col / rDen col % 65536) + 1160159454025661557231979 * (r531 col / rDen col % 65536) + 1261955987957358698609717 * (r1025 col / rDen col % 65536))) + (1117106677931922724294924 * (r54 col / rDen col % 65536) + 1145579550550003717670764 * (r541 col / rDen col % 65536) + 1279019679880277748611425 * (r1035 col / rDen col % 65536))) + (1187191254152935523290464 * (r64 col / rDen col % 65536) + 1131977946958401457385608 * (r551 col / rDen col % 65536) + 1224727437685967136041152 * (r1045 col / rDen col % 65536))) + (1182923348237349292521208 * (r74 col / rDen col % 65536) + 1209480918103745968916518 * (r561 col / rDen col % 65536) + 1204067197770147053304340 * (r1055 col / rDen col % 65536))) + (1201445138597657944915037 * (r84 col / rDen col % 65536) + 1211222764364294915474705 * (r571 col / rDen col % 65536) + 1168102995296595488645405 * (r1065 col / rDen col % 65536))) + (1511569341597396074136115 * (r94 col / rDen col % 65536) + 1010442179313984706435390 * (r581 col / rDen col % 65536) + 851304418547233016742250 * (r1075 col / rDen col % 65536))) + (1205645479700549138686210 * (r104 col / rDen col % 65536) + 1240403005701136092132232 * (r591 col / rDen col % 65536) + 1190020442300522283579280 * (r1085 col / rDen col % 65536))) + (1200212491940270874907776 * (r114 col / rDen col % 65536) + 1216330378798496148293376 * (r601 col / rDen col % 65536) + 1183813178895135739844408 * (r1095 col / rDen col % 65536))) + (1126373423812353202322611 * (r124 col / rDen col % 65536) + 1042423345721061526890431 * (r611 col / rDen col % 65536) + 1284115780894532337133453 * (r1105 col / rDen col % 65536))) + (1240173804194947986631296 * (r134 col / rDen col % 65536) + 1422794899329589666368832 * (r621 col / rDen col % 65536) + 1238476873236348729769906 * (r1115 col / rDen col % 65536))) + (1251550204968638384139784 * (r144 col / rDen col % 65536) + 1185681175264493542736176 * (r631 col / rDen col % 65536) + 1059351119056010913359926 * (r1125 col / rDen col % 65536))) + (1238590786819282425267058 * (r154 col / rDen col % 65536) + 1257875771197362107860332 * (r641 col / rDen col % 65536) + 1227627876614684466000454 * (r1135 col / rDen col % 65536))) + (1325964574699378212134766 * (r164 col / rDen col % 65536) + 1180869228380818490209016 * (r651 col / rDen col % 65536) + 1195887733034363508184260 * (r1145 col / rDen col % 65536))) + (1183238582732521616254852 * (r174 col / rDen col % 65536) + 1365028440363220504646056 * (r661 col / rDen col % 65536) + 1190820119820251474888746 * (r1155 col / rDen col % 65536))) + (1200798187033010824258006 * (r184 col / rDen col % 65536) + 1226946986775394554041896 * (r671 col / rDen col % 65536) + 1207185247562344869373276 * (r1165 col / rDen col % 65536))) + (1190542665138041009129966 * (r194 col / rDen col % 65536) + 1293317269662206679481676 * (r681 col / rDen col % 65536) + 1148724569947956199750376 * (r1175 col / rDen col % 65536))) + (1194064397455995082393454 * (r204 col / rDen col % 65536) + 1188983689759460085402528 * (r691 col / rDen col % 65536) + 1212849596245695228764592 * (r1185 col / rDen col % 65536))) + (1090195323376909090850520 * (r214 col / rDen col % 65536) + 1077807289658542733157968 * (r701 col / rDen col % 65536) + 1491168640713822785680494 * (r1195 col / rDen col % 65536))) + (1154760924140236032097156 * (r224 col / rDen col % 65536) + 1225448030441850219940308 * (r711 col / rDen col % 65536) + 1191314672331163277438836 * (r1205 col / rDen col % 65536))) + (1279621756386865570776736 * (r234 col / rDen col % 65536) + 1268859219915270088158472 * (r721 col / rDen col % 65536) + 1281807970588865479462516 * (r1215 col / rDen col % 65536))) + (1295312592989067297861181 * (r244 col / rDen col % 65536) + 1236538382019845992056011 * (r731 col / rDen col % 65536) + 1260137974142626104961903 * (r1225 col / rDen col % 65536))) + (1278539745315132948526535 * (r254 col / rDen col % 65536) + 1218816384552521280469969 * (r741 col / rDen col % 65536) + 1242727354498643460572479 * (r1235 col / rDen col % 65536))) + (747378010305955481530099 * (r264 col / rDen col % 65536) + 1328607225117235578347536 * (r751 col / rDen col % 65536) + 1115708108004887090606896 * (r1245 col / rDen col % 65536))) + (1164468786754511270884726 * (r274 col / rDen col % 65536) + 1135278151182629675285526 * (r761 col / rDen col % 65536) + 1281311845938264211270009 * (r1255 col / rDen col % 65536))) + (1189932508955931263722471 * (r284 col / rDen col % 65536) + 1281369604142515841403376 * (r771 col / rDen col % 65536) + 1140175808735598272232336 * (r1265 col / rDen col % 65536))) + (1228623825332097531408336 * (r294 col / rDen col % 65536) + 1205036492822849827259604 * (r781 col / rDen col % 65536) + 1207527667290199899978896 * (r1275 col / rDen col % 65536))) + (1198490427092371165874476 * (r304 col / rDen col % 65536) + 1257357391535081907829096 * (r791 col / rDen col % 65536) + 1159435000066130720277086 * (r1285 col / rDen col % 65536))) + (1082532041997171820468762 * (r314 col / rDen col % 65536) + 1117955171219790008937748 * (r801 col / rDen col % 65536) + 1346101665771992609672584 * (r1295 col / rDen col % 65536))) + (1275253512815347816684128 * (r324 col / rDen col % 65536) + 1173564698241752006745536 * (r811 col / rDen col % 65536) + 1129884412484097860806506 * (r1305 col / rDen col % 65536))) + (1219895310151608342223826 * (r334 col / rDen col % 65536) + 1240478833856843195466496 * (r821 col / rDen col % 65536) + 1229416322947459329314176 * (r1315 col / rDen col % 65536))) + (1122994224095723526166376 * (r344 col / rDen col % 65536) + 1188492101591839599587776 * (r831 col / rDen col % 65536) + 1216238826257138713084288 * (r1325 col / rDen col % 65536))) + (1249888614171017937802928 * (r354 col / rDen col % 65536) + 1171669327767216904401932 * (r841 col / rDen col % 65536) + 1154969653732073187149348 * (r1335 col / rDen col % 65536))) + (1236938139217714089684712 * (r364 col / rDen col % 65536) + 1238781689010854263961932 * (r851 col / rDen col % 65536) + 1330124113725087613894430 * (r1345 col / rDen col % 65536))) + (1197807455687212964736888 * (r374 col / rDen col % 65536) + 1245164144377856514375877 * (r861 col / rDen col % 65536) + 1205250576815059808065624 * (r1355 col / rDen col % 65536))) + (1265362324376435406214793 * (r384 col / rDen col % 65536) + 1068982416408406594676129 * (r871 col / rDen col % 65536) + 1044085432771571924818937 * (r1365 col / rDen col % 65536))) + (1205314021746811069521840 * (r394 col / rDen col % 65536) + 1223247692948890184360704 * (r881 col / rDen col % 65536) + 1067958852956344783778704 * (r1375 col / rDen col % 65536))) + (1180492447491024679747936 * (r404 col / rDen col % 65536) + 1312462373659774407591232 * (r891 col / rDen col % 65536) + 1190663702604913550551486 * (r1385 col / rDen col % 65536))) + (1129318535322877289269432 * (r414 col / rDen col % 65536) + 1269799134120815890934932 * (r901 col / rDen col % 65536) + 1164483464060716006690390 * (r1395 col / rDen col % 65536))) + (1048755647327793586149389 * (r424 col / rDen col % 65536) + 1134321023073707942667290 * (r911 col / rDen col % 65536) + 1315695248943219663986594 * (r1405 col / rDen col % 65536))) + (1300944320633981117175051 * (r434 col / rDen col % 65536) + 1139613373355322621565091 * (r921 col / rDen col % 65536) + 1167774628034654849076801 * (r1415 col / rDen col % 65536))) + (1011206742803786074680733 * (r444 col / rDen col % 65536) + 1147725315376752136252357 * (r931 col / rDen col % 65536) + 1269167918080249813356049 * (r1425 col / rDen col % 65536))) + (1519560976288487656933378 * (r454 col / rDen col % 65536) + 903736881519744731982877 * (r941 col / rDen col % 65536) + 973727175051420412598714 * (r1435 col / rDen col % 65536))) + (1217175646734432856957769 * (r464 col / rDen col % 65536) + 1214697361036711912260354 * (r951 col / rDen col % 65536) + 1439577732860062352356002 * (r1445 col / rDen col % 65536))) + (1171512815393819038402198 * (r474 col / rDen col % 65536) + 1350926235945274322061232 * (r961 col / rDen col % 65536) + 1179496775926758463547784 * (r1455 col / rDen col % 65536))) + (1220312077046610101624346 * (r484 col / rDen col % 65536) + 1153540017335323206439456 * (r971 col / rDen col % 65536) + 1198081316156236229413840 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176602373865867793638310789 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_415 (col : Nat) : specialized415 col = jrNat 415 col := by
  rfl

def alphaSpecial415 (b : Nat) : Nat :=
  sumNat (fun j => (specialized415 (20*b+j) - if 415 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_415 (b : Nat) : alphaPart 415 b = alphaSpecial415 b := by
  unfold alphaPart alphaSpecial415
  simp only [specialized_correct_415]

theorem alpha_part_415_0 : alphaPart 415 0 = 5590731184058451795370906 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_1 : alphaPart 415 1 = 6828782242334283298263734 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_2 : alphaPart 415 2 = 7074669672654996165677297 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_3 : alphaPart 415 3 = 7712594307487041719534616 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_4 : alphaPart 415 4 = 6887379067490324659890382 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_5 : alphaPart 415 5 = 5229522230650892098801568 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_6 : alphaPart 415 6 = 6128371591073510891903799 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_7 : alphaPart 415 7 = 5819231983051507648107117 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_8 : alphaPart 415 8 = 5522055070496041315010647 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_9 : alphaPart 415 9 = 6111002497864879199225869 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_10 : alphaPart 415 10 = 5746998707878074405490097 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_11 : alphaPart 415 11 = 5347067092421022768586790 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_12 : alphaPart 415 12 = 5633850506441107381296299 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_13 : alphaPart 415 13 = 6243493233778559391228116 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_14 : alphaPart 415 14 = 5299326138816165365031236 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_15 : alphaPart 415 15 = 5262166573825046391803674 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_16 : alphaPart 415 16 = 7226370168750960998890802 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_17 : alphaPart 415 17 = 7388143776427477011613231 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_18 : alphaPart 415 18 = 5930265439494248853905508 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_19 : alphaPart 415 19 = 4247929034003551236507312 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_20 : alphaPart 415 20 = 7121150844367496779229984 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_21 : alphaPart 415 21 = 5910734404195733676169787 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_22 : alphaPart 415 22 = 5489107164890376567152355 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_23 : alphaPart 415 23 = 5226367299881532586309410 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_24 : alphaPart 415 24 = 6509789352187488565262510 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_25 : alphaPart 415 25 = 6445959838235015043746039 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_26 : alphaPart 415 26 = 6900037834809891756004688 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_27 : alphaPart 415 27 = 5046443902595486385261086 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_28 : alphaPart 415 28 = 6780679518137822326449958 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_29 : alphaPart 415 29 = 8268446941704266535882276 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_30 : alphaPart 415 30 = 5881685368413109681294760 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_31 : alphaPart 415 31 = 6881837161932191667006060 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_32 : alphaPart 415 32 = 6095211398036866445497728 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_33 : alphaPart 415 33 = 3612414045873763530152538 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_34 : alphaPart 415 34 = 6439688839624413458066498 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_35 : alphaPart 415 35 = 5875410909650391627414409 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_36 : alphaPart 415 36 = 6312378892774751922376264 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_37 : alphaPart 415 37 = 5590914827539458082054038 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_38 : alphaPart 415 38 = 4963105344125956404640155 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_39 : alphaPart 415 39 = 5028123025195156077145598 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_40 : alphaPart 415 40 = 6991094273374579987021438 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_41 : alphaPart 415 41 = 5312870201709041756458091 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_42 : alphaPart 415 42 = 5940752632584945887784244 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_43 : alphaPart 415 43 = 4953811602228679562932249 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_44 : alphaPart 415 44 = 6825839993434990762505743 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_45 : alphaPart 415 45 = 5734527137370294143789370 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_46 : alphaPart 415 46 = 7540094226943678031816718 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_47 : alphaPart 415 47 = 6778575720806751284333181 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_48 : alphaPart 415 48 = 5844957561049106729469093 := by
  rw [alpha_special_eq_415]
  decide +kernel
theorem alpha_part_415_49 : alphaPart 415 49 = 4219125213764268764306947 := by
  rw [alpha_special_eq_415]
  decide +kernel

def alphaValues415 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5590731184058451795370906 else (if b < 2 then 6828782242334283298263734 else 7074669672654996165677297)) else (if b < 4 then 7712594307487041719534616 else (if b < 5 then 6887379067490324659890382 else 5229522230650892098801568))) else (if b < 9 then (if b < 7 then 6128371591073510891903799 else (if b < 8 then 5819231983051507648107117 else 5522055070496041315010647)) else (if b < 10 then 6111002497864879199225869 else (if b < 11 then 5746998707878074405490097 else 5347067092421022768586790)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5633850506441107381296299 else (if b < 14 then 6243493233778559391228116 else 5299326138816165365031236)) else (if b < 16 then 5262166573825046391803674 else (if b < 17 then 7226370168750960998890802 else 7388143776427477011613231))) else (if b < 21 then (if b < 19 then 5930265439494248853905508 else (if b < 20 then 4247929034003551236507312 else 7121150844367496779229984)) else (if b < 23 then (if b < 22 then 5910734404195733676169787 else 5489107164890376567152355) else (if b < 24 then 5226367299881532586309410 else 6509789352187488565262510))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6445959838235015043746039 else (if b < 27 then 6900037834809891756004688 else 5046443902595486385261086)) else (if b < 29 then 6780679518137822326449958 else (if b < 30 then 8268446941704266535882276 else 5881685368413109681294760))) else (if b < 34 then (if b < 32 then 6881837161932191667006060 else (if b < 33 then 6095211398036866445497728 else 3612414045873763530152538)) else (if b < 35 then 6439688839624413458066498 else (if b < 36 then 5875410909650391627414409 else 6312378892774751922376264)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5590914827539458082054038 else (if b < 39 then 4963105344125956404640155 else 5028123025195156077145598)) else (if b < 41 then 6991094273374579987021438 else (if b < 42 then 5312870201709041756458091 else 5940752632584945887784244))) else (if b < 46 then (if b < 44 then 4953811602228679562932249 else (if b < 45 then 6825839993434990762505743 else 5734527137370294143789370)) else (if b < 48 then (if b < 47 then 7540094226943678031816718 else 6778575720806751284333181) else (if b < 49 then 5844957561049106729469093 else 4219125213764268764306947))))))

theorem alpha_row_415 : alphaRow 415 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 415 380000000000000000000000000 alphaValues415
  · intro b
    fin_cases b
    · exact alpha_part_415_0
    · exact alpha_part_415_1
    · exact alpha_part_415_2
    · exact alpha_part_415_3
    · exact alpha_part_415_4
    · exact alpha_part_415_5
    · exact alpha_part_415_6
    · exact alpha_part_415_7
    · exact alpha_part_415_8
    · exact alpha_part_415_9
    · exact alpha_part_415_10
    · exact alpha_part_415_11
    · exact alpha_part_415_12
    · exact alpha_part_415_13
    · exact alpha_part_415_14
    · exact alpha_part_415_15
    · exact alpha_part_415_16
    · exact alpha_part_415_17
    · exact alpha_part_415_18
    · exact alpha_part_415_19
    · exact alpha_part_415_20
    · exact alpha_part_415_21
    · exact alpha_part_415_22
    · exact alpha_part_415_23
    · exact alpha_part_415_24
    · exact alpha_part_415_25
    · exact alpha_part_415_26
    · exact alpha_part_415_27
    · exact alpha_part_415_28
    · exact alpha_part_415_29
    · exact alpha_part_415_30
    · exact alpha_part_415_31
    · exact alpha_part_415_32
    · exact alpha_part_415_33
    · exact alpha_part_415_34
    · exact alpha_part_415_35
    · exact alpha_part_415_36
    · exact alpha_part_415_37
    · exact alpha_part_415_38
    · exact alpha_part_415_39
    · exact alpha_part_415_40
    · exact alpha_part_415_41
    · exact alpha_part_415_42
    · exact alpha_part_415_43
    · exact alpha_part_415_44
    · exact alpha_part_415_45
    · exact alpha_part_415_46
    · exact alpha_part_415_47
    · exact alpha_part_415_48
    · exact alpha_part_415_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
