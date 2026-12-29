module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized34 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198161845778221915752690 * (r0 col / rDen col % 65536) + 1289296589827174980239332 * (r493 col / rDen col % 65536) + 1199211585677916831791442 * (r984 col / rDen col % 65536))) + (932642536989099790731372 * (r10 col / rDen col % 65536) + 1060441875639001534208256 * (r503 col / rDen col % 65536) + 1317004630325576502347456 * (r994 col / rDen col % 65536))) + (1265375352954503778751699 * (r20 col / rDen col % 65536) + 1189334936503010146514248 * (r513 col / rDen col % 65536) + 1159234495764984688605720 * (r1004 col / rDen col % 65536))) + (1181906860183379065523920 * (r30 col / rDen col % 65536) + 1286641844354265017357128 * (r523 col / rDen col % 65536) + 1101838172697372361160488 * (r1014 col / rDen col % 65536))) + (1289420453276864621558140 * (r40 col / rDen col % 65536) + 1162863022607896347023456 * (r533 col / rDen col % 65536) + 1092999948197972474874496 * (r1024 col / rDen col % 65536))) + (1210078678255379123612890 * (r50 col / rDen col % 65536) + 1160442051401549425300087 * (r543 col / rDen col % 65536) + 1206579049242780261375382 * (r1034 col / rDen col % 65536))) + (1419187312603080109144505 * (r60 col / rDen col % 65536) + 1085788678801043941314419 * (r553 col / rDen col % 65536) + 1047916367321141656468619 * (r1044 col / rDen col % 65536))) + (1104365092968658814139624 * (r70 col / rDen col % 65536) + 1095654278013523046705920 * (r563 col / rDen col % 65536) + 1284889749725451633788128 * (r1054 col / rDen col % 65536))) + (1240835229763940697315706 * (r80 col / rDen col % 65536) + 1337636328611264560895530 * (r573 col / rDen col % 65536) + 1235118997730213120572996 * (r1064 col / rDen col % 65536))) + (1295199305581505290567316 * (r90 col / rDen col % 65536) + 1292614658483223612033504 * (r583 col / rDen col % 65536) + 1440695087187924344038296 * (r1074 col / rDen col % 65536))) + (1249075661778358421743336 * (r100 col / rDen col % 65536) + 1152863793070041932184136 * (r593 col / rDen col % 65536) + 1202289314363435078422900 * (r1084 col / rDen col % 65536))) + (1205238463741718825013224 * (r110 col / rDen col % 65536) + 1206036775876734043099258 * (r603 col / rDen col % 65536) + 1251918272535379069465732 * (r1094 col / rDen col % 65536))) + (1269739450971071261042968 * (r120 col / rDen col % 65536) + 1099247799156207167056324 * (r613 col / rDen col % 65536) + 1092390007458444459359542 * (r1104 col / rDen col % 65536))) + (1250277262752803013697408 * (r130 col / rDen col % 65536) + 1161760386411088651419128 * (r623 col / rDen col % 65536) + 1130834220286831161655552 * (r1114 col / rDen col % 65536))) + (1239593216023164760481326 * (r140 col / rDen col % 65536) + 1208978932548407754352126 * (r633 col / rDen col % 65536) + 1209087507292491028040164 * (r1124 col / rDen col % 65536))) + (1258231080764936533743772 * (r150 col / rDen col % 65536) + 1267631571222100296072336 * (r643 col / rDen col % 65536) + 1228105879101953629759216 * (r1134 col / rDen col % 65536))) + (1248753218497382685843256 * (r160 col / rDen col % 65536) + 1176073389207980217808576 * (r653 col / rDen col % 65536) + 1155331558313086533594856 * (r1144 col / rDen col % 65536))) + (1234940906243925299712922 * (r170 col / rDen col % 65536) + 1322026393568117615353600 * (r663 col / rDen col % 65536) + 1272239835144214968918400 * (r1154 col / rDen col % 65536))) + (1260400545237015966515611 * (r180 col / rDen col % 65536) + 1100606255784020729805586 * (r673 col / rDen col % 65536) + 1059603942252999490719862 * (r1164 col / rDen col % 65536))) + (1127676350981709308718709 * (r190 col / rDen col % 65536) + 1212863581428670660871218 * (r683 col / rDen col % 65536) + 1204814565679889050685530 * (r1174 col / rDen col % 65536))) + (1216721530263300701068579 * (r200 col / rDen col % 65536) + 1369835291068222941524353 * (r693 col / rDen col % 65536) + 1220969438142432968003107 * (r1184 col / rDen col % 65536))) + (1214486897733574187452696 * (r210 col / rDen col % 65536) + 1191961238598209953516726 * (r703 col / rDen col % 65536) + 1194240523635848344817936 * (r1194 col / rDen col % 65536))) + (1000506824719766110663844 * (r220 col / rDen col % 65536) + 1401849857823034746441828 * (r713 col / rDen col % 65536) + 1017937120836267730192497 * (r1204 col / rDen col % 65536))) + (1258510437957815929480617 * (r230 col / rDen col % 65536) + 1200207386403370295794746 * (r723 col / rDen col % 65536) + 1169515503096426561549146 * (r1214 col / rDen col % 65536))) + (1254367685790242360042864 * (r240 col / rDen col % 65536) + 1233268618073105438908640 * (r733 col / rDen col % 65536) + 1285403531865715137638528 * (r1224 col / rDen col % 65536))) + (1311173505568319096796046 * (r250 col / rDen col % 65536) + 1105974426660488564969911 * (r743 col / rDen col % 65536) + 1114146763814381701690978 * (r1234 col / rDen col % 65536))) + (1090085028097545971075182 * (r260 col / rDen col % 65536) + 1136614923977801054324368 * (r753 col / rDen col % 65536) + 1270562171896746086086624 * (r1244 col / rDen col % 65536))) + (1581304495626106716163336 * (r270 col / rDen col % 65536) + 1231827827856116520006676 * (r763 col / rDen col % 65536) + 1230018841196132322110376 * (r1254 col / rDen col % 65536))) + (1253474583569636074863352 * (r280 col / rDen col % 65536) + 1186035471002306869811143 * (r773 col / rDen col % 65536) + 1206461518282590725320904 * (r1264 col / rDen col % 65536))) + (1196537139555917252796322 * (r290 col / rDen col % 65536) + 1303109682963309301504282 * (r783 col / rDen col % 65536) + 1191696916842464344060277 * (r1274 col / rDen col % 65536))) + (1105501970527931372289286 * (r300 col / rDen col % 65536) + 1167471639335954249437646 * (r793 col / rDen col % 65536) + 1249493991865751759225269 * (r1284 col / rDen col % 65536))) + (1208542654527821311168753 * (r310 col / rDen col % 65536) + 1156170783887965922306713 * (r803 col / rDen col % 65536) + 1209667384494452587694345 * (r1294 col / rDen col % 65536))) + (1342267582043491920243160 * (r320 col / rDen col % 65536) + 999850512499430063403816 * (r813 col / rDen col % 65536) + 1081379086388591419653436 * (r1304 col / rDen col % 65536))) + (1206986341030086785761759 * (r330 col / rDen col % 65536) + 1312956490653602828535778 * (r823 col / rDen col % 65536) + 1203515785693147910596942 * (r1314 col / rDen col % 65536))) + (1206713876972608877185357 * (r340 col / rDen col % 65536) + 1208241778332422303362609 * (r833 col / rDen col % 65536) + 1209875006867449673729669 * (r1324 col / rDen col % 65536))) + (1034103321569334976793593 * (r350 col / rDen col % 65536) + 1161150074936020405647190 * (r843 col / rDen col % 65536) + 1253157216879798372300918 * (r1334 col / rDen col % 65536))) + (1035631630059001297348126 * (r360 col / rDen col % 65536) + 1272146534273326199896651 * (r853 col / rDen col % 65536) + 1101828237840531543528858 * (r1344 col / rDen col % 65536))) + (1113752719171576257542656 * (r370 col / rDen col % 65536) + 1063988402858577332347776 * (r863 col / rDen col % 65536) + 1444163364882562093425676 * (r1354 col / rDen col % 65536))) + (1166148705289209336007549 * (r380 col / rDen col % 65536) + 1243912864452635770500227 * (r873 col / rDen col % 65536) + 1194318386353844475089119 * (r1364 col / rDen col % 65536))) + (1229385290649072214716028 * (r390 col / rDen col % 65536) + 1160377125101780964813280 * (r883 col / rDen col % 65536) + 1191695516113015319795528 * (r1374 col / rDen col % 65536))) + (1471691800465596994972686 * (r400 col / rDen col % 65536) + 1295311268398795814859521 * (r893 col / rDen col % 65536) + 1336773647032889295040734 * (r1384 col / rDen col % 65536))) + (1208303991741048090845391 * (r410 col / rDen col % 65536) + 1209688387616199711823396 * (r903 col / rDen col % 65536) + 1192739043361320370640476 * (r1394 col / rDen col % 65536))) + (1227199278124090084985426 * (r420 col / rDen col % 65536) + 1167754956784414582316356 * (r913 col / rDen col % 65536) + 1142148456369954922565026 * (r1404 col / rDen col % 65536))) + (1107835690725591307610984 * (r430 col / rDen col % 65536) + 1245052826018856194565416 * (r923 col / rDen col % 65536) + 1180822378632536743681796 * (r1414 col / rDen col % 65536))) + (1315216478282265943623157 * (r440 col / rDen col % 65536) + 1166890447398005536033849 * (r933 col / rDen col % 65536) + 1079431510578869449784389 * (r1424 col / rDen col % 65536))) + (1339783613025099728033230 * (r450 col / rDen col % 65536) + 1341415597757956337078760 * (r943 col / rDen col % 65536) + 1370597353870740645249100 * (r1434 col / rDen col % 65536))) + (1240713944914672077450790 * (r460 col / rDen col % 65536) + 1163370880412898885680716 * (r953 col / rDen col % 65536) + 990509917899144980983816 * (r1444 col / rDen col % 65536))) + (1135714341832382902144625 * (r470 col / rDen col % 65536) + 1087059855997270018280313 * (r963 col / rDen col % 65536) + 1271429067154561438485609 * (r1454 col / rDen col % 65536))) + (1148460151519403829662084 * (r480 col / rDen col % 65536) + 1143720527985540405343076 * (r973 col / rDen col % 65536) + 1267491548319883318504601 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177262331574850280472138259 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_34 (col : Nat) : specialized34 col = jrNat 34 col := by
  rfl

def alphaSpecial34 (b : Nat) : Nat :=
  sumNat (fun j => (specialized34 (20*b+j) - if 34 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_34 (b : Nat) : alphaPart 34 b = alphaSpecial34 b := by
  unfold alphaPart alphaSpecial34
  simp only [specialized_correct_34]

theorem alpha_part_34_0 : alphaPart 34 0 = 5203864823453149132683077 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_1 : alphaPart 34 1 = 4770430430284844424848220 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_2 : alphaPart 34 2 = 5674253880332480901784421 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_3 : alphaPart 34 3 = 3560938923477902198784302 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_4 : alphaPart 34 4 = 5092536348909046117327893 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_5 : alphaPart 34 5 = 5357515223047217477834406 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_6 : alphaPart 34 6 = 5921210043309670621115381 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_7 : alphaPart 34 7 = 6118651924103815800975692 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_8 : alphaPart 34 8 = 6641176816910419326232988 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_9 : alphaPart 34 9 = 5677942820730001261407002 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_10 : alphaPart 34 10 = 4441135256850159085495951 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_11 : alphaPart 34 11 = 4115043606237677150368196 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_12 : alphaPart 34 12 = 5345173344823072001894314 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_13 : alphaPart 34 13 = 4819062008547898507295847 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_14 : alphaPart 34 14 = 4787514781925979913187424 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_15 : alphaPart 34 15 = 4084183905514576363917950 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_16 : alphaPart 34 16 = 4304728844482643546122969 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_17 : alphaPart 34 17 = 5241450295814792497392835 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_18 : alphaPart 34 18 = 5705970700004424349758800 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_19 : alphaPart 34 19 = 5674903590660570484875726 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_20 : alphaPart 34 20 = 7029917129142419242351843 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_21 : alphaPart 34 21 = 4857521611971821397490318 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_22 : alphaPart 34 22 = 5964426615146815050309835 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_23 : alphaPart 34 23 = 6592193681624841698414141 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_24 : alphaPart 34 24 = 5641823547333911022744707 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_25 : alphaPart 34 25 = 5024810199246848206882187 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_26 : alphaPart 34 26 = 4800382177387960332747028 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_27 : alphaPart 34 27 = 5915636740213352396810086 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_28 : alphaPart 34 28 = 7464798334425946677564910 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_29 : alphaPart 34 29 = 5720157587352733104552567 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_30 : alphaPart 34 30 = 5803377298162226087290174 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_31 : alphaPart 34 31 = 6599970982072274573316461 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_32 : alphaPart 34 32 = 6484416379949972887252371 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_33 : alphaPart 34 33 = 6172219419856795145769522 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_34 : alphaPart 34 34 = 5218563955391311061364605 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_35 : alphaPart 34 35 = 4273823664098497766350679 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_36 : alphaPart 34 36 = 5408263142958655843994728 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_37 : alphaPart 34 37 = 4771767204751486391218441 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_38 : alphaPart 34 38 = 5545151199154624730717841 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_39 : alphaPart 34 39 = 5128461839333154716577499 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_40 : alphaPart 34 40 = 6190758491324649929394574 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_41 : alphaPart 34 41 = 6413913397296812790718977 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_42 : alphaPart 34 42 = 5470015131291790218894671 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_43 : alphaPart 34 43 = 5527643225539696570683827 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_44 : alphaPart 34 44 = 5106499883130406597875689 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_45 : alphaPart 34 45 = 3843542565427363792488605 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_46 : alphaPart 34 46 = 7399112856912796915906418 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_47 : alphaPart 34 47 = 4578299519232706608376793 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_48 : alphaPart 34 48 = 4309578485662848858591701 := by
  rw [alpha_special_eq_34]
  decide +kernel
theorem alpha_part_34_49 : alphaPart 34 49 = 5576498905697339188119191 := by
  rw [alpha_special_eq_34]
  decide +kernel

def alphaValues34 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5203864823453149132683077 else (if b < 2 then 4770430430284844424848220 else 5674253880332480901784421)) else (if b < 4 then 3560938923477902198784302 else (if b < 5 then 5092536348909046117327893 else 5357515223047217477834406))) else (if b < 9 then (if b < 7 then 5921210043309670621115381 else (if b < 8 then 6118651924103815800975692 else 6641176816910419326232988)) else (if b < 10 then 5677942820730001261407002 else (if b < 11 then 4441135256850159085495951 else 4115043606237677150368196)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5345173344823072001894314 else (if b < 14 then 4819062008547898507295847 else 4787514781925979913187424)) else (if b < 16 then 4084183905514576363917950 else (if b < 17 then 4304728844482643546122969 else 5241450295814792497392835))) else (if b < 21 then (if b < 19 then 5705970700004424349758800 else (if b < 20 then 5674903590660570484875726 else 7029917129142419242351843)) else (if b < 23 then (if b < 22 then 4857521611971821397490318 else 5964426615146815050309835) else (if b < 24 then 6592193681624841698414141 else 5641823547333911022744707))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5024810199246848206882187 else (if b < 27 then 4800382177387960332747028 else 5915636740213352396810086)) else (if b < 29 then 7464798334425946677564910 else (if b < 30 then 5720157587352733104552567 else 5803377298162226087290174))) else (if b < 34 then (if b < 32 then 6599970982072274573316461 else (if b < 33 then 6484416379949972887252371 else 6172219419856795145769522)) else (if b < 35 then 5218563955391311061364605 else (if b < 36 then 4273823664098497766350679 else 5408263142958655843994728)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4771767204751486391218441 else (if b < 39 then 5545151199154624730717841 else 5128461839333154716577499)) else (if b < 41 then 6190758491324649929394574 else (if b < 42 then 6413913397296812790718977 else 5470015131291790218894671))) else (if b < 46 then (if b < 44 then 5527643225539696570683827 else (if b < 45 then 5106499883130406597875689 else 3843542565427363792488605)) else (if b < 48 then (if b < 47 then 7399112856912796915906418 else 4578299519232706608376793) else (if b < 49 then 4309578485662848858591701 else 5576498905697339188119191))))))

theorem alpha_row_34 : alphaRow 34 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 34 380000000000000000000000000 alphaValues34
  · intro b
    fin_cases b
    · exact alpha_part_34_0
    · exact alpha_part_34_1
    · exact alpha_part_34_2
    · exact alpha_part_34_3
    · exact alpha_part_34_4
    · exact alpha_part_34_5
    · exact alpha_part_34_6
    · exact alpha_part_34_7
    · exact alpha_part_34_8
    · exact alpha_part_34_9
    · exact alpha_part_34_10
    · exact alpha_part_34_11
    · exact alpha_part_34_12
    · exact alpha_part_34_13
    · exact alpha_part_34_14
    · exact alpha_part_34_15
    · exact alpha_part_34_16
    · exact alpha_part_34_17
    · exact alpha_part_34_18
    · exact alpha_part_34_19
    · exact alpha_part_34_20
    · exact alpha_part_34_21
    · exact alpha_part_34_22
    · exact alpha_part_34_23
    · exact alpha_part_34_24
    · exact alpha_part_34_25
    · exact alpha_part_34_26
    · exact alpha_part_34_27
    · exact alpha_part_34_28
    · exact alpha_part_34_29
    · exact alpha_part_34_30
    · exact alpha_part_34_31
    · exact alpha_part_34_32
    · exact alpha_part_34_33
    · exact alpha_part_34_34
    · exact alpha_part_34_35
    · exact alpha_part_34_36
    · exact alpha_part_34_37
    · exact alpha_part_34_38
    · exact alpha_part_34_39
    · exact alpha_part_34_40
    · exact alpha_part_34_41
    · exact alpha_part_34_42
    · exact alpha_part_34_43
    · exact alpha_part_34_44
    · exact alpha_part_34_45
    · exact alpha_part_34_46
    · exact alpha_part_34_47
    · exact alpha_part_34_48
    · exact alpha_part_34_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
