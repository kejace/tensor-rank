module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized162 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177998803171856735554852674 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_162 (col : Nat) : specialized162 col = jrNat 162 col := by
  rfl

def alphaSpecial162 (b : Nat) : Nat :=
  sumNat (fun j => (specialized162 (20*b+j) - if 162 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_162 (b : Nat) : alphaPart 162 b = alphaSpecial162 b := by
  unfold alphaPart alphaSpecial162
  simp only [specialized_correct_162]

theorem alpha_part_162_0 : alphaPart 162 0 = 4093364793143598086873403 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_1 : alphaPart 162 1 = 5212264899875516312445316 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_2 : alphaPart 162 2 = 5340798126394601965193978 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_3 : alphaPart 162 3 = 5521483364739660849069983 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_4 : alphaPart 162 4 = 5711777269932101809227843 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_5 : alphaPart 162 5 = 5304072737366191471057435 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_6 : alphaPart 162 6 = 3984240386176083421297026 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_7 : alphaPart 162 7 = 2719426701308200942835749 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_8 : alphaPart 162 8 = 3671319560010833064431374 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_9 : alphaPart 162 9 = 4201999507868432332777413 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_10 : alphaPart 162 10 = 4777101574014963671495306 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_11 : alphaPart 162 11 = 6746781782054662909819646 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_12 : alphaPart 162 12 = 6099744299268600550190937 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_13 : alphaPart 162 13 = 6529159428548775647055761 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_14 : alphaPart 162 14 = 5819286317585832208116366 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_15 : alphaPart 162 15 = 5410840377243521432381480 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_16 : alphaPart 162 16 = 5681002633067841963003364 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_17 : alphaPart 162 17 = 5738308744121143593466192 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_18 : alphaPart 162 18 = 5929332072382486854608027 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_19 : alphaPart 162 19 = 6943554927904313011630625 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_20 : alphaPart 162 20 = 5075680925745213078770588 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_21 : alphaPart 162 21 = 6273999096120705485000836 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_22 : alphaPart 162 22 = 5416026030342114712941506 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_23 : alphaPart 162 23 = 4894472711888373862780144 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_24 : alphaPart 162 24 = 5629016895409521090855122 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_25 : alphaPart 162 25 = 4539941410089371351975840 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_26 : alphaPart 162 26 = 4774303115482033506295668 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_27 : alphaPart 162 27 = 6243412328308805645996581 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_28 : alphaPart 162 28 = 4157147806424446103577876 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_29 : alphaPart 162 29 = 5163046304123240414688860 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_30 : alphaPart 162 30 = 4357769867780082898934172 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_31 : alphaPart 162 31 = 5623742782979181737099758 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_32 : alphaPart 162 32 = 6559532054758546993681158 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_33 : alphaPart 162 33 = 4995995186579752430159937 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_34 : alphaPart 162 34 = 4911139125618046625816121 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_35 : alphaPart 162 35 = 4201957112526001780131511 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_36 : alphaPart 162 36 = 5946272319287955355111047 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_37 : alphaPart 162 37 = 6219909432463354588152450 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_38 : alphaPart 162 38 = 4765097520966011793167419 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_39 : alphaPart 162 39 = 6745760043031347469136748 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_40 : alphaPart 162 40 = 4183242833136130675234551 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_41 : alphaPart 162 41 = 5452490332694768773877355 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_42 : alphaPart 162 42 = 4581873832395616537524277 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_43 : alphaPart 162 43 = 6451155986831598846751541 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_44 : alphaPart 162 44 = 5869073395368784879822609 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_45 : alphaPart 162 45 = 6224374232342197846542292 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_46 : alphaPart 162 46 = 4326283351833510485354491 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_47 : alphaPart 162 47 = 4633215534476275537405297 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_48 : alphaPart 162 48 = 5576494433503931357603304 := by
  rw [alpha_special_eq_162]
  decide +kernel
theorem alpha_part_162_49 : alphaPart 162 49 = 5696007478254448824861863 := by
  rw [alpha_special_eq_162]
  decide +kernel

def alphaValues162 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4093364793143598086873403 else (if b < 2 then 5212264899875516312445316 else 5340798126394601965193978)) else (if b < 4 then 5521483364739660849069983 else (if b < 5 then 5711777269932101809227843 else 5304072737366191471057435))) else (if b < 9 then (if b < 7 then 3984240386176083421297026 else (if b < 8 then 2719426701308200942835749 else 3671319560010833064431374)) else (if b < 10 then 4201999507868432332777413 else (if b < 11 then 4777101574014963671495306 else 6746781782054662909819646)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6099744299268600550190937 else (if b < 14 then 6529159428548775647055761 else 5819286317585832208116366)) else (if b < 16 then 5410840377243521432381480 else (if b < 17 then 5681002633067841963003364 else 5738308744121143593466192))) else (if b < 21 then (if b < 19 then 5929332072382486854608027 else (if b < 20 then 6943554927904313011630625 else 5075680925745213078770588)) else (if b < 23 then (if b < 22 then 6273999096120705485000836 else 5416026030342114712941506) else (if b < 24 then 4894472711888373862780144 else 5629016895409521090855122))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4539941410089371351975840 else (if b < 27 then 4774303115482033506295668 else 6243412328308805645996581)) else (if b < 29 then 4157147806424446103577876 else (if b < 30 then 5163046304123240414688860 else 4357769867780082898934172))) else (if b < 34 then (if b < 32 then 5623742782979181737099758 else (if b < 33 then 6559532054758546993681158 else 4995995186579752430159937)) else (if b < 35 then 4911139125618046625816121 else (if b < 36 then 4201957112526001780131511 else 5946272319287955355111047)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6219909432463354588152450 else (if b < 39 then 4765097520966011793167419 else 6745760043031347469136748)) else (if b < 41 then 4183242833136130675234551 else (if b < 42 then 5452490332694768773877355 else 4581873832395616537524277))) else (if b < 46 then (if b < 44 then 6451155986831598846751541 else (if b < 45 then 5869073395368784879822609 else 6224374232342197846542292)) else (if b < 48 then (if b < 47 then 4326283351833510485354491 else 4633215534476275537405297) else (if b < 49 then 5576494433503931357603304 else 5696007478254448824861863))))))

theorem alpha_row_162 : alphaRow 162 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 162 380000000000000000000000000 alphaValues162
  · intro b
    fin_cases b
    · exact alpha_part_162_0
    · exact alpha_part_162_1
    · exact alpha_part_162_2
    · exact alpha_part_162_3
    · exact alpha_part_162_4
    · exact alpha_part_162_5
    · exact alpha_part_162_6
    · exact alpha_part_162_7
    · exact alpha_part_162_8
    · exact alpha_part_162_9
    · exact alpha_part_162_10
    · exact alpha_part_162_11
    · exact alpha_part_162_12
    · exact alpha_part_162_13
    · exact alpha_part_162_14
    · exact alpha_part_162_15
    · exact alpha_part_162_16
    · exact alpha_part_162_17
    · exact alpha_part_162_18
    · exact alpha_part_162_19
    · exact alpha_part_162_20
    · exact alpha_part_162_21
    · exact alpha_part_162_22
    · exact alpha_part_162_23
    · exact alpha_part_162_24
    · exact alpha_part_162_25
    · exact alpha_part_162_26
    · exact alpha_part_162_27
    · exact alpha_part_162_28
    · exact alpha_part_162_29
    · exact alpha_part_162_30
    · exact alpha_part_162_31
    · exact alpha_part_162_32
    · exact alpha_part_162_33
    · exact alpha_part_162_34
    · exact alpha_part_162_35
    · exact alpha_part_162_36
    · exact alpha_part_162_37
    · exact alpha_part_162_38
    · exact alpha_part_162_39
    · exact alpha_part_162_40
    · exact alpha_part_162_41
    · exact alpha_part_162_42
    · exact alpha_part_162_43
    · exact alpha_part_162_44
    · exact alpha_part_162_45
    · exact alpha_part_162_46
    · exact alpha_part_162_47
    · exact alpha_part_162_48
    · exact alpha_part_162_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
