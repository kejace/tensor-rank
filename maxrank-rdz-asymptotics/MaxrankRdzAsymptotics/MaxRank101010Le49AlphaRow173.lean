module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized173 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1195673928096789195949174 * (r1 col / rDen col % 65536) + 1162358874791126550828160 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r983 col / rDen col % 65536))) + (1202243829807637476500059 * (r11 col / rDen col % 65536) + 1207080960636127151003716 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r993 col / rDen col % 65536))) + (971443754825132017750468 * (r21 col / rDen col % 65536) + 1182602823524957871197284 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1003 col / rDen col % 65536))) + (1307899283240639459275433 * (r31 col / rDen col % 65536) + 1135683673709334981958295 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1013 col / rDen col % 65536))) + (1185440881756262245964076 * (r41 col / rDen col % 65536) + 1230640600825466153379726 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1023 col / rDen col % 65536))) + (1305192116933805290367853 * (r51 col / rDen col % 65536) + 1129747309909869190043305 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1033 col / rDen col % 65536))) + (1236915400376118207137474 * (r61 col / rDen col % 65536) + 1271235178090245883431067 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1043 col / rDen col % 65536))) + (1232187128129281392099616 * (r71 col / rDen col % 65536) + 1078447793323409418505376 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1053 col / rDen col % 65536))) + (1215113200183305115586100 * (r81 col / rDen col % 65536) + 1188399921983758068970960 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1063 col / rDen col % 65536))) + (1253726655490050023256700 * (r91 col / rDen col % 65536) + 1255481600554086290135230 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1073 col / rDen col % 65536))) + (1236573033874649888257201 * (r101 col / rDen col % 65536) + 1225207929581840798847256 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1083 col / rDen col % 65536))) + (1274187129196095634496076 * (r111 col / rDen col % 65536) + 1198348816275054370694516 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1093 col / rDen col % 65536))) + (1443230734250791366396106 * (r121 col / rDen col % 65536) + 1411141745970001857525966 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1103 col / rDen col % 65536))) + (1323807637827067067198990 * (r131 col / rDen col % 65536) + 1070111079412166718537636 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1113 col / rDen col % 65536))) + (1143977534478899699055979 * (r141 col / rDen col % 65536) + 1208160103914139085195368 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1123 col / rDen col % 65536))) + (1059060871721501191535144 * (r151 col / rDen col % 65536) + 1065944793518723057503768 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1133 col / rDen col % 65536))) + (1232495310902803331904040 * (r161 col / rDen col % 65536) + 1186981614204599969127592 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1143 col / rDen col % 65536))) + (1415216667794007284864680 * (r171 col / rDen col % 65536) + 1058860000152614117225660 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1153 col / rDen col % 65536))) + (1225552140054566322677335 * (r181 col / rDen col % 65536) + 1225999917419987207616724 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1163 col / rDen col % 65536))) + (1193270985776909506125049 * (r191 col / rDen col % 65536) + 1179722634685198616061202 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1173 col / rDen col % 65536))) + (1265233042663780170952447 * (r201 col / rDen col % 65536) + 1203411449468404494381014 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1183 col / rDen col % 65536))) + (1219783183965580324898534 * (r211 col / rDen col % 65536) + 1246202889796914575042430 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1193 col / rDen col % 65536))) + (1227895051219385641449130 * (r221 col / rDen col % 65536) + 1161438992614452381149786 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1203 col / rDen col % 65536))) + (1152117683823058155736606 * (r231 col / rDen col % 65536) + 1220354198281807702142638 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1213 col / rDen col % 65536))) + (1283846433533041991895643 * (r241 col / rDen col % 65536) + 1297443645014449771411778 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1223 col / rDen col % 65536))) + (1199630167843059748366429 * (r251 col / rDen col % 65536) + 1014337422444949400315413 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1233 col / rDen col % 65536))) + (1179472913173041755587471 * (r261 col / rDen col % 65536) + 1185378477893089509641216 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1243 col / rDen col % 65536))) + (1268526875738484079693150 * (r271 col / rDen col % 65536) + 1221249135748737984171625 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1253 col / rDen col % 65536))) + (1231070191125638490577930 * (r281 col / rDen col % 65536) + 1201342002009470073824998 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1263 col / rDen col % 65536))) + (1081088261014368459083149 * (r291 col / rDen col % 65536) + 1212224036295164625211206 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1273 col / rDen col % 65536))) + (1178237312324537897857664 * (r301 col / rDen col % 65536) + 1160482749844404385182848 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1283 col / rDen col % 65536))) + (1344030003340670634849920 * (r311 col / rDen col % 65536) + 1081957292476126889006608 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1293 col / rDen col % 65536))) + (1201127476147426525521997 * (r321 col / rDen col % 65536) + 1253284229785560663483061 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1303 col / rDen col % 65536))) + (1282688955792459888114520 * (r331 col / rDen col % 65536) + 1166739761593441374033278 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1313 col / rDen col % 65536))) + (1239873098455971158386204 * (r341 col / rDen col % 65536) + 1183228563173073310432012 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1323 col / rDen col % 65536))) + (1169108875905071209437916 * (r351 col / rDen col % 65536) + 1183865559256395225436396 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1333 col / rDen col % 65536))) + (1221812956614271379324274 * (r361 col / rDen col % 65536) + 1214258757371437300023510 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1343 col / rDen col % 65536))) + (1182363823494122909757102 * (r371 col / rDen col % 65536) + 1223486667981355984078078 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1353 col / rDen col % 65536))) + (1232042917404907680469296 * (r381 col / rDen col % 65536) + 1141171346646540000863696 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1363 col / rDen col % 65536))) + (1191425991222792160548346 * (r391 col / rDen col % 65536) + 1272180075863145626693646 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1373 col / rDen col % 65536))) + (1275949465225156372678182 * (r401 col / rDen col % 65536) + 1107751094790440736512262 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1383 col / rDen col % 65536))) + (1225074062221219976761840 * (r411 col / rDen col % 65536) + 1237853344168124782557640 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1393 col / rDen col % 65536))) + (1219978995807748517496268 * (r421 col / rDen col % 65536) + 1212812931091179226446172 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1403 col / rDen col % 65536))) + (1382941912348015119454441 * (r431 col / rDen col % 65536) + 1161595997555923941693087 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1413 col / rDen col % 65536))) + (1184886230438528101754056 * (r441 col / rDen col % 65536) + 1223487314360074820065830 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1423 col / rDen col % 65536))) + (1263515696933363672206398 * (r451 col / rDen col % 65536) + 1286617326011336545539666 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1433 col / rDen col % 65536))) + (1246369914588204245629381 * (r461 col / rDen col % 65536) + 1198603937924319554581806 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1443 col / rDen col % 65536))) + (1129060276522793449523856 * (r471 col / rDen col % 65536) + 1092745624557062549033386 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1453 col / rDen col % 65536))) + (1403505771594575861910065 * (r481 col / rDen col % 65536) + 1345683771364147075093095 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177462860844215488917157594 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_173 (col : Nat) : specialized173 col = jrNat 173 col := by
  rfl

def alphaSpecial173 (b : Nat) : Nat :=
  sumNat (fun j => (specialized173 (20*b+j) - if 173 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_173 (b : Nat) : alphaPart 173 b = alphaSpecial173 b := by
  unfold alphaPart alphaSpecial173
  simp only [specialized_correct_173]

theorem alpha_part_173_0 : alphaPart 173 0 = 6055427563930171912094930 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_1 : alphaPart 173 1 = 6280025435410615557989969 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_2 : alphaPart 173 2 = 4665777648673081316808542 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_3 : alphaPart 173 3 = 5219036157765950867707876 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_4 : alphaPart 173 4 = 6175673307332637638291374 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_5 : alphaPart 173 5 = 5022963739023916743443706 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_6 : alphaPart 173 6 = 7073845492192880711475457 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_7 : alphaPart 173 7 = 3904724412012067832811812 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_8 : alphaPart 173 8 = 4387760126298051561390507 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_9 : alphaPart 173 9 = 5140134963504255215721109 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_10 : alphaPart 173 10 = 7571468102440033117114072 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_11 : alphaPart 173 11 = 6337408020855571646233013 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_12 : alphaPart 173 12 = 6282215118381047801769987 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_13 : alphaPart 173 13 = 5786934557507735843790578 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_14 : alphaPart 173 14 = 6660070532939784043732720 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_15 : alphaPart 173 15 = 6309261215896198940280308 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_16 : alphaPart 173 16 = 4833520607603225138127113 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_17 : alphaPart 173 17 = 6054386080719320336453084 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_18 : alphaPart 173 18 = 5662357577035943685323497 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_19 : alphaPart 173 19 = 5556917078000828850517026 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_20 : alphaPart 173 20 = 6626685561089418356990802 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_21 : alphaPart 173 21 = 5029110428954905423326141 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_22 : alphaPart 173 22 = 5912092777343492435657420 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_23 : alphaPart 173 23 = 4376229720518109430835861 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_24 : alphaPart 173 24 = 3944923531005062016631605 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_25 : alphaPart 173 25 = 4044892292948644421269248 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_26 : alphaPart 173 26 = 5580228630136891144951775 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_27 : alphaPart 173 27 = 5133380842740212706665961 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_28 : alphaPart 173 28 = 6058014572119170937746587 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_29 : alphaPart 173 29 = 5223187712716557818801045 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_30 : alphaPart 173 30 = 8771548249931955264601889 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_31 : alphaPart 173 31 = 6849266319570059724259897 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_32 : alphaPart 173 32 = 6030175851636185430452954 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_33 : alphaPart 173 33 = 6405327828169305499284184 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_34 : alphaPart 173 34 = 4828050320978977995576207 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_35 : alphaPart 173 35 = 5234407484370337779042093 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_36 : alphaPart 173 36 = 6306694253929603736650927 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_37 : alphaPart 173 37 = 7512478904961691926566294 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_38 : alphaPart 173 38 = 6497501033441793967801243 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_39 : alphaPart 173 39 = 6385045136662263811830545 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_40 : alphaPart 173 40 = 6862240474394948975900933 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_41 : alphaPart 173 41 = 5630622759784414360491578 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_42 : alphaPart 173 42 = 5240201772163495410554944 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_43 : alphaPart 173 43 = 7066999157329154595536287 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_44 : alphaPart 173 44 = 7052262123344718203979041 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_45 : alphaPart 173 45 = 6282892068323275455445198 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_46 : alphaPart 173 46 = 4469873953527253141760152 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_47 : alphaPart 173 47 = 6371312279802511850862771 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_48 : alphaPart 173 48 = 5103526003095612722034444 := by
  rw [alpha_special_eq_173]
  decide +kernel
theorem alpha_part_173_49 : alphaPart 173 49 = 5365504293628477477335911 := by
  rw [alpha_special_eq_173]
  decide +kernel

def alphaValues173 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6055427563930171912094930 else (if b < 2 then 6280025435410615557989969 else 4665777648673081316808542)) else (if b < 4 then 5219036157765950867707876 else (if b < 5 then 6175673307332637638291374 else 5022963739023916743443706))) else (if b < 9 then (if b < 7 then 7073845492192880711475457 else (if b < 8 then 3904724412012067832811812 else 4387760126298051561390507)) else (if b < 10 then 5140134963504255215721109 else (if b < 11 then 7571468102440033117114072 else 6337408020855571646233013)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6282215118381047801769987 else (if b < 14 then 5786934557507735843790578 else 6660070532939784043732720)) else (if b < 16 then 6309261215896198940280308 else (if b < 17 then 4833520607603225138127113 else 6054386080719320336453084))) else (if b < 21 then (if b < 19 then 5662357577035943685323497 else (if b < 20 then 5556917078000828850517026 else 6626685561089418356990802)) else (if b < 23 then (if b < 22 then 5029110428954905423326141 else 5912092777343492435657420) else (if b < 24 then 4376229720518109430835861 else 3944923531005062016631605))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4044892292948644421269248 else (if b < 27 then 5580228630136891144951775 else 5133380842740212706665961)) else (if b < 29 then 6058014572119170937746587 else (if b < 30 then 5223187712716557818801045 else 8771548249931955264601889))) else (if b < 34 then (if b < 32 then 6849266319570059724259897 else (if b < 33 then 6030175851636185430452954 else 6405327828169305499284184)) else (if b < 35 then 4828050320978977995576207 else (if b < 36 then 5234407484370337779042093 else 6306694253929603736650927)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7512478904961691926566294 else (if b < 39 then 6497501033441793967801243 else 6385045136662263811830545)) else (if b < 41 then 6862240474394948975900933 else (if b < 42 then 5630622759784414360491578 else 5240201772163495410554944))) else (if b < 46 then (if b < 44 then 7066999157329154595536287 else (if b < 45 then 7052262123344718203979041 else 6282892068323275455445198)) else (if b < 48 then (if b < 47 then 4469873953527253141760152 else 6371312279802511850862771) else (if b < 49 then 5103526003095612722034444 else 5365504293628477477335911))))))

theorem alpha_row_173 : alphaRow 173 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 173 380000000000000000000000000 alphaValues173
  · intro b
    fin_cases b
    · exact alpha_part_173_0
    · exact alpha_part_173_1
    · exact alpha_part_173_2
    · exact alpha_part_173_3
    · exact alpha_part_173_4
    · exact alpha_part_173_5
    · exact alpha_part_173_6
    · exact alpha_part_173_7
    · exact alpha_part_173_8
    · exact alpha_part_173_9
    · exact alpha_part_173_10
    · exact alpha_part_173_11
    · exact alpha_part_173_12
    · exact alpha_part_173_13
    · exact alpha_part_173_14
    · exact alpha_part_173_15
    · exact alpha_part_173_16
    · exact alpha_part_173_17
    · exact alpha_part_173_18
    · exact alpha_part_173_19
    · exact alpha_part_173_20
    · exact alpha_part_173_21
    · exact alpha_part_173_22
    · exact alpha_part_173_23
    · exact alpha_part_173_24
    · exact alpha_part_173_25
    · exact alpha_part_173_26
    · exact alpha_part_173_27
    · exact alpha_part_173_28
    · exact alpha_part_173_29
    · exact alpha_part_173_30
    · exact alpha_part_173_31
    · exact alpha_part_173_32
    · exact alpha_part_173_33
    · exact alpha_part_173_34
    · exact alpha_part_173_35
    · exact alpha_part_173_36
    · exact alpha_part_173_37
    · exact alpha_part_173_38
    · exact alpha_part_173_39
    · exact alpha_part_173_40
    · exact alpha_part_173_41
    · exact alpha_part_173_42
    · exact alpha_part_173_43
    · exact alpha_part_173_44
    · exact alpha_part_173_45
    · exact alpha_part_173_46
    · exact alpha_part_173_47
    · exact alpha_part_173_48
    · exact alpha_part_173_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
