module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized27 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196499233780094813192508 * (r0 col / rDen col % 65536) + 1144956968264942947268584 * (r492 col / rDen col % 65536) + 1223016025085431074417382 * (r987 col / rDen col % 65536))) + (1156431404331235163336216 * (r10 col / rDen col % 65536) + 1232642298176386367831936 * (r502 col / rDen col % 65536) + 1080359165483036586603776 * (r997 col / rDen col % 65536))) + (1121810978041651172222476 * (r20 col / rDen col % 65536) + 1235420858501757067668056 * (r512 col / rDen col % 65536) + 1152223370904300872674336 * (r1007 col / rDen col % 65536))) + (1206901872431511464128796 * (r30 col / rDen col % 65536) + 1222104572696917066029112 * (r522 col / rDen col % 65536) + 1161620913134383604687746 * (r1017 col / rDen col % 65536))) + (1175946453227529516593776 * (r40 col / rDen col % 65536) + 1273665824775965780585856 * (r532 col / rDen col % 65536) + 1175132307924658853954176 * (r1027 col / rDen col % 65536))) + (1134532673686705201197124 * (r50 col / rDen col % 65536) + 1263610346058345987950692 * (r542 col / rDen col % 65536) + 1074661884142527712717033 * (r1037 col / rDen col % 65536))) + (1328028145327392971966351 * (r60 col / rDen col % 65536) + 1341348208727040008051151 * (r552 col / rDen col % 65536) + 1293734346012131402439609 * (r1047 col / rDen col % 65536))) + (1167817781056082371268701 * (r70 col / rDen col % 65536) + 1105741909763017234051936 * (r562 col / rDen col % 65536) + 1241710761568349621806816 * (r1057 col / rDen col % 65536))) + (1215776009430730539695536 * (r80 col / rDen col % 65536) + 1178832838275303522585106 * (r572 col / rDen col % 65536) + 1184875501916802402956128 * (r1067 col / rDen col % 65536))) + (1207550302679144841820465 * (r90 col / rDen col % 65536) + 1200716071509131703282504 * (r582 col / rDen col % 65536) + 1246594651583296023841288 * (r1077 col / rDen col % 65536))) + (1137568793114566908367906 * (r100 col / rDen col % 65536) + 1189625343557649816984898 * (r592 col / rDen col % 65536) + 1243186273785530961745636 * (r1087 col / rDen col % 65536))) + (1268750460357687432634288 * (r110 col / rDen col % 65536) + 1087039019374961517931585 * (r602 col / rDen col % 65536) + 1192392703717517198857648 * (r1097 col / rDen col % 65536))) + (1338263402566256174176564 * (r120 col / rDen col % 65536) + 1076444133723026634506980 * (r612 col / rDen col % 65536) + 1003740177361544162700589 * (r1107 col / rDen col % 65536))) + (1204741706977827193868976 * (r130 col / rDen col % 65536) + 1232478797956443359820920 * (r622 col / rDen col % 65536) + 1193102594424856167689376 * (r1117 col / rDen col % 65536))) + (947386305953627633901528 * (r140 col / rDen col % 65536) + 1209202528372719114431278 * (r632 col / rDen col % 65536) + 1208661143522041505698000 * (r1127 col / rDen col % 65536))) + (1172467375675998660807679 * (r150 col / rDen col % 65536) + 1224801743726819275476696 * (r642 col / rDen col % 65536) + 1156481741738244698008936 * (r1137 col / rDen col % 65536))) + (1285564488504261598569312 * (r160 col / rDen col % 65536) + 1146684550773347556237056 * (r652 col / rDen col % 65536) + 1154491429034574974638056 * (r1147 col / rDen col % 65536))) + (1242424612347611028197929 * (r170 col / rDen col % 65536) + 1271857424490166789644160 * (r662 col / rDen col % 65536) + 1355446774171657575392128 * (r1157 col / rDen col % 65536))) + (796861011139469010967474 * (r180 col / rDen col % 65536) + 1599880781034056611782364 * (r672 col / rDen col % 65536) + 877737431937308800867342 * (r1167 col / rDen col % 65536))) + (1352578110847712191285648 * (r190 col / rDen col % 65536) + 1203625120976408371702024 * (r682 col / rDen col % 65536) + 1203525957636158396885320 * (r1177 col / rDen col % 65536))) + (1221825125641808260980764 * (r200 col / rDen col % 65536) + 1290643544524235716298092 * (r692 col / rDen col % 65536) + 1248166178208035966293573 * (r1187 col / rDen col % 65536))) + (1017368615495963355409336 * (r210 col / rDen col % 65536) + 1091884548088884090486696 * (r702 col / rDen col % 65536) + 1282246469324583770260876 * (r1197 col / rDen col % 65536))) + (1233466809008005694054132 * (r220 col / rDen col % 65536) + 1183911021321918943782164 * (r712 col / rDen col % 65536) + 1035484815584355077876729 * (r1207 col / rDen col % 65536))) + (873122511274533214961758 * (r230 col / rDen col % 65536) + 1161550550590276865374546 * (r722 col / rDen col % 65536) + 1258043140979804889743516 * (r1217 col / rDen col % 65536))) + (1461607029270683612555357 * (r240 col / rDen col % 65536) + 1306117495675773322132752 * (r732 col / rDen col % 65536) + 1315436487709141687925712 * (r1227 col / rDen col % 65536))) + (1229781998247409816211579 * (r250 col / rDen col % 65536) + 1186542975506337424700629 * (r742 col / rDen col % 65536) + 1120003540565639122384207 * (r1237 col / rDen col % 65536))) + (1210774663578441947404288 * (r260 col / rDen col % 65536) + 1183595439606355160817664 * (r752 col / rDen col % 65536) + 1206188448448811267583040 * (r1247 col / rDen col % 65536))) + (1031387934935361836571223 * (r270 col / rDen col % 65536) + 1219315805083177011075526 * (r762 col / rDen col % 65536) + 1186758986019927703919626 * (r1257 col / rDen col % 65536))) + (1228132839586843672460794 * (r280 col / rDen col % 65536) + 1210160625140238391571613 * (r772 col / rDen col % 65536) + 1228621545155806749161890 * (r1267 col / rDen col % 65536))) + (1201251944576798545532486 * (r290 col / rDen col % 65536) + 1098981859450995640852238 * (r782 col / rDen col % 65536) + 1218068055664088311970981 * (r1277 col / rDen col % 65536))) + (1257433640708460782991030 * (r300 col / rDen col % 65536) + 1230881306951700664296734 * (r792 col / rDen col % 65536) + 1244851232020941753343269 * (r1287 col / rDen col % 65536))) + (1214821108878593970534274 * (r310 col / rDen col % 65536) + 1203777359270289720880858 * (r802 col / rDen col % 65536) + 1092014949601801088826197 * (r1297 col / rDen col % 65536))) + (1253755920897642712700901 * (r320 col / rDen col % 65536) + 1145445260418568469538426 * (r812 col / rDen col % 65536) + 1067693247538635573236786 * (r1307 col / rDen col % 65536))) + (1238595996226264511233808 * (r330 col / rDen col % 65536) + 1312938368875440236027004 * (r822 col / rDen col % 65536) + 1291703030724972523658352 * (r1317 col / rDen col % 65536))) + (1208961217387629534413643 * (r340 col / rDen col % 65536) + 1208603336045548073838453 * (r832 col / rDen col % 65536) + 1208893599380146828868855 * (r1327 col / rDen col % 65536))) + (1268837100117398796553120 * (r350 col / rDen col % 65536) + 1183917981483415289433824 * (r842 col / rDen col % 65536) + 1179967506823318256066668 * (r1337 col / rDen col % 65536))) + (1040132346126495274000032 * (r360 col / rDen col % 65536) + 1094936770380000485940102 * (r852 col / rDen col % 65536) + 1266781710221659313774192 * (r1347 col / rDen col % 65536))) + (1415149944814373091720880 * (r370 col / rDen col % 65536) + 1524550113614098389119701 * (r862 col / rDen col % 65536) + 1442993787041773837630576 * (r1357 col / rDen col % 65536))) + (1204677014360284071405601 * (r380 col / rDen col % 65536) + 1180118439357155173539251 * (r872 col / rDen col % 65536) + 1210687928528192364728635 * (r1367 col / rDen col % 65536))) + (1161490355634414202412242 * (r390 col / rDen col % 65536) + 1287523344608126382460504 * (r882 col / rDen col % 65536) + 1184250069434988305033264 * (r1377 col / rDen col % 65536))) + (1226333488702185994330164 * (r400 col / rDen col % 65536) + 1180461225450483327221684 * (r892 col / rDen col % 65536) + 1183221836109632922367737 * (r1387 col / rDen col % 65536))) + (1173092438708154973794326 * (r410 col / rDen col % 65536) + 1183519023894443957001676 * (r902 col / rDen col % 65536) + 1236922506887985129601096 * (r1397 col / rDen col % 65536))) + (1027177528127134310560000 * (r420 col / rDen col % 65536) + 989694464022463018846120 * (r912 col / rDen col % 65536) + 1333654449450829124432512 * (r1407 col / rDen col % 65536))) + (1263029712141078758224151 * (r430 col / rDen col % 65536) + 1197744975149425123199406 * (r922 col / rDen col % 65536) + 1160325779298029661189426 * (r1417 col / rDen col % 65536))) + (1192635257494539943344208 * (r440 col / rDen col % 65536) + 1259756160852185756100733 * (r932 col / rDen col % 65536) + 1192512987516415499729680 * (r1427 col / rDen col % 65536))) + (1212949106843073539658496 * (r450 col / rDen col % 65536) + 1294349492612433647000636 * (r942 col / rDen col % 65536) + 1216635194016371333100544 * (r1437 col / rDen col % 65536))) + (1212908653374216151793103 * (r460 col / rDen col % 65536) + 1300815618982978962115796 * (r952 col / rDen col % 65536) + 1222492690297741724397516 * (r1447 col / rDen col % 65536))) + (1214989232750288962251858 * (r470 col / rDen col % 65536) + 1098278904513333649544318 * (r962 col / rDen col % 65536) + 1203224391055427913084135 * (r1457 col / rDen col % 65536))) + (1253602372376521415514476 * (r480 col / rDen col % 65536) + 1126983485038853108997551 * (r972 col / rDen col % 65536) + 1174491709832609854294676 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176419903294531259730860461 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_27 (col : Nat) : specialized27 col = jrNat 27 col := by
  rfl

def alphaSpecial27 (b : Nat) : Nat :=
  sumNat (fun j => (specialized27 (20*b+j) - if 27 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_27 (b : Nat) : alphaPart 27 b = alphaSpecial27 b := by
  unfold alphaPart alphaSpecial27
  simp only [specialized_correct_27]

theorem alpha_part_27_0 : alphaPart 27 0 = 6152391055697116166537299 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_1 : alphaPart 27 1 = 4149924727909525245258899 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_2 : alphaPart 27 2 = 6338018734379550464909968 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_3 : alphaPart 27 3 = 3823299032963567708844197 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_4 : alphaPart 27 4 = 6287712229654932931041525 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_5 : alphaPart 27 5 = 5642863091773125026711573 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_6 : alphaPart 27 6 = 5419331201822978318845897 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_7 : alphaPart 27 7 = 7650987083443559844375663 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_8 : alphaPart 27 8 = 5485228427127094170306063 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_9 : alphaPart 27 9 = 5515407356836382684265600 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_10 : alphaPart 27 10 = 5415343629301018226831475 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_11 : alphaPart 27 11 = 6733757435551922438387499 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_12 : alphaPart 27 12 = 6890927167729703204155083 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_13 : alphaPart 27 13 = 5246403960318408957124341 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_14 : alphaPart 27 14 = 7241744826348068435004492 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_15 : alphaPart 27 15 = 5835778206412964081298254 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_16 : alphaPart 27 16 = 9242448263348288498252826 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_17 : alphaPart 27 17 = 5305765766445188964879048 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_18 : alphaPart 27 18 = 5679997583317305473062250 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_19 : alphaPart 27 19 = 5020889335665068604993789 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_20 : alphaPart 27 20 = 4979231544629816884586363 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_21 : alphaPart 27 21 = 5944052516260882091627830 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_22 : alphaPart 27 22 = 6737769727218422775171888 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_23 : alphaPart 27 23 = 5826574086685475508332807 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_24 : alphaPart 27 24 = 5112817560298678024097195 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_25 : alphaPart 27 25 = 5181530188346947088020390 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_26 : alphaPart 27 26 = 5113374456390371910859107 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_27 : alphaPart 27 27 = 6518202087109925139469325 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_28 : alphaPart 27 28 = 5627927869820998055316236 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_29 : alphaPart 27 29 = 5138663265376645767923299 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_30 : alphaPart 27 30 = 5645498725701830611050133 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_31 : alphaPart 27 31 = 5553321624382930643867605 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_32 : alphaPart 27 32 = 6358206642780073857080129 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_33 : alphaPart 27 33 = 4509870845995694182716019 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_34 : alphaPart 27 34 = 4420012535617737696527826 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_35 : alphaPart 27 35 = 6517481870085434745110835 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_36 : alphaPart 27 36 = 5082946234554297671490224 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_37 : alphaPart 27 37 = 6613299560063359820070018 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_38 : alphaPart 27 38 = 6158081868833356935428906 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_39 : alphaPart 27 39 = 5928815660126254592729555 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_40 : alphaPart 27 40 = 4900018056393073255398273 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_41 : alphaPart 27 41 = 5412584195045534204908306 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_42 : alphaPart 27 42 = 5393187735689961421541489 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_43 : alphaPart 27 43 = 7364884238221585853726534 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_44 : alphaPart 27 44 = 6004974674858555311724644 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_45 : alphaPart 27 45 = 7409321440214351792728713 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_46 : alphaPart 27 46 = 6310100057841971469719569 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_47 : alphaPart 27 47 = 5287190779995034542646005 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_48 : alphaPart 27 48 = 5139955271088749481680117 := by
  rw [alpha_special_eq_27]
  decide +kernel
theorem alpha_part_27_49 : alphaPart 27 49 = 4743606397811012703346534 := by
  rw [alpha_special_eq_27]
  decide +kernel

def alphaValues27 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6152391055697116166537299 else (if b < 2 then 4149924727909525245258899 else 6338018734379550464909968)) else (if b < 4 then 3823299032963567708844197 else (if b < 5 then 6287712229654932931041525 else 5642863091773125026711573))) else (if b < 9 then (if b < 7 then 5419331201822978318845897 else (if b < 8 then 7650987083443559844375663 else 5485228427127094170306063)) else (if b < 10 then 5515407356836382684265600 else (if b < 11 then 5415343629301018226831475 else 6733757435551922438387499)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6890927167729703204155083 else (if b < 14 then 5246403960318408957124341 else 7241744826348068435004492)) else (if b < 16 then 5835778206412964081298254 else (if b < 17 then 9242448263348288498252826 else 5305765766445188964879048))) else (if b < 21 then (if b < 19 then 5679997583317305473062250 else (if b < 20 then 5020889335665068604993789 else 4979231544629816884586363)) else (if b < 23 then (if b < 22 then 5944052516260882091627830 else 6737769727218422775171888) else (if b < 24 then 5826574086685475508332807 else 5112817560298678024097195))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5181530188346947088020390 else (if b < 27 then 5113374456390371910859107 else 6518202087109925139469325)) else (if b < 29 then 5627927869820998055316236 else (if b < 30 then 5138663265376645767923299 else 5645498725701830611050133))) else (if b < 34 then (if b < 32 then 5553321624382930643867605 else (if b < 33 then 6358206642780073857080129 else 4509870845995694182716019)) else (if b < 35 then 4420012535617737696527826 else (if b < 36 then 6517481870085434745110835 else 5082946234554297671490224)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6613299560063359820070018 else (if b < 39 then 6158081868833356935428906 else 5928815660126254592729555)) else (if b < 41 then 4900018056393073255398273 else (if b < 42 then 5412584195045534204908306 else 5393187735689961421541489))) else (if b < 46 then (if b < 44 then 7364884238221585853726534 else (if b < 45 then 6004974674858555311724644 else 7409321440214351792728713)) else (if b < 48 then (if b < 47 then 6310100057841971469719569 else 5287190779995034542646005) else (if b < 49 then 5139955271088749481680117 else 4743606397811012703346534))))))

theorem alpha_row_27 : alphaRow 27 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 27 380000000000000000000000000 alphaValues27
  · intro b
    fin_cases b
    · exact alpha_part_27_0
    · exact alpha_part_27_1
    · exact alpha_part_27_2
    · exact alpha_part_27_3
    · exact alpha_part_27_4
    · exact alpha_part_27_5
    · exact alpha_part_27_6
    · exact alpha_part_27_7
    · exact alpha_part_27_8
    · exact alpha_part_27_9
    · exact alpha_part_27_10
    · exact alpha_part_27_11
    · exact alpha_part_27_12
    · exact alpha_part_27_13
    · exact alpha_part_27_14
    · exact alpha_part_27_15
    · exact alpha_part_27_16
    · exact alpha_part_27_17
    · exact alpha_part_27_18
    · exact alpha_part_27_19
    · exact alpha_part_27_20
    · exact alpha_part_27_21
    · exact alpha_part_27_22
    · exact alpha_part_27_23
    · exact alpha_part_27_24
    · exact alpha_part_27_25
    · exact alpha_part_27_26
    · exact alpha_part_27_27
    · exact alpha_part_27_28
    · exact alpha_part_27_29
    · exact alpha_part_27_30
    · exact alpha_part_27_31
    · exact alpha_part_27_32
    · exact alpha_part_27_33
    · exact alpha_part_27_34
    · exact alpha_part_27_35
    · exact alpha_part_27_36
    · exact alpha_part_27_37
    · exact alpha_part_27_38
    · exact alpha_part_27_39
    · exact alpha_part_27_40
    · exact alpha_part_27_41
    · exact alpha_part_27_42
    · exact alpha_part_27_43
    · exact alpha_part_27_44
    · exact alpha_part_27_45
    · exact alpha_part_27_46
    · exact alpha_part_27_47
    · exact alpha_part_27_48
    · exact alpha_part_27_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
