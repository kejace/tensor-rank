module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized160 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1099068117548107768896736 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r980 col / rDen col % 65536))) + (1204140382921122682555030 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r990 col / rDen col % 65536))) + (1198392179157374955913975 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1000 col / rDen col % 65536))) + (1350127466753443994013847 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1010 col / rDen col % 65536))) + (1168973626761009346565603 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1020 col / rDen col % 65536))) + (1181385864446705977212016 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1030 col / rDen col % 65536))) + (1164663185920215740666397 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1040 col / rDen col % 65536))) + (1199620262001521511183836 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1050 col / rDen col % 65536))) + (1339100098748525836587626 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1060 col / rDen col % 65536))) + (1200778421501893807561744 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1070 col / rDen col % 65536))) + (1145195824738212074099038 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1080 col / rDen col % 65536))) + (1186035396450460626559006 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1090 col / rDen col % 65536))) + (1246076688838438598672941 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1100 col / rDen col % 65536))) + (1314654166749852279780594 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1110 col / rDen col % 65536))) + (1174678909580580748861864 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1120 col / rDen col % 65536))) + (1119762009827372536960864 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1130 col / rDen col % 65536))) + (1287767195238825534966790 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1140 col / rDen col % 65536))) + (1188665900176898338150132 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1150 col / rDen col % 65536))) + (1322768454739291101517528 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1160 col / rDen col % 65536))) + (980146244404376448842842 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1170 col / rDen col % 65536))) + (1208992199719809770590513 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1180 col / rDen col % 65536))) + (1496486230837666520408906 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1190 col / rDen col % 65536))) + (1183855682601558920710447 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1200 col / rDen col % 65536))) + (1139610157520473185022912 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1210 col / rDen col % 65536))) + (1227676584933573688398733 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1220 col / rDen col % 65536))) + (1215627934859842568552185 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1230 col / rDen col % 65536))) + (1208373330843518601417920 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1240 col / rDen col % 65536))) + (1213889195118016533601786 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1250 col / rDen col % 65536))) + (1108855252783592178437751 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1260 col / rDen col % 65536))) + (1211574467406555884499214 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1270 col / rDen col % 65536))) + (925413993565934540525284 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1280 col / rDen col % 65536))) + (1198270964595099069858378 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1290 col / rDen col % 65536))) + (1236340484497055368471228 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1300 col / rDen col % 65536))) + (1334644358854189647020007 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1310 col / rDen col % 65536))) + (1325272525096139294966430 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1320 col / rDen col % 65536))) + (1204217838782751957870478 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1330 col / rDen col % 65536))) + (1206053912067868839166720 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1340 col / rDen col % 65536))) + (1135442572474959878102122 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1350 col / rDen col % 65536))) + (853303611798826311639823 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1360 col / rDen col % 65536))) + (1638622589364349289618776 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1370 col / rDen col % 65536))) + (1186295609059127343060687 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1380 col / rDen col % 65536))) + (1219262439600394275446048 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1390 col / rDen col % 65536))) + (1454745036057547842359872 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1400 col / rDen col % 65536))) + (1223532260788797679346746 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1410 col / rDen col % 65536))) + (1160019179969999315531407 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1420 col / rDen col % 65536))) + (1216216968960956563537608 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1430 col / rDen col % 65536))) + (1200824127578852039016292 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1440 col / rDen col % 65536))) + (1188224770799848140277769 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1450 col / rDen col % 65536))) + (1379716968288849722452790 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178902734596377467457852665 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_160 (col : Nat) : specialized160 col = jrNat 160 col := by
  rfl

def alphaSpecial160 (b : Nat) : Nat :=
  sumNat (fun j => (specialized160 (20*b+j) - if 160 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_160 (b : Nat) : alphaPart 160 b = alphaSpecial160 b := by
  unfold alphaPart alphaSpecial160
  simp only [specialized_correct_160]

theorem alpha_part_160_0 : alphaPart 160 0 = 9264879678033685932637992 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_1 : alphaPart 160 1 = 7744659656941519992926468 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_2 : alphaPart 160 2 = 5132358449529889413103762 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_3 : alphaPart 160 3 = 6625083605071622471637001 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_4 : alphaPart 160 4 = 7019507563913618033629412 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_5 : alphaPart 160 5 = 5009010276507882554199907 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_6 : alphaPart 160 6 = 7029106752116081321972258 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_7 : alphaPart 160 7 = 8506713198977657159517100 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_8 : alphaPart 160 8 = 5769674343364420148147846 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_9 : alphaPart 160 9 = 5374425931976256408053544 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_10 : alphaPart 160 10 = 6792615233959928673753199 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_11 : alphaPart 160 11 = 6140157988293110866916885 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_12 : alphaPart 160 12 = 7489145365670682183058422 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_13 : alphaPart 160 13 = 7154980045577348394277350 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_14 : alphaPart 160 14 = 6248513007635654988428089 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_15 : alphaPart 160 15 = 6836401299421266554073678 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_16 : alphaPart 160 16 = 4774441230482703249141003 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_17 : alphaPart 160 17 = 6675913379291298800983590 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_18 : alphaPart 160 18 = 6015298401291870975855345 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_19 : alphaPart 160 19 = 6188716020765618321455266 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_20 : alphaPart 160 20 = 7210900928267980793833909 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_21 : alphaPart 160 21 = 5789065010875828828312346 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_22 : alphaPart 160 22 = 6175149503058647886183486 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_23 : alphaPart 160 23 = 6244799727667890818063335 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_24 : alphaPart 160 24 = 8751166993361626522042249 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_25 : alphaPart 160 25 = 5581522165241498106266091 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_26 : alphaPart 160 26 = 7742809222580667888813840 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_27 : alphaPart 160 27 = 5779619341746935133599826 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_28 : alphaPart 160 28 = 5574983624097258230272770 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_29 : alphaPart 160 29 = 5886018362285368374057427 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_30 : alphaPart 160 30 = 6857486164941039804184131 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_31 : alphaPart 160 31 = 6798822449310997671377482 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_32 : alphaPart 160 32 = 6421040495133768800962683 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_33 : alphaPart 160 33 = 5429772088012073135356521 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_34 : alphaPart 160 34 = 6969668828234954627615998 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_35 : alphaPart 160 35 = 7377908520787523405830274 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_36 : alphaPart 160 36 = 7184804532666894759397094 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_37 : alphaPart 160 37 = 5730870815885856102603837 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_38 : alphaPart 160 38 = 6781197226940418084838993 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_39 : alphaPart 160 39 = 8003225539164885278989299 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_40 : alphaPart 160 40 = 8190849865234673745673103 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_41 : alphaPart 160 41 = 7588584306329717489085186 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_42 : alphaPart 160 42 = 6932647705192108275866388 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_43 : alphaPart 160 43 = 6532725998000279896580854 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_44 : alphaPart 160 44 = 7776084973410513240386177 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_45 : alphaPart 160 45 = 7319676311163651316496943 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_46 : alphaPart 160 46 = 6168063246932699877460991 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_47 : alphaPart 160 47 = 8013922115370285016835452 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_48 : alphaPart 160 48 = 7149162127684633677161630 := by
  rw [alpha_special_eq_160]
  decide +kernel
theorem alpha_part_160_49 : alphaPart 160 49 = 6627325248415972405624154 := by
  rw [alpha_special_eq_160]
  decide +kernel

def alphaValues160 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 9264879678033685932637992 else (if b < 2 then 7744659656941519992926468 else 5132358449529889413103762)) else (if b < 4 then 6625083605071622471637001 else (if b < 5 then 7019507563913618033629412 else 5009010276507882554199907))) else (if b < 9 then (if b < 7 then 7029106752116081321972258 else (if b < 8 then 8506713198977657159517100 else 5769674343364420148147846)) else (if b < 10 then 5374425931976256408053544 else (if b < 11 then 6792615233959928673753199 else 6140157988293110866916885)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7489145365670682183058422 else (if b < 14 then 7154980045577348394277350 else 6248513007635654988428089)) else (if b < 16 then 6836401299421266554073678 else (if b < 17 then 4774441230482703249141003 else 6675913379291298800983590))) else (if b < 21 then (if b < 19 then 6015298401291870975855345 else (if b < 20 then 6188716020765618321455266 else 7210900928267980793833909)) else (if b < 23 then (if b < 22 then 5789065010875828828312346 else 6175149503058647886183486) else (if b < 24 then 6244799727667890818063335 else 8751166993361626522042249))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5581522165241498106266091 else (if b < 27 then 7742809222580667888813840 else 5779619341746935133599826)) else (if b < 29 then 5574983624097258230272770 else (if b < 30 then 5886018362285368374057427 else 6857486164941039804184131))) else (if b < 34 then (if b < 32 then 6798822449310997671377482 else (if b < 33 then 6421040495133768800962683 else 5429772088012073135356521)) else (if b < 35 then 6969668828234954627615998 else (if b < 36 then 7377908520787523405830274 else 7184804532666894759397094)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5730870815885856102603837 else (if b < 39 then 6781197226940418084838993 else 8003225539164885278989299)) else (if b < 41 then 8190849865234673745673103 else (if b < 42 then 7588584306329717489085186 else 6932647705192108275866388))) else (if b < 46 then (if b < 44 then 6532725998000279896580854 else (if b < 45 then 7776084973410513240386177 else 7319676311163651316496943)) else (if b < 48 then (if b < 47 then 6168063246932699877460991 else 8013922115370285016835452) else (if b < 49 then 7149162127684633677161630 else 6627325248415972405624154))))))

theorem alpha_row_160 : alphaRow 160 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 160 380000000000000000000000000 alphaValues160
  · intro b
    fin_cases b
    · exact alpha_part_160_0
    · exact alpha_part_160_1
    · exact alpha_part_160_2
    · exact alpha_part_160_3
    · exact alpha_part_160_4
    · exact alpha_part_160_5
    · exact alpha_part_160_6
    · exact alpha_part_160_7
    · exact alpha_part_160_8
    · exact alpha_part_160_9
    · exact alpha_part_160_10
    · exact alpha_part_160_11
    · exact alpha_part_160_12
    · exact alpha_part_160_13
    · exact alpha_part_160_14
    · exact alpha_part_160_15
    · exact alpha_part_160_16
    · exact alpha_part_160_17
    · exact alpha_part_160_18
    · exact alpha_part_160_19
    · exact alpha_part_160_20
    · exact alpha_part_160_21
    · exact alpha_part_160_22
    · exact alpha_part_160_23
    · exact alpha_part_160_24
    · exact alpha_part_160_25
    · exact alpha_part_160_26
    · exact alpha_part_160_27
    · exact alpha_part_160_28
    · exact alpha_part_160_29
    · exact alpha_part_160_30
    · exact alpha_part_160_31
    · exact alpha_part_160_32
    · exact alpha_part_160_33
    · exact alpha_part_160_34
    · exact alpha_part_160_35
    · exact alpha_part_160_36
    · exact alpha_part_160_37
    · exact alpha_part_160_38
    · exact alpha_part_160_39
    · exact alpha_part_160_40
    · exact alpha_part_160_41
    · exact alpha_part_160_42
    · exact alpha_part_160_43
    · exact alpha_part_160_44
    · exact alpha_part_160_45
    · exact alpha_part_160_46
    · exact alpha_part_160_47
    · exact alpha_part_160_48
    · exact alpha_part_160_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
