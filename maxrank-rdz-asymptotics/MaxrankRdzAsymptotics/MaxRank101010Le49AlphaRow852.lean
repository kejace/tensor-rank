module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized852 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188739118130773109978649 * (r8 col / rDen col % 65536) + 1192017116796730225542334 * (r495 col / rDen col % 65536) + 1215386506850903388777982 * (r982 col / rDen col % 65536))) + (1407268416631383135498386 * (r18 col / rDen col % 65536) + 1033770510424343540780551 * (r505 col / rDen col % 65536) + 1000136932663220019740926 * (r992 col / rDen col % 65536))) + (1143940252017250161364211 * (r28 col / rDen col % 65536) + 1379173900797627892110968 * (r515 col / rDen col % 65536) + 1016664516401260116284456 * (r1002 col / rDen col % 65536))) + (1213917305129436811620228 * (r38 col / rDen col % 65536) + 1221176845209386128257972 * (r525 col / rDen col % 65536) + 1230795778032214286815028 * (r1012 col / rDen col % 65536))) + (1189446636518111835181336 * (r48 col / rDen col % 65536) + 1306716223763330940215758 * (r535 col / rDen col % 65536) + 1195067167412893460788756 * (r1022 col / rDen col % 65536))) + (1125948051871261268090876 * (r58 col / rDen col % 65536) + 1079095128867618239425608 * (r545 col / rDen col % 65536) + 1289668215030031335031326 * (r1032 col / rDen col % 65536))) + (1255259517539292738288302 * (r68 col / rDen col % 65536) + 1110808043836266845131626 * (r555 col / rDen col % 65536) + 1106133243399481046962251 * (r1042 col / rDen col % 65536))) + (1301740166919591688467008 * (r78 col / rDen col % 65536) + 1129196218251569792142208 * (r565 col / rDen col % 65536) + 1138863086593561216188670 * (r1052 col / rDen col % 65536))) + (1254983029754833198253462 * (r88 col / rDen col % 65536) + 1177577736661890617399406 * (r575 col / rDen col % 65536) + 1185301024437953554306221 * (r1062 col / rDen col % 65536))) + (1201710023101220567010672 * (r98 col / rDen col % 65536) + 1101649822266334406589545 * (r585 col / rDen col % 65536) + 1211671671686601359176560 * (r1072 col / rDen col % 65536))) + (1010132637297123952977376 * (r108 col / rDen col % 65536) + 1218261734837697708069664 * (r595 col / rDen col % 65536) + 1190203060502408828190576 * (r1082 col / rDen col % 65536))) + (1129938267854100751854952 * (r118 col / rDen col % 65536) + 1233818486787669806097802 * (r605 col / rDen col % 65536) + 1187378175075116510916112 * (r1092 col / rDen col % 65536))) + (1218086701993818529605330 * (r128 col / rDen col % 65536) + 1122368582045579696395986 * (r615 col / rDen col % 65536) + 1200678353482693126004516 * (r1102 col / rDen col % 65536))) + (1220954543159034449742308 * (r138 col / rDen col % 65536) + 1172604836752820211373888 * (r625 col / rDen col % 65536) + 1187372487316428741869392 * (r1112 col / rDen col % 65536))) + (1266448080118990063498784 * (r148 col / rDen col % 65536) + 1150379957595101040740188 * (r635 col / rDen col % 65536) + 1191522050501506009243192 * (r1122 col / rDen col % 65536))) + (1203415647194138898089294 * (r158 col / rDen col % 65536) + 1237568246121842823789906 * (r645 col / rDen col % 65536) + 1185125530703190167866716 * (r1132 col / rDen col % 65536))) + (1214206868689811321088867 * (r168 col / rDen col % 65536) + 1236403398546624313621445 * (r655 col / rDen col % 65536) + 1220260459392113021292687 * (r1142 col / rDen col % 65536))) + (1223101509361889453819912 * (r178 col / rDen col % 65536) + 1275386412788927542204300 * (r665 col / rDen col % 65536) + 1222796672836093620428230 * (r1152 col / rDen col % 65536))) + (1231795186029966421056176 * (r188 col / rDen col % 65536) + 1163143588680915903589966 * (r675 col / rDen col % 65536) + 1183257540855590664566176 * (r1162 col / rDen col % 65536))) + (1198378065899000141219456 * (r198 col / rDen col % 65536) + 1230626316510441520999056 * (r685 col / rDen col % 65536) + 1203162874127834349843072 * (r1172 col / rDen col % 65536))) + (1489278551269546861599526 * (r208 col / rDen col % 65536) + 1252093372312175056374238 * (r695 col / rDen col % 65536) + 1266146708759044557975501 * (r1182 col / rDen col % 65536))) + (1213161770944637751698702 * (r218 col / rDen col % 65536) + 1205101880755458231945861 * (r705 col / rDen col % 65536) + 1204329156920953209624486 * (r1192 col / rDen col % 65536))) + (1347010172485830230202906 * (r228 col / rDen col % 65536) + 1242085510354769973652036 * (r715 col / rDen col % 65536) + 1289207406586894224158794 * (r1202 col / rDen col % 65536))) + (1141100483932209148447512 * (r238 col / rDen col % 65536) + 1291671439246843290850180 * (r725 col / rDen col % 65536) + 1178629111184286347708440 * (r1212 col / rDen col % 65536))) + (1198195763909189558643859 * (r248 col / rDen col % 65536) + 1150242562534051941781450 * (r735 col / rDen col % 65536) + 1215568495896343375190398 * (r1222 col / rDen col % 65536))) + (1138426271861060770655908 * (r258 col / rDen col % 65536) + 1150310256812836750536811 * (r745 col / rDen col % 65536) + 1232001177249470471521996 * (r1232 col / rDen col % 65536))) + (1310792879281591683959126 * (r268 col / rDen col % 65536) + 1202822876174363919889526 * (r755 col / rDen col % 65536) + 1197447822923086849199876 * (r1242 col / rDen col % 65536))) + (1267420012909270432408354 * (r278 col / rDen col % 65536) + 1364217346017411964989428 * (r765 col / rDen col % 65536) + 1457312338611836010446440 * (r1252 col / rDen col % 65536))) + (1034148707594844776207779 * (r288 col / rDen col % 65536) + 1295124537000292836765469 * (r775 col / rDen col % 65536) + 1057825263224227812851767 * (r1262 col / rDen col % 65536))) + (1103992919523368786458878 * (r298 col / rDen col % 65536) + 1159473703358308116072438 * (r785 col / rDen col % 65536) + 1225092787607918768446100 * (r1272 col / rDen col % 65536))) + (1216355422004473586829136 * (r308 col / rDen col % 65536) + 1196843669501418602831656 * (r795 col / rDen col % 65536) + 1207857044980191755582898 * (r1282 col / rDen col % 65536))) + (1147354009210860674862728 * (r318 col / rDen col % 65536) + 1094085415868444917864057 * (r805 col / rDen col % 65536) + 1254518089243994388670984 * (r1292 col / rDen col % 65536))) + (884814282052858951990249 * (r328 col / rDen col % 65536) + 1114622035431584525682736 * (r815 col / rDen col % 65536) + 1337238518862107828920496 * (r1302 col / rDen col % 65536))) + (1221546450472576909281976 * (r338 col / rDen col % 65536) + 1236613479464422261015276 * (r825 col / rDen col % 65536) + 1223926452092886083262634 * (r1312 col / rDen col % 65536))) + (1139146251353637112919936 * (r348 col / rDen col % 65536) + 1137137893031415889977184 * (r835 col / rDen col % 65536) + 1291166442880607700476596 * (r1322 col / rDen col % 65536))) + (1007887447251692871918176 * (r358 col / rDen col % 65536) + 1496317483394950169384756 * (r845 col / rDen col % 65536) + 750772835400945720951776 * (r1332 col / rDen col % 65536))) + (1414803898434152166906144 * (r368 col / rDen col % 65536) + 1248887889720136264743374 * (r855 col / rDen col % 65536) + 1271262966167630337325680 * (r1342 col / rDen col % 65536))) + (1149401674359934899608765 * (r378 col / rDen col % 65536) + 1158548290222649809260229 * (r865 col / rDen col % 65536) + 1265183376104424191162353 * (r1352 col / rDen col % 65536))) + (1190009063432889480128201 * (r388 col / rDen col % 65536) + 1222509214994894250513826 * (r875 col / rDen col % 65536) + 1080571533799927317420802 * (r1362 col / rDen col % 65536))) + (1229365938017619571143888 * (r398 col / rDen col % 65536) + 1189544434840748116694253 * (r885 col / rDen col % 65536) + 1139695468220178861314192 * (r1372 col / rDen col % 65536))) + (1316955504017367123678292 * (r408 col / rDen col % 65536) + 1396762365694405845268516 * (r895 col / rDen col % 65536) + 1403040158520645589982416 * (r1382 col / rDen col % 65536))) + (1018857705822362497403248 * (r418 col / rDen col % 65536) + 1316910217111984940122780 * (r905 col / rDen col % 65536) + 1117068098824658295237668 * (r1392 col / rDen col % 65536))) + (1217246586053540886386334 * (r428 col / rDen col % 65536) + 1188934846575641450227981 * (r915 col / rDen col % 65536) + 1201096275231919760623366 * (r1402 col / rDen col % 65536))) + (1216513585188765952262200 * (r438 col / rDen col % 65536) + 1181467038734811733546976 * (r925 col / rDen col % 65536) + 1101429060288074958495376 * (r1412 col / rDen col % 65536))) + (1209553530600209381549894 * (r448 col / rDen col % 65536) + 1373155222975939648837534 * (r935 col / rDen col % 65536) + 1209331307415899144673517 * (r1422 col / rDen col % 65536))) + (1037657631319429663434121 * (r458 col / rDen col % 65536) + 1166430575768454386005521 * (r945 col / rDen col % 65536) + 1269454438206844286512537 * (r1432 col / rDen col % 65536))) + (1513657990245107630018176 * (r468 col / rDen col % 65536) + 1285674579031539108658176 * (r955 col / rDen col % 65536) + 1282162151867841531888472 * (r1442 col / rDen col % 65536))) + (1197103907780873495907900 * (r478 col / rDen col % 65536) + 1190871683488776031919540 * (r965 col / rDen col % 65536) + 1336163582044490321488587 * (r1452 col / rDen col % 65536))) + (1221867712103064777399583 * (r488 col / rDen col % 65536) + 1185105987474460341926518 * (r975 col / rDen col % 65536) + 1192425811565320023870602 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177277714292063650251711180 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_852 (col : Nat) : specialized852 col = jrNat 852 col := by
  rfl

def alphaSpecial852 (b : Nat) : Nat :=
  sumNat (fun j => (specialized852 (20*b+j) - if 852 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_852 (b : Nat) : alphaPart 852 b = alphaSpecial852 b := by
  unfold alphaPart alphaSpecial852
  simp only [specialized_correct_852]

theorem alpha_part_852_0 : alphaPart 852 0 = 4983545311470290447525828 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_1 : alphaPart 852 1 = 6778601520837401781975598 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_2 : alphaPart 852 2 = 4252732600198663680438114 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_3 : alphaPart 852 3 = 5510777982863351206114024 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_4 : alphaPart 852 4 = 5393366002096888948159306 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_5 : alphaPart 852 5 = 5682447599555635614518432 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_6 : alphaPart 852 6 = 6021939880801246262762929 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_7 : alphaPart 852 7 = 4386569881569298084946008 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_8 : alphaPart 852 8 = 8108968600167140496839345 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_9 : alphaPart 852 9 = 5673559415851187583093969 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_10 : alphaPart 852 10 = 6711651152621468322258801 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_11 : alphaPart 852 11 = 7126461745011724925349459 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_12 : alphaPart 852 12 = 5515447688255730461352887 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_13 : alphaPart 852 13 = 3921914479996618136237565 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_14 : alphaPart 852 14 = 6863445794587349333637611 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_15 : alphaPart 852 15 = 5259963637570879596522170 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_16 : alphaPart 852 16 = 6322748014383916673740451 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_17 : alphaPart 852 17 = 4405897575264613294500672 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_18 : alphaPart 852 18 = 6243596139256350270948788 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_19 : alphaPart 852 19 = 4130272680921591307791319 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_20 : alphaPart 852 20 = 5996396785202542366579192 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_21 : alphaPart 852 21 = 6683332103620643232769548 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_22 : alphaPart 852 22 = 6238174624114979682137354 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_23 : alphaPart 852 23 = 7429988980673362204873685 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_24 : alphaPart 852 24 = 4560815811668097404893295 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_25 : alphaPart 852 25 = 4552621394334009282878468 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_26 : alphaPart 852 26 = 5954390287287632357548297 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_27 : alphaPart 852 27 = 5786046812693994849236003 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_28 : alphaPart 852 28 = 4344044332337564814587220 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_29 : alphaPart 852 29 = 6353576109160665623414154 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_30 : alphaPart 852 30 = 5733978784966755668871282 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_31 : alphaPart 852 31 = 5627899975754212345995844 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_32 : alphaPart 852 32 = 6196251802657780859772081 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_33 : alphaPart 852 33 = 6524061642273159296573954 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_34 : alphaPart 852 34 = 6007205400603010332708200 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_35 : alphaPart 852 35 = 6162900379108312060044205 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_36 : alphaPart 852 36 = 5897522208644873062117028 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_37 : alphaPart 852 37 = 6489861826234610590716451 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_38 : alphaPart 852 38 = 6353946144798546108320794 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_39 : alphaPart 852 39 = 5134266992143699791398117 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_40 : alphaPart 852 40 = 4226738476517714415758164 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_41 : alphaPart 852 41 = 5754248250611382266565230 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_42 : alphaPart 852 42 = 5497850862108435184253957 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_43 : alphaPart 852 43 = 5266606145395448659245672 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_44 : alphaPart 852 44 = 4528436754187475424060846 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_45 : alphaPart 852 45 = 5633976828647176692467496 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_46 : alphaPart 852 46 = 5361142845806297417391822 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_47 : alphaPart 852 47 = 6025881471738518500784631 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_48 : alphaPart 852 48 = 5352763067618009815551416 := by
  rw [alpha_special_eq_852]
  decide +kernel
theorem alpha_part_852_49 : alphaPart 852 49 = 7443092420775516385389224 := by
  rw [alpha_special_eq_852]
  decide +kernel

def alphaValues852 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4983545311470290447525828 else (if b < 2 then 6778601520837401781975598 else 4252732600198663680438114)) else (if b < 4 then 5510777982863351206114024 else (if b < 5 then 5393366002096888948159306 else 5682447599555635614518432))) else (if b < 9 then (if b < 7 then 6021939880801246262762929 else (if b < 8 then 4386569881569298084946008 else 8108968600167140496839345)) else (if b < 10 then 5673559415851187583093969 else (if b < 11 then 6711651152621468322258801 else 7126461745011724925349459)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5515447688255730461352887 else (if b < 14 then 3921914479996618136237565 else 6863445794587349333637611)) else (if b < 16 then 5259963637570879596522170 else (if b < 17 then 6322748014383916673740451 else 4405897575264613294500672))) else (if b < 21 then (if b < 19 then 6243596139256350270948788 else (if b < 20 then 4130272680921591307791319 else 5996396785202542366579192)) else (if b < 23 then (if b < 22 then 6683332103620643232769548 else 6238174624114979682137354) else (if b < 24 then 7429988980673362204873685 else 4560815811668097404893295))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4552621394334009282878468 else (if b < 27 then 5954390287287632357548297 else 5786046812693994849236003)) else (if b < 29 then 4344044332337564814587220 else (if b < 30 then 6353576109160665623414154 else 5733978784966755668871282))) else (if b < 34 then (if b < 32 then 5627899975754212345995844 else (if b < 33 then 6196251802657780859772081 else 6524061642273159296573954)) else (if b < 35 then 6007205400603010332708200 else (if b < 36 then 6162900379108312060044205 else 5897522208644873062117028)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6489861826234610590716451 else (if b < 39 then 6353946144798546108320794 else 5134266992143699791398117)) else (if b < 41 then 4226738476517714415758164 else (if b < 42 then 5754248250611382266565230 else 5497850862108435184253957))) else (if b < 46 then (if b < 44 then 5266606145395448659245672 else (if b < 45 then 4528436754187475424060846 else 5633976828647176692467496)) else (if b < 48 then (if b < 47 then 5361142845806297417391822 else 6025881471738518500784631) else (if b < 49 then 5352763067618009815551416 else 7443092420775516385389224))))))

theorem alpha_row_852 : alphaRow 852 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 852 380000000000000000000000000 alphaValues852
  · intro b
    fin_cases b
    · exact alpha_part_852_0
    · exact alpha_part_852_1
    · exact alpha_part_852_2
    · exact alpha_part_852_3
    · exact alpha_part_852_4
    · exact alpha_part_852_5
    · exact alpha_part_852_6
    · exact alpha_part_852_7
    · exact alpha_part_852_8
    · exact alpha_part_852_9
    · exact alpha_part_852_10
    · exact alpha_part_852_11
    · exact alpha_part_852_12
    · exact alpha_part_852_13
    · exact alpha_part_852_14
    · exact alpha_part_852_15
    · exact alpha_part_852_16
    · exact alpha_part_852_17
    · exact alpha_part_852_18
    · exact alpha_part_852_19
    · exact alpha_part_852_20
    · exact alpha_part_852_21
    · exact alpha_part_852_22
    · exact alpha_part_852_23
    · exact alpha_part_852_24
    · exact alpha_part_852_25
    · exact alpha_part_852_26
    · exact alpha_part_852_27
    · exact alpha_part_852_28
    · exact alpha_part_852_29
    · exact alpha_part_852_30
    · exact alpha_part_852_31
    · exact alpha_part_852_32
    · exact alpha_part_852_33
    · exact alpha_part_852_34
    · exact alpha_part_852_35
    · exact alpha_part_852_36
    · exact alpha_part_852_37
    · exact alpha_part_852_38
    · exact alpha_part_852_39
    · exact alpha_part_852_40
    · exact alpha_part_852_41
    · exact alpha_part_852_42
    · exact alpha_part_852_43
    · exact alpha_part_852_44
    · exact alpha_part_852_45
    · exact alpha_part_852_46
    · exact alpha_part_852_47
    · exact alpha_part_852_48
    · exact alpha_part_852_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
