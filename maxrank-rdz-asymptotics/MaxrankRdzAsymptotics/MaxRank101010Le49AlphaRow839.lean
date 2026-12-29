module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized839 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198279604458046323097907 * (r8 col / rDen col % 65536) + 1230638604621703439837254 * (r493 col / rDen col % 65536) + 1206272415768504729902578 * (r989 col / rDen col % 65536))) + (1380426930791857906377866 * (r18 col / rDen col % 65536) + 1044709449520634864129926 * (r503 col / rDen col % 65536) + 1016366217570200264192551 * (r999 col / rDen col % 65536))) + (1240034558863149947699241 * (r28 col / rDen col % 65536) + 1150578951231591663867416 * (r513 col / rDen col % 65536) + 940377740417231180395992 * (r1009 col / rDen col % 65536))) + (1325774085969388251299788 * (r38 col / rDen col % 65536) + 1068622205137379048062422 * (r523 col / rDen col % 65536) + 1164222064723158526215688 * (r1019 col / rDen col % 65536))) + (1109178203744325108101548 * (r48 col / rDen col % 65536) + 1150470064270728793158079 * (r533 col / rDen col % 65536) + 1327645233665238376303060 * (r1029 col / rDen col % 65536))) + (1205624099861923795592854 * (r58 col / rDen col % 65536) + 1051826722762927783240858 * (r543 col / rDen col % 65536) + 1211580937264121404764412 * (r1039 col / rDen col % 65536))) + (1245594643317426764784530 * (r68 col / rDen col % 65536) + 1176297688861862679589026 * (r553 col / rDen col % 65536) + 964291565966682061603401 * (r1049 col / rDen col % 65536))) + (1167704233349935575945685 * (r78 col / rDen col % 65536) + 1247115222903149863907062 * (r563 col / rDen col % 65536) + 1143961726588261966248862 * (r1059 col / rDen col % 65536))) + (1247301343159463059835056 * (r88 col / rDen col % 65536) + 1269313526305254699482616 * (r573 col / rDen col % 65536) + 1219144320530291678963626 * (r1069 col / rDen col % 65536))) + (1255848980300355997385226 * (r98 col / rDen col % 65536) + 1189530267725028841253006 * (r583 col / rDen col % 65536) + 1110165943551163455551211 * (r1079 col / rDen col % 65536))) + (1212118109776247225867540 * (r108 col / rDen col % 65536) + 1210298874017021945180264 * (r593 col / rDen col % 65536) + 1210970097250312077961544 * (r1089 col / rDen col % 65536))) + (1181138388071519851638156 * (r118 col / rDen col % 65536) + 1218701075078807090030466 * (r603 col / rDen col % 65536) + 1189622461316630612926808 * (r1099 col / rDen col % 65536))) + (1150106839242689149252140 * (r128 col / rDen col % 65536) + 1273519559750374769498756 * (r613 col / rDen col % 65536) + 1137965807466962907711756 * (r1109 col / rDen col % 65536))) + (1193431822874572518679360 * (r138 col / rDen col % 65536) + 1224031980880429904471440 * (r623 col / rDen col % 65536) + 1142174198577702372570112 * (r1119 col / rDen col % 65536))) + (1302815726760452777497126 * (r148 col / rDen col % 65536) + 1249823052673596024114901 * (r633 col / rDen col % 65536) + 1249591548090091987632814 * (r1129 col / rDen col % 65536))) + (1215791236801770740097760 * (r158 col / rDen col % 65536) + 1189899750217737421880736 * (r643 col / rDen col % 65536) + 1164283710552374985593836 * (r1139 col / rDen col % 65536))) + (1325154122529495180421510 * (r168 col / rDen col % 65536) + 1319659191277934650402158 * (r653 col / rDen col % 65536) + 1270827060659742208318189 * (r1149 col / rDen col % 65536))) + (1193422001772334421950768 * (r178 col / rDen col % 65536) + 1176163843528748545028944 * (r663 col / rDen col % 65536) + 1239700372920147357621535 * (r1159 col / rDen col % 65536))) + (1214150958484730524980211 * (r188 col / rDen col % 65536) + 1213372258532463705536506 * (r673 col / rDen col % 65536) + 1269310263725722909482814 * (r1169 col / rDen col % 65536))) + (1046991448540041007196344 * (r198 col / rDen col % 65536) + 1269465963567862494416224 * (r683 col / rDen col % 65536) + 1177211908927670121117332 * (r1179 col / rDen col % 65536))) + (1210529941935354579167545 * (r208 col / rDen col % 65536) + 1202692411618302520655035 * (r693 col / rDen col % 65536) + 1206658466479106404016875 * (r1189 col / rDen col % 65536))) + (1194832420242477607393928 * (r218 col / rDen col % 65536) + 1195840998635552518331441 * (r703 col / rDen col % 65536) + 1213395233645511133059656 * (r1199 col / rDen col % 65536))) + (1402620182555273471689750 * (r228 col / rDen col % 65536) + 1149718057569423613839748 * (r713 col / rDen col % 65536) + 1145856189020759022320518 * (r1209 col / rDen col % 65536))) + (1406079326599590720946538 * (r238 col / rDen col % 65536) + 1128865091702412850381948 * (r723 col / rDen col % 65536) + 1117906521880895461033942 * (r1219 col / rDen col % 65536))) + (1369977706293183569905624 * (r248 col / rDen col % 65536) + 1127683333202708049260062 * (r733 col / rDen col % 65536) + 1136908337645166120262864 * (r1229 col / rDen col % 65536))) + (1227819506473628958055484 * (r258 col / rDen col % 65536) + 1217455591527320218887066 * (r743 col / rDen col % 65536) + 1251422435145149831552646 * (r1239 col / rDen col % 65536))) + (1114647725598430688431222 * (r268 col / rDen col % 65536) + 1201158033354076576612006 * (r753 col / rDen col % 65536) + 1217271950606827732735396 * (r1249 col / rDen col % 65536))) + (963146650465742487990260 * (r278 col / rDen col % 65536) + 1549727373943823076586244 * (r763 col / rDen col % 65536) + 733364494049072294890064 * (r1259 col / rDen col % 65536))) + (1217967853012017086572072 * (r288 col / rDen col % 65536) + 1244568366469061742405553 * (r773 col / rDen col % 65536) + 1227830950390971516996584 * (r1269 col / rDen col % 65536))) + (1212900795606885681225094 * (r298 col / rDen col % 65536) + 1201637417527880334150580 * (r783 col / rDen col % 65536) + 1204770504436128538008174 * (r1279 col / rDen col % 65536))) + (1012808107859609932243465 * (r308 col / rDen col % 65536) + 1183225986058500345843273 * (r793 col / rDen col % 65536) + 1222189110660548034284233 * (r1289 col / rDen col % 65536))) + (1209933730413532415964740 * (r318 col / rDen col % 65536) + 1082280682955661318428212 * (r803 col / rDen col % 65536) + 1208249055096711406494877 * (r1299 col / rDen col % 65536))) + (1146889889800262940542764 * (r328 col / rDen col % 65536) + 1250952882260676683446816 * (r813 col / rDen col % 65536) + 1153817327387723883765856 * (r1309 col / rDen col % 65536))) + (1214031757522033570624933 * (r338 col / rDen col % 65536) + 1116696050929049620147735 * (r823 col / rDen col % 65536) + 1207103942136482571262819 * (r1319 col / rDen col % 65536))) + (1187556321993174669261643 * (r348 col / rDen col % 65536) + 1321121813967299992052299 * (r833 col / rDen col % 65536) + 1192810961524487969563345 * (r1329 col / rDen col % 65536))) + (1391053821239972019208222 * (r358 col / rDen col % 65536) + 1575295333386544369015468 * (r843 col / rDen col % 65536) + 1534509869607007424719578 * (r1339 col / rDen col % 65536))) + (1348369961494384049515680 * (r368 col / rDen col % 65536) + 1237235863075489522038192 * (r853 col / rDen col % 65536) + 1268525581854407011983662 * (r1349 col / rDen col % 65536))) + (1203608412906424722701656 * (r378 col / rDen col % 65536) + 1211877993881555777938690 * (r863 col / rDen col % 65536) + 1123166278009521284042956 * (r1359 col / rDen col % 65536))) + (1133331999241240639592302 * (r388 col / rDen col % 65536) + 1037200927274785530651604 * (r873 col / rDen col % 65536) + 1249497695853081248430118 * (r1369 col / rDen col % 65536))) + (1251167220038924982895604 * (r398 col / rDen col % 65536) + 1335934202907821065201644 * (r883 col / rDen col % 65536) + 1230758338895733075303807 * (r1379 col / rDen col % 65536))) + (1236062783399001349941868 * (r408 col / rDen col % 65536) + 1234207015200260008265416 * (r893 col / rDen col % 65536) + 1571217407548351584015256 * (r1389 col / rDen col % 65536))) + (1255911996424243755991281 * (r418 col / rDen col % 65536) + 1115497652715039960906467 * (r903 col / rDen col % 65536) + 1182680027133251629762371 * (r1399 col / rDen col % 65536))) + (1200925864831015970428051 * (r428 col / rDen col % 65536) + 1202552568161191947024301 * (r913 col / rDen col % 65536) + 1232537862900918174998551 * (r1409 col / rDen col % 65536))) + (1176895365404691831808498 * (r438 col / rDen col % 65536) + 1280166214872502152759976 * (r923 col / rDen col % 65536) + 1034021918821837207197776 * (r1419 col / rDen col % 65536))) + (1066703224881100738453024 * (r448 col / rDen col % 65536) + 1127971943930756673227488 * (r933 col / rDen col % 65536) + 1395306087402204430898935 * (r1429 col / rDen col % 65536))) + (1305033855454990787507854 * (r458 col / rDen col % 65536) + 1179451315714160086953222 * (r943 col / rDen col % 65536) + 1159954976409495051492109 * (r1439 col / rDen col % 65536))) + (1180802094119226533374288 * (r468 col / rDen col % 65536) + 1199142058874600390859840 * (r953 col / rDen col % 65536) + 1261946667929170246442704 * (r1449 col / rDen col % 65536))) + (1245018276517586862931401 * (r478 col / rDen col % 65536) + 1291030760310178742224151 * (r963 col / rDen col % 65536) + 1294344365599267877905407 * (r1459 col / rDen col % 65536))) + (1203261178791338496726139 * (r488 col / rDen col % 65536) + 1213161762810551198210254 * (r973 col / rDen col % 65536) + 1168314480014650698832202 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177541185901104142413535739 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_839 (col : Nat) : specialized839 col = jrNat 839 col := by
  rfl

def alphaSpecial839 (b : Nat) : Nat :=
  sumNat (fun j => (specialized839 (20*b+j) - if 839 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_839 (b : Nat) : alphaPart 839 b = alphaSpecial839 b := by
  unfold alphaPart alphaSpecial839
  simp only [specialized_correct_839]

theorem alpha_part_839_0 : alphaPart 839 0 = 8116028141277043335864246 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_1 : alphaPart 839 1 = 4251667117933421883389021 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_2 : alphaPart 839 2 = 7382176845513819978551339 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_3 : alphaPart 839 3 = 3036350293713372390645142 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_4 : alphaPart 839 4 = 5873153501811900003741877 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_5 : alphaPart 839 5 = 7826683968741211892197262 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_6 : alphaPart 839 6 = 5392894753395604771601777 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_7 : alphaPart 839 7 = 5678441004219352678175232 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_8 : alphaPart 839 8 = 6353564266326850913250635 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_9 : alphaPart 839 9 = 5894994630170244692986567 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_10 : alphaPart 839 10 = 7952851134077745941499466 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_11 : alphaPart 839 11 = 7417531674095446641849361 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_12 : alphaPart 839 12 = 5916093388449249401716104 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_13 : alphaPart 839 13 = 6121222957086513794570625 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_14 : alphaPart 839 14 = 4915424546553127736567489 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_15 : alphaPart 839 15 = 4938221515928920459079484 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_16 : alphaPart 839 16 = 5664069834080403728826347 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_17 : alphaPart 839 17 = 5800536462495054776867023 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_18 : alphaPart 839 18 = 5948043550056506896194053 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_19 : alphaPart 839 19 = 8177310755908530113405695 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_20 : alphaPart 839 20 = 5481382497617591202526938 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_21 : alphaPart 839 21 = 4654504405005778370163698 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_22 : alphaPart 839 22 = 4003120474289767945676599 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_23 : alphaPart 839 23 = 6410699730191185386980162 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_24 : alphaPart 839 24 = 8704290269067534547911501 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_25 : alphaPart 839 25 = 5232176651139448935526578 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_26 : alphaPart 839 26 = 5162391323257367101164449 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_27 : alphaPart 839 27 = 3840741864613780322778554 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_28 : alphaPart 839 28 = 5870849258694433116507022 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_29 : alphaPart 839 29 = 5912335285969213054724435 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_30 : alphaPart 839 30 = 5693864963982809410858762 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_31 : alphaPart 839 31 = 6375949081368568028468187 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_32 : alphaPart 839 32 = 5527597338793975379340865 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_33 : alphaPart 839 33 = 4554131306419181189279592 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_34 : alphaPart 839 34 = 4817349293125339751595917 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_35 : alphaPart 839 35 = 7747549530900117204177408 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_36 : alphaPart 839 36 = 4289494682721521698569874 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_37 : alphaPart 839 37 = 6477358551220518177976520 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_38 : alphaPart 839 38 = 4113990173549926731116352 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_39 : alphaPart 839 39 = 6007452188509496034195642 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_40 : alphaPart 839 40 = 6529824928162490558171917 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_41 : alphaPart 839 41 = 6488878155505868697179358 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_42 : alphaPart 839 42 = 4956588884875800641173055 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_43 : alphaPart 839 43 = 6548026315963383635994021 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_44 : alphaPart 839 44 = 6061697536494078205296902 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_45 : alphaPart 839 45 = 6393444418740793209519606 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_46 : alphaPart 839 46 = 5934619452572510649086753 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_47 : alphaPart 839 47 = 7089179773826893994818273 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_48 : alphaPart 839 48 = 7418294421785567205581689 := by
  rw [alpha_special_eq_839]
  decide +kernel
theorem alpha_part_839_49 : alphaPart 839 49 = 4697353198308140218542075 := by
  rw [alpha_special_eq_839]
  decide +kernel

def alphaValues839 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8116028141277043335864246 else (if b < 2 then 4251667117933421883389021 else 7382176845513819978551339)) else (if b < 4 then 3036350293713372390645142 else (if b < 5 then 5873153501811900003741877 else 7826683968741211892197262))) else (if b < 9 then (if b < 7 then 5392894753395604771601777 else (if b < 8 then 5678441004219352678175232 else 6353564266326850913250635)) else (if b < 10 then 5894994630170244692986567 else (if b < 11 then 7952851134077745941499466 else 7417531674095446641849361)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5916093388449249401716104 else (if b < 14 then 6121222957086513794570625 else 4915424546553127736567489)) else (if b < 16 then 4938221515928920459079484 else (if b < 17 then 5664069834080403728826347 else 5800536462495054776867023))) else (if b < 21 then (if b < 19 then 5948043550056506896194053 else (if b < 20 then 8177310755908530113405695 else 5481382497617591202526938)) else (if b < 23 then (if b < 22 then 4654504405005778370163698 else 4003120474289767945676599) else (if b < 24 then 6410699730191185386980162 else 8704290269067534547911501))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5232176651139448935526578 else (if b < 27 then 5162391323257367101164449 else 3840741864613780322778554)) else (if b < 29 then 5870849258694433116507022 else (if b < 30 then 5912335285969213054724435 else 5693864963982809410858762))) else (if b < 34 then (if b < 32 then 6375949081368568028468187 else (if b < 33 then 5527597338793975379340865 else 4554131306419181189279592)) else (if b < 35 then 4817349293125339751595917 else (if b < 36 then 7747549530900117204177408 else 4289494682721521698569874)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6477358551220518177976520 else (if b < 39 then 4113990173549926731116352 else 6007452188509496034195642)) else (if b < 41 then 6529824928162490558171917 else (if b < 42 then 6488878155505868697179358 else 4956588884875800641173055))) else (if b < 46 then (if b < 44 then 6548026315963383635994021 else (if b < 45 then 6061697536494078205296902 else 6393444418740793209519606)) else (if b < 48 then (if b < 47 then 5934619452572510649086753 else 7089179773826893994818273) else (if b < 49 then 7418294421785567205581689 else 4697353198308140218542075))))))

theorem alpha_row_839 : alphaRow 839 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 839 380000000000000000000000000 alphaValues839
  · intro b
    fin_cases b
    · exact alpha_part_839_0
    · exact alpha_part_839_1
    · exact alpha_part_839_2
    · exact alpha_part_839_3
    · exact alpha_part_839_4
    · exact alpha_part_839_5
    · exact alpha_part_839_6
    · exact alpha_part_839_7
    · exact alpha_part_839_8
    · exact alpha_part_839_9
    · exact alpha_part_839_10
    · exact alpha_part_839_11
    · exact alpha_part_839_12
    · exact alpha_part_839_13
    · exact alpha_part_839_14
    · exact alpha_part_839_15
    · exact alpha_part_839_16
    · exact alpha_part_839_17
    · exact alpha_part_839_18
    · exact alpha_part_839_19
    · exact alpha_part_839_20
    · exact alpha_part_839_21
    · exact alpha_part_839_22
    · exact alpha_part_839_23
    · exact alpha_part_839_24
    · exact alpha_part_839_25
    · exact alpha_part_839_26
    · exact alpha_part_839_27
    · exact alpha_part_839_28
    · exact alpha_part_839_29
    · exact alpha_part_839_30
    · exact alpha_part_839_31
    · exact alpha_part_839_32
    · exact alpha_part_839_33
    · exact alpha_part_839_34
    · exact alpha_part_839_35
    · exact alpha_part_839_36
    · exact alpha_part_839_37
    · exact alpha_part_839_38
    · exact alpha_part_839_39
    · exact alpha_part_839_40
    · exact alpha_part_839_41
    · exact alpha_part_839_42
    · exact alpha_part_839_43
    · exact alpha_part_839_44
    · exact alpha_part_839_45
    · exact alpha_part_839_46
    · exact alpha_part_839_47
    · exact alpha_part_839_48
    · exact alpha_part_839_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
