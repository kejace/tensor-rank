module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized172 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178106991332514193771672726 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_172 (col : Nat) : specialized172 col = jrNat 172 col := by
  rfl

def alphaSpecial172 (b : Nat) : Nat :=
  sumNat (fun j => (specialized172 (20*b+j) - if 172 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_172 (b : Nat) : alphaPart 172 b = alphaSpecial172 b := by
  unfold alphaPart alphaSpecial172
  simp only [specialized_correct_172]

theorem alpha_part_172_0 : alphaPart 172 0 = 5806842653227506219715421 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_1 : alphaPart 172 1 = 4682785140005682116921778 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_2 : alphaPart 172 2 = 4857152673992365196031773 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_3 : alphaPart 172 3 = 6146107197963430755749376 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_4 : alphaPart 172 4 = 5512445093073439928351233 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_5 : alphaPart 172 5 = 7233274491132101730763917 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_6 : alphaPart 172 6 = 5467242396049505538308281 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_7 : alphaPart 172 7 = 5468749320095860648782573 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_8 : alphaPart 172 8 = 5759898692759661697834800 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_9 : alphaPart 172 9 = 5017604828776744049844124 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_10 : alphaPart 172 10 = 4729122053332861930446058 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_11 : alphaPart 172 11 = 5367361006549268625612775 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_12 : alphaPart 172 12 = 5431361301706594346508779 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_13 : alphaPart 172 13 = 5464602036092779818420770 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_14 : alphaPart 172 14 = 5955447718050209812958927 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_15 : alphaPart 172 15 = 6710924452670036960193017 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_16 : alphaPart 172 16 = 6014043606616947445765614 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_17 : alphaPart 172 17 = 5255872086534756466622823 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_18 : alphaPart 172 18 = 6365411979616768998169354 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_19 : alphaPart 172 19 = 4951050586886059596515807 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_20 : alphaPart 172 20 = 7538043213289942196155405 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_21 : alphaPart 172 21 = 6153150266522842429990432 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_22 : alphaPart 172 22 = 6676977875143789414476144 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_23 : alphaPart 172 23 = 5967697660918140576640604 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_24 : alphaPart 172 24 = 6000974644435161547403157 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_25 : alphaPart 172 25 = 6745311463580998731940600 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_26 : alphaPart 172 26 = 6979569006110546676932537 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_27 : alphaPart 172 27 = 7204118839091975292346720 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_28 : alphaPart 172 28 = 7442600324225484638087890 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_29 : alphaPart 172 29 = 5160917529773060437830690 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_30 : alphaPart 172 30 = 5671843985124792104862318 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_31 : alphaPart 172 31 = 7198184735098864236358195 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_32 : alphaPart 172 32 = 6114303198542867428927208 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_33 : alphaPart 172 33 = 4946552931439428065477654 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_34 : alphaPart 172 34 = 6684063073460811220604338 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_35 : alphaPart 172 35 = 4949498161674094325029190 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_36 : alphaPart 172 36 = 3531310198054801425055379 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_37 : alphaPart 172 37 = 6465029240979899364772733 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_38 : alphaPart 172 38 = 4298051440728318729859148 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_39 : alphaPart 172 39 = 4715299663178901699729442 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_40 : alphaPart 172 40 = 6171724605554650987094730 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_41 : alphaPart 172 41 = 5449355364845876938395840 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_42 : alphaPart 172 42 = 5669184558108643386473709 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_43 : alphaPart 172 43 = 7263515376168423585751049 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_44 : alphaPart 172 44 = 6397673090428274953247105 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_45 : alphaPart 172 45 = 4970149914514605464206871 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_46 : alphaPart 172 46 = 6502672583263663316782230 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_47 : alphaPart 172 47 = 5931077987509496746729920 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_48 : alphaPart 172 48 = 3739966983256616802261712 := by
  rw [alpha_special_eq_172]
  decide +kernel
theorem alpha_part_172_49 : alphaPart 172 49 = 3564155751848559439818805 := by
  rw [alpha_special_eq_172]
  decide +kernel

def alphaValues172 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5806842653227506219715421 else (if b < 2 then 4682785140005682116921778 else 4857152673992365196031773)) else (if b < 4 then 6146107197963430755749376 else (if b < 5 then 5512445093073439928351233 else 7233274491132101730763917))) else (if b < 9 then (if b < 7 then 5467242396049505538308281 else (if b < 8 then 5468749320095860648782573 else 5759898692759661697834800)) else (if b < 10 then 5017604828776744049844124 else (if b < 11 then 4729122053332861930446058 else 5367361006549268625612775)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5431361301706594346508779 else (if b < 14 then 5464602036092779818420770 else 5955447718050209812958927)) else (if b < 16 then 6710924452670036960193017 else (if b < 17 then 6014043606616947445765614 else 5255872086534756466622823))) else (if b < 21 then (if b < 19 then 6365411979616768998169354 else (if b < 20 then 4951050586886059596515807 else 7538043213289942196155405)) else (if b < 23 then (if b < 22 then 6153150266522842429990432 else 6676977875143789414476144) else (if b < 24 then 5967697660918140576640604 else 6000974644435161547403157))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6745311463580998731940600 else (if b < 27 then 6979569006110546676932537 else 7204118839091975292346720)) else (if b < 29 then 7442600324225484638087890 else (if b < 30 then 5160917529773060437830690 else 5671843985124792104862318))) else (if b < 34 then (if b < 32 then 7198184735098864236358195 else (if b < 33 then 6114303198542867428927208 else 4946552931439428065477654)) else (if b < 35 then 6684063073460811220604338 else (if b < 36 then 4949498161674094325029190 else 3531310198054801425055379)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6465029240979899364772733 else (if b < 39 then 4298051440728318729859148 else 4715299663178901699729442)) else (if b < 41 then 6171724605554650987094730 else (if b < 42 then 5449355364845876938395840 else 5669184558108643386473709))) else (if b < 46 then (if b < 44 then 7263515376168423585751049 else (if b < 45 then 6397673090428274953247105 else 4970149914514605464206871)) else (if b < 48 then (if b < 47 then 6502672583263663316782230 else 5931077987509496746729920) else (if b < 49 then 3739966983256616802261712 else 3564155751848559439818805))))))

theorem alpha_row_172 : alphaRow 172 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 172 380000000000000000000000000 alphaValues172
  · intro b
    fin_cases b
    · exact alpha_part_172_0
    · exact alpha_part_172_1
    · exact alpha_part_172_2
    · exact alpha_part_172_3
    · exact alpha_part_172_4
    · exact alpha_part_172_5
    · exact alpha_part_172_6
    · exact alpha_part_172_7
    · exact alpha_part_172_8
    · exact alpha_part_172_9
    · exact alpha_part_172_10
    · exact alpha_part_172_11
    · exact alpha_part_172_12
    · exact alpha_part_172_13
    · exact alpha_part_172_14
    · exact alpha_part_172_15
    · exact alpha_part_172_16
    · exact alpha_part_172_17
    · exact alpha_part_172_18
    · exact alpha_part_172_19
    · exact alpha_part_172_20
    · exact alpha_part_172_21
    · exact alpha_part_172_22
    · exact alpha_part_172_23
    · exact alpha_part_172_24
    · exact alpha_part_172_25
    · exact alpha_part_172_26
    · exact alpha_part_172_27
    · exact alpha_part_172_28
    · exact alpha_part_172_29
    · exact alpha_part_172_30
    · exact alpha_part_172_31
    · exact alpha_part_172_32
    · exact alpha_part_172_33
    · exact alpha_part_172_34
    · exact alpha_part_172_35
    · exact alpha_part_172_36
    · exact alpha_part_172_37
    · exact alpha_part_172_38
    · exact alpha_part_172_39
    · exact alpha_part_172_40
    · exact alpha_part_172_41
    · exact alpha_part_172_42
    · exact alpha_part_172_43
    · exact alpha_part_172_44
    · exact alpha_part_172_45
    · exact alpha_part_172_46
    · exact alpha_part_172_47
    · exact alpha_part_172_48
    · exact alpha_part_172_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
