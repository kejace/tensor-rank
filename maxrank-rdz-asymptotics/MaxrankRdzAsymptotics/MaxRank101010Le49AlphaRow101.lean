module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized101 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1592471555104460814176196 * (r1 col / rDen col % 65536) + 1593608043670497132205312 * (r490 col / rDen col % 65536) + 1487538995731265537832256 * (r981 col / rDen col % 65536))) + (1143698757693155275070416 * (r11 col / rDen col % 65536) + 1217781454012691386044976 * (r500 col / rDen col % 65536) + 1191266606724159896051056 * (r991 col / rDen col % 65536))) + (1262392187111727748951807 * (r21 col / rDen col % 65536) + 1191091947466453502253515 * (r510 col / rDen col % 65536) + 1201562638862862161220157 * (r1001 col / rDen col % 65536))) + (1124700231137488527640525 * (r31 col / rDen col % 65536) + 1410657513740669325789993 * (r520 col / rDen col % 65536) + 1148386172360460818762629 * (r1011 col / rDen col % 65536))) + (1470550528827622943964877 * (r41 col / rDen col % 65536) + 971113249153464591220702 * (r530 col / rDen col % 65536) + 1044173052419024573693542 * (r1021 col / rDen col % 65536))) + (1192086752938141954161280 * (r51 col / rDen col % 65536) + 1196826509781308028566758 * (r540 col / rDen col % 65536) + 1244583988150299780571584 * (r1031 col / rDen col % 65536))) + (1054094886282208115514091 * (r61 col / rDen col % 65536) + 1351210085096402633655121 * (r550 col / rDen col % 65536) + 1151321071984932383256883 * (r1041 col / rDen col % 65536))) + (1250115819259388207933434 * (r71 col / rDen col % 65536) + 1176598603278959750621216 * (r560 col / rDen col % 65536) + 1149265961737916517887296 * (r1051 col / rDen col % 65536))) + (916817810396146723945348 * (r81 col / rDen col % 65536) + 1530103977848281483003672 * (r570 col / rDen col % 65536) + 956192796515721494148448 * (r1061 col / rDen col % 65536))) + (1206378911228566631398983 * (r91 col / rDen col % 65536) + 1198221692584341166193323 * (r580 col / rDen col % 65536) + 1229354332071832508173405 * (r1071 col / rDen col % 65536))) + (1259239213903750072463081 * (r101 col / rDen col % 65536) + 1225431368955291155336808 * (r590 col / rDen col % 65536) + 1222107603090808353834216 * (r1081 col / rDen col % 65536))) + (1196441318541362519267148 * (r111 col / rDen col % 65536) + 1212313166748332233504316 * (r600 col / rDen col % 65536) + 1204613063515696499007696 * (r1091 col / rDen col % 65536))) + (1140802462202966296866521 * (r121 col / rDen col % 65536) + 839958223409632093653611 * (r610 col / rDen col % 65536) + 1282813563876595887350939 * (r1101 col / rDen col % 65536))) + (1262999643901634547089465 * (r131 col / rDen col % 65536) + 1224826420695764463461966 * (r620 col / rDen col % 65536) + 1324155457894096908945566 * (r1111 col / rDen col % 65536))) + (1206163554347949032119216 * (r141 col / rDen col % 65536) + 1208983157919220472033824 * (r630 col / rDen col % 65536) + 1207782707982029195849056 * (r1121 col / rDen col % 65536))) + (1165062567281061170422424 * (r151 col / rDen col % 65536) + 1232322644165596040460412 * (r640 col / rDen col % 65536) + 1044087367354274008743328 * (r1131 col / rDen col % 65536))) + (1263173821156118248198226 * (r161 col / rDen col % 65536) + 1362726057995069758346826 * (r650 col / rDen col % 65536) + 1282741880070885815527413 * (r1141 col / rDen col % 65536))) + (1119251072609311961763280 * (r171 col / rDen col % 65536) + 1515080050483898303102702 * (r660 col / rDen col % 65536) + 1125904564639602647509600 * (r1151 col / rDen col % 65536))) + (1246167049075390644784832 * (r181 col / rDen col % 65536) + 1267327878062514933957744 * (r670 col / rDen col % 65536) + 1279107384609056100972864 * (r1161 col / rDen col % 65536))) + (1187007093839555115136576 * (r191 col / rDen col % 65536) + 1046702173191419358964576 * (r680 col / rDen col % 65536) + 1235631901572118950241432 * (r1171 col / rDen col % 65536))) + (1203892615609738493534212 * (r201 col / rDen col % 65536) + 1206055023358025528764212 * (r690 col / rDen col % 65536) + 1209704676141602910127540 * (r1181 col / rDen col % 65536))) + (1313161495085931787008768 * (r211 col / rDen col % 65536) + 1174096267904010827974112 * (r700 col / rDen col % 65536) + 1097656557360887931115944 * (r1191 col / rDen col % 65536))) + (1174885894662628577665674 * (r221 col / rDen col % 65536) + 1433807448011725413771846 * (r710 col / rDen col % 65536) + 1162247807679239190280991 * (r1201 col / rDen col % 65536))) + (1197366597946730207346604 * (r231 col / rDen col % 65536) + 1201421204120754704002972 * (r720 col / rDen col % 65536) + 1215967274164803754118629 * (r1211 col / rDen col % 65536))) + (1251845088961648198949401 * (r241 col / rDen col % 65536) + 1023898945793559396269386 * (r730 col / rDen col % 65536) + 1140740175741688596714666 * (r1221 col / rDen col % 65536))) + (1141600465925497397971046 * (r251 col / rDen col % 65536) + 1141442453324876859452431 * (r740 col / rDen col % 65536) + 1284561144246064170296602 * (r1231 col / rDen col % 65536))) + (1219924024365819642823328 * (r261 col / rDen col % 65536) + 1214387288170452874772480 * (r750 col / rDen col % 65536) + 1250640638182299312932864 * (r1241 col / rDen col % 65536))) + (1210394984187931148580887 * (r271 col / rDen col % 65536) + 1207832710038949786943603 * (r760 col / rDen col % 65536) + 1206039468116122307109509 * (r1251 col / rDen col % 65536))) + (1206945819031203958407882 * (r281 col / rDen col % 65536) + 1209203870735820386499595 * (r770 col / rDen col % 65536) + 1202791523463766838792350 * (r1261 col / rDen col % 65536))) + (1207479538824326437314656 * (r291 col / rDen col % 65536) + 1209552226627679552620776 * (r780 col / rDen col % 65536) + 1208790016633285745270256 * (r1271 col / rDen col % 65536))) + (1194098847068867090340958 * (r301 col / rDen col % 65536) + 1129251424370957524661432 * (r790 col / rDen col % 65536) + 1259661028972534689927364 * (r1281 col / rDen col % 65536))) + (1219383258142894634316734 * (r311 col / rDen col % 65536) + 1222146055466724439121452 * (r800 col / rDen col % 65536) + 1252188333043586849388328 * (r1291 col / rDen col % 65536))) + (1234499508491592482525068 * (r321 col / rDen col % 65536) + 956314774186758944970541 * (r810 col / rDen col % 65536) + 1178667517446664748349596 * (r1301 col / rDen col % 65536))) + (1155108193439792422415302 * (r331 col / rDen col % 65536) + 1354591043916034440638658 * (r820 col / rDen col % 65536) + 1152558546186966828643564 * (r1311 col / rDen col % 65536))) + (1301242378303982650247104 * (r341 col / rDen col % 65536) + 1304592746292925298897854 * (r830 col / rDen col % 65536) + 1289581361803694125894432 * (r1321 col / rDen col % 65536))) + (1213912827854405103112072 * (r351 col / rDen col % 65536) + 1210549840131955124408152 * (r840 col / rDen col % 65536) + 1233638718710168972359600 * (r1331 col / rDen col % 65536))) + (1148357082361930856321520 * (r361 col / rDen col % 65536) + 1229685578458702580632034 * (r850 col / rDen col % 65536) + 1197469879407665973704184 * (r1341 col / rDen col % 65536))) + (1192475373978110328054895 * (r371 col / rDen col % 65536) + 1228524304453439104363702 * (r860 col / rDen col % 65536) + 1173154181701071945132682 * (r1351 col / rDen col % 65536))) + (1214281419012485275422406 * (r381 col / rDen col % 65536) + 1203286206297876775077076 * (r870 col / rDen col % 65536) + 944752656455526945195406 * (r1361 col / rDen col % 65536))) + (1183435411744303378533280 * (r391 col / rDen col % 65536) + 1227151532697860779759432 * (r880 col / rDen col % 65536) + 943110728454965574021200 * (r1371 col / rDen col % 65536))) + (1091510861381934235782346 * (r401 col / rDen col % 65536) + 1069304961378690021783157 * (r890 col / rDen col % 65536) + 1261585662401457227601906 * (r1381 col / rDen col % 65536))) + (1263769429237891338193924 * (r411 col / rDen col % 65536) + 1177276893936757063335914 * (r900 col / rDen col % 65536) + 1173427088884256320212712 * (r1391 col / rDen col % 65536))) + (1301150143185457041548273 * (r421 col / rDen col % 65536) + 1201387004335445414943557 * (r910 col / rDen col % 65536) + 1182935616726886523322293 * (r1401 col / rDen col % 65536))) + (1140656713328535355826930 * (r431 col / rDen col % 65536) + 1177787731432663880397870 * (r920 col / rDen col % 65536) + 1241869893176466624408135 * (r1411 col / rDen col % 65536))) + (1373428626786947664928298 * (r441 col / rDen col % 65536) + 1106397843616978177090793 * (r930 col / rDen col % 65536) + 1124472066211957693700762 * (r1421 col / rDen col % 65536))) + (1193676660549717128431318 * (r451 col / rDen col % 65536) + 1186680475985471800737361 * (r940 col / rDen col % 65536) + 1301502627112260156829206 * (r1431 col / rDen col % 65536))) + (1209049956227826382030127 * (r461 col / rDen col % 65536) + 1209115114990192241169266 * (r950 col / rDen col % 65536) + 1211464907030171071546286 * (r1441 col / rDen col % 65536))) + (1275735967072681936534384 * (r471 col / rDen col % 65536) + 1188720252638394816684004 * (r960 col / rDen col % 65536) + 1090640029303430266472860 * (r1451 col / rDen col % 65536))) + (1331763831377031921446736 * (r481 col / rDen col % 65536) + 1163632024319805074832564 * (r970 col / rDen col % 65536) + 1081498315941558981780356 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177451535268103838588265053 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_101 (col : Nat) : specialized101 col = jrNat 101 col := by
  rfl

def alphaSpecial101 (b : Nat) : Nat :=
  sumNat (fun j => (specialized101 (20*b+j) - if 101 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_101 (b : Nat) : alphaPart 101 b = alphaSpecial101 b := by
  unfold alphaPart alphaSpecial101
  simp only [specialized_correct_101]

theorem alpha_part_101_0 : alphaPart 101 0 = 5336004908487685723534756 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_1 : alphaPart 101 1 = 6476674238021455120606474 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_2 : alphaPart 101 2 = 7792785965308365637334420 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_3 : alphaPart 101 3 = 6476586254258382245348794 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_4 : alphaPart 101 4 = 4246946684974054246608550 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_5 : alphaPart 101 5 = 5480931215021611862093453 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_6 : alphaPart 101 6 = 4951863541783488087004928 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_7 : alphaPart 101 7 = 6843087138596485152778290 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_8 : alphaPart 101 8 = 5811413536918526375980533 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_9 : alphaPart 101 9 = 5696512213010261684819137 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_10 : alphaPart 101 10 = 7807599397466419894905495 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_11 : alphaPart 101 11 = 4868314357711288404135958 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_12 : alphaPart 101 12 = 4785929650895414264371742 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_13 : alphaPart 101 13 = 5923121591797270546010530 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_14 : alphaPart 101 14 = 4865440124994295148914415 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_15 : alphaPart 101 15 = 7040806064977738404782983 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_16 : alphaPart 101 16 = 6285360671161547858689385 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_17 : alphaPart 101 17 = 6263005800173372534921916 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_18 : alphaPart 101 18 = 6283550576776098124472030 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_19 : alphaPart 101 19 = 7118891529002330685225157 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_20 : alphaPart 101 20 = 5897598723678903835907898 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_21 : alphaPart 101 21 = 6229039453188405448463629 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_22 : alphaPart 101 22 = 6360293980899540924728262 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_23 : alphaPart 101 23 = 4037125981050798321331723 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_24 : alphaPart 101 24 = 5374871652210654118524083 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_25 : alphaPart 101 25 = 7094845958514245281292647 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_26 : alphaPart 101 26 = 5713031530383779348674124 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_27 : alphaPart 101 27 = 5335531606989227969401653 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_28 : alphaPart 101 28 = 6789127704909762910178237 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_29 : alphaPart 101 29 = 4897690269450469240814461 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_30 : alphaPart 101 30 = 6138232479850692895852205 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_31 : alphaPart 101 31 = 5845017185502634815395018 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_32 : alphaPart 101 32 = 5304569059954812673687401 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_33 : alphaPart 101 33 = 5971233393926983217041765 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_34 : alphaPart 101 34 = 6181314770241740747350684 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_35 : alphaPart 101 35 = 5672840737783932027139879 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_36 : alphaPart 101 36 = 7452933553160196965300199 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_37 : alphaPart 101 37 = 6575462633136771518064238 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_38 : alphaPart 101 38 = 6074647659770009752282227 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_39 : alphaPart 101 39 = 5021414606509047727134046 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_40 : alphaPart 101 40 = 4278304355058209558017296 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_41 : alphaPart 101 41 = 7666855551271282252638206 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_42 : alphaPart 101 42 = 5598784222775838563741252 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_43 : alphaPart 101 43 = 6978071813337446414006505 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_44 : alphaPart 101 44 = 4761835589098651148136438 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_45 : alphaPart 101 45 = 7688853107595971307705736 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_46 : alphaPart 101 46 = 6184926997848978962414781 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_47 : alphaPart 101 47 = 6586511838042068907667989 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_48 : alphaPart 101 48 = 7184722019396552358378024 := by
  rw [alpha_special_eq_101]
  decide +kernel
theorem alpha_part_101_49 : alphaPart 101 49 = 4540150671081936695632876 := by
  rw [alpha_special_eq_101]
  decide +kernel

def alphaValues101 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5336004908487685723534756 else (if b < 2 then 6476674238021455120606474 else 7792785965308365637334420)) else (if b < 4 then 6476586254258382245348794 else (if b < 5 then 4246946684974054246608550 else 5480931215021611862093453))) else (if b < 9 then (if b < 7 then 4951863541783488087004928 else (if b < 8 then 6843087138596485152778290 else 5811413536918526375980533)) else (if b < 10 then 5696512213010261684819137 else (if b < 11 then 7807599397466419894905495 else 4868314357711288404135958)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4785929650895414264371742 else (if b < 14 then 5923121591797270546010530 else 4865440124994295148914415)) else (if b < 16 then 7040806064977738404782983 else (if b < 17 then 6285360671161547858689385 else 6263005800173372534921916))) else (if b < 21 then (if b < 19 then 6283550576776098124472030 else (if b < 20 then 7118891529002330685225157 else 5897598723678903835907898)) else (if b < 23 then (if b < 22 then 6229039453188405448463629 else 6360293980899540924728262) else (if b < 24 then 4037125981050798321331723 else 5374871652210654118524083))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7094845958514245281292647 else (if b < 27 then 5713031530383779348674124 else 5335531606989227969401653)) else (if b < 29 then 6789127704909762910178237 else (if b < 30 then 4897690269450469240814461 else 6138232479850692895852205))) else (if b < 34 then (if b < 32 then 5845017185502634815395018 else (if b < 33 then 5304569059954812673687401 else 5971233393926983217041765)) else (if b < 35 then 6181314770241740747350684 else (if b < 36 then 5672840737783932027139879 else 7452933553160196965300199)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6575462633136771518064238 else (if b < 39 then 6074647659770009752282227 else 5021414606509047727134046)) else (if b < 41 then 4278304355058209558017296 else (if b < 42 then 7666855551271282252638206 else 5598784222775838563741252))) else (if b < 46 then (if b < 44 then 6978071813337446414006505 else (if b < 45 then 4761835589098651148136438 else 7688853107595971307705736)) else (if b < 48 then (if b < 47 then 6184926997848978962414781 else 6586511838042068907667989) else (if b < 49 then 7184722019396552358378024 else 4540150671081936695632876))))))

theorem alpha_row_101 : alphaRow 101 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 101 380000000000000000000000000 alphaValues101
  · intro b
    fin_cases b
    · exact alpha_part_101_0
    · exact alpha_part_101_1
    · exact alpha_part_101_2
    · exact alpha_part_101_3
    · exact alpha_part_101_4
    · exact alpha_part_101_5
    · exact alpha_part_101_6
    · exact alpha_part_101_7
    · exact alpha_part_101_8
    · exact alpha_part_101_9
    · exact alpha_part_101_10
    · exact alpha_part_101_11
    · exact alpha_part_101_12
    · exact alpha_part_101_13
    · exact alpha_part_101_14
    · exact alpha_part_101_15
    · exact alpha_part_101_16
    · exact alpha_part_101_17
    · exact alpha_part_101_18
    · exact alpha_part_101_19
    · exact alpha_part_101_20
    · exact alpha_part_101_21
    · exact alpha_part_101_22
    · exact alpha_part_101_23
    · exact alpha_part_101_24
    · exact alpha_part_101_25
    · exact alpha_part_101_26
    · exact alpha_part_101_27
    · exact alpha_part_101_28
    · exact alpha_part_101_29
    · exact alpha_part_101_30
    · exact alpha_part_101_31
    · exact alpha_part_101_32
    · exact alpha_part_101_33
    · exact alpha_part_101_34
    · exact alpha_part_101_35
    · exact alpha_part_101_36
    · exact alpha_part_101_37
    · exact alpha_part_101_38
    · exact alpha_part_101_39
    · exact alpha_part_101_40
    · exact alpha_part_101_41
    · exact alpha_part_101_42
    · exact alpha_part_101_43
    · exact alpha_part_101_44
    · exact alpha_part_101_45
    · exact alpha_part_101_46
    · exact alpha_part_101_47
    · exact alpha_part_101_48
    · exact alpha_part_101_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
