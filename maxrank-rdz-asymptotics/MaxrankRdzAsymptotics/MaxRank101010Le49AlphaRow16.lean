module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized16 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1216435108431161853885976 * (r0 col / rDen col % 65536) + 1203506234606963485843976 * (r491 col / rDen col % 65536) + 1108425641800209297477100 * (r986 col / rDen col % 65536))) + (1199840360696705564068765 * (r10 col / rDen col % 65536) + 1189577099519750348862016 * (r501 col / rDen col % 65536) + 1236200525196192461892416 * (r996 col / rDen col % 65536))) + (1231284649838184580009969 * (r20 col / rDen col % 65536) + 1163412983800650939558440 * (r511 col / rDen col % 65536) + 1200453752131692220710568 * (r1006 col / rDen col % 65536))) + (1196435163275900980527858 * (r30 col / rDen col % 65536) + 1240269359033903573913508 * (r521 col / rDen col % 65536) + 1086176651646332485490722 * (r1016 col / rDen col % 65536))) + (1125902880023855619686066 * (r40 col / rDen col % 65536) + 1165282796329903358221376 * (r531 col / rDen col % 65536) + 1335122236753003799226656 * (r1026 col / rDen col % 65536))) + (1141019259954419640320389 * (r50 col / rDen col % 65536) + 1141997318742795924527929 * (r541 col / rDen col % 65536) + 1309062118379891237664925 * (r1036 col / rDen col % 65536))) + (1210548284478354330929664 * (r60 col / rDen col % 65536) + 1216383224022303210772512 * (r551 col / rDen col % 65536) + 1229440667421918734876624 * (r1046 col / rDen col % 65536))) + (1369677840383836551341704 * (r70 col / rDen col % 65536) + 1305588186019219403083072 * (r561 col / rDen col % 65536) + 1345780187202593486982784 * (r1056 col / rDen col % 65536))) + (1171620610787511430070257 * (r80 col / rDen col % 65536) + 1175670251493430685257102 * (r571 col / rDen col % 65536) + 1327444970565694841942782 * (r1066 col / rDen col % 65536))) + (840689317347740787285643 * (r90 col / rDen col % 65536) + 1445373346414116829176968 * (r581 col / rDen col % 65536) + 858788739967353534463000 * (r1076 col / rDen col % 65536))) + (1231888300741860228247894 * (r100 col / rDen col % 65536) + 1258725534990340132663702 * (r591 col / rDen col % 65536) + 1213198656799713921000868 * (r1086 col / rDen col % 65536))) + (1302391517191840175604452 * (r110 col / rDen col % 65536) + 1308714041633609774378758 * (r601 col / rDen col % 65536) + 1240476174891944565008998 * (r1096 col / rDen col % 65536))) + (1233152758615817464484743 * (r120 col / rDen col % 65536) + 1151401279355407786978513 * (r611 col / rDen col % 65536) + 1120409476648424039849215 * (r1106 col / rDen col % 65536))) + (1206687458648698748714116 * (r130 col / rDen col % 65536) + 1219092411036857026793752 * (r621 col / rDen col % 65536) + 1189315158827098426141016 * (r1116 col / rDen col % 65536))) + (1432061599690445732615083 * (r140 col / rDen col % 65536) + 1209151281267498825961870 * (r631 col / rDen col % 65536) + 1209202958098566055859098 * (r1126 col / rDen col % 65536))) + (1169384363282131588213414 * (r150 col / rDen col % 65536) + 1265053983956276857404336 * (r641 col / rDen col % 65536) + 1192837556485948580084296 * (r1136 col / rDen col % 65536))) + (1290443793697640920648870 * (r160 col / rDen col % 65536) + 1135431973116305637991216 * (r651 col / rDen col % 65536) + 1159890811717582385180616 * (r1146 col / rDen col % 65536))) + (1234264633802608650094673 * (r170 col / rDen col % 65536) + 1452479516705523902849920 * (r661 col / rDen col % 65536) + 1237563045897880116882304 * (r1156 col / rDen col % 65536))) + (1203364260749072628373111 * (r180 col / rDen col % 65536) + 1320195826119458274583294 * (r671 col / rDen col % 65536) + 1193220212519109708347746 * (r1166 col / rDen col % 65536))) + (1228319721332047817842614 * (r190 col / rDen col % 65536) + 1206535239782252640634798 * (r681 col / rDen col % 65536) + 1207309358897532916190260 * (r1176 col / rDen col % 65536))) + (1182560265168183076699867 * (r200 col / rDen col % 65536) + 965827588354785769514125 * (r691 col / rDen col % 65536) + 1235886943866566799626887 * (r1186 col / rDen col % 65536))) + (1208008141687108798377303 * (r210 col / rDen col % 65536) + 1209310024737377649834366 * (r701 col / rDen col % 65536) + 1101923305706473915758146 * (r1196 col / rDen col % 65536))) + (1085560800364209054086446 * (r220 col / rDen col % 65536) + 1424800491068902131951619 * (r711 col / rDen col % 65536) + 1107896586187406794686586 * (r1206 col / rDen col % 65536))) + (1319967153591846127099096 * (r230 col / rDen col % 65536) + 1177400317791611390665396 * (r721 col / rDen col % 65536) + 1184518277066284786459576 * (r1216 col / rDen col % 65536))) + (1202407590284287961190538 * (r240 col / rDen col % 65536) + 1205629741787358766412064 * (r731 col / rDen col % 65536) + 1289943799734067099917520 * (r1226 col / rDen col % 65536))) + (1168711447212477918002189 * (r250 col / rDen col % 65536) + 1234395361284593458509727 * (r741 col / rDen col % 65536) + 1058247321546239891784979 * (r1236 col / rDen col % 65536))) + (1241902166384467787627515 * (r260 col / rDen col % 65536) + 1198274684768523502233232 * (r751 col / rDen col % 65536) + 1092812566670871173350960 * (r1246 col / rDen col % 65536))) + (1244329432844941594097908 * (r270 col / rDen col % 65536) + 1202825630994478860124776 * (r761 col / rDen col % 65536) + 1201396913457095746184626 * (r1256 col / rDen col % 65536))) + (1274915721443003085930823 * (r280 col / rDen col % 65536) + 1226416093323500233616473 * (r771 col / rDen col % 65536) + 1213703217757510173636527 * (r1266 col / rDen col % 65536))) + (1202196088091717877450536 * (r290 col / rDen col % 65536) + 1237869324747875539686429 * (r781 col / rDen col % 65536) + 1178471023362787041767496 * (r1276 col / rDen col % 65536))) + (1220175891526519831517716 * (r300 col / rDen col % 65536) + 1222817967625150578485668 * (r791 col / rDen col % 65536) + 1222093794008948070000621 * (r1286 col / rDen col % 65536))) + (1173855483246538324641820 * (r310 col / rDen col % 65536) + 1183257202143092749345402 * (r801 col / rDen col % 65536) + 1348422733040049003199942 * (r1296 col / rDen col % 65536))) + (1374542522044222815565345 * (r320 col / rDen col % 65536) + 1016574435601889839428166 * (r811 col / rDen col % 65536) + 1036733129938911844597686 * (r1306 col / rDen col % 65536))) + (1241770136353229051818451 * (r330 col / rDen col % 65536) + 999297807525194688894878 * (r821 col / rDen col % 65536) + 1163459760187998227833226 * (r1316 col / rDen col % 65536))) + (1104973162356992613002144 * (r340 col / rDen col % 65536) + 1198769998423299937074104 * (r831 col / rDen col % 65536) + 1211930379731124445083020 * (r1326 col / rDen col % 65536))) + (1200337221678877567641388 * (r350 col / rDen col % 65536) + 1212802663593065233091098 * (r841 col / rDen col % 65536) + 1182147411797313172555320 * (r1336 col / rDen col % 65536))) + (1080878944056964017774518 * (r360 col / rDen col % 65536) + 1283982368080010316218315 * (r851 col / rDen col % 65536) + 1142270400899181624347234 * (r1346 col / rDen col % 65536))) + (1199053188913635772880832 * (r370 col / rDen col % 65536) + 1384896355629683220983976 * (r861 col / rDen col % 65536) + 1188827216564285828389976 * (r1356 col / rDen col % 65536))) + (1252148960771114340904067 * (r380 col / rDen col % 65536) + 1190602020681786952266819 * (r871 col / rDen col % 65536) + 1180743904951695280474593 * (r1366 col / rDen col % 65536))) + (1184279719344336284012534 * (r390 col / rDen col % 65536) + 1235356952029825929181328 * (r881 col / rDen col % 65536) + 1170800936320008859669592 * (r1376 col / rDen col % 65536))) + (1221788302965761410514086 * (r400 col / rDen col % 65536) + 1171689706774307404192642 * (r891 col / rDen col % 65536) + 1194407201047384361158811 * (r1386 col / rDen col % 65536))) + (1061943898912589610862438 * (r410 col / rDen col % 65536) + 1123027072044099683960356 * (r901 col / rDen col % 65536) + 1242891932007677420946136 * (r1396 col / rDen col % 65536))) + (1196368823728589214685298 * (r420 col / rDen col % 65536) + 1219098937730894754968044 * (r911 col / rDen col % 65536) + 1023218018014955106918790 * (r1406 col / rDen col % 65536))) + (1119554683538070073246676 * (r430 col / rDen col % 65536) + 1247244934524869443058216 * (r921 col / rDen col % 65536) + 1185501632241978564257426 * (r1416 col / rDen col % 65536))) + (1162726332296193668793892 * (r440 col / rDen col % 65536) + 1185227062803931205179228 * (r931 col / rDen col % 65536) + 1308760647481142723418583 * (r1426 col / rDen col % 65536))) + (1109524185793381247798430 * (r450 col / rDen col % 65536) + 1291120436657467472250884 * (r941 col / rDen col % 65536) + 1010970814804665138263928 * (r1436 col / rDen col % 65536))) + (824797525754520466437405 * (r460 col / rDen col % 65536) + 834644065906510099043556 * (r951 col / rDen col % 65536) + 1530167915432916228542996 * (r1446 col / rDen col % 65536))) + (1223232072033074084212579 * (r470 col / rDen col % 65536) + 1261331002903023135941797 * (r961 col / rDen col % 65536) + 1237328378950231406672823 * (r1456 col / rDen col % 65536))) + (1201519847310441791411797 * (r480 col / rDen col % 65536) + 1169507805325030554609601 * (r971 col / rDen col % 65536) + 1220791834209430008952101 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176273868434309723435156342 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_16 (col : Nat) : specialized16 col = jrNat 16 col := by
  rfl

def alphaSpecial16 (b : Nat) : Nat :=
  sumNat (fun j => (specialized16 (20*b+j) - if 16 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_16 (b : Nat) : alphaPart 16 b = alphaSpecial16 b := by
  unfold alphaPart alphaSpecial16
  simp only [specialized_correct_16]

theorem alpha_part_16_0 : alphaPart 16 0 = 6578762982098288959751327 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_1 : alphaPart 16 1 = 8815995176538233089463577 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_2 : alphaPart 16 2 = 7093515916407401900851347 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_3 : alphaPart 16 3 = 5956517927831620341282048 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_4 : alphaPart 16 4 = 6194599582848541547928120 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_5 : alphaPart 16 5 = 6301449080310828546888592 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_6 : alphaPart 16 6 = 6052669886056983832550393 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_7 : alphaPart 16 7 = 6979483055496273071715286 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_8 : alphaPart 16 8 = 5596548873700578931169471 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_9 : alphaPart 16 9 = 7105742491151016241798880 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_10 : alphaPart 16 10 = 7002712151364787395092639 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_11 : alphaPart 16 11 = 6543076372568109887519309 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_12 : alphaPart 16 12 = 5760979587485917836551097 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_13 : alphaPart 16 13 = 6341871297185314450777239 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_14 : alphaPart 16 14 = 8143058831253695896825810 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_15 : alphaPart 16 15 = 5742575552999379324647563 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_16 : alphaPart 16 16 = 7040904992936688245846591 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_17 : alphaPart 16 17 = 6917065673200144201260561 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_18 : alphaPart 16 18 = 3315079734734755949967778 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_19 : alphaPart 16 19 = 5001960153826577694532348 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_20 : alphaPart 16 20 = 4872110925348573811900995 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_21 : alphaPart 16 21 = 5564776221746147036172563 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_22 : alphaPart 16 22 = 5328514560423403663937816 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_23 : alphaPart 16 23 = 7718678391527093573990428 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_24 : alphaPart 16 24 = 6438338636869214750006603 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_25 : alphaPart 16 25 = 4547496921435763950455472 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_26 : alphaPart 16 26 = 6451315377095792971989679 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_27 : alphaPart 16 27 = 6457845093360136788861072 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_28 : alphaPart 16 28 = 4892197127225487049681018 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_29 : alphaPart 16 29 = 5209741617677283710815929 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_30 : alphaPart 16 30 = 5408954924384179669083413 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_31 : alphaPart 16 31 = 6338586112787474998702449 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_32 : alphaPart 16 32 = 6839334969799921659362756 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_33 : alphaPart 16 33 = 5510390959816294316544464 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_34 : alphaPart 16 34 = 5289487833166991682688536 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_35 : alphaPart 16 35 = 5923502882677078096579325 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_36 : alphaPart 16 36 = 4188423144929037538177936 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_37 : alphaPart 16 37 = 5870219613923495511203733 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_38 : alphaPart 16 38 = 4960004377167178362219682 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_39 : alphaPart 16 39 = 6028048198488413797519239 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_40 : alphaPart 16 40 = 6639677718042000736052884 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_41 : alphaPart 16 41 = 5155186052714808295110713 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_42 : alphaPart 16 42 = 6634477569246184970029791 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_43 : alphaPart 16 43 = 6076102010541296257759884 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_44 : alphaPart 16 44 = 4994331642846869383084570 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_45 : alphaPart 16 45 = 5770163065040438634811746 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_46 : alphaPart 16 46 = 5929566950055354278480031 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_47 : alphaPart 16 47 = 5060029026218227424612135 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_48 : alphaPart 16 48 = 3588842113275077376354814 := by
  rw [alpha_special_eq_16]
  decide +kernel
theorem alpha_part_16_49 : alphaPart 16 49 = 6809692096498804040735320 := by
  rw [alpha_special_eq_16]
  decide +kernel

def alphaValues16 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6578762982098288959751327 else (if b < 2 then 8815995176538233089463577 else 7093515916407401900851347)) else (if b < 4 then 5956517927831620341282048 else (if b < 5 then 6194599582848541547928120 else 6301449080310828546888592))) else (if b < 9 then (if b < 7 then 6052669886056983832550393 else (if b < 8 then 6979483055496273071715286 else 5596548873700578931169471)) else (if b < 10 then 7105742491151016241798880 else (if b < 11 then 7002712151364787395092639 else 6543076372568109887519309)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5760979587485917836551097 else (if b < 14 then 6341871297185314450777239 else 8143058831253695896825810)) else (if b < 16 then 5742575552999379324647563 else (if b < 17 then 7040904992936688245846591 else 6917065673200144201260561))) else (if b < 21 then (if b < 19 then 3315079734734755949967778 else (if b < 20 then 5001960153826577694532348 else 4872110925348573811900995)) else (if b < 23 then (if b < 22 then 5564776221746147036172563 else 5328514560423403663937816) else (if b < 24 then 7718678391527093573990428 else 6438338636869214750006603))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4547496921435763950455472 else (if b < 27 then 6451315377095792971989679 else 6457845093360136788861072)) else (if b < 29 then 4892197127225487049681018 else (if b < 30 then 5209741617677283710815929 else 5408954924384179669083413))) else (if b < 34 then (if b < 32 then 6338586112787474998702449 else (if b < 33 then 6839334969799921659362756 else 5510390959816294316544464)) else (if b < 35 then 5289487833166991682688536 else (if b < 36 then 5923502882677078096579325 else 4188423144929037538177936)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5870219613923495511203733 else (if b < 39 then 4960004377167178362219682 else 6028048198488413797519239)) else (if b < 41 then 6639677718042000736052884 else (if b < 42 then 5155186052714808295110713 else 6634477569246184970029791))) else (if b < 46 then (if b < 44 then 6076102010541296257759884 else (if b < 45 then 4994331642846869383084570 else 5770163065040438634811746)) else (if b < 48 then (if b < 47 then 5929566950055354278480031 else 5060029026218227424612135) else (if b < 49 then 3588842113275077376354814 else 6809692096498804040735320))))))

theorem alpha_row_16 : alphaRow 16 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 16 380000000000000000000000000 alphaValues16
  · intro b
    fin_cases b
    · exact alpha_part_16_0
    · exact alpha_part_16_1
    · exact alpha_part_16_2
    · exact alpha_part_16_3
    · exact alpha_part_16_4
    · exact alpha_part_16_5
    · exact alpha_part_16_6
    · exact alpha_part_16_7
    · exact alpha_part_16_8
    · exact alpha_part_16_9
    · exact alpha_part_16_10
    · exact alpha_part_16_11
    · exact alpha_part_16_12
    · exact alpha_part_16_13
    · exact alpha_part_16_14
    · exact alpha_part_16_15
    · exact alpha_part_16_16
    · exact alpha_part_16_17
    · exact alpha_part_16_18
    · exact alpha_part_16_19
    · exact alpha_part_16_20
    · exact alpha_part_16_21
    · exact alpha_part_16_22
    · exact alpha_part_16_23
    · exact alpha_part_16_24
    · exact alpha_part_16_25
    · exact alpha_part_16_26
    · exact alpha_part_16_27
    · exact alpha_part_16_28
    · exact alpha_part_16_29
    · exact alpha_part_16_30
    · exact alpha_part_16_31
    · exact alpha_part_16_32
    · exact alpha_part_16_33
    · exact alpha_part_16_34
    · exact alpha_part_16_35
    · exact alpha_part_16_36
    · exact alpha_part_16_37
    · exact alpha_part_16_38
    · exact alpha_part_16_39
    · exact alpha_part_16_40
    · exact alpha_part_16_41
    · exact alpha_part_16_42
    · exact alpha_part_16_43
    · exact alpha_part_16_44
    · exact alpha_part_16_45
    · exact alpha_part_16_46
    · exact alpha_part_16_47
    · exact alpha_part_16_48
    · exact alpha_part_16_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
