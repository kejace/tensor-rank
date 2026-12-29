module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized552 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188739118130773109978649 * (r5 col / rDen col % 65536) + 1144896033823572382971642 * (r495 col / rDen col % 65536) + 1233391115637441140849338 * (r982 col / rDen col % 65536))) + (1407268416631383135498386 * (r15 col / rDen col % 65536) + 1167811619754697871071206 * (r505 col / rDen col % 65536) + 1159916811173285676354348 * (r992 col / rDen col % 65536))) + (1143940252017250161364211 * (r25 col / rDen col % 65536) + 1120701656182230429734709 * (r515 col / rDen col % 65536) + 1308557442588340006655271 * (r1002 col / rDen col % 65536))) + (1213917305129436811620228 * (r35 col / rDen col % 65536) + 1203088618427890961356402 * (r525 col / rDen col % 65536) + 1198505520820732498373938 * (r1012 col / rDen col % 65536))) + (1189446636518111835181336 * (r45 col / rDen col % 65536) + 1151239947217957934776030 * (r535 col / rDen col % 65536) + 1217100941186716332792436 * (r1022 col / rDen col % 65536))) + (1125948051871261268090876 * (r55 col / rDen col % 65536) + 1402337612738796431613616 * (r545 col / rDen col % 65536) + 1088641999290019143906676 * (r1032 col / rDen col % 65536))) + (1255259517539292738288302 * (r65 col / rDen col % 65536) + 1272364725852370449277770 * (r555 col / rDen col % 65536) + 1275387258968686838319195 * (r1042 col / rDen col % 65536))) + (1301740166919591688467008 * (r75 col / rDen col % 65536) + 1009186273710942195838976 * (r565 col / rDen col % 65536) + 1033403827291170001443776 * (r1052 col / rDen col % 65536))) + (1254983029754833198253462 * (r85 col / rDen col % 65536) + 1146150036368729242272112 * (r575 col / rDen col % 65536) + 1161616227398872615471720 * (r1062 col / rDen col % 65536))) + (1201710023101220567010672 * (r95 col / rDen col % 65536) + 1221219743921554575031081 * (r585 col / rDen col % 65536) + 1208611142535270593382256 * (r1072 col / rDen col % 65536))) + (1010132637297123952977376 * (r105 col / rDen col % 65536) + 1275810158382821336096896 * (r595 col / rDen col % 65536) + 1074792279065467125642176 * (r1082 col / rDen col % 65536))) + (1129938267854100751854952 * (r115 col / rDen col % 65536) + 1078328002166421273482215 * (r605 col / rDen col % 65536) + 1321974185563050372350680 * (r1092 col / rDen col % 65536))) + (1218086701993818529605330 * (r125 col / rDen col % 65536) + 1184517133991219080365305 * (r615 col / rDen col % 65536) + 1206600077554716994440882 * (r1102 col / rDen col % 65536))) + (1220954543159034449742308 * (r135 col / rDen col % 65536) + 1165531344216331047506532 * (r625 col / rDen col % 65536) + 1183174987052522103875409 * (r1112 col / rDen col % 65536))) + (1266448080118990063498784 * (r145 col / rDen col % 65536) + 1139293543435560613963092 * (r635 col / rDen col % 65536) + 1188226422327806157857064 * (r1122 col / rDen col % 65536))) + (1203415647194138898089294 * (r155 col / rDen col % 65536) + 1150989770373670543736312 * (r645 col / rDen col % 65536) + 1257067505863693818815504 * (r1132 col / rDen col % 65536))) + (1214206868689811321088867 * (r165 col / rDen col % 65536) + 1260006760376456994969560 * (r655 col / rDen col % 65536) + 1229996965091574212500872 * (r1142 col / rDen col % 65536))) + (1223101509361889453819912 * (r175 col / rDen col % 65536) + 1229431325071728978323824 * (r665 col / rDen col % 65536) + 1213205481333588431232184 * (r1152 col / rDen col % 65536))) + (1231795186029966421056176 * (r185 col / rDen col % 65536) + 1149512827487431769808611 * (r675 col / rDen col % 65536) + 1175615314365605643996176 * (r1162 col / rDen col % 65536))) + (1198378065899000141219456 * (r195 col / rDen col % 65536) + 1201416870205699601196936 * (r685 col / rDen col % 65536) + 1210919952113738542555968 * (r1172 col / rDen col % 65536))) + (1489278551269546861599526 * (r205 col / rDen col % 65536) + 1212880985253882574575052 * (r695 col / rDen col % 65536) + 1214168602224456995855026 * (r1182 col / rDen col % 65536))) + (1213161770944637751698702 * (r215 col / rDen col % 65536) + 1189694325392152820816485 * (r705 col / rDen col % 65536) + 1185808114208829925710310 * (r1192 col / rDen col % 65536))) + (1347010172485830230202906 * (r225 col / rDen col % 65536) + 1238346729695071950371436 * (r715 col / rDen col % 65536) + 1280155595849153463564014 * (r1202 col / rDen col % 65536))) + (1141100483932209148447512 * (r235 col / rDen col % 65536) + 1292922900733889011933148 * (r725 col / rDen col % 65536) + 1178170897638320386700328 * (r1212 col / rDen col % 65536))) + (1198195763909189558643859 * (r245 col / rDen col % 65536) + 1089580575909811937449756 * (r735 col / rDen col % 65536) + 1222435155311603962064916 * (r1222 col / rDen col % 65536))) + (1138426271861060770655908 * (r255 col / rDen col % 65536) + 948852934380286884554953 * (r745 col / rDen col % 65536) + 1311309462303529021259140 * (r1232 col / rDen col % 65536))) + (1310792879281591683959126 * (r265 col / rDen col % 65536) + 1208472865910594044588171 * (r755 col / rDen col % 65536) + 1208073935410355589172066 * (r1242 col / rDen col % 65536))) + (1267420012909270432408354 * (r275 col / rDen col % 65536) + 1265547533945223219135662 * (r765 col / rDen col % 65536) + 1299491421280184643628828 * (r1252 col / rDen col % 65536))) + (1034148707594844776207779 * (r285 col / rDen col % 65536) + 1297213026096990304108717 * (r775 col / rDen col % 65536) + 1054164282247975385139943 * (r1262 col / rDen col % 65536))) + (1103992919523368786458878 * (r295 col / rDen col % 65536) + 1117027926054538106143910 * (r785 col / rDen col % 65536) + 1238969231632346819163444 * (r1272 col / rDen col % 65536))) + (1216355422004473586829136 * (r305 col / rDen col % 65536) + 1213615646465700639581896 * (r795 col / rDen col % 65536) + 1209340676898420757080634 * (r1282 col / rDen col % 65536))) + (1147354009210860674862728 * (r315 col / rDen col % 65536) + 1425139680035869520839843 * (r805 col / rDen col % 65536) + 1123087732143966988047832 * (r1292 col / rDen col % 65536))) + (884814282052858951990249 * (r325 col / rDen col % 65536) + 1135548058856461835036197 * (r815 col / rDen col % 65536) + 1308765912238494325394013 * (r1302 col / rDen col % 65536))) + (1221546450472576909281976 * (r335 col / rDen col % 65536) + 1194322429623496035413776 * (r825 col / rDen col % 65536) + 1201013988590192463299064 * (r1312 col / rDen col % 65536))) + (1139146251353637112919936 * (r345 col / rDen col % 65536) + 1121555187747887605302080 * (r835 col / rDen col % 65536) + 1309018071360250863106136 * (r1322 col / rDen col % 65536))) + (1007887447251692871918176 * (r355 col / rDen col % 65536) + 1331875571488528016257826 * (r845 col / rDen col % 65536) + 1012922236948374297984176 * (r1332 col / rDen col % 65536))) + (1414803898434152166906144 * (r365 col / rDen col % 65536) + 1193643816000236148218084 * (r855 col / rDen col % 65536) + 1185087302330144688041760 * (r1342 col / rDen col % 65536))) + (1149401674359934899608765 * (r375 col / rDen col % 65536) + 1154428167968367900685235 * (r865 col / rDen col % 65536) + 1269784395909536530736807 * (r1352 col / rDen col % 65536))) + (1190009063432889480128201 * (r385 col / rDen col % 65536) + 1202303687173852607142626 * (r875 col / rDen col % 65536) + 1271500680774980504419394 * (r1362 col / rDen col % 65536))) + (1229365938017619571143888 * (r395 col / rDen col % 65536) + 1221355528422129495318655 * (r885 col / rDen col % 65536) + 1253324768323061749077808 * (r1372 col / rDen col % 65536))) + (1316955504017367123678292 * (r405 col / rDen col % 65536) + 1111518839514972410026861 * (r895 col / rDen col % 65536) + 1108263345024376366488836 * (r1382 col / rDen col % 65536))) + (1018857705822362497403248 * (r415 col / rDen col % 65536) + 1313713399244243995889524 * (r905 col / rDen col % 65536) + 1119787495421916972658380 * (r1392 col / rDen col % 65536))) + (1217246586053540886386334 * (r425 col / rDen col % 65536) + 1165837352434449636592386 * (r915 col / rDen col % 65536) + 1192050049460160666711356 * (r1402 col / rDen col % 65536))) + (1216513585188765952262200 * (r435 col / rDen col % 65536) + 1232131580968210333302060 * (r925 col / rDen col % 65536) + 1299772684015986810696442 * (r1412 col / rDen col % 65536))) + (1209553530600209381549894 * (r445 col / rDen col % 65536) + 1209697356697243651404232 * (r935 col / rDen col % 65536) + 1208927724565075467887788 * (r1422 col / rDen col % 65536))) + (1037657631319429663434121 * (r455 col / rDen col % 65536) + 1213219620492596464008621 * (r945 col / rDen col % 65536) + 1202809891992371392247317 * (r1432 col / rDen col % 65536))) + (1513657990245107630018176 * (r465 col / rDen col % 65536) + 1247084916609828654722176 * (r955 col / rDen col % 65536) + 1245338555497982742815869 * (r1442 col / rDen col % 65536))) + (1197103907780873495907900 * (r475 col / rDen col % 65536) + 1195332778311605457310236 * (r965 col / rDen col % 65536) + 1304723710355950517086241 * (r1452 col / rDen col % 65536))) + (1221867712103064777399583 * (r485 col / rDen col % 65536) + 1303890738927421067050930 * (r975 col / rDen col % 65536) + 1274708060389561607036238 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176953303750275482325680418 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_552 (col : Nat) : specialized552 col = jrNat 552 col := by
  rfl

def alphaSpecial552 (b : Nat) : Nat :=
  sumNat (fun j => (specialized552 (20*b+j) - if 552 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_552 (b : Nat) : alphaPart 552 b = alphaSpecial552 b := by
  unfold alphaPart alphaSpecial552
  simp only [specialized_correct_552]

theorem alpha_part_552_0 : alphaPart 552 0 = 4802676592326952533208973 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_1 : alphaPart 552 1 = 4432839441085856065643060 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_2 : alphaPart 552 2 = 5549817614461030222182604 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_3 : alphaPart 552 3 = 3500111293199734543809675 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_4 : alphaPart 552 4 = 5663931771742978883358662 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_5 : alphaPart 552 5 = 4273426760273726827946305 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_6 : alphaPart 552 6 = 5609491786443495208342285 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_7 : alphaPart 552 7 = 6793273061620405729864144 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_8 : alphaPart 552 8 = 5051473803876372485093801 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_9 : alphaPart 552 9 = 4852306734071483961549885 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_10 : alphaPart 552 10 = 5374987609053066571533674 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_11 : alphaPart 552 11 = 4153870703731162232877286 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_12 : alphaPart 552 12 = 5523267626141981154985945 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_13 : alphaPart 552 13 = 6050946193700432706445654 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_14 : alphaPart 552 14 = 5210015231571697246148689 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_15 : alphaPart 552 15 = 7046412613682397352988307 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_16 : alphaPart 552 16 = 3892260280670284442403372 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_17 : alphaPart 552 17 = 4565057758013099212678442 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_18 : alphaPart 552 18 = 5259382194494127622887532 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_19 : alphaPart 552 19 = 4648818271631951326077960 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_20 : alphaPart 552 20 = 6581927389357761720367050 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_21 : alphaPart 552 21 = 4221680732503196408478316 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_22 : alphaPart 552 22 = 6259142703933403455225744 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_23 : alphaPart 552 23 = 4968477161007394807685702 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_24 : alphaPart 552 24 = 4379169321064296556065048 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_25 : alphaPart 552 25 = 4179980279884113897102178 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_26 : alphaPart 552 26 = 4666379268268988103412135 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_27 : alphaPart 552 27 = 6633200323465823917980556 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_28 : alphaPart 552 28 = 7355925969009953581507138 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_29 : alphaPart 552 29 = 5429923977964878957672580 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_30 : alphaPart 552 30 = 4889997468044284117543429 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_31 : alphaPart 552 31 = 5170032362027071116343040 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_32 : alphaPart 552 32 = 4259791269907735814241062 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_33 : alphaPart 552 33 = 3340678172587781894647460 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_34 : alphaPart 552 34 = 5180179447946091421525954 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_35 : alphaPart 552 35 = 3328440098740658916191217 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_36 : alphaPart 552 36 = 5876778681991858360238369 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_37 : alphaPart 552 37 = 4763776945370045983442954 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_38 : alphaPart 552 38 = 5958624059676082200597397 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_39 : alphaPart 552 39 = 4210924557950083315526112 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_40 : alphaPart 552 40 = 3940234628401935474099394 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_41 : alphaPart 552 41 = 6104290441231568826364660 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_42 : alphaPart 552 42 = 5274881933618611993369760 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_43 : alphaPart 552 43 = 6335778995803360075450311 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_44 : alphaPart 552 44 = 4839244075954802445903903 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_45 : alphaPart 552 45 = 6112799874504092107621692 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_46 : alphaPart 552 46 = 5353986620670002711601398 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_47 : alphaPart 552 47 = 4272137377181349681309505 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_48 : alphaPart 552 48 = 5741003591559239470232224 := by
  rw [alpha_special_eq_552]
  decide +kernel
theorem alpha_part_552_49 : alphaPart 552 49 = 5501283779317732370240300 := by
  rw [alpha_special_eq_552]
  decide +kernel

def alphaValues552 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4802676592326952533208973 else (if b < 2 then 4432839441085856065643060 else 5549817614461030222182604)) else (if b < 4 then 3500111293199734543809675 else (if b < 5 then 5663931771742978883358662 else 4273426760273726827946305))) else (if b < 9 then (if b < 7 then 5609491786443495208342285 else (if b < 8 then 6793273061620405729864144 else 5051473803876372485093801)) else (if b < 10 then 4852306734071483961549885 else (if b < 11 then 5374987609053066571533674 else 4153870703731162232877286)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5523267626141981154985945 else (if b < 14 then 6050946193700432706445654 else 5210015231571697246148689)) else (if b < 16 then 7046412613682397352988307 else (if b < 17 then 3892260280670284442403372 else 4565057758013099212678442))) else (if b < 21 then (if b < 19 then 5259382194494127622887532 else (if b < 20 then 4648818271631951326077960 else 6581927389357761720367050)) else (if b < 23 then (if b < 22 then 4221680732503196408478316 else 6259142703933403455225744) else (if b < 24 then 4968477161007394807685702 else 4379169321064296556065048))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4179980279884113897102178 else (if b < 27 then 4666379268268988103412135 else 6633200323465823917980556)) else (if b < 29 then 7355925969009953581507138 else (if b < 30 then 5429923977964878957672580 else 4889997468044284117543429))) else (if b < 34 then (if b < 32 then 5170032362027071116343040 else (if b < 33 then 4259791269907735814241062 else 3340678172587781894647460)) else (if b < 35 then 5180179447946091421525954 else (if b < 36 then 3328440098740658916191217 else 5876778681991858360238369)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4763776945370045983442954 else (if b < 39 then 5958624059676082200597397 else 4210924557950083315526112)) else (if b < 41 then 3940234628401935474099394 else (if b < 42 then 6104290441231568826364660 else 5274881933618611993369760))) else (if b < 46 then (if b < 44 then 6335778995803360075450311 else (if b < 45 then 4839244075954802445903903 else 6112799874504092107621692)) else (if b < 48 then (if b < 47 then 5353986620670002711601398 else 4272137377181349681309505) else (if b < 49 then 5741003591559239470232224 else 5501283779317732370240300))))))

theorem alpha_row_552 : alphaRow 552 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 552 380000000000000000000000000 alphaValues552
  · intro b
    fin_cases b
    · exact alpha_part_552_0
    · exact alpha_part_552_1
    · exact alpha_part_552_2
    · exact alpha_part_552_3
    · exact alpha_part_552_4
    · exact alpha_part_552_5
    · exact alpha_part_552_6
    · exact alpha_part_552_7
    · exact alpha_part_552_8
    · exact alpha_part_552_9
    · exact alpha_part_552_10
    · exact alpha_part_552_11
    · exact alpha_part_552_12
    · exact alpha_part_552_13
    · exact alpha_part_552_14
    · exact alpha_part_552_15
    · exact alpha_part_552_16
    · exact alpha_part_552_17
    · exact alpha_part_552_18
    · exact alpha_part_552_19
    · exact alpha_part_552_20
    · exact alpha_part_552_21
    · exact alpha_part_552_22
    · exact alpha_part_552_23
    · exact alpha_part_552_24
    · exact alpha_part_552_25
    · exact alpha_part_552_26
    · exact alpha_part_552_27
    · exact alpha_part_552_28
    · exact alpha_part_552_29
    · exact alpha_part_552_30
    · exact alpha_part_552_31
    · exact alpha_part_552_32
    · exact alpha_part_552_33
    · exact alpha_part_552_34
    · exact alpha_part_552_35
    · exact alpha_part_552_36
    · exact alpha_part_552_37
    · exact alpha_part_552_38
    · exact alpha_part_552_39
    · exact alpha_part_552_40
    · exact alpha_part_552_41
    · exact alpha_part_552_42
    · exact alpha_part_552_43
    · exact alpha_part_552_44
    · exact alpha_part_552_45
    · exact alpha_part_552_46
    · exact alpha_part_552_47
    · exact alpha_part_552_48
    · exact alpha_part_552_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
