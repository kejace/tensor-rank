module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized941 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352945948816748262392284 * (r9 col / rDen col % 65536) + 1204221222009065973332960 * (r494 col / rDen col % 65536) + 1207646355664190197373384 * (r981 col / rDen col % 65536))) + (1241667899012047345978876 * (r19 col / rDen col % 65536) + 1111186014599788809327616 * (r504 col / rDen col % 65536) + 1111089169859652120599296 * (r991 col / rDen col % 65536))) + (1044505112841003046978445 * (r29 col / rDen col % 65536) + 1175593987586782967783753 * (r514 col / rDen col % 65536) + 1251246713195366971301693 * (r1001 col / rDen col % 65536))) + (1360438888275514333445562 * (r39 col / rDen col % 65536) + 1090158928013521751135283 * (r524 col / rDen col % 65536) + 1144809707334485196320558 * (r1011 col / rDen col % 65536))) + (1038619295685474429538165 * (r49 col / rDen col % 65536) + 1344330437183317277480143 * (r534 col / rDen col % 65536) + 1147862007698796217434859 * (r1021 col / rDen col % 65536))) + (1159575901307472533199250 * (r59 col / rDen col % 65536) + 1215309654649941359172610 * (r544 col / rDen col % 65536) + 1153788136561936063109777 * (r1031 col / rDen col % 65536))) + (1072714903314046359428006 * (r69 col / rDen col % 65536) + 970497876708871644279626 * (r554 col / rDen col % 65536) + 1293846357551077882545116 * (r1041 col / rDen col % 65536))) + (1269067285712460555447732 * (r79 col / rDen col % 65536) + 1143383744324283031382044 * (r564 col / rDen col % 65536) + 1032315402551774175456304 * (r1051 col / rDen col % 65536))) + (1034305079035085225296696 * (r89 col / rDen col % 65536) + 1271254114297181100118192 * (r574 col / rDen col % 65536) + 1179606519809121764500096 * (r1061 col / rDen col % 65536))) + (1205074023982839425907352 * (r99 col / rDen col % 65536) + 1202714614375249560396160 * (r584 col / rDen col % 65536) + 1226852970853117528744960 * (r1071 col / rDen col % 65536))) + (1170288735517490422136149 * (r109 col / rDen col % 65536) + 1022634868209586910236850 * (r594 col / rDen col % 65536) + 1323175942871197721007274 * (r1081 col / rDen col % 65536))) + (1139846946274921893810010 * (r119 col / rDen col % 65536) + 1198995504586478549390781 * (r604 col / rDen col % 65536) + 1278882996250143846887506 * (r1091 col / rDen col % 65536))) + (1343158894954137286780871 * (r129 col / rDen col % 65536) + 1186200344263428940126566 * (r614 col / rDen col % 65536) + 1199958541200124322129658 * (r1101 col / rDen col % 65536))) + (1220693452618269106566562 * (r139 col / rDen col % 65536) + 1195707149620042331230032 * (r624 col / rDen col % 65536) + 1188078969339904108600480 * (r1111 col / rDen col % 65536))) + (1211100065885397686671876 * (r149 col / rDen col % 65536) + 1212022721287141978037524 * (r634 col / rDen col % 65536) + 1257523390826609475269701 * (r1121 col / rDen col % 65536))) + (1211441478284997140948971 * (r159 col / rDen col % 65536) + 1214507420768100103328667 * (r644 col / rDen col % 65536) + 1211181155831772125018281 * (r1131 col / rDen col % 65536))) + (1262704324117723888837976 * (r169 col / rDen col % 65536) + 1380524893815323242380976 * (r654 col / rDen col % 65536) + 1290571605259186150857760 * (r1141 col / rDen col % 65536))) + (1403884244588410864688085 * (r179 col / rDen col % 65536) + 1120494382759833862827528 * (r664 col / rDen col % 65536) + 1156791038125859771153384 * (r1151 col / rDen col % 65536))) + (1263334249932768480651480 * (r189 col / rDen col % 65536) + 1253731963037756003448884 * (r674 col / rDen col % 65536) + 1287589569471007594682478 * (r1161 col / rDen col % 65536))) + (1359029250547733014106176 * (r199 col / rDen col % 65536) + 1421135729438859136370576 * (r684 col / rDen col % 65536) + 1448167583091157786224676 * (r1171 col / rDen col % 65536))) + (1300852491422291431817236 * (r209 col / rDen col % 65536) + 1205283465990055877596890 * (r694 col / rDen col % 65536) + 1190877606788039755961986 * (r1181 col / rDen col % 65536))) + (1156056086559004483185568 * (r219 col / rDen col % 65536) + 1253914799144435530173920 * (r704 col / rDen col % 65536) + 1136026378514698720583923 * (r1191 col / rDen col % 65536))) + (1150724711769490970514962 * (r229 col / rDen col % 65536) + 1310491186293423111710218 * (r714 col / rDen col % 65536) + 1172880683354753477998909 * (r1201 col / rDen col % 65536))) + (1211917172449615890747028 * (r239 col / rDen col % 65536) + 1174539891262305066264316 * (r724 col / rDen col % 65536) + 1200576449014190490121731 * (r1211 col / rDen col % 65536))) + (1260558359240276578656496 * (r249 col / rDen col % 65536) + 1042149231072643659915721 * (r734 col / rDen col % 65536) + 1134988383322164173840112 * (r1221 col / rDen col % 65536))) + (1146353792416693563640946 * (r259 col / rDen col % 65536) + 1100723291503651478356711 * (r744 col / rDen col % 65536) + 1321636981456151735918398 * (r1231 col / rDen col % 65536))) + (1207583552623098062431072 * (r269 col / rDen col % 65536) + 1199330233051982499257696 * (r754 col / rDen col % 65536) + 1217870597460169951845796 * (r1241 col / rDen col % 65536))) + (1204850446722666612903255 * (r279 col / rDen col % 65536) + 1216582680175957952017920 * (r764 col / rDen col % 65536) + 1152842570946143582435840 * (r1251 col / rDen col % 65536))) + (1209802619061918792071145 * (r289 col / rDen col % 65536) + 1215200812750235570849303 * (r774 col / rDen col % 65536) + 1270229746212997823080359 * (r1261 col / rDen col % 65536))) + (1143708175168717439032616 * (r299 col / rDen col % 65536) + 1218109270092237876333236 * (r784 col / rDen col % 65536) + 1119147582725590644171890 * (r1271 col / rDen col % 65536))) + (1278130489981734888020952 * (r309 col / rDen col % 65536) + 1296954518011016501029768 * (r794 col / rDen col % 65536) + 1470562049514422867151664 * (r1281 col / rDen col % 65536))) + (1242636255416679997611422 * (r319 col / rDen col % 65536) + 1204270426878507601128432 * (r804 col / rDen col % 65536) + 1159816047906977200242720 * (r1291 col / rDen col % 65536))) + (1344609266014568590007500 * (r329 col / rDen col % 65536) + 1182650616990145521218683 * (r814 col / rDen col % 65536) + 1192227537961460211791108 * (r1301 col / rDen col % 65536))) + (1281848139089561880005250 * (r339 col / rDen col % 65536) + 1217896343103158865776592 * (r824 col / rDen col % 65536) + 1213629359920194485788832 * (r1311 col / rDen col % 65536))) + (1185307085165502007046410 * (r349 col / rDen col % 65536) + 1362343416335306611752466 * (r834 col / rDen col % 65536) + 1175833700080842357077541 * (r1321 col / rDen col % 65536))) + (1211170749782742387397330 * (r359 col / rDen col % 65536) + 1214565771592677529218766 * (r844 col / rDen col % 65536) + 1247559878800611400491391 * (r1331 col / rDen col % 65536))) + (1288790776460570343647612 * (r369 col / rDen col % 65536) + 1395438463216822080533440 * (r854 col / rDen col % 65536) + 1344639757929043032035392 * (r1341 col / rDen col % 65536))) + (1176101241042727386294700 * (r379 col / rDen col % 65536) + 1228950926709362512012084 * (r864 col / rDen col % 65536) + 1135994735755690425663984 * (r1351 col / rDen col % 65536))) + (1209914813616672244222696 * (r389 col / rDen col % 65536) + 1209818852190674255262196 * (r874 col / rDen col % 65536) + 1216650708550056281057032 * (r1361 col / rDen col % 65536))) + (1207977166484101543732324 * (r399 col / rDen col % 65536) + 1200635312285632818856504 * (r884 col / rDen col % 65536) + 1213425761152443271267870 * (r1371 col / rDen col % 65536))) + (1165319203389133229291191 * (r409 col / rDen col % 65536) + 1321729323362290899557992 * (r894 col / rDen col % 65536) + 1193124956743368047230936 * (r1381 col / rDen col % 65536))) + (1166115689997362622053909 * (r419 col / rDen col % 65536) + 1120663277610672484742226 * (r904 col / rDen col % 65536) + 1286202916010886891190026 * (r1391 col / rDen col % 65536))) + (1153591458199161773597850 * (r429 col / rDen col % 65536) + 1239604400326976932823236 * (r914 col / rDen col % 65536) + 1145467107282293336611816 * (r1401 col / rDen col % 65536))) + (1286186888082279059018638 * (r439 col / rDen col % 65536) + 1219929922493564471791680 * (r924 col / rDen col % 65536) + 1222101604301231910704608 * (r1411 col / rDen col % 65536))) + (1068620978521260409180100 * (r449 col / rDen col % 65536) + 1345603077642172400742921 * (r934 col / rDen col % 65536) + 1112903504622038686296996 * (r1421 col / rDen col % 65536))) + (1208480855481449329080544 * (r459 col / rDen col % 65536) + 1217669641090852453390987 * (r944 col / rDen col % 65536) + 1207864017772883999058848 * (r1431 col / rDen col % 65536))) + (1207865785886840485016058 * (r469 col / rDen col % 65536) + 1209547433435794848762876 * (r954 col / rDen col % 65536) + 1137726129727787527338776 * (r1441 col / rDen col % 65536))) + (1222801088582583498731524 * (r479 col / rDen col % 65536) + 1227880306535031871327112 * (r964 col / rDen col % 65536) + 1231970598621719514048274 * (r1451 col / rDen col % 65536))) + (1207445122198986715585692 * (r489 col / rDen col % 65536) + 1200703952621834017057572 * (r974 col / rDen col % 65536) + 1209204642520526344905167 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178382468985152070513729951 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_941 (col : Nat) : specialized941 col = jrNat 941 col := by
  rfl

def alphaSpecial941 (b : Nat) : Nat :=
  sumNat (fun j => (specialized941 (20*b+j) - if 941 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_941 (b : Nat) : alphaPart 941 b = alphaSpecial941 b := by
  unfold alphaPart alphaSpecial941
  simp only [specialized_correct_941]

theorem alpha_part_941_0 : alphaPart 941 0 = 4854500320653037326536002 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_1 : alphaPart 941 1 = 3908265634234392830474274 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_2 : alphaPart 941 2 = 5339164433350478481950235 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_3 : alphaPart 941 3 = 4987636221193587299098751 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_4 : alphaPart 941 4 = 4275689636728331314099618 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_5 : alphaPart 941 5 = 4175494925355598177043254 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_6 : alphaPart 941 6 = 4941333025281949662911179 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_7 : alphaPart 941 7 = 5322513558163191411324052 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_8 : alphaPart 941 8 = 4067281442894021966088726 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_9 : alphaPart 941 9 = 4490399867529346332414924 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_10 : alphaPart 941 10 = 3960888170075680935469803 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_11 : alphaPart 941 11 = 5543617851584883495223346 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_12 : alphaPart 941 12 = 3633304567290160758569965 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_13 : alphaPart 941 13 = 4863130138356312228094255 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_14 : alphaPart 941 14 = 5659318404685804639345026 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_15 : alphaPart 941 15 = 7342889057532541761154344 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_16 : alphaPart 941 16 = 5375553305126200707465079 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_17 : alphaPart 941 17 = 3896415486092956460866752 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_18 : alphaPart 941 18 = 4966600762429080371170439 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_19 : alphaPart 941 19 = 4257742314602019340302212 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_20 : alphaPart 941 20 = 6624402804161741187655897 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_21 : alphaPart 941 21 = 5234618497510598115811138 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_22 : alphaPart 941 22 = 4231803716071935562254830 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_23 : alphaPart 941 23 = 4628116209807580644833040 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_24 : alphaPart 941 24 = 4230493521299069797440072 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_25 : alphaPart 941 25 = 3396284541567367736419794 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_26 : alphaPart 941 26 = 5862638204134232637731438 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_27 : alphaPart 941 27 = 5347062191204371513499307 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_28 : alphaPart 941 28 = 5031983817402450674279111 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_29 : alphaPart 941 29 = 6153529279864115337873968 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_30 : alphaPart 941 30 = 4911376234141187319378724 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_31 : alphaPart 941 31 = 4367577314490351865098090 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_32 : alphaPart 941 32 = 5732565566937971778352625 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_33 : alphaPart 941 33 = 4900910809839280788573549 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_34 : alphaPart 941 34 = 3985326251332845995647351 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_35 : alphaPart 941 35 = 6636354050730723123633584 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_36 : alphaPart 941 36 = 5817860197485468361941086 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_37 : alphaPart 941 37 = 4616862326835995192314392 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_38 : alphaPart 941 38 = 4439488619437945604550134 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_39 : alphaPart 941 39 = 4107303481406248485721086 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_40 : alphaPart 941 40 = 4817937588024238628084630 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_41 : alphaPart 941 41 = 5226131364357027963301716 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_42 : alphaPart 941 42 = 6904758795040762889294691 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_43 : alphaPart 941 43 = 5635799085786919009849236 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_44 : alphaPart 941 44 = 5237161118624580706850302 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_45 : alphaPart 941 45 = 3985122044252829004489285 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_46 : alphaPart 941 46 = 6241180490558420708186746 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_47 : alphaPart 941 47 = 5164071482938016745107749 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_48 : alphaPart 941 48 = 3647531883794029955239953 := by
  rw [alpha_special_eq_941]
  decide +kernel
theorem alpha_part_941_49 : alphaPart 941 49 = 4297022939052207474182925 := by
  rw [alpha_special_eq_941]
  decide +kernel

def alphaValues941 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4854500320653037326536002 else (if b < 2 then 3908265634234392830474274 else 5339164433350478481950235)) else (if b < 4 then 4987636221193587299098751 else (if b < 5 then 4275689636728331314099618 else 4175494925355598177043254))) else (if b < 9 then (if b < 7 then 4941333025281949662911179 else (if b < 8 then 5322513558163191411324052 else 4067281442894021966088726)) else (if b < 10 then 4490399867529346332414924 else (if b < 11 then 3960888170075680935469803 else 5543617851584883495223346)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3633304567290160758569965 else (if b < 14 then 4863130138356312228094255 else 5659318404685804639345026)) else (if b < 16 then 7342889057532541761154344 else (if b < 17 then 5375553305126200707465079 else 3896415486092956460866752))) else (if b < 21 then (if b < 19 then 4966600762429080371170439 else (if b < 20 then 4257742314602019340302212 else 6624402804161741187655897)) else (if b < 23 then (if b < 22 then 5234618497510598115811138 else 4231803716071935562254830) else (if b < 24 then 4628116209807580644833040 else 4230493521299069797440072))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3396284541567367736419794 else (if b < 27 then 5862638204134232637731438 else 5347062191204371513499307)) else (if b < 29 then 5031983817402450674279111 else (if b < 30 then 6153529279864115337873968 else 4911376234141187319378724))) else (if b < 34 then (if b < 32 then 4367577314490351865098090 else (if b < 33 then 5732565566937971778352625 else 4900910809839280788573549)) else (if b < 35 then 3985326251332845995647351 else (if b < 36 then 6636354050730723123633584 else 5817860197485468361941086)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4616862326835995192314392 else (if b < 39 then 4439488619437945604550134 else 4107303481406248485721086)) else (if b < 41 then 4817937588024238628084630 else (if b < 42 then 5226131364357027963301716 else 6904758795040762889294691))) else (if b < 46 then (if b < 44 then 5635799085786919009849236 else (if b < 45 then 5237161118624580706850302 else 3985122044252829004489285)) else (if b < 48 then (if b < 47 then 6241180490558420708186746 else 5164071482938016745107749) else (if b < 49 then 3647531883794029955239953 else 4297022939052207474182925))))))

theorem alpha_row_941 : alphaRow 941 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 941 380000000000000000000000000 alphaValues941
  · intro b
    fin_cases b
    · exact alpha_part_941_0
    · exact alpha_part_941_1
    · exact alpha_part_941_2
    · exact alpha_part_941_3
    · exact alpha_part_941_4
    · exact alpha_part_941_5
    · exact alpha_part_941_6
    · exact alpha_part_941_7
    · exact alpha_part_941_8
    · exact alpha_part_941_9
    · exact alpha_part_941_10
    · exact alpha_part_941_11
    · exact alpha_part_941_12
    · exact alpha_part_941_13
    · exact alpha_part_941_14
    · exact alpha_part_941_15
    · exact alpha_part_941_16
    · exact alpha_part_941_17
    · exact alpha_part_941_18
    · exact alpha_part_941_19
    · exact alpha_part_941_20
    · exact alpha_part_941_21
    · exact alpha_part_941_22
    · exact alpha_part_941_23
    · exact alpha_part_941_24
    · exact alpha_part_941_25
    · exact alpha_part_941_26
    · exact alpha_part_941_27
    · exact alpha_part_941_28
    · exact alpha_part_941_29
    · exact alpha_part_941_30
    · exact alpha_part_941_31
    · exact alpha_part_941_32
    · exact alpha_part_941_33
    · exact alpha_part_941_34
    · exact alpha_part_941_35
    · exact alpha_part_941_36
    · exact alpha_part_941_37
    · exact alpha_part_941_38
    · exact alpha_part_941_39
    · exact alpha_part_941_40
    · exact alpha_part_941_41
    · exact alpha_part_941_42
    · exact alpha_part_941_43
    · exact alpha_part_941_44
    · exact alpha_part_941_45
    · exact alpha_part_941_46
    · exact alpha_part_941_47
    · exact alpha_part_941_48
    · exact alpha_part_941_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
