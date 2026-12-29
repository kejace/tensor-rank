module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized731 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r7 col / rDen col % 65536) + 953059736774110392261640 * (r493 col / rDen col % 65536) + 1221608044155500042863402 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r17 col / rDen col % 65536) + 1182875791893788262636856 * (r503 col / rDen col % 65536) + 1144333936191800482048782 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r27 col / rDen col % 65536) + 1349358219236126805268524 * (r513 col / rDen col % 65536) + 1356591761058719155256292 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r37 col / rDen col % 65536) + 1105957643766422638997364 * (r523 col / rDen col % 65536) + 1171423116167305982580592 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r47 col / rDen col % 65536) + 1388316412297080031937095 * (r533 col / rDen col % 65536) + 1340314435224106461820372 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r57 col / rDen col % 65536) + 1187328551139841208893906 * (r543 col / rDen col % 65536) + 1211060162451853371368866 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r67 col / rDen col % 65536) + 947008291089681366292771 * (r553 col / rDen col % 65536) + 1430999671155142521472279 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r77 col / rDen col % 65536) + 1196020531809320943063438 * (r563 col / rDen col % 65536) + 1186051069621093443171270 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r87 col / rDen col % 65536) + 990021162570377603034288 * (r573 col / rDen col % 65536) + 1179973207947522064107616 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r97 col / rDen col % 65536) + 1208502353084797630504378 * (r583 col / rDen col % 65536) + 1203259670503801868950246 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r107 col / rDen col % 65536) + 1216864522891335844381999 * (r593 col / rDen col % 65536) + 1211106324692618420901754 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r117 col / rDen col % 65536) + 1213626400589177705191614 * (r603 col / rDen col % 65536) + 1197806195154543761013944 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r127 col / rDen col % 65536) + 1212382637671837589955246 * (r613 col / rDen col % 65536) + 1207419243904785986261108 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r137 col / rDen col % 65536) + 1181125492719684277326215 * (r623 col / rDen col % 65536) + 1293136517867803301600704 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r147 col / rDen col % 65536) + 1198786962641424862838716 * (r633 col / rDen col % 65536) + 1472107086778043360074046 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r157 col / rDen col % 65536) + 1203247460215747024125498 * (r643 col / rDen col % 65536) + 1199791955489522394798964 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r167 col / rDen col % 65536) + 1267837499738675084413526 * (r653 col / rDen col % 65536) + 1164260254949896943814217 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r177 col / rDen col % 65536) + 1183255721861883810799028 * (r663 col / rDen col % 65536) + 1214312821402528892523724 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r187 col / rDen col % 65536) + 1267807807638466624709788 * (r673 col / rDen col % 65536) + 1119826744459638384985123 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r197 col / rDen col % 65536) + 1063067015173322357325376 * (r683 col / rDen col % 65536) + 1092500965824207118524244 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r207 col / rDen col % 65536) + 1203823801579762196811630 * (r693 col / rDen col % 65536) + 1208020998313911641439637 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r217 col / rDen col % 65536) + 1180294705140178482296960 * (r703 col / rDen col % 65536) + 1197928344100907681465952 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r227 col / rDen col % 65536) + 1393456807403429368012656 * (r713 col / rDen col % 65536) + 1001943376984105670241656 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r237 col / rDen col % 65536) + 1297390289953401985882300 * (r723 col / rDen col % 65536) + 831587614527965276509847 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r247 col / rDen col % 65536) + 1090661875876729882133041 * (r733 col / rDen col % 65536) + 1339863769293574799844840 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r257 col / rDen col % 65536) + 1175509609169277727910536 * (r743 col / rDen col % 65536) + 1250756859726308540242288 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r267 col / rDen col % 65536) + 1211704087795996512515984 * (r753 col / rDen col % 65536) + 1185623288990837014748110 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r277 col / rDen col % 65536) + 1211425488561399811594115 * (r763 col / rDen col % 65536) + 1146865351379211867630732 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r287 col / rDen col % 65536) + 1209336351869729879115433 * (r773 col / rDen col % 65536) + 1205924769818399968293160 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r297 col / rDen col % 65536) + 1195859047786046124445696 * (r783 col / rDen col % 65536) + 1216541722954249211450368 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r307 col / rDen col % 65536) + 1155769728620799920362736 * (r793 col / rDen col % 65536) + 1098099977933747902068616 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r317 col / rDen col % 65536) + 1228711953474287076240205 * (r803 col / rDen col % 65536) + 1208113512726603494956165 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r327 col / rDen col % 65536) + 1000495356100905056339707 * (r813 col / rDen col % 65536) + 1080270718916803010738854 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r337 col / rDen col % 65536) + 1114112720758353815668747 * (r823 col / rDen col % 65536) + 1206372510275367467495155 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r347 col / rDen col % 65536) + 1145297016580463894164768 * (r833 col / rDen col % 65536) + 1198272821029356539045552 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r357 col / rDen col % 65536) + 1211577758734829244695632 * (r843 col / rDen col % 65536) + 1267860354011299939620104 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r367 col / rDen col % 65536) + 1248263199159625834448366 * (r853 col / rDen col % 65536) + 1273259369462121840550566 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r377 col / rDen col % 65536) + 1238868149737211723889004 * (r863 col / rDen col % 65536) + 1332883972147436860221616 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r387 col / rDen col % 65536) + 1211296149597669026353936 * (r873 col / rDen col % 65536) + 1179300467604595038983512 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r397 col / rDen col % 65536) + 1204908505951760478707752 * (r883 col / rDen col % 65536) + 1200737405695025379600402 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r407 col / rDen col % 65536) + 1498603320608930936824864 * (r893 col / rDen col % 65536) + 885161767327222647373504 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r417 col / rDen col % 65536) + 1358749803618455368322147 * (r903 col / rDen col % 65536) + 1131082519762263066518031 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r427 col / rDen col % 65536) + 1224418530732280372915303 * (r913 col / rDen col % 65536) + 1225233342332110527838501 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r437 col / rDen col % 65536) + 1129809217477948079358342 * (r923 col / rDen col % 65536) + 1296266451966400375658822 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r447 col / rDen col % 65536) + 1394996468744493733427065 * (r933 col / rDen col % 65536) + 1447182421652942850453223 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r457 col / rDen col % 65536) + 1208279942390607137835598 * (r943 col / rDen col % 65536) + 1204662145987614906037114 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r467 col / rDen col % 65536) + 1208639413349744765707250 * (r953 col / rDen col % 65536) + 1172171512407590853112612 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r477 col / rDen col % 65536) + 1227882032101648543051620 * (r963 col / rDen col % 65536) + 1174541472299194811241555 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r487 col / rDen col % 65536) + 1268531133548479351017520 * (r973 col / rDen col % 65536) + 1142449708597290696036820 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 176983365350586001181594303 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_731 (col : Nat) : specialized731 col = jrNat 731 col := by
  rfl

def alphaSpecial731 (b : Nat) : Nat :=
  sumNat (fun j => (specialized731 (20*b+j) - if 731 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_731 (b : Nat) : alphaPart 731 b = alphaSpecial731 b := by
  unfold alphaPart alphaSpecial731
  simp only [specialized_correct_731]

theorem alpha_part_731_0 : alphaPart 731 0 = 8481813118371903525846829 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_1 : alphaPart 731 1 = 4457246238265110584419361 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_2 : alphaPart 731 2 = 8155794123522132037870912 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_3 : alphaPart 731 3 = 5164871491176040881626188 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_4 : alphaPart 731 4 = 5642783048562443347876273 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_5 : alphaPart 731 5 = 5442278631484346732781994 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_6 : alphaPart 731 6 = 5951521513240959907746473 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_7 : alphaPart 731 7 = 4866864283930773267802610 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_8 : alphaPart 731 8 = 6058666778080894844181336 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_9 : alphaPart 731 9 = 5340582252632585993979483 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_10 : alphaPart 731 10 = 8026031141445694955923370 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_11 : alphaPart 731 11 = 6249324219534352638678880 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_12 : alphaPart 731 12 = 5158677373280624553195160 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_13 : alphaPart 731 13 = 6972896508170365790044168 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_14 : alphaPart 731 14 = 5349901178913159895440888 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_15 : alphaPart 731 15 = 3724195586427414284905156 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_16 : alphaPart 731 16 = 6838905586754189151764734 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_17 : alphaPart 731 17 = 6819041095261213757362917 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_18 : alphaPart 731 18 = 7021767558554676974205835 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_19 : alphaPart 731 19 = 6354999345774548980064957 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_20 : alphaPart 731 20 = 5155383979972425435405876 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_21 : alphaPart 731 21 = 6472310273981919998480705 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_22 : alphaPart 731 22 = 6162322891613198443092616 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_23 : alphaPart 731 23 = 6197129060927539675705861 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_24 : alphaPart 731 24 = 6798270622241323730589815 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_25 : alphaPart 731 25 = 6019848372812942382671376 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_26 : alphaPart 731 26 = 4753137669514818217981187 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_27 : alphaPart 731 27 = 6448480206964313948857350 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_28 : alphaPart 731 28 = 7219777554067167070003123 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_29 : alphaPart 731 29 = 5505611644849448989849327 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_30 : alphaPart 731 30 = 4338726866123708260681759 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_31 : alphaPart 731 31 = 4890459067957857127343619 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_32 : alphaPart 731 32 = 4775605509345674892543142 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_33 : alphaPart 731 33 = 7280161689078072050178878 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_34 : alphaPart 731 34 = 6037792799429034808083718 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_35 : alphaPart 731 35 = 6911581399992391475106976 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_36 : alphaPart 731 36 = 5910672185699307850835666 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_37 : alphaPart 731 37 = 5538722339816060287140374 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_38 : alphaPart 731 38 = 4765576709311245403133358 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_39 : alphaPart 731 39 = 4683743398081249332988566 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_40 : alphaPart 731 40 = 6827186933380512258576500 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_41 : alphaPart 731 41 = 6561646127492147114739948 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_42 : alphaPart 731 42 = 5472933640805874588841597 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_43 : alphaPart 731 43 = 5434316201735567160311914 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_44 : alphaPart 731 44 = 6022254855047342142492608 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_45 : alphaPart 731 45 = 6914569789892530758199720 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_46 : alphaPart 731 46 = 7379874710707897047209886 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_47 : alphaPart 731 47 = 6700506959185190305450203 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_48 : alphaPart 731 48 = 7707404554598259327946346 := by
  rw [alpha_special_eq_731]
  decide +kernel
theorem alpha_part_731_49 : alphaPart 731 49 = 7301845745968621069550736 := by
  rw [alpha_special_eq_731]
  decide +kernel

def alphaValues731 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8481813118371903525846829 else (if b < 2 then 4457246238265110584419361 else 8155794123522132037870912)) else (if b < 4 then 5164871491176040881626188 else (if b < 5 then 5642783048562443347876273 else 5442278631484346732781994))) else (if b < 9 then (if b < 7 then 5951521513240959907746473 else (if b < 8 then 4866864283930773267802610 else 6058666778080894844181336)) else (if b < 10 then 5340582252632585993979483 else (if b < 11 then 8026031141445694955923370 else 6249324219534352638678880)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5158677373280624553195160 else (if b < 14 then 6972896508170365790044168 else 5349901178913159895440888)) else (if b < 16 then 3724195586427414284905156 else (if b < 17 then 6838905586754189151764734 else 6819041095261213757362917))) else (if b < 21 then (if b < 19 then 7021767558554676974205835 else (if b < 20 then 6354999345774548980064957 else 5155383979972425435405876)) else (if b < 23 then (if b < 22 then 6472310273981919998480705 else 6162322891613198443092616) else (if b < 24 then 6197129060927539675705861 else 6798270622241323730589815))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6019848372812942382671376 else (if b < 27 then 4753137669514818217981187 else 6448480206964313948857350)) else (if b < 29 then 7219777554067167070003123 else (if b < 30 then 5505611644849448989849327 else 4338726866123708260681759))) else (if b < 34 then (if b < 32 then 4890459067957857127343619 else (if b < 33 then 4775605509345674892543142 else 7280161689078072050178878)) else (if b < 35 then 6037792799429034808083718 else (if b < 36 then 6911581399992391475106976 else 5910672185699307850835666)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5538722339816060287140374 else (if b < 39 then 4765576709311245403133358 else 4683743398081249332988566)) else (if b < 41 then 6827186933380512258576500 else (if b < 42 then 6561646127492147114739948 else 5472933640805874588841597))) else (if b < 46 then (if b < 44 then 5434316201735567160311914 else (if b < 45 then 6022254855047342142492608 else 6914569789892530758199720)) else (if b < 48 then (if b < 47 then 7379874710707897047209886 else 6700506959185190305450203) else (if b < 49 then 7707404554598259327946346 else 7301845745968621069550736))))))

theorem alpha_row_731 : alphaRow 731 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 731 380000000000000000000000000 alphaValues731
  · intro b
    fin_cases b
    · exact alpha_part_731_0
    · exact alpha_part_731_1
    · exact alpha_part_731_2
    · exact alpha_part_731_3
    · exact alpha_part_731_4
    · exact alpha_part_731_5
    · exact alpha_part_731_6
    · exact alpha_part_731_7
    · exact alpha_part_731_8
    · exact alpha_part_731_9
    · exact alpha_part_731_10
    · exact alpha_part_731_11
    · exact alpha_part_731_12
    · exact alpha_part_731_13
    · exact alpha_part_731_14
    · exact alpha_part_731_15
    · exact alpha_part_731_16
    · exact alpha_part_731_17
    · exact alpha_part_731_18
    · exact alpha_part_731_19
    · exact alpha_part_731_20
    · exact alpha_part_731_21
    · exact alpha_part_731_22
    · exact alpha_part_731_23
    · exact alpha_part_731_24
    · exact alpha_part_731_25
    · exact alpha_part_731_26
    · exact alpha_part_731_27
    · exact alpha_part_731_28
    · exact alpha_part_731_29
    · exact alpha_part_731_30
    · exact alpha_part_731_31
    · exact alpha_part_731_32
    · exact alpha_part_731_33
    · exact alpha_part_731_34
    · exact alpha_part_731_35
    · exact alpha_part_731_36
    · exact alpha_part_731_37
    · exact alpha_part_731_38
    · exact alpha_part_731_39
    · exact alpha_part_731_40
    · exact alpha_part_731_41
    · exact alpha_part_731_42
    · exact alpha_part_731_43
    · exact alpha_part_731_44
    · exact alpha_part_731_45
    · exact alpha_part_731_46
    · exact alpha_part_731_47
    · exact alpha_part_731_48
    · exact alpha_part_731_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
