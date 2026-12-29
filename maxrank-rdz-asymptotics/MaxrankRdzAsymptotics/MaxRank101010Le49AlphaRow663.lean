module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized663 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r6 col / rDen col % 65536) + 1254442807932346820007140 * (r496 col / rDen col % 65536) + 1432005296273549000145496 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r16 col / rDen col % 65536) + 1192006221232192164293848 * (r506 col / rDen col % 65536) + 1225876500941613040576232 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r26 col / rDen col % 65536) + 1081965810253381669374988 * (r516 col / rDen col % 65536) + 1158833878846050437241313 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r36 col / rDen col % 65536) + 1120721538101416111044234 * (r526 col / rDen col % 65536) + 1065939064528551904423622 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r46 col / rDen col % 65536) + 1169204188883746944087676 * (r536 col / rDen col % 65536) + 993985153543240180956196 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r56 col / rDen col % 65536) + 1378007024691441834975142 * (r546 col / rDen col % 65536) + 1083290205002032708397152 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r66 col / rDen col % 65536) + 1246936611081708644690849 * (r556 col / rDen col % 65536) + 1175390235328798482650705 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r76 col / rDen col % 65536) + 1230235623237797208313446 * (r566 col / rDen col % 65536) + 1212037413080426191052036 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r86 col / rDen col % 65536) + 1224257872678683748149036 * (r576 col / rDen col % 65536) + 1027500907707647121821876 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r96 col / rDen col % 65536) + 1224949195292645955493354 * (r586 col / rDen col % 65536) + 1199362403958578235530803 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r106 col / rDen col % 65536) + 1176050538946871497922926 * (r596 col / rDen col % 65536) + 1159172008190595007868326 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r116 col / rDen col % 65536) + 1397027336444771826819828 * (r606 col / rDen col % 65536) + 1315376380977560777740888 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r126 col / rDen col % 65536) + 1307200776416845067523876 * (r616 col / rDen col % 65536) + 1278113356374123662610886 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r136 col / rDen col % 65536) + 822886749807100077319658 * (r626 col / rDen col % 65536) + 1419533227648620269007182 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r146 col / rDen col % 65536) + 1240665688933926646393057 * (r636 col / rDen col % 65536) + 1223867732985717890032764 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r156 col / rDen col % 65536) + 1270831295267206854410706 * (r646 col / rDen col % 65536) + 1281480795861424507276456 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r166 col / rDen col % 65536) + 1201106115303180413242288 * (r656 col / rDen col % 65536) + 1155046130030570849400910 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r176 col / rDen col % 65536) + 1107433460253450465704760 * (r666 col / rDen col % 65536) + 1089111222062484973844680 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r186 col / rDen col % 65536) + 1220954868977735446379851 * (r676 col / rDen col % 65536) + 1259760585016962143250376 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r196 col / rDen col % 65536) + 1206898012096931423121568 * (r686 col / rDen col % 65536) + 1223468483719731227514944 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r206 col / rDen col % 65536) + 1257781515649605990058005 * (r696 col / rDen col % 65536) + 1209148303887806943722359 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r216 col / rDen col % 65536) + 1183235077488269886205544 * (r706 col / rDen col % 65536) + 1155820479850847904254616 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r226 col / rDen col % 65536) + 1208276024305383154637688 * (r716 col / rDen col % 65536) + 1210122813769583109643348 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r236 col / rDen col % 65536) + 1178991047914164624439414 * (r726 col / rDen col % 65536) + 1160347692120463112407240 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r246 col / rDen col % 65536) + 1219862110794856617568330 * (r736 col / rDen col % 65536) + 1214421725163312258690682 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r256 col / rDen col % 65536) + 1415628992025681805118266 * (r746 col / rDen col % 65536) + 1192180355108241836386786 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r266 col / rDen col % 65536) + 1211256710764189335427111 * (r756 col / rDen col % 65536) + 1208996485151203751622640 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r276 col / rDen col % 65536) + 1218298465471014665189326 * (r766 col / rDen col % 65536) + 1210309775068558247280676 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r286 col / rDen col % 65536) + 1180728171450313988445310 * (r776 col / rDen col % 65536) + 1164788608537619739334891 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r296 col / rDen col % 65536) + 1382142290544724983840225 * (r786 col / rDen col % 65536) + 1186472636038623578455462 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r306 col / rDen col % 65536) + 1205007342263201173197696 * (r796 col / rDen col % 65536) + 1229450421969632466587056 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r316 col / rDen col % 65536) + 1380950538469806846664204 * (r806 col / rDen col % 65536) + 1077760808104464392332618 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r326 col / rDen col % 65536) + 1204796819584916117832868 * (r816 col / rDen col % 65536) + 1202033617155617954506104 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r336 col / rDen col % 65536) + 1152379611715634036998946 * (r826 col / rDen col % 65536) + 1078911287212505859577686 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r346 col / rDen col % 65536) + 1180871649546743917779484 * (r836 col / rDen col % 65536) + 1077078721807734343216294 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r356 col / rDen col % 65536) + 1182315711064481564374336 * (r846 col / rDen col % 65536) + 1212258488691092490868288 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r366 col / rDen col % 65536) + 1151223068262514592550994 * (r856 col / rDen col % 65536) + 1151665349682968151895678 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r376 col / rDen col % 65536) + 1226805103354049383313596 * (r866 col / rDen col % 65536) + 1179464160621427913732296 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r386 col / rDen col % 65536) + 1228773738891666788044024 * (r876 col / rDen col % 65536) + 1121685912507811968215743 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r396 col / rDen col % 65536) + 1187071597939869745027306 * (r886 col / rDen col % 65536) + 1116038506448853773284276 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r406 col / rDen col % 65536) + 1193700774733511583637858 * (r896 col / rDen col % 65536) + 1216699867897529378328319 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r416 col / rDen col % 65536) + 1229739173153843263080844 * (r906 col / rDen col % 65536) + 1247318527435367415952363 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r426 col / rDen col % 65536) + 1186440780016937063458768 * (r916 col / rDen col % 65536) + 1115962408881391740807424 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r436 col / rDen col % 65536) + 1323528501305601913579116 * (r926 col / rDen col % 65536) + 1099720856345910406036116 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r446 col / rDen col % 65536) + 1164658486904405165866472 * (r936 col / rDen col % 65536) + 1021498629390483374704524 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r456 col / rDen col % 65536) + 1218859274657661143104346 * (r946 col / rDen col % 65536) + 1207820884984408373331896 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r466 col / rDen col % 65536) + 1192459523282430895452996 * (r956 col / rDen col % 65536) + 1216958043817450825874096 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r476 col / rDen col % 65536) + 896748022564362925883786 * (r966 col / rDen col % 65536) + 1081774085179753498318995 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r486 col / rDen col % 65536) + 1274570095887603810377550 * (r976 col / rDen col % 65536) + 1139042498232230638894002 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176108513028390208781685753 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_663 (col : Nat) : specialized663 col = jrNat 663 col := by
  rfl

def alphaSpecial663 (b : Nat) : Nat :=
  sumNat (fun j => (specialized663 (20*b+j) - if 663 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_663 (b : Nat) : alphaPart 663 b = alphaSpecial663 b := by
  unfold alphaPart alphaSpecial663
  simp only [specialized_correct_663]

theorem alpha_part_663_0 : alphaPart 663 0 = 6280194510627378426319441 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_1 : alphaPart 663 1 = 5726631565427678176056930 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_2 : alphaPart 663 2 = 6011350667569287852769559 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_3 : alphaPart 663 3 = 4692089719200798592990453 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_4 : alphaPart 663 4 = 5990003813390469669154856 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_5 : alphaPart 663 5 = 4643154488323053815802702 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_6 : alphaPart 663 6 = 4677326407320031851116744 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_7 : alphaPart 663 7 = 6242983865727330819664679 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_8 : alphaPart 663 8 = 7760526000448750278605494 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_9 : alphaPart 663 9 = 5988687631840747679571556 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_10 : alphaPart 663 10 = 5983294858768032134042040 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_11 : alphaPart 663 11 = 5579200296886956154297598 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_12 : alphaPart 663 12 = 5839113385314073944948271 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_13 : alphaPart 663 13 = 6145564064107077648334736 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_14 : alphaPart 663 14 = 5958516089448522258802347 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_15 : alphaPart 663 15 = 5029334450630380104198318 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_16 : alphaPart 663 16 = 4384601878239616625339116 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_17 : alphaPart 663 17 = 5864881757106227214941644 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_18 : alphaPart 663 18 = 5618024786116833718922421 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_19 : alphaPart 663 19 = 3953759787465133926027383 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_20 : alphaPart 663 20 = 5499483741085510116711173 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_21 : alphaPart 663 21 = 4732060776364686431214918 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_22 : alphaPart 663 22 = 7642376185162401421083838 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_23 : alphaPart 663 23 = 5269049152607918740144976 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_24 : alphaPart 663 24 = 4502729600436736608398087 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_25 : alphaPart 663 25 = 4863426279792866709267908 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_26 : alphaPart 663 26 = 5256881095643410319457333 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_27 : alphaPart 663 27 = 5467758489743159450053902 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_28 : alphaPart 663 28 = 5517542654790765201437776 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_29 : alphaPart 663 29 = 5077303611440078364077870 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_30 : alphaPart 663 30 = 4566831304593596899629716 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_31 : alphaPart 663 31 = 4503764500768006183446205 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_32 : alphaPart 663 32 = 5063742179566509188760073 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_33 : alphaPart 663 33 = 5286677872978681481898931 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_34 : alphaPart 663 34 = 4957444949105344030786190 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_35 : alphaPart 663 35 = 5639725214309624214456170 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_36 : alphaPart 663 36 = 6228147438471315923235822 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_37 : alphaPart 663 37 = 7011024011954421339989074 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_38 : alphaPart 663 38 = 5901909499933471044032152 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_39 : alphaPart 663 39 = 3869048958150794853680944 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_40 : alphaPart 663 40 = 5438427099863224067530699 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_41 : alphaPart 663 41 = 6239231869154992015440771 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_42 : alphaPart 663 42 = 6192738488620602819251415 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_43 : alphaPart 663 43 = 4878852083676118202607749 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_44 : alphaPart 663 44 = 8088308101845892040765818 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_45 : alphaPart 663 45 = 6578422069503959344930361 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_46 : alphaPart 663 46 = 5299613182511676185696426 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_47 : alphaPart 663 47 = 6597869266301899861133098 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_48 : alphaPart 663 48 = 6707261140485765505127277 := by
  rw [alpha_special_eq_663]
  decide +kernel
theorem alpha_part_663_49 : alphaPart 663 49 = 3610447190798511536539193 := by
  rw [alpha_special_eq_663]
  decide +kernel

def alphaValues663 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6280194510627378426319441 else (if b < 2 then 5726631565427678176056930 else 6011350667569287852769559)) else (if b < 4 then 4692089719200798592990453 else (if b < 5 then 5990003813390469669154856 else 4643154488323053815802702))) else (if b < 9 then (if b < 7 then 4677326407320031851116744 else (if b < 8 then 6242983865727330819664679 else 7760526000448750278605494)) else (if b < 10 then 5988687631840747679571556 else (if b < 11 then 5983294858768032134042040 else 5579200296886956154297598)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5839113385314073944948271 else (if b < 14 then 6145564064107077648334736 else 5958516089448522258802347)) else (if b < 16 then 5029334450630380104198318 else (if b < 17 then 4384601878239616625339116 else 5864881757106227214941644))) else (if b < 21 then (if b < 19 then 5618024786116833718922421 else (if b < 20 then 3953759787465133926027383 else 5499483741085510116711173)) else (if b < 23 then (if b < 22 then 4732060776364686431214918 else 7642376185162401421083838) else (if b < 24 then 5269049152607918740144976 else 4502729600436736608398087))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4863426279792866709267908 else (if b < 27 then 5256881095643410319457333 else 5467758489743159450053902)) else (if b < 29 then 5517542654790765201437776 else (if b < 30 then 5077303611440078364077870 else 4566831304593596899629716))) else (if b < 34 then (if b < 32 then 4503764500768006183446205 else (if b < 33 then 5063742179566509188760073 else 5286677872978681481898931)) else (if b < 35 then 4957444949105344030786190 else (if b < 36 then 5639725214309624214456170 else 6228147438471315923235822)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7011024011954421339989074 else (if b < 39 then 5901909499933471044032152 else 3869048958150794853680944)) else (if b < 41 then 5438427099863224067530699 else (if b < 42 then 6239231869154992015440771 else 6192738488620602819251415))) else (if b < 46 then (if b < 44 then 4878852083676118202607749 else (if b < 45 then 8088308101845892040765818 else 6578422069503959344930361)) else (if b < 48 then (if b < 47 then 5299613182511676185696426 else 6597869266301899861133098) else (if b < 49 then 6707261140485765505127277 else 3610447190798511536539193))))))

theorem alpha_row_663 : alphaRow 663 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 663 380000000000000000000000000 alphaValues663
  · intro b
    fin_cases b
    · exact alpha_part_663_0
    · exact alpha_part_663_1
    · exact alpha_part_663_2
    · exact alpha_part_663_3
    · exact alpha_part_663_4
    · exact alpha_part_663_5
    · exact alpha_part_663_6
    · exact alpha_part_663_7
    · exact alpha_part_663_8
    · exact alpha_part_663_9
    · exact alpha_part_663_10
    · exact alpha_part_663_11
    · exact alpha_part_663_12
    · exact alpha_part_663_13
    · exact alpha_part_663_14
    · exact alpha_part_663_15
    · exact alpha_part_663_16
    · exact alpha_part_663_17
    · exact alpha_part_663_18
    · exact alpha_part_663_19
    · exact alpha_part_663_20
    · exact alpha_part_663_21
    · exact alpha_part_663_22
    · exact alpha_part_663_23
    · exact alpha_part_663_24
    · exact alpha_part_663_25
    · exact alpha_part_663_26
    · exact alpha_part_663_27
    · exact alpha_part_663_28
    · exact alpha_part_663_29
    · exact alpha_part_663_30
    · exact alpha_part_663_31
    · exact alpha_part_663_32
    · exact alpha_part_663_33
    · exact alpha_part_663_34
    · exact alpha_part_663_35
    · exact alpha_part_663_36
    · exact alpha_part_663_37
    · exact alpha_part_663_38
    · exact alpha_part_663_39
    · exact alpha_part_663_40
    · exact alpha_part_663_41
    · exact alpha_part_663_42
    · exact alpha_part_663_43
    · exact alpha_part_663_44
    · exact alpha_part_663_45
    · exact alpha_part_663_46
    · exact alpha_part_663_47
    · exact alpha_part_663_48
    · exact alpha_part_663_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
