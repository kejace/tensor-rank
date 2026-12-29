module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized960 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r9 col / rDen col % 65536) + 1207280790295550882841024 * (r496 col / rDen col % 65536) + 1211716976247427308506656 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r19 col / rDen col % 65536) + 1277439340423520300058112 * (r506 col / rDen col % 65536) + 1188526669536698956271872 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r29 col / rDen col % 65536) + 1213581532886081483803807 * (r516 col / rDen col % 65536) + 1189514736569777416349345 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r39 col / rDen col % 65536) + 1310448664984179051198829 * (r526 col / rDen col % 65536) + 1278827635581586463397339 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r49 col / rDen col % 65536) + 1237918013264413631320467 * (r536 col / rDen col % 65536) + 1142022811300306262049729 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r59 col / rDen col % 65536) + 1215253742005835929625781 * (r546 col / rDen col % 65536) + 1177884096896866288569904 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r69 col / rDen col % 65536) + 1137502060268880962318646 * (r556 col / rDen col % 65536) + 1301045520724209142056206 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r79 col / rDen col % 65536) + 1255293165291921490573048 * (r566 col / rDen col % 65536) + 1170298670079652521058696 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r89 col / rDen col % 65536) + 1237827972069203429359216 * (r576 col / rDen col % 65536) + 1256060222223257324853856 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r99 col / rDen col % 65536) + 1223533646236169565030400 * (r586 col / rDen col % 65536) + 1192802396219704612720768 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r109 col / rDen col % 65536) + 1335154671087428888084532 * (r596 col / rDen col % 65536) + 930807659510371210886374 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r119 col / rDen col % 65536) + 1195807377759271296034151 * (r606 col / rDen col % 65536) + 1226473576983675872556706 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r129 col / rDen col % 65536) + 1215357996149211925036946 * (r616 col / rDen col % 65536) + 1217694315731116974195274 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r139 col / rDen col % 65536) + 1169599948719798246809232 * (r626 col / rDen col % 65536) + 1145967636571689706327328 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r149 col / rDen col % 65536) + 1330685483137332544803334 * (r636 col / rDen col % 65536) + 1189456480880236866296892 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r159 col / rDen col % 65536) + 1220086445886969423403652 * (r646 col / rDen col % 65536) + 1168948062031425271995928 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r169 col / rDen col % 65536) + 1087172267702318630689360 * (r656 col / rDen col % 65536) + 1040226805175918985185080 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r179 col / rDen col % 65536) + 1199563027931487718685744 * (r666 col / rDen col % 65536) + 1260096899833438649187184 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r189 col / rDen col % 65536) + 1342147301874098533081015 * (r676 col / rDen col % 65536) + 1264283348018998153977448 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r199 col / rDen col % 65536) + 1491368497993483081439515 * (r686 col / rDen col % 65536) + 934958371316223926498990 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r209 col / rDen col % 65536) + 1207435933929002969596433 * (r696 col / rDen col % 65536) + 1208893958588177346022825 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r219 col / rDen col % 65536) + 1029704055201101194215365 * (r706 col / rDen col % 65536) + 1109394085475738860096706 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r229 col / rDen col % 65536) + 1169010694434335388114607 * (r716 col / rDen col % 65536) + 1248433385478446541939817 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r239 col / rDen col % 65536) + 1130637589265480507321816 * (r726 col / rDen col % 65536) + 1293902889137656086773416 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r249 col / rDen col % 65536) + 1320610801591121785262953 * (r736 col / rDen col % 65536) + 1249021741810280719615757 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r259 col / rDen col % 65536) + 1260606513175958361271945 * (r746 col / rDen col % 65536) + 1234201780072669004652337 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r269 col / rDen col % 65536) + 1180759118375238358155896 * (r756 col / rDen col % 65536) + 1210180085599440011409056 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r279 col / rDen col % 65536) + 1167894153861889746621952 * (r766 col / rDen col % 65536) + 1196179801448737953135616 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r289 col / rDen col % 65536) + 1372810800870781073736381 * (r776 col / rDen col % 65536) + 941028428548682537332811 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r299 col / rDen col % 65536) + 1203583635382144628789615 * (r786 col / rDen col % 65536) + 1202657989714284443739538 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r309 col / rDen col % 65536) + 1545486491580767854020844 * (r796 col / rDen col % 65536) + 928579685591538197922352 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r319 col / rDen col % 65536) + 1211045483836488170307312 * (r806 col / rDen col % 65536) + 1174834771930143067290464 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r329 col / rDen col % 65536) + 1220436237226383156079222 * (r816 col / rDen col % 65536) + 1216627453160512865482538 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r339 col / rDen col % 65536) + 1196748204444973387098224 * (r826 col / rDen col % 65536) + 1202952451708982820693264 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r349 col / rDen col % 65536) + 1079796766661181298808271 * (r836 col / rDen col % 65536) + 1015250955196385362887506 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r359 col / rDen col % 65536) + 1167001832577944518774906 * (r846 col / rDen col % 65536) + 1219825531511404375165411 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r369 col / rDen col % 65536) + 1189781671309202448191488 * (r856 col / rDen col % 65536) + 1256471479009768671419584 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r379 col / rDen col % 65536) + 1342287354146395489681932 * (r866 col / rDen col % 65536) + 1184410017273685099762552 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r389 col / rDen col % 65536) + 1261527377486556862127494 * (r876 col / rDen col % 65536) + 1161767735259614823386250 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r399 col / rDen col % 65536) + 1070748986462343068668888 * (r886 col / rDen col % 65536) + 1086631189217867203231876 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r409 col / rDen col % 65536) + 1231087701216497164189272 * (r896 col / rDen col % 65536) + 1167187691286133548048680 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r419 col / rDen col % 65536) + 1219992664481399865325376 * (r906 col / rDen col % 65536) + 1357736948780197600482026 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r429 col / rDen col % 65536) + 1076683670960453015100316 * (r916 col / rDen col % 65536) + 1143525849481528514588416 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r439 col / rDen col % 65536) + 1207206052386118233432256 * (r926 col / rDen col % 65536) + 1192987403302800203389152 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r449 col / rDen col % 65536) + 1264587270926393677634731 * (r936 col / rDen col % 65536) + 1126737694915765886199021 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r459 col / rDen col % 65536) + 1253711975221115216024153 * (r946 col / rDen col % 65536) + 1212322635126510087979080 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r469 col / rDen col % 65536) + 1188467244597058153740076 * (r956 col / rDen col % 65536) + 1225459876602836162022576 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r479 col / rDen col % 65536) + 1194245275590131953685382 * (r966 col / rDen col % 65536) + 1253316660298871816213334 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r489 col / rDen col % 65536) + 1198920362327564205123198 * (r976 col / rDen col % 65536) + 1182498020639770352218053 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177329830598424575720815945 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_960 (col : Nat) : specialized960 col = jrNat 960 col := by
  rfl

def alphaSpecial960 (b : Nat) : Nat :=
  sumNat (fun j => (specialized960 (20*b+j) - if 960 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_960 (b : Nat) : alphaPart 960 b = alphaSpecial960 b := by
  unfold alphaPart alphaSpecial960
  simp only [specialized_correct_960]

theorem alpha_part_960_0 : alphaPart 960 0 = 4747098689148372547733662 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_1 : alphaPart 960 1 = 5033596718604258189791425 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_2 : alphaPart 960 2 = 6535946377047202626454557 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_3 : alphaPart 960 3 = 7585295474581358887986404 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_4 : alphaPart 960 4 = 4548133640098648173243653 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_5 : alphaPart 960 5 = 4651260799076655404664280 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_6 : alphaPart 960 6 = 5603300669248144246725242 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_7 : alphaPart 960 7 = 6426552467839448501027963 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_8 : alphaPart 960 8 = 6662215769737124018510622 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_9 : alphaPart 960 9 = 6660200574311678610395356 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_10 : alphaPart 960 10 = 5733193229273346197840204 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_11 : alphaPart 960 11 = 5655247189606628234074234 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_12 : alphaPart 960 12 = 5711171930769874578687495 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_13 : alphaPart 960 13 = 3409643917122528329144366 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_14 : alphaPart 960 14 = 5883519698360624906802009 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_15 : alphaPart 960 15 = 4107574757498964195580282 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_16 : alphaPart 960 16 = 7169709166036381212873978 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_17 : alphaPart 960 17 = 4833166923701314465625467 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_18 : alphaPart 960 18 = 5304180692620969759460612 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_19 : alphaPart 960 19 = 5351709147756357935719189 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_20 : alphaPart 960 20 = 4945671126703858478376135 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_21 : alphaPart 960 21 = 5310736964552269185013586 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_22 : alphaPart 960 22 = 4545364939365216680353137 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_23 : alphaPart 960 23 = 5675648484551670626804915 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_24 : alphaPart 960 24 = 6390394202845640307772960 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_25 : alphaPart 960 25 = 4898339308702006058237656 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_26 : alphaPart 960 26 = 5587884837452238541641221 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_27 : alphaPart 960 27 = 5865972306885943407743677 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_28 : alphaPart 960 28 = 7573767562959779599099022 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_29 : alphaPart 960 29 = 5580489525714373640471029 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_30 : alphaPart 960 30 = 7844789099269923975987171 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_31 : alphaPart 960 31 = 5210539467608646868627503 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_32 : alphaPart 960 32 = 4827049626861397277472062 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_33 : alphaPart 960 33 = 4946316849347683984612952 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_34 : alphaPart 960 34 = 8183155983492142100940093 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_35 : alphaPart 960 35 = 5229093404744653009297855 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_36 : alphaPart 960 36 = 7501601062086862655775353 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_37 : alphaPart 960 37 = 6452996133587436516746549 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_38 : alphaPart 960 38 = 5436864925292042231623665 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_39 : alphaPart 960 39 = 7048545275063658478322969 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_40 : alphaPart 960 40 = 5928872250257909639263300 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_41 : alphaPart 960 41 = 5953127830469043124482356 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_42 : alphaPart 960 42 = 6946728152464822095268642 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_43 : alphaPart 960 43 = 7672518761888328340122635 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_44 : alphaPart 960 44 = 7075491763439666607442438 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_45 : alphaPart 960 45 = 6496255692665144361322351 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_46 : alphaPart 960 46 = 5894338646514417817557398 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_47 : alphaPart 960 47 = 7351540601940177602074130 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_48 : alphaPart 960 48 = 8805030935283346632590490 := by
  rw [alpha_special_eq_960]
  decide +kernel
theorem alpha_part_960_49 : alphaPart 960 49 = 6886008158598762941211347 := by
  rw [alpha_special_eq_960]
  decide +kernel

def alphaValues960 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4747098689148372547733662 else (if b < 2 then 5033596718604258189791425 else 6535946377047202626454557)) else (if b < 4 then 7585295474581358887986404 else (if b < 5 then 4548133640098648173243653 else 4651260799076655404664280))) else (if b < 9 then (if b < 7 then 5603300669248144246725242 else (if b < 8 then 6426552467839448501027963 else 6662215769737124018510622)) else (if b < 10 then 6660200574311678610395356 else (if b < 11 then 5733193229273346197840204 else 5655247189606628234074234)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5711171930769874578687495 else (if b < 14 then 3409643917122528329144366 else 5883519698360624906802009)) else (if b < 16 then 4107574757498964195580282 else (if b < 17 then 7169709166036381212873978 else 4833166923701314465625467))) else (if b < 21 then (if b < 19 then 5304180692620969759460612 else (if b < 20 then 5351709147756357935719189 else 4945671126703858478376135)) else (if b < 23 then (if b < 22 then 5310736964552269185013586 else 4545364939365216680353137) else (if b < 24 then 5675648484551670626804915 else 6390394202845640307772960))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4898339308702006058237656 else (if b < 27 then 5587884837452238541641221 else 5865972306885943407743677)) else (if b < 29 then 7573767562959779599099022 else (if b < 30 then 5580489525714373640471029 else 7844789099269923975987171))) else (if b < 34 then (if b < 32 then 5210539467608646868627503 else (if b < 33 then 4827049626861397277472062 else 4946316849347683984612952)) else (if b < 35 then 8183155983492142100940093 else (if b < 36 then 5229093404744653009297855 else 7501601062086862655775353)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6452996133587436516746549 else (if b < 39 then 5436864925292042231623665 else 7048545275063658478322969)) else (if b < 41 then 5928872250257909639263300 else (if b < 42 then 5953127830469043124482356 else 6946728152464822095268642))) else (if b < 46 then (if b < 44 then 7672518761888328340122635 else (if b < 45 then 7075491763439666607442438 else 6496255692665144361322351)) else (if b < 48 then (if b < 47 then 5894338646514417817557398 else 7351540601940177602074130) else (if b < 49 then 8805030935283346632590490 else 6886008158598762941211347))))))

theorem alpha_row_960 : alphaRow 960 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 960 380000000000000000000000000 alphaValues960
  · intro b
    fin_cases b
    · exact alpha_part_960_0
    · exact alpha_part_960_1
    · exact alpha_part_960_2
    · exact alpha_part_960_3
    · exact alpha_part_960_4
    · exact alpha_part_960_5
    · exact alpha_part_960_6
    · exact alpha_part_960_7
    · exact alpha_part_960_8
    · exact alpha_part_960_9
    · exact alpha_part_960_10
    · exact alpha_part_960_11
    · exact alpha_part_960_12
    · exact alpha_part_960_13
    · exact alpha_part_960_14
    · exact alpha_part_960_15
    · exact alpha_part_960_16
    · exact alpha_part_960_17
    · exact alpha_part_960_18
    · exact alpha_part_960_19
    · exact alpha_part_960_20
    · exact alpha_part_960_21
    · exact alpha_part_960_22
    · exact alpha_part_960_23
    · exact alpha_part_960_24
    · exact alpha_part_960_25
    · exact alpha_part_960_26
    · exact alpha_part_960_27
    · exact alpha_part_960_28
    · exact alpha_part_960_29
    · exact alpha_part_960_30
    · exact alpha_part_960_31
    · exact alpha_part_960_32
    · exact alpha_part_960_33
    · exact alpha_part_960_34
    · exact alpha_part_960_35
    · exact alpha_part_960_36
    · exact alpha_part_960_37
    · exact alpha_part_960_38
    · exact alpha_part_960_39
    · exact alpha_part_960_40
    · exact alpha_part_960_41
    · exact alpha_part_960_42
    · exact alpha_part_960_43
    · exact alpha_part_960_44
    · exact alpha_part_960_45
    · exact alpha_part_960_46
    · exact alpha_part_960_47
    · exact alpha_part_960_48
    · exact alpha_part_960_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
