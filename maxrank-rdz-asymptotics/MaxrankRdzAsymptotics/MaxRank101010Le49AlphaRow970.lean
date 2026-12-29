module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized970 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r9 col / rDen col % 65536) + 1207280790295550882841024 * (r497 col / rDen col % 65536) + 1207953280443601718360968 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r19 col / rDen col % 65536) + 1277439340423520300058112 * (r507 col / rDen col % 65536) + 1113083431069869479986432 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r29 col / rDen col % 65536) + 1213581532886081483803807 * (r517 col / rDen col % 65536) + 1250339083919384691390499 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r39 col / rDen col % 65536) + 1310448664984179051198829 * (r527 col / rDen col % 65536) + 1324284141833333356828613 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r49 col / rDen col % 65536) + 1237918013264413631320467 * (r537 col / rDen col % 65536) + 1301145028330540941889332 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r59 col / rDen col % 65536) + 1215253742005835929625781 * (r547 col / rDen col % 65536) + 1225361573043337630342935 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r69 col / rDen col % 65536) + 1137502060268880962318646 * (r557 col / rDen col % 65536) + 1169078344142957919804956 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r79 col / rDen col % 65536) + 1255293165291921490573048 * (r567 col / rDen col % 65536) + 1192001649675266329824640 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r89 col / rDen col % 65536) + 1237827972069203429359216 * (r577 col / rDen col % 65536) + 1192670016055044337368352 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r99 col / rDen col % 65536) + 1223533646236169565030400 * (r587 col / rDen col % 65536) + 1256867339837167623057664 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r109 col / rDen col % 65536) + 1335154671087428888084532 * (r597 col / rDen col % 65536) + 1126050920661775110945086 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r119 col / rDen col % 65536) + 1195807377759271296034151 * (r607 col / rDen col % 65536) + 1230091872462023674666676 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r129 col / rDen col % 65536) + 1215357996149211925036946 * (r617 col / rDen col % 65536) + 1237485634058048265403478 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r139 col / rDen col % 65536) + 1169599948719798246809232 * (r627 col / rDen col % 65536) + 1232237876246464931491280 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r149 col / rDen col % 65536) + 1330685483137332544803334 * (r637 col / rDen col % 65536) + 1317631143632413842728355 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r159 col / rDen col % 65536) + 1220086445886969423403652 * (r647 col / rDen col % 65536) + 1230911411156345182529612 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r169 col / rDen col % 65536) + 1087172267702318630689360 * (r657 col / rDen col % 65536) + 958134552788444352367864 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r179 col / rDen col % 65536) + 1199563027931487718685744 * (r667 col / rDen col % 65536) + 1321470246230941197286048 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r189 col / rDen col % 65536) + 1342147301874098533081015 * (r677 col / rDen col % 65536) + 1291149135057151593548673 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r199 col / rDen col % 65536) + 1491368497993483081439515 * (r687 col / rDen col % 65536) + 1070320857418635943754819 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r209 col / rDen col % 65536) + 1207435933929002969596433 * (r697 col / rDen col % 65536) + 1203170582341901331953413 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r219 col / rDen col % 65536) + 1029704055201101194215365 * (r707 col / rDen col % 65536) + 1194938077830238681946253 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r229 col / rDen col % 65536) + 1169010694434335388114607 * (r717 col / rDen col % 65536) + 1153291089576250550149015 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r239 col / rDen col % 65536) + 1130637589265480507321816 * (r727 col / rDen col % 65536) + 1104804309522094114381401 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r249 col / rDen col % 65536) + 1320610801591121785262953 * (r737 col / rDen col % 65536) + 1433182971987945801038119 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r259 col / rDen col % 65536) + 1260606513175958361271945 * (r747 col / rDen col % 65536) + 1214732746326461889312193 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r269 col / rDen col % 65536) + 1180759118375238358155896 * (r757 col / rDen col % 65536) + 1163403293103512187000166 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r279 col / rDen col % 65536) + 1167894153861889746621952 * (r767 col / rDen col % 65536) + 1136171987310610044689408 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r289 col / rDen col % 65536) + 1372810800870781073736381 * (r777 col / rDen col % 65536) + 1152159837600720018169507 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r299 col / rDen col % 65536) + 1203583635382144628789615 * (r787 col / rDen col % 65536) + 1175503094349617656765567 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r309 col / rDen col % 65536) + 1545486491580767854020844 * (r797 col / rDen col % 65536) + 1018105173348003218986288 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r319 col / rDen col % 65536) + 1211045483836488170307312 * (r807 col / rDen col % 65536) + 1229419288067019303780864 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r329 col / rDen col % 65536) + 1220436237226383156079222 * (r817 col / rDen col % 65536) + 1203460398392935008435623 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r339 col / rDen col % 65536) + 1196748204444973387098224 * (r827 col / rDen col % 65536) + 1192497592224088957543552 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r349 col / rDen col % 65536) + 1079796766661181298808271 * (r837 col / rDen col % 65536) + 1047502790369325206439891 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r359 col / rDen col % 65536) + 1167001832577944518774906 * (r847 col / rDen col % 65536) + 1253331789366496852204996 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r369 col / rDen col % 65536) + 1189781671309202448191488 * (r857 col / rDen col % 65536) + 1294173079246582208720032 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r379 col / rDen col % 65536) + 1342287354146395489681932 * (r867 col / rDen col % 65536) + 1129491160557962777615672 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r389 col / rDen col % 65536) + 1261527377486556862127494 * (r877 col / rDen col % 65536) + 1223955275306178368584796 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r399 col / rDen col % 65536) + 1070748986462343068668888 * (r887 col / rDen col % 65536) + 1232843992062016255647124 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r409 col / rDen col % 65536) + 1231087701216497164189272 * (r897 col / rDen col % 65536) + 1242440473168508104788360 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r419 col / rDen col % 65536) + 1219992664481399865325376 * (r907 col / rDen col % 65536) + 1240817486555561883674776 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r429 col / rDen col % 65536) + 1076683670960453015100316 * (r917 col / rDen col % 65536) + 1184341423075003882792996 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r439 col / rDen col % 65536) + 1207206052386118233432256 * (r927 col / rDen col % 65536) + 1228449525869668094722336 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r449 col / rDen col % 65536) + 1264587270926393677634731 * (r937 col / rDen col % 65536) + 1324767002520829635556876 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r459 col / rDen col % 65536) + 1253711975221115216024153 * (r947 col / rDen col % 65536) + 1171626907632359689948973 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r469 col / rDen col % 65536) + 1188467244597058153740076 * (r957 col / rDen col % 65536) + 1162802252871929810910676 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r479 col / rDen col % 65536) + 1194245275590131953685382 * (r967 col / rDen col % 65536) + 1185856779376609839262800 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r489 col / rDen col % 65536) + 1198920362327564205123198 * (r977 col / rDen col % 65536) + 1221061003117071327358179 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179369252120381135714558068 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_970 (col : Nat) : specialized970 col = jrNat 970 col := by
  rfl

def alphaSpecial970 (b : Nat) : Nat :=
  sumNat (fun j => (specialized970 (20*b+j) - if 970 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_970 (b : Nat) : alphaPart 970 b = alphaSpecial970 b := by
  unfold alphaPart alphaSpecial970
  simp only [specialized_correct_970]

theorem alpha_part_970_0 : alphaPart 970 0 = 4804208369304200038376673 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_1 : alphaPart 970 1 = 4209307522237685893299781 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_2 : alphaPart 970 2 = 4428194357062258841682528 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_3 : alphaPart 970 3 = 5321606909727380809806153 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_4 : alphaPart 970 4 = 3935056139287652422599506 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_5 : alphaPart 970 5 = 6910819886499250724677403 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_6 : alphaPart 970 6 = 5598756545594276946474920 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_7 : alphaPart 970 7 = 5108792310104923118148223 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_8 : alphaPart 970 8 = 4340568917104282698341499 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_9 : alphaPart 970 9 = 5417104396439056374041619 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_10 : alphaPart 970 10 = 4902747426493004935773018 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_11 : alphaPart 970 11 = 6482920892826156219390254 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_12 : alphaPart 970 12 = 5354278922186908243043832 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_13 : alphaPart 970 13 = 3480892593472459167136178 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_14 : alphaPart 970 14 = 5495303869590932657243501 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_15 : alphaPart 970 15 = 5595885563274748015402177 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_16 : alphaPart 970 16 = 5848886757035036628952005 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_17 : alphaPart 970 17 = 4704219936572748408080881 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_18 : alphaPart 970 18 = 5346451781086188699333154 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_19 : alphaPart 970 19 = 5289061460796028431235823 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_20 : alphaPart 970 20 = 6483393013516520812185348 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_21 : alphaPart 970 21 = 5508561562280779928283040 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_22 : alphaPart 970 22 = 4824252117305352397670764 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_23 : alphaPart 970 23 = 5206495907053632088861473 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_24 : alphaPart 970 24 = 6030143468949465682374439 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_25 : alphaPart 970 25 = 7189946794229252911004673 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_26 : alphaPart 970 26 = 4848906095223345410529798 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_27 : alphaPart 970 27 = 4349155768834930183524695 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_28 : alphaPart 970 28 = 5603200493304294208669678 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_29 : alphaPart 970 29 = 5809798482654347877501606 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_30 : alphaPart 970 30 = 4302512003790511067777138 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_31 : alphaPart 970 31 = 5217856963609666570970461 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_32 : alphaPart 970 32 = 5034377387944718794933243 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_33 : alphaPart 970 33 = 5689390378155803791974608 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_34 : alphaPart 970 34 = 6135023126658474155852575 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_35 : alphaPart 970 35 = 3917573100758028231048804 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_36 : alphaPart 970 36 = 4658917668231464796482573 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_37 : alphaPart 970 37 = 4792774012491291060363838 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_38 : alphaPart 970 38 = 5607717705679389261295712 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_39 : alphaPart 970 39 = 5785405273646676469243855 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_40 : alphaPart 970 40 = 5981951909044048467285158 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_41 : alphaPart 970 41 = 4169390604488412791310127 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_42 : alphaPart 970 42 = 5712693702416192492401219 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_43 : alphaPart 970 43 = 5333343204231329543813362 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_44 : alphaPart 970 44 = 4581750256927058030505028 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_45 : alphaPart 970 45 = 4455896773369951594817464 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_46 : alphaPart 970 46 = 3792110561896782035617032 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_47 : alphaPart 970 47 = 5144126658191983738710669 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_48 : alphaPart 970 48 = 3676214977099394367238798 := by
  rw [alpha_special_eq_970]
  decide +kernel
theorem alpha_part_970_49 : alphaPart 970 49 = 6687507765634481257389353 := by
  rw [alpha_special_eq_970]
  decide +kernel

def alphaValues970 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4804208369304200038376673 else (if b < 2 then 4209307522237685893299781 else 4428194357062258841682528)) else (if b < 4 then 5321606909727380809806153 else (if b < 5 then 3935056139287652422599506 else 6910819886499250724677403))) else (if b < 9 then (if b < 7 then 5598756545594276946474920 else (if b < 8 then 5108792310104923118148223 else 4340568917104282698341499)) else (if b < 10 then 5417104396439056374041619 else (if b < 11 then 4902747426493004935773018 else 6482920892826156219390254)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5354278922186908243043832 else (if b < 14 then 3480892593472459167136178 else 5495303869590932657243501)) else (if b < 16 then 5595885563274748015402177 else (if b < 17 then 5848886757035036628952005 else 4704219936572748408080881))) else (if b < 21 then (if b < 19 then 5346451781086188699333154 else (if b < 20 then 5289061460796028431235823 else 6483393013516520812185348)) else (if b < 23 then (if b < 22 then 5508561562280779928283040 else 4824252117305352397670764) else (if b < 24 then 5206495907053632088861473 else 6030143468949465682374439))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7189946794229252911004673 else (if b < 27 then 4848906095223345410529798 else 4349155768834930183524695)) else (if b < 29 then 5603200493304294208669678 else (if b < 30 then 5809798482654347877501606 else 4302512003790511067777138))) else (if b < 34 then (if b < 32 then 5217856963609666570970461 else (if b < 33 then 5034377387944718794933243 else 5689390378155803791974608)) else (if b < 35 then 6135023126658474155852575 else (if b < 36 then 3917573100758028231048804 else 4658917668231464796482573)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4792774012491291060363838 else (if b < 39 then 5607717705679389261295712 else 5785405273646676469243855)) else (if b < 41 then 5981951909044048467285158 else (if b < 42 then 4169390604488412791310127 else 5712693702416192492401219))) else (if b < 46 then (if b < 44 then 5333343204231329543813362 else (if b < 45 then 4581750256927058030505028 else 4455896773369951594817464)) else (if b < 48 then (if b < 47 then 3792110561896782035617032 else 5144126658191983738710669) else (if b < 49 then 3676214977099394367238798 else 6687507765634481257389353))))))

theorem alpha_row_970 : alphaRow 970 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 970 380000000000000000000000000 alphaValues970
  · intro b
    fin_cases b
    · exact alpha_part_970_0
    · exact alpha_part_970_1
    · exact alpha_part_970_2
    · exact alpha_part_970_3
    · exact alpha_part_970_4
    · exact alpha_part_970_5
    · exact alpha_part_970_6
    · exact alpha_part_970_7
    · exact alpha_part_970_8
    · exact alpha_part_970_9
    · exact alpha_part_970_10
    · exact alpha_part_970_11
    · exact alpha_part_970_12
    · exact alpha_part_970_13
    · exact alpha_part_970_14
    · exact alpha_part_970_15
    · exact alpha_part_970_16
    · exact alpha_part_970_17
    · exact alpha_part_970_18
    · exact alpha_part_970_19
    · exact alpha_part_970_20
    · exact alpha_part_970_21
    · exact alpha_part_970_22
    · exact alpha_part_970_23
    · exact alpha_part_970_24
    · exact alpha_part_970_25
    · exact alpha_part_970_26
    · exact alpha_part_970_27
    · exact alpha_part_970_28
    · exact alpha_part_970_29
    · exact alpha_part_970_30
    · exact alpha_part_970_31
    · exact alpha_part_970_32
    · exact alpha_part_970_33
    · exact alpha_part_970_34
    · exact alpha_part_970_35
    · exact alpha_part_970_36
    · exact alpha_part_970_37
    · exact alpha_part_970_38
    · exact alpha_part_970_39
    · exact alpha_part_970_40
    · exact alpha_part_970_41
    · exact alpha_part_970_42
    · exact alpha_part_970_43
    · exact alpha_part_970_44
    · exact alpha_part_970_45
    · exact alpha_part_970_46
    · exact alpha_part_970_47
    · exact alpha_part_970_48
    · exact alpha_part_970_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
