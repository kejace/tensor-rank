module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized142 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1163436142853573405472389 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r494 col / rDen col % 65536) + 1313544126921541014179008 * (r982 col / rDen col % 65536))) + (1282773038103565884908351 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r504 col / rDen col % 65536) + 1217790228550474591561076 * (r992 col / rDen col % 65536))) + (1318530653408443706316627 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r514 col / rDen col % 65536) + 1231569201613101208725095 * (r1002 col / rDen col % 65536))) + (1193802814642427880370092 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r524 col / rDen col % 65536) + 1317830344913565670271018 * (r1012 col / rDen col % 65536))) + (1106180072779060209173674 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r534 col / rDen col % 65536) + 1316172842165353725443350 * (r1022 col / rDen col % 65536))) + (970449428916709118067740 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r544 col / rDen col % 65536) + 1313428506017986457092899 * (r1032 col / rDen col % 65536))) + (1255246529136402419670380 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r554 col / rDen col % 65536) + 1158248637161309828542390 * (r1042 col / rDen col % 65536))) + (1339756284886089192823040 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r564 col / rDen col % 65536) + 1121816537001409012454016 * (r1052 col / rDen col % 65536))) + (1279777861261032259821136 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r574 col / rDen col % 65536) + 1057843253338846721317696 * (r1062 col / rDen col % 65536))) + (1152943077094294603014520 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r584 col / rDen col % 65536) + 1239820709857723297091848 * (r1072 col / rDen col % 65536))) + (1160460743656058823090424 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r594 col / rDen col % 65536) + 1198803153793421908970440 * (r1082 col / rDen col % 65536))) + (998197750390759931850358 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r604 col / rDen col % 65536) + 1185062604692795899806616 * (r1092 col / rDen col % 65536))) + (1137564366329710432782375 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r614 col / rDen col % 65536) + 1063334358491415794735429 * (r1102 col / rDen col % 65536))) + (1189530262588107884629000 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r624 col / rDen col % 65536) + 1234002279663355837891036 * (r1112 col / rDen col % 65536))) + (1290179372354137513419076 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r634 col / rDen col % 65536) + 1209825590622950805181576 * (r1122 col / rDen col % 65536))) + (1206329557786341977958841 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r644 col / rDen col % 65536) + 1218379684970651832508756 * (r1132 col / rDen col % 65536))) + (1190826625040105645790980 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r654 col / rDen col % 65536) + 1282103028485843625255228 * (r1142 col / rDen col % 65536))) + (1120570223744456255837052 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r664 col / rDen col % 65536) + 1389419142983784458069430 * (r1152 col / rDen col % 65536))) + (1271346544430063858346846 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r674 col / rDen col % 65536) + 1311459190395003139606568 * (r1162 col / rDen col % 65536))) + (1126942867934273233436176 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r684 col / rDen col % 65536) + 1026037700581791259097176 * (r1172 col / rDen col % 65536))) + (898540890801996893541196 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r694 col / rDen col % 65536) + 1194700747817261149994116 * (r1182 col / rDen col % 65536))) + (1226300715849146265638587 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r704 col / rDen col % 65536) + 1265363082250982485380019 * (r1192 col / rDen col % 65536))) + (1174602788269172293014806 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r714 col / rDen col % 65536) + 1129116242758067569705131 * (r1202 col / rDen col % 65536))) + (1220525367753600832224878 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r724 col / rDen col % 65536) + 1207103597008621880389003 * (r1212 col / rDen col % 65536))) + (1162344376004035228868272 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r734 col / rDen col % 65536) + 1126897443718840279746144 * (r1222 col / rDen col % 65536))) + (1100886886521602452076398 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r744 col / rDen col % 65536) + 1279221114486980134980622 * (r1232 col / rDen col % 65536))) + (1200693504591929110222366 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r754 col / rDen col % 65536) + 1203834768366921493657600 * (r1242 col / rDen col % 65536))) + (1175885736199040233828415 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r764 col / rDen col % 65536) + 1216932382573912180806213 * (r1252 col / rDen col % 65536))) + (1179701305324063429424389 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r774 col / rDen col % 65536) + 1211642256932684171444827 * (r1262 col / rDen col % 65536))) + (1661301381735083810976882 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r784 col / rDen col % 65536) + 1202802008380092443306916 * (r1272 col / rDen col % 65536))) + (1077489214249915422293536 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r794 col / rDen col % 65536) + 972119996390554250913360 * (r1282 col / rDen col % 65536))) + (974081159480728105505942 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r804 col / rDen col % 65536) + 1348386183415987224908200 * (r1292 col / rDen col % 65536))) + (1352244655659495278932780 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r814 col / rDen col % 65536) + 1048387747062317880605916 * (r1302 col / rDen col % 65536))) + (1179081433486482017082376 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r824 col / rDen col % 65536) + 1285302884397630950500388 * (r1312 col / rDen col % 65536))) + (1191310129421868676871840 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r834 col / rDen col % 65536) + 1188290498499332960125219 * (r1322 col / rDen col % 65536))) + (1252963069402245738702506 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r844 col / rDen col % 65536) + 1220050471921922683085452 * (r1332 col / rDen col % 65536))) + (1296503169926635366337964 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r854 col / rDen col % 65536) + 1224031436996771950458878 * (r1342 col / rDen col % 65536))) + (1129100057472255661338228 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r864 col / rDen col % 65536) + 1137548486423571884951752 * (r1352 col / rDen col % 65536))) + (1204787427697699505181076 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r874 col / rDen col % 65536) + 1160142171986002486474696 * (r1362 col / rDen col % 65536))) + (1210642353738862909431767 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r884 col / rDen col % 65536) + 1199033223166078133538114 * (r1372 col / rDen col % 65536))) + (1234194821815489593234871 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r894 col / rDen col % 65536) + 1228483102515069176952211 * (r1382 col / rDen col % 65536))) + (1117411773328288765367764 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r904 col / rDen col % 65536) + 1236635616147990746940482 * (r1392 col / rDen col % 65536))) + (1258238184923693481275610 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r914 col / rDen col % 65536) + 1224519875761294025682690 * (r1402 col / rDen col % 65536))) + (1195535492991519805486612 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r924 col / rDen col % 65536) + 1171642567181267742853753 * (r1412 col / rDen col % 65536))) + (1050622248919069026617400 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r934 col / rDen col % 65536) + 1280956629632893078161188 * (r1422 col / rDen col % 65536))) + (1206376867173124098202656 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r944 col / rDen col % 65536) + 1211627172438440013315296 * (r1432 col / rDen col % 65536))) + (1012014762652239832338176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r954 col / rDen col % 65536) + 1187243914260868667594196 * (r1442 col / rDen col % 65536))) + (1214245372923770688262468 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r964 col / rDen col % 65536) + 1184359983164628829354705 * (r1452 col / rDen col % 65536))) + (1209894405920280460544623 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r974 col / rDen col % 65536) + 1210461839065476677873099 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 175873230151860742464193209 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_142 (col : Nat) : specialized142 col = jrNat 142 col := by
  rfl

def alphaSpecial142 (b : Nat) : Nat :=
  sumNat (fun j => (specialized142 (20*b+j) - if 142 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_142 (b : Nat) : alphaPart 142 b = alphaSpecial142 b := by
  unfold alphaPart alphaSpecial142
  simp only [specialized_correct_142]

theorem alpha_part_142_0 : alphaPart 142 0 = 3797281262605597087543360 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_1 : alphaPart 142 1 = 4078219707193098270167056 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_2 : alphaPart 142 2 = 5699435084975150794563604 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_3 : alphaPart 142 3 = 5245446650789706829813470 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_4 : alphaPart 142 4 = 6145691552233365444745110 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_5 : alphaPart 142 5 = 3733479484836976572229396 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_6 : alphaPart 142 6 = 5064320039310126414163404 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_7 : alphaPart 142 7 = 6495581706782435709516388 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_8 : alphaPart 142 8 = 5278311008869049596133740 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_9 : alphaPart 142 9 = 4498375246873354449021140 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_10 : alphaPart 142 10 = 5459110421496692317585956 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_11 : alphaPart 142 11 = 4144833919386205427019819 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_12 : alphaPart 142 12 = 6269686636289453009255141 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_13 : alphaPart 142 13 = 5812126434011941466354967 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_14 : alphaPart 142 14 = 4353311915118779655944406 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_15 : alphaPart 142 15 = 6695991750008109071000993 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_16 : alphaPart 142 16 = 5348695105424434841448163 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_17 : alphaPart 142 17 = 2803205752887543460680786 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_18 : alphaPart 142 18 = 3510707750779963038398048 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_19 : alphaPart 142 19 = 5853499505263852174973967 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_20 : alphaPart 142 20 = 6314735456858026670696665 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_21 : alphaPart 142 21 = 4129701746225719471052228 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_22 : alphaPart 142 22 = 4267945365036459754199460 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_23 : alphaPart 142 23 = 5402535294811537505646113 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_24 : alphaPart 142 24 = 5691487377499156183442501 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_25 : alphaPart 142 25 = 5602898918150688450177364 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_26 : alphaPart 142 26 = 4692785635970556966910102 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_27 : alphaPart 142 27 = 4705904286725368442739400 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_28 : alphaPart 142 28 = 7209824104305177455646887 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_29 : alphaPart 142 29 = 6284745426390301720273234 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_30 : alphaPart 142 30 = 5944151717648770065504225 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_31 : alphaPart 142 31 = 6647768379865875126131123 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_32 : alphaPart 142 32 = 4506830208235043465223630 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_33 : alphaPart 142 33 = 6028362370492057727789035 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_34 : alphaPart 142 34 = 4799064132238013270370960 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_35 : alphaPart 142 35 = 4016761255374662562808050 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_36 : alphaPart 142 36 = 6148033605617872127701918 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_37 : alphaPart 142 37 = 5859873034871075480443288 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_38 : alphaPart 142 38 = 4459985698651295654646701 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_39 : alphaPart 142 39 = 5361540058623293785091047 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_40 : alphaPart 142 40 = 5202507059174037971434495 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_41 : alphaPart 142 41 = 4512204494592946573291533 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_42 : alphaPart 142 42 = 5965697808849700572693771 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_43 : alphaPart 142 43 = 5017586452222131839887700 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_44 : alphaPart 142 44 = 4753993915695007600655757 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_45 : alphaPart 142 45 = 5520505940287941925025556 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_46 : alphaPart 142 46 = 5770456790894426058669351 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_47 : alphaPart 142 47 = 3797373039126953596639910 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_48 : alphaPart 142 48 = 5076898661003705603831635 := by
  rw [alpha_special_eq_142]
  decide +kernel
theorem alpha_part_142_49 : alphaPart 142 49 = 5446957675345183425283939 := by
  rw [alpha_special_eq_142]
  decide +kernel

def alphaValues142 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3797281262605597087543360 else (if b < 2 then 4078219707193098270167056 else 5699435084975150794563604)) else (if b < 4 then 5245446650789706829813470 else (if b < 5 then 6145691552233365444745110 else 3733479484836976572229396))) else (if b < 9 then (if b < 7 then 5064320039310126414163404 else (if b < 8 then 6495581706782435709516388 else 5278311008869049596133740)) else (if b < 10 then 4498375246873354449021140 else (if b < 11 then 5459110421496692317585956 else 4144833919386205427019819)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6269686636289453009255141 else (if b < 14 then 5812126434011941466354967 else 4353311915118779655944406)) else (if b < 16 then 6695991750008109071000993 else (if b < 17 then 5348695105424434841448163 else 2803205752887543460680786))) else (if b < 21 then (if b < 19 then 3510707750779963038398048 else (if b < 20 then 5853499505263852174973967 else 6314735456858026670696665)) else (if b < 23 then (if b < 22 then 4129701746225719471052228 else 4267945365036459754199460) else (if b < 24 then 5402535294811537505646113 else 5691487377499156183442501))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5602898918150688450177364 else (if b < 27 then 4692785635970556966910102 else 4705904286725368442739400)) else (if b < 29 then 7209824104305177455646887 else (if b < 30 then 6284745426390301720273234 else 5944151717648770065504225))) else (if b < 34 then (if b < 32 then 6647768379865875126131123 else (if b < 33 then 4506830208235043465223630 else 6028362370492057727789035)) else (if b < 35 then 4799064132238013270370960 else (if b < 36 then 4016761255374662562808050 else 6148033605617872127701918)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5859873034871075480443288 else (if b < 39 then 4459985698651295654646701 else 5361540058623293785091047)) else (if b < 41 then 5202507059174037971434495 else (if b < 42 then 4512204494592946573291533 else 5965697808849700572693771))) else (if b < 46 then (if b < 44 then 5017586452222131839887700 else (if b < 45 then 4753993915695007600655757 else 5520505940287941925025556)) else (if b < 48 then (if b < 47 then 5770456790894426058669351 else 3797373039126953596639910) else (if b < 49 then 5076898661003705603831635 else 5446957675345183425283939))))))

theorem alpha_row_142 : alphaRow 142 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 142 380000000000000000000000000 alphaValues142
  · intro b
    fin_cases b
    · exact alpha_part_142_0
    · exact alpha_part_142_1
    · exact alpha_part_142_2
    · exact alpha_part_142_3
    · exact alpha_part_142_4
    · exact alpha_part_142_5
    · exact alpha_part_142_6
    · exact alpha_part_142_7
    · exact alpha_part_142_8
    · exact alpha_part_142_9
    · exact alpha_part_142_10
    · exact alpha_part_142_11
    · exact alpha_part_142_12
    · exact alpha_part_142_13
    · exact alpha_part_142_14
    · exact alpha_part_142_15
    · exact alpha_part_142_16
    · exact alpha_part_142_17
    · exact alpha_part_142_18
    · exact alpha_part_142_19
    · exact alpha_part_142_20
    · exact alpha_part_142_21
    · exact alpha_part_142_22
    · exact alpha_part_142_23
    · exact alpha_part_142_24
    · exact alpha_part_142_25
    · exact alpha_part_142_26
    · exact alpha_part_142_27
    · exact alpha_part_142_28
    · exact alpha_part_142_29
    · exact alpha_part_142_30
    · exact alpha_part_142_31
    · exact alpha_part_142_32
    · exact alpha_part_142_33
    · exact alpha_part_142_34
    · exact alpha_part_142_35
    · exact alpha_part_142_36
    · exact alpha_part_142_37
    · exact alpha_part_142_38
    · exact alpha_part_142_39
    · exact alpha_part_142_40
    · exact alpha_part_142_41
    · exact alpha_part_142_42
    · exact alpha_part_142_43
    · exact alpha_part_142_44
    · exact alpha_part_142_45
    · exact alpha_part_142_46
    · exact alpha_part_142_47
    · exact alpha_part_142_48
    · exact alpha_part_142_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
