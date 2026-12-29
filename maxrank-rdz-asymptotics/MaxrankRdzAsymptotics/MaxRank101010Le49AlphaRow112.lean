module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized112 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176714190370409787381901083 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_112 (col : Nat) : specialized112 col = jrNat 112 col := by
  rfl

def alphaSpecial112 (b : Nat) : Nat :=
  sumNat (fun j => (specialized112 (20*b+j) - if 112 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_112 (b : Nat) : alphaPart 112 b = alphaSpecial112 b := by
  unfold alphaPart alphaSpecial112
  simp only [specialized_correct_112]

theorem alpha_part_112_0 : alphaPart 112 0 = 6138993435803066777871737 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_1 : alphaPart 112 1 = 6655291037858013152253224 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_2 : alphaPart 112 2 = 5090659833271212436920703 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_3 : alphaPart 112 3 = 4485647695291128462801699 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_4 : alphaPart 112 4 = 5079064772945206055309387 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_5 : alphaPart 112 5 = 6335706073682781520631692 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_6 : alphaPart 112 6 = 5497897509106855465550800 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_7 : alphaPart 112 7 = 4648391252217183353627808 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_8 : alphaPart 112 8 = 4706294593998364651683432 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_9 : alphaPart 112 9 = 4864726335304435341776055 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_10 : alphaPart 112 10 = 5517364429276178513126633 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_11 : alphaPart 112 11 = 5601512517064548875713442 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_12 : alphaPart 112 12 = 5363430224229450120056464 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_13 : alphaPart 112 13 = 5219364621131136917235519 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_14 : alphaPart 112 14 = 5699614690398851813197521 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_15 : alphaPart 112 15 = 4919534715046309918240559 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_16 : alphaPart 112 16 = 4671410318024849154300307 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_17 : alphaPart 112 17 = 6319712055258732981237698 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_18 : alphaPart 112 18 = 6094195477273680639585093 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_19 : alphaPart 112 19 = 5808469713072317947958549 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_20 : alphaPart 112 20 = 5867685614831428227730869 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_21 : alphaPart 112 21 = 5726441104831870611803031 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_22 : alphaPart 112 22 = 4313391385935224108577445 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_23 : alphaPart 112 23 = 6398111030989632389685040 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_24 : alphaPart 112 24 = 6708758941652812945305978 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_25 : alphaPart 112 25 = 5502923318790326585241110 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_26 : alphaPart 112 26 = 4975231052126941006393059 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_27 : alphaPart 112 27 = 6577414610053412028420644 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_28 : alphaPart 112 28 = 4612133866669934960510870 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_29 : alphaPart 112 29 = 5231155767446966246428030 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_30 : alphaPart 112 30 = 5285036307397942354620229 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_31 : alphaPart 112 31 = 4703697237373431594381585 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_32 : alphaPart 112 32 = 4110661714859583810202432 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_33 : alphaPart 112 33 = 6682695202340061589835955 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_34 : alphaPart 112 34 = 4144741886263325451333598 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_35 : alphaPart 112 35 = 5160653000271237219090302 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_36 : alphaPart 112 36 = 5630232703450021221929432 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_37 : alphaPart 112 37 = 6983931508951129698777131 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_38 : alphaPart 112 38 = 6605163127925172027213460 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_39 : alphaPart 112 39 = 4603701077938935262210100 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_40 : alphaPart 112 40 = 4617139186571571012307667 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_41 : alphaPart 112 41 = 4830672043400006784758172 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_42 : alphaPart 112 42 = 4250583273573588749431464 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_43 : alphaPart 112 43 = 4963988482227164410292474 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_44 : alphaPart 112 44 = 5200691629178304286882093 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_45 : alphaPart 112 45 = 5512009001924711200223412 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_46 : alphaPart 112 46 = 5565946233454595439496714 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_47 : alphaPart 112 47 = 3587070003271210137341576 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_48 : alphaPart 112 48 = 7075096964516717378038202 := by
  rw [alpha_special_eq_112]
  decide +kernel
theorem alpha_part_112_49 : alphaPart 112 49 = 5765303818994106915151802 := by
  rw [alpha_special_eq_112]
  decide +kernel

def alphaValues112 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6138993435803066777871737 else (if b < 2 then 6655291037858013152253224 else 5090659833271212436920703)) else (if b < 4 then 4485647695291128462801699 else (if b < 5 then 5079064772945206055309387 else 6335706073682781520631692))) else (if b < 9 then (if b < 7 then 5497897509106855465550800 else (if b < 8 then 4648391252217183353627808 else 4706294593998364651683432)) else (if b < 10 then 4864726335304435341776055 else (if b < 11 then 5517364429276178513126633 else 5601512517064548875713442)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5363430224229450120056464 else (if b < 14 then 5219364621131136917235519 else 5699614690398851813197521)) else (if b < 16 then 4919534715046309918240559 else (if b < 17 then 4671410318024849154300307 else 6319712055258732981237698))) else (if b < 21 then (if b < 19 then 6094195477273680639585093 else (if b < 20 then 5808469713072317947958549 else 5867685614831428227730869)) else (if b < 23 then (if b < 22 then 5726441104831870611803031 else 4313391385935224108577445) else (if b < 24 then 6398111030989632389685040 else 6708758941652812945305978))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5502923318790326585241110 else (if b < 27 then 4975231052126941006393059 else 6577414610053412028420644)) else (if b < 29 then 4612133866669934960510870 else (if b < 30 then 5231155767446966246428030 else 5285036307397942354620229))) else (if b < 34 then (if b < 32 then 4703697237373431594381585 else (if b < 33 then 4110661714859583810202432 else 6682695202340061589835955)) else (if b < 35 then 4144741886263325451333598 else (if b < 36 then 5160653000271237219090302 else 5630232703450021221929432)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6983931508951129698777131 else (if b < 39 then 6605163127925172027213460 else 4603701077938935262210100)) else (if b < 41 then 4617139186571571012307667 else (if b < 42 then 4830672043400006784758172 else 4250583273573588749431464))) else (if b < 46 then (if b < 44 then 4963988482227164410292474 else (if b < 45 then 5200691629178304286882093 else 5512009001924711200223412)) else (if b < 48 then (if b < 47 then 5565946233454595439496714 else 3587070003271210137341576) else (if b < 49 then 7075096964516717378038202 else 5765303818994106915151802))))))

theorem alpha_row_112 : alphaRow 112 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 112 380000000000000000000000000 alphaValues112
  · intro b
    fin_cases b
    · exact alpha_part_112_0
    · exact alpha_part_112_1
    · exact alpha_part_112_2
    · exact alpha_part_112_3
    · exact alpha_part_112_4
    · exact alpha_part_112_5
    · exact alpha_part_112_6
    · exact alpha_part_112_7
    · exact alpha_part_112_8
    · exact alpha_part_112_9
    · exact alpha_part_112_10
    · exact alpha_part_112_11
    · exact alpha_part_112_12
    · exact alpha_part_112_13
    · exact alpha_part_112_14
    · exact alpha_part_112_15
    · exact alpha_part_112_16
    · exact alpha_part_112_17
    · exact alpha_part_112_18
    · exact alpha_part_112_19
    · exact alpha_part_112_20
    · exact alpha_part_112_21
    · exact alpha_part_112_22
    · exact alpha_part_112_23
    · exact alpha_part_112_24
    · exact alpha_part_112_25
    · exact alpha_part_112_26
    · exact alpha_part_112_27
    · exact alpha_part_112_28
    · exact alpha_part_112_29
    · exact alpha_part_112_30
    · exact alpha_part_112_31
    · exact alpha_part_112_32
    · exact alpha_part_112_33
    · exact alpha_part_112_34
    · exact alpha_part_112_35
    · exact alpha_part_112_36
    · exact alpha_part_112_37
    · exact alpha_part_112_38
    · exact alpha_part_112_39
    · exact alpha_part_112_40
    · exact alpha_part_112_41
    · exact alpha_part_112_42
    · exact alpha_part_112_43
    · exact alpha_part_112_44
    · exact alpha_part_112_45
    · exact alpha_part_112_46
    · exact alpha_part_112_47
    · exact alpha_part_112_48
    · exact alpha_part_112_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
