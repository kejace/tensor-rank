module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized331 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r3 col / rDen col % 65536) + 1379056963808228477446368 * (r493 col / rDen col % 65536) + 1200493121743519144433304 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r13 col / rDen col % 65536) + 1227138793283543983785016 * (r503 col / rDen col % 65536) + 1254085474898390179151054 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r23 col / rDen col % 65536) + 1141176401829431622428314 * (r513 col / rDen col % 65536) + 1137686692557736688056222 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r33 col / rDen col % 65536) + 1281625854722828594056765 * (r523 col / rDen col % 65536) + 1235404368300312973701724 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r43 col / rDen col % 65536) + 1187979794815987702426087 * (r533 col / rDen col % 65536) + 1193584607125929323151700 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r53 col / rDen col % 65536) + 1183834615245016229158126 * (r543 col / rDen col % 65536) + 1211405449498664202954526 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r63 col / rDen col % 65536) + 977252898335850229983616 * (r553 col / rDen col % 65536) + 1405355963926715905704832 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r73 col / rDen col % 65536) + 1157445460644638451893883 * (r563 col / rDen col % 65536) + 1117676375295251869701735 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r83 col / rDen col % 65536) + 1375227529427116076539991 * (r573 col / rDen col % 65536) + 1230921097781797375717726 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r93 col / rDen col % 65536) + 1230825976337912309835982 * (r583 col / rDen col % 65536) + 1501958550191877961370386 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r103 col / rDen col % 65536) + 1114088695067385030309244 * (r593 col / rDen col % 65536) + 1182877128228981191006824 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r113 col / rDen col % 65536) + 1149491573861756218198229 * (r603 col / rDen col % 65536) + 1349522587635171336612084 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r123 col / rDen col % 65536) + 1130488916420882799162351 * (r613 col / rDen col % 65536) + 1243110764020540450828106 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r133 col / rDen col % 65536) + 1181616567918478963343979 * (r623 col / rDen col % 65536) + 1291648989122490727114432 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r143 col / rDen col % 65536) + 1210693865285888575162348 * (r633 col / rDen col % 65536) + 1163031444992853801981142 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r153 col / rDen col % 65536) + 1174781806053820699153909 * (r643 col / rDen col % 65536) + 1154003832709111632682858 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r163 col / rDen col % 65536) + 1115046102082882837985176 * (r653 col / rDen col % 65536) + 1280103395696175736086916 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r173 col / rDen col % 65536) + 1298211941496249003715311 * (r663 col / rDen col % 65536) + 1190188668597762562349041 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r183 col / rDen col % 65536) + 1185131363303202095785844 * (r673 col / rDen col % 65536) + 1244931126539825238615409 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r193 col / rDen col % 65536) + 1205293575980329865977376 * (r683 col / rDen col % 65536) + 1206026553878328316762074 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r203 col / rDen col % 65536) + 1320392099046795494652010 * (r693 col / rDen col % 65536) + 1228693892414980682221807 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r213 col / rDen col % 65536) + 1240374719563327350581344 * (r703 col / rDen col % 65536) + 1221005632554775677581128 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r223 col / rDen col % 65536) + 1201255969849628862634532 * (r713 col / rDen col % 65536) + 1217528842109614504562082 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r233 col / rDen col % 65536) + 1205960077638527332968628 * (r723 col / rDen col % 65536) + 1221575957570883497169509 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r243 col / rDen col % 65536) + 1269361879883250580363261 * (r733 col / rDen col % 65536) + 1142013000980875748268232 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r253 col / rDen col % 65536) + 1133665822671949207762456 * (r743 col / rDen col % 65536) + 1303137697890373665711952 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r263 col / rDen col % 65536) + 1227290355532663845288688 * (r753 col / rDen col % 65536) + 1054894555285380294341602 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r273 col / rDen col % 65536) + 1206719841037939487030685 * (r763 col / rDen col % 65536) + 1263694697534855386241012 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r283 col / rDen col % 65536) + 1211970729029357227412959 * (r773 col / rDen col % 65536) + 1186667094106290096859672 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r293 col / rDen col % 65536) + 1273699186961187356816016 * (r783 col / rDen col % 65536) + 1171172982788168589804740 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r303 col / rDen col % 65536) + 1201541977334189391448450 * (r793 col / rDen col % 65536) + 1193531148556826723472127 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r313 col / rDen col % 65536) + 1222511250123487509737228 * (r803 col / rDen col % 65536) + 1208368078579548022001708 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r323 col / rDen col % 65536) + 1190207361888254353036306 * (r813 col / rDen col % 65536) + 1197371726114586724706116 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r333 col / rDen col % 65536) + 1268041530245208091007835 * (r823 col / rDen col % 65536) + 1210517801079964008854467 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r343 col / rDen col % 65536) + 1085662393506364871777398 * (r833 col / rDen col % 65536) + 1188288544649042922946817 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r353 col / rDen col % 65536) + 1206714544471097003504350 * (r843 col / rDen col % 65536) + 1159784242413879531714563 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r363 col / rDen col % 65536) + 1172598835345821263165612 * (r853 col / rDen col % 65536) + 1149515561984398047059292 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r373 col / rDen col % 65536) + 1191170494758663450495661 * (r863 col / rDen col % 65536) + 1135420609507236234431476 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r383 col / rDen col % 65536) + 1206080732837410710729166 * (r873 col / rDen col % 65536) + 1244484875896782897139165 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r393 col / rDen col % 65536) + 1216115597205729144420904 * (r883 col / rDen col % 65536) + 1223580606331924808286354 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r403 col / rDen col % 65536) + 1375120680470479090248901 * (r893 col / rDen col % 65536) + 1023174694879919113552526 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r413 col / rDen col % 65536) + 1233068012650314401516105 * (r903 col / rDen col % 65536) + 1196382380831673327823821 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r423 col / rDen col % 65536) + 1218982233036449934460191 * (r913 col / rDen col % 65536) + 1219511132223077865028301 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r433 col / rDen col % 65536) + 1254719603213556732738872 * (r923 col / rDen col % 65536) + 1158371853578515411357752 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r443 col / rDen col % 65536) + 1169693975391016613455333 * (r933 col / rDen col % 65536) + 1158690890354557446542587 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r453 col / rDen col % 65536) + 1199408032600036252582117 * (r943 col / rDen col % 65536) + 1146095399261744697527815 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r463 col / rDen col % 65536) + 1206995028006961659205829 * (r953 col / rDen col % 65536) + 961148739983972097064618 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r473 col / rDen col % 65536) + 1230024983053903694532832 * (r963 col / rDen col % 65536) + 1170654410478552188231272 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r483 col / rDen col % 65536) + 1307874458565623613496584 * (r973 col / rDen col % 65536) + 1098571217418912426737934 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177292876498076932498673975 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_331 (col : Nat) : specialized331 col = jrNat 331 col := by
  rfl

def alphaSpecial331 (b : Nat) : Nat :=
  sumNat (fun j => (specialized331 (20*b+j) - if 331 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_331 (b : Nat) : alphaPart 331 b = alphaSpecial331 b := by
  unfold alphaPart alphaSpecial331
  simp only [specialized_correct_331]

theorem alpha_part_331_0 : alphaPart 331 0 = 3641401766023496841433595 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_1 : alphaPart 331 1 = 4686884034405873528173069 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_2 : alphaPart 331 2 = 4204542789467552699696029 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_3 : alphaPart 331 3 = 3444943215768404866725372 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_4 : alphaPart 331 4 = 6139650008030049596320756 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_5 : alphaPart 331 5 = 5094374713652790925173043 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_6 : alphaPart 331 6 = 4819109055886013083701395 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_7 : alphaPart 331 7 = 5135239686525973938765334 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_8 : alphaPart 331 8 = 6179665790397379230932315 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_9 : alphaPart 331 9 = 4392595999751131460721345 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_10 : alphaPart 331 10 = 3659921451360795837489695 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_11 : alphaPart 331 11 = 4366133607851208633657225 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_12 : alphaPart 331 12 = 4120703468949862173366860 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_13 : alphaPart 331 13 = 4383398303314274895646396 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_14 : alphaPart 331 14 = 5004115389570742245511647 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_15 : alphaPart 331 15 = 4621767267286833932681642 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_16 : alphaPart 331 16 = 4806035251196874100521735 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_17 : alphaPart 331 17 = 5644525050880525926709304 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_18 : alphaPart 331 18 = 4229097494017536788110528 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_19 : alphaPart 331 19 = 5342857467509549042938948 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_20 : alphaPart 331 20 = 4748224091593266185445868 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_21 : alphaPart 331 21 = 5210549805888743824848604 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_22 : alphaPart 331 22 = 6624795613535700034716767 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_23 : alphaPart 331 23 = 4191990062304904821126076 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_24 : alphaPart 331 24 = 4563044436837749980054309 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_25 : alphaPart 331 25 = 4788128459213725831582355 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_26 : alphaPart 331 26 = 4204207961075015787337298 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_27 : alphaPart 331 27 = 4063067877439820659104690 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_28 : alphaPart 331 28 = 5554852216024985590734258 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_29 : alphaPart 331 29 = 3892152853850769372910655 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_30 : alphaPart 331 30 = 3970568773690732122131349 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_31 : alphaPart 331 31 = 4225952591746274097242830 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_32 : alphaPart 331 32 = 5928771274768163658981255 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_33 : alphaPart 331 33 = 5324699980546985606296348 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_34 : alphaPart 331 34 = 4677050071204703586475310 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_35 : alphaPart 331 35 = 5231148825387249126811628 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_36 : alphaPart 331 36 = 4903677937599145101198655 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_37 : alphaPart 331 37 = 3951334650367881036329395 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_38 : alphaPart 331 38 = 5067879358274323507403035 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_39 : alphaPart 331 39 = 5658067502710925540795085 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_40 : alphaPart 331 40 = 3747361322899538219840003 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_41 : alphaPart 331 41 = 2875474947400018910167133 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_42 : alphaPart 331 42 = 4313636737356342641103043 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_43 : alphaPart 331 43 = 3950018810113751885640651 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_44 : alphaPart 331 44 = 4050717670496770396311672 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_45 : alphaPart 331 45 = 5020703034165221516819743 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_46 : alphaPart 331 46 = 2757581446382511724804930 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_47 : alphaPart 331 47 = 5154269329155031347897330 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_48 : alphaPart 331 48 = 5033628953656379085236374 := by
  rw [alpha_special_eq_331]
  decide +kernel
theorem alpha_part_331_49 : alphaPart 331 49 = 6235870908075608392993253 := by
  rw [alpha_special_eq_331]
  decide +kernel

def alphaValues331 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3641401766023496841433595 else (if b < 2 then 4686884034405873528173069 else 4204542789467552699696029)) else (if b < 4 then 3444943215768404866725372 else (if b < 5 then 6139650008030049596320756 else 5094374713652790925173043))) else (if b < 9 then (if b < 7 then 4819109055886013083701395 else (if b < 8 then 5135239686525973938765334 else 6179665790397379230932315)) else (if b < 10 then 4392595999751131460721345 else (if b < 11 then 3659921451360795837489695 else 4366133607851208633657225)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4120703468949862173366860 else (if b < 14 then 4383398303314274895646396 else 5004115389570742245511647)) else (if b < 16 then 4621767267286833932681642 else (if b < 17 then 4806035251196874100521735 else 5644525050880525926709304))) else (if b < 21 then (if b < 19 then 4229097494017536788110528 else (if b < 20 then 5342857467509549042938948 else 4748224091593266185445868)) else (if b < 23 then (if b < 22 then 5210549805888743824848604 else 6624795613535700034716767) else (if b < 24 then 4191990062304904821126076 else 4563044436837749980054309))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4788128459213725831582355 else (if b < 27 then 4204207961075015787337298 else 4063067877439820659104690)) else (if b < 29 then 5554852216024985590734258 else (if b < 30 then 3892152853850769372910655 else 3970568773690732122131349))) else (if b < 34 then (if b < 32 then 4225952591746274097242830 else (if b < 33 then 5928771274768163658981255 else 5324699980546985606296348)) else (if b < 35 then 4677050071204703586475310 else (if b < 36 then 5231148825387249126811628 else 4903677937599145101198655)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3951334650367881036329395 else (if b < 39 then 5067879358274323507403035 else 5658067502710925540795085)) else (if b < 41 then 3747361322899538219840003 else (if b < 42 then 2875474947400018910167133 else 4313636737356342641103043))) else (if b < 46 then (if b < 44 then 3950018810113751885640651 else (if b < 45 then 4050717670496770396311672 else 5020703034165221516819743)) else (if b < 48 then (if b < 47 then 2757581446382511724804930 else 5154269329155031347897330) else (if b < 49 then 5033628953656379085236374 else 6235870908075608392993253))))))

theorem alpha_row_331 : alphaRow 331 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 331 380000000000000000000000000 alphaValues331
  · intro b
    fin_cases b
    · exact alpha_part_331_0
    · exact alpha_part_331_1
    · exact alpha_part_331_2
    · exact alpha_part_331_3
    · exact alpha_part_331_4
    · exact alpha_part_331_5
    · exact alpha_part_331_6
    · exact alpha_part_331_7
    · exact alpha_part_331_8
    · exact alpha_part_331_9
    · exact alpha_part_331_10
    · exact alpha_part_331_11
    · exact alpha_part_331_12
    · exact alpha_part_331_13
    · exact alpha_part_331_14
    · exact alpha_part_331_15
    · exact alpha_part_331_16
    · exact alpha_part_331_17
    · exact alpha_part_331_18
    · exact alpha_part_331_19
    · exact alpha_part_331_20
    · exact alpha_part_331_21
    · exact alpha_part_331_22
    · exact alpha_part_331_23
    · exact alpha_part_331_24
    · exact alpha_part_331_25
    · exact alpha_part_331_26
    · exact alpha_part_331_27
    · exact alpha_part_331_28
    · exact alpha_part_331_29
    · exact alpha_part_331_30
    · exact alpha_part_331_31
    · exact alpha_part_331_32
    · exact alpha_part_331_33
    · exact alpha_part_331_34
    · exact alpha_part_331_35
    · exact alpha_part_331_36
    · exact alpha_part_331_37
    · exact alpha_part_331_38
    · exact alpha_part_331_39
    · exact alpha_part_331_40
    · exact alpha_part_331_41
    · exact alpha_part_331_42
    · exact alpha_part_331_43
    · exact alpha_part_331_44
    · exact alpha_part_331_45
    · exact alpha_part_331_46
    · exact alpha_part_331_47
    · exact alpha_part_331_48
    · exact alpha_part_331_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
