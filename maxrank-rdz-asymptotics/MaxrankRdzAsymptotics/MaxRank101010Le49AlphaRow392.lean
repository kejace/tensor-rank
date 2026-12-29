module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized392 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1330185228393699319236103 * (r3 col / rDen col % 65536) + 1155188812161357643134888 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r982 col / rDen col % 65536))) + (1118337416178432637409436 * (r13 col / rDen col % 65536) + 1250003767949445667308686 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r992 col / rDen col % 65536))) + (1183021233855764728590694 * (r23 col / rDen col % 65536) + 1254088401759455425437478 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1002 col / rDen col % 65536))) + (1218830238878551455113248 * (r33 col / rDen col % 65536) + 1201669396111774319417110 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1012 col / rDen col % 65536))) + (1174742199539690488809610 * (r43 col / rDen col % 65536) + 1196289104875104472734478 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1022 col / rDen col % 65536))) + (1233357880898615365511700 * (r53 col / rDen col % 65536) + 1087676179056228584283876 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1032 col / rDen col % 65536))) + (1341953241872044129483802 * (r63 col / rDen col % 65536) + 1287709916969453611080448 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1042 col / rDen col % 65536))) + (1020215841460793885360320 * (r73 col / rDen col % 65536) + 1096936542442210383387584 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1052 col / rDen col % 65536))) + (1092107235774128626907998 * (r83 col / rDen col % 65536) + 1141449209273860367325546 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1062 col / rDen col % 65536))) + (1062766257056549645007679 * (r93 col / rDen col % 65536) + 1527226932185561392525990 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1072 col / rDen col % 65536))) + (1089423832478559766395232 * (r103 col / rDen col % 65536) + 1089965278148329447690144 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1082 col / rDen col % 65536))) + (1194561541729808604149599 * (r113 col / rDen col % 65536) + 1027619100964360278125395 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1092 col / rDen col % 65536))) + (1164005091308243330884203 * (r123 col / rDen col % 65536) + 1250624718257285698047311 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1102 col / rDen col % 65536))) + (1130217493446809904659120 * (r133 col / rDen col % 65536) + 1253937263161557100110828 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1112 col / rDen col % 65536))) + (1325333545249425716290724 * (r143 col / rDen col % 65536) + 1274999287982477342393260 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1122 col / rDen col % 65536))) + (1182895464464144654162657 * (r153 col / rDen col % 65536) + 1244163827106114915222247 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1132 col / rDen col % 65536))) + (1212841973828512295953112 * (r163 col / rDen col % 65536) + 1240521106428724318173796 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1142 col / rDen col % 65536))) + (1181094136176803091008712 * (r173 col / rDen col % 65536) + 1168461148734936131771316 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1152 col / rDen col % 65536))) + (1204813113328499759446436 * (r183 col / rDen col % 65536) + 1181627343976501873454441 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1162 col / rDen col % 65536))) + (1102251605700699769338376 * (r193 col / rDen col % 65536) + 1210909665370258520366216 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1172 col / rDen col % 65536))) + (1323105019040324722808614 * (r203 col / rDen col % 65536) + 832566570158170992643654 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1182 col / rDen col % 65536))) + (1207787709699353638234445 * (r213 col / rDen col % 65536) + 1198590579738849091982245 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1192 col / rDen col % 65536))) + (1173824962414770810935256 * (r223 col / rDen col % 65536) + 1204402666986684113114156 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1202 col / rDen col % 65536))) + (1321451193525518754459682 * (r233 col / rDen col % 65536) + 1197425582525507919976478 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1212 col / rDen col % 65536))) + (1220143051618773332861398 * (r243 col / rDen col % 65536) + 1154402084120300460001489 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1222 col / rDen col % 65536))) + (1479831349350120318549331 * (r253 col / rDen col % 65536) + 1078979418029291748346984 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1232 col / rDen col % 65536))) + (1318342720481193419060021 * (r263 col / rDen col % 65536) + 1321558139322125677643731 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1242 col / rDen col % 65536))) + (1169124639790943282285074 * (r273 col / rDen col % 65536) + 1191041390847245842193045 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1252 col / rDen col % 65536))) + (1124620598126666525601253 * (r283 col / rDen col % 65536) + 1107436249817027541237667 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1262 col / rDen col % 65536))) + (1175634841335260865814839 * (r293 col / rDen col % 65536) + 759631940438488661098292 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1272 col / rDen col % 65536))) + (1086886485067818824022616 * (r303 col / rDen col % 65536) + 1222949543139952867681816 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1282 col / rDen col % 65536))) + (1246769460311215935560137 * (r313 col / rDen col % 65536) + 1114282551596377397393468 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1292 col / rDen col % 65536))) + (1279687951183307626261228 * (r323 col / rDen col % 65536) + 1189154007760797401119906 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1302 col / rDen col % 65536))) + (1241432222724207147000676 * (r333 col / rDen col % 65536) + 1184731963645671887392876 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1312 col / rDen col % 65536))) + (1177210114924069346818656 * (r343 col / rDen col % 65536) + 1116991582786726104949088 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1322 col / rDen col % 65536))) + (1386991024449191121895926 * (r353 col / rDen col % 65536) + 1165548757277444234990406 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1332 col / rDen col % 65536))) + (1131337277409891253216320 * (r363 col / rDen col % 65536) + 1169090813715545512631964 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1342 col / rDen col % 65536))) + (1185392692657630433248437 * (r373 col / rDen col % 65536) + 1165746823862764603304331 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1352 col / rDen col % 65536))) + (1212941289696944496190576 * (r383 col / rDen col % 65536) + 1220830931372113450484351 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1362 col / rDen col % 65536))) + (1196950114960055062195789 * (r393 col / rDen col % 65536) + 1195916324169323571116502 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1372 col / rDen col % 65536))) + (1401371321702048412129868 * (r403 col / rDen col % 65536) + 1112619830564216446364101 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1382 col / rDen col % 65536))) + (1218432159929922607032412 * (r413 col / rDen col % 65536) + 1260533927103992365485220 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1392 col / rDen col % 65536))) + (1207734652055778651865987 * (r423 col / rDen col % 65536) + 1199963837951329738033791 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1402 col / rDen col % 65536))) + (1201912086372161400707272 * (r433 col / rDen col % 65536) + 1200989174006959637123664 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1412 col / rDen col % 65536))) + (1285250297997876307035354 * (r443 col / rDen col % 65536) + 1164661195691660466672358 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1422 col / rDen col % 65536))) + (1051152203844838462558811 * (r453 col / rDen col % 65536) + 1154403702797707263729811 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1432 col / rDen col % 65536))) + (1247797605038608849170176 * (r463 col / rDen col % 65536) + 850263442868338987234176 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1442 col / rDen col % 65536))) + (1234273411623369622738364 * (r473 col / rDen col % 65536) + 1217014897019379335845600 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1452 col / rDen col % 65536))) + (1229011367294073138227440 * (r483 col / rDen col % 65536) + 1144199363258127380851762 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 175757528411180019204645981 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_392 (col : Nat) : specialized392 col = jrNat 392 col := by
  rfl

def alphaSpecial392 (b : Nat) : Nat :=
  sumNat (fun j => (specialized392 (20*b+j) - if 392 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_392 (b : Nat) : alphaPart 392 b = alphaSpecial392 b := by
  unfold alphaPart alphaSpecial392
  simp only [specialized_correct_392]

theorem alpha_part_392_0 : alphaPart 392 0 = 5057033548565810907343581 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_1 : alphaPart 392 1 = 6720081932085784337278806 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_2 : alphaPart 392 2 = 5860100824992695905713339 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_3 : alphaPart 392 3 = 6537522072759187339317681 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_4 : alphaPart 392 4 = 7083962395064215115561269 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_5 : alphaPart 392 5 = 4732980356830120094550402 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_6 : alphaPart 392 6 = 7749709017757110202397230 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_7 : alphaPart 392 7 = 6331079570046772758484021 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_8 : alphaPart 392 8 = 4968246085018215045695561 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_9 : alphaPart 392 9 = 6098633082167740057904984 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_10 : alphaPart 392 10 = 6154061660684429596142906 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_11 : alphaPart 392 11 = 4762835212296852287634097 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_12 : alphaPart 392 12 = 6782764809183983042189267 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_13 : alphaPart 392 13 = 5261954453214006367689640 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_14 : alphaPart 392 14 = 4316270791378864725888716 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_15 : alphaPart 392 15 = 5761480835097840890914363 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_16 : alphaPart 392 16 = 6135859793278704063394901 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_17 : alphaPart 392 17 = 4417673366022434723593713 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_18 : alphaPart 392 18 = 3990577633981257042910806 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_19 : alphaPart 392 19 = 5175425583947836702009349 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_20 : alphaPart 392 20 = 6784673289438866667082511 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_21 : alphaPart 392 21 = 6410283011827010176110835 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_22 : alphaPart 392 22 = 6378930314834893301850904 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_23 : alphaPart 392 23 = 5514650033831099274783973 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_24 : alphaPart 392 24 = 5847878734685072345518612 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_25 : alphaPart 392 25 = 6107315839730398326482569 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_26 : alphaPart 392 26 = 5620874188502798657135385 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_27 : alphaPart 392 27 = 5388202905387865863857864 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_28 : alphaPart 392 28 = 7127985240312330954281087 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_29 : alphaPart 392 29 = 7670499769796194946165317 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_30 : alphaPart 392 30 = 5697312806517978148147021 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_31 : alphaPart 392 31 = 4139645888983635723191466 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_32 : alphaPart 392 32 = 5484790890229510303052994 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_33 : alphaPart 392 33 = 5418189197555473099591207 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_34 : alphaPart 392 34 = 6910369921341024396467632 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_35 : alphaPart 392 35 = 6722125191104268814531634 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_36 : alphaPart 392 36 = 6138897178667084754820754 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_37 : alphaPart 392 37 = 6210909009845037286856245 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_38 : alphaPart 392 38 = 6820976435525653992537493 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_39 : alphaPart 392 39 = 6597726926142579963167424 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_40 : alphaPart 392 40 = 4054871541955038683628046 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_41 : alphaPart 392 41 = 7446606084238840959444668 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_42 : alphaPart 392 42 = 6760699368775375135144668 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_43 : alphaPart 392 43 = 5405664737278949579495158 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_44 : alphaPart 392 44 = 5563516002296159963901333 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_45 : alphaPart 392 45 = 6362034549874248221862096 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_46 : alphaPart 392 46 = 6337839819188880227062812 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_47 : alphaPart 392 47 = 7485016098030430761532325 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_48 : alphaPart 392 48 = 4584818687707826205183633 := by
  rw [alpha_special_eq_392]
  decide +kernel
theorem alpha_part_392_49 : alphaPart 392 49 = 6970506725023442649153254 := by
  rw [alpha_special_eq_392]
  decide +kernel

def alphaValues392 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5057033548565810907343581 else (if b < 2 then 6720081932085784337278806 else 5860100824992695905713339)) else (if b < 4 then 6537522072759187339317681 else (if b < 5 then 7083962395064215115561269 else 4732980356830120094550402))) else (if b < 9 then (if b < 7 then 7749709017757110202397230 else (if b < 8 then 6331079570046772758484021 else 4968246085018215045695561)) else (if b < 10 then 6098633082167740057904984 else (if b < 11 then 6154061660684429596142906 else 4762835212296852287634097)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6782764809183983042189267 else (if b < 14 then 5261954453214006367689640 else 4316270791378864725888716)) else (if b < 16 then 5761480835097840890914363 else (if b < 17 then 6135859793278704063394901 else 4417673366022434723593713))) else (if b < 21 then (if b < 19 then 3990577633981257042910806 else (if b < 20 then 5175425583947836702009349 else 6784673289438866667082511)) else (if b < 23 then (if b < 22 then 6410283011827010176110835 else 6378930314834893301850904) else (if b < 24 then 5514650033831099274783973 else 5847878734685072345518612))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6107315839730398326482569 else (if b < 27 then 5620874188502798657135385 else 5388202905387865863857864)) else (if b < 29 then 7127985240312330954281087 else (if b < 30 then 7670499769796194946165317 else 5697312806517978148147021))) else (if b < 34 then (if b < 32 then 4139645888983635723191466 else (if b < 33 then 5484790890229510303052994 else 5418189197555473099591207)) else (if b < 35 then 6910369921341024396467632 else (if b < 36 then 6722125191104268814531634 else 6138897178667084754820754)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6210909009845037286856245 else (if b < 39 then 6820976435525653992537493 else 6597726926142579963167424)) else (if b < 41 then 4054871541955038683628046 else (if b < 42 then 7446606084238840959444668 else 6760699368775375135144668))) else (if b < 46 then (if b < 44 then 5405664737278949579495158 else (if b < 45 then 5563516002296159963901333 else 6362034549874248221862096)) else (if b < 48 then (if b < 47 then 6337839819188880227062812 else 7485016098030430761532325) else (if b < 49 then 4584818687707826205183633 else 6970506725023442649153254))))))

theorem alpha_row_392 : alphaRow 392 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 392 380000000000000000000000000 alphaValues392
  · intro b
    fin_cases b
    · exact alpha_part_392_0
    · exact alpha_part_392_1
    · exact alpha_part_392_2
    · exact alpha_part_392_3
    · exact alpha_part_392_4
    · exact alpha_part_392_5
    · exact alpha_part_392_6
    · exact alpha_part_392_7
    · exact alpha_part_392_8
    · exact alpha_part_392_9
    · exact alpha_part_392_10
    · exact alpha_part_392_11
    · exact alpha_part_392_12
    · exact alpha_part_392_13
    · exact alpha_part_392_14
    · exact alpha_part_392_15
    · exact alpha_part_392_16
    · exact alpha_part_392_17
    · exact alpha_part_392_18
    · exact alpha_part_392_19
    · exact alpha_part_392_20
    · exact alpha_part_392_21
    · exact alpha_part_392_22
    · exact alpha_part_392_23
    · exact alpha_part_392_24
    · exact alpha_part_392_25
    · exact alpha_part_392_26
    · exact alpha_part_392_27
    · exact alpha_part_392_28
    · exact alpha_part_392_29
    · exact alpha_part_392_30
    · exact alpha_part_392_31
    · exact alpha_part_392_32
    · exact alpha_part_392_33
    · exact alpha_part_392_34
    · exact alpha_part_392_35
    · exact alpha_part_392_36
    · exact alpha_part_392_37
    · exact alpha_part_392_38
    · exact alpha_part_392_39
    · exact alpha_part_392_40
    · exact alpha_part_392_41
    · exact alpha_part_392_42
    · exact alpha_part_392_43
    · exact alpha_part_392_44
    · exact alpha_part_392_45
    · exact alpha_part_392_46
    · exact alpha_part_392_47
    · exact alpha_part_392_48
    · exact alpha_part_392_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
