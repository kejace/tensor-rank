module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized790 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r7 col / rDen col % 65536) + 1119458612571747474883984 * (r499 col / rDen col % 65536) + 1394415984251328654407098 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r17 col / rDen col % 65536) + 1227186334008463209660868 * (r509 col / rDen col % 65536) + 1240913058795785336758664 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r27 col / rDen col % 65536) + 1189310546559326070000820 * (r519 col / rDen col % 65536) + 1251067311398340571249720 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r37 col / rDen col % 65536) + 1296943802182799874658828 * (r529 col / rDen col % 65536) + 1245331213215921033403072 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r47 col / rDen col % 65536) + 1247336081357445247781163 * (r539 col / rDen col % 65536) + 1182010205007590142572499 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r57 col / rDen col % 65536) + 1187517710223558224179901 * (r549 col / rDen col % 65536) + 1189814952058361512552571 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r67 col / rDen col % 65536) + 1130465491945764833250973 * (r559 col / rDen col % 65536) + 1476834090447441872209687 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r77 col / rDen col % 65536) + 1218055587600810249203324 * (r569 col / rDen col % 65536) + 1259084927122529398622818 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r87 col / rDen col % 65536) + 1107417896076326934137456 * (r579 col / rDen col % 65536) + 1039147231127742124908784 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r97 col / rDen col % 65536) + 1209921749616842790170848 * (r589 col / rDen col % 65536) + 1212116825143621034971150 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r107 col / rDen col % 65536) + 1203546635122607135786038 * (r599 col / rDen col % 65536) + 1196920859664108340342588 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r117 col / rDen col % 65536) + 1215135521726416099114586 * (r609 col / rDen col % 65536) + 1206668556441766732310798 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r127 col / rDen col % 65536) + 1207947408221763697118186 * (r619 col / rDen col % 65536) + 1209784452074551422049194 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r137 col / rDen col % 65536) + 1126219157994934976448515 * (r629 col / rDen col % 65536) + 1031007360223368142242932 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r147 col / rDen col % 65536) + 810300372601161549581266 * (r639 col / rDen col % 65536) + 980988419831610583917591 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r157 col / rDen col % 65536) + 1197571721507575243149368 * (r649 col / rDen col % 65536) + 1185921627997821707346350 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r167 col / rDen col % 65536) + 1167126606316802154995914 * (r659 col / rDen col % 65536) + 1202860959654519514718168 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r177 col / rDen col % 65536) + 1206207965124268719666744 * (r669 col / rDen col % 65536) + 1204158724530180514604664 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r187 col / rDen col % 65536) + 1383998814601987646991397 * (r679 col / rDen col % 65536) + 1202114701169863281394060 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r197 col / rDen col % 65536) + 1014793738668632013099628 * (r689 col / rDen col % 65536) + 994962225523031622932296 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r207 col / rDen col % 65536) + 1206838865842026834312803 * (r699 col / rDen col % 65536) + 1218225766186459490591155 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r217 col / rDen col % 65536) + 1322983060006959530223980 * (r709 col / rDen col % 65536) + 1205886906403642588819244 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r227 col / rDen col % 65536) + 1136405257556036228619816 * (r719 col / rDen col % 65536) + 1141952407917133707862496 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r237 col / rDen col % 65536) + 1410337477332143529811800 * (r729 col / rDen col % 65536) + 1417303528750812197866165 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r247 col / rDen col % 65536) + 1288123424867905274664145 * (r739 col / rDen col % 65536) + 1221551489146944857686670 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r257 col / rDen col % 65536) + 1224886379521656757790200 * (r749 col / rDen col % 65536) + 1121643898027920764078056 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r267 col / rDen col % 65536) + 1217081094887962240959764 * (r759 col / rDen col % 65536) + 1243347702677376134118225 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r277 col / rDen col % 65536) + 1195530567096331300625107 * (r769 col / rDen col % 65536) + 1186870176272731980476614 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r287 col / rDen col % 65536) + 1219647754998184454355331 * (r779 col / rDen col % 65536) + 1220495716652443481486713 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r297 col / rDen col % 65536) + 1216527004224088334040064 * (r789 col / rDen col % 65536) + 1199525104038845579238400 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r307 col / rDen col % 65536) + 1005693805170682821861416 * (r799 col / rDen col % 65536) + 1062232568044064308140536 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r317 col / rDen col % 65536) + 1199916921244828039388125 * (r809 col / rDen col % 65536) + 1175291336782756142438017 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r327 col / rDen col % 65536) + 1300233266881234678239094 * (r819 col / rDen col % 65536) + 1143524797323398197531204 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r337 col / rDen col % 65536) + 1337635970409128270588689 * (r829 col / rDen col % 65536) + 1263073728553817806856011 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r347 col / rDen col % 65536) + 1262481130426350727496432 * (r839 col / rDen col % 65536) + 1233636110865458720160816 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r357 col / rDen col % 65536) + 1189212910403686343927408 * (r849 col / rDen col % 65536) + 1282380142474290871588376 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r367 col / rDen col % 65536) + 1204888127512840631405696 * (r859 col / rDen col % 65536) + 1183567095864274984789856 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r377 col / rDen col % 65536) + 1408333247186117719276372 * (r869 col / rDen col % 65536) + 1176777374053590322272580 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r387 col / rDen col % 65536) + 1348543402581884886538360 * (r879 col / rDen col % 65536) + 1189031067598225043407744 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r397 col / rDen col % 65536) + 1141969762803349904406280 * (r889 col / rDen col % 65536) + 1193712985095415457258590 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r407 col / rDen col % 65536) + 1265837158947861426567904 * (r899 col / rDen col % 65536) + 899901505078780424089984 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r417 col / rDen col % 65536) + 1190140061232352483054560 * (r909 col / rDen col % 65536) + 1222552225000607916049645 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r427 col / rDen col % 65536) + 1142143414460794126481089 * (r919 col / rDen col % 65536) + 1209699925620829005236053 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r437 col / rDen col % 65536) + 1221290493144377886569746 * (r929 col / rDen col % 65536) + 1159306872144577917084034 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r447 col / rDen col % 65536) + 1284702598623491316605947 * (r939 col / rDen col % 65536) + 1271952861050074411804339 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r457 col / rDen col % 65536) + 1205617614165056071400730 * (r949 col / rDen col % 65536) + 1213780546565177193833654 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r467 col / rDen col % 65536) + 1218352032250397322199834 * (r959 col / rDen col % 65536) + 1202449856912255107316820 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r477 col / rDen col % 65536) + 1194243939112031035838075 * (r969 col / rDen col % 65536) + 1318743843775861563713039 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r487 col / rDen col % 65536) + 1281461464276582998524584 * (r979 col / rDen col % 65536) + 1167008998831240545696064 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178019233909927516194220690 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_790 (col : Nat) : specialized790 col = jrNat 790 col := by
  rfl

def alphaSpecial790 (b : Nat) : Nat :=
  sumNat (fun j => (specialized790 (20*b+j) - if 790 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_790 (b : Nat) : alphaPart 790 b = alphaSpecial790 b := by
  unfold alphaPart alphaSpecial790
  simp only [specialized_correct_790]

theorem alpha_part_790_0 : alphaPart 790 0 = 5506954541009663894248102 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_1 : alphaPart 790 1 = 5054631559113411721007885 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_2 : alphaPart 790 2 = 7282789881854316507426496 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_3 : alphaPart 790 3 = 7866213765779366429153031 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_4 : alphaPart 790 4 = 4998512886615059132174986 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_5 : alphaPart 790 5 = 4923333092231393439502944 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_6 : alphaPart 790 6 = 4617856527167532960355520 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_7 : alphaPart 790 7 = 6693003375939482272868947 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_8 : alphaPart 790 8 = 4840327384560720704286584 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_9 : alphaPart 790 9 = 3652688611804234697745184 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_10 : alphaPart 790 10 = 4891721186012203107346781 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_11 : alphaPart 790 11 = 4807269416638420142807855 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_12 : alphaPart 790 12 = 7031535103097270717532725 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_13 : alphaPart 790 13 = 7399767624042937905673128 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_14 : alphaPart 790 14 = 4604506051427289000789193 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_15 : alphaPart 790 15 = 5807983227795906664165250 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_16 : alphaPart 790 16 = 5347521883457484970053576 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_17 : alphaPart 790 17 = 6543358998776042479952980 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_18 : alphaPart 790 18 = 4436866589695053367290582 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_19 : alphaPart 790 19 = 4560307190936009720686024 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_20 : alphaPart 790 20 = 5170667204289837929414236 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_21 : alphaPart 790 21 = 4735308486819116994553433 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_22 : alphaPart 790 22 = 6014034804921928098050640 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_23 : alphaPart 790 23 = 5033333390527375926991005 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_24 : alphaPart 790 24 = 5468295924348938643091715 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_25 : alphaPart 790 25 = 5180299612014407650256526 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_26 : alphaPart 790 26 = 4692614361494762012941344 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_27 : alphaPart 790 27 = 5047050103028168232053781 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_28 : alphaPart 790 28 = 4601618888956285237653944 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_29 : alphaPart 790 29 = 6425620584397606541016366 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_30 : alphaPart 790 30 = 5493392903230014850917048 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_31 : alphaPart 790 31 = 3455638723574969430283549 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_32 : alphaPart 790 32 = 4309343032995158945401015 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_33 : alphaPart 790 33 = 4832998563242910575859064 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_34 : alphaPart 790 34 = 4895368715158711597438299 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_35 : alphaPart 790 35 = 5106521802380583538993289 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_36 : alphaPart 790 36 = 6545342080441986710569241 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_37 : alphaPart 790 37 = 5360561235198483140968964 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_38 : alphaPart 790 38 = 4832597371747236368072938 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_39 : alphaPart 790 39 = 5606102322713245335338674 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_40 : alphaPart 790 40 = 6105535870678550472020944 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_41 : alphaPart 790 41 = 5645536036717166418485623 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_42 : alphaPart 790 42 = 5590147063448888564162854 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_43 : alphaPart 790 43 = 5623846788297564138834868 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_44 : alphaPart 790 44 = 6725366938735817538757565 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_45 : alphaPart 790 45 = 5302158447234002649626423 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_46 : alphaPart 790 46 = 4064247137932115666154648 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_47 : alphaPart 790 47 = 5274435107927522179340971 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_48 : alphaPart 790 48 = 7740222865094872006273305 := by
  rw [alpha_special_eq_790]
  decide +kernel
theorem alpha_part_790_49 : alphaPart 790 49 = 5230390485833303209528683 := by
  rw [alpha_special_eq_790]
  decide +kernel

def alphaValues790 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5506954541009663894248102 else (if b < 2 then 5054631559113411721007885 else 7282789881854316507426496)) else (if b < 4 then 7866213765779366429153031 else (if b < 5 then 4998512886615059132174986 else 4923333092231393439502944))) else (if b < 9 then (if b < 7 then 4617856527167532960355520 else (if b < 8 then 6693003375939482272868947 else 4840327384560720704286584)) else (if b < 10 then 3652688611804234697745184 else (if b < 11 then 4891721186012203107346781 else 4807269416638420142807855)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7031535103097270717532725 else (if b < 14 then 7399767624042937905673128 else 4604506051427289000789193)) else (if b < 16 then 5807983227795906664165250 else (if b < 17 then 5347521883457484970053576 else 6543358998776042479952980))) else (if b < 21 then (if b < 19 then 4436866589695053367290582 else (if b < 20 then 4560307190936009720686024 else 5170667204289837929414236)) else (if b < 23 then (if b < 22 then 4735308486819116994553433 else 6014034804921928098050640) else (if b < 24 then 5033333390527375926991005 else 5468295924348938643091715))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5180299612014407650256526 else (if b < 27 then 4692614361494762012941344 else 5047050103028168232053781)) else (if b < 29 then 4601618888956285237653944 else (if b < 30 then 6425620584397606541016366 else 5493392903230014850917048))) else (if b < 34 then (if b < 32 then 3455638723574969430283549 else (if b < 33 then 4309343032995158945401015 else 4832998563242910575859064)) else (if b < 35 then 4895368715158711597438299 else (if b < 36 then 5106521802380583538993289 else 6545342080441986710569241)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5360561235198483140968964 else (if b < 39 then 4832597371747236368072938 else 5606102322713245335338674)) else (if b < 41 then 6105535870678550472020944 else (if b < 42 then 5645536036717166418485623 else 5590147063448888564162854))) else (if b < 46 then (if b < 44 then 5623846788297564138834868 else (if b < 45 then 6725366938735817538757565 else 5302158447234002649626423)) else (if b < 48 then (if b < 47 then 4064247137932115666154648 else 5274435107927522179340971) else (if b < 49 then 7740222865094872006273305 else 5230390485833303209528683))))))

theorem alpha_row_790 : alphaRow 790 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 790 380000000000000000000000000 alphaValues790
  · intro b
    fin_cases b
    · exact alpha_part_790_0
    · exact alpha_part_790_1
    · exact alpha_part_790_2
    · exact alpha_part_790_3
    · exact alpha_part_790_4
    · exact alpha_part_790_5
    · exact alpha_part_790_6
    · exact alpha_part_790_7
    · exact alpha_part_790_8
    · exact alpha_part_790_9
    · exact alpha_part_790_10
    · exact alpha_part_790_11
    · exact alpha_part_790_12
    · exact alpha_part_790_13
    · exact alpha_part_790_14
    · exact alpha_part_790_15
    · exact alpha_part_790_16
    · exact alpha_part_790_17
    · exact alpha_part_790_18
    · exact alpha_part_790_19
    · exact alpha_part_790_20
    · exact alpha_part_790_21
    · exact alpha_part_790_22
    · exact alpha_part_790_23
    · exact alpha_part_790_24
    · exact alpha_part_790_25
    · exact alpha_part_790_26
    · exact alpha_part_790_27
    · exact alpha_part_790_28
    · exact alpha_part_790_29
    · exact alpha_part_790_30
    · exact alpha_part_790_31
    · exact alpha_part_790_32
    · exact alpha_part_790_33
    · exact alpha_part_790_34
    · exact alpha_part_790_35
    · exact alpha_part_790_36
    · exact alpha_part_790_37
    · exact alpha_part_790_38
    · exact alpha_part_790_39
    · exact alpha_part_790_40
    · exact alpha_part_790_41
    · exact alpha_part_790_42
    · exact alpha_part_790_43
    · exact alpha_part_790_44
    · exact alpha_part_790_45
    · exact alpha_part_790_46
    · exact alpha_part_790_47
    · exact alpha_part_790_48
    · exact alpha_part_790_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
