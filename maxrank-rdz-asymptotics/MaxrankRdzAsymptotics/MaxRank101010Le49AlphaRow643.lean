module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized643 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1191491748085878751968678 * (r6 col / rDen col % 65536) + 1254442807932346820007140 * (r494 col / rDen col % 65536) + 1106666367345286064985798 * (r983 col / rDen col % 65536))) + (1202104792860817979483461 * (r16 col / rDen col % 65536) + 1192006221232192164293848 * (r504 col / rDen col % 65536) + 1290223220033804777333496 * (r993 col / rDen col % 65536))) + (966239005135817695341244 * (r26 col / rDen col % 65536) + 1081965810253381669374988 * (r514 col / rDen col % 65536) + 1318138463217320622632317 * (r1003 col / rDen col % 65536))) + (1153916405603135210075078 * (r36 col / rDen col % 65536) + 1120721538101416111044234 * (r524 col / rDen col % 65536) + 1340077703394100542970620 * (r1013 col / rDen col % 65536))) + (1224476590958331918301501 * (r46 col / rDen col % 65536) + 1169204188883746944087676 * (r534 col / rDen col % 65536) + 1012744859494226440720396 * (r1023 col / rDen col % 65536))) + (885977400288156263221579 * (r56 col / rDen col % 65536) + 1378007024691441834975142 * (r544 col / rDen col % 65536) + 985766275229043717157218 * (r1033 col / rDen col % 65536))) + (1149276112155216202645730 * (r66 col / rDen col % 65536) + 1246936611081708644690849 * (r554 col / rDen col % 65536) + 1178011044346543812954818 * (r1043 col / rDen col % 65536))) + (1451666787881881867127556 * (r76 col / rDen col % 65536) + 1230235623237797208313446 * (r564 col / rDen col % 65536) + 1223152596022939098486680 * (r1053 col / rDen col % 65536))) + (1220085505768490025594256 * (r86 col / rDen col % 65536) + 1224257872678683748149036 * (r574 col / rDen col % 65536) + 1321778663609619505836976 * (r1063 col / rDen col % 65536))) + (1225678549954035137066608 * (r96 col / rDen col % 65536) + 1224949195292645955493354 * (r584 col / rDen col % 65536) + 1219559094857932717704280 * (r1073 col / rDen col % 65536))) + (1170811774507858686598171 * (r106 col / rDen col % 65536) + 1176050538946871497922926 * (r594 col / rDen col % 65536) + 1229364539206147659150826 * (r1083 col / rDen col % 65536))) + (1424624844594511479427630 * (r116 col / rDen col % 65536) + 1397027336444771826819828 * (r604 col / rDen col % 65536) + 1633309435571866760493208 * (r1093 col / rDen col % 65536))) + (1135358205665603636824806 * (r126 col / rDen col % 65536) + 1307200776416845067523876 * (r614 col / rDen col % 65536) + 1138169797522133195580566 * (r1103 col / rDen col % 65536))) + (1106192538661103854434940 * (r136 col / rDen col % 65536) + 822886749807100077319658 * (r624 col / rDen col % 65536) + 1278662601869575779220438 * (r1113 col / rDen col % 65536))) + (1179890177243854164887101 * (r146 col / rDen col % 65536) + 1240665688933926646393057 * (r634 col / rDen col % 65536) + 1171629190848701582176501 * (r1123 col / rDen col % 65536))) + (1193552303554245222303166 * (r156 col / rDen col % 65536) + 1270831295267206854410706 * (r644 col / rDen col % 65536) + 1204832646921719222022751 * (r1133 col / rDen col % 65536))) + (1201252706998633563711328 * (r166 col / rDen col % 65536) + 1201106115303180413242288 * (r654 col / rDen col % 65536) + 1235002140220363999538440 * (r1143 col / rDen col % 65536))) + (1113364194607372014559482 * (r176 col / rDen col % 65536) + 1107433460253450465704760 * (r664 col / rDen col % 65536) + 1330996876857032100152780 * (r1153 col / rDen col % 65536))) + (1224832362729318791363170 * (r186 col / rDen col % 65536) + 1220954868977735446379851 * (r674 col / rDen col % 65536) + 1281162665891552178427126 * (r1163 col / rDen col % 65536))) + (1235947146953343703509676 * (r196 col / rDen col % 65536) + 1206898012096931423121568 * (r684 col / rDen col % 65536) + 1196226454679996974178176 * (r1173 col / rDen col % 65536))) + (1385503204196315245266406 * (r206 col / rDen col % 65536) + 1257781515649605990058005 * (r694 col / rDen col % 65536) + 1334955767800776393728446 * (r1183 col / rDen col % 65536))) + (1265510778445218351154714 * (r216 col / rDen col % 65536) + 1183235077488269886205544 * (r704 col / rDen col % 65536) + 1170030188771913815437732 * (r1193 col / rDen col % 65536))) + (1221215778377202762404814 * (r226 col / rDen col % 65536) + 1208276024305383154637688 * (r714 col / rDen col % 65536) + 1207833729619353003066212 * (r1203 col / rDen col % 65536))) + (1204370447929927905454570 * (r236 col / rDen col % 65536) + 1178991047914164624439414 * (r724 col / rDen col % 65536) + 1213698834167858084080799 * (r1213 col / rDen col % 65536))) + (1184224542264225577408560 * (r246 col / rDen col % 65536) + 1219862110794856617568330 * (r734 col / rDen col % 65536) + 1198791293604918642130912 * (r1223 col / rDen col % 65536))) + (1028499276756276626048774 * (r256 col / rDen col % 65536) + 1415628992025681805118266 * (r744 col / rDen col % 65536) + 1134254047468754233366396 * (r1233 col / rDen col % 65536))) + (1214713057828684796939386 * (r266 col / rDen col % 65536) + 1211256710764189335427111 * (r754 col / rDen col % 65536) + 1209429769760491462417462 * (r1243 col / rDen col % 65536))) + (1254870077747047371848149 * (r276 col / rDen col % 65536) + 1218298465471014665189326 * (r764 col / rDen col % 65536) + 1215015307081116239007126 * (r1253 col / rDen col % 65536))) + (1185011198964795463848898 * (r286 col / rDen col % 65536) + 1180728171450313988445310 * (r774 col / rDen col % 65536) + 1219025896876880765390023 * (r1263 col / rDen col % 65536))) + (865535789976763368318518 * (r296 col / rDen col % 65536) + 1382142290544724983840225 * (r784 col / rDen col % 65536) + 887314150815380141435718 * (r1273 col / rDen col % 65536))) + (1251003160330753282409088 * (r306 col / rDen col % 65536) + 1205007342263201173197696 * (r794 col / rDen col % 65536) + 1189771000165921582333616 * (r1283 col / rDen col % 65536))) + (885167270155387174412648 * (r316 col / rDen col % 65536) + 1380950538469806846664204 * (r804 col / rDen col % 65536) + 1019976397147126744314622 * (r1293 col / rDen col % 65536))) + (1185099854449013835655852 * (r326 col / rDen col % 65536) + 1204796819584916117832868 * (r814 col / rDen col % 65536) + 1223869134845817287483184 * (r1303 col / rDen col % 65536))) + (1187806810495172332614590 * (r336 col / rDen col % 65536) + 1152379611715634036998946 * (r824 col / rDen col % 65536) + 1311301665723917682928796 * (r1313 col / rDen col % 65536))) + (1215270088183067735446084 * (r346 col / rDen col % 65536) + 1180871649546743917779484 * (r834 col / rDen col % 65536) + 1186397857951072953092455 * (r1323 col / rDen col % 65536))) + (1174284302528623279582681 * (r356 col / rDen col % 65536) + 1182315711064481564374336 * (r844 col / rDen col % 65536) + 1220738474441356285213504 * (r1333 col / rDen col % 65536))) + (1229442187218348396688404 * (r366 col / rDen col % 65536) + 1151223068262514592550994 * (r854 col / rDen col % 65536) + 1045482006172550533499530 * (r1343 col / rDen col % 65536))) + (1184538540943948295800124 * (r376 col / rDen col % 65536) + 1226805103354049383313596 * (r864 col / rDen col % 65536) + 1121281503806612453781136 * (r1353 col / rDen col % 65536))) + (1220807621364756402665632 * (r386 col / rDen col % 65536) + 1228773738891666788044024 * (r874 col / rDen col % 65536) + 1223216446605831004462924 * (r1363 col / rDen col % 65536))) + (1205633419041037331652311 * (r396 col / rDen col % 65536) + 1187071597939869745027306 * (r884 col / rDen col % 65536) + 1212343692316762841788678 * (r1373 col / rDen col % 65536))) + (1177326763049075850839266 * (r406 col / rDen col % 65536) + 1193700774733511583637858 * (r894 col / rDen col % 65536) + 1211868852179623364730721 * (r1383 col / rDen col % 65536))) + (1248054827917986848198500 * (r416 col / rDen col % 65536) + 1229739173153843263080844 * (r904 col / rDen col % 65536) + 1228863017859228045148123 * (r1393 col / rDen col % 65536))) + (1237456938011911346525560 * (r426 col / rDen col % 65536) + 1186440780016937063458768 * (r914 col / rDen col % 65536) + 1118721828280274046230104 * (r1403 col / rDen col % 65536))) + (1326362465091060388252879 * (r436 col / rDen col % 65536) + 1323528501305601913579116 * (r924 col / rDen col % 65536) + 1299202108963974591184756 * (r1413 col / rDen col % 65536))) + (1228852558501862094354264 * (r446 col / rDen col % 65536) + 1164658486904405165866472 * (r934 col / rDen col % 65536) + 989950234469929836657264 * (r1423 col / rDen col % 65536))) + (1210479849724280341875648 * (r456 col / rDen col % 65536) + 1218859274657661143104346 * (r944 col / rDen col % 65536) + 1209271208294489160791136 * (r1433 col / rDen col % 65536))) + (1266727246054269780448550 * (r466 col / rDen col % 65536) + 1192459523282430895452996 * (r954 col / rDen col % 65536) + 1174337099329559959890456 * (r1443 col / rDen col % 65536))) + (1288707369772028582929786 * (r476 col / rDen col % 65536) + 896748022564362925883786 * (r964 col / rDen col % 65536) + 1142917076025772741169665 * (r1453 col / rDen col % 65536))) + (1213396567636648151359509 * (r486 col / rDen col % 65536) + 1274570095887603810377550 * (r974 col / rDen col % 65536) + 1209663114111235670797334 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176538489444802529206554207 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_643 (col : Nat) : specialized643 col = jrNat 643 col := by
  rfl

def alphaSpecial643 (b : Nat) : Nat :=
  sumNat (fun j => (specialized643 (20*b+j) - if 643 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_643 (b : Nat) : alphaPart 643 b = alphaSpecial643 b := by
  unfold alphaPart alphaSpecial643
  simp only [specialized_correct_643]

theorem alpha_part_643_0 : alphaPart 643 0 = 6587346677319343204911742 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_1 : alphaPart 643 1 = 5219512254500085905979607 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_2 : alphaPart 643 2 = 5712888127634928721963023 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_3 : alphaPart 643 3 = 7039657588881591580289897 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_4 : alphaPart 643 4 = 6146530857360887440849912 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_5 : alphaPart 643 5 = 7966082929434093005409058 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_6 : alphaPart 643 6 = 4950663482877016561327946 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_7 : alphaPart 643 7 = 3298976619805820546062422 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_8 : alphaPart 643 8 = 5070857306750756190384753 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_9 : alphaPart 643 9 = 6495690287928058672791280 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_10 : alphaPart 643 10 = 6373966829548546143734929 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_11 : alphaPart 643 11 = 3618478057358426025047003 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_12 : alphaPart 643 12 = 6413327876945179969368133 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_13 : alphaPart 643 13 = 8031932436674505915428546 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_14 : alphaPart 643 14 = 6233165942845998629908090 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_15 : alphaPart 643 15 = 7155900960388991520206122 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_16 : alphaPart 643 16 = 5624440070063098949661885 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_17 : alphaPart 643 17 = 5764817549113897633229755 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_18 : alphaPart 643 18 = 6020389067613227636103171 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_19 : alphaPart 643 19 = 4827420650182125418921370 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_20 : alphaPart 643 20 = 7451795389278476676155258 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_21 : alphaPart 643 21 = 7012389802961782932408459 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_22 : alphaPart 643 22 = 5217127873480709639433650 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_23 : alphaPart 643 23 = 5259087648409565352017128 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_24 : alphaPart 643 24 = 5905191460963257623026414 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_25 : alphaPart 643 25 = 3768412427997425872558144 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_26 : alphaPart 643 26 = 4721350460284427352601828 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_27 : alphaPart 643 27 = 5716884939141144519800508 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_28 : alphaPart 643 28 = 6113535205538539477482975 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_29 : alphaPart 643 29 = 7861630578529737873567865 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_30 : alphaPart 643 30 = 4859284446420590680634633 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_31 : alphaPart 643 31 = 7131869576755759898718272 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_32 : alphaPart 643 32 = 4962194671182408798842993 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_33 : alphaPart 643 33 = 4633955419834572975379495 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_34 : alphaPart 643 34 = 5482188672676395225121302 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_35 : alphaPart 643 35 = 6588195065032939429677395 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_36 : alphaPart 643 36 = 5730060877129376351321790 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_37 : alphaPart 643 37 = 4448792259085111936610295 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_38 : alphaPart 643 38 = 5614154835844113638583654 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_39 : alphaPart 643 39 = 5373167515204886727815195 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_40 : alphaPart 643 40 = 6219862982780021706515147 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_41 : alphaPart 643 41 = 5043635599834645955274766 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_42 : alphaPart 643 42 = 6763365854021547197927045 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_43 : alphaPart 643 43 = 4347755424994168480357445 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_44 : alphaPart 643 44 = 7064915208846900351389892 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_45 : alphaPart 643 45 = 6810201658974081921417469 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_46 : alphaPart 643 46 = 7036875744209874274808254 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_47 : alphaPart 643 47 = 5830476705306788065440326 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_48 : alphaPart 643 48 = 6728025456617713618369591 := by
  rw [alpha_special_eq_643]
  decide +kernel
theorem alpha_part_643_49 : alphaPart 643 49 = 8827781636317694113880598 := by
  rw [alpha_special_eq_643]
  decide +kernel

def alphaValues643 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6587346677319343204911742 else (if b < 2 then 5219512254500085905979607 else 5712888127634928721963023)) else (if b < 4 then 7039657588881591580289897 else (if b < 5 then 6146530857360887440849912 else 7966082929434093005409058))) else (if b < 9 then (if b < 7 then 4950663482877016561327946 else (if b < 8 then 3298976619805820546062422 else 5070857306750756190384753)) else (if b < 10 then 6495690287928058672791280 else (if b < 11 then 6373966829548546143734929 else 3618478057358426025047003)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6413327876945179969368133 else (if b < 14 then 8031932436674505915428546 else 6233165942845998629908090)) else (if b < 16 then 7155900960388991520206122 else (if b < 17 then 5624440070063098949661885 else 5764817549113897633229755))) else (if b < 21 then (if b < 19 then 6020389067613227636103171 else (if b < 20 then 4827420650182125418921370 else 7451795389278476676155258)) else (if b < 23 then (if b < 22 then 7012389802961782932408459 else 5217127873480709639433650) else (if b < 24 then 5259087648409565352017128 else 5905191460963257623026414))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3768412427997425872558144 else (if b < 27 then 4721350460284427352601828 else 5716884939141144519800508)) else (if b < 29 then 6113535205538539477482975 else (if b < 30 then 7861630578529737873567865 else 4859284446420590680634633))) else (if b < 34 then (if b < 32 then 7131869576755759898718272 else (if b < 33 then 4962194671182408798842993 else 4633955419834572975379495)) else (if b < 35 then 5482188672676395225121302 else (if b < 36 then 6588195065032939429677395 else 5730060877129376351321790)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4448792259085111936610295 else (if b < 39 then 5614154835844113638583654 else 5373167515204886727815195)) else (if b < 41 then 6219862982780021706515147 else (if b < 42 then 5043635599834645955274766 else 6763365854021547197927045))) else (if b < 46 then (if b < 44 then 4347755424994168480357445 else (if b < 45 then 7064915208846900351389892 else 6810201658974081921417469)) else (if b < 48 then (if b < 47 then 7036875744209874274808254 else 5830476705306788065440326) else (if b < 49 then 6728025456617713618369591 else 8827781636317694113880598))))))

theorem alpha_row_643 : alphaRow 643 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 643 380000000000000000000000000 alphaValues643
  · intro b
    fin_cases b
    · exact alpha_part_643_0
    · exact alpha_part_643_1
    · exact alpha_part_643_2
    · exact alpha_part_643_3
    · exact alpha_part_643_4
    · exact alpha_part_643_5
    · exact alpha_part_643_6
    · exact alpha_part_643_7
    · exact alpha_part_643_8
    · exact alpha_part_643_9
    · exact alpha_part_643_10
    · exact alpha_part_643_11
    · exact alpha_part_643_12
    · exact alpha_part_643_13
    · exact alpha_part_643_14
    · exact alpha_part_643_15
    · exact alpha_part_643_16
    · exact alpha_part_643_17
    · exact alpha_part_643_18
    · exact alpha_part_643_19
    · exact alpha_part_643_20
    · exact alpha_part_643_21
    · exact alpha_part_643_22
    · exact alpha_part_643_23
    · exact alpha_part_643_24
    · exact alpha_part_643_25
    · exact alpha_part_643_26
    · exact alpha_part_643_27
    · exact alpha_part_643_28
    · exact alpha_part_643_29
    · exact alpha_part_643_30
    · exact alpha_part_643_31
    · exact alpha_part_643_32
    · exact alpha_part_643_33
    · exact alpha_part_643_34
    · exact alpha_part_643_35
    · exact alpha_part_643_36
    · exact alpha_part_643_37
    · exact alpha_part_643_38
    · exact alpha_part_643_39
    · exact alpha_part_643_40
    · exact alpha_part_643_41
    · exact alpha_part_643_42
    · exact alpha_part_643_43
    · exact alpha_part_643_44
    · exact alpha_part_643_45
    · exact alpha_part_643_46
    · exact alpha_part_643_47
    · exact alpha_part_643_48
    · exact alpha_part_643_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
