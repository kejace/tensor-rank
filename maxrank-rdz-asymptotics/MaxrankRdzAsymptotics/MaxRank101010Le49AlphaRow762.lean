module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized762 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r7 col / rDen col % 65536) + 1289742754490434434092230 * (r496 col / rDen col % 65536) + 1360726754381906953851256 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r17 col / rDen col % 65536) + 1150172004214148253514446 * (r506 col / rDen col % 65536) + 1203488951545054131730838 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r27 col / rDen col % 65536) + 1115311881797341111722068 * (r516 col / rDen col % 65536) + 1290707852146275792390732 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r37 col / rDen col % 65536) + 1219203403252092196534104 * (r526 col / rDen col % 65536) + 1269529093654744879699668 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r47 col / rDen col % 65536) + 1317151975578572611113934 * (r536 col / rDen col % 65536) + 1120289475232525200861897 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r57 col / rDen col % 65536) + 1104560122335359331244956 * (r546 col / rDen col % 65536) + 1313943636608182621948336 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r67 col / rDen col % 65536) + 1297995081366691513035862 * (r556 col / rDen col % 65536) + 1310121024123921792970129 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r77 col / rDen col % 65536) + 1180851931204857656837504 * (r566 col / rDen col % 65536) + 1201320102529241488764356 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r87 col / rDen col % 65536) + 1297745978239633921067552 * (r576 col / rDen col % 65536) + 1043383985194509733859936 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r97 col / rDen col % 65536) + 1202771075185853894256514 * (r586 col / rDen col % 65536) + 1207826559504728925304702 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r107 col / rDen col % 65536) + 1218883865525931071410024 * (r596 col / rDen col % 65536) + 1220777697187205373207397 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r117 col / rDen col % 65536) + 1223265143710520152563250 * (r606 col / rDen col % 65536) + 1200619471407033968696044 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r127 col / rDen col % 65536) + 1207088094004305347024750 * (r616 col / rDen col % 65536) + 1207592025920917239933250 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r137 col / rDen col % 65536) + 1254746659326409153609052 * (r626 col / rDen col % 65536) + 1076517788396493062692614 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r147 col / rDen col % 65536) + 830027549963049832850556 * (r636 col / rDen col % 65536) + 1272665925586642137378356 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r157 col / rDen col % 65536) + 1214786116930901086979390 * (r646 col / rDen col % 65536) + 1249596600144630440334160 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r167 col / rDen col % 65536) + 1189099051073383496089409 * (r656 col / rDen col % 65536) + 1151009759040597829815079 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r177 col / rDen col % 65536) + 1220559565544277614152304 * (r666 col / rDen col % 65536) + 1223779888236032378148184 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r187 col / rDen col % 65536) + 1276478887209676341564811 * (r676 col / rDen col % 65536) + 1281673908950362164777784 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r197 col / rDen col % 65536) + 1288590456474231682492816 * (r686 col / rDen col % 65536) + 1397232598019745207903928 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r207 col / rDen col % 65536) + 1226152479444828290876194 * (r696 col / rDen col % 65536) + 1208881190358845245375915 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r217 col / rDen col % 65536) + 1218335033815668859870748 * (r706 col / rDen col % 65536) + 1272268098184943447755256 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r227 col / rDen col % 65536) + 1317749570786784722634576 * (r716 col / rDen col % 65536) + 1280705899698793089352216 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r237 col / rDen col % 65536) + 1551963882621256228930250 * (r726 col / rDen col % 65536) + 990305825724379801048360 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r247 col / rDen col % 65536) + 1315620265914089822009173 * (r736 col / rDen col % 65536) + 1237358478707376847437333 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r257 col / rDen col % 65536) + 1151228284690478022785272 * (r746 col / rDen col % 65536) + 1216731800016565356661432 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r267 col / rDen col % 65536) + 1225965334875650762858421 * (r756 col / rDen col % 65536) + 1208562664402196787222128 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r277 col / rDen col % 65536) + 1229191270826600846433675 * (r766 col / rDen col % 65536) + 1204764737464959785507566 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r287 col / rDen col % 65536) + 1195242410263704065005765 * (r776 col / rDen col % 65536) + 1191399024331645937753461 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r297 col / rDen col % 65536) + 1299562154325511600129024 * (r786 col / rDen col % 65536) + 1217844069173209168660480 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r307 col / rDen col % 65536) + 1309882245208813352147776 * (r796 col / rDen col % 65536) + 1378212709928473161597856 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r317 col / rDen col % 65536) + 1071085184479543043621185 * (r806 col / rDen col % 65536) + 1353818006189456448314818 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r327 col / rDen col % 65536) + 988766233315292575075027 * (r816 col / rDen col % 65536) + 1270019736671070140858922 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r337 col / rDen col % 65536) + 1247729285448509669618476 * (r826 col / rDen col % 65536) + 1272060766250366498910679 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r347 col / rDen col % 65536) + 1161469200632765969412608 * (r836 col / rDen col % 65536) + 1289251023920715021699360 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r357 col / rDen col % 65536) + 1260947083846627825633296 * (r846 col / rDen col % 65536) + 1214050929276993828089800 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r367 col / rDen col % 65536) + 1252061928426583054549446 * (r856 col / rDen col % 65536) + 1218953674097957877871606 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r377 col / rDen col % 65536) + 1281742270772351339223220 * (r866 col / rDen col % 65536) + 1172268824801073866590792 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r387 col / rDen col % 65536) + 1199007301987622396402376 * (r876 col / rDen col % 65536) + 1083756565672687463129288 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r397 col / rDen col % 65536) + 1216194921215789897132118 * (r886 col / rDen col % 65536) + 1149665768318363665168076 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r407 col / rDen col % 65536) + 1041064562682591052940320 * (r896 col / rDen col % 65536) + 1101743007834026931305248 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r417 col / rDen col % 65536) + 1529200463244767504619532 * (r906 col / rDen col % 65536) + 956321762112025619195943 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r427 col / rDen col % 65536) + 1195119168363606246403783 * (r916 col / rDen col % 65536) + 1175898775310479375633984 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r437 col / rDen col % 65536) + 1222637733841706353796324 * (r926 col / rDen col % 65536) + 1323518836047220754942805 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r447 col / rDen col % 65536) + 1418866174696863363172990 * (r936 col / rDen col % 65536) + 1097035970972787539219485 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r457 col / rDen col % 65536) + 1205225947637716180825346 * (r946 col / rDen col % 65536) + 1208674908067624870879184 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r467 col / rDen col % 65536) + 1155723210244183472530176 * (r956 col / rDen col % 65536) + 1201307814119676998906984 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r477 col / rDen col % 65536) + 1216193324345312642047652 * (r966 col / rDen col % 65536) + 1253320701524207663749283 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r487 col / rDen col % 65536) + 1169935482891900881079724 * (r976 col / rDen col % 65536) + 1400517006367896805267804 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178893497163850193927250264 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_762 (col : Nat) : specialized762 col = jrNat 762 col := by
  rfl

def alphaSpecial762 (b : Nat) : Nat :=
  sumNat (fun j => (specialized762 (20*b+j) - if 762 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_762 (b : Nat) : alphaPart 762 b = alphaSpecial762 b := by
  unfold alphaPart alphaSpecial762
  simp only [specialized_correct_762]

theorem alpha_part_762_0 : alphaPart 762 0 = 5788465364593532756640315 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_1 : alphaPart 762 1 = 4862985642777786826624705 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_2 : alphaPart 762 2 = 6293845369196560957934462 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_3 : alphaPart 762 3 = 4023807938144920965481661 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_4 : alphaPart 762 4 = 6088447870068178133018292 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_5 : alphaPart 762 5 = 3870264832503784878348096 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_6 : alphaPart 762 6 = 4693801981214924505601138 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_7 : alphaPart 762 7 = 4924115217154676128070830 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_8 : alphaPart 762 8 = 5214348670998652428738486 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_9 : alphaPart 762 9 = 6035623727058115418253819 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_10 : alphaPart 762 10 = 5643473320003308523649450 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_11 : alphaPart 762 11 = 5574974715136388139799267 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_12 : alphaPart 762 12 = 5015885677681765927690959 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_13 : alphaPart 762 13 = 6969674432969354753771815 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_14 : alphaPart 762 14 = 6325374200187500161339292 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_15 : alphaPart 762 15 = 6200059174749136967918256 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_16 : alphaPart 762 16 = 4368712308843816644716507 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_17 : alphaPart 762 17 = 5961084360731160982611699 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_18 : alphaPart 762 18 = 5283758492145646912912276 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_19 : alphaPart 762 19 = 4667714243007440505878735 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_20 : alphaPart 762 20 = 5325763228492691602179838 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_21 : alphaPart 762 21 = 4750858815877229796075969 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_22 : alphaPart 762 22 = 6581142929502572279810357 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_23 : alphaPart 762 23 = 4613334243958867290450745 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_24 : alphaPart 762 24 = 5802007575677259878427014 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_25 : alphaPart 762 25 = 4749425039389037064071351 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_26 : alphaPart 762 26 = 4785624362346900741242720 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_27 : alphaPart 762 27 = 5023966401692600133091637 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_28 : alphaPart 762 28 = 4534932793230798640288905 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_29 : alphaPart 762 29 = 4605817768960352161350095 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_30 : alphaPart 762 30 = 4477437513407804476513663 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_31 : alphaPart 762 31 = 6018959693119041019430701 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_32 : alphaPart 762 32 = 5229251844331043073516247 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_33 : alphaPart 762 33 = 5383860375712270285094326 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_34 : alphaPart 762 34 = 4610394289440360932214985 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_35 : alphaPart 762 35 = 5072984678046678427300630 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_36 : alphaPart 762 36 = 4274357617211038877663151 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_37 : alphaPart 762 37 = 4365206277157417964047912 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_38 : alphaPart 762 38 = 4471913025024074258239726 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_39 : alphaPart 762 39 = 6248987151580780447867550 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_40 : alphaPart 762 40 = 7583148583543732022388039 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_41 : alphaPart 762 41 = 5315909362600011186849378 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_42 : alphaPart 762 42 = 6323670721520298421968152 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_43 : alphaPart 762 43 = 3728963743572404653531945 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_44 : alphaPart 762 44 = 6058124167658290767145298 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_45 : alphaPart 762 45 = 7741536294677364528796394 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_46 : alphaPart 762 46 = 6082668101372357247070779 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_47 : alphaPart 762 47 = 4538113830216290734376326 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_48 : alphaPart 762 48 = 5621344025507706185325154 := by
  rw [alpha_special_eq_762]
  decide +kernel
theorem alpha_part_762_49 : alphaPart 762 49 = 4912887080459326754248437 := by
  rw [alpha_special_eq_762]
  decide +kernel

def alphaValues762 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5788465364593532756640315 else (if b < 2 then 4862985642777786826624705 else 6293845369196560957934462)) else (if b < 4 then 4023807938144920965481661 else (if b < 5 then 6088447870068178133018292 else 3870264832503784878348096))) else (if b < 9 then (if b < 7 then 4693801981214924505601138 else (if b < 8 then 4924115217154676128070830 else 5214348670998652428738486)) else (if b < 10 then 6035623727058115418253819 else (if b < 11 then 5643473320003308523649450 else 5574974715136388139799267)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5015885677681765927690959 else (if b < 14 then 6969674432969354753771815 else 6325374200187500161339292)) else (if b < 16 then 6200059174749136967918256 else (if b < 17 then 4368712308843816644716507 else 5961084360731160982611699))) else (if b < 21 then (if b < 19 then 5283758492145646912912276 else (if b < 20 then 4667714243007440505878735 else 5325763228492691602179838)) else (if b < 23 then (if b < 22 then 4750858815877229796075969 else 6581142929502572279810357) else (if b < 24 then 4613334243958867290450745 else 5802007575677259878427014))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4749425039389037064071351 else (if b < 27 then 4785624362346900741242720 else 5023966401692600133091637)) else (if b < 29 then 4534932793230798640288905 else (if b < 30 then 4605817768960352161350095 else 4477437513407804476513663))) else (if b < 34 then (if b < 32 then 6018959693119041019430701 else (if b < 33 then 5229251844331043073516247 else 5383860375712270285094326)) else (if b < 35 then 4610394289440360932214985 else (if b < 36 then 5072984678046678427300630 else 4274357617211038877663151)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4365206277157417964047912 else (if b < 39 then 4471913025024074258239726 else 6248987151580780447867550)) else (if b < 41 then 7583148583543732022388039 else (if b < 42 then 5315909362600011186849378 else 6323670721520298421968152))) else (if b < 46 then (if b < 44 then 3728963743572404653531945 else (if b < 45 then 6058124167658290767145298 else 7741536294677364528796394)) else (if b < 48 then (if b < 47 then 6082668101372357247070779 else 4538113830216290734376326) else (if b < 49 then 5621344025507706185325154 else 4912887080459326754248437))))))

theorem alpha_row_762 : alphaRow 762 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 762 380000000000000000000000000 alphaValues762
  · intro b
    fin_cases b
    · exact alpha_part_762_0
    · exact alpha_part_762_1
    · exact alpha_part_762_2
    · exact alpha_part_762_3
    · exact alpha_part_762_4
    · exact alpha_part_762_5
    · exact alpha_part_762_6
    · exact alpha_part_762_7
    · exact alpha_part_762_8
    · exact alpha_part_762_9
    · exact alpha_part_762_10
    · exact alpha_part_762_11
    · exact alpha_part_762_12
    · exact alpha_part_762_13
    · exact alpha_part_762_14
    · exact alpha_part_762_15
    · exact alpha_part_762_16
    · exact alpha_part_762_17
    · exact alpha_part_762_18
    · exact alpha_part_762_19
    · exact alpha_part_762_20
    · exact alpha_part_762_21
    · exact alpha_part_762_22
    · exact alpha_part_762_23
    · exact alpha_part_762_24
    · exact alpha_part_762_25
    · exact alpha_part_762_26
    · exact alpha_part_762_27
    · exact alpha_part_762_28
    · exact alpha_part_762_29
    · exact alpha_part_762_30
    · exact alpha_part_762_31
    · exact alpha_part_762_32
    · exact alpha_part_762_33
    · exact alpha_part_762_34
    · exact alpha_part_762_35
    · exact alpha_part_762_36
    · exact alpha_part_762_37
    · exact alpha_part_762_38
    · exact alpha_part_762_39
    · exact alpha_part_762_40
    · exact alpha_part_762_41
    · exact alpha_part_762_42
    · exact alpha_part_762_43
    · exact alpha_part_762_44
    · exact alpha_part_762_45
    · exact alpha_part_762_46
    · exact alpha_part_762_47
    · exact alpha_part_762_48
    · exact alpha_part_762_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
