module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized379 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253327268328744311527593 * (r3 col / rDen col % 65536) + 1277930526972861315413768 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r989 col / rDen col % 65536))) + (1276749810360783174628106 * (r13 col / rDen col % 65536) + 1247438335150905748726796 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r999 col / rDen col % 65536))) + (1172168006234310605613481 * (r23 col / rDen col % 65536) + 1193447846424377192128366 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1009 col / rDen col % 65536))) + (897312324578798307398007 * (r33 col / rDen col % 65536) + 1292029265750919982744285 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1019 col / rDen col % 65536))) + (1116171879166547538242220 * (r43 col / rDen col % 65536) + 1216479615016078309764959 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1029 col / rDen col % 65536))) + (1294942527223653605676277 * (r53 col / rDen col % 65536) + 1062210055293266673949501 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1039 col / rDen col % 65536))) + (1201697992135405027243580 * (r63 col / rDen col % 65536) + 1235124719960052412940032 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1049 col / rDen col % 65536))) + (1202920678364167492830112 * (r73 col / rDen col % 65536) + 1262567172347003048450035 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1059 col / rDen col % 65536))) + (1133252154809055181287440 * (r83 col / rDen col % 65536) + 1338910092014291387602536 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1069 col / rDen col % 65536))) + (1181857937895209457859236 * (r93 col / rDen col % 65536) + 1266474813779120782759156 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1079 col / rDen col % 65536))) + (1214096242651954368547586 * (r103 col / rDen col % 65536) + 1191430020727367629876744 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1089 col / rDen col % 65536))) + (1183888566840032328461676 * (r113 col / rDen col % 65536) + 1137727362661102136616311 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1099 col / rDen col % 65536))) + (1039318161424870832376978 * (r123 col / rDen col % 65536) + 1177807823032057223442606 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1109 col / rDen col % 65536))) + (1199905146956442886608229 * (r133 col / rDen col % 65536) + 1190205232464953292190495 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1119 col / rDen col % 65536))) + (1081963066641937452904501 * (r143 col / rDen col % 65536) + 1162770174422269945986001 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1129 col / rDen col % 65536))) + (1225737635235549107628992 * (r153 col / rDen col % 65536) + 1185518557811152175357488 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1139 col / rDen col % 65536))) + (1432972206879525610591210 * (r163 col / rDen col % 65536) + 1336253363509701744080536 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1149 col / rDen col % 65536))) + (1114902328799980147123264 * (r173 col / rDen col % 65536) + 1228873017139736568948656 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1159 col / rDen col % 65536))) + (1202589099493865231038291 * (r183 col / rDen col % 65536) + 1211577088502129895297331 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1169 col / rDen col % 65536))) + (1341432906125695231621000 * (r193 col / rDen col % 65536) + 1214460361436571890739760 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1179 col / rDen col % 65536))) + (1223217976695288442719979 * (r203 col / rDen col % 65536) + 1263272211949878627870847 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1189 col / rDen col % 65536))) + (1220333634700638513829745 * (r213 col / rDen col % 65536) + 1173560514746832019478737 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1199 col / rDen col % 65536))) + (1303517540081452240608034 * (r223 col / rDen col % 65536) + 1217002063346460199636972 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1209 col / rDen col % 65536))) + (1068966341859802759901846 * (r233 col / rDen col % 65536) + 1220052902312305491540962 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1219 col / rDen col % 65536))) + (1404523569813602823746473 * (r243 col / rDen col % 65536) + 1133441873078688018099283 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1229 col / rDen col % 65536))) + (1209735818057702177010814 * (r253 col / rDen col % 65536) + 1227835698039680953479088 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1239 col / rDen col % 65536))) + (1262251536376615343448925 * (r263 col / rDen col % 65536) + 1352283495149638335103915 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1249 col / rDen col % 65536))) + (1114863073131822569303714 * (r273 col / rDen col % 65536) + 1169676793840968112183097 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1259 col / rDen col % 65536))) + (1220115433225955753652925 * (r283 col / rDen col % 65536) + 1166960615764057171048975 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1269 col / rDen col % 65536))) + (1233746710467924403117714 * (r293 col / rDen col % 65536) + 1142707532219652538460248 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1279 col / rDen col % 65536))) + (1412831768935899663015572 * (r303 col / rDen col % 65536) + 1238755556628401188350847 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1289 col / rDen col % 65536))) + (1317000024298878292304768 * (r313 col / rDen col % 65536) + 1104553932882899754346928 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1299 col / rDen col % 65536))) + (1188020584986331699069822 * (r323 col / rDen col % 65536) + 1217737249427392229898796 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1309 col / rDen col % 65536))) + (861698926537983063310024 * (r333 col / rDen col % 65536) + 1289517453278672267226359 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1319 col / rDen col % 65536))) + (1343222882382630703733395 * (r343 col / rDen col % 65536) + 1352608101676421830655323 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1329 col / rDen col % 65536))) + (1273452060942026831026792 * (r353 col / rDen col % 65536) + 1153628344982671179288778 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1339 col / rDen col % 65536))) + (1247896710452371635227312 * (r363 col / rDen col % 65536) + 1180705791340586470597472 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1349 col / rDen col % 65536))) + (1214020835787869405729988 * (r373 col / rDen col % 65536) + 1211456152516398720033566 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1359 col / rDen col % 65536))) + (1310716387223568647968636 * (r383 col / rDen col % 65536) + 1058418234609921898594102 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1369 col / rDen col % 65536))) + (1149136839258068435848024 * (r393 col / rDen col % 65536) + 1294178499092677513459560 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1379 col / rDen col % 65536))) + (1201712095345246298441194 * (r403 col / rDen col % 65536) + 1195963855630170882285226 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1389 col / rDen col % 65536))) + (1241601978629653063852348 * (r413 col / rDen col % 65536) + 1164274453383630544082477 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1399 col / rDen col % 65536))) + (1215016295830130294227801 * (r423 col / rDen col % 65536) + 1206068681918034435635551 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1409 col / rDen col % 65536))) + (1260403861066697065133281 * (r433 col / rDen col % 65536) + 1229517038597975329530844 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1419 col / rDen col % 65536))) + (1114787107432058536145536 * (r443 col / rDen col % 65536) + 1230745255044043644099424 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1429 col / rDen col % 65536))) + (1146821672772004471185990 * (r453 col / rDen col % 65536) + 1171109532441427051821394 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1439 col / rDen col % 65536))) + (1225186898051300609187256 * (r463 col / rDen col % 65536) + 1254647299768777690492872 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1449 col / rDen col % 65536))) + (1233143063941744684091576 * (r473 col / rDen col % 65536) + 1172139056959856202308776 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1459 col / rDen col % 65536))) + (1201429162381662509696335 * (r483 col / rDen col % 65536) + 1220436295036372605859450 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177694222121136119573830680 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_379 (col : Nat) : specialized379 col = jrNat 379 col := by
  rfl

def alphaSpecial379 (b : Nat) : Nat :=
  sumNat (fun j => (specialized379 (20*b+j) - if 379 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_379 (b : Nat) : alphaPart 379 b = alphaSpecial379 b := by
  unfold alphaPart alphaSpecial379
  simp only [specialized_correct_379]

theorem alpha_part_379_0 : alphaPart 379 0 = 3873398752359270837903806 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_1 : alphaPart 379 1 = 4644051165379636172990379 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_2 : alphaPart 379 2 = 3814041287608028875708094 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_3 : alphaPart 379 3 = 5783733518454419058467469 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_4 : alphaPart 379 4 = 4878866045708605952515999 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_5 : alphaPart 379 5 = 4016951727867453617469368 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_6 : alphaPart 379 6 = 4585911756194148639886881 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_7 : alphaPart 379 7 = 4984266546785299662921829 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_8 : alphaPart 379 8 = 4450800381179567026133698 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_9 : alphaPart 379 9 = 3768864236910196666709767 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_10 : alphaPart 379 10 = 5364675075475421797090434 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_11 : alphaPart 379 11 = 3766681418827542515057546 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_12 : alphaPart 379 12 = 5927209464521945777950212 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_13 : alphaPart 379 13 = 3791500335913120155656099 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_14 : alphaPart 379 14 = 3581126293692688038859158 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_15 : alphaPart 379 15 = 5040824980969087979126983 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_16 : alphaPart 379 16 = 4575142018420382971810683 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_17 : alphaPart 379 17 = 3897603120973284111061084 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_18 : alphaPart 379 18 = 4098096336962679314746924 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_19 : alphaPart 379 19 = 5437430281262699142762954 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_20 : alphaPart 379 20 = 5157067868527725626484018 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_21 : alphaPart 379 21 = 4611867802645194890629561 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_22 : alphaPart 379 22 = 5508687588382923989438754 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_23 : alphaPart 379 23 = 4756951134368371378858142 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_24 : alphaPart 379 24 = 5702409681249490628606008 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_25 : alphaPart 379 25 = 5606962779429752233177254 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_26 : alphaPart 379 26 = 3771721770994337618781073 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_27 : alphaPart 379 27 = 3959911091511401050732446 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_28 : alphaPart 379 28 = 4908794098636777422275493 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_29 : alphaPart 379 29 = 4159562373440771080884855 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_30 : alphaPart 379 30 = 4756738997557465649596904 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_31 : alphaPart 379 31 = 5794288941796572283517420 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_32 : alphaPart 379 32 = 5081037231037912266725924 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_33 : alphaPart 379 33 = 4276406540929898376520087 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_34 : alphaPart 379 34 = 5715122848274566974768406 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_35 : alphaPart 379 35 = 4663143960179935741745228 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_36 : alphaPart 379 36 = 4701671576759484663104339 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_37 : alphaPart 379 37 = 4061355696272735263192224 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_38 : alphaPart 379 38 = 5246393609379917536385118 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_39 : alphaPart 379 39 = 3431114079023525255661547 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_40 : alphaPart 379 40 = 4020246808848815588426700 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_41 : alphaPart 379 41 = 4859698203171110147805853 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_42 : alphaPart 379 42 = 4361726071188510634473843 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_43 : alphaPart 379 43 = 5344662310639953097703257 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_44 : alphaPart 379 44 = 7200672283326417496595722 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_45 : alphaPart 379 45 = 4380628570465384892694309 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_46 : alphaPart 379 46 = 4478471338000576182940380 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_47 : alphaPart 379 47 = 4721813057360614467659495 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_48 : alphaPart 379 48 = 4431170773809156859682812 := by
  rw [alpha_special_eq_379]
  decide +kernel
theorem alpha_part_379_49 : alphaPart 379 49 = 5519895119951971110164127 := by
  rw [alpha_special_eq_379]
  decide +kernel

def alphaValues379 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3873398752359270837903806 else (if b < 2 then 4644051165379636172990379 else 3814041287608028875708094)) else (if b < 4 then 5783733518454419058467469 else (if b < 5 then 4878866045708605952515999 else 4016951727867453617469368))) else (if b < 9 then (if b < 7 then 4585911756194148639886881 else (if b < 8 then 4984266546785299662921829 else 4450800381179567026133698)) else (if b < 10 then 3768864236910196666709767 else (if b < 11 then 5364675075475421797090434 else 3766681418827542515057546)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5927209464521945777950212 else (if b < 14 then 3791500335913120155656099 else 3581126293692688038859158)) else (if b < 16 then 5040824980969087979126983 else (if b < 17 then 4575142018420382971810683 else 3897603120973284111061084))) else (if b < 21 then (if b < 19 then 4098096336962679314746924 else (if b < 20 then 5437430281262699142762954 else 5157067868527725626484018)) else (if b < 23 then (if b < 22 then 4611867802645194890629561 else 5508687588382923989438754) else (if b < 24 then 4756951134368371378858142 else 5702409681249490628606008))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5606962779429752233177254 else (if b < 27 then 3771721770994337618781073 else 3959911091511401050732446)) else (if b < 29 then 4908794098636777422275493 else (if b < 30 then 4159562373440771080884855 else 4756738997557465649596904))) else (if b < 34 then (if b < 32 then 5794288941796572283517420 else (if b < 33 then 5081037231037912266725924 else 4276406540929898376520087)) else (if b < 35 then 5715122848274566974768406 else (if b < 36 then 4663143960179935741745228 else 4701671576759484663104339)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4061355696272735263192224 else (if b < 39 then 5246393609379917536385118 else 3431114079023525255661547)) else (if b < 41 then 4020246808848815588426700 else (if b < 42 then 4859698203171110147805853 else 4361726071188510634473843))) else (if b < 46 then (if b < 44 then 5344662310639953097703257 else (if b < 45 then 7200672283326417496595722 else 4380628570465384892694309)) else (if b < 48 then (if b < 47 then 4478471338000576182940380 else 4721813057360614467659495) else (if b < 49 then 4431170773809156859682812 else 5519895119951971110164127))))))

theorem alpha_row_379 : alphaRow 379 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 379 380000000000000000000000000 alphaValues379
  · intro b
    fin_cases b
    · exact alpha_part_379_0
    · exact alpha_part_379_1
    · exact alpha_part_379_2
    · exact alpha_part_379_3
    · exact alpha_part_379_4
    · exact alpha_part_379_5
    · exact alpha_part_379_6
    · exact alpha_part_379_7
    · exact alpha_part_379_8
    · exact alpha_part_379_9
    · exact alpha_part_379_10
    · exact alpha_part_379_11
    · exact alpha_part_379_12
    · exact alpha_part_379_13
    · exact alpha_part_379_14
    · exact alpha_part_379_15
    · exact alpha_part_379_16
    · exact alpha_part_379_17
    · exact alpha_part_379_18
    · exact alpha_part_379_19
    · exact alpha_part_379_20
    · exact alpha_part_379_21
    · exact alpha_part_379_22
    · exact alpha_part_379_23
    · exact alpha_part_379_24
    · exact alpha_part_379_25
    · exact alpha_part_379_26
    · exact alpha_part_379_27
    · exact alpha_part_379_28
    · exact alpha_part_379_29
    · exact alpha_part_379_30
    · exact alpha_part_379_31
    · exact alpha_part_379_32
    · exact alpha_part_379_33
    · exact alpha_part_379_34
    · exact alpha_part_379_35
    · exact alpha_part_379_36
    · exact alpha_part_379_37
    · exact alpha_part_379_38
    · exact alpha_part_379_39
    · exact alpha_part_379_40
    · exact alpha_part_379_41
    · exact alpha_part_379_42
    · exact alpha_part_379_43
    · exact alpha_part_379_44
    · exact alpha_part_379_45
    · exact alpha_part_379_46
    · exact alpha_part_379_47
    · exact alpha_part_379_48
    · exact alpha_part_379_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
