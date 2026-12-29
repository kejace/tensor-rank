module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized17 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1297560019348962702155704 * (r0 col / rDen col % 65536) + 1144956968264942947268584 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r987 col / rDen col % 65536))) + (1220062219882659950684822 * (r10 col / rDen col % 65536) + 1232642298176386367831936 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r997 col / rDen col % 65536))) + (1195909753582948299478111 * (r20 col / rDen col % 65536) + 1235420858501757067668056 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1007 col / rDen col % 65536))) + (1203673978923574771880412 * (r30 col / rDen col % 65536) + 1222104572696917066029112 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1017 col / rDen col % 65536))) + (1332081942474181996088652 * (r40 col / rDen col % 65536) + 1273665824775965780585856 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1027 col / rDen col % 65536))) + (1264409477683584309713812 * (r50 col / rDen col % 65536) + 1263610346058345987950692 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1037 col / rDen col % 65536))) + (1237736202123097582220976 * (r60 col / rDen col % 65536) + 1341348208727040008051151 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1047 col / rDen col % 65536))) + (1037328303058002928751356 * (r70 col / rDen col % 65536) + 1105741909763017234051936 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1057 col / rDen col % 65536))) + (1175168316239472795773631 * (r80 col / rDen col % 65536) + 1178832838275303522585106 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1067 col / rDen col % 65536))) + (1221711442571997967690579 * (r90 col / rDen col % 65536) + 1200716071509131703282504 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1077 col / rDen col % 65536))) + (1200026435072742398241922 * (r100 col / rDen col % 65536) + 1189625343557649816984898 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1087 col / rDen col % 65536))) + (1094761697042249810697638 * (r110 col / rDen col % 65536) + 1087039019374961517931585 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1097 col / rDen col % 65536))) + (1264721584490054278262140 * (r120 col / rDen col % 65536) + 1076444133723026634506980 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1107 col / rDen col % 65536))) + (1203740200840134466934036 * (r130 col / rDen col % 65536) + 1232478797956443359820920 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1117 col / rDen col % 65536))) + (1482780037413279261371707 * (r140 col / rDen col % 65536) + 1209202528372719114431278 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1127 col / rDen col % 65536))) + (1197741467384631016169587 * (r150 col / rDen col % 65536) + 1224801743726819275476696 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1137 col / rDen col % 65536))) + (1277962648982555905918944 * (r160 col / rDen col % 65536) + 1146684550773347556237056 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1147 col / rDen col % 65536))) + (1215473091372517860576793 * (r170 col / rDen col % 65536) + 1271857424490166789644160 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1157 col / rDen col % 65536))) + (1189384892998244290161886 * (r180 col / rDen col % 65536) + 1599880781034056611782364 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1167 col / rDen col % 65536))) + (1251928453130997406843368 * (r190 col / rDen col % 65536) + 1203625120976408371702024 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1177 col / rDen col % 65536))) + (1217788628340871997164020 * (r200 col / rDen col % 65536) + 1290643544524235716298092 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1187 col / rDen col % 65536))) + (1488480112695750430216692 * (r210 col / rDen col % 65536) + 1091884548088884090486696 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1197 col / rDen col % 65536))) + (1223220924511079460111496 * (r220 col / rDen col % 65536) + 1183911021321918943782164 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1207 col / rDen col % 65536))) + (1375794315460511726335996 * (r230 col / rDen col % 65536) + 1161550550590276865374546 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1217 col / rDen col % 65536))) + (1401129301075322958575725 * (r240 col / rDen col % 65536) + 1306117495675773322132752 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1227 col / rDen col % 65536))) + (1244266543058099127113615 * (r250 col / rDen col % 65536) + 1186542975506337424700629 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1237 col / rDen col % 65536))) + (1287349706555656839643648 * (r260 col / rDen col % 65536) + 1183595439606355160817664 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1247 col / rDen col % 65536))) + (1148625548606292722395123 * (r270 col / rDen col % 65536) + 1219315805083177011075526 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1257 col / rDen col % 65536))) + (1213584677261365535832963 * (r280 col / rDen col % 65536) + 1210160625140238391571613 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1267 col / rDen col % 65536))) + (1234489182830683459589616 * (r290 col / rDen col % 65536) + 1098981859450995640852238 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1277 col / rDen col % 65536))) + (1226705705865163620206886 * (r300 col / rDen col % 65536) + 1230881306951700664296734 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1287 col / rDen col % 65536))) + (1201891617782217280405084 * (r310 col / rDen col % 65536) + 1203777359270289720880858 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1297 col / rDen col % 65536))) + (1263583294196365950961151 * (r320 col / rDen col % 65536) + 1145445260418568469538426 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1307 col / rDen col % 65536))) + (1192629232728837288515526 * (r330 col / rDen col % 65536) + 1312938368875440236027004 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1317 col / rDen col % 65536))) + (1205624951738329020604188 * (r340 col / rDen col % 65536) + 1208603336045548073838453 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1327 col / rDen col % 65536))) + (1264327137837912003077184 * (r350 col / rDen col % 65536) + 1183917981483415289433824 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1337 col / rDen col % 65536))) + (1403391750978569457283404 * (r360 col / rDen col % 65536) + 1094936770380000485940102 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1347 col / rDen col % 65536))) + (1191218070547751558184184 * (r370 col / rDen col % 65536) + 1524550113614098389119701 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1357 col / rDen col % 65536))) + (1276878184065956790782451 * (r380 col / rDen col % 65536) + 1180118439357155173539251 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1367 col / rDen col % 65536))) + (1135636395175409068682113 * (r390 col / rDen col % 65536) + 1287523344608126382460504 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1377 col / rDen col % 65536))) + (1218758354232383274929756 * (r400 col / rDen col % 65536) + 1180461225450483327221684 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1387 col / rDen col % 65536))) + (1165452081760989326834626 * (r410 col / rDen col % 65536) + 1183519023894443957001676 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1397 col / rDen col % 65536))) + (1479529895847683195906652 * (r420 col / rDen col % 65536) + 989694464022463018846120 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1407 col / rDen col % 65536))) + (1235002746873811751176551 * (r430 col / rDen col % 65536) + 1197744975149425123199406 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1417 col / rDen col % 65536))) + (1308016912204607191302307 * (r440 col / rDen col % 65536) + 1259756160852185756100733 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1427 col / rDen col % 65536))) + (1105619143721628758403906 * (r450 col / rDen col % 65536) + 1294349492612433647000636 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1437 col / rDen col % 65536))) + (1303233040057008466796297 * (r460 col / rDen col % 65536) + 1300815618982978962115796 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1447 col / rDen col % 65536))) + (1178719977416726818325682 * (r470 col / rDen col % 65536) + 1098278904513333649544318 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1457 col / rDen col % 65536))) + (1193530253111706958947291 * (r480 col / rDen col % 65536) + 1126983485038853108997551 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178792905587232008327665901 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_17 (col : Nat) : specialized17 col = jrNat 17 col := by
  rfl

def alphaSpecial17 (b : Nat) : Nat :=
  sumNat (fun j => (specialized17 (20*b+j) - if 17 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_17 (b : Nat) : alphaPart 17 b = alphaSpecial17 b := by
  unfold alphaPart alphaSpecial17
  simp only [specialized_correct_17]

theorem alpha_part_17_0 : alphaPart 17 0 = 5327562289593592787526528 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_1 : alphaPart 17 1 = 6633927918075481633191552 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_2 : alphaPart 17 2 = 5588615303521925073520355 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_3 : alphaPart 17 3 = 5517027356954692885264484 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_4 : alphaPart 17 4 = 5200184406199892270343565 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_5 : alphaPart 17 5 = 6613611061760210608271179 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_6 : alphaPart 17 6 = 5240400356658508179378429 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_7 : alphaPart 17 7 = 6367855530972977932829899 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_8 : alphaPart 17 8 = 5832659434753816542406522 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_9 : alphaPart 17 9 = 6289624281320017264446705 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_10 : alphaPart 17 10 = 6094063197794810852289692 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_11 : alphaPart 17 11 = 7253203278454306559442818 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_12 : alphaPart 17 12 = 5695066709945849525031062 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_13 : alphaPart 17 13 = 5805159829238466107424599 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_14 : alphaPart 17 14 = 4786006918484284684876892 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_15 : alphaPart 17 15 = 5464682651189699504702980 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_16 : alphaPart 17 16 = 5520064550313978373400740 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_17 : alphaPart 17 17 = 6506733567552686455033993 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_18 : alphaPart 17 18 = 5094689868517517868510176 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_19 : alphaPart 17 19 = 5518914835019355356853342 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_20 : alphaPart 17 20 = 6640335164003206425751755 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_21 : alphaPart 17 21 = 6781792443917512565074932 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_22 : alphaPart 17 22 = 6480832707879962407144583 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_23 : alphaPart 17 23 = 4370983510263148140131319 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_24 : alphaPart 17 24 = 6737940650874431912755468 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_25 : alphaPart 17 25 = 4879837426614595635714191 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_26 : alphaPart 17 26 = 6305874195736643307723124 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_27 : alphaPart 17 27 = 6303776344600842427097904 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_28 : alphaPart 17 28 = 6336199718940699961673554 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_29 : alphaPart 17 29 = 3399680846980498696824694 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_30 : alphaPart 17 30 = 4311821961933129173084609 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_31 : alphaPart 17 31 = 5840891060399404489446814 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_32 : alphaPart 17 32 = 5526277826245970206617241 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_33 : alphaPart 17 33 = 5356718697147153759005207 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_34 : alphaPart 17 34 = 6160293062891272034694870 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_35 : alphaPart 17 35 = 5242453780582951248835298 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_36 : alphaPart 17 36 = 3971089194469219966525309 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_37 : alphaPart 17 37 = 7027442849418493388984286 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_38 : alphaPart 17 38 = 6123888106146238831746538 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_39 : alphaPart 17 39 = 7016557085495900496395605 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_40 : alphaPart 17 40 = 5679807451955695503011099 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_41 : alphaPart 17 41 = 3484273611021064449960911 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_42 : alphaPart 17 42 = 4609394261975498551454659 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_43 : alphaPart 17 43 = 5793849244144527871266422 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_44 : alphaPart 17 44 = 6349788537014106925618486 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_45 : alphaPart 17 45 = 5380156342360790783301339 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_46 : alphaPart 17 46 = 6526239297909994424019703 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_47 : alphaPart 17 47 = 4711554449444004735429174 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_48 : alphaPart 17 48 = 6128056296538178236987848 := by
  rw [alpha_special_eq_17]
  decide +kernel
theorem alpha_part_17_49 : alphaPart 17 49 = 5095142407841458134311945 := by
  rw [alpha_special_eq_17]
  decide +kernel

def alphaValues17 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5327562289593592787526528 else (if b < 2 then 6633927918075481633191552 else 5588615303521925073520355)) else (if b < 4 then 5517027356954692885264484 else (if b < 5 then 5200184406199892270343565 else 6613611061760210608271179))) else (if b < 9 then (if b < 7 then 5240400356658508179378429 else (if b < 8 then 6367855530972977932829899 else 5832659434753816542406522)) else (if b < 10 then 6289624281320017264446705 else (if b < 11 then 6094063197794810852289692 else 7253203278454306559442818)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5695066709945849525031062 else (if b < 14 then 5805159829238466107424599 else 4786006918484284684876892)) else (if b < 16 then 5464682651189699504702980 else (if b < 17 then 5520064550313978373400740 else 6506733567552686455033993))) else (if b < 21 then (if b < 19 then 5094689868517517868510176 else (if b < 20 then 5518914835019355356853342 else 6640335164003206425751755)) else (if b < 23 then (if b < 22 then 6781792443917512565074932 else 6480832707879962407144583) else (if b < 24 then 4370983510263148140131319 else 6737940650874431912755468))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4879837426614595635714191 else (if b < 27 then 6305874195736643307723124 else 6303776344600842427097904)) else (if b < 29 then 6336199718940699961673554 else (if b < 30 then 3399680846980498696824694 else 4311821961933129173084609))) else (if b < 34 then (if b < 32 then 5840891060399404489446814 else (if b < 33 then 5526277826245970206617241 else 5356718697147153759005207)) else (if b < 35 then 6160293062891272034694870 else (if b < 36 then 5242453780582951248835298 else 3971089194469219966525309)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7027442849418493388984286 else (if b < 39 then 6123888106146238831746538 else 7016557085495900496395605)) else (if b < 41 then 5679807451955695503011099 else (if b < 42 then 3484273611021064449960911 else 4609394261975498551454659))) else (if b < 46 then (if b < 44 then 5793849244144527871266422 else (if b < 45 then 6349788537014106925618486 else 5380156342360790783301339)) else (if b < 48 then (if b < 47 then 6526239297909994424019703 else 4711554449444004735429174) else (if b < 49 then 6128056296538178236987848 else 5095142407841458134311945))))))

theorem alpha_row_17 : alphaRow 17 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 17 380000000000000000000000000 alphaValues17
  · intro b
    fin_cases b
    · exact alpha_part_17_0
    · exact alpha_part_17_1
    · exact alpha_part_17_2
    · exact alpha_part_17_3
    · exact alpha_part_17_4
    · exact alpha_part_17_5
    · exact alpha_part_17_6
    · exact alpha_part_17_7
    · exact alpha_part_17_8
    · exact alpha_part_17_9
    · exact alpha_part_17_10
    · exact alpha_part_17_11
    · exact alpha_part_17_12
    · exact alpha_part_17_13
    · exact alpha_part_17_14
    · exact alpha_part_17_15
    · exact alpha_part_17_16
    · exact alpha_part_17_17
    · exact alpha_part_17_18
    · exact alpha_part_17_19
    · exact alpha_part_17_20
    · exact alpha_part_17_21
    · exact alpha_part_17_22
    · exact alpha_part_17_23
    · exact alpha_part_17_24
    · exact alpha_part_17_25
    · exact alpha_part_17_26
    · exact alpha_part_17_27
    · exact alpha_part_17_28
    · exact alpha_part_17_29
    · exact alpha_part_17_30
    · exact alpha_part_17_31
    · exact alpha_part_17_32
    · exact alpha_part_17_33
    · exact alpha_part_17_34
    · exact alpha_part_17_35
    · exact alpha_part_17_36
    · exact alpha_part_17_37
    · exact alpha_part_17_38
    · exact alpha_part_17_39
    · exact alpha_part_17_40
    · exact alpha_part_17_41
    · exact alpha_part_17_42
    · exact alpha_part_17_43
    · exact alpha_part_17_44
    · exact alpha_part_17_45
    · exact alpha_part_17_46
    · exact alpha_part_17_47
    · exact alpha_part_17_48
    · exact alpha_part_17_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
