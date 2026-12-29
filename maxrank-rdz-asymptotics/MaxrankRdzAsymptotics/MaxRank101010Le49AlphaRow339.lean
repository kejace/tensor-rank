module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized339 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198279604458046323097907 * (r3 col / rDen col % 65536) + 1277930526972861315413768 * (r493 col / rDen col % 65536) + 1200493121743519144433304 * (r989 col / rDen col % 65536))) + (1380426930791857906377866 * (r13 col / rDen col % 65536) + 1247438335150905748726796 * (r503 col / rDen col % 65536) + 1254085474898390179151054 * (r999 col / rDen col % 65536))) + (1240034558863149947699241 * (r23 col / rDen col % 65536) + 1193447846424377192128366 * (r513 col / rDen col % 65536) + 1137686692557736688056222 * (r1009 col / rDen col % 65536))) + (1325774085969388251299788 * (r33 col / rDen col % 65536) + 1292029265750919982744285 * (r523 col / rDen col % 65536) + 1235404368300312973701724 * (r1019 col / rDen col % 65536))) + (1109178203744325108101548 * (r43 col / rDen col % 65536) + 1216479615016078309764959 * (r533 col / rDen col % 65536) + 1193584607125929323151700 * (r1029 col / rDen col % 65536))) + (1205624099861923795592854 * (r53 col / rDen col % 65536) + 1062210055293266673949501 * (r543 col / rDen col % 65536) + 1211405449498664202954526 * (r1039 col / rDen col % 65536))) + (1245594643317426764784530 * (r63 col / rDen col % 65536) + 1235124719960052412940032 * (r553 col / rDen col % 65536) + 1405355963926715905704832 * (r1049 col / rDen col % 65536))) + (1167704233349935575945685 * (r73 col / rDen col % 65536) + 1262567172347003048450035 * (r563 col / rDen col % 65536) + 1117676375295251869701735 * (r1059 col / rDen col % 65536))) + (1247301343159463059835056 * (r83 col / rDen col % 65536) + 1338910092014291387602536 * (r573 col / rDen col % 65536) + 1230921097781797375717726 * (r1069 col / rDen col % 65536))) + (1255848980300355997385226 * (r93 col / rDen col % 65536) + 1266474813779120782759156 * (r583 col / rDen col % 65536) + 1501958550191877961370386 * (r1079 col / rDen col % 65536))) + (1212118109776247225867540 * (r103 col / rDen col % 65536) + 1191430020727367629876744 * (r593 col / rDen col % 65536) + 1182877128228981191006824 * (r1089 col / rDen col % 65536))) + (1181138388071519851638156 * (r113 col / rDen col % 65536) + 1137727362661102136616311 * (r603 col / rDen col % 65536) + 1349522587635171336612084 * (r1099 col / rDen col % 65536))) + (1150106839242689149252140 * (r123 col / rDen col % 65536) + 1177807823032057223442606 * (r613 col / rDen col % 65536) + 1243110764020540450828106 * (r1109 col / rDen col % 65536))) + (1193431822874572518679360 * (r133 col / rDen col % 65536) + 1190205232464953292190495 * (r623 col / rDen col % 65536) + 1291648989122490727114432 * (r1119 col / rDen col % 65536))) + (1302815726760452777497126 * (r143 col / rDen col % 65536) + 1162770174422269945986001 * (r633 col / rDen col % 65536) + 1163031444992853801981142 * (r1129 col / rDen col % 65536))) + (1215791236801770740097760 * (r153 col / rDen col % 65536) + 1185518557811152175357488 * (r643 col / rDen col % 65536) + 1154003832709111632682858 * (r1139 col / rDen col % 65536))) + (1325154122529495180421510 * (r163 col / rDen col % 65536) + 1336253363509701744080536 * (r653 col / rDen col % 65536) + 1280103395696175736086916 * (r1149 col / rDen col % 65536))) + (1193422001772334421950768 * (r173 col / rDen col % 65536) + 1228873017139736568948656 * (r663 col / rDen col % 65536) + 1190188668597762562349041 * (r1159 col / rDen col % 65536))) + (1214150958484730524980211 * (r183 col / rDen col % 65536) + 1211577088502129895297331 * (r673 col / rDen col % 65536) + 1244931126539825238615409 * (r1169 col / rDen col % 65536))) + (1046991448540041007196344 * (r193 col / rDen col % 65536) + 1214460361436571890739760 * (r683 col / rDen col % 65536) + 1206026553878328316762074 * (r1179 col / rDen col % 65536))) + (1210529941935354579167545 * (r203 col / rDen col % 65536) + 1263272211949878627870847 * (r693 col / rDen col % 65536) + 1228693892414980682221807 * (r1189 col / rDen col % 65536))) + (1194832420242477607393928 * (r213 col / rDen col % 65536) + 1173560514746832019478737 * (r703 col / rDen col % 65536) + 1221005632554775677581128 * (r1199 col / rDen col % 65536))) + (1402620182555273471689750 * (r223 col / rDen col % 65536) + 1217002063346460199636972 * (r713 col / rDen col % 65536) + 1217528842109614504562082 * (r1209 col / rDen col % 65536))) + (1406079326599590720946538 * (r233 col / rDen col % 65536) + 1220052902312305491540962 * (r723 col / rDen col % 65536) + 1221575957570883497169509 * (r1219 col / rDen col % 65536))) + (1369977706293183569905624 * (r243 col / rDen col % 65536) + 1133441873078688018099283 * (r733 col / rDen col % 65536) + 1142013000980875748268232 * (r1229 col / rDen col % 65536))) + (1227819506473628958055484 * (r253 col / rDen col % 65536) + 1227835698039680953479088 * (r743 col / rDen col % 65536) + 1303137697890373665711952 * (r1239 col / rDen col % 65536))) + (1114647725598430688431222 * (r263 col / rDen col % 65536) + 1352283495149638335103915 * (r753 col / rDen col % 65536) + 1054894555285380294341602 * (r1249 col / rDen col % 65536))) + (963146650465742487990260 * (r273 col / rDen col % 65536) + 1169676793840968112183097 * (r763 col / rDen col % 65536) + 1263694697534855386241012 * (r1259 col / rDen col % 65536))) + (1217967853012017086572072 * (r283 col / rDen col % 65536) + 1166960615764057171048975 * (r773 col / rDen col % 65536) + 1186667094106290096859672 * (r1269 col / rDen col % 65536))) + (1212900795606885681225094 * (r293 col / rDen col % 65536) + 1142707532219652538460248 * (r783 col / rDen col % 65536) + 1171172982788168589804740 * (r1279 col / rDen col % 65536))) + (1012808107859609932243465 * (r303 col / rDen col % 65536) + 1238755556628401188350847 * (r793 col / rDen col % 65536) + 1193531148556826723472127 * (r1289 col / rDen col % 65536))) + (1209933730413532415964740 * (r313 col / rDen col % 65536) + 1104553932882899754346928 * (r803 col / rDen col % 65536) + 1208368078579548022001708 * (r1299 col / rDen col % 65536))) + (1146889889800262940542764 * (r323 col / rDen col % 65536) + 1217737249427392229898796 * (r813 col / rDen col % 65536) + 1197371726114586724706116 * (r1309 col / rDen col % 65536))) + (1214031757522033570624933 * (r333 col / rDen col % 65536) + 1289517453278672267226359 * (r823 col / rDen col % 65536) + 1210517801079964008854467 * (r1319 col / rDen col % 65536))) + (1187556321993174669261643 * (r343 col / rDen col % 65536) + 1352608101676421830655323 * (r833 col / rDen col % 65536) + 1188288544649042922946817 * (r1329 col / rDen col % 65536))) + (1391053821239972019208222 * (r353 col / rDen col % 65536) + 1153628344982671179288778 * (r843 col / rDen col % 65536) + 1159784242413879531714563 * (r1339 col / rDen col % 65536))) + (1348369961494384049515680 * (r363 col / rDen col % 65536) + 1180705791340586470597472 * (r853 col / rDen col % 65536) + 1149515561984398047059292 * (r1349 col / rDen col % 65536))) + (1203608412906424722701656 * (r373 col / rDen col % 65536) + 1211456152516398720033566 * (r863 col / rDen col % 65536) + 1135420609507236234431476 * (r1359 col / rDen col % 65536))) + (1133331999241240639592302 * (r383 col / rDen col % 65536) + 1058418234609921898594102 * (r873 col / rDen col % 65536) + 1244484875896782897139165 * (r1369 col / rDen col % 65536))) + (1251167220038924982895604 * (r393 col / rDen col % 65536) + 1294178499092677513459560 * (r883 col / rDen col % 65536) + 1223580606331924808286354 * (r1379 col / rDen col % 65536))) + (1236062783399001349941868 * (r403 col / rDen col % 65536) + 1195963855630170882285226 * (r893 col / rDen col % 65536) + 1023174694879919113552526 * (r1389 col / rDen col % 65536))) + (1255911996424243755991281 * (r413 col / rDen col % 65536) + 1164274453383630544082477 * (r903 col / rDen col % 65536) + 1196382380831673327823821 * (r1399 col / rDen col % 65536))) + (1200925864831015970428051 * (r423 col / rDen col % 65536) + 1206068681918034435635551 * (r913 col / rDen col % 65536) + 1219511132223077865028301 * (r1409 col / rDen col % 65536))) + (1176895365404691831808498 * (r433 col / rDen col % 65536) + 1229517038597975329530844 * (r923 col / rDen col % 65536) + 1158371853578515411357752 * (r1419 col / rDen col % 65536))) + (1066703224881100738453024 * (r443 col / rDen col % 65536) + 1230745255044043644099424 * (r933 col / rDen col % 65536) + 1158690890354557446542587 * (r1429 col / rDen col % 65536))) + (1305033855454990787507854 * (r453 col / rDen col % 65536) + 1171109532441427051821394 * (r943 col / rDen col % 65536) + 1146095399261744697527815 * (r1439 col / rDen col % 65536))) + (1180802094119226533374288 * (r463 col / rDen col % 65536) + 1254647299768777690492872 * (r953 col / rDen col % 65536) + 961148739983972097064618 * (r1449 col / rDen col % 65536))) + (1245018276517586862931401 * (r473 col / rDen col % 65536) + 1172139056959856202308776 * (r963 col / rDen col % 65536) + 1170654410478552188231272 * (r1459 col / rDen col % 65536))) + (1203261178791338496726139 * (r483 col / rDen col % 65536) + 1220436295036372605859450 * (r973 col / rDen col % 65536) + 1098571217418912426737934 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177991129699968228766499319 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_339 (col : Nat) : specialized339 col = jrNat 339 col := by
  rfl

def alphaSpecial339 (b : Nat) : Nat :=
  sumNat (fun j => (specialized339 (20*b+j) - if 339 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_339 (b : Nat) : alphaPart 339 b = alphaSpecial339 b := by
  unfold alphaPart alphaSpecial339
  simp only [specialized_correct_339]

theorem alpha_part_339_0 : alphaPart 339 0 = 5209668447032657212115083 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_1 : alphaPart 339 1 = 4795000975655532097265219 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_2 : alphaPart 339 2 = 4064365880484226186170622 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_3 : alphaPart 339 3 = 4008144661885279248622611 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_4 : alphaPart 339 4 = 4958071273578120533534855 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_5 : alphaPart 339 5 = 4857503524539007255926136 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_6 : alphaPart 339 6 = 5509730332162761354020678 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_7 : alphaPart 339 7 = 4747919678267430471830233 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_8 : alphaPart 339 8 = 4298234897800705592908286 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_9 : alphaPart 339 9 = 3260562962538829995888192 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_10 : alphaPart 339 10 = 4995905380104153915682525 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_11 : alphaPart 339 11 = 5448410780386978967844410 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_12 : alphaPart 339 12 = 5357973378184892566134775 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_13 : alphaPart 339 13 = 4547602264542286258105186 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_14 : alphaPart 339 14 = 3746669263991543177397185 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_15 : alphaPart 339 15 = 3651212911803203975868382 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_16 : alphaPart 339 16 = 5698621669585951347594978 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_17 : alphaPart 339 17 = 5234343992587067742232844 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_18 : alphaPart 339 18 = 4840835745016994332634976 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_19 : alphaPart 339 19 = 4978655441637526750016566 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_20 : alphaPart 339 20 = 5369427338069196996936726 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_21 : alphaPart 339 21 = 4654495107495107491010212 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_22 : alphaPart 339 22 = 4828275314670913722713044 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_23 : alphaPart 339 23 = 2692853679742760117650243 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_24 : alphaPart 339 24 = 4356001772019416549908017 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_25 : alphaPart 339 25 = 3412048951517758708123685 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_26 : alphaPart 339 26 = 3390808203733202947864348 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_27 : alphaPart 339 27 = 4857987454684955494230439 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_28 : alphaPart 339 28 = 3475949242239685518956570 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_29 : alphaPart 339 29 = 4743639960773632463599558 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_30 : alphaPart 339 30 = 4116478411008980619367070 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_31 : alphaPart 339 31 = 5574122069709766022602480 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_32 : alphaPart 339 32 = 3355410742646244515790241 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_33 : alphaPart 339 33 = 4223195642802257848194743 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_34 : alphaPart 339 34 = 3351412572897073808015649 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_35 : alphaPart 339 35 = 3027909724705642346474223 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_36 : alphaPart 339 36 = 4343586626812372642453219 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_37 : alphaPart 339 37 = 4177031233926677930277579 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_38 : alphaPart 339 38 = 3648134338793803838607917 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_39 : alphaPart 339 39 = 5682262732371453335618367 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_40 : alphaPart 339 40 = 4892962685456328286167088 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_41 : alphaPart 339 41 = 5305552969375088094965981 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_42 : alphaPart 339 42 = 4558959334416542456431055 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_43 : alphaPart 339 43 = 5156843100985393359414009 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_44 : alphaPart 339 44 = 4401465213215652321945776 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_45 : alphaPart 339 45 = 4446638352025599697005319 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_46 : alphaPart 339 46 = 4130388557346530093758407 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_47 : alphaPart 339 47 = 5227019610127254386235646 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_48 : alphaPart 339 48 = 3643704088643978920235335 := by
  rw [alpha_special_eq_339]
  decide +kernel
theorem alpha_part_339_49 : alphaPart 339 49 = 4072695993997615973678144 := by
  rw [alpha_special_eq_339]
  decide +kernel

def alphaValues339 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5209668447032657212115083 else (if b < 2 then 4795000975655532097265219 else 4064365880484226186170622)) else (if b < 4 then 4008144661885279248622611 else (if b < 5 then 4958071273578120533534855 else 4857503524539007255926136))) else (if b < 9 then (if b < 7 then 5509730332162761354020678 else (if b < 8 then 4747919678267430471830233 else 4298234897800705592908286)) else (if b < 10 then 3260562962538829995888192 else (if b < 11 then 4995905380104153915682525 else 5448410780386978967844410)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5357973378184892566134775 else (if b < 14 then 4547602264542286258105186 else 3746669263991543177397185)) else (if b < 16 then 3651212911803203975868382 else (if b < 17 then 5698621669585951347594978 else 5234343992587067742232844))) else (if b < 21 then (if b < 19 then 4840835745016994332634976 else (if b < 20 then 4978655441637526750016566 else 5369427338069196996936726)) else (if b < 23 then (if b < 22 then 4654495107495107491010212 else 4828275314670913722713044) else (if b < 24 then 2692853679742760117650243 else 4356001772019416549908017))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3412048951517758708123685 else (if b < 27 then 3390808203733202947864348 else 4857987454684955494230439)) else (if b < 29 then 3475949242239685518956570 else (if b < 30 then 4743639960773632463599558 else 4116478411008980619367070))) else (if b < 34 then (if b < 32 then 5574122069709766022602480 else (if b < 33 then 3355410742646244515790241 else 4223195642802257848194743)) else (if b < 35 then 3351412572897073808015649 else (if b < 36 then 3027909724705642346474223 else 4343586626812372642453219)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4177031233926677930277579 else (if b < 39 then 3648134338793803838607917 else 5682262732371453335618367)) else (if b < 41 then 4892962685456328286167088 else (if b < 42 then 5305552969375088094965981 else 4558959334416542456431055))) else (if b < 46 then (if b < 44 then 5156843100985393359414009 else (if b < 45 then 4401465213215652321945776 else 4446638352025599697005319)) else (if b < 48 then (if b < 47 then 4130388557346530093758407 else 5227019610127254386235646) else (if b < 49 then 3643704088643978920235335 else 4072695993997615973678144))))))

theorem alpha_row_339 : alphaRow 339 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 339 380000000000000000000000000 alphaValues339
  · intro b
    fin_cases b
    · exact alpha_part_339_0
    · exact alpha_part_339_1
    · exact alpha_part_339_2
    · exact alpha_part_339_3
    · exact alpha_part_339_4
    · exact alpha_part_339_5
    · exact alpha_part_339_6
    · exact alpha_part_339_7
    · exact alpha_part_339_8
    · exact alpha_part_339_9
    · exact alpha_part_339_10
    · exact alpha_part_339_11
    · exact alpha_part_339_12
    · exact alpha_part_339_13
    · exact alpha_part_339_14
    · exact alpha_part_339_15
    · exact alpha_part_339_16
    · exact alpha_part_339_17
    · exact alpha_part_339_18
    · exact alpha_part_339_19
    · exact alpha_part_339_20
    · exact alpha_part_339_21
    · exact alpha_part_339_22
    · exact alpha_part_339_23
    · exact alpha_part_339_24
    · exact alpha_part_339_25
    · exact alpha_part_339_26
    · exact alpha_part_339_27
    · exact alpha_part_339_28
    · exact alpha_part_339_29
    · exact alpha_part_339_30
    · exact alpha_part_339_31
    · exact alpha_part_339_32
    · exact alpha_part_339_33
    · exact alpha_part_339_34
    · exact alpha_part_339_35
    · exact alpha_part_339_36
    · exact alpha_part_339_37
    · exact alpha_part_339_38
    · exact alpha_part_339_39
    · exact alpha_part_339_40
    · exact alpha_part_339_41
    · exact alpha_part_339_42
    · exact alpha_part_339_43
    · exact alpha_part_339_44
    · exact alpha_part_339_45
    · exact alpha_part_339_46
    · exact alpha_part_339_47
    · exact alpha_part_339_48
    · exact alpha_part_339_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
