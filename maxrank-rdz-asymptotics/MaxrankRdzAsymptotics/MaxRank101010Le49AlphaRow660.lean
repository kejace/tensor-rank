module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized660 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r6 col / rDen col % 65536) + 1077449042110861867705808 * (r496 col / rDen col % 65536) + 1432005296273549000145496 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r16 col / rDen col % 65536) + 1151994484074446377205872 * (r506 col / rDen col % 65536) + 1225876500941613040576232 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r26 col / rDen col % 65536) + 1220940281295628904409439 * (r516 col / rDen col % 65536) + 1158833878846050437241313 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r36 col / rDen col % 65536) + 1001257077026318445264202 * (r526 col / rDen col % 65536) + 1065939064528551904423622 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r46 col / rDen col % 65536) + 1302069634384185279539116 * (r536 col / rDen col % 65536) + 993985153543240180956196 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r56 col / rDen col % 65536) + 1234536911694423600508586 * (r546 col / rDen col % 65536) + 1083290205002032708397152 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r66 col / rDen col % 65536) + 1234927179505072138850397 * (r556 col / rDen col % 65536) + 1175390235328798482650705 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r76 col / rDen col % 65536) + 1205190717967918926394172 * (r566 col / rDen col % 65536) + 1212037413080426191052036 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r86 col / rDen col % 65536) + 1097678616451107130047026 * (r576 col / rDen col % 65536) + 1027500907707647121821876 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r96 col / rDen col % 65536) + 1217590277179968120255920 * (r586 col / rDen col % 65536) + 1199362403958578235530803 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r106 col / rDen col % 65536) + 1231507467897128159223476 * (r596 col / rDen col % 65536) + 1159172008190595007868326 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r116 col / rDen col % 65536) + 1129344966612118759296116 * (r606 col / rDen col % 65536) + 1315376380977560777740888 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r126 col / rDen col % 65536) + 1259678701809923594875326 * (r616 col / rDen col % 65536) + 1278113356374123662610886 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r136 col / rDen col % 65536) + 1340478531867949893646119 * (r626 col / rDen col % 65536) + 1419533227648620269007182 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r146 col / rDen col % 65536) + 1115480306684324176936870 * (r636 col / rDen col % 65536) + 1223867732985717890032764 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r156 col / rDen col % 65536) + 1188670582126541157980316 * (r646 col / rDen col % 65536) + 1281480795861424507276456 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r166 col / rDen col % 65536) + 1170039738361468424539540 * (r656 col / rDen col % 65536) + 1155046130030570849400910 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r176 col / rDen col % 65536) + 1230848341333602096953960 * (r666 col / rDen col % 65536) + 1089111222062484973844680 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r186 col / rDen col % 65536) + 1331262979390655226003451 * (r676 col / rDen col % 65536) + 1259760585016962143250376 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r196 col / rDen col % 65536) + 1193933275697020435363744 * (r686 col / rDen col % 65536) + 1223468483719731227514944 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r206 col / rDen col % 65536) + 1219329631757520227988495 * (r696 col / rDen col % 65536) + 1209148303887806943722359 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r216 col / rDen col % 65536) + 1113301717667771653841148 * (r706 col / rDen col % 65536) + 1155820479850847904254616 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r226 col / rDen col % 65536) + 1207716477290180290342028 * (r716 col / rDen col % 65536) + 1210122813769583109643348 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r236 col / rDen col % 65536) + 1253680194607085578071480 * (r726 col / rDen col % 65536) + 1160347692120463112407240 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r246 col / rDen col % 65536) + 1224234361694146290144178 * (r736 col / rDen col % 65536) + 1214421725163312258690682 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r256 col / rDen col % 65536) + 1174687072440871635614866 * (r746 col / rDen col % 65536) + 1192180355108241836386786 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r266 col / rDen col % 65536) + 1207338903377785249597492 * (r756 col / rDen col % 65536) + 1208996485151203751622640 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r276 col / rDen col % 65536) + 1213381014708753529467226 * (r766 col / rDen col % 65536) + 1210309775068558247280676 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r286 col / rDen col % 65536) + 1235926552922531765365021 * (r776 col / rDen col % 65536) + 1164788608537619739334891 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r296 col / rDen col % 65536) + 1189788567140336459023893 * (r786 col / rDen col % 65536) + 1186472636038623578455462 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r306 col / rDen col % 65536) + 1184285658320774004429516 * (r796 col / rDen col % 65536) + 1229450421969632466587056 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r316 col / rDen col % 65536) + 1217081209399975709422225 * (r806 col / rDen col % 65536) + 1077760808104464392332618 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r326 col / rDen col % 65536) + 1198625131053515063240200 * (r816 col / rDen col % 65536) + 1202033617155617954506104 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r336 col / rDen col % 65536) + 943871504015014037859386 * (r826 col / rDen col % 65536) + 1078911287212505859577686 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r346 col / rDen col % 65536) + 1121019260724784957609813 * (r836 col / rDen col % 65536) + 1077078721807734343216294 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r356 col / rDen col % 65536) + 1196107244547471186232192 * (r846 col / rDen col % 65536) + 1212258488691092490868288 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r366 col / rDen col % 65536) + 1231981613610457301951104 * (r856 col / rDen col % 65536) + 1151665349682968151895678 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r376 col / rDen col % 65536) + 1369191920578536291925396 * (r866 col / rDen col % 65536) + 1179464160621427913732296 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r386 col / rDen col % 65536) + 1306235858501586085379545 * (r876 col / rDen col % 65536) + 1121685912507811968215743 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r396 col / rDen col % 65536) + 1103975383674546161172472 * (r886 col / rDen col % 65536) + 1116038506448853773284276 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r406 col / rDen col % 65536) + 1204797998255298727649233 * (r896 col / rDen col % 65536) + 1216699867897529378328319 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r416 col / rDen col % 65536) + 1211781023683369438818400 * (r906 col / rDen col % 65536) + 1247318527435367415952363 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r426 col / rDen col % 65536) + 1020948957292457225572804 * (r916 col / rDen col % 65536) + 1115962408881391740807424 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r436 col / rDen col % 65536) + 1197142521114583136946376 * (r926 col / rDen col % 65536) + 1099720856345910406036116 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r446 col / rDen col % 65536) + 1335859843981125063661588 * (r936 col / rDen col % 65536) + 1021498629390483374704524 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r456 col / rDen col % 65536) + 1194357535258007685727911 * (r946 col / rDen col % 65536) + 1207820884984408373331896 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r466 col / rDen col % 65536) + 1198987069462226521895596 * (r956 col / rDen col % 65536) + 1216958043817450825874096 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r476 col / rDen col % 65536) + 1250976310355278209108459 * (r966 col / rDen col % 65536) + 1081774085179753498318995 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r486 col / rDen col % 65536) + 1182468278150998534092012 * (r976 col / rDen col % 65536) + 1139042498232230638894002 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 175902222507529209676232069 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_660 (col : Nat) : specialized660 col = jrNat 660 col := by
  rfl

def alphaSpecial660 (b : Nat) : Nat :=
  sumNat (fun j => (specialized660 (20*b+j) - if 660 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_660 (b : Nat) : alphaPart 660 b = alphaSpecial660 b := by
  unfold alphaPart alphaSpecial660
  simp only [specialized_correct_660]

theorem alpha_part_660_0 : alphaPart 660 0 = 5181446465760882566388232 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_1 : alphaPart 660 1 = 5786960951269173982496953 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_2 : alphaPart 660 2 = 5239174360995896868243090 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_3 : alphaPart 660 3 = 6978422449087939807431524 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_4 : alphaPart 660 4 = 4483206635273952467357659 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_5 : alphaPart 660 5 = 5290622980155977174503782 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_6 : alphaPart 660 6 = 6332992185090038936100333 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_7 : alphaPart 660 7 = 5333088857098281480475719 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_8 : alphaPart 660 8 = 6179700986855396778884407 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_9 : alphaPart 660 9 = 4699909265793247504507913 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_10 : alphaPart 660 10 = 5191683789768915445289399 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_11 : alphaPart 660 11 = 6847590238617164947587340 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_12 : alphaPart 660 12 = 4555448140986927445147742 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_13 : alphaPart 660 13 = 4416484261497546629253224 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_14 : alphaPart 660 14 = 3592594839455660400664750 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_15 : alphaPart 660 15 = 4930852923512779479782442 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_16 : alphaPart 660 16 = 5228142512784309445543723 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_17 : alphaPart 660 17 = 6844721373121313203691584 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_18 : alphaPart 660 18 = 7396613499248192223819572 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_19 : alphaPart 660 19 = 5695602857574217074183830 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_20 : alphaPart 660 20 = 5100549129183543087578933 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_21 : alphaPart 660 21 = 6330947697766128634661692 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_22 : alphaPart 660 22 = 6709332729993979711368928 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_23 : alphaPart 660 23 = 4876233337950527531613865 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_24 : alphaPart 660 24 = 6770699267304099472963559 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_25 : alphaPart 660 25 = 5527561937840383381558927 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_26 : alphaPart 660 26 = 5223526318773924846765089 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_27 : alphaPart 660 27 = 5908316146415810882819829 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_28 : alphaPart 660 28 = 7335877102120142592081636 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_29 : alphaPart 660 29 = 5433039931257963739600069 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_30 : alphaPart 660 30 = 6399048852426922267398265 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_31 : alphaPart 660 31 = 4571212956887278126508481 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_32 : alphaPart 660 32 = 8506703696929971928889580 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_33 : alphaPart 660 33 = 5278252719162139598557227 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_34 : alphaPart 660 34 = 5845349659804851599603152 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_35 : alphaPart 660 35 = 5656444210466145544807496 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_36 : alphaPart 660 36 = 5090753248589197673208752 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_37 : alphaPart 660 37 = 3721982941490119888934586 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_38 : alphaPart 660 38 = 5268822977546806171935104 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_39 : alphaPart 660 39 = 3895439053552747635288625 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_40 : alphaPart 660 40 = 5100893007051042390768308 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_41 : alphaPart 660 41 = 5921076765062334173582556 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_42 : alphaPart 660 42 = 4482270007567167047857892 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_43 : alphaPart 660 43 = 6442380108783760146191675 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_44 : alphaPart 660 44 = 6087694693534339532100795 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_45 : alphaPart 660 45 = 5125563392897718005442079 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_46 : alphaPart 660 46 = 7148348135045240726956313 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_47 : alphaPart 660 47 = 5278904762304699214327236 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_48 : alphaPart 660 48 = 4699942749443038566613610 := by
  rw [alpha_special_eq_660]
  decide +kernel
theorem alpha_part_660_49 : alphaPart 660 49 = 5947810495957064028118335 := by
  rw [alpha_special_eq_660]
  decide +kernel

def alphaValues660 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5181446465760882566388232 else (if b < 2 then 5786960951269173982496953 else 5239174360995896868243090)) else (if b < 4 then 6978422449087939807431524 else (if b < 5 then 4483206635273952467357659 else 5290622980155977174503782))) else (if b < 9 then (if b < 7 then 6332992185090038936100333 else (if b < 8 then 5333088857098281480475719 else 6179700986855396778884407)) else (if b < 10 then 4699909265793247504507913 else (if b < 11 then 5191683789768915445289399 else 6847590238617164947587340)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4555448140986927445147742 else (if b < 14 then 4416484261497546629253224 else 3592594839455660400664750)) else (if b < 16 then 4930852923512779479782442 else (if b < 17 then 5228142512784309445543723 else 6844721373121313203691584))) else (if b < 21 then (if b < 19 then 7396613499248192223819572 else (if b < 20 then 5695602857574217074183830 else 5100549129183543087578933)) else (if b < 23 then (if b < 22 then 6330947697766128634661692 else 6709332729993979711368928) else (if b < 24 then 4876233337950527531613865 else 6770699267304099472963559))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5527561937840383381558927 else (if b < 27 then 5223526318773924846765089 else 5908316146415810882819829)) else (if b < 29 then 7335877102120142592081636 else (if b < 30 then 5433039931257963739600069 else 6399048852426922267398265))) else (if b < 34 then (if b < 32 then 4571212956887278126508481 else (if b < 33 then 8506703696929971928889580 else 5278252719162139598557227)) else (if b < 35 then 5845349659804851599603152 else (if b < 36 then 5656444210466145544807496 else 5090753248589197673208752)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3721982941490119888934586 else (if b < 39 then 5268822977546806171935104 else 3895439053552747635288625)) else (if b < 41 then 5100893007051042390768308 else (if b < 42 then 5921076765062334173582556 else 4482270007567167047857892))) else (if b < 46 then (if b < 44 then 6442380108783760146191675 else (if b < 45 then 6087694693534339532100795 else 5125563392897718005442079)) else (if b < 48 then (if b < 47 then 7148348135045240726956313 else 5278904762304699214327236) else (if b < 49 then 4699942749443038566613610 else 5947810495957064028118335))))))

theorem alpha_row_660 : alphaRow 660 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 660 380000000000000000000000000 alphaValues660
  · intro b
    fin_cases b
    · exact alpha_part_660_0
    · exact alpha_part_660_1
    · exact alpha_part_660_2
    · exact alpha_part_660_3
    · exact alpha_part_660_4
    · exact alpha_part_660_5
    · exact alpha_part_660_6
    · exact alpha_part_660_7
    · exact alpha_part_660_8
    · exact alpha_part_660_9
    · exact alpha_part_660_10
    · exact alpha_part_660_11
    · exact alpha_part_660_12
    · exact alpha_part_660_13
    · exact alpha_part_660_14
    · exact alpha_part_660_15
    · exact alpha_part_660_16
    · exact alpha_part_660_17
    · exact alpha_part_660_18
    · exact alpha_part_660_19
    · exact alpha_part_660_20
    · exact alpha_part_660_21
    · exact alpha_part_660_22
    · exact alpha_part_660_23
    · exact alpha_part_660_24
    · exact alpha_part_660_25
    · exact alpha_part_660_26
    · exact alpha_part_660_27
    · exact alpha_part_660_28
    · exact alpha_part_660_29
    · exact alpha_part_660_30
    · exact alpha_part_660_31
    · exact alpha_part_660_32
    · exact alpha_part_660_33
    · exact alpha_part_660_34
    · exact alpha_part_660_35
    · exact alpha_part_660_36
    · exact alpha_part_660_37
    · exact alpha_part_660_38
    · exact alpha_part_660_39
    · exact alpha_part_660_40
    · exact alpha_part_660_41
    · exact alpha_part_660_42
    · exact alpha_part_660_43
    · exact alpha_part_660_44
    · exact alpha_part_660_45
    · exact alpha_part_660_46
    · exact alpha_part_660_47
    · exact alpha_part_660_48
    · exact alpha_part_660_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
