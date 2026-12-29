module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized948 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1262671632060168111987416 * (r9 col / rDen col % 65536) + 1207170145446433726613696 * (r494 col / rDen col % 65536) + 1207646355664190197373384 * (r988 col / rDen col % 65536))) + (1120189242920486737894746 * (r19 col / rDen col % 65536) + 1473817233458485832711680 * (r504 col / rDen col % 65536) + 1111089169859652120599296 * (r998 col / rDen col % 65536))) + (1393379935576318706303112 * (r29 col / rDen col % 65536) + 1246318881174355429413864 * (r514 col / rDen col % 65536) + 1251246713195366971301693 * (r1008 col / rDen col % 65536))) + (1249468198893923811281252 * (r39 col / rDen col % 65536) + 1177145773129714693619438 * (r524 col / rDen col % 65536) + 1144809707334485196320558 * (r1018 col / rDen col % 65536))) + (1291342841421675312384703 * (r49 col / rDen col % 65536) + 1143398997379824039695757 * (r534 col / rDen col % 65536) + 1147862007698796217434859 * (r1028 col / rDen col % 65536))) + (893976645374497849914860 * (r59 col / rDen col % 65536) + 1249667195524165800468620 * (r544 col / rDen col % 65536) + 1153788136561936063109777 * (r1038 col / rDen col % 65536))) + (1189741364435763159290114 * (r69 col / rDen col % 65536) + 1175344735893183281120846 * (r554 col / rDen col % 65536) + 1293846357551077882545116 * (r1048 col / rDen col % 65536))) + (1101462998730203850228268 * (r79 col / rDen col % 65536) + 1326038633024642796670852 * (r564 col / rDen col % 65536) + 1032315402551774175456304 * (r1058 col / rDen col % 65536))) + (1126213291566539561463736 * (r89 col / rDen col % 65536) + 1238448835065201001711024 * (r574 col / rDen col % 65536) + 1179606519809121764500096 * (r1068 col / rDen col % 65536))) + (1158709855317292382583400 * (r99 col / rDen col % 65536) + 1127950168162635637681792 * (r584 col / rDen col % 65536) + 1226852970853117528744960 * (r1078 col / rDen col % 65536))) + (1255880852702219685001246 * (r109 col / rDen col % 65536) + 1435322246559028210921836 * (r594 col / rDen col % 65536) + 1323175942871197721007274 * (r1088 col / rDen col % 65536))) + (1082818438899063611632216 * (r119 col / rDen col % 65536) + 1190797469261806243402476 * (r604 col / rDen col % 65536) + 1278882996250143846887506 * (r1098 col / rDen col % 65536))) + (1255756625795164599619745 * (r129 col / rDen col % 65536) + 1200997428427577546201514 * (r614 col / rDen col % 65536) + 1199958541200124322129658 * (r1108 col / rDen col % 65536))) + (1171491347962389679869676 * (r139 col / rDen col % 65536) + 1250976241057888776702176 * (r624 col / rDen col % 65536) + 1188078969339904108600480 * (r1118 col / rDen col % 65536))) + (1202038530576391745361901 * (r149 col / rDen col % 65536) + 1199115865135987008640865 * (r634 col / rDen col % 65536) + 1257523390826609475269701 * (r1128 col / rDen col % 65536))) + (1190083535955188636416501 * (r159 col / rDen col % 65536) + 1167119626490592808225861 * (r644 col / rDen col % 65536) + 1211181155831772125018281 * (r1138 col / rDen col % 65536))) + (1264561521616985590459220 * (r169 col / rDen col % 65536) + 1386450930145746168405160 * (r654 col / rDen col % 65536) + 1290571605259186150857760 * (r1148 col / rDen col % 65536))) + (1230084392969958691584359 * (r179 col / rDen col % 65536) + 1199328475750874618432600 * (r664 col / rDen col % 65536) + 1156791038125859771153384 * (r1158 col / rDen col % 65536))) + (1189631666398671653680362 * (r189 col / rDen col % 65536) + 1193036800373179736100323 * (r674 col / rDen col % 65536) + 1287589569471007594682478 * (r1168 col / rDen col % 65536))) + (1236694747376965213952176 * (r199 col / rDen col % 65536) + 1248184360340371362612172 * (r684 col / rDen col % 65536) + 1448167583091157786224676 * (r1178 col / rDen col % 65536))) + (871667601570705922345546 * (r209 col / rDen col % 65536) + 1222288793262577828831629 * (r694 col / rDen col % 65536) + 1190877606788039755961986 * (r1188 col / rDen col % 65536))) + (1211024123058530028582877 * (r219 col / rDen col % 65536) + 1207140288929508103641583 * (r704 col / rDen col % 65536) + 1136026378514698720583923 * (r1198 col / rDen col % 65536))) + (1181653860844604670850370 * (r229 col / rDen col % 65536) + 1256517465118983086915194 * (r714 col / rDen col % 65536) + 1172880683354753477998909 * (r1208 col / rDen col % 65536))) + (1209276439608134558820763 * (r239 col / rDen col % 65536) + 1204895404400964811952641 * (r724 col / rDen col % 65536) + 1200576449014190490121731 * (r1218 col / rDen col % 65536))) + (1282471083548298698916880 * (r249 col / rDen col % 65536) + 971369652298299254787175 * (r734 col / rDen col % 65536) + 1134988383322164173840112 * (r1228 col / rDen col % 65536))) + (1289830428861706047597984 * (r259 col / rDen col % 65536) + 1348829921309664522625840 * (r744 col / rDen col % 65536) + 1321636981456151735918398 * (r1238 col / rDen col % 65536))) + (1199883667341149324974570 * (r269 col / rDen col % 65536) + 1144285360301958055365706 * (r754 col / rDen col % 65536) + 1217870597460169951845796 * (r1248 col / rDen col % 65536))) + (1273247374711163852770158 * (r279 col / rDen col % 65536) + 1088077693193289488329728 * (r764 col / rDen col % 65536) + 1152842570946143582435840 * (r1258 col / rDen col % 65536))) + (1234867035237806936487193 * (r289 col / rDen col % 65536) + 1394579392353432871315687 * (r774 col / rDen col % 65536) + 1270229746212997823080359 * (r1268 col / rDen col % 65536))) + (1613701817193936389966334 * (r299 col / rDen col % 65536) + 1151928355816666931720343 * (r784 col / rDen col % 65536) + 1119147582725590644171890 * (r1278 col / rDen col % 65536))) + (1245033140303115788540252 * (r309 col / rDen col % 65536) + 1254854518153726852302868 * (r794 col / rDen col % 65536) + 1470562049514422867151664 * (r1288 col / rDen col % 65536))) + (916852572713264201656118 * (r319 col / rDen col % 65536) + 1249260975173707919475888 * (r804 col / rDen col % 65536) + 1159816047906977200242720 * (r1298 col / rDen col % 65536))) + (1207536055375612692789588 * (r329 col / rDen col % 65536) + 1209194948516859326919117 * (r814 col / rDen col % 65536) + 1192227537961460211791108 * (r1308 col / rDen col % 65536))) + (1260023236375320850790852 * (r339 col / rDen col % 65536) + 1215211557377160738745760 * (r824 col / rDen col % 65536) + 1213629359920194485788832 * (r1318 col / rDen col % 65536))) + (1205807082089081574237309 * (r349 col / rDen col % 65536) + 1229183857444839297789281 * (r834 col / rDen col % 65536) + 1175833700080842357077541 * (r1328 col / rDen col % 65536))) + (1140735183647389688789732 * (r359 col / rDen col % 65536) + 1037610062148977579961436 * (r844 col / rDen col % 65536) + 1247559878800611400491391 * (r1338 col / rDen col % 65536))) + (1133583523348121789135914 * (r369 col / rDen col % 65536) + 1032975172338469341232288 * (r854 col / rDen col % 65536) + 1344639757929043032035392 * (r1348 col / rDen col % 65536))) + (1208076780462946602489260 * (r379 col / rDen col % 65536) + 1209443788182080000759604 * (r864 col / rDen col % 65536) + 1135994735755690425663984 * (r1358 col / rDen col % 65536))) + (1220920071356888187461068 * (r389 col / rDen col % 65536) + 1219756277139139317476518 * (r874 col / rDen col % 65536) + 1216650708550056281057032 * (r1368 col / rDen col % 65536))) + (1206236172624334163124919 * (r399 col / rDen col % 65536) + 1185420349208336866718674 * (r884 col / rDen col % 65536) + 1213425761152443271267870 * (r1378 col / rDen col % 65536))) + (1199115164071373472857776 * (r409 col / rDen col % 65536) + 1234304452838951923033216 * (r894 col / rDen col % 65536) + 1193124956743368047230936 * (r1388 col / rDen col % 65536))) + (1223275875470602755724347 * (r419 col / rDen col % 65536) + 1238511630708182787832526 * (r904 col / rDen col % 65536) + 1286202916010886891190026 * (r1398 col / rDen col % 65536))) + (1192532610868513556918476 * (r429 col / rDen col % 65536) + 1218014573235114506093176 * (r914 col / rDen col % 65536) + 1145467107282293336611816 * (r1408 col / rDen col % 65536))) + (1035201259094999387933035 * (r439 col / rDen col % 65536) + 1184182660162255416012704 * (r924 col / rDen col % 65536) + 1222101604301231910704608 * (r1418 col / rDen col % 65536))) + (1330662718885295186278052 * (r449 col / rDen col % 65536) + 1090336429088771893479681 * (r934 col / rDen col % 65536) + 1112903504622038686296996 * (r1428 col / rDen col % 65536))) + (1206830433826105748486368 * (r459 col / rDen col % 65536) + 1250101451294719952388235 * (r944 col / rDen col % 65536) + 1207864017772883999058848 * (r1438 col / rDen col % 65536))) + (1071057846211187945726874 * (r469 col / rDen col % 65536) + 1289772905435623396972476 * (r954 col / rDen col % 65536) + 1137726129727787527338776 * (r1448 col / rDen col % 65536))) + (1250146010466684682114282 * (r479 col / rDen col % 65536) + 1265235183430657579563668 * (r964 col / rDen col % 65536) + 1231970598621719514048274 * (r1458 col / rDen col % 65536))) + (1212234105729871830309302 * (r489 col / rDen col % 65536) + 1227295736470217246733482 * (r974 col / rDen col % 65536) + 1209204642520526344905167 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177791855966897305911043050 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r494 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r504 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r514 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r524 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r534 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r544 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r554 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r564 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r574 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r584 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r594 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r604 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r614 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r624 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r634 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r644 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r654 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r664 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r674 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r684 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r694 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r704 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r714 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r724 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r734 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r744 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r754 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r764 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r774 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r784 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r794 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r804 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r814 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r824 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r834 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r844 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r854 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r864 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r874 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r884 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r894 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r904 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r914 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r924 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r934 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r944 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r954 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r964 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r974 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_948 (col : Nat) : specialized948 col = jrNat 948 col := by
  rfl

def alphaSpecial948 (b : Nat) : Nat :=
  sumNat (fun j => (specialized948 (20*b+j) - if 948 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_948 (b : Nat) : alphaPart 948 b = alphaSpecial948 b := by
  unfold alphaPart alphaSpecial948
  simp only [specialized_correct_948]

theorem alpha_part_948_0 : alphaPart 948 0 = 6695733059816983298220017 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_1 : alphaPart 948 1 = 5904313440596336760812309 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_2 : alphaPart 948 2 = 6608393496470727812071017 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_3 : alphaPart 948 3 = 5578699726330169800960952 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_4 : alphaPart 948 4 = 4906990930680143894390314 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_5 : alphaPart 948 5 = 5325529342760630196586403 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_6 : alphaPart 948 6 = 6470505511134270116570891 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_7 : alphaPart 948 7 = 5723087035898623488631432 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_8 : alphaPart 948 8 = 4739979836746366216354852 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_9 : alphaPart 948 9 = 5252935859537430536987589 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_10 : alphaPart 948 10 = 6272917299926323319252241 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_11 : alphaPart 948 11 = 5311877892202200328104714 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_12 : alphaPart 948 12 = 3648029973114216369894133 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_13 : alphaPart 948 13 = 7020691075930672264630837 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_14 : alphaPart 948 14 = 4173312482712117348469183 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_15 : alphaPart 948 15 = 4624701301579450599453362 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_16 : alphaPart 948 16 = 4836240381147676268609242 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_17 : alphaPart 948 17 = 6420724484213347179692863 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_18 : alphaPart 948 18 = 4237582166111228694367704 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_19 : alphaPart 948 19 = 5277708226454651578225814 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_20 : alphaPart 948 20 = 5918679914653272001568400 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_21 : alphaPart 948 21 = 6765769583500814884985284 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_22 : alphaPart 948 22 = 5531349283246945437159469 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_23 : alphaPart 948 23 = 5045527453866088170429668 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_24 : alphaPart 948 24 = 4942698434737289871602790 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_25 : alphaPart 948 25 = 5198386119153912686606496 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_26 : alphaPart 948 26 = 7127409088684335684831354 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_27 : alphaPart 948 27 = 5308805184299054161438237 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_28 : alphaPart 948 28 = 4078449014726416730547721 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_29 : alphaPart 948 29 = 5378922422046612470568801 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_30 : alphaPart 948 30 = 3937069446277058283871672 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_31 : alphaPart 948 31 = 6132700941607317290588847 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_32 : alphaPart 948 32 = 7188150803746283805514684 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_33 : alphaPart 948 33 = 5721369609038447614391219 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_34 : alphaPart 948 34 = 5347752560970485386548144 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_35 : alphaPart 948 35 = 5181107051260758713463673 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_36 : alphaPart 948 36 = 5879250773267188135362684 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_37 : alphaPart 948 37 = 6354072930866009957455888 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_38 : alphaPart 948 38 = 7090248302213394997241101 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_39 : alphaPart 948 39 = 5964781294418547858092607 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_40 : alphaPart 948 40 = 5734940187872072811002672 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_41 : alphaPart 948 41 = 6122718875889069827627023 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_42 : alphaPart 948 42 = 4509924033998308715953363 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_43 : alphaPart 948 43 = 4643632170869991166654832 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_44 : alphaPart 948 44 = 6724354722237636110384682 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_45 : alphaPart 948 45 = 5643244550085707515256799 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_46 : alphaPart 948 46 = 6013796904696566765262843 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_47 : alphaPart 948 47 = 3773001953095331722405220 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_48 : alphaPart 948 48 = 4032508026157675959844490 := by
  rw [alpha_special_eq_948]
  decide +kernel
theorem alpha_part_948_49 : alphaPart 948 49 = 5726572962071195891672782 := by
  rw [alpha_special_eq_948]
  decide +kernel

def alphaValues948 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6695733059816983298220017 else (if b < 2 then 5904313440596336760812309 else 6608393496470727812071017)) else (if b < 4 then 5578699726330169800960952 else (if b < 5 then 4906990930680143894390314 else 5325529342760630196586403))) else (if b < 9 then (if b < 7 then 6470505511134270116570891 else (if b < 8 then 5723087035898623488631432 else 4739979836746366216354852)) else (if b < 10 then 5252935859537430536987589 else (if b < 11 then 6272917299926323319252241 else 5311877892202200328104714)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3648029973114216369894133 else (if b < 14 then 7020691075930672264630837 else 4173312482712117348469183)) else (if b < 16 then 4624701301579450599453362 else (if b < 17 then 4836240381147676268609242 else 6420724484213347179692863))) else (if b < 21 then (if b < 19 then 4237582166111228694367704 else (if b < 20 then 5277708226454651578225814 else 5918679914653272001568400)) else (if b < 23 then (if b < 22 then 6765769583500814884985284 else 5531349283246945437159469) else (if b < 24 then 5045527453866088170429668 else 4942698434737289871602790))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5198386119153912686606496 else (if b < 27 then 7127409088684335684831354 else 5308805184299054161438237)) else (if b < 29 then 4078449014726416730547721 else (if b < 30 then 5378922422046612470568801 else 3937069446277058283871672))) else (if b < 34 then (if b < 32 then 6132700941607317290588847 else (if b < 33 then 7188150803746283805514684 else 5721369609038447614391219)) else (if b < 35 then 5347752560970485386548144 else (if b < 36 then 5181107051260758713463673 else 5879250773267188135362684)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6354072930866009957455888 else (if b < 39 then 7090248302213394997241101 else 5964781294418547858092607)) else (if b < 41 then 5734940187872072811002672 else (if b < 42 then 6122718875889069827627023 else 4509924033998308715953363))) else (if b < 46 then (if b < 44 then 4643632170869991166654832 else (if b < 45 then 6724354722237636110384682 else 5643244550085707515256799)) else (if b < 48 then (if b < 47 then 6013796904696566765262843 else 3773001953095331722405220) else (if b < 49 then 4032508026157675959844490 else 5726572962071195891672782))))))

theorem alpha_row_948 : alphaRow 948 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 948 380000000000000000000000000 alphaValues948
  · intro b
    fin_cases b
    · exact alpha_part_948_0
    · exact alpha_part_948_1
    · exact alpha_part_948_2
    · exact alpha_part_948_3
    · exact alpha_part_948_4
    · exact alpha_part_948_5
    · exact alpha_part_948_6
    · exact alpha_part_948_7
    · exact alpha_part_948_8
    · exact alpha_part_948_9
    · exact alpha_part_948_10
    · exact alpha_part_948_11
    · exact alpha_part_948_12
    · exact alpha_part_948_13
    · exact alpha_part_948_14
    · exact alpha_part_948_15
    · exact alpha_part_948_16
    · exact alpha_part_948_17
    · exact alpha_part_948_18
    · exact alpha_part_948_19
    · exact alpha_part_948_20
    · exact alpha_part_948_21
    · exact alpha_part_948_22
    · exact alpha_part_948_23
    · exact alpha_part_948_24
    · exact alpha_part_948_25
    · exact alpha_part_948_26
    · exact alpha_part_948_27
    · exact alpha_part_948_28
    · exact alpha_part_948_29
    · exact alpha_part_948_30
    · exact alpha_part_948_31
    · exact alpha_part_948_32
    · exact alpha_part_948_33
    · exact alpha_part_948_34
    · exact alpha_part_948_35
    · exact alpha_part_948_36
    · exact alpha_part_948_37
    · exact alpha_part_948_38
    · exact alpha_part_948_39
    · exact alpha_part_948_40
    · exact alpha_part_948_41
    · exact alpha_part_948_42
    · exact alpha_part_948_43
    · exact alpha_part_948_44
    · exact alpha_part_948_45
    · exact alpha_part_948_46
    · exact alpha_part_948_47
    · exact alpha_part_948_48
    · exact alpha_part_948_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
