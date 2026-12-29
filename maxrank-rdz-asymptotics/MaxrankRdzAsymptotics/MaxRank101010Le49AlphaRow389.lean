module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized389 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1271327754323725416581827 * (r3 col / rDen col % 65536) + 1277930526972861315413768 * (r498 col / rDen col % 65536) + 1258353400612667576554264 * (r989 col / rDen col % 65536))) + (1154773385804465368407346 * (r13 col / rDen col % 65536) + 1247438335150905748726796 * (r508 col / rDen col % 65536) + 1194666406209916570570630 * (r999 col / rDen col % 65536))) + (1235756885722926014205366 * (r23 col / rDen col % 65536) + 1193447846424377192128366 * (r518 col / rDen col % 65536) + 1147482579749107177605172 * (r1009 col / rDen col % 65536))) + (1588815885902775702974486 * (r33 col / rDen col % 65536) + 1292029265750919982744285 * (r528 col / rDen col % 65536) + 1295011286940937060491166 * (r1019 col / rDen col % 65536))) + (1195888294869442417818636 * (r43 col / rDen col % 65536) + 1216479615016078309764959 * (r538 col / rDen col % 65536) + 1206920644496432309898996 * (r1029 col / rDen col % 65536))) + (1254807617127735617251357 * (r53 col / rDen col % 65536) + 1062210055293266673949501 * (r548 col / rDen col % 65536) + 1174468056761339926371001 * (r1039 col / rDen col % 65536))) + (1199890913913825181705166 * (r63 col / rDen col % 65536) + 1235124719960052412940032 * (r558 col / rDen col % 65536) + 1160526998724183665681536 * (r1049 col / rDen col % 65536))) + (1232628201866121935448784 * (r73 col / rDen col % 65536) + 1262567172347003048450035 * (r568 col / rDen col % 65536) + 1261394184019777131846384 * (r1059 col / rDen col % 65536))) + (1105102549270027554859440 * (r83 col / rDen col % 65536) + 1338910092014291387602536 * (r578 col / rDen col % 65536) + 1149418573836296620288766 * (r1069 col / rDen col % 65536))) + (1192570199401673619296616 * (r93 col / rDen col % 65536) + 1266474813779120782759156 * (r588 col / rDen col % 65536) + 1106785810688404557608584 * (r1079 col / rDen col % 65536))) + (1224080459630311085774018 * (r103 col / rDen col % 65536) + 1191430020727367629876744 * (r598 col / rDen col % 65536) + 1085265838584270253475620 * (r1089 col / rDen col % 65536))) + (1269309523837594051721266 * (r113 col / rDen col % 65536) + 1137727362661102136616311 * (r608 col / rDen col % 65536) + 903400868822172840430990 * (r1099 col / rDen col % 65536))) + (1242773966246322666031118 * (r123 col / rDen col % 65536) + 1177807823032057223442606 * (r618 col / rDen col % 65536) + 1189253649108940238564841 * (r1109 col / rDen col % 65536))) + (1203385488411722062949329 * (r133 col / rDen col % 65536) + 1190205232464953292190495 * (r628 col / rDen col % 65536) + 1238505905690347789616503 * (r1119 col / rDen col % 65536))) + (1155978454616651518044526 * (r143 col / rDen col % 65536) + 1162770174422269945986001 * (r638 col / rDen col % 65536) + 1234807048793809950136414 * (r1129 col / rDen col % 65536))) + (1201405028819924057156720 * (r153 col / rDen col % 65536) + 1185518557811152175357488 * (r648 col / rDen col % 65536) + 1269090666453005884495813 * (r1139 col / rDen col % 65536))) + (1500162692934942771927402 * (r163 col / rDen col % 65536) + 1336253363509701744080536 * (r658 col / rDen col % 65536) + 1387277685628642695307036 * (r1149 col / rDen col % 65536))) + (1250455991531419054704240 * (r173 col / rDen col % 65536) + 1228873017139736568948656 * (r668 col / rDen col % 65536) + 1259117140931530564122381 * (r1159 col / rDen col % 65536))) + (1198658138659889077678621 * (r183 col / rDen col % 65536) + 1211577088502129895297331 * (r678 col / rDen col % 65536) + 1138173440897805410024767 * (r1169 col / rDen col % 65536))) + (1141141669409469496966600 * (r193 col / rDen col % 65536) + 1214460361436571890739760 * (r688 col / rDen col % 65536) + 1207712215221380444969990 * (r1179 col / rDen col % 65536))) + (1193516163632076867202885 * (r203 col / rDen col % 65536) + 1263272211949878627870847 * (r698 col / rDen col % 65536) + 1019028080922411808406467 * (r1189 col / rDen col % 65536))) + (1245616767130697360914765 * (r213 col / rDen col % 65536) + 1173560514746832019478737 * (r708 col / rDen col % 65536) + 1177477070389042405420165 * (r1199 col / rDen col % 65536))) + (1349143554437404135316518 * (r223 col / rDen col % 65536) + 1217002063346460199636972 * (r718 col / rDen col % 65536) + 1215153653551365259646674 * (r1209 col / rDen col % 65536))) + (1300904694420327439776486 * (r233 col / rDen col % 65536) + 1220052902312305491540962 * (r728 col / rDen col % 65536) + 1214827542962831552033091 * (r1219 col / rDen col % 65536))) + (1380244769121141384944608 * (r243 col / rDen col % 65536) + 1133441873078688018099283 * (r738 col / rDen col % 65536) + 1137747306693917896504480 * (r1229 col / rDen col % 65536))) + (1205309819222468825035466 * (r253 col / rDen col % 65536) + 1227835698039680953479088 * (r748 col / rDen col % 65536) + 1190894919063899394368056 * (r1239 col / rDen col % 65536))) + (1236560212420742031501934 * (r263 col / rDen col % 65536) + 1352283495149638335103915 * (r758 col / rDen col % 65536) + 1254074806845589931081674 * (r1249 col / rDen col % 65536))) + (1162603162902020268486304 * (r273 col / rDen col % 65536) + 1169676793840968112183097 * (r768 col / rDen col % 65536) + 1219248256374501818838688 * (r1259 col / rDen col % 65536))) + (1243466939118163488994948 * (r283 col / rDen col % 65536) + 1166960615764057171048975 * (r778 col / rDen col % 65536) + 1123896129500676188133148 * (r1269 col / rDen col % 65536))) + (1169504123776376165946298 * (r293 col / rDen col % 65536) + 1142707532219652538460248 * (r788 col / rDen col % 65536) + 1583338357779183429881532 * (r1279 col / rDen col % 65536))) + (1045750885154804797284046 * (r303 col / rDen col % 65536) + 1238755556628401188350847 * (r798 col / rDen col % 65536) + 1196117060944094768297506 * (r1289 col / rDen col % 65536))) + (1268366011961356436623100 * (r313 col / rDen col % 65536) + 1104553932882899754346928 * (r808 col / rDen col % 65536) + 1176033787461624069418388 * (r1299 col / rDen col % 65536))) + (1143036032822249836750594 * (r323 col / rDen col % 65536) + 1217737249427392229898796 * (r818 col / rDen col % 65536) + 1196653951367065446777766 * (r1309 col / rDen col % 65536))) + (1500892957029207109089763 * (r333 col / rDen col % 65536) + 1289517453278672267226359 * (r828 col / rDen col % 65536) + 1299958315442053166592757 * (r1319 col / rDen col % 65536))) + (1479223836457601287070164 * (r343 col / rDen col % 65536) + 1352608101676421830655323 * (r838 col / rDen col % 65536) + 1469962115135244258101500 * (r1329 col / rDen col % 65536))) + (1280106326556065108628712 * (r353 col / rDen col % 65536) + 1153628344982671179288778 * (r848 col / rDen col % 65536) + 1189719973474359775178468 * (r1339 col / rDen col % 65536))) + (1173744375268774364183568 * (r363 col / rDen col % 65536) + 1180705791340586470597472 * (r858 col / rDen col % 65536) + 1223914894409848867014294 * (r1349 col / rDen col % 65536))) + (1216455128521875604969434 * (r373 col / rDen col % 65536) + 1211456152516398720033566 * (r868 col / rDen col % 65536) + 1313007275775709102709931 * (r1359 col / rDen col % 65536))) + (1403207799146689361091322 * (r383 col / rDen col % 65536) + 1058418234609921898594102 * (r878 col / rDen col % 65536) + 1117536287895436225913695 * (r1369 col / rDen col % 65536))) + (1071294644807855786840068 * (r393 col / rDen col % 65536) + 1294178499092677513459560 * (r888 col / rDen col % 65536) + 1161177508900858134941818 * (r1379 col / rDen col % 65536))) + (1206186074377529470173616 * (r403 col / rDen col % 65536) + 1195963855630170882285226 * (r898 col / rDen col % 65536) + 1227679235189105126213176 * (r1389 col / rDen col % 65536))) + (1493076409545637987632824 * (r413 col / rDen col % 65536) + 1164274453383630544082477 * (r908 col / rDen col % 65536) + 1133068923566618160307928 * (r1399 col / rDen col % 65536))) + (1220612913672939903598801 * (r423 col / rDen col % 65536) + 1206068681918034435635551 * (r918 col / rDen col % 65536) + 1193461789199736300664911 * (r1409 col / rDen col % 65536))) + (1178013924683908769335612 * (r433 col / rDen col % 65536) + 1229517038597975329530844 * (r928 col / rDen col % 65536) + 1160137286170893987195664 * (r1419 col / rDen col % 65536))) + (1209868319517126046167776 * (r443 col / rDen col % 65536) + 1230745255044043644099424 * (r938 col / rDen col % 65536) + 1209258723229686009985501 * (r1429 col / rDen col % 65536))) + (1175906475339238473138322 * (r453 col / rDen col % 65536) + 1171109532441427051821394 * (r948 col / rDen col % 65536) + 1230512144446461276307849 * (r1439 col / rDen col % 65536))) + (1223549746521713230090976 * (r463 col / rDen col % 65536) + 1254647299768777690492872 * (r958 col / rDen col % 65536) + 1337766285731459979760476 * (r1449 col / rDen col % 65536))) + (1213338544891403598539401 * (r473 col / rDen col % 65536) + 1172139056959856202308776 * (r968 col / rDen col % 65536) + 1204246691925244772277352 * (r1459 col / rDen col % 65536))) + (1210080868458415217901415 * (r483 col / rDen col % 65536) + 1220436295036372605859450 * (r978 col / rDen col % 65536) + 1231427679776450519924550 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179735942969593525591176180 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_389 (col : Nat) : specialized389 col = jrNat 389 col := by
  rfl

def alphaSpecial389 (b : Nat) : Nat :=
  sumNat (fun j => (specialized389 (20*b+j) - if 389 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_389 (b : Nat) : alphaPart 389 b = alphaSpecial389 b := by
  unfold alphaPart alphaSpecial389
  simp only [specialized_correct_389]

theorem alpha_part_389_0 : alphaPart 389 0 = 5185119368258852931995147 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_1 : alphaPart 389 1 = 5424858754955012822363432 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_2 : alphaPart 389 2 = 4431330490374932559168612 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_3 : alphaPart 389 3 = 5805577856298166188090429 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_4 : alphaPart 389 4 = 5511873017399345969894951 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_5 : alphaPart 389 5 = 4882974237282867517907960 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_6 : alphaPart 389 6 = 4856039052555270010014404 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_7 : alphaPart 389 7 = 6578460547358142752585949 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_8 : alphaPart 389 8 = 6008869456989848532431339 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_9 : alphaPart 389 9 = 6450892040337468314943944 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_10 : alphaPart 389 10 = 5712621110699986746569951 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_11 : alphaPart 389 11 = 6800692861556605937278708 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_12 : alphaPart 389 12 = 6749099311834886304677061 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_13 : alphaPart 389 13 = 6139030043473368457218173 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_14 : alphaPart 389 14 = 6826138872399065433421646 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_15 : alphaPart 389 15 = 4987054076535028101430014 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_16 : alphaPart 389 16 = 5083298373917966934568459 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_17 : alphaPart 389 17 = 6182380376034664476432387 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_18 : alphaPart 389 18 = 6342534616974680028265430 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_19 : alphaPart 389 19 = 5197880678033879364641595 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_20 : alphaPart 389 20 = 7727843463857060578574896 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_21 : alphaPart 389 21 = 5374017328376565433253322 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_22 : alphaPart 389 22 = 5749814460538965306441904 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_23 : alphaPart 389 23 = 4116695215757741671217803 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_24 : alphaPart 389 24 = 5470804700323737374605581 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_25 : alphaPart 389 25 = 5445333744597485707050967 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_26 : alphaPart 389 26 = 3139971568367756977348348 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_27 : alphaPart 389 27 = 6200637709464101301009747 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_28 : alphaPart 389 28 = 5023490545389188481976278 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_29 : alphaPart 389 29 = 3477321131673655465112470 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_30 : alphaPart 389 30 = 5793504253789543114282775 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_31 : alphaPart 389 31 = 4533443695376627534179603 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_32 : alphaPart 389 32 = 7165258814381761150201732 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_33 : alphaPart 389 33 = 5935107870702021464361312 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_34 : alphaPart 389 34 = 5592092016525121033920735 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_35 : alphaPart 389 35 = 5731929642668182976053848 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_36 : alphaPart 389 36 = 5901165956094570406866892 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_37 : alphaPart 389 37 = 5045963075243386521802305 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_38 : alphaPart 389 38 = 4706386319683347183672682 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_39 : alphaPart 389 39 = 4934137547295242043183111 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_40 : alphaPart 389 40 = 5239100710045112234030585 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_41 : alphaPart 389 41 = 4510206081081363810104919 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_42 : alphaPart 389 42 = 4226857505485270002839923 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_43 : alphaPart 389 43 = 5284767253709092521771952 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_44 : alphaPart 389 44 = 5389798167800879685569340 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_45 : alphaPart 389 45 = 5433424261008080762139214 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_46 : alphaPart 389 46 = 6131723139984651257995918 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_47 : alphaPart 389 47 = 4989479759237158935283322 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_48 : alphaPart 389 48 = 4363519198807819103384352 := by
  rw [alpha_special_eq_389]
  decide +kernel
theorem alpha_part_389_49 : alphaPart 389 49 = 3995853627889115388523605 := by
  rw [alpha_special_eq_389]
  decide +kernel

def alphaValues389 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5185119368258852931995147 else (if b < 2 then 5424858754955012822363432 else 4431330490374932559168612)) else (if b < 4 then 5805577856298166188090429 else (if b < 5 then 5511873017399345969894951 else 4882974237282867517907960))) else (if b < 9 then (if b < 7 then 4856039052555270010014404 else (if b < 8 then 6578460547358142752585949 else 6008869456989848532431339)) else (if b < 10 then 6450892040337468314943944 else (if b < 11 then 5712621110699986746569951 else 6800692861556605937278708)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6749099311834886304677061 else (if b < 14 then 6139030043473368457218173 else 6826138872399065433421646)) else (if b < 16 then 4987054076535028101430014 else (if b < 17 then 5083298373917966934568459 else 6182380376034664476432387))) else (if b < 21 then (if b < 19 then 6342534616974680028265430 else (if b < 20 then 5197880678033879364641595 else 7727843463857060578574896)) else (if b < 23 then (if b < 22 then 5374017328376565433253322 else 5749814460538965306441904) else (if b < 24 then 4116695215757741671217803 else 5470804700323737374605581))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5445333744597485707050967 else (if b < 27 then 3139971568367756977348348 else 6200637709464101301009747)) else (if b < 29 then 5023490545389188481976278 else (if b < 30 then 3477321131673655465112470 else 5793504253789543114282775))) else (if b < 34 then (if b < 32 then 4533443695376627534179603 else (if b < 33 then 7165258814381761150201732 else 5935107870702021464361312)) else (if b < 35 then 5592092016525121033920735 else (if b < 36 then 5731929642668182976053848 else 5901165956094570406866892)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5045963075243386521802305 else (if b < 39 then 4706386319683347183672682 else 4934137547295242043183111)) else (if b < 41 then 5239100710045112234030585 else (if b < 42 then 4510206081081363810104919 else 4226857505485270002839923))) else (if b < 46 then (if b < 44 then 5284767253709092521771952 else (if b < 45 then 5389798167800879685569340 else 5433424261008080762139214)) else (if b < 48 then (if b < 47 then 6131723139984651257995918 else 4989479759237158935283322) else (if b < 49 then 4363519198807819103384352 else 3995853627889115388523605))))))

theorem alpha_row_389 : alphaRow 389 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 389 380000000000000000000000000 alphaValues389
  · intro b
    fin_cases b
    · exact alpha_part_389_0
    · exact alpha_part_389_1
    · exact alpha_part_389_2
    · exact alpha_part_389_3
    · exact alpha_part_389_4
    · exact alpha_part_389_5
    · exact alpha_part_389_6
    · exact alpha_part_389_7
    · exact alpha_part_389_8
    · exact alpha_part_389_9
    · exact alpha_part_389_10
    · exact alpha_part_389_11
    · exact alpha_part_389_12
    · exact alpha_part_389_13
    · exact alpha_part_389_14
    · exact alpha_part_389_15
    · exact alpha_part_389_16
    · exact alpha_part_389_17
    · exact alpha_part_389_18
    · exact alpha_part_389_19
    · exact alpha_part_389_20
    · exact alpha_part_389_21
    · exact alpha_part_389_22
    · exact alpha_part_389_23
    · exact alpha_part_389_24
    · exact alpha_part_389_25
    · exact alpha_part_389_26
    · exact alpha_part_389_27
    · exact alpha_part_389_28
    · exact alpha_part_389_29
    · exact alpha_part_389_30
    · exact alpha_part_389_31
    · exact alpha_part_389_32
    · exact alpha_part_389_33
    · exact alpha_part_389_34
    · exact alpha_part_389_35
    · exact alpha_part_389_36
    · exact alpha_part_389_37
    · exact alpha_part_389_38
    · exact alpha_part_389_39
    · exact alpha_part_389_40
    · exact alpha_part_389_41
    · exact alpha_part_389_42
    · exact alpha_part_389_43
    · exact alpha_part_389_44
    · exact alpha_part_389_45
    · exact alpha_part_389_46
    · exact alpha_part_389_47
    · exact alpha_part_389_48
    · exact alpha_part_389_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
