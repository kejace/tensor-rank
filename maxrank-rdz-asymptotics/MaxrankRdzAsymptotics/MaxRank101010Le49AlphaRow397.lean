module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized397 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1334230849411595321830420 * (r3 col / rDen col % 65536) + 1153395965165147370665440 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r987 col / rDen col % 65536))) + (1187072162361575297300952 * (r13 col / rDen col % 65536) + 1218835514117634823910252 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r997 col / rDen col % 65536))) + (1187138667249106066172206 * (r23 col / rDen col % 65536) + 1246909984563998201764846 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1007 col / rDen col % 65536))) + (1213373519936641441812928 * (r33 col / rDen col % 65536) + 1205667234099386776032820 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1017 col / rDen col % 65536))) + (1232101682721467466500868 * (r43 col / rDen col % 65536) + 1217493278832855800774252 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1027 col / rDen col % 65536))) + (1220568698238340695145348 * (r53 col / rDen col % 65536) + 1151145396105484152544276 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1037 col / rDen col % 65536))) + (936140625805755903245901 * (r63 col / rDen col % 65536) + 1047371646036744882261376 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1047 col / rDen col % 65536))) + (1417784825175504113050111 * (r73 col / rDen col % 65536) + 1332872466699952944970971 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1057 col / rDen col % 65536))) + (1165177119091520434993621 * (r83 col / rDen col % 65536) + 1183655747670054332477751 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1067 col / rDen col % 65536))) + (1213692095684558368040599 * (r93 col / rDen col % 65536) + 1198545992600055173804950 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1077 col / rDen col % 65536))) + (1132825464382008891717724 * (r103 col / rDen col % 65536) + 1133170263734690116305220 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1087 col / rDen col % 65536))) + (1177345996766650466095505 * (r113 col / rDen col % 65536) + 810323529820837000610013 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1097 col / rDen col % 65536))) + (1167060585776449764072460 * (r123 col / rDen col % 65536) + 1247788371676617608429596 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1107 col / rDen col % 65536))) + (1252553931345548490892584 * (r133 col / rDen col % 65536) + 1183975926968605093278890 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1117 col / rDen col % 65536))) + (1070550022015393648384359 * (r143 col / rDen col % 65536) + 1130383189942154609216965 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1127 col / rDen col % 65536))) + (1242507626102996388471327 * (r153 col / rDen col % 65536) + 1163465204814193702152217 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1137 col / rDen col % 65536))) + (1219171500516258859651328 * (r163 col / rDen col % 65536) + 1291587331141700054214016 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1147 col / rDen col % 65536))) + (1196116207783255017038242 * (r173 col / rDen col % 65536) + 1190301839214338148619141 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1157 col / rDen col % 65536))) + (1194723505842523110227752 * (r183 col / rDen col % 65536) + 1114656623241319917458890 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1167 col / rDen col % 65536))) + (1409926896108113344926856 * (r193 col / rDen col % 65536) + 1205187754736079748710152 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1177 col / rDen col % 65536))) + (1168233915966794707272412 * (r203 col / rDen col % 65536) + 1343055104045458416651292 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1187 col / rDen col % 65536))) + (1219527633660161218820180 * (r213 col / rDen col % 65536) + 1305201486673079045324980 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1197 col / rDen col % 65536))) + (1217669955011719579796304 * (r223 col / rDen col % 65536) + 1210052602894457921845544 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1207 col / rDen col % 65536))) + (1060133436753425099884255 * (r233 col / rDen col % 65536) + 1224132591389626613453569 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1217 col / rDen col % 65536))) + (1226420403139481945109158 * (r243 col / rDen col % 65536) + 1123889685536265620571529 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1227 col / rDen col % 65536))) + (1162542463785484029892791 * (r253 col / rDen col % 65536) + 1231174720142184768832840 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1237 col / rDen col % 65536))) + (1270420144452170897958400 * (r263 col / rDen col % 65536) + 1272227269394725936056832 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1247 col / rDen col % 65536))) + (1268964461454678028737742 * (r273 col / rDen col % 65536) + 1235903834287445379715099 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1257 col / rDen col % 65536))) + (1218190663556639505222649 * (r283 col / rDen col % 65536) + 1220079162305873996348335 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1267 col / rDen col % 65536))) + (1191074948998997496226050 * (r293 col / rDen col % 65536) + 968011093761138273072344 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1277 col / rDen col % 65536))) + (1281430249711063175384202 * (r303 col / rDen col % 65536) + 1200594226478618228233882 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1287 col / rDen col % 65536))) + (1207377487937306362659394 * (r313 col / rDen col % 65536) + 1212798046684241667487672 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1297 col / rDen col % 65536))) + (1229506594354911824854276 * (r323 col / rDen col % 65536) + 1203175297450439913593926 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1307 col / rDen col % 65536))) + (1250049084343931663184306 * (r333 col / rDen col % 65536) + 1178318608460563018598454 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1317 col / rDen col % 65536))) + (1211344648439268220842761 * (r343 col / rDen col % 65536) + 1215937272905046329375025 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1327 col / rDen col % 65536))) + (1094871034967043561361776 * (r353 col / rDen col % 65536) + 1236709807553817259486704 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1337 col / rDen col % 65536))) + (1085763571243761432976320 * (r363 col / rDen col % 65536) + 1145692657204492670276964 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1347 col / rDen col % 65536))) + (1155174515092907427849493 * (r373 col / rDen col % 65536) + 1110301979534152343847211 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1357 col / rDen col % 65536))) + (1232578643545687644744976 * (r383 col / rDen col % 65536) + 1279051983303286275949401 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1367 col / rDen col % 65536))) + (1147388855218530832689997 * (r393 col / rDen col % 65536) + 1142076737984747858882518 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1377 col / rDen col % 65536))) + (1126284438724693258040880 * (r403 col / rDen col % 65536) + 1250282254744413647736276 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1387 col / rDen col % 65536))) + (1205299203635432137468351 * (r413 col / rDen col % 65536) + 1189237613525905147888001 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1397 col / rDen col % 65536))) + (1213544797648816893035380 * (r423 col / rDen col % 65536) + 1243677602550624838428036 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1407 col / rDen col % 65536))) + (1191151925194237065725194 * (r433 col / rDen col % 65536) + 1188813121254696463720580 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1417 col / rDen col % 65536))) + (1174925327433438123116317 * (r443 col / rDen col % 65536) + 1228644513164542836405955 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1427 col / rDen col % 65536))) + (1112858357854301140507611 * (r453 col / rDen col % 65536) + 1175727611239634970158611 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1437 col / rDen col % 65536))) + (1197628046575505169800994 * (r463 col / rDen col % 65536) + 1313168166240999369162137 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1447 col / rDen col % 65536))) + (1421225283313485118763174 * (r473 col / rDen col % 65536) + 1276676112985882142914480 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1457 col / rDen col % 65536))) + (1161012409847978174284656 * (r483 col / rDen col % 65536) + 1363328640769774115150946 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 176808507269272289822959559 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_397 (col : Nat) : specialized397 col = jrNat 397 col := by
  rfl

def alphaSpecial397 (b : Nat) : Nat :=
  sumNat (fun j => (specialized397 (20*b+j) - if 397 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_397 (b : Nat) : alphaPart 397 b = alphaSpecial397 b := by
  unfold alphaPart alphaSpecial397
  simp only [specialized_correct_397]

theorem alpha_part_397_0 : alphaPart 397 0 = 2658177486331177274107466 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_1 : alphaPart 397 1 = 4622158607416433746758663 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_2 : alphaPart 397 2 = 4925410712340851193130582 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_3 : alphaPart 397 3 = 4111430886034231058752420 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_4 : alphaPart 397 4 = 4765936696442373587284534 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_5 : alphaPart 397 5 = 5266024211518716594944411 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_6 : alphaPart 397 6 = 3737411981625308730758476 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_7 : alphaPart 397 7 = 5399849719702028952824113 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_8 : alphaPart 397 8 = 3263992350654829808246463 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_9 : alphaPart 397 9 = 5596897516473773228011172 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_10 : alphaPart 397 10 = 3853327979408037572344564 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_11 : alphaPart 397 11 = 4839208161043690449109650 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_12 : alphaPart 397 12 = 3799930056118817038329170 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_13 : alphaPart 397 13 = 5658377265720559483407757 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_14 : alphaPart 397 14 = 3882853682108887662760415 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_15 : alphaPart 397 15 = 4186349029824518130058029 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_16 : alphaPart 397 16 = 4207176042295845084066284 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_17 : alphaPart 397 17 = 5833630946686604911972325 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_18 : alphaPart 397 18 = 3957203395666334976348661 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_19 : alphaPart 397 19 = 4993214158300206855729479 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_20 : alphaPart 397 20 = 5113972551802996561364452 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_21 : alphaPart 397 21 = 4543045715767155902506072 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_22 : alphaPart 397 22 = 4408881551123907203305728 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_23 : alphaPart 397 23 = 4416349603799709512688406 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_24 : alphaPart 397 24 = 5841442065728724210785819 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_25 : alphaPart 397 25 = 3414979328550528657619892 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_26 : alphaPart 397 26 = 5441595935251507293002318 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_27 : alphaPart 397 27 = 5918190582505832895419007 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_28 : alphaPart 397 28 = 3359378373156612703081009 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_29 : alphaPart 397 29 = 4271222158050578524326996 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_30 : alphaPart 397 30 = 5821885057167423640906754 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_31 : alphaPart 397 31 = 4663872826314424123876600 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_32 : alphaPart 397 32 = 4939391159100251800668061 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_33 : alphaPart 397 33 = 6361841552929354802989297 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_34 : alphaPart 397 34 = 4014944157309178173696376 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_35 : alphaPart 397 35 = 3039291801632696781777729 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_36 : alphaPart 397 36 = 5635886860252444671656551 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_37 : alphaPart 397 37 = 6155292997063216834573519 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_38 : alphaPart 397 38 = 4073209465665205576270104 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_39 : alphaPart 397 39 = 4624198863814049038853340 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_40 : alphaPart 397 40 = 6493299977427980246227885 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_41 : alphaPart 397 41 = 5620324988416901462553504 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_42 : alphaPart 397 42 = 5897759328794864479992712 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_43 : alphaPart 397 43 = 5401370476543412510926908 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_44 : alphaPart 397 44 = 4330316939815196282217889 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_45 : alphaPart 397 45 = 6049159855207029549678688 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_46 : alphaPart 397 46 = 4721796579303140749046716 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_47 : alphaPart 397 47 = 4363819096072508379890074 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_48 : alphaPart 397 48 = 4416306998004525116406878 := by
  rw [alpha_special_eq_397]
  decide +kernel
theorem alpha_part_397_49 : alphaPart 397 49 = 4363621060884134361861631 := by
  rw [alpha_special_eq_397]
  decide +kernel

def alphaValues397 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 2658177486331177274107466 else (if b < 2 then 4622158607416433746758663 else 4925410712340851193130582)) else (if b < 4 then 4111430886034231058752420 else (if b < 5 then 4765936696442373587284534 else 5266024211518716594944411))) else (if b < 9 then (if b < 7 then 3737411981625308730758476 else (if b < 8 then 5399849719702028952824113 else 3263992350654829808246463)) else (if b < 10 then 5596897516473773228011172 else (if b < 11 then 3853327979408037572344564 else 4839208161043690449109650)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3799930056118817038329170 else (if b < 14 then 5658377265720559483407757 else 3882853682108887662760415)) else (if b < 16 then 4186349029824518130058029 else (if b < 17 then 4207176042295845084066284 else 5833630946686604911972325))) else (if b < 21 then (if b < 19 then 3957203395666334976348661 else (if b < 20 then 4993214158300206855729479 else 5113972551802996561364452)) else (if b < 23 then (if b < 22 then 4543045715767155902506072 else 4408881551123907203305728) else (if b < 24 then 4416349603799709512688406 else 5841442065728724210785819))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3414979328550528657619892 else (if b < 27 then 5441595935251507293002318 else 5918190582505832895419007)) else (if b < 29 then 3359378373156612703081009 else (if b < 30 then 4271222158050578524326996 else 5821885057167423640906754))) else (if b < 34 then (if b < 32 then 4663872826314424123876600 else (if b < 33 then 4939391159100251800668061 else 6361841552929354802989297)) else (if b < 35 then 4014944157309178173696376 else (if b < 36 then 3039291801632696781777729 else 5635886860252444671656551)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6155292997063216834573519 else (if b < 39 then 4073209465665205576270104 else 4624198863814049038853340)) else (if b < 41 then 6493299977427980246227885 else (if b < 42 then 5620324988416901462553504 else 5897759328794864479992712))) else (if b < 46 then (if b < 44 then 5401370476543412510926908 else (if b < 45 then 4330316939815196282217889 else 6049159855207029549678688)) else (if b < 48 then (if b < 47 then 4721796579303140749046716 else 4363819096072508379890074) else (if b < 49 then 4416306998004525116406878 else 4363621060884134361861631))))))

theorem alpha_row_397 : alphaRow 397 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 397 380000000000000000000000000 alphaValues397
  · intro b
    fin_cases b
    · exact alpha_part_397_0
    · exact alpha_part_397_1
    · exact alpha_part_397_2
    · exact alpha_part_397_3
    · exact alpha_part_397_4
    · exact alpha_part_397_5
    · exact alpha_part_397_6
    · exact alpha_part_397_7
    · exact alpha_part_397_8
    · exact alpha_part_397_9
    · exact alpha_part_397_10
    · exact alpha_part_397_11
    · exact alpha_part_397_12
    · exact alpha_part_397_13
    · exact alpha_part_397_14
    · exact alpha_part_397_15
    · exact alpha_part_397_16
    · exact alpha_part_397_17
    · exact alpha_part_397_18
    · exact alpha_part_397_19
    · exact alpha_part_397_20
    · exact alpha_part_397_21
    · exact alpha_part_397_22
    · exact alpha_part_397_23
    · exact alpha_part_397_24
    · exact alpha_part_397_25
    · exact alpha_part_397_26
    · exact alpha_part_397_27
    · exact alpha_part_397_28
    · exact alpha_part_397_29
    · exact alpha_part_397_30
    · exact alpha_part_397_31
    · exact alpha_part_397_32
    · exact alpha_part_397_33
    · exact alpha_part_397_34
    · exact alpha_part_397_35
    · exact alpha_part_397_36
    · exact alpha_part_397_37
    · exact alpha_part_397_38
    · exact alpha_part_397_39
    · exact alpha_part_397_40
    · exact alpha_part_397_41
    · exact alpha_part_397_42
    · exact alpha_part_397_43
    · exact alpha_part_397_44
    · exact alpha_part_397_45
    · exact alpha_part_397_46
    · exact alpha_part_397_47
    · exact alpha_part_397_48
    · exact alpha_part_397_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
