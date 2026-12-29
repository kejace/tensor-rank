module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized360 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r3 col / rDen col % 65536) + 1268414588634079286283200 * (r496 col / rDen col % 65536) + 1107989945524149298352416 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r13 col / rDen col % 65536) + 1196158913129932224879172 * (r506 col / rDen col % 65536) + 1212727026125949442333782 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r23 col / rDen col % 65536) + 1218388901729413636803190 * (r516 col / rDen col % 65536) + 1169471355372454631204362 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r33 col / rDen col % 65536) + 1146781274757468355139107 * (r526 col / rDen col % 65536) + 1166137257866353996569877 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r43 col / rDen col % 65536) + 1204440956261668967944779 * (r536 col / rDen col % 65536) + 1219275186544783133104425 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r53 col / rDen col % 65536) + 1184054375870460736982051 * (r546 col / rDen col % 65536) + 1330933077695062451050576 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r63 col / rDen col % 65536) + 1139525602615389176264320 * (r556 col / rDen col % 65536) + 1298435631272149496828032 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r73 col / rDen col % 65536) + 1245345288930765467034854 * (r566 col / rDen col % 65536) + 1178585927030528998622906 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r83 col / rDen col % 65536) + 1286041315793965213071651 * (r576 col / rDen col % 65536) + 1334687831630647145856126 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r93 col / rDen col % 65536) + 1157419923404663383007392 * (r586 col / rDen col % 65536) + 1265775575121978423499354 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r103 col / rDen col % 65536) + 1273186489380350654484568 * (r596 col / rDen col % 65536) + 1067341237058549142253012 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r113 col / rDen col % 65536) + 1130410214126197897694511 * (r606 col / rDen col % 65536) + 1313951462902598518508434 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r123 col / rDen col % 65536) + 1231126455701280196176701 * (r616 col / rDen col % 65536) + 1239190255029722489743561 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r133 col / rDen col % 65536) + 1127680118883992776121079 * (r626 col / rDen col % 65536) + 1078856692557518686603502 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r143 col / rDen col % 65536) + 1278439375029077616770938 * (r636 col / rDen col % 65536) + 1197810620066270577775300 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r153 col / rDen col % 65536) + 1140653550724020137595964 * (r646 col / rDen col % 65536) + 1453479498661151436098152 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r163 col / rDen col % 65536) + 1275535672349885342859496 * (r656 col / rDen col % 65536) + 1301218950548817231617596 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r173 col / rDen col % 65536) + 1218379102170083356122266 * (r666 col / rDen col % 65536) + 1157260173689042075964466 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r183 col / rDen col % 65536) + 1138178094030857312582695 * (r676 col / rDen col % 65536) + 1179528014079630524538088 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r193 col / rDen col % 65536) + 1204091452447488978452998 * (r686 col / rDen col % 65536) + 1213615122394651777671548 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r203 col / rDen col % 65536) + 1254520517788794148015993 * (r696 col / rDen col % 65536) + 1209900856759159925697745 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r213 col / rDen col % 65536) + 1083643419422911447159009 * (r706 col / rDen col % 65536) + 1139349590472099407442586 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r223 col / rDen col % 65536) + 1211940065744928969423734 * (r716 col / rDen col % 65536) + 1205942350892317146555514 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r233 col / rDen col % 65536) + 1202173560707956167397128 * (r726 col / rDen col % 65536) + 1216254982274084656742008 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r243 col / rDen col % 65536) + 1168453710424483697474077 * (r736 col / rDen col % 65536) + 1194395965085722630570129 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r253 col / rDen col % 65536) + 1244872196352074428769128 * (r746 col / rDen col % 65536) + 1226506450492720298634664 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r263 col / rDen col % 65536) + 1262832727048193114596108 * (r756 col / rDen col % 65536) + 1206525339708742686828304 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r273 col / rDen col % 65536) + 1220747241056412240066637 * (r766 col / rDen col % 65536) + 1212598009121913880733266 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r283 col / rDen col % 65536) + 1288450197024352682113621 * (r776 col / rDen col % 65536) + 1078929934263121960959091 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r293 col / rDen col % 65536) + 1171245945087357123336972 * (r786 col / rDen col % 65536) + 1164717115098754589771944 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r303 col / rDen col % 65536) + 1180695129341253650968747 * (r796 col / rDen col % 65536) + 1232441237600662814825548 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r313 col / rDen col % 65536) + 1202740186603531343274188 * (r806 col / rDen col % 65536) + 1308410779432993921143672 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r323 col / rDen col % 65536) + 1217125842600475556481316 * (r816 col / rDen col % 65536) + 1214412464342473099225756 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r333 col / rDen col % 65536) + 1128675388805277083940353 * (r826 col / rDen col % 65536) + 1169561351191833147177063 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r343 col / rDen col % 65536) + 1312674606047106327448397 * (r836 col / rDen col % 65536) + 1364533962679933271970870 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r353 col / rDen col % 65536) + 1225363099721412192192554 * (r846 col / rDen col % 65536) + 1204652332520623592903947 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r363 col / rDen col % 65536) + 1212654516827319294174464 * (r856 col / rDen col % 65536) + 1199665372775533359692668 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r373 col / rDen col % 65536) + 1090680391128288620305571 * (r866 col / rDen col % 65536) + 1230662833684460968162846 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r383 col / rDen col % 65536) + 1041344030577004428211417 * (r876 col / rDen col % 65536) + 1359165403070352253819839 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r393 col / rDen col % 65536) + 1328756929965717161396488 * (r886 col / rDen col % 65536) + 1314983405507257110716876 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r403 col / rDen col % 65536) + 1241577206377982424485651 * (r896 col / rDen col % 65536) + 1147432495387262464036701 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r413 col / rDen col % 65536) + 1205898738148319458111392 * (r906 col / rDen col % 65536) + 1168221949948011277010709 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r423 col / rDen col % 65536) + 1165576952497024482949961 * (r916 col / rDen col % 65536) + 1187487763415097155100736 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r433 col / rDen col % 65536) + 1201768975556608394269096 * (r926 col / rDen col % 65536) + 1142597796737753577426500 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r443 col / rDen col % 65536) + 1192948754968780922969599 * (r936 col / rDen col % 65536) + 1232517101381248084884793 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r453 col / rDen col % 65536) + 1160175385788403842931063 * (r946 col / rDen col % 65536) + 1205228332576740525561400 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r463 col / rDen col % 65536) + 1272472098033420077061577 * (r956 col / rDen col % 65536) + 1157569467187230245993252 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r473 col / rDen col % 65536) + 1192584190371322225427752 * (r966 col / rDen col % 65536) + 1258339428473408748448744 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r483 col / rDen col % 65536) + 1329339635783748738149532 * (r976 col / rDen col % 65536) + 1526979461363430624563322 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178615799325718838743645706 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_360 (col : Nat) : specialized360 col = jrNat 360 col := by
  rfl

def alphaSpecial360 (b : Nat) : Nat :=
  sumNat (fun j => (specialized360 (20*b+j) - if 360 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_360 (b : Nat) : alphaPart 360 b = alphaSpecial360 b := by
  unfold alphaPart alphaSpecial360
  simp only [specialized_correct_360]

theorem alpha_part_360_0 : alphaPart 360 0 = 5105417778596018553398461 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_1 : alphaPart 360 1 = 4105884787801685989308793 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_2 : alphaPart 360 2 = 5100032595206463141031591 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_3 : alphaPart 360 3 = 7646633138727448927329609 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_4 : alphaPart 360 4 = 3802500940200295476772656 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_5 : alphaPart 360 5 = 4618280504861016477009043 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_6 : alphaPart 360 6 = 6398023353045672465310081 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_7 : alphaPart 360 7 = 3832649557856826761799063 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_8 : alphaPart 360 8 = 7037409065638428056599426 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_9 : alphaPart 360 9 = 6099400067764615425415070 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_10 : alphaPart 360 10 = 5320936763706984839459610 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_11 : alphaPart 360 11 = 5174565696042225363740358 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_12 : alphaPart 360 12 = 6650576823538145462267268 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_13 : alphaPart 360 13 = 4352113232402211582561095 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_14 : alphaPart 360 14 = 4343475967233493870077446 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_15 : alphaPart 360 15 = 4521304404718429721513167 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_16 : alphaPart 360 16 = 4058989508933640857964806 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_17 : alphaPart 360 17 = 5470314202963820715723660 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_18 : alphaPart 360 18 = 6460549150327756082583709 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_19 : alphaPart 360 19 = 5153247600718257757311415 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_20 : alphaPart 360 20 = 6952162324793161852891619 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_21 : alphaPart 360 21 = 8385668430743929404704257 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_22 : alphaPart 360 22 = 7262242339231696791451274 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_23 : alphaPart 360 23 = 5265777670725939167746014 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_24 : alphaPart 360 24 = 5749910928156151508843217 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_25 : alphaPart 360 25 = 4148296673379672125225671 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_26 : alphaPart 360 26 = 5572948759309926275178317 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_27 : alphaPart 360 27 = 5655421972362908264521366 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_28 : alphaPart 360 28 = 4996275090942575374355291 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_29 : alphaPart 360 29 = 3899396228354199879697635 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_30 : alphaPart 360 30 = 5133808174736355959455238 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_31 : alphaPart 360 31 = 4628314675591385824551699 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_32 : alphaPart 360 32 = 4461287012866377885997469 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_33 : alphaPart 360 33 = 5846724902240057238567805 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_34 : alphaPart 360 34 = 4557076344038343454988517 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_35 : alphaPart 360 35 = 4243826035133540715117564 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_36 : alphaPart 360 36 = 5690164537780439318696882 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_37 : alphaPart 360 37 = 5597653444683312653962603 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_38 : alphaPart 360 38 = 4000303903163962207017661 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_39 : alphaPart 360 39 = 5243046794610050220354967 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_40 : alphaPart 360 40 = 4899034432446829024627910 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_41 : alphaPart 360 41 = 5355713216737448094209449 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_42 : alphaPart 360 42 = 4501385071449220990433075 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_43 : alphaPart 360 43 = 5365464140798592326442661 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_44 : alphaPart 360 44 = 5630062206925013846440770 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_45 : alphaPart 360 45 = 6363753084844682567694200 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_46 : alphaPart 360 46 = 4737605421768011898176467 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_47 : alphaPart 360 47 = 5773573881414102048595398 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_48 : alphaPart 360 48 = 5147130542904278634995542 := by
  rw [alpha_special_eq_360]
  decide +kernel
theorem alpha_part_360_49 : alphaPart 360 49 = 4893483687950814443405103 := by
  rw [alpha_special_eq_360]
  decide +kernel

def alphaValues360 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5105417778596018553398461 else (if b < 2 then 4105884787801685989308793 else 5100032595206463141031591)) else (if b < 4 then 7646633138727448927329609 else (if b < 5 then 3802500940200295476772656 else 4618280504861016477009043))) else (if b < 9 then (if b < 7 then 6398023353045672465310081 else (if b < 8 then 3832649557856826761799063 else 7037409065638428056599426)) else (if b < 10 then 6099400067764615425415070 else (if b < 11 then 5320936763706984839459610 else 5174565696042225363740358)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6650576823538145462267268 else (if b < 14 then 4352113232402211582561095 else 4343475967233493870077446)) else (if b < 16 then 4521304404718429721513167 else (if b < 17 then 4058989508933640857964806 else 5470314202963820715723660))) else (if b < 21 then (if b < 19 then 6460549150327756082583709 else (if b < 20 then 5153247600718257757311415 else 6952162324793161852891619)) else (if b < 23 then (if b < 22 then 8385668430743929404704257 else 7262242339231696791451274) else (if b < 24 then 5265777670725939167746014 else 5749910928156151508843217))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4148296673379672125225671 else (if b < 27 then 5572948759309926275178317 else 5655421972362908264521366)) else (if b < 29 then 4996275090942575374355291 else (if b < 30 then 3899396228354199879697635 else 5133808174736355959455238))) else (if b < 34 then (if b < 32 then 4628314675591385824551699 else (if b < 33 then 4461287012866377885997469 else 5846724902240057238567805)) else (if b < 35 then 4557076344038343454988517 else (if b < 36 then 4243826035133540715117564 else 5690164537780439318696882)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5597653444683312653962603 else (if b < 39 then 4000303903163962207017661 else 5243046794610050220354967)) else (if b < 41 then 4899034432446829024627910 else (if b < 42 then 5355713216737448094209449 else 4501385071449220990433075))) else (if b < 46 then (if b < 44 then 5365464140798592326442661 else (if b < 45 then 5630062206925013846440770 else 6363753084844682567694200)) else (if b < 48 then (if b < 47 then 4737605421768011898176467 else 5773573881414102048595398) else (if b < 49 then 5147130542904278634995542 else 4893483687950814443405103))))))

theorem alpha_row_360 : alphaRow 360 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 360 380000000000000000000000000 alphaValues360
  · intro b
    fin_cases b
    · exact alpha_part_360_0
    · exact alpha_part_360_1
    · exact alpha_part_360_2
    · exact alpha_part_360_3
    · exact alpha_part_360_4
    · exact alpha_part_360_5
    · exact alpha_part_360_6
    · exact alpha_part_360_7
    · exact alpha_part_360_8
    · exact alpha_part_360_9
    · exact alpha_part_360_10
    · exact alpha_part_360_11
    · exact alpha_part_360_12
    · exact alpha_part_360_13
    · exact alpha_part_360_14
    · exact alpha_part_360_15
    · exact alpha_part_360_16
    · exact alpha_part_360_17
    · exact alpha_part_360_18
    · exact alpha_part_360_19
    · exact alpha_part_360_20
    · exact alpha_part_360_21
    · exact alpha_part_360_22
    · exact alpha_part_360_23
    · exact alpha_part_360_24
    · exact alpha_part_360_25
    · exact alpha_part_360_26
    · exact alpha_part_360_27
    · exact alpha_part_360_28
    · exact alpha_part_360_29
    · exact alpha_part_360_30
    · exact alpha_part_360_31
    · exact alpha_part_360_32
    · exact alpha_part_360_33
    · exact alpha_part_360_34
    · exact alpha_part_360_35
    · exact alpha_part_360_36
    · exact alpha_part_360_37
    · exact alpha_part_360_38
    · exact alpha_part_360_39
    · exact alpha_part_360_40
    · exact alpha_part_360_41
    · exact alpha_part_360_42
    · exact alpha_part_360_43
    · exact alpha_part_360_44
    · exact alpha_part_360_45
    · exact alpha_part_360_46
    · exact alpha_part_360_47
    · exact alpha_part_360_48
    · exact alpha_part_360_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
