module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized260 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179872723296681070608286609 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_260 (col : Nat) : specialized260 col = jrNat 260 col := by
  rfl

def alphaSpecial260 (b : Nat) : Nat :=
  sumNat (fun j => (specialized260 (20*b+j) - if 260 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_260 (b : Nat) : alphaPart 260 b = alphaSpecial260 b := by
  unfold alphaPart alphaSpecial260
  simp only [specialized_correct_260]

theorem alpha_part_260_0 : alphaPart 260 0 = 6658087885284383769077845 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_1 : alphaPart 260 1 = 6421642237887438126799447 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_2 : alphaPart 260 2 = 8102750642590337774854028 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_3 : alphaPart 260 3 = 7240009545280034601287932 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_4 : alphaPart 260 4 = 9506169567234173885667528 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_5 : alphaPart 260 5 = 7371378312808352516347728 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_6 : alphaPart 260 6 = 7302775350027424283055218 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_7 : alphaPart 260 7 = 7458285475827149294614424 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_8 : alphaPart 260 8 = 7159646715845837544189520 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_9 : alphaPart 260 9 = 6836201654801409686899356 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_10 : alphaPart 260 10 = 6983031004997734452234329 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_11 : alphaPart 260 11 = 6645292431869275664145013 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_12 : alphaPart 260 12 = 6897183612433332087157275 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_13 : alphaPart 260 13 = 6191075326878812452921103 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_14 : alphaPart 260 14 = 8445638395094620022363006 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_15 : alphaPart 260 15 = 7089284554841073275312905 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_16 : alphaPart 260 16 = 5429609625346028322109956 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_17 : alphaPart 260 17 = 5177182854240994544671289 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_18 : alphaPart 260 18 = 4954719056799185108219307 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_19 : alphaPart 260 19 = 5480027828003283005309210 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_20 : alphaPart 260 20 = 5007676964385646569975054 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_21 : alphaPart 260 21 = 7415262047490101863732682 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_22 : alphaPart 260 22 = 6042104037037499643270937 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_23 : alphaPart 260 23 = 6589409330059343217877757 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_24 : alphaPart 260 24 = 7803240419080681962119870 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_25 : alphaPart 260 25 = 8009820061733999944490845 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_26 : alphaPart 260 26 = 6898792090065778003114657 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_27 : alphaPart 260 27 = 6076793086809309447500706 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_28 : alphaPart 260 28 = 5194687896631414019960068 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_29 : alphaPart 260 29 = 4237946023029532798007589 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_30 : alphaPart 260 30 = 6545216061539897554069503 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_31 : alphaPart 260 31 = 8840735194460872910351192 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_32 : alphaPart 260 32 = 5573150361680149987121356 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_33 : alphaPart 260 33 = 9658364390789746176641716 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_34 : alphaPart 260 34 = 9005856295089008933795861 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_35 : alphaPart 260 35 = 5439770325693893826303171 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_36 : alphaPart 260 36 = 5330476004984361287622797 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_37 : alphaPart 260 37 = 3796748987397233153207611 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_38 : alphaPart 260 38 = 6171058600680665140949282 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_39 : alphaPart 260 39 = 5220453231848095073333514 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_40 : alphaPart 260 40 = 5959672703588067116398604 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_41 : alphaPart 260 41 = 6895143579532145710240324 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_42 : alphaPart 260 42 = 6754150881649530760221646 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_43 : alphaPart 260 43 = 6726405678202822662490103 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_44 : alphaPart 260 44 = 6195866958127308597393810 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_45 : alphaPart 260 45 = 5767233033703422292270431 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_46 : alphaPart 260 46 = 5882655651978265370473423 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_47 : alphaPart 260 47 = 5977328419813932680343369 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_48 : alphaPart 260 48 = 6751252629671825509879735 := by
  rw [alpha_special_eq_260]
  decide +kernel
theorem alpha_part_260_49 : alphaPart 260 49 = 6840944097018494322023374 := by
  rw [alpha_special_eq_260]
  decide +kernel

def alphaValues260 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6658087885284383769077845 else (if b < 2 then 6421642237887438126799447 else 8102750642590337774854028)) else (if b < 4 then 7240009545280034601287932 else (if b < 5 then 9506169567234173885667528 else 7371378312808352516347728))) else (if b < 9 then (if b < 7 then 7302775350027424283055218 else (if b < 8 then 7458285475827149294614424 else 7159646715845837544189520)) else (if b < 10 then 6836201654801409686899356 else (if b < 11 then 6983031004997734452234329 else 6645292431869275664145013)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6897183612433332087157275 else (if b < 14 then 6191075326878812452921103 else 8445638395094620022363006)) else (if b < 16 then 7089284554841073275312905 else (if b < 17 then 5429609625346028322109956 else 5177182854240994544671289))) else (if b < 21 then (if b < 19 then 4954719056799185108219307 else (if b < 20 then 5480027828003283005309210 else 5007676964385646569975054)) else (if b < 23 then (if b < 22 then 7415262047490101863732682 else 6042104037037499643270937) else (if b < 24 then 6589409330059343217877757 else 7803240419080681962119870))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8009820061733999944490845 else (if b < 27 then 6898792090065778003114657 else 6076793086809309447500706)) else (if b < 29 then 5194687896631414019960068 else (if b < 30 then 4237946023029532798007589 else 6545216061539897554069503))) else (if b < 34 then (if b < 32 then 8840735194460872910351192 else (if b < 33 then 5573150361680149987121356 else 9658364390789746176641716)) else (if b < 35 then 9005856295089008933795861 else (if b < 36 then 5439770325693893826303171 else 5330476004984361287622797)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3796748987397233153207611 else (if b < 39 then 6171058600680665140949282 else 5220453231848095073333514)) else (if b < 41 then 5959672703588067116398604 else (if b < 42 then 6895143579532145710240324 else 6754150881649530760221646))) else (if b < 46 then (if b < 44 then 6726405678202822662490103 else (if b < 45 then 6195866958127308597393810 else 5767233033703422292270431)) else (if b < 48 then (if b < 47 then 5882655651978265370473423 else 5977328419813932680343369) else (if b < 49 then 6751252629671825509879735 else 6840944097018494322023374))))))

theorem alpha_row_260 : alphaRow 260 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 260 380000000000000000000000000 alphaValues260
  · intro b
    fin_cases b
    · exact alpha_part_260_0
    · exact alpha_part_260_1
    · exact alpha_part_260_2
    · exact alpha_part_260_3
    · exact alpha_part_260_4
    · exact alpha_part_260_5
    · exact alpha_part_260_6
    · exact alpha_part_260_7
    · exact alpha_part_260_8
    · exact alpha_part_260_9
    · exact alpha_part_260_10
    · exact alpha_part_260_11
    · exact alpha_part_260_12
    · exact alpha_part_260_13
    · exact alpha_part_260_14
    · exact alpha_part_260_15
    · exact alpha_part_260_16
    · exact alpha_part_260_17
    · exact alpha_part_260_18
    · exact alpha_part_260_19
    · exact alpha_part_260_20
    · exact alpha_part_260_21
    · exact alpha_part_260_22
    · exact alpha_part_260_23
    · exact alpha_part_260_24
    · exact alpha_part_260_25
    · exact alpha_part_260_26
    · exact alpha_part_260_27
    · exact alpha_part_260_28
    · exact alpha_part_260_29
    · exact alpha_part_260_30
    · exact alpha_part_260_31
    · exact alpha_part_260_32
    · exact alpha_part_260_33
    · exact alpha_part_260_34
    · exact alpha_part_260_35
    · exact alpha_part_260_36
    · exact alpha_part_260_37
    · exact alpha_part_260_38
    · exact alpha_part_260_39
    · exact alpha_part_260_40
    · exact alpha_part_260_41
    · exact alpha_part_260_42
    · exact alpha_part_260_43
    · exact alpha_part_260_44
    · exact alpha_part_260_45
    · exact alpha_part_260_46
    · exact alpha_part_260_47
    · exact alpha_part_260_48
    · exact alpha_part_260_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
