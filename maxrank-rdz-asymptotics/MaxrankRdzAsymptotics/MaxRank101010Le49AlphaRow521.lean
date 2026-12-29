module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized521 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246998119414597998441372 * (r5 col / rDen col % 65536) + 1411643857618071444343032 * (r492 col / rDen col % 65536) + 1223499991272553886140690 * (r981 col / rDen col % 65536))) + (1112446619066968333889776 * (r15 col / rDen col % 65536) + 1190696772891943701772696 * (r502 col / rDen col % 65536) + 1262693524814298085140456 * (r991 col / rDen col % 65536))) + (1364305826122236328828996 * (r25 col / rDen col % 65536) + 1341272895961233985735403 * (r512 col / rDen col % 65536) + 1367725133194385587215436 * (r1001 col / rDen col % 65536))) + (1254080697576717395549271 * (r35 col / rDen col % 65536) + 1267407071576085932836447 * (r522 col / rDen col % 65536) + 1218334810127533161249721 * (r1011 col / rDen col % 65536))) + (1289554931302499924827276 * (r45 col / rDen col % 65536) + 1113308427067759818812623 * (r532 col / rDen col % 65536) + 1188510888278991233125876 * (r1021 col / rDen col % 65536))) + (1176620524588874528379382 * (r55 col / rDen col % 65536) + 1248950143038782637778216 * (r542 col / rDen col % 65536) + 982629167217938968824316 * (r1031 col / rDen col % 65536))) + (1379721677857624686046311 * (r65 col / rDen col % 65536) + 1022377046140256428475181 * (r552 col / rDen col % 65536) + 1125612698749910397639923 * (r1041 col / rDen col % 65536))) + (1225999751272412520900541 * (r75 col / rDen col % 65536) + 1117107533228214270557376 * (r562 col / rDen col % 65536) + 1138685765316175659914176 * (r1051 col / rDen col % 65536))) + (1163844892205464700233648 * (r85 col / rDen col % 65536) + 1363641950669357564060008 * (r572 col / rDen col % 65536) + 1190136936599342442083200 * (r1061 col / rDen col % 65536))) + (1211827990953355800840517 * (r95 col / rDen col % 65536) + 1209771681782345749632421 * (r582 col / rDen col % 65536) + 1210765298536673490423721 * (r1071 col / rDen col % 65536))) + (1119595141080205488967486 * (r105 col / rDen col % 65536) + 1262247015767859940510896 * (r592 col / rDen col % 65536) + 1133318979177102856962976 * (r1081 col / rDen col % 65536))) + (1217846070428641523270704 * (r115 col / rDen col % 65536) + 1166114484023816989841569 * (r602 col / rDen col % 65536) + 1169980090005554587074352 * (r1091 col / rDen col % 65536))) + (947881731282288200298821 * (r125 col / rDen col % 65536) + 1254839303511095851954521 * (r612 col / rDen col % 65536) + 1173693417976506555355797 * (r1101 col / rDen col % 65536))) + (1204346040986135682756776 * (r135 col / rDen col % 65536) + 1235254027676629976014185 * (r622 col / rDen col % 65536) + 1192766266044895406668776 * (r1111 col / rDen col % 65536))) + (1214813244149813492877472 * (r145 col / rDen col % 65536) + 1207062544573686281802004 * (r632 col / rDen col % 65536) + 1129752157329570652408008 * (r1121 col / rDen col % 65536))) + (1181543048622393245029315 * (r155 col / rDen col % 65536) + 1265063194902404093948904 * (r642 col / rDen col % 65536) + 962020596575108330872504 * (r1131 col / rDen col % 65536))) + (1121886320161349859611526 * (r165 col / rDen col % 65536) + 1057147982679883169848976 * (r652 col / rDen col % 65536) + 1325804380353873022227864 * (r1141 col / rDen col % 65536))) + (1048327643147615704049243 * (r175 col / rDen col % 65536) + 1163680003457363987710708 * (r662 col / rDen col % 65536) + 1230899252151674943587740 * (r1151 col / rDen col % 65536))) + (1104916679196043338016452 * (r185 col / rDen col % 65536) + 1157139050849882841812348 * (r672 col / rDen col % 65536) + 1382730394978713020020743 * (r1161 col / rDen col % 65536))) + (1348511444085212323072576 * (r195 col / rDen col % 65536) + 1222674032455000739858976 * (r682 col / rDen col % 65536) + 1223339259989947098497608 * (r1171 col / rDen col % 65536))) + (1219645608780790477624938 * (r205 col / rDen col % 65536) + 1207754418622140674355604 * (r692 col / rDen col % 65536) + 1208248954096052250936850 * (r1181 col / rDen col % 65536))) + (1146352756961914568504896 * (r215 col / rDen col % 65536) + 1267444958496345367318624 * (r702 col / rDen col % 65536) + 1096699097667692323047766 * (r1191 col / rDen col % 65536))) + (1041878877135795698597378 * (r225 col / rDen col % 65536) + 1258814465616189690309348 * (r712 col / rDen col % 65536) + 1158108702039207535567122 * (r1201 col / rDen col % 65536))) + (1274416772066189854681624 * (r235 col / rDen col % 65536) + 1230587431233147155083048 * (r722 col / rDen col % 65536) + 1324079391603259188002012 * (r1211 col / rDen col % 65536))) + (1029342669686285851866721 * (r245 col / rDen col % 65536) + 1341212360071268993047276 * (r732 col / rDen col % 65536) + 1004946067975972264066956 * (r1221 col / rDen col % 65536))) + (1138376897963645078588361 * (r255 col / rDen col % 65536) + 1058301529070064388332871 * (r742 col / rDen col % 65536) + 1385828611658193534585583 * (r1231 col / rDen col % 65536))) + (1209462192185845652724800 * (r265 col / rDen col % 65536) + 1208851966171953374518384 * (r752 col / rDen col % 65536) + 1208898309244936819104988 * (r1241 col / rDen col % 65536))) + (1223443002398575844842177 * (r275 col / rDen col % 65536) + 1215909900035275953801822 * (r762 col / rDen col % 65536) + 1391150269798221871030270 * (r1251 col / rDen col % 65536))) + (1214169416764044685250842 * (r285 col / rDen col % 65536) + 1206277010020162514706609 * (r772 col / rDen col % 65536) + 1054167206302004214963274 * (r1261 col / rDen col % 65536))) + (1210989050598273024361476 * (r295 col / rDen col % 65536) + 1222174466644625901585336 * (r782 col / rDen col % 65536) + 1213023324272393938321406 * (r1271 col / rDen col % 65536))) + (1251915688956248452816142 * (r305 col / rDen col % 65536) + 1206456508113418303951078 * (r792 col / rDen col % 65536) + 1204366708236110227125949 * (r1281 col / rDen col % 65536))) + (1229609018503899690664277 * (r315 col / rDen col % 65536) + 1177889714909978737356103 * (r802 col / rDen col % 65536) + 1008047928612093657910339 * (r1291 col / rDen col % 65536))) + (1354851760211972894541583 * (r325 col / rDen col % 65536) + 1139457299331213014716477 * (r812 col / rDen col % 65536) + 1161444870503111813963219 * (r1301 col / rDen col % 65536))) + (1151619926369318247828872 * (r335 col / rDen col % 65536) + 1244608010086829681132228 * (r822 col / rDen col % 65536) + 1194223109255600543676704 * (r1311 col / rDen col % 65536))) + (1208303516278088319671602 * (r345 col / rDen col % 65536) + 1091781175826497279434100 * (r832 col / rDen col % 65536) + 1209591579082668882527642 * (r1321 col / rDen col % 65536))) + (1204157593912727669323828 * (r355 col / rDen col % 65536) + 1215193549967339928027946 * (r842 col / rDen col % 65536) + 1117733301731227627969186 * (r1331 col / rDen col % 65536))) + (1111955217127445289226208 * (r365 col / rDen col % 65536) + 1194989607171173972439252 * (r852 col / rDen col % 65536) + 1221238277740954246718304 * (r1341 col / rDen col % 65536))) + (1246052505546458260004560 * (r375 col / rDen col % 65536) + 1186516231526308711834309 * (r862 col / rDen col % 65536) + 1116613700763489901010704 * (r1351 col / rDen col % 65536))) + (1209098197782951376170046 * (r385 col / rDen col % 65536) + 1210508378588290092889636 * (r872 col / rDen col % 65536) + 1211311836152152875771454 * (r1361 col / rDen col % 65536))) + (1214027616492507762961720 * (r395 col / rDen col % 65536) + 1202056464671251166337988 * (r882 col / rDen col % 65536) + 1188873831401170617057454 * (r1371 col / rDen col % 65536))) + (1278880232579677754813149 * (r405 col / rDen col % 65536) + 1377020656329061113165421 * (r892 col / rDen col % 65536) + 1246698283716879202360041 * (r1381 col / rDen col % 65536))) + (1252865648112300263221574 * (r415 col / rDen col % 65536) + 1257945287644566308211069 * (r902 col / rDen col % 65536) + 1252976718308230228219422 * (r1391 col / rDen col % 65536))) + (1156331799869683126485952 * (r425 col / rDen col % 65536) + 1257276224241200538817986 * (r912 col / rDen col % 65536) + 1113865872772654458353536 * (r1401 col / rDen col % 65536))) + (1085738870659454005093826 * (r435 col / rDen col % 65536) + 1075030510915531318147154 * (r922 col / rDen col % 65536) + 1464543681034887072949601 * (r1411 col / rDen col % 65536))) + (1241337134988675476502832 * (r445 col / rDen col % 65536) + 1209609634814110973385532 * (r932 col / rDen col % 65536) + 1209036798067188817871680 * (r1421 col / rDen col % 65536))) + (1210079279178058763216128 * (r455 col / rDen col % 65536) + 1209675377493623352031963 * (r942 col / rDen col % 65536) + 1209161772196824334112512 * (r1431 col / rDen col % 65536))) + (1208852048999839502953347 * (r465 col / rDen col % 65536) + 1209131241953327999331067 * (r952 col / rDen col % 65536) + 1207288366671070306406545 * (r1441 col / rDen col % 65536))) + (1210814120585491286303924 * (r475 col / rDen col % 65536) + 1173470379427978538452316 * (r962 col / rDen col % 65536) + 1203059398944507762319571 * (r1451 col / rDen col % 65536))) + (1237556670111652134904496 * (r485 col / rDen col % 65536) + 1063751032625879290305288 * (r972 col / rDen col % 65536) + 1113730163696807334816216 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176436142438035005066167254 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_521 (col : Nat) : specialized521 col = jrNat 521 col := by
  rfl

def alphaSpecial521 (b : Nat) : Nat :=
  sumNat (fun j => (specialized521 (20*b+j) - if 521 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_521 (b : Nat) : alphaPart 521 b = alphaSpecial521 b := by
  unfold alphaPart alphaSpecial521
  simp only [specialized_correct_521]

theorem alpha_part_521_0 : alphaPart 521 0 = 5967701942612148539169435 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_1 : alphaPart 521 1 = 6089312236853936007586207 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_2 : alphaPart 521 2 = 5289779176107801931319612 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_3 : alphaPart 521 3 = 5530320336500588744238728 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_4 : alphaPart 521 4 = 4357274376188987118896805 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_5 : alphaPart 521 5 = 6272643662899993556253907 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_6 : alphaPart 521 6 = 5635077322677308580784162 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_7 : alphaPart 521 7 = 5132163147561582342629389 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_8 : alphaPart 521 8 = 6098531959132228989247813 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_9 : alphaPart 521 9 = 4444745130641169125655799 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_10 : alphaPart 521 10 = 5436103287187762358356998 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_11 : alphaPart 521 11 = 5694211143404343445709953 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_12 : alphaPart 521 12 = 6276113078836449233227018 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_13 : alphaPart 521 13 = 5290117115948397498984974 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_14 : alphaPart 521 14 = 5320432093326613328636615 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_15 : alphaPart 521 15 = 4448528291388168471144471 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_16 : alphaPart 521 16 = 5160321756753656530597530 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_17 : alphaPart 521 17 = 4487348726860198504625487 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_18 : alphaPart 521 18 = 4619678641130790001444956 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_19 : alphaPart 521 19 = 5715764172784954182835429 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_20 : alphaPart 521 20 = 4272040984473170908507775 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_21 : alphaPart 521 21 = 4273905171149309026864748 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_22 : alphaPart 521 22 = 3812317656810652686403029 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_23 : alphaPart 521 23 = 4775712378831093865060410 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_24 : alphaPart 521 24 = 4975981961587627262767136 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_25 : alphaPart 521 25 = 3990529134021934172647986 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_26 : alphaPart 521 26 = 4029797241402490942750809 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_27 : alphaPart 521 27 = 5600524504748110355731018 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_28 : alphaPart 521 28 = 5429437968100241060698807 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_29 : alphaPart 521 29 = 4735293298194389639635100 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_30 : alphaPart 521 30 = 3229270543917848520918630 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_31 : alphaPart 521 31 = 4503987181963881125273830 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_32 : alphaPart 521 32 = 5470593097766842009115917 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_33 : alphaPart 521 33 = 5024496032761226190022920 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_34 : alphaPart 521 34 = 4668491808137992593428144 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_35 : alphaPart 521 35 = 5245994140633061279722147 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_36 : alphaPart 521 36 = 4726654171030809996885384 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_37 : alphaPart 521 37 = 5928574705639456129775174 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_38 : alphaPart 521 38 = 4002907507859609386547115 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_39 : alphaPart 521 39 = 5071605962465096644200790 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_40 : alphaPart 521 40 = 4778039218605949842513775 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_41 : alphaPart 521 41 = 5576155242620397502492582 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_42 : alphaPart 521 42 = 6100642881546097614631692 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_43 : alphaPart 521 43 = 5077660905967845971053438 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_44 : alphaPart 521 44 = 4523416274327798048230297 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_45 : alphaPart 521 45 = 5970537878687302688994553 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_46 : alphaPart 521 46 = 5757252436976737274840548 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_47 : alphaPart 521 47 = 4860113941032747182758804 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_48 : alphaPart 521 48 = 4277810971642457400653626 := by
  rw [alpha_special_eq_521]
  decide +kernel
theorem alpha_part_521_49 : alphaPart 521 49 = 4470743241770454415435958 := by
  rw [alpha_special_eq_521]
  decide +kernel

def alphaValues521 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5967701942612148539169435 else (if b < 2 then 6089312236853936007586207 else 5289779176107801931319612)) else (if b < 4 then 5530320336500588744238728 else (if b < 5 then 4357274376188987118896805 else 6272643662899993556253907))) else (if b < 9 then (if b < 7 then 5635077322677308580784162 else (if b < 8 then 5132163147561582342629389 else 6098531959132228989247813)) else (if b < 10 then 4444745130641169125655799 else (if b < 11 then 5436103287187762358356998 else 5694211143404343445709953)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6276113078836449233227018 else (if b < 14 then 5290117115948397498984974 else 5320432093326613328636615)) else (if b < 16 then 4448528291388168471144471 else (if b < 17 then 5160321756753656530597530 else 4487348726860198504625487))) else (if b < 21 then (if b < 19 then 4619678641130790001444956 else (if b < 20 then 5715764172784954182835429 else 4272040984473170908507775)) else (if b < 23 then (if b < 22 then 4273905171149309026864748 else 3812317656810652686403029) else (if b < 24 then 4775712378831093865060410 else 4975981961587627262767136))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3990529134021934172647986 else (if b < 27 then 4029797241402490942750809 else 5600524504748110355731018)) else (if b < 29 then 5429437968100241060698807 else (if b < 30 then 4735293298194389639635100 else 3229270543917848520918630))) else (if b < 34 then (if b < 32 then 4503987181963881125273830 else (if b < 33 then 5470593097766842009115917 else 5024496032761226190022920)) else (if b < 35 then 4668491808137992593428144 else (if b < 36 then 5245994140633061279722147 else 4726654171030809996885384)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5928574705639456129775174 else (if b < 39 then 4002907507859609386547115 else 5071605962465096644200790)) else (if b < 41 then 4778039218605949842513775 else (if b < 42 then 5576155242620397502492582 else 6100642881546097614631692))) else (if b < 46 then (if b < 44 then 5077660905967845971053438 else (if b < 45 then 4523416274327798048230297 else 5970537878687302688994553)) else (if b < 48 then (if b < 47 then 5757252436976737274840548 else 4860113941032747182758804) else (if b < 49 then 4277810971642457400653626 else 4470743241770454415435958))))))

theorem alpha_row_521 : alphaRow 521 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 521 380000000000000000000000000 alphaValues521
  · intro b
    fin_cases b
    · exact alpha_part_521_0
    · exact alpha_part_521_1
    · exact alpha_part_521_2
    · exact alpha_part_521_3
    · exact alpha_part_521_4
    · exact alpha_part_521_5
    · exact alpha_part_521_6
    · exact alpha_part_521_7
    · exact alpha_part_521_8
    · exact alpha_part_521_9
    · exact alpha_part_521_10
    · exact alpha_part_521_11
    · exact alpha_part_521_12
    · exact alpha_part_521_13
    · exact alpha_part_521_14
    · exact alpha_part_521_15
    · exact alpha_part_521_16
    · exact alpha_part_521_17
    · exact alpha_part_521_18
    · exact alpha_part_521_19
    · exact alpha_part_521_20
    · exact alpha_part_521_21
    · exact alpha_part_521_22
    · exact alpha_part_521_23
    · exact alpha_part_521_24
    · exact alpha_part_521_25
    · exact alpha_part_521_26
    · exact alpha_part_521_27
    · exact alpha_part_521_28
    · exact alpha_part_521_29
    · exact alpha_part_521_30
    · exact alpha_part_521_31
    · exact alpha_part_521_32
    · exact alpha_part_521_33
    · exact alpha_part_521_34
    · exact alpha_part_521_35
    · exact alpha_part_521_36
    · exact alpha_part_521_37
    · exact alpha_part_521_38
    · exact alpha_part_521_39
    · exact alpha_part_521_40
    · exact alpha_part_521_41
    · exact alpha_part_521_42
    · exact alpha_part_521_43
    · exact alpha_part_521_44
    · exact alpha_part_521_45
    · exact alpha_part_521_46
    · exact alpha_part_521_47
    · exact alpha_part_521_48
    · exact alpha_part_521_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
