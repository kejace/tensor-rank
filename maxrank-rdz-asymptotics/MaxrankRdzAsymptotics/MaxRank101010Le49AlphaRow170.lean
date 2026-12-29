module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized170 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r1 col / rDen col % 65536) + 1343435418555002605869568 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r11 col / rDen col % 65536) + 1202718208585372014473896 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r21 col / rDen col % 65536) + 1211416813664169579312493 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r31 col / rDen col % 65536) + 1036484027859389356116919 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r41 col / rDen col % 65536) + 1158006521447670101123174 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r51 col / rDen col % 65536) + 1196932481254707595616591 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r61 col / rDen col % 65536) + 1251548664121045182297583 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r71 col / rDen col % 65536) + 1231795513745925257718336 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r81 col / rDen col % 65536) + 1357858822540938765575416 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r91 col / rDen col % 65536) + 1234100326939234850564368 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r101 col / rDen col % 65536) + 1197741827474992725645584 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r111 col / rDen col % 65536) + 1213400674268426842783476 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r121 col / rDen col % 65536) + 1313357725995229608736881 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r131 col / rDen col % 65536) + 1256230501970948160464966 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r141 col / rDen col % 65536) + 1211180167156872551254384 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r151 col / rDen col % 65536) + 1255708670555255093067472 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r161 col / rDen col % 65536) + 1099800957519639100976278 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r171 col / rDen col % 65536) + 1241340291079659144019860 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r181 col / rDen col % 65536) + 1382571846677418589376020 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r191 col / rDen col % 65536) + 993012805796817355070530 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r201 col / rDen col % 65536) + 1207751535431949318477794 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r211 col / rDen col % 65536) + 1347675659609857445229317 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r221 col / rDen col % 65536) + 1120547481193363346204361 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r231 col / rDen col % 65536) + 1191839671454068472808472 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r241 col / rDen col % 65536) + 1332832437734897700869002 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r251 col / rDen col % 65536) + 1241157849998712114765793 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r261 col / rDen col % 65536) + 1224957309939466933637120 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r271 col / rDen col % 65536) + 1214783586826288021310659 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r281 col / rDen col % 65536) + 1216187724416740193077561 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r291 col / rDen col % 65536) + 1208561426985040253399166 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r301 col / rDen col % 65536) + 904306207031486115370100 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r311 col / rDen col % 65536) + 1202906464744137726269932 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r321 col / rDen col % 65536) + 1319587520982714526589146 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r331 col / rDen col % 65536) + 1011183174225842792885222 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r341 col / rDen col % 65536) + 1128404550184064942384905 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r351 col / rDen col % 65536) + 1196853834714636593771848 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r361 col / rDen col % 65536) + 1206794983364495391981440 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r371 col / rDen col % 65536) + 1339446170903469756255658 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r381 col / rDen col % 65536) + 876740349326174327230486 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r391 col / rDen col % 65536) + 1512691465774187431897000 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r401 col / rDen col % 65536) + 1181495280432992994236387 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r411 col / rDen col % 65536) + 1212894136668779560216128 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r421 col / rDen col % 65536) + 1241422405430443441620915 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r431 col / rDen col % 65536) + 1213792210287542349847306 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r441 col / rDen col % 65536) + 1167171572957610609566539 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r451 col / rDen col % 65536) + 1094984401208003602914971 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r461 col / rDen col % 65536) + 1202695723838808079767706 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r471 col / rDen col % 65536) + 1224575344541375842693339 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r481 col / rDen col % 65536) + 1153806327340118522225142 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178167183519657352765872867 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_170 (col : Nat) : specialized170 col = jrNat 170 col := by
  rfl

def alphaSpecial170 (b : Nat) : Nat :=
  sumNat (fun j => (specialized170 (20*b+j) - if 170 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_170 (b : Nat) : alphaPart 170 b = alphaSpecial170 b := by
  unfold alphaPart alphaSpecial170
  simp only [specialized_correct_170]

theorem alpha_part_170_0 : alphaPart 170 0 = 4191329873118659952520071 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_1 : alphaPart 170 1 = 7124781218846072341874388 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_2 : alphaPart 170 2 = 6539084267263918707671749 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_3 : alphaPart 170 3 = 7230099545937648827327890 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_4 : alphaPart 170 4 = 7342252198792356774877773 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_5 : alphaPart 170 5 = 4481501088788638162858872 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_6 : alphaPart 170 6 = 6661599873076590596821069 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_7 : alphaPart 170 7 = 6979117522455715548227867 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_8 : alphaPart 170 8 = 5528647016720424684505340 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_9 : alphaPart 170 9 = 6990136437338378730740579 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_10 : alphaPart 170 10 = 5637858851163644404949844 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_11 : alphaPart 170 11 = 6666664127974516413361218 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_12 : alphaPart 170 12 = 8060750172764036647937207 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_13 : alphaPart 170 13 = 4980928476584860869526480 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_14 : alphaPart 170 14 = 6018411517723249961988189 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_15 : alphaPart 170 15 = 5297894207003169456403488 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_16 : alphaPart 170 16 = 3775592889333889737337998 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_17 : alphaPart 170 17 = 7059815292399799619033523 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_18 : alphaPart 170 18 = 5720734910063653536390328 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_19 : alphaPart 170 19 = 7409470460802493934468692 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_20 : alphaPart 170 20 = 5454437727902740839439952 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_21 : alphaPart 170 21 = 7113827172274705848795156 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_22 : alphaPart 170 22 = 6541004796801129607596879 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_23 : alphaPart 170 23 = 8280044563535229057837618 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_24 : alphaPart 170 24 = 6513635747305080161842579 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_25 : alphaPart 170 25 = 7879116310750467069045764 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_26 : alphaPart 170 26 = 5771865822955590782338824 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_27 : alphaPart 170 27 = 7237468606300395411671790 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_28 : alphaPart 170 28 = 7378681801470254756276572 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_29 : alphaPart 170 29 = 3889544260652607851668460 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_30 : alphaPart 170 30 = 7438410880311674630613018 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_31 : alphaPart 170 31 = 6315298857641118372975801 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_32 : alphaPart 170 32 = 6171676915157805790917040 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_33 : alphaPart 170 33 = 4998890689017614802272932 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_34 : alphaPart 170 34 = 6659749243216520309383376 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_35 : alphaPart 170 35 = 5404578940974796923467334 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_36 : alphaPart 170 36 = 6361909016433477297512056 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_37 : alphaPart 170 37 = 5388898125390850049043920 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_38 : alphaPart 170 38 = 6093647807195781370279873 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_39 : alphaPart 170 39 = 5568026810705446344416408 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_40 : alphaPart 170 40 = 7340533541784892954070604 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_41 : alphaPart 170 41 = 5331117255131672386924632 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_42 : alphaPart 170 42 = 7873809161694200754357786 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_43 : alphaPart 170 43 = 6535997033585181637031144 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_44 : alphaPart 170 44 = 7308530160565689141470368 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_45 : alphaPart 170 45 = 7176989114320824606912197 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_46 : alphaPart 170 46 = 5094404702369080980992043 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_47 : alphaPart 170 47 = 5990099248035500749240005 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_48 : alphaPart 170 48 = 6032256867402292346311685 := by
  rw [alpha_special_eq_170]
  decide +kernel
theorem alpha_part_170_49 : alphaPart 170 49 = 4038418372129416846651573 := by
  rw [alpha_special_eq_170]
  decide +kernel

def alphaValues170 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4191329873118659952520071 else (if b < 2 then 7124781218846072341874388 else 6539084267263918707671749)) else (if b < 4 then 7230099545937648827327890 else (if b < 5 then 7342252198792356774877773 else 4481501088788638162858872))) else (if b < 9 then (if b < 7 then 6661599873076590596821069 else (if b < 8 then 6979117522455715548227867 else 5528647016720424684505340)) else (if b < 10 then 6990136437338378730740579 else (if b < 11 then 5637858851163644404949844 else 6666664127974516413361218)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8060750172764036647937207 else (if b < 14 then 4980928476584860869526480 else 6018411517723249961988189)) else (if b < 16 then 5297894207003169456403488 else (if b < 17 then 3775592889333889737337998 else 7059815292399799619033523))) else (if b < 21 then (if b < 19 then 5720734910063653536390328 else (if b < 20 then 7409470460802493934468692 else 5454437727902740839439952)) else (if b < 23 then (if b < 22 then 7113827172274705848795156 else 6541004796801129607596879) else (if b < 24 then 8280044563535229057837618 else 6513635747305080161842579))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7879116310750467069045764 else (if b < 27 then 5771865822955590782338824 else 7237468606300395411671790)) else (if b < 29 then 7378681801470254756276572 else (if b < 30 then 3889544260652607851668460 else 7438410880311674630613018))) else (if b < 34 then (if b < 32 then 6315298857641118372975801 else (if b < 33 then 6171676915157805790917040 else 4998890689017614802272932)) else (if b < 35 then 6659749243216520309383376 else (if b < 36 then 5404578940974796923467334 else 6361909016433477297512056)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5388898125390850049043920 else (if b < 39 then 6093647807195781370279873 else 5568026810705446344416408)) else (if b < 41 then 7340533541784892954070604 else (if b < 42 then 5331117255131672386924632 else 7873809161694200754357786))) else (if b < 46 then (if b < 44 then 6535997033585181637031144 else (if b < 45 then 7308530160565689141470368 else 7176989114320824606912197)) else (if b < 48 then (if b < 47 then 5094404702369080980992043 else 5990099248035500749240005) else (if b < 49 then 6032256867402292346311685 else 4038418372129416846651573))))))

theorem alpha_row_170 : alphaRow 170 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 170 380000000000000000000000000 alphaValues170
  · intro b
    fin_cases b
    · exact alpha_part_170_0
    · exact alpha_part_170_1
    · exact alpha_part_170_2
    · exact alpha_part_170_3
    · exact alpha_part_170_4
    · exact alpha_part_170_5
    · exact alpha_part_170_6
    · exact alpha_part_170_7
    · exact alpha_part_170_8
    · exact alpha_part_170_9
    · exact alpha_part_170_10
    · exact alpha_part_170_11
    · exact alpha_part_170_12
    · exact alpha_part_170_13
    · exact alpha_part_170_14
    · exact alpha_part_170_15
    · exact alpha_part_170_16
    · exact alpha_part_170_17
    · exact alpha_part_170_18
    · exact alpha_part_170_19
    · exact alpha_part_170_20
    · exact alpha_part_170_21
    · exact alpha_part_170_22
    · exact alpha_part_170_23
    · exact alpha_part_170_24
    · exact alpha_part_170_25
    · exact alpha_part_170_26
    · exact alpha_part_170_27
    · exact alpha_part_170_28
    · exact alpha_part_170_29
    · exact alpha_part_170_30
    · exact alpha_part_170_31
    · exact alpha_part_170_32
    · exact alpha_part_170_33
    · exact alpha_part_170_34
    · exact alpha_part_170_35
    · exact alpha_part_170_36
    · exact alpha_part_170_37
    · exact alpha_part_170_38
    · exact alpha_part_170_39
    · exact alpha_part_170_40
    · exact alpha_part_170_41
    · exact alpha_part_170_42
    · exact alpha_part_170_43
    · exact alpha_part_170_44
    · exact alpha_part_170_45
    · exact alpha_part_170_46
    · exact alpha_part_170_47
    · exact alpha_part_170_48
    · exact alpha_part_170_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
