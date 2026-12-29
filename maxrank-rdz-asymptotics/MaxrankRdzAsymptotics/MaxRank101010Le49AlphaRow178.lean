module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized178 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1249778793912223143334936 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r497 col / rDen col % 65536) + 1288447717693626561521344 * (r988 col / rDen col % 65536))) + (1121998012060392856583142 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r507 col / rDen col % 65536) + 1217609540158787698582796 * (r998 col / rDen col % 65536))) + (1389424065518828744803960 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r517 col / rDen col % 65536) + 1231083583407288620702137 * (r1008 col / rDen col % 65536))) + (1135981583195881607326742 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r527 col / rDen col % 65536) + 1012983756477398574268223 * (r1018 col / rDen col % 65536))) + (1084458769535216135664740 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r537 col / rDen col % 65536) + 1046960242188877781879144 * (r1028 col / rDen col % 65536))) + (1302807656568844481919732 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r547 col / rDen col % 65536) + 1177775065878354224251733 * (r1038 col / rDen col % 65536))) + (1217927789288317852128482 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r557 col / rDen col % 65536) + 1232705200125539997175894 * (r1048 col / rDen col % 65536))) + (1198627904729098671871072 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r567 col / rDen col % 65536) + 1200578337474221555332096 * (r1058 col / rDen col % 65536))) + (1163066654600946596946694 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r577 col / rDen col % 65536) + 1125159545012268402383632 * (r1068 col / rDen col % 65536))) + (1074636236410441354757994 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r587 col / rDen col % 65536) + 1291546197256252475202130 * (r1078 col / rDen col % 65536))) + (1174865518307792238476826 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r597 col / rDen col % 65536) + 1216268611754836604884056 * (r1088 col / rDen col % 65536))) + (1170771113935482213880176 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r607 col / rDen col % 65536) + 1201705830294936696520176 * (r1098 col / rDen col % 65536))) + (1059774753602403946480935 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r617 col / rDen col % 65536) + 1672618918236328985271459 * (r1108 col / rDen col % 65536))) + (1250787036615736380225926 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r627 col / rDen col % 65536) + 1180883988398973625844286 * (r1118 col / rDen col % 65536))) + (1193520008833674548493627 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r637 col / rDen col % 65536) + 1210938469559104167613880 * (r1128 col / rDen col % 65536))) + (1025246442189301986074716 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r647 col / rDen col % 65536) + 1301084505591479085515632 * (r1138 col / rDen col % 65536))) + (1038029697104657776876459 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r657 col / rDen col % 65536) + 984147470423256352924465 * (r1148 col / rDen col % 65536))) + (1163250371510800444117948 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r667 col / rDen col % 65536) + 819291164849076887346712 * (r1158 col / rDen col % 65536))) + (1188758598385429170813747 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r677 col / rDen col % 65536) + 1316098865705772322587788 * (r1168 col / rDen col % 65536))) + (1192837862701122054910564 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r687 col / rDen col % 65536) + 1314882239832747796365874 * (r1178 col / rDen col % 65536))) + (1101380486142021123496825 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r697 col / rDen col % 65536) + 1204389710460661885658314 * (r1188 col / rDen col % 65536))) + (1209328436237140021999267 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r707 col / rDen col % 65536) + 1219754844431060759907789 * (r1198 col / rDen col % 65536))) + (1166832260781919743302278 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r717 col / rDen col % 65536) + 1085741814125525009329441 * (r1208 col / rDen col % 65536))) + (1213298254968079326913441 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r727 col / rDen col % 65536) + 1186201643321356806576241 * (r1218 col / rDen col % 65536))) + (985858152038636566140553 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r737 col / rDen col % 65536) + 1457723328895760578322710 * (r1228 col / rDen col % 65536))) + (1213094059289132847106864 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r747 col / rDen col % 65536) + 1212547462926977962324057 * (r1238 col / rDen col % 65536))) + (1254943912371650315650039 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r757 col / rDen col % 65536) + 1234835631953765775668224 * (r1248 col / rDen col % 65536))) + (1292366771130988160865492 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r767 col / rDen col % 65536) + 1219312310281646669955582 * (r1258 col / rDen col % 65536))) + (1184904869225401828649245 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r777 col / rDen col % 65536) + 1206410463086998120764583 * (r1268 col / rDen col % 65536))) + (1359616203272808814562953 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r787 col / rDen col % 65536) + 1206646041490676042083486 * (r1278 col / rDen col % 65536))) + (1182591461137700355918300 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r797 col / rDen col % 65536) + 1381636763525665825139792 * (r1288 col / rDen col % 65536))) + (1330807751927249529707360 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r807 col / rDen col % 65536) + 1150729121349858746333824 * (r1298 col / rDen col % 65536))) + (1208470943650572667201203 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r817 col / rDen col % 65536) + 1156381000522374414983841 * (r1308 col / rDen col % 65536))) + (1030456001758363817595472 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r827 col / rDen col % 65536) + 942160849791250742565328 * (r1318 col / rDen col % 65536))) + (1193712649050534825205179 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r837 col / rDen col % 65536) + 1108266928893539044397989 * (r1328 col / rDen col % 65536))) + (1130547534186611146833264 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r847 col / rDen col % 65536) + 1221712489829105658095824 * (r1338 col / rDen col % 65536))) + (1161600361589686290572809 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r857 col / rDen col % 65536) + 1218414251701045924197083 * (r1348 col / rDen col % 65536))) + (1208001068027636267735334 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r867 col / rDen col % 65536) + 1131183465786840907493188 * (r1358 col / rDen col % 65536))) + (1232261698825376902028266 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r877 col / rDen col % 65536) + 1114012911916486870094076 * (r1368 col / rDen col % 65536))) + (1194629758211191132871482 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r887 col / rDen col % 65536) + 1156344508097459893632172 * (r1378 col / rDen col % 65536))) + (1229734855446886472601616 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r897 col / rDen col % 65536) + 1167443555879804879741945 * (r1388 col / rDen col % 65536))) + (1214847977967937243313332 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r907 col / rDen col % 65536) + 1220361440817469481899192 * (r1398 col / rDen col % 65536))) + (1202574963608274321317326 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r917 col / rDen col % 65536) + 1214967077715850379790333 * (r1408 col / rDen col % 65536))) + (951503027003290846322221 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r927 col / rDen col % 65536) + 1153679981430770819639311 * (r1418 col / rDen col % 65536))) + (1062062599164933625671436 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r937 col / rDen col % 65536) + 1122027953854452947526796 * (r1428 col / rDen col % 65536))) + (1135319232187188673202743 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r947 col / rDen col % 65536) + 1303818781038364050819671 * (r1438 col / rDen col % 65536))) + (1119614157119178943317211 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r957 col / rDen col % 65536) + 1194880157192749986308326 * (r1448 col / rDen col % 65536))) + (1167662232704451724863504 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r967 col / rDen col % 65536) + 1233517518644213990522728 * (r1458 col / rDen col % 65536))) + (1352912049719616273115134 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r977 col / rDen col % 65536) + 1275777851872801165055535 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 175734823002315531092725010 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_178 (col : Nat) : specialized178 col = jrNat 178 col := by
  rfl

def alphaSpecial178 (b : Nat) : Nat :=
  sumNat (fun j => (specialized178 (20*b+j) - if 178 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_178 (b : Nat) : alphaPart 178 b = alphaSpecial178 b := by
  unfold alphaPart alphaSpecial178
  simp only [specialized_correct_178]

theorem alpha_part_178_0 : alphaPart 178 0 = 4782957848671640953536707 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_1 : alphaPart 178 1 = 6453489604605842747885489 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_2 : alphaPart 178 2 = 6790187435748459099928099 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_3 : alphaPart 178 3 = 6013520948650786920866552 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_4 : alphaPart 178 4 = 5548607412092190155644716 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_5 : alphaPart 178 5 = 7558285623540294153431181 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_6 : alphaPart 178 6 = 7237199679903065849419087 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_7 : alphaPart 178 7 = 5058482396395369578325784 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_8 : alphaPart 178 8 = 5850603694449490887531616 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_9 : alphaPart 178 9 = 6762450462220629549299011 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_10 : alphaPart 178 10 = 4851599070618747626842955 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_11 : alphaPart 178 11 = 6446674204206993072553638 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_12 : alphaPart 178 12 = 5986717748193660022526616 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_13 : alphaPart 178 13 = 5463700810498728952813238 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_14 : alphaPart 178 14 = 7423101187465986509203199 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_15 : alphaPart 178 15 = 7276990433754080990124431 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_16 : alphaPart 178 16 = 5260887914714977563962028 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_17 : alphaPart 178 17 = 5063695167561047610694068 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_18 : alphaPart 178 18 = 6827327226919139419095414 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_19 : alphaPart 178 19 = 5547648484281954244605901 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_20 : alphaPart 178 20 = 4077445140934864280891558 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_21 : alphaPart 178 21 = 4786682698637489387601871 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_22 : alphaPart 178 22 = 5634974685583615206050018 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_23 : alphaPart 178 23 = 5343970350635396957626851 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_24 : alphaPart 178 24 = 5953965977861315214267376 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_25 : alphaPart 178 25 = 4934926277033023227889667 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_26 : alphaPart 178 26 = 5882390255055874305834165 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_27 : alphaPart 178 27 = 5877025412488491677957440 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_28 : alphaPart 178 28 = 5572352179911304190102652 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_29 : alphaPart 178 29 = 5757799208750387629290175 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_30 : alphaPart 178 30 = 6474725403959181611389482 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_31 : alphaPart 178 31 = 8638300853217562886511039 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_32 : alphaPart 178 32 = 5484907304060809611298732 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_33 : alphaPart 178 33 = 4993261346759588905421974 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_34 : alphaPart 178 34 = 5470689425502551269197997 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_35 : alphaPart 178 35 = 5682440674166277602182579 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_36 : alphaPart 178 36 = 7782651496056525936552021 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_37 : alphaPart 178 37 = 5955881169039374399020278 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_38 : alphaPart 178 38 = 5560045500994436048910496 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_39 : alphaPart 178 39 = 6620580328370530675804812 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_40 : alphaPart 178 40 = 7430143557275326834731490 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_41 : alphaPart 178 41 = 4450886916069822453361358 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_42 : alphaPart 178 42 = 5982320132535462540444966 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_43 : alphaPart 178 43 = 5789695528989940904622163 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_44 : alphaPart 178 44 = 5823236578685267954159408 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_45 : alphaPart 178 45 = 6974338710079881248693062 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_46 : alphaPart 178 46 = 5768223000065276658547307 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_47 : alphaPart 178 47 = 4732736666708633613435792 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_48 : alphaPart 178 48 = 7764176689768436435800938 := by
  rw [alpha_special_eq_178]
  decide +kernel
theorem alpha_part_178_49 : alphaPart 178 49 = 5365583864461359474061465 := by
  rw [alpha_special_eq_178]
  decide +kernel

def alphaValues178 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4782957848671640953536707 else (if b < 2 then 6453489604605842747885489 else 6790187435748459099928099)) else (if b < 4 then 6013520948650786920866552 else (if b < 5 then 5548607412092190155644716 else 7558285623540294153431181))) else (if b < 9 then (if b < 7 then 7237199679903065849419087 else (if b < 8 then 5058482396395369578325784 else 5850603694449490887531616)) else (if b < 10 then 6762450462220629549299011 else (if b < 11 then 4851599070618747626842955 else 6446674204206993072553638)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5986717748193660022526616 else (if b < 14 then 5463700810498728952813238 else 7423101187465986509203199)) else (if b < 16 then 7276990433754080990124431 else (if b < 17 then 5260887914714977563962028 else 5063695167561047610694068))) else (if b < 21 then (if b < 19 then 6827327226919139419095414 else (if b < 20 then 5547648484281954244605901 else 4077445140934864280891558)) else (if b < 23 then (if b < 22 then 4786682698637489387601871 else 5634974685583615206050018) else (if b < 24 then 5343970350635396957626851 else 5953965977861315214267376))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4934926277033023227889667 else (if b < 27 then 5882390255055874305834165 else 5877025412488491677957440)) else (if b < 29 then 5572352179911304190102652 else (if b < 30 then 5757799208750387629290175 else 6474725403959181611389482))) else (if b < 34 then (if b < 32 then 8638300853217562886511039 else (if b < 33 then 5484907304060809611298732 else 4993261346759588905421974)) else (if b < 35 then 5470689425502551269197997 else (if b < 36 then 5682440674166277602182579 else 7782651496056525936552021)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5955881169039374399020278 else (if b < 39 then 5560045500994436048910496 else 6620580328370530675804812)) else (if b < 41 then 7430143557275326834731490 else (if b < 42 then 4450886916069822453361358 else 5982320132535462540444966))) else (if b < 46 then (if b < 44 then 5789695528989940904622163 else (if b < 45 then 5823236578685267954159408 else 6974338710079881248693062)) else (if b < 48 then (if b < 47 then 5768223000065276658547307 else 4732736666708633613435792) else (if b < 49 then 7764176689768436435800938 else 5365583864461359474061465))))))

theorem alpha_row_178 : alphaRow 178 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 178 380000000000000000000000000 alphaValues178
  · intro b
    fin_cases b
    · exact alpha_part_178_0
    · exact alpha_part_178_1
    · exact alpha_part_178_2
    · exact alpha_part_178_3
    · exact alpha_part_178_4
    · exact alpha_part_178_5
    · exact alpha_part_178_6
    · exact alpha_part_178_7
    · exact alpha_part_178_8
    · exact alpha_part_178_9
    · exact alpha_part_178_10
    · exact alpha_part_178_11
    · exact alpha_part_178_12
    · exact alpha_part_178_13
    · exact alpha_part_178_14
    · exact alpha_part_178_15
    · exact alpha_part_178_16
    · exact alpha_part_178_17
    · exact alpha_part_178_18
    · exact alpha_part_178_19
    · exact alpha_part_178_20
    · exact alpha_part_178_21
    · exact alpha_part_178_22
    · exact alpha_part_178_23
    · exact alpha_part_178_24
    · exact alpha_part_178_25
    · exact alpha_part_178_26
    · exact alpha_part_178_27
    · exact alpha_part_178_28
    · exact alpha_part_178_29
    · exact alpha_part_178_30
    · exact alpha_part_178_31
    · exact alpha_part_178_32
    · exact alpha_part_178_33
    · exact alpha_part_178_34
    · exact alpha_part_178_35
    · exact alpha_part_178_36
    · exact alpha_part_178_37
    · exact alpha_part_178_38
    · exact alpha_part_178_39
    · exact alpha_part_178_40
    · exact alpha_part_178_41
    · exact alpha_part_178_42
    · exact alpha_part_178_43
    · exact alpha_part_178_44
    · exact alpha_part_178_45
    · exact alpha_part_178_46
    · exact alpha_part_178_47
    · exact alpha_part_178_48
    · exact alpha_part_178_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
