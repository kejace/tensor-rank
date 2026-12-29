module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized152 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1188739118130773109978649 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r982 col / rDen col % 65536))) + (1407268416631383135498386 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r992 col / rDen col % 65536))) + (1143940252017250161364211 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1002 col / rDen col % 65536))) + (1213917305129436811620228 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1012 col / rDen col % 65536))) + (1189446636518111835181336 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1022 col / rDen col % 65536))) + (1125948051871261268090876 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1032 col / rDen col % 65536))) + (1255259517539292738288302 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1042 col / rDen col % 65536))) + (1301740166919591688467008 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1052 col / rDen col % 65536))) + (1254983029754833198253462 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1062 col / rDen col % 65536))) + (1201710023101220567010672 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1072 col / rDen col % 65536))) + (1010132637297123952977376 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1082 col / rDen col % 65536))) + (1129938267854100751854952 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1092 col / rDen col % 65536))) + (1218086701993818529605330 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1102 col / rDen col % 65536))) + (1220954543159034449742308 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1112 col / rDen col % 65536))) + (1266448080118990063498784 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1122 col / rDen col % 65536))) + (1203415647194138898089294 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1132 col / rDen col % 65536))) + (1214206868689811321088867 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1142 col / rDen col % 65536))) + (1223101509361889453819912 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1152 col / rDen col % 65536))) + (1231795186029966421056176 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1162 col / rDen col % 65536))) + (1198378065899000141219456 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1172 col / rDen col % 65536))) + (1489278551269546861599526 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1182 col / rDen col % 65536))) + (1213161770944637751698702 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1192 col / rDen col % 65536))) + (1347010172485830230202906 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1202 col / rDen col % 65536))) + (1141100483932209148447512 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1212 col / rDen col % 65536))) + (1198195763909189558643859 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1222 col / rDen col % 65536))) + (1138426271861060770655908 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1232 col / rDen col % 65536))) + (1310792879281591683959126 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1242 col / rDen col % 65536))) + (1267420012909270432408354 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1252 col / rDen col % 65536))) + (1034148707594844776207779 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1262 col / rDen col % 65536))) + (1103992919523368786458878 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1272 col / rDen col % 65536))) + (1216355422004473586829136 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1282 col / rDen col % 65536))) + (1147354009210860674862728 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1292 col / rDen col % 65536))) + (884814282052858951990249 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1302 col / rDen col % 65536))) + (1221546450472576909281976 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1312 col / rDen col % 65536))) + (1139146251353637112919936 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1322 col / rDen col % 65536))) + (1007887447251692871918176 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1332 col / rDen col % 65536))) + (1414803898434152166906144 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1342 col / rDen col % 65536))) + (1149401674359934899608765 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1352 col / rDen col % 65536))) + (1190009063432889480128201 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1362 col / rDen col % 65536))) + (1229365938017619571143888 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1372 col / rDen col % 65536))) + (1316955504017367123678292 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1382 col / rDen col % 65536))) + (1018857705822362497403248 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1392 col / rDen col % 65536))) + (1217246586053540886386334 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1402 col / rDen col % 65536))) + (1216513585188765952262200 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1412 col / rDen col % 65536))) + (1209553530600209381549894 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1422 col / rDen col % 65536))) + (1037657631319429663434121 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1432 col / rDen col % 65536))) + (1513657990245107630018176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1442 col / rDen col % 65536))) + (1197103907780873495907900 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1452 col / rDen col % 65536))) + (1221867712103064777399583 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177422172173046977204118756 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_152 (col : Nat) : specialized152 col = jrNat 152 col := by
  rfl

def alphaSpecial152 (b : Nat) : Nat :=
  sumNat (fun j => (specialized152 (20*b+j) - if 152 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_152 (b : Nat) : alphaPart 152 b = alphaSpecial152 b := by
  unfold alphaPart alphaSpecial152
  simp only [specialized_correct_152]

theorem alpha_part_152_0 : alphaPart 152 0 = 6266557196957779010715405 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_1 : alphaPart 152 1 = 4898210577029890735742981 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_2 : alphaPart 152 2 = 4546860123592102118752206 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_3 : alphaPart 152 3 = 4865928972505161440965967 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_4 : alphaPart 152 4 = 4620507151108555815357724 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_5 : alphaPart 152 5 = 4425397204719657100054410 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_6 : alphaPart 152 6 = 5682947296231539244599832 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_7 : alphaPart 152 7 = 7169569917106896561674154 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_8 : alphaPart 152 8 = 4448556045602016653349852 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_9 : alphaPart 152 9 = 4929074652226886552172434 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_10 : alphaPart 152 10 = 5537745155274457035441368 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_11 : alphaPart 152 11 = 4812933984180168993971792 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_12 : alphaPart 152 12 = 3888055314193298301754033 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_13 : alphaPart 152 13 = 6892387696855106766242284 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_14 : alphaPart 152 14 = 4562114609189751385526299 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_15 : alphaPart 152 15 = 5795084105172376711855760 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_16 : alphaPart 152 16 = 5930521547491396741365457 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_17 : alphaPart 152 17 = 4163772758903348127284066 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_18 : alphaPart 152 18 = 5805785416976362212486254 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_19 : alphaPart 152 19 = 5138034852480632248215649 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_20 : alphaPart 152 20 = 6510408438594187163115880 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_21 : alphaPart 152 21 = 5799324039394531003879507 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_22 : alphaPart 152 22 = 6668096691803974313684967 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_23 : alphaPart 152 23 = 6270061204662401874987473 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_24 : alphaPart 152 24 = 4996159568702439749721815 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_25 : alphaPart 152 25 = 7589120224755078383704830 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_26 : alphaPart 152 26 = 6054485420867179570016277 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_27 : alphaPart 152 27 = 6051533618720489165771047 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_28 : alphaPart 152 28 = 5126752151145852630745338 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_29 : alphaPart 152 29 = 5553992925743695901605282 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_30 : alphaPart 152 30 = 6437138071030868325443331 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_31 : alphaPart 152 31 = 6839387776078277463896077 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_32 : alphaPart 152 32 = 5179048251499245664349020 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_33 : alphaPart 152 33 = 4205932244801078348892834 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_34 : alphaPart 152 34 = 4814229025811951166414159 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_35 : alphaPart 152 35 = 6089054912069941100379781 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_36 : alphaPart 152 36 = 4476180354401661741105534 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_37 : alphaPart 152 37 = 4658660235520855284950015 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_38 : alphaPart 152 38 = 4183062145465023105839982 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_39 : alphaPart 152 39 = 5203388120358062748367411 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_40 : alphaPart 152 40 = 4367378509960832791064470 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_41 : alphaPart 152 41 = 6106408193313402541826059 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_42 : alphaPart 152 42 = 6650606031923405580765818 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_43 : alphaPart 152 43 = 4187335818907741018837712 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_44 : alphaPart 152 44 = 6379753219975580636048813 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_45 : alphaPart 152 45 = 4007820206770308460897979 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_46 : alphaPart 152 46 = 3682411944248740094799529 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_47 : alphaPart 152 47 = 4813858446775811008438301 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_48 : alphaPart 152 48 = 5330616847031208257681573 := by
  rw [alpha_special_eq_152]
  decide +kernel
theorem alpha_part_152_49 : alphaPart 152 49 = 5180501671199008254140786 := by
  rw [alpha_special_eq_152]
  decide +kernel

def alphaValues152 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6266557196957779010715405 else (if b < 2 then 4898210577029890735742981 else 4546860123592102118752206)) else (if b < 4 then 4865928972505161440965967 else (if b < 5 then 4620507151108555815357724 else 4425397204719657100054410))) else (if b < 9 then (if b < 7 then 5682947296231539244599832 else (if b < 8 then 7169569917106896561674154 else 4448556045602016653349852)) else (if b < 10 then 4929074652226886552172434 else (if b < 11 then 5537745155274457035441368 else 4812933984180168993971792)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3888055314193298301754033 else (if b < 14 then 6892387696855106766242284 else 4562114609189751385526299)) else (if b < 16 then 5795084105172376711855760 else (if b < 17 then 5930521547491396741365457 else 4163772758903348127284066))) else (if b < 21 then (if b < 19 then 5805785416976362212486254 else (if b < 20 then 5138034852480632248215649 else 6510408438594187163115880)) else (if b < 23 then (if b < 22 then 5799324039394531003879507 else 6668096691803974313684967) else (if b < 24 then 6270061204662401874987473 else 4996159568702439749721815))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7589120224755078383704830 else (if b < 27 then 6054485420867179570016277 else 6051533618720489165771047)) else (if b < 29 then 5126752151145852630745338 else (if b < 30 then 5553992925743695901605282 else 6437138071030868325443331))) else (if b < 34 then (if b < 32 then 6839387776078277463896077 else (if b < 33 then 5179048251499245664349020 else 4205932244801078348892834)) else (if b < 35 then 4814229025811951166414159 else (if b < 36 then 6089054912069941100379781 else 4476180354401661741105534)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4658660235520855284950015 else (if b < 39 then 4183062145465023105839982 else 5203388120358062748367411)) else (if b < 41 then 4367378509960832791064470 else (if b < 42 then 6106408193313402541826059 else 6650606031923405580765818))) else (if b < 46 then (if b < 44 then 4187335818907741018837712 else (if b < 45 then 6379753219975580636048813 else 4007820206770308460897979)) else (if b < 48 then (if b < 47 then 3682411944248740094799529 else 4813858446775811008438301) else (if b < 49 then 5330616847031208257681573 else 5180501671199008254140786))))))

theorem alpha_row_152 : alphaRow 152 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 152 380000000000000000000000000 alphaValues152
  · intro b
    fin_cases b
    · exact alpha_part_152_0
    · exact alpha_part_152_1
    · exact alpha_part_152_2
    · exact alpha_part_152_3
    · exact alpha_part_152_4
    · exact alpha_part_152_5
    · exact alpha_part_152_6
    · exact alpha_part_152_7
    · exact alpha_part_152_8
    · exact alpha_part_152_9
    · exact alpha_part_152_10
    · exact alpha_part_152_11
    · exact alpha_part_152_12
    · exact alpha_part_152_13
    · exact alpha_part_152_14
    · exact alpha_part_152_15
    · exact alpha_part_152_16
    · exact alpha_part_152_17
    · exact alpha_part_152_18
    · exact alpha_part_152_19
    · exact alpha_part_152_20
    · exact alpha_part_152_21
    · exact alpha_part_152_22
    · exact alpha_part_152_23
    · exact alpha_part_152_24
    · exact alpha_part_152_25
    · exact alpha_part_152_26
    · exact alpha_part_152_27
    · exact alpha_part_152_28
    · exact alpha_part_152_29
    · exact alpha_part_152_30
    · exact alpha_part_152_31
    · exact alpha_part_152_32
    · exact alpha_part_152_33
    · exact alpha_part_152_34
    · exact alpha_part_152_35
    · exact alpha_part_152_36
    · exact alpha_part_152_37
    · exact alpha_part_152_38
    · exact alpha_part_152_39
    · exact alpha_part_152_40
    · exact alpha_part_152_41
    · exact alpha_part_152_42
    · exact alpha_part_152_43
    · exact alpha_part_152_44
    · exact alpha_part_152_45
    · exact alpha_part_152_46
    · exact alpha_part_152_47
    · exact alpha_part_152_48
    · exact alpha_part_152_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
