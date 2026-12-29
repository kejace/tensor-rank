module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized779 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r7 col / rDen col % 65536) + 1105147265411668397766190 * (r497 col / rDen col % 65536) + 1156032924416640980734558 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r17 col / rDen col % 65536) + 1153841344363252048523916 * (r507 col / rDen col % 65536) + 1183381499385593435542158 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r27 col / rDen col % 65536) + 1241008883756609164846916 * (r517 col / rDen col % 65536) + 1034445038671730445779428 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r37 col / rDen col % 65536) + 1091222846808382814409204 * (r527 col / rDen col % 65536) + 1308938843847544659815084 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r47 col / rDen col % 65536) + 1144231929146409133896383 * (r537 col / rDen col % 65536) + 1331102291918921010912468 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r57 col / rDen col % 65536) + 1082640141778868005839331 * (r547 col / rDen col % 65536) + 1153321723108104298306031 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r67 col / rDen col % 65536) + 1238544953308236228404254 * (r557 col / rDen col % 65536) + 1165152626899445167038754 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r77 col / rDen col % 65536) + 1222372833371485009899070 * (r567 col / rDen col % 65536) + 1205593436821348995765952 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r87 col / rDen col % 65536) + 1037826180273109141963904 * (r577 col / rDen col % 65536) + 1266018206327814750725408 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r97 col / rDen col % 65536) + 1207813038863237381051836 * (r587 col / rDen col % 65536) + 1212194368699881253502140 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r107 col / rDen col % 65536) + 1210390372200106527483874 * (r597 col / rDen col % 65536) + 1212457495345047657396121 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r117 col / rDen col % 65536) + 1214556817500335230117386 * (r607 col / rDen col % 65536) + 1198906727064321594649976 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r127 col / rDen col % 65536) + 1210297230877833670630908 * (r617 col / rDen col % 65536) + 1204581528428072381742302 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r137 col / rDen col % 65536) + 1189868598705875364130123 * (r627 col / rDen col % 65536) + 1257953656395780190784127 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r147 col / rDen col % 65536) + 1473605342727829031328301 * (r637 col / rDen col % 65536) + 853038597806945610571721 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r157 col / rDen col % 65536) + 1205033048050818866540384 * (r647 col / rDen col % 65536) + 1186559103158500142971688 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r167 col / rDen col % 65536) + 1129024859810501440483350 * (r657 col / rDen col % 65536) + 1122826666935700047500767 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r177 col / rDen col % 65536) + 1203190924878785176183872 * (r667 col / rDen col % 65536) + 1241595496095304219660048 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r187 col / rDen col % 65536) + 1202364964395305719981321 * (r677 col / rDen col % 65536) + 1316979579775292168093059 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r197 col / rDen col % 65536) + 1431174582240571341793120 * (r687 col / rDen col % 65536) + 1304193538696576439250700 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r207 col / rDen col % 65536) + 1206438284592944541735877 * (r697 col / rDen col % 65536) + 1200864184917137105571583 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r217 col / rDen col % 65536) + 1241122433605754259856044 * (r707 col / rDen col % 65536) + 1217827658252747428239948 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r227 col / rDen col % 65536) + 1014617289575537290827856 * (r717 col / rDen col % 65536) + 1107844791454576542031336 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r237 col / rDen col % 65536) + 877018497535489317787958 * (r727 col / rDen col % 65536) + 1476798600213462021261161 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r247 col / rDen col % 65536) + 1356636129759979351480159 * (r737 col / rDen col % 65536) + 1367950149605782027370047 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r257 col / rDen col % 65536) + 1217321999559053176312720 * (r747 col / rDen col % 65536) + 1210719174062358088612408 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r267 col / rDen col % 65536) + 1230613602538812234280477 * (r757 col / rDen col % 65536) + 1222106231892250600417297 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r277 col / rDen col % 65536) + 1253400218393535305425767 * (r767 col / rDen col % 65536) + 1185174506147147819561118 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r287 col / rDen col % 65536) + 1203267828710464702517497 * (r777 col / rDen col % 65536) + 1205211988203891846618397 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r297 col / rDen col % 65536) + 1222284076066548429371392 * (r787 col / rDen col % 65536) + 1256481705715628085787648 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r307 col / rDen col % 65536) + 1423669330486535432385416 * (r797 col / rDen col % 65536) + 1324152783334751058386336 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r317 col / rDen col % 65536) + 1056916200139375989248980 * (r807 col / rDen col % 65536) + 1121825432379527761987168 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r327 col / rDen col % 65536) + 1307041296164017787965570 * (r817 col / rDen col % 65536) + 1165570862668494278834727 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r337 col / rDen col % 65536) + 1079668428507076524998503 * (r827 col / rDen col % 65536) + 1382562413911977101840632 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r347 col / rDen col % 65536) + 1283094872945820239847568 * (r837 col / rDen col % 65536) + 1275874816030784182127408 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r357 col / rDen col % 65536) + 1275243001650382868766064 * (r847 col / rDen col % 65536) + 1229805771928717698848864 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r367 col / rDen col % 65536) + 1239484424611183803964016 * (r857 col / rDen col % 65536) + 1226905318175945912236061 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r377 col / rDen col % 65536) + 1204658701796204156171848 * (r867 col / rDen col % 65536) + 1090151983679687348952712 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r387 col / rDen col % 65536) + 1334318353954253317646800 * (r877 col / rDen col % 65536) + 1248817723236126688082736 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r397 col / rDen col % 65536) + 1161290583374876177747304 * (r887 col / rDen col % 65536) + 1220515798026163843863292 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r407 col / rDen col % 65536) + 1186333127423907590839360 * (r897 col / rDen col % 65536) + 1294990886439990852899488 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r417 col / rDen col % 65536) + 931824001645827306236975 * (r907 col / rDen col % 65536) + 1154790322390909315748548 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r427 col / rDen col % 65536) + 1204524169930990840016551 * (r917 col / rDen col % 65536) + 1196510677038072521010895 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r437 col / rDen col % 65536) + 1173350963121381809712979 * (r927 col / rDen col % 65536) + 1068555512556685805073691 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r447 col / rDen col % 65536) + 1105439567710245339957472 * (r937 col / rDen col % 65536) + 1366630505898168709520716 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r457 col / rDen col % 65536) + 1206359605583489437555532 * (r947 col / rDen col % 65536) + 1211680967097415605926370 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r467 col / rDen col % 65536) + 1215707969642593906132944 * (r957 col / rDen col % 65536) + 1230177082093238846232166 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r477 col / rDen col % 65536) + 1175875329646131984685451 * (r967 col / rDen col % 65536) + 1185854679231885239290472 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r487 col / rDen col % 65536) + 1215859573411694298742108 * (r977 col / rDen col % 65536) + 1120950494430970478292868 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177266689122179846218603012 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_779 (col : Nat) : specialized779 col = jrNat 779 col := by
  rfl

def alphaSpecial779 (b : Nat) : Nat :=
  sumNat (fun j => (specialized779 (20*b+j) - if 779 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_779 (b : Nat) : alphaPart 779 b = alphaSpecial779 b := by
  unfold alphaPart alphaSpecial779
  simp only [specialized_correct_779]

theorem alpha_part_779_0 : alphaPart 779 0 = 5935563085388909990025993 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_1 : alphaPart 779 1 = 6025117263344390378110038 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_2 : alphaPart 779 2 = 5649870359125166936607515 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_3 : alphaPart 779 3 = 5468381779519698005873374 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_4 : alphaPart 779 4 = 4607740733838327373106297 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_5 : alphaPart 779 5 = 6727275088937972586841075 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_6 : alphaPart 779 6 = 5397865617237387225562837 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_7 : alphaPart 779 7 = 7295287255166431973909741 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_8 : alphaPart 779 8 = 5931211495711156513502430 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_9 : alphaPart 779 9 = 7457631073949015008467231 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_10 : alphaPart 779 10 = 6178698340100595668948753 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_11 : alphaPart 779 11 = 6551114027875639886267614 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_12 : alphaPart 779 12 = 6296355046514969042270140 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_13 : alphaPart 779 13 = 9772735292556867235718118 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_14 : alphaPart 779 14 = 5254362616114241975368346 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_15 : alphaPart 779 15 = 5719532010733489590107835 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_16 : alphaPart 779 16 = 5019729554438310416957116 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_17 : alphaPart 779 17 = 5941032244942265442965735 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_18 : alphaPart 779 18 = 4297726233589911008095589 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_19 : alphaPart 779 19 = 5960708353013977826531627 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_20 : alphaPart 779 20 = 4999196330398566038406067 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_21 : alphaPart 779 21 = 6643547975152006493655255 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_22 : alphaPart 779 22 = 6016418486417081783687918 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_23 : alphaPart 779 23 = 5070617718791108181937319 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_24 : alphaPart 779 24 = 5340169577685936001354454 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_25 : alphaPart 779 25 = 5447964678503047352387000 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_26 : alphaPart 779 26 = 6750909100880640029285570 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_27 : alphaPart 779 27 = 6930016698737799489801441 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_28 : alphaPart 779 28 = 7877110755470757618108672 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_29 : alphaPart 779 29 = 6248206844964859820760367 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_30 : alphaPart 779 30 = 6119536107865263537327782 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_31 : alphaPart 779 31 = 5594546024106730842110218 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_32 : alphaPart 779 32 = 6015939463692976807366931 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_33 : alphaPart 779 33 = 7559869228464201630082501 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_34 : alphaPart 779 34 = 6712286838522207917362497 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_35 : alphaPart 779 35 = 6241946920769901488204298 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_36 : alphaPart 779 36 = 4702569506376858166139145 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_37 : alphaPart 779 37 = 6532104614975939000532907 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_38 : alphaPart 779 38 = 4721322842830418720353300 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_39 : alphaPart 779 39 = 5923902259761371249019938 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_40 : alphaPart 779 40 = 5995181717494851945217279 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_41 : alphaPart 779 41 = 4706489240257351933715643 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_42 : alphaPart 779 42 = 6008968169727348021536827 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_43 : alphaPart 779 43 = 5042039952388535683457377 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_44 : alphaPart 779 44 = 6613992718891997527565814 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_45 : alphaPart 779 45 = 6469888806465639589391086 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_46 : alphaPart 779 46 = 5242216989442649999621097 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_47 : alphaPart 779 47 = 7996245769219081445885984 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_48 : alphaPart 779 48 = 6505541178232484012503174 := by
  rw [alpha_special_eq_779]
  decide +kernel
theorem alpha_part_779_49 : alphaPart 779 49 = 4561578282197735605390661 := by
  rw [alpha_special_eq_779]
  decide +kernel

def alphaValues779 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5935563085388909990025993 else (if b < 2 then 6025117263344390378110038 else 5649870359125166936607515)) else (if b < 4 then 5468381779519698005873374 else (if b < 5 then 4607740733838327373106297 else 6727275088937972586841075))) else (if b < 9 then (if b < 7 then 5397865617237387225562837 else (if b < 8 then 7295287255166431973909741 else 5931211495711156513502430)) else (if b < 10 then 7457631073949015008467231 else (if b < 11 then 6178698340100595668948753 else 6551114027875639886267614)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6296355046514969042270140 else (if b < 14 then 9772735292556867235718118 else 5254362616114241975368346)) else (if b < 16 then 5719532010733489590107835 else (if b < 17 then 5019729554438310416957116 else 5941032244942265442965735))) else (if b < 21 then (if b < 19 then 4297726233589911008095589 else (if b < 20 then 5960708353013977826531627 else 4999196330398566038406067)) else (if b < 23 then (if b < 22 then 6643547975152006493655255 else 6016418486417081783687918) else (if b < 24 then 5070617718791108181937319 else 5340169577685936001354454))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5447964678503047352387000 else (if b < 27 then 6750909100880640029285570 else 6930016698737799489801441)) else (if b < 29 then 7877110755470757618108672 else (if b < 30 then 6248206844964859820760367 else 6119536107865263537327782))) else (if b < 34 then (if b < 32 then 5594546024106730842110218 else (if b < 33 then 6015939463692976807366931 else 7559869228464201630082501)) else (if b < 35 then 6712286838522207917362497 else (if b < 36 then 6241946920769901488204298 else 4702569506376858166139145)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6532104614975939000532907 else (if b < 39 then 4721322842830418720353300 else 5923902259761371249019938)) else (if b < 41 then 5995181717494851945217279 else (if b < 42 then 4706489240257351933715643 else 6008968169727348021536827))) else (if b < 46 then (if b < 44 then 5042039952388535683457377 else (if b < 45 then 6613992718891997527565814 else 6469888806465639589391086)) else (if b < 48 then (if b < 47 then 5242216989442649999621097 else 7996245769219081445885984) else (if b < 49 then 6505541178232484012503174 else 4561578282197735605390661))))))

theorem alpha_row_779 : alphaRow 779 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 779 380000000000000000000000000 alphaValues779
  · intro b
    fin_cases b
    · exact alpha_part_779_0
    · exact alpha_part_779_1
    · exact alpha_part_779_2
    · exact alpha_part_779_3
    · exact alpha_part_779_4
    · exact alpha_part_779_5
    · exact alpha_part_779_6
    · exact alpha_part_779_7
    · exact alpha_part_779_8
    · exact alpha_part_779_9
    · exact alpha_part_779_10
    · exact alpha_part_779_11
    · exact alpha_part_779_12
    · exact alpha_part_779_13
    · exact alpha_part_779_14
    · exact alpha_part_779_15
    · exact alpha_part_779_16
    · exact alpha_part_779_17
    · exact alpha_part_779_18
    · exact alpha_part_779_19
    · exact alpha_part_779_20
    · exact alpha_part_779_21
    · exact alpha_part_779_22
    · exact alpha_part_779_23
    · exact alpha_part_779_24
    · exact alpha_part_779_25
    · exact alpha_part_779_26
    · exact alpha_part_779_27
    · exact alpha_part_779_28
    · exact alpha_part_779_29
    · exact alpha_part_779_30
    · exact alpha_part_779_31
    · exact alpha_part_779_32
    · exact alpha_part_779_33
    · exact alpha_part_779_34
    · exact alpha_part_779_35
    · exact alpha_part_779_36
    · exact alpha_part_779_37
    · exact alpha_part_779_38
    · exact alpha_part_779_39
    · exact alpha_part_779_40
    · exact alpha_part_779_41
    · exact alpha_part_779_42
    · exact alpha_part_779_43
    · exact alpha_part_779_44
    · exact alpha_part_779_45
    · exact alpha_part_779_46
    · exact alpha_part_779_47
    · exact alpha_part_779_48
    · exact alpha_part_779_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
