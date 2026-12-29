module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized336 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r3 col / rDen col % 65536) + 1204221205410957912308576 * (r493 col / rDen col % 65536) + 1200493121743519144433304 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r13 col / rDen col % 65536) + 1200841149512146248714010 * (r503 col / rDen col % 65536) + 1254085474898390179151054 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r23 col / rDen col % 65536) + 1143677111347528355745202 * (r513 col / rDen col % 65536) + 1137686692557736688056222 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r33 col / rDen col % 65536) + 1201175799342578861938054 * (r523 col / rDen col % 65536) + 1235404368300312973701724 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r43 col / rDen col % 65536) + 1203150259028555785620066 * (r533 col / rDen col % 65536) + 1193584607125929323151700 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r53 col / rDen col % 65536) + 1279643395073327121864101 * (r543 col / rDen col % 65536) + 1211405449498664202954526 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r63 col / rDen col % 65536) + 1199827850500847816101888 * (r553 col / rDen col % 65536) + 1405355963926715905704832 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r73 col / rDen col % 65536) + 1092812985429417934983658 * (r563 col / rDen col % 65536) + 1117676375295251869701735 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r83 col / rDen col % 65536) + 1181000018926938748974841 * (r573 col / rDen col % 65536) + 1230921097781797375717726 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r93 col / rDen col % 65536) + 1507873411509571257897862 * (r583 col / rDen col % 65536) + 1501958550191877961370386 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r103 col / rDen col % 65536) + 1404392766119583287154028 * (r593 col / rDen col % 65536) + 1182877128228981191006824 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r113 col / rDen col % 65536) + 1535259874762563650454702 * (r603 col / rDen col % 65536) + 1349522587635171336612084 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r123 col / rDen col % 65536) + 1225800230787922093987311 * (r613 col / rDen col % 65536) + 1243110764020540450828106 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r133 col / rDen col % 65536) + 1198156253198043398374882 * (r623 col / rDen col % 65536) + 1291648989122490727114432 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r143 col / rDen col % 65536) + 1144929467533394302228309 * (r633 col / rDen col % 65536) + 1163031444992853801981142 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r153 col / rDen col % 65536) + 1048203152980568000707954 * (r643 col / rDen col % 65536) + 1154003832709111632682858 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r163 col / rDen col % 65536) + 1306531677473693594027896 * (r653 col / rDen col % 65536) + 1280103395696175736086916 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r173 col / rDen col % 65536) + 1136848533646630236251741 * (r663 col / rDen col % 65536) + 1190188668597762562349041 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r183 col / rDen col % 65536) + 1182095787695914421983805 * (r673 col / rDen col % 65536) + 1244931126539825238615409 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r193 col / rDen col % 65536) + 1207239977215225245996590 * (r683 col / rDen col % 65536) + 1206026553878328316762074 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r203 col / rDen col % 65536) + 809910895479732130871425 * (r693 col / rDen col % 65536) + 1228693892414980682221807 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r213 col / rDen col % 65536) + 1208609780631134821556839 * (r703 col / rDen col % 65536) + 1221005632554775677581128 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r223 col / rDen col % 65536) + 1199201816746931271535174 * (r713 col / rDen col % 65536) + 1217528842109614504562082 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r233 col / rDen col % 65536) + 1219045046822995434066634 * (r723 col / rDen col % 65536) + 1221575957570883497169509 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r243 col / rDen col % 65536) + 1211809664480892798265090 * (r733 col / rDen col % 65536) + 1142013000980875748268232 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r253 col / rDen col % 65536) + 1183608692963707084930264 * (r743 col / rDen col % 65536) + 1303137697890373665711952 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r263 col / rDen col % 65536) + 1235543354659171065438823 * (r753 col / rDen col % 65536) + 1054894555285380294341602 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r273 col / rDen col % 65536) + 1193086434795512290542164 * (r763 col / rDen col % 65536) + 1263694697534855386241012 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r283 col / rDen col % 65536) + 1366906175543522663460355 * (r773 col / rDen col % 65536) + 1186667094106290096859672 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r293 col / rDen col % 65536) + 1272348281330917301245668 * (r783 col / rDen col % 65536) + 1171172982788168589804740 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r303 col / rDen col % 65536) + 1203654074868910102323820 * (r793 col / rDen col % 65536) + 1193531148556826723472127 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r313 col / rDen col % 65536) + 1228231536035673851771704 * (r803 col / rDen col % 65536) + 1208368078579548022001708 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r323 col / rDen col % 65536) + 1191501258283002185396986 * (r813 col / rDen col % 65536) + 1197371726114586724706116 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r333 col / rDen col % 65536) + 1270611922641870976209803 * (r823 col / rDen col % 65536) + 1210517801079964008854467 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r343 col / rDen col % 65536) + 1429734173081239133453912 * (r833 col / rDen col % 65536) + 1188288544649042922946817 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r353 col / rDen col % 65536) + 1204618602582360542924293 * (r843 col / rDen col % 65536) + 1159784242413879531714563 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r363 col / rDen col % 65536) + 1250561950022969513189858 * (r853 col / rDen col % 65536) + 1149515561984398047059292 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r373 col / rDen col % 65536) + 1153939906512345404862296 * (r863 col / rDen col % 65536) + 1135420609507236234431476 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r383 col / rDen col % 65536) + 1253531671027624280896265 * (r873 col / rDen col % 65536) + 1244484875896782897139165 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r393 col / rDen col % 65536) + 1186445507053389177168804 * (r883 col / rDen col % 65536) + 1223580606331924808286354 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r403 col / rDen col % 65536) + 1263026463954952660412626 * (r893 col / rDen col % 65536) + 1023174694879919113552526 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r413 col / rDen col % 65536) + 1142361256985102195910803 * (r903 col / rDen col % 65536) + 1196382380831673327823821 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r423 col / rDen col % 65536) + 1207313212733629988594846 * (r913 col / rDen col % 65536) + 1219511132223077865028301 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r433 col / rDen col % 65536) + 1277856283857089877957168 * (r923 col / rDen col % 65536) + 1158371853578515411357752 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r443 col / rDen col % 65536) + 1199732323925113593741220 * (r933 col / rDen col % 65536) + 1158690890354557446542587 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r453 col / rDen col % 65536) + 1176982519494987536857789 * (r943 col / rDen col % 65536) + 1146095399261744697527815 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r463 col / rDen col % 65536) + 784330178159719122275565 * (r953 col / rDen col % 65536) + 961148739983972097064618 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r473 col / rDen col % 65536) + 1176837563573215119273928 * (r963 col / rDen col % 65536) + 1170654410478552188231272 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r483 col / rDen col % 65536) + 1283200645224089804780734 * (r973 col / rDen col % 65536) + 1098571217418912426737934 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178435773348497070146011140 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_336 (col : Nat) : specialized336 col = jrNat 336 col := by
  rfl

def alphaSpecial336 (b : Nat) : Nat :=
  sumNat (fun j => (specialized336 (20*b+j) - if 336 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_336 (b : Nat) : alphaPart 336 b = alphaSpecial336 b := by
  unfold alphaPart alphaSpecial336
  simp only [specialized_correct_336]

theorem alpha_part_336_0 : alphaPart 336 0 = 4710428747235321723697767 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_1 : alphaPart 336 1 = 4500099915507480539431920 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_2 : alphaPart 336 2 = 5678231498492726302273737 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_3 : alphaPart 336 3 = 4841699682452857981801114 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_4 : alphaPart 336 4 = 5709666599824767058017659 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_5 : alphaPart 336 5 = 5428184653846886831701564 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_6 : alphaPart 336 6 = 4896362042955392001065871 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_7 : alphaPart 336 7 = 7090256335768956995236201 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_8 : alphaPart 336 8 = 6275515004036059243193528 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_9 : alphaPart 336 9 = 7595016196999855583830495 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_10 : alphaPart 336 10 = 5500107932798898801101165 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_11 : alphaPart 336 11 = 6224061957362387413979513 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_12 : alphaPart 336 12 = 5855466695954399581679916 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_13 : alphaPart 336 13 = 6588936259317892013382139 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_14 : alphaPart 336 14 = 5476126475520728092916419 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_15 : alphaPart 336 15 = 7132948180113337405751171 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_16 : alphaPart 336 16 = 5546317153844678795256345 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_17 : alphaPart 336 17 = 5711613120038112304753108 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_18 : alphaPart 336 18 = 5989784079095550403808681 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_19 : alphaPart 336 19 = 6271985444318856093039536 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_20 : alphaPart 336 20 = 8309666238893134852462155 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_21 : alphaPart 336 21 = 6086652188900825748571707 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_22 : alphaPart 336 22 = 4605490919295409497520986 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_23 : alphaPart 336 23 = 5495885611960194673355363 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_24 : alphaPart 336 24 = 3621696415959392998191822 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_25 : alphaPart 336 25 = 6952057372754683600789944 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_26 : alphaPart 336 26 = 5267530675455996244447698 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_27 : alphaPart 336 27 = 3717461469701476118459742 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_28 : alphaPart 336 28 = 4435867758452551802575099 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_29 : alphaPart 336 29 = 5705250938829153709077016 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_30 : alphaPart 336 30 = 4362302481770387712639132 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_31 : alphaPart 336 31 = 6849781167217201489602025 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_32 : alphaPart 336 32 = 5118624476139189333985844 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_33 : alphaPart 336 33 = 5410147207629877260435673 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_34 : alphaPart 336 34 = 7057666660624467355556293 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_35 : alphaPart 336 35 = 6326568664968231995807003 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_36 : alphaPart 336 36 = 6522079877549716219482447 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_37 : alphaPart 336 37 = 4458416783733089039943673 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_38 : alphaPart 336 38 = 6527618506973600190333318 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_39 : alphaPart 336 39 = 6295050079062265491767947 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_40 : alphaPart 336 40 = 5141960195769625591911359 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_41 : alphaPart 336 41 = 4692490124454052868697549 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_42 : alphaPart 336 42 = 4739137788279629968418167 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_43 : alphaPart 336 43 = 4799237462054776142877467 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_44 : alphaPart 336 44 = 6790781860306555645259883 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_45 : alphaPart 336 45 = 6567237087093268407811371 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_46 : alphaPart 336 46 = 4766330314545700929281274 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_47 : alphaPart 336 47 = 4527706272479879734826874 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_48 : alphaPart 336 48 = 5468106746501903454683200 := by
  rw [alpha_special_eq_336]
  decide +kernel
theorem alpha_part_336_49 : alphaPart 336 49 = 8946381849750573880126214 := by
  rw [alpha_special_eq_336]
  decide +kernel

def alphaValues336 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4710428747235321723697767 else (if b < 2 then 4500099915507480539431920 else 5678231498492726302273737)) else (if b < 4 then 4841699682452857981801114 else (if b < 5 then 5709666599824767058017659 else 5428184653846886831701564))) else (if b < 9 then (if b < 7 then 4896362042955392001065871 else (if b < 8 then 7090256335768956995236201 else 6275515004036059243193528)) else (if b < 10 then 7595016196999855583830495 else (if b < 11 then 5500107932798898801101165 else 6224061957362387413979513)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5855466695954399581679916 else (if b < 14 then 6588936259317892013382139 else 5476126475520728092916419)) else (if b < 16 then 7132948180113337405751171 else (if b < 17 then 5546317153844678795256345 else 5711613120038112304753108))) else (if b < 21 then (if b < 19 then 5989784079095550403808681 else (if b < 20 then 6271985444318856093039536 else 8309666238893134852462155)) else (if b < 23 then (if b < 22 then 6086652188900825748571707 else 4605490919295409497520986) else (if b < 24 then 5495885611960194673355363 else 3621696415959392998191822))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6952057372754683600789944 else (if b < 27 then 5267530675455996244447698 else 3717461469701476118459742)) else (if b < 29 then 4435867758452551802575099 else (if b < 30 then 5705250938829153709077016 else 4362302481770387712639132))) else (if b < 34 then (if b < 32 then 6849781167217201489602025 else (if b < 33 then 5118624476139189333985844 else 5410147207629877260435673)) else (if b < 35 then 7057666660624467355556293 else (if b < 36 then 6326568664968231995807003 else 6522079877549716219482447)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4458416783733089039943673 else (if b < 39 then 6527618506973600190333318 else 6295050079062265491767947)) else (if b < 41 then 5141960195769625591911359 else (if b < 42 then 4692490124454052868697549 else 4739137788279629968418167))) else (if b < 46 then (if b < 44 then 4799237462054776142877467 else (if b < 45 then 6790781860306555645259883 else 6567237087093268407811371)) else (if b < 48 then (if b < 47 then 4766330314545700929281274 else 4527706272479879734826874) else (if b < 49 then 5468106746501903454683200 else 8946381849750573880126214))))))

theorem alpha_row_336 : alphaRow 336 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 336 380000000000000000000000000 alphaValues336
  · intro b
    fin_cases b
    · exact alpha_part_336_0
    · exact alpha_part_336_1
    · exact alpha_part_336_2
    · exact alpha_part_336_3
    · exact alpha_part_336_4
    · exact alpha_part_336_5
    · exact alpha_part_336_6
    · exact alpha_part_336_7
    · exact alpha_part_336_8
    · exact alpha_part_336_9
    · exact alpha_part_336_10
    · exact alpha_part_336_11
    · exact alpha_part_336_12
    · exact alpha_part_336_13
    · exact alpha_part_336_14
    · exact alpha_part_336_15
    · exact alpha_part_336_16
    · exact alpha_part_336_17
    · exact alpha_part_336_18
    · exact alpha_part_336_19
    · exact alpha_part_336_20
    · exact alpha_part_336_21
    · exact alpha_part_336_22
    · exact alpha_part_336_23
    · exact alpha_part_336_24
    · exact alpha_part_336_25
    · exact alpha_part_336_26
    · exact alpha_part_336_27
    · exact alpha_part_336_28
    · exact alpha_part_336_29
    · exact alpha_part_336_30
    · exact alpha_part_336_31
    · exact alpha_part_336_32
    · exact alpha_part_336_33
    · exact alpha_part_336_34
    · exact alpha_part_336_35
    · exact alpha_part_336_36
    · exact alpha_part_336_37
    · exact alpha_part_336_38
    · exact alpha_part_336_39
    · exact alpha_part_336_40
    · exact alpha_part_336_41
    · exact alpha_part_336_42
    · exact alpha_part_336_43
    · exact alpha_part_336_44
    · exact alpha_part_336_45
    · exact alpha_part_336_46
    · exact alpha_part_336_47
    · exact alpha_part_336_48
    · exact alpha_part_336_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
