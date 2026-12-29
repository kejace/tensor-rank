module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized717 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1297560019348962702155704 * (r7 col / rDen col % 65536) + 1292439078789121959141064 * (r491 col / rDen col % 65536) + 1340131824096675042316540 * (r987 col / rDen col % 65536))) + (1220062219882659950684822 * (r17 col / rDen col % 65536) + 1194751977319509703874028 * (r501 col / rDen col % 65536) + 1192625449618627123809474 * (r997 col / rDen col % 65536))) + (1195909753582948299478111 * (r27 col / rDen col % 65536) + 1130191453979620930364996 * (r511 col / rDen col % 65536) + 1234101961522844757647164 * (r1007 col / rDen col % 65536))) + (1203673978923574771880412 * (r37 col / rDen col % 65536) + 1213541093951849617609424 * (r521 col / rDen col % 65536) + 1165938362356579485847404 * (r1017 col / rDen col % 65536))) + (1332081942474181996088652 * (r47 col / rDen col % 65536) + 1135550484594492850086380 * (r531 col / rDen col % 65536) + 1065896724037740006584745 * (r1027 col / rDen col % 65536))) + (1264409477683584309713812 * (r57 col / rDen col % 65536) + 1159191287117446967569516 * (r541 col / rDen col % 65536) + 1117853768177660110478311 * (r1037 col / rDen col % 65536))) + (1237736202123097582220976 * (r67 col / rDen col % 65536) + 1026280952735723048860651 * (r551 col / rDen col % 65536) + 1180630516441819610458384 * (r1047 col / rDen col % 65536))) + (1037328303058002928751356 * (r77 col / rDen col % 65536) + 1239997225975091858573646 * (r561 col / rDen col % 65536) + 1167715347229497476150152 * (r1057 col / rDen col % 65536))) + (1175168316239472795773631 * (r87 col / rDen col % 65536) + 1242189076130440199938736 * (r571 col / rDen col % 65536) + 1077920756484856586002128 * (r1067 col / rDen col % 65536))) + (1221711442571997967690579 * (r97 col / rDen col % 65536) + 1209126526366715578138834 * (r581 col / rDen col % 65536) + 1217485750460006156464390 * (r1077 col / rDen col % 65536))) + (1200026435072742398241922 * (r107 col / rDen col % 65536) + 1215267227397329429760385 * (r591 col / rDen col % 65536) + 1207521926627755973256850 * (r1087 col / rDen col % 65536))) + (1094761697042249810697638 * (r117 col / rDen col % 65536) + 1240450781630751160061678 * (r601 col / rDen col % 65536) + 1200765594309208247835092 * (r1097 col / rDen col % 65536))) + (1264721584490054278262140 * (r127 col / rDen col % 65536) + 1207213095549207447518584 * (r611 col / rDen col % 65536) + 1207781479778061980837554 * (r1107 col / rDen col % 65536))) + (1203740200840134466934036 * (r137 col / rDen col % 65536) + 1183527277784534643078258 * (r621 col / rDen col % 65536) + 1230073131903522875117946 * (r1117 col / rDen col % 65536))) + (1482780037413279261371707 * (r147 col / rDen col % 65536) + 1659328488218396247939281 * (r631 col / rDen col % 65536) + 1660027958916636752652331 * (r1127 col / rDen col % 65536))) + (1197741467384631016169587 * (r157 col / rDen col % 65536) + 1201365439846407767474370 * (r641 col / rDen col % 65536) + 1216587318762921572957590 * (r1137 col / rDen col % 65536))) + (1277962648982555905918944 * (r167 col / rDen col % 65536) + 1157053821554918487259232 * (r651 col / rDen col % 65536) + 1168059945864855939136629 * (r1147 col / rDen col % 65536))) + (1215473091372517860576793 * (r177 col / rDen col % 65536) + 1214280284422212001869244 * (r661 col / rDen col % 65536) + 1211362385798245721199132 * (r1157 col / rDen col % 65536))) + (1189384892998244290161886 * (r187 col / rDen col % 65536) + 1442205270055540227179902 * (r671 col / rDen col % 65536) + 1199554419444180814606441 * (r1167 col / rDen col % 65536))) + (1251928453130997406843368 * (r197 col / rDen col % 65536) + 1058817586521273482434192 * (r681 col / rDen col % 65536) + 1163149955210916846996904 * (r1177 col / rDen col % 65536))) + (1217788628340871997164020 * (r207 col / rDen col % 65536) + 1202786473871180836525172 * (r691 col / rDen col % 65536) + 1206900265628663316644817 * (r1187 col / rDen col % 65536))) + (1488480112695750430216692 * (r217 col / rDen col % 65536) + 1121276342235415342738928 * (r701 col / rDen col % 65536) + 1128794133585834871959948 * (r1197 col / rDen col % 65536))) + (1223220924511079460111496 * (r227 col / rDen col % 65536) + 1181816236243188220619616 * (r711 col / rDen col % 65536) + 1099436212922649236796976 * (r1207 col / rDen col % 65536))) + (1375794315460511726335996 * (r237 col / rDen col % 65536) + 755326342155719871957067 * (r721 col / rDen col % 65536) + 975233245957809279603796 * (r1217 col / rDen col % 65536))) + (1401129301075322958575725 * (r247 col / rDen col % 65536) + 1375328270926524551453933 * (r731 col / rDen col % 65536) + 1347637189132853024479609 * (r1227 col / rDen col % 65536))) + (1244266543058099127113615 * (r257 col / rDen col % 65536) + 1218804559614748205576344 * (r741 col / rDen col % 65536) + 1275428257768797158459944 * (r1237 col / rDen col % 65536))) + (1287349706555656839643648 * (r267 col / rDen col % 65536) + 1218502342786432054535680 * (r751 col / rDen col % 65536) + 1252824144748562897638123 * (r1247 col / rDen col % 65536))) + (1148625548606292722395123 * (r277 col / rDen col % 65536) + 1178356118604950046586309 * (r761 col / rDen col % 65536) + 1231077574384878822354847 * (r1257 col / rDen col % 65536))) + (1213584677261365535832963 * (r287 col / rDen col % 65536) + 1210429577626214106894937 * (r771 col / rDen col % 65536) + 1214743780891036549528579 * (r1267 col / rDen col % 65536))) + (1234489182830683459589616 * (r297 col / rDen col % 65536) + 1257525697648304931911680 * (r781 col / rDen col % 65536) + 1222388126968094415855616 * (r1277 col / rDen col % 65536))) + (1226705705865163620206886 * (r307 col / rDen col % 65536) + 1148946894545419356960816 * (r791 col / rDen col % 65536) + 1172952992531143750536776 * (r1287 col / rDen col % 65536))) + (1201891617782217280405084 * (r317 col / rDen col % 65536) + 1214565420294518278352818 * (r801 col / rDen col % 65536) + 1056121517905015173197422 * (r1297 col / rDen col % 65536))) + (1263583294196365950961151 * (r327 col / rDen col % 65536) + 1144893621147814580974601 * (r811 col / rDen col % 65536) + 1035236793880048679240879 * (r1307 col / rDen col % 65536))) + (1192629232728837288515526 * (r337 col / rDen col % 65536) + 1258015384908026198833558 * (r821 col / rDen col % 65536) + 1187467744519665721857001 * (r1317 col / rDen col % 65536))) + (1205624951738329020604188 * (r347 col / rDen col % 65536) + 1212545144458053204715440 * (r831 col / rDen col % 65536) + 1175204786620053488945984 * (r1327 col / rDen col % 65536))) + (1264327137837912003077184 * (r357 col / rDen col % 65536) + 1175605025164145254075008 * (r841 col / rDen col % 65536) + 1173245893268724481933472 * (r1337 col / rDen col % 65536))) + (1403391750978569457283404 * (r367 col / rDen col % 65536) + 1277399076055400650661946 * (r851 col / rDen col % 65536) + 1248965749849289893989086 * (r1347 col / rDen col % 65536))) + (1191218070547751558184184 * (r377 col / rDen col % 65536) + 1375243676460499223035444 * (r861 col / rDen col % 65536) + 1198334883972220757080672 * (r1357 col / rDen col % 65536))) + (1276878184065956790782451 * (r387 col / rDen col % 65536) + 1150501538950229304083576 * (r871 col / rDen col % 65536) + 1151770046433892491835560 * (r1367 col / rDen col % 65536))) + (1135636395175409068682113 * (r397 col / rDen col % 65536) + 1246277980453982860680790 * (r881 col / rDen col % 65536) + 1190807605676975725080534 * (r1377 col / rDen col % 65536))) + (1218758354232383274929756 * (r407 col / rDen col % 65536) + 1281010050840165480728704 * (r891 col / rDen col % 65536) + 1245693020715107066266336 * (r1387 col / rDen col % 65536))) + (1165452081760989326834626 * (r417 col / rDen col % 65536) + 1086742823656437052731851 * (r901 col / rDen col % 65536) + 1372271147334887586244582 * (r1397 col / rDen col % 65536))) + (1479529895847683195906652 * (r427 col / rDen col % 65536) + 1262463727342494001281124 * (r911 col / rDen col % 65536) + 1254277029160054494256639 * (r1407 col / rDen col % 65536))) + (1235002746873811751176551 * (r437 col / rDen col % 65536) + 1243673949796978641832485 * (r921 col / rDen col % 65536) + 1281724141313289467669051 * (r1417 col / rDen col % 65536))) + (1308016912204607191302307 * (r447 col / rDen col % 65536) + 1115403065804931984631759 * (r931 col / rDen col % 65536) + 1025239702211686765120909 * (r1427 col / rDen col % 65536))) + (1105619143721628758403906 * (r457 col / rDen col % 65536) + 1206672988506423979154946 * (r941 col / rDen col % 65536) + 1214146377069144833082500 * (r1437 col / rDen col % 65536))) + (1303233040057008466796297 * (r467 col / rDen col % 65536) + 1224388731832334307456314 * (r951 col / rDen col % 65536) + 1262983379457128157029594 * (r1447 col / rDen col % 65536))) + (1178719977416726818325682 * (r477 col / rDen col % 65536) + 1269795008144292057080522 * (r961 col / rDen col % 65536) + 1193300976054002273709837 * (r1457 col / rDen col % 65536))) + (1193530253111706958947291 * (r487 col / rDen col % 65536) + 1301935978468684282297036 * (r971 col / rDen col % 65536) + 1195457080797987895031620 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 179102488707440785870806884 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_717 (col : Nat) : specialized717 col = jrNat 717 col := by
  rfl

def alphaSpecial717 (b : Nat) : Nat :=
  sumNat (fun j => (specialized717 (20*b+j) - if 717 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_717 (b : Nat) : alphaPart 717 b = alphaSpecial717 b := by
  unfold alphaPart alphaSpecial717
  simp only [specialized_correct_717]

theorem alpha_part_717_0 : alphaPart 717 0 = 6346457663566289542217138 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_1 : alphaPart 717 1 = 6645479783442474137950000 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_2 : alphaPart 717 2 = 7659250920904886463654005 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_3 : alphaPart 717 3 = 7203325748838998728919270 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_4 : alphaPart 717 4 = 8763532648275428589202811 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_5 : alphaPart 717 5 = 4230139702420056378258105 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_6 : alphaPart 717 6 = 5880532077118896482873600 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_7 : alphaPart 717 7 = 5039827816604629395069789 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_8 : alphaPart 717 8 = 6414933336246759323356658 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_9 : alphaPart 717 9 = 5226390678475047948743216 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_10 : alphaPart 717 10 = 4418254230452028322199747 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_11 : alphaPart 717 11 = 5222817388702224222076581 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_12 : alphaPart 717 12 = 8720010520997146744516459 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_13 : alphaPart 717 13 = 5485600783670454441193404 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_14 : alphaPart 717 14 = 4155226547746333518212050 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_15 : alphaPart 717 15 = 7634962615888880393333248 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_16 : alphaPart 717 16 = 6802257223836083781439652 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_17 : alphaPart 717 17 = 4983253312604940539267577 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_18 : alphaPart 717 18 = 5600036679219733326293233 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_19 : alphaPart 717 19 = 5842953888355293713834153 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_20 : alphaPart 717 20 = 5178516323030017435090773 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_21 : alphaPart 717 21 = 5815770629755808422459664 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_22 : alphaPart 717 22 = 4680325767334012756269466 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_23 : alphaPart 717 23 = 4468221383890337331408534 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_24 : alphaPart 717 24 = 5093986158182058751721401 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_25 : alphaPart 717 25 = 7024131811126774343451074 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_26 : alphaPart 717 26 = 7296424244205628399330015 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_27 : alphaPart 717 27 = 6228143640530056522831217 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_28 : alphaPart 717 28 = 5662041041626197683322685 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_29 : alphaPart 717 29 = 4452508382806227179922630 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_30 : alphaPart 717 30 = 6107555821830677267958818 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_31 : alphaPart 717 31 = 7328351008965345537352356 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_32 : alphaPart 717 32 = 8466426070280521028453184 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_33 : alphaPart 717 33 = 6331403087826334235815284 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_34 : alphaPart 717 34 = 5203013900077019863172334 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_35 : alphaPart 717 35 = 7571770536405723026475896 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_36 : alphaPart 717 36 = 6134588454908319354337751 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_37 : alphaPart 717 37 = 5425295056470971251659637 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_38 : alphaPart 717 38 = 5861414556114129725694545 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_39 : alphaPart 717 39 = 5388617816061736015488025 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_40 : alphaPart 717 40 = 6782024636727885060260874 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_41 : alphaPart 717 41 = 6943216664622376313863291 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_42 : alphaPart 717 42 = 6647383598070884344205980 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_43 : alphaPart 717 43 = 6102397793688026014469209 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_44 : alphaPart 717 44 = 5816128302130135134582956 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_45 : alphaPart 717 45 = 5624245528267871555184980 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_46 : alphaPart 717 46 = 7870387355529192845405812 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_47 : alphaPart 717 47 = 4370335119875249765117069 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_48 : alphaPart 717 48 = 6180135909233508411169289 := by
  rw [alpha_special_eq_717]
  decide +kernel
theorem alpha_part_717_49 : alphaPart 717 49 = 5674582618373105739900315 := by
  rw [alpha_special_eq_717]
  decide +kernel

def alphaValues717 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6346457663566289542217138 else (if b < 2 then 6645479783442474137950000 else 7659250920904886463654005)) else (if b < 4 then 7203325748838998728919270 else (if b < 5 then 8763532648275428589202811 else 4230139702420056378258105))) else (if b < 9 then (if b < 7 then 5880532077118896482873600 else (if b < 8 then 5039827816604629395069789 else 6414933336246759323356658)) else (if b < 10 then 5226390678475047948743216 else (if b < 11 then 4418254230452028322199747 else 5222817388702224222076581)))) else (if b < 18 then (if b < 15 then (if b < 13 then 8720010520997146744516459 else (if b < 14 then 5485600783670454441193404 else 4155226547746333518212050)) else (if b < 16 then 7634962615888880393333248 else (if b < 17 then 6802257223836083781439652 else 4983253312604940539267577))) else (if b < 21 then (if b < 19 then 5600036679219733326293233 else (if b < 20 then 5842953888355293713834153 else 5178516323030017435090773)) else (if b < 23 then (if b < 22 then 5815770629755808422459664 else 4680325767334012756269466) else (if b < 24 then 4468221383890337331408534 else 5093986158182058751721401))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7024131811126774343451074 else (if b < 27 then 7296424244205628399330015 else 6228143640530056522831217)) else (if b < 29 then 5662041041626197683322685 else (if b < 30 then 4452508382806227179922630 else 6107555821830677267958818))) else (if b < 34 then (if b < 32 then 7328351008965345537352356 else (if b < 33 then 8466426070280521028453184 else 6331403087826334235815284)) else (if b < 35 then 5203013900077019863172334 else (if b < 36 then 7571770536405723026475896 else 6134588454908319354337751)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5425295056470971251659637 else (if b < 39 then 5861414556114129725694545 else 5388617816061736015488025)) else (if b < 41 then 6782024636727885060260874 else (if b < 42 then 6943216664622376313863291 else 6647383598070884344205980))) else (if b < 46 then (if b < 44 then 6102397793688026014469209 else (if b < 45 then 5816128302130135134582956 else 5624245528267871555184980)) else (if b < 48 then (if b < 47 then 7870387355529192845405812 else 4370335119875249765117069) else (if b < 49 then 6180135909233508411169289 else 5674582618373105739900315))))))

theorem alpha_row_717 : alphaRow 717 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 717 380000000000000000000000000 alphaValues717
  · intro b
    fin_cases b
    · exact alpha_part_717_0
    · exact alpha_part_717_1
    · exact alpha_part_717_2
    · exact alpha_part_717_3
    · exact alpha_part_717_4
    · exact alpha_part_717_5
    · exact alpha_part_717_6
    · exact alpha_part_717_7
    · exact alpha_part_717_8
    · exact alpha_part_717_9
    · exact alpha_part_717_10
    · exact alpha_part_717_11
    · exact alpha_part_717_12
    · exact alpha_part_717_13
    · exact alpha_part_717_14
    · exact alpha_part_717_15
    · exact alpha_part_717_16
    · exact alpha_part_717_17
    · exact alpha_part_717_18
    · exact alpha_part_717_19
    · exact alpha_part_717_20
    · exact alpha_part_717_21
    · exact alpha_part_717_22
    · exact alpha_part_717_23
    · exact alpha_part_717_24
    · exact alpha_part_717_25
    · exact alpha_part_717_26
    · exact alpha_part_717_27
    · exact alpha_part_717_28
    · exact alpha_part_717_29
    · exact alpha_part_717_30
    · exact alpha_part_717_31
    · exact alpha_part_717_32
    · exact alpha_part_717_33
    · exact alpha_part_717_34
    · exact alpha_part_717_35
    · exact alpha_part_717_36
    · exact alpha_part_717_37
    · exact alpha_part_717_38
    · exact alpha_part_717_39
    · exact alpha_part_717_40
    · exact alpha_part_717_41
    · exact alpha_part_717_42
    · exact alpha_part_717_43
    · exact alpha_part_717_44
    · exact alpha_part_717_45
    · exact alpha_part_717_46
    · exact alpha_part_717_47
    · exact alpha_part_717_48
    · exact alpha_part_717_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
