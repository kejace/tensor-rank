module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized631 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r6 col / rDen col % 65536) + 832917121497345934760232 * (r493 col / rDen col % 65536) + 1227563017190425878746130 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r16 col / rDen col % 65536) + 1290142746861050996778016 * (r503 col / rDen col % 65536) + 1410305808644901684752904 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r26 col / rDen col % 65536) + 1122910209265163535234697 * (r513 col / rDen col % 65536) + 1118479625464447649507683 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r36 col / rDen col % 65536) + 1451867897825153772334070 * (r523 col / rDen col % 65536) + 1297409320841619138766984 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r46 col / rDen col % 65536) + 1643943009762785901692956 * (r533 col / rDen col % 65536) + 1527539552504550397135696 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r56 col / rDen col % 65536) + 1234763207749918656489604 * (r543 col / rDen col % 65536) + 1206372448369394517754660 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r66 col / rDen col % 65536) + 1295723977653612826503011 * (r553 col / rDen col % 65536) + 1135331656708104736045655 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r76 col / rDen col % 65536) + 1214205533382365269824750 * (r563 col / rDen col % 65536) + 1218284164371939855746214 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r86 col / rDen col % 65536) + 969018135497201929228266 * (r573 col / rDen col % 65536) + 1177195320556298282879476 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r96 col / rDen col % 65536) + 1205241717549311764722105 * (r583 col / rDen col % 65536) + 1159631081610425471215191 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r106 col / rDen col % 65536) + 1175599391513940459856626 * (r593 col / rDen col % 65536) + 1199772127484830694064876 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r116 col / rDen col % 65536) + 1148685209545445301998268 * (r603 col / rDen col % 65536) + 1351430111071942278309488 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r126 col / rDen col % 65536) + 1029611186825815089865226 * (r613 col / rDen col % 65536) + 1287076033397428376644956 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r136 col / rDen col % 65536) + 1253144850257840153741019 * (r623 col / rDen col % 65536) + 1074980795852322055160512 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r146 col / rDen col % 65536) + 1206549075486811194691540 * (r633 col / rDen col % 65536) + 1270620597727733409713418 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r156 col / rDen col % 65536) + 1198795863269120881660541 * (r643 col / rDen col % 65536) + 1192631386953084239627386 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r166 col / rDen col % 65536) + 1263731740571590262114476 * (r653 col / rDen col % 65536) + 1167373152955676137507474 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r176 col / rDen col % 65536) + 1415983731474392931153852 * (r663 col / rDen col % 65536) + 1165473653902948644213700 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r186 col / rDen col % 65536) + 1250071258277641684277476 * (r673 col / rDen col % 65536) + 1146665344811423067047101 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r196 col / rDen col % 65536) + 1197661352038224271678976 * (r683 col / rDen col % 65536) + 1199934494095177105992288 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r206 col / rDen col % 65536) + 1234360229270099991514214 * (r693 col / rDen col % 65536) + 1213436504498565637000393 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r216 col / rDen col % 65536) + 1232929772366243554332288 * (r703 col / rDen col % 65536) + 1218145959572994225170144 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r226 col / rDen col % 65536) + 1212003031475246766354440 * (r713 col / rDen col % 65536) + 1205474210564927309359140 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r236 col / rDen col % 65536) + 1228582934420780702951980 * (r723 col / rDen col % 65536) + 1125079950309912806962067 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r246 col / rDen col % 65536) + 1186065929427149235807346 * (r733 col / rDen col % 65536) + 1234235538337253259473488 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r256 col / rDen col % 65536) + 1280610596815941095976526 * (r743 col / rDen col % 65536) + 1119189468587966854003396 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r266 col / rDen col % 65536) + 1208385202806544809494032 * (r753 col / rDen col % 65536) + 1213460205391571216418814 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r276 col / rDen col % 65536) + 1208094442019218032453626 * (r763 col / rDen col % 65536) + 1229566826064026451935976 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r286 col / rDen col % 65536) + 1209959650871555701112119 * (r773 col / rDen col % 65536) + 1201368364519721547141592 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r296 col / rDen col % 65536) + 1241823601257293657983356 * (r783 col / rDen col % 65536) + 1189751510277536525014679 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r306 col / rDen col % 65536) + 1202481093573693112424136 * (r793 col / rDen col % 65536) + 1195489124505270075554716 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r316 col / rDen col % 65536) + 1191014236272601170746305 * (r803 col / rDen col % 65536) + 1209661168047394045026265 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r326 col / rDen col % 65536) + 1232439534602571443796484 * (r813 col / rDen col % 65536) + 1223439817801628865015880 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r336 col / rDen col % 65536) + 1404175540573722076185246 * (r823 col / rDen col % 65536) + 1214183879334508249090606 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r346 col / rDen col % 65536) + 1313367172605319573307110 * (r833 col / rDen col % 65536) + 1226411824892087725920553 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r356 col / rDen col % 65536) + 1210650277446908291519104 * (r843 col / rDen col % 65536) + 1247248765514079024562240 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r366 col / rDen col % 65536) + 984303808757634907345942 * (r853 col / rDen col % 65536) + 841572134660022813255022 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r376 col / rDen col % 65536) + 1232990823415954880590636 * (r863 col / rDen col % 65536) + 1308552448527437312556976 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r386 col / rDen col % 65536) + 1210577881610850835931086 * (r873 col / rDen col % 65536) + 1188277674195779475462877 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r396 col / rDen col % 65536) + 1202628871432413397226200 * (r883 col / rDen col % 65536) + 1196090870075374149573550 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r406 col / rDen col % 65536) + 1187915297108378497647223 * (r893 col / rDen col % 65536) + 1232408664792285159391258 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r416 col / rDen col % 65536) + 1186154418001895489895607 * (r903 col / rDen col % 65536) + 1220757043137248976705331 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r426 col / rDen col % 65536) + 1252534180500275741165788 * (r913 col / rDen col % 65536) + 1254827684718444589153876 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r436 col / rDen col % 65536) + 1284322435388021112534936 * (r923 col / rDen col % 65536) + 1125691859598815175427736 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r446 col / rDen col % 65536) + 1520613603385139050912284 * (r933 col / rDen col % 65536) + 1608030528526483288181860 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r456 col / rDen col % 65536) + 1206081581793718581489781 * (r943 col / rDen col % 65536) + 1190149957368774120892471 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r466 col / rDen col % 65536) + 1209227798831389865773436 * (r953 col / rDen col % 65536) + 1247678592384605861533816 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r476 col / rDen col % 65536) + 1154633180635438209538724 * (r963 col / rDen col % 65536) + 1307406302285433314167619 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r486 col / rDen col % 65536) + 1187184645710308300261224 * (r973 col / rDen col % 65536) + 1233173132391386833835574 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 178862889630210808363529858 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_631 (col : Nat) : specialized631 col = jrNat 631 col := by
  rfl

def alphaSpecial631 (b : Nat) : Nat :=
  sumNat (fun j => (specialized631 (20*b+j) - if 631 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_631 (b : Nat) : alphaPart 631 b = alphaSpecial631 b := by
  unfold alphaPart alphaSpecial631
  simp only [specialized_correct_631]

theorem alpha_part_631_0 : alphaPart 631 0 = 6429242445545848802414185 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_1 : alphaPart 631 1 = 7273055517675576798722869 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_2 : alphaPart 631 2 = 6257656329295524604858707 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_3 : alphaPart 631 3 = 7686433712312498846548689 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_4 : alphaPart 631 4 = 6010274942940619561229708 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_5 : alphaPart 631 5 = 7890430171699521343564772 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_6 : alphaPart 631 6 = 4683219096219266798638951 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_7 : alphaPart 631 7 = 7593849019839506613847381 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_8 : alphaPart 631 8 = 8829521325558323858885435 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_9 : alphaPart 631 9 = 4192094697382928686926084 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_10 : alphaPart 631 10 = 6370661694699220747470386 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_11 : alphaPart 631 11 = 6765792823900760668344162 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_12 : alphaPart 631 12 = 6993420949272834963545525 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_13 : alphaPart 631 13 = 5394080558680319595380479 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_14 : alphaPart 631 14 = 6379153535611170910879165 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_15 : alphaPart 631 15 = 7201268616089287559894439 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_16 : alphaPart 631 16 = 6157548463367880988360824 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_17 : alphaPart 631 17 = 5261848903743727396942512 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_18 : alphaPart 631 18 = 6004315394647524217277721 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_19 : alphaPart 631 19 = 7369296141176002829239493 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_20 : alphaPart 631 20 = 7764633405145234399578537 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_21 : alphaPart 631 21 = 6041023776952081465269470 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_22 : alphaPart 631 22 = 10327469152799444066268455 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_23 : alphaPart 631 23 = 6157494749565339821147043 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_24 : alphaPart 631 24 = 8082903279772692612445494 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_25 : alphaPart 631 25 = 5423549153250648584169777 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_26 : alphaPart 631 26 = 7516111842342640068811145 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_27 : alphaPart 631 27 = 5626975582110526285210394 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_28 : alphaPart 631 28 = 7776845034240854426448811 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_29 : alphaPart 631 29 = 5766973013699318872375073 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_30 : alphaPart 631 30 = 6982066984391260806388689 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_31 : alphaPart 631 31 = 5811205931666966134055131 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_32 : alphaPart 631 32 = 7130606340211405831204890 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_33 : alphaPart 631 33 = 5524096573300135788884359 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_34 : alphaPart 631 34 = 4605581093882494251287781 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_35 : alphaPart 631 35 = 5354728523762097477519587 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_36 : alphaPart 631 36 = 4608914288629392018751942 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_37 : alphaPart 631 37 = 6405529810063094371453106 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_38 : alphaPart 631 38 = 5889036855168138417721894 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_39 : alphaPart 631 39 = 5989277583388520400072175 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_40 : alphaPart 631 40 = 5758923837011784835039942 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_41 : alphaPart 631 41 = 5093324421486736486805480 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_42 : alphaPart 631 42 = 4749109146001449958626083 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_43 : alphaPart 631 43 = 7826817469126407955521200 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_44 : alphaPart 631 44 = 5474458178086272777201483 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_45 : alphaPart 631 45 = 7347423733686387996069752 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_46 : alphaPart 631 46 = 5283942686474874190371364 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_47 : alphaPart 631 47 = 5680173607133518502314991 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_48 : alphaPart 631 48 = 7849866585314418233405281 := by
  rw [alpha_special_eq_631]
  decide +kernel
theorem alpha_part_631_49 : alphaPart 631 49 = 4901990572010509556037522 := by
  rw [alpha_special_eq_631]
  decide +kernel

def alphaValues631 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6429242445545848802414185 else (if b < 2 then 7273055517675576798722869 else 6257656329295524604858707)) else (if b < 4 then 7686433712312498846548689 else (if b < 5 then 6010274942940619561229708 else 7890430171699521343564772))) else (if b < 9 then (if b < 7 then 4683219096219266798638951 else (if b < 8 then 7593849019839506613847381 else 8829521325558323858885435)) else (if b < 10 then 4192094697382928686926084 else (if b < 11 then 6370661694699220747470386 else 6765792823900760668344162)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6993420949272834963545525 else (if b < 14 then 5394080558680319595380479 else 6379153535611170910879165)) else (if b < 16 then 7201268616089287559894439 else (if b < 17 then 6157548463367880988360824 else 5261848903743727396942512))) else (if b < 21 then (if b < 19 then 6004315394647524217277721 else (if b < 20 then 7369296141176002829239493 else 7764633405145234399578537)) else (if b < 23 then (if b < 22 then 6041023776952081465269470 else 10327469152799444066268455) else (if b < 24 then 6157494749565339821147043 else 8082903279772692612445494))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5423549153250648584169777 else (if b < 27 then 7516111842342640068811145 else 5626975582110526285210394)) else (if b < 29 then 7776845034240854426448811 else (if b < 30 then 5766973013699318872375073 else 6982066984391260806388689))) else (if b < 34 then (if b < 32 then 5811205931666966134055131 else (if b < 33 then 7130606340211405831204890 else 5524096573300135788884359)) else (if b < 35 then 4605581093882494251287781 else (if b < 36 then 5354728523762097477519587 else 4608914288629392018751942)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6405529810063094371453106 else (if b < 39 then 5889036855168138417721894 else 5989277583388520400072175)) else (if b < 41 then 5758923837011784835039942 else (if b < 42 then 5093324421486736486805480 else 4749109146001449958626083))) else (if b < 46 then (if b < 44 then 7826817469126407955521200 else (if b < 45 then 5474458178086272777201483 else 7347423733686387996069752)) else (if b < 48 then (if b < 47 then 5283942686474874190371364 else 5680173607133518502314991) else (if b < 49 then 7849866585314418233405281 else 4901990572010509556037522))))))

theorem alpha_row_631 : alphaRow 631 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 631 380000000000000000000000000 alphaValues631
  · intro b
    fin_cases b
    · exact alpha_part_631_0
    · exact alpha_part_631_1
    · exact alpha_part_631_2
    · exact alpha_part_631_3
    · exact alpha_part_631_4
    · exact alpha_part_631_5
    · exact alpha_part_631_6
    · exact alpha_part_631_7
    · exact alpha_part_631_8
    · exact alpha_part_631_9
    · exact alpha_part_631_10
    · exact alpha_part_631_11
    · exact alpha_part_631_12
    · exact alpha_part_631_13
    · exact alpha_part_631_14
    · exact alpha_part_631_15
    · exact alpha_part_631_16
    · exact alpha_part_631_17
    · exact alpha_part_631_18
    · exact alpha_part_631_19
    · exact alpha_part_631_20
    · exact alpha_part_631_21
    · exact alpha_part_631_22
    · exact alpha_part_631_23
    · exact alpha_part_631_24
    · exact alpha_part_631_25
    · exact alpha_part_631_26
    · exact alpha_part_631_27
    · exact alpha_part_631_28
    · exact alpha_part_631_29
    · exact alpha_part_631_30
    · exact alpha_part_631_31
    · exact alpha_part_631_32
    · exact alpha_part_631_33
    · exact alpha_part_631_34
    · exact alpha_part_631_35
    · exact alpha_part_631_36
    · exact alpha_part_631_37
    · exact alpha_part_631_38
    · exact alpha_part_631_39
    · exact alpha_part_631_40
    · exact alpha_part_631_41
    · exact alpha_part_631_42
    · exact alpha_part_631_43
    · exact alpha_part_631_44
    · exact alpha_part_631_45
    · exact alpha_part_631_46
    · exact alpha_part_631_47
    · exact alpha_part_631_48
    · exact alpha_part_631_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
