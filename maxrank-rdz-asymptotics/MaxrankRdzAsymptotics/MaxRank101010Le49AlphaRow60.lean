module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized60 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r496 col / rDen col % 65536) + 1092650493674083581274456 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r506 col / rDen col % 65536) + 1218023096297295401804736 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r516 col / rDen col % 65536) + 1181405205017451457180680 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r526 col / rDen col % 65536) + 1381976331067847873892670 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r536 col / rDen col % 65536) + 1287130810313542631902496 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r546 col / rDen col % 65536) + 1093455756821322388777360 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r556 col / rDen col % 65536) + 1135556603294281660489469 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r566 col / rDen col % 65536) + 1234183370463506214135616 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r576 col / rDen col % 65536) + 1358690089739968965629956 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r586 col / rDen col % 65536) + 1253890169398025801971192 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r596 col / rDen col % 65536) + 1172853879887965813584394 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r606 col / rDen col % 65536) + 1241041138395426298842682 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r616 col / rDen col % 65536) + 1105754946534711945542263 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r626 col / rDen col % 65536) + 1331712533608887210927272 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r636 col / rDen col % 65536) + 1208964978897629678094808 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r646 col / rDen col % 65536) + 1123521878930081047784896 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r656 col / rDen col % 65536) + 1139432273361278213886616 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r666 col / rDen col % 65536) + 1383507297104675792730880 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r676 col / rDen col % 65536) + 1330844944534689908804080 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r686 col / rDen col % 65536) + 1215575404805862279441532 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r696 col / rDen col % 65536) + 1209519857057619502476445 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r706 col / rDen col % 65536) + 1293508877573234808379476 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r716 col / rDen col % 65536) + 1275159379907241949801309 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r726 col / rDen col % 65536) + 1186092501810397226003056 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r736 col / rDen col % 65536) + 1225532653049550646423952 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r746 col / rDen col % 65536) + 1191239349230064655249777 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r756 col / rDen col % 65536) + 1209886383210400861208320 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r766 col / rDen col % 65536) + 1210340082156968398716676 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r776 col / rDen col % 65536) + 1194533754205887770212521 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r786 col / rDen col % 65536) + 1188750713958634539421138 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r796 col / rDen col % 65536) + 1146957783803233498709572 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r806 col / rDen col % 65536) + 1076651972736555477282858 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r816 col / rDen col % 65536) + 1269493410780979392416996 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r826 col / rDen col % 65536) + 1342698174447675570715638 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r836 col / rDen col % 65536) + 1201768805615496301786638 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r846 col / rDen col % 65536) + 1212772303918345231718662 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r856 col / rDen col % 65536) + 1192232213120149315252810 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r866 col / rDen col % 65536) + 1139361202034854864032226 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r876 col / rDen col % 65536) + 1147208358075612040099157 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r886 col / rDen col % 65536) + 1084229061563435575964976 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r896 col / rDen col % 65536) + 1251250128091488769983893 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r906 col / rDen col % 65536) + 1156399200532096650046396 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r916 col / rDen col % 65536) + 1344167632402781909699200 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r926 col / rDen col % 65536) + 1172053427148970810489806 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r936 col / rDen col % 65536) + 1269738819187505865598087 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r946 col / rDen col % 65536) + 1218439975320577742436960 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r956 col / rDen col % 65536) + 1163655110794552077974096 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r966 col / rDen col % 65536) + 1128225602505814415448665 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r976 col / rDen col % 65536) + 1040133191797052027951651 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179831976513714141625153903 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_60 (col : Nat) : specialized60 col = jrNat 60 col := by
  rfl

def alphaSpecial60 (b : Nat) : Nat :=
  sumNat (fun j => (specialized60 (20*b+j) - if 60 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_60 (b : Nat) : alphaPart 60 b = alphaSpecial60 b := by
  unfold alphaPart alphaSpecial60
  simp only [specialized_correct_60]

theorem alpha_part_60_0 : alphaPart 60 0 = 6741638498430875333754818 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_1 : alphaPart 60 1 = 6740151756495144317450882 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_2 : alphaPart 60 2 = 4904175059849785177833993 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_3 : alphaPart 60 3 = 5640572229502505812995329 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_4 : alphaPart 60 4 = 6776098195642792518455048 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_5 : alphaPart 60 5 = 6578375249390729173150283 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_6 : alphaPart 60 6 = 8443537277035904728766170 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_7 : alphaPart 60 7 = 7888867793179476255714041 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_8 : alphaPart 60 8 = 6027175910145575285562992 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_9 : alphaPart 60 9 = 4913013651568840413756291 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_10 : alphaPart 60 10 = 4099938954873263353880489 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_11 : alphaPart 60 11 = 3991096526072929348556107 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_12 : alphaPart 60 12 = 5700336204747230643033030 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_13 : alphaPart 60 13 = 5764226657081472851723013 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_14 : alphaPart 60 14 = 5907234713037555705984886 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_15 : alphaPart 60 15 = 6154932795560497296054334 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_16 : alphaPart 60 16 = 5747854517806730655099231 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_17 : alphaPart 60 17 = 4457550520766039693747793 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_18 : alphaPart 60 18 = 6843858283247359355214478 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_19 : alphaPart 60 19 = 5391332313738812558544453 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_20 : alphaPart 60 20 = 6122247474985389035488177 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_21 : alphaPart 60 21 = 7344733442433001932439811 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_22 : alphaPart 60 22 = 5125595887784713124696890 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_23 : alphaPart 60 23 = 5437649128422380126316922 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_24 : alphaPart 60 24 = 5639581320164316211360354 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_25 : alphaPart 60 25 = 4997545703930720123729628 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_26 : alphaPart 60 26 = 7006203920257665892589308 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_27 : alphaPart 60 27 = 5395839644107219381456758 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_28 : alphaPart 60 28 = 7044762460442749386763146 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_29 : alphaPart 60 29 = 5263767609288565911811812 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_30 : alphaPart 60 30 = 6532779359679875971927750 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_31 : alphaPart 60 31 = 5533579115894762378837413 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_32 : alphaPart 60 32 = 6211382223287861446243654 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_33 : alphaPart 60 33 = 5669657749094630625102114 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_34 : alphaPart 60 34 = 4875422987582888404536472 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_35 : alphaPart 60 35 = 4497526610284011311875498 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_36 : alphaPart 60 36 = 5799195017008888971622202 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_37 : alphaPart 60 37 = 5762583130227741357261457 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_38 : alphaPart 60 38 = 4459615226782640822167195 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_39 : alphaPart 60 39 = 5173378892241201188672706 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_40 : alphaPart 60 40 = 7003538177391134973003097 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_41 : alphaPart 60 41 = 4827284599238095758723666 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_42 : alphaPart 60 42 = 6036504400749678708984296 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_43 : alphaPart 60 43 = 6735455654143687696962690 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_44 : alphaPart 60 44 = 7033911668493345073559964 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_45 : alphaPart 60 45 = 4723086410871477688555949 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_46 : alphaPart 60 46 = 6161517810092108759926671 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_47 : alphaPart 60 47 = 4792901618239563578446843 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_48 : alphaPart 60 48 = 6258370000681817247535124 := by
  rw [alpha_special_eq_60]
  decide +kernel
theorem alpha_part_60_49 : alphaPart 60 49 = 6826364991347050503498674 := by
  rw [alpha_special_eq_60]
  decide +kernel

def alphaValues60 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6741638498430875333754818 else (if b < 2 then 6740151756495144317450882 else 4904175059849785177833993)) else (if b < 4 then 5640572229502505812995329 else (if b < 5 then 6776098195642792518455048 else 6578375249390729173150283))) else (if b < 9 then (if b < 7 then 8443537277035904728766170 else (if b < 8 then 7888867793179476255714041 else 6027175910145575285562992)) else (if b < 10 then 4913013651568840413756291 else (if b < 11 then 4099938954873263353880489 else 3991096526072929348556107)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5700336204747230643033030 else (if b < 14 then 5764226657081472851723013 else 5907234713037555705984886)) else (if b < 16 then 6154932795560497296054334 else (if b < 17 then 5747854517806730655099231 else 4457550520766039693747793))) else (if b < 21 then (if b < 19 then 6843858283247359355214478 else (if b < 20 then 5391332313738812558544453 else 6122247474985389035488177)) else (if b < 23 then (if b < 22 then 7344733442433001932439811 else 5125595887784713124696890) else (if b < 24 then 5437649128422380126316922 else 5639581320164316211360354))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4997545703930720123729628 else (if b < 27 then 7006203920257665892589308 else 5395839644107219381456758)) else (if b < 29 then 7044762460442749386763146 else (if b < 30 then 5263767609288565911811812 else 6532779359679875971927750))) else (if b < 34 then (if b < 32 then 5533579115894762378837413 else (if b < 33 then 6211382223287861446243654 else 5669657749094630625102114)) else (if b < 35 then 4875422987582888404536472 else (if b < 36 then 4497526610284011311875498 else 5799195017008888971622202)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5762583130227741357261457 else (if b < 39 then 4459615226782640822167195 else 5173378892241201188672706)) else (if b < 41 then 7003538177391134973003097 else (if b < 42 then 4827284599238095758723666 else 6036504400749678708984296))) else (if b < 46 then (if b < 44 then 6735455654143687696962690 else (if b < 45 then 7033911668493345073559964 else 4723086410871477688555949)) else (if b < 48 then (if b < 47 then 6161517810092108759926671 else 4792901618239563578446843) else (if b < 49 then 6258370000681817247535124 else 6826364991347050503498674))))))

theorem alpha_row_60 : alphaRow 60 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 60 380000000000000000000000000 alphaValues60
  · intro b
    fin_cases b
    · exact alpha_part_60_0
    · exact alpha_part_60_1
    · exact alpha_part_60_2
    · exact alpha_part_60_3
    · exact alpha_part_60_4
    · exact alpha_part_60_5
    · exact alpha_part_60_6
    · exact alpha_part_60_7
    · exact alpha_part_60_8
    · exact alpha_part_60_9
    · exact alpha_part_60_10
    · exact alpha_part_60_11
    · exact alpha_part_60_12
    · exact alpha_part_60_13
    · exact alpha_part_60_14
    · exact alpha_part_60_15
    · exact alpha_part_60_16
    · exact alpha_part_60_17
    · exact alpha_part_60_18
    · exact alpha_part_60_19
    · exact alpha_part_60_20
    · exact alpha_part_60_21
    · exact alpha_part_60_22
    · exact alpha_part_60_23
    · exact alpha_part_60_24
    · exact alpha_part_60_25
    · exact alpha_part_60_26
    · exact alpha_part_60_27
    · exact alpha_part_60_28
    · exact alpha_part_60_29
    · exact alpha_part_60_30
    · exact alpha_part_60_31
    · exact alpha_part_60_32
    · exact alpha_part_60_33
    · exact alpha_part_60_34
    · exact alpha_part_60_35
    · exact alpha_part_60_36
    · exact alpha_part_60_37
    · exact alpha_part_60_38
    · exact alpha_part_60_39
    · exact alpha_part_60_40
    · exact alpha_part_60_41
    · exact alpha_part_60_42
    · exact alpha_part_60_43
    · exact alpha_part_60_44
    · exact alpha_part_60_45
    · exact alpha_part_60_46
    · exact alpha_part_60_47
    · exact alpha_part_60_48
    · exact alpha_part_60_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
