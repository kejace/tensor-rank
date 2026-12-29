module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized5 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1312144920889693514418026 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r985 col / rDen col % 65536))) + (1196455924013558113859680 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r995 col / rDen col % 65536))) + (1146683618582581307299534 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1005 col / rDen col % 65536))) + (1168615836021307629965314 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1015 col / rDen col % 65536))) + (1400748904378677666265309 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1025 col / rDen col % 65536))) + (1273097789584468121860352 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1035 col / rDen col % 65536))) + (1290377974099839829734118 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1045 col / rDen col % 65536))) + (1193898253980809596042228 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1055 col / rDen col % 65536))) + (1218761944758371980667788 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1065 col / rDen col % 65536))) + (1237499468624335642325515 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1075 col / rDen col % 65536))) + (1223740033273125138393511 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1085 col / rDen col % 65536))) + (1202535411011835699384576 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1095 col / rDen col % 65536))) + (1158987334020322641887021 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1105 col / rDen col % 65536))) + (911233663085135379869120 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1115 col / rDen col % 65536))) + (1228025057425737848782816 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1125 col / rDen col % 65536))) + (1363826955122187749995728 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1135 col / rDen col % 65536))) + (1127948356284214053105266 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1145 col / rDen col % 65536))) + (1135539395026693156801984 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1155 col / rDen col % 65536))) + (1270293108589962338783200 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1165 col / rDen col % 65536))) + (1218568819252306786628716 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1175 col / rDen col % 65536))) + (1219081607703803881434244 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1185 col / rDen col % 65536))) + (1073399520344760831572160 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1195 col / rDen col % 65536))) + (1189977413094423063642242 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1205 col / rDen col % 65536))) + (1234036146042351561423592 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1215 col / rDen col % 65536))) + (1181783579671577992960901 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1225 col / rDen col % 65536))) + (1248131021223461265026562 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1235 col / rDen col % 65536))) + (985813357012917864809610 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1245 col / rDen col % 65536))) + (1195679343727873020070226 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1255 col / rDen col % 65536))) + (1238493497521469159657506 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1265 col / rDen col % 65536))) + (1213070812201291639539120 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1275 col / rDen col % 65536))) + (1218745061006764759057516 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1285 col / rDen col % 65536))) + (1262483727060106513345954 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1295 col / rDen col % 65536))) + (1218459836744693173819008 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1305 col / rDen col % 65536))) + (1190170037274292263465124 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1315 col / rDen col % 65536))) + (1072222786219559141795776 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1325 col / rDen col % 65536))) + (1162595919671609198480304 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1335 col / rDen col % 65536))) + (1193738902570186683944800 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1345 col / rDen col % 65536))) + (1151552698086860686361097 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1355 col / rDen col % 65536))) + (1099291081357917915878887 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1365 col / rDen col % 65536))) + (1220605713578829703803008 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1375 col / rDen col % 65536))) + (1293417085825728073239616 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1385 col / rDen col % 65536))) + (1127026312902723561135088 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1395 col / rDen col % 65536))) + (1020288872644857172678965 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1405 col / rDen col % 65536))) + (1314730960326370165015043 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1415 col / rDen col % 65536))) + (1373904066352643365226074 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1425 col / rDen col % 65536))) + (1368862021313273045570554 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1435 col / rDen col % 65536))) + (1208339534899267611834347 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1445 col / rDen col % 65536))) + (1474643227910907155090440 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1455 col / rDen col % 65536))) + (1067162619154409878772376 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 175548195238535096582448947 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_5 (col : Nat) : specialized5 col = jrNat 5 col := by
  rfl

def alphaSpecial5 (b : Nat) : Nat :=
  sumNat (fun j => (specialized5 (20*b+j) - if 5 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_5 (b : Nat) : alphaPart 5 b = alphaSpecial5 b := by
  unfold alphaPart alphaSpecial5
  simp only [specialized_correct_5]

theorem alpha_part_5_0 : alphaPart 5 0 = 5066584012587730213346092 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_1 : alphaPart 5 1 = 5167339054859207944626795 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_2 : alphaPart 5 2 = 5478738745171417365278508 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_3 : alphaPart 5 3 = 6786682303921731142859785 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_4 : alphaPart 5 4 = 6300571096832672170582169 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_5 : alphaPart 5 5 = 5643092017480097512265378 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_6 : alphaPart 5 6 = 3859871208608146249223042 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_7 : alphaPart 5 7 = 5070027795227766808400452 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_8 : alphaPart 5 8 = 4401147992513513793812783 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_9 : alphaPart 5 9 = 7879163309484693291631964 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_10 : alphaPart 5 10 = 5346601061781264467904771 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_11 : alphaPart 5 11 = 5353682653707924388122849 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_12 : alphaPart 5 12 = 5341222259774982508091262 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_13 : alphaPart 5 13 = 5887597327462560100891358 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_14 : alphaPart 5 14 = 6322498623159556737866005 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_15 : alphaPart 5 15 = 5342469328568870834861160 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_16 : alphaPart 5 16 = 5960504423331647431526275 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_17 : alphaPart 5 17 = 5683148586729060561764360 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_18 : alphaPart 5 18 = 3724699966762846385390987 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_19 : alphaPart 5 19 = 5615632739195026344793513 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_20 : alphaPart 5 20 = 5863945622129471748910611 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_21 : alphaPart 5 21 = 6035570268571489277652012 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_22 : alphaPart 5 22 = 6729457861086071696675327 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_23 : alphaPart 5 23 = 6639367679873259103590732 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_24 : alphaPart 5 24 = 4384879295270056046851050 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_25 : alphaPart 5 25 = 4843545664780647984156955 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_26 : alphaPart 5 26 = 5221937224365437330223199 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_27 : alphaPart 5 27 = 5938832448740478323323632 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_28 : alphaPart 5 28 = 5286301170620887097831262 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_29 : alphaPart 5 29 = 5405381780760065930940532 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_30 : alphaPart 5 30 = 6601297884224593089144780 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_31 : alphaPart 5 31 = 4817187433815974332224514 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_32 : alphaPart 5 32 = 8506179272251208317151021 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_33 : alphaPart 5 33 = 4923631765844907184769012 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_34 : alphaPart 5 34 = 5907236406351526336287502 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_35 : alphaPart 5 35 = 4704976396373984136736655 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_36 : alphaPart 5 36 = 4432979931838761704743961 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_37 : alphaPart 5 37 = 5090485219868673847760571 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_38 : alphaPart 5 38 = 6309082548527781385359544 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_39 : alphaPart 5 39 = 4929664069307398851940659 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_40 : alphaPart 5 40 = 6371028336491729583614697 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_41 : alphaPart 5 41 = 5677971228760881491649486 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_42 : alphaPart 5 42 = 5508706735317522142434438 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_43 : alphaPart 5 43 = 6209171823225475208320887 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_44 : alphaPart 5 44 = 4416145613087439968525520 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_45 : alphaPart 5 45 = 6021233406100156110811654 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_46 : alphaPart 5 46 = 5898733343515711480007872 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_47 : alphaPart 5 47 = 5550085496759907560910165 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_48 : alphaPart 5 48 = 4652335150559418645266019 := by
  rw [alpha_special_eq_5]
  decide +kernel
theorem alpha_part_5_49 : alphaPart 5 49 = 4772229962333719770248265 := by
  rw [alpha_special_eq_5]
  decide +kernel

def alphaValues5 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5066584012587730213346092 else (if b < 2 then 5167339054859207944626795 else 5478738745171417365278508)) else (if b < 4 then 6786682303921731142859785 else (if b < 5 then 6300571096832672170582169 else 5643092017480097512265378))) else (if b < 9 then (if b < 7 then 3859871208608146249223042 else (if b < 8 then 5070027795227766808400452 else 4401147992513513793812783)) else (if b < 10 then 7879163309484693291631964 else (if b < 11 then 5346601061781264467904771 else 5353682653707924388122849)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5341222259774982508091262 else (if b < 14 then 5887597327462560100891358 else 6322498623159556737866005)) else (if b < 16 then 5342469328568870834861160 else (if b < 17 then 5960504423331647431526275 else 5683148586729060561764360))) else (if b < 21 then (if b < 19 then 3724699966762846385390987 else (if b < 20 then 5615632739195026344793513 else 5863945622129471748910611)) else (if b < 23 then (if b < 22 then 6035570268571489277652012 else 6729457861086071696675327) else (if b < 24 then 6639367679873259103590732 else 4384879295270056046851050))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4843545664780647984156955 else (if b < 27 then 5221937224365437330223199 else 5938832448740478323323632)) else (if b < 29 then 5286301170620887097831262 else (if b < 30 then 5405381780760065930940532 else 6601297884224593089144780))) else (if b < 34 then (if b < 32 then 4817187433815974332224514 else (if b < 33 then 8506179272251208317151021 else 4923631765844907184769012)) else (if b < 35 then 5907236406351526336287502 else (if b < 36 then 4704976396373984136736655 else 4432979931838761704743961)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5090485219868673847760571 else (if b < 39 then 6309082548527781385359544 else 4929664069307398851940659)) else (if b < 41 then 6371028336491729583614697 else (if b < 42 then 5677971228760881491649486 else 5508706735317522142434438))) else (if b < 46 then (if b < 44 then 6209171823225475208320887 else (if b < 45 then 4416145613087439968525520 else 6021233406100156110811654)) else (if b < 48 then (if b < 47 then 5898733343515711480007872 else 5550085496759907560910165) else (if b < 49 then 4652335150559418645266019 else 4772229962333719770248265))))))

theorem alpha_row_5 : alphaRow 5 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 5 380000000000000000000000000 alphaValues5
  · intro b
    fin_cases b
    · exact alpha_part_5_0
    · exact alpha_part_5_1
    · exact alpha_part_5_2
    · exact alpha_part_5_3
    · exact alpha_part_5_4
    · exact alpha_part_5_5
    · exact alpha_part_5_6
    · exact alpha_part_5_7
    · exact alpha_part_5_8
    · exact alpha_part_5_9
    · exact alpha_part_5_10
    · exact alpha_part_5_11
    · exact alpha_part_5_12
    · exact alpha_part_5_13
    · exact alpha_part_5_14
    · exact alpha_part_5_15
    · exact alpha_part_5_16
    · exact alpha_part_5_17
    · exact alpha_part_5_18
    · exact alpha_part_5_19
    · exact alpha_part_5_20
    · exact alpha_part_5_21
    · exact alpha_part_5_22
    · exact alpha_part_5_23
    · exact alpha_part_5_24
    · exact alpha_part_5_25
    · exact alpha_part_5_26
    · exact alpha_part_5_27
    · exact alpha_part_5_28
    · exact alpha_part_5_29
    · exact alpha_part_5_30
    · exact alpha_part_5_31
    · exact alpha_part_5_32
    · exact alpha_part_5_33
    · exact alpha_part_5_34
    · exact alpha_part_5_35
    · exact alpha_part_5_36
    · exact alpha_part_5_37
    · exact alpha_part_5_38
    · exact alpha_part_5_39
    · exact alpha_part_5_40
    · exact alpha_part_5_41
    · exact alpha_part_5_42
    · exact alpha_part_5_43
    · exact alpha_part_5_44
    · exact alpha_part_5_45
    · exact alpha_part_5_46
    · exact alpha_part_5_47
    · exact alpha_part_5_48
    · exact alpha_part_5_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
