module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized391 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (825019031024625159584308 * (r3 col / rDen col % 65536) + 1379056963808228477446368 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r981 col / rDen col % 65536))) + (1168761101721596412348016 * (r13 col / rDen col % 65536) + 1227138793283543983785016 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r991 col / rDen col % 65536))) + (1247785878534684487318618 * (r23 col / rDen col % 65536) + 1141176401829431622428314 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1001 col / rDen col % 65536))) + (1109696271073231276037488 * (r33 col / rDen col % 65536) + 1281625854722828594056765 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1011 col / rDen col % 65536))) + (1152264656602261047379813 * (r43 col / rDen col % 65536) + 1187979794815987702426087 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1021 col / rDen col % 65536))) + (1213981750832438733617110 * (r53 col / rDen col % 65536) + 1183834615245016229158126 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1031 col / rDen col % 65536))) + (817744698559699014372821 * (r63 col / rDen col % 65536) + 977252898335850229983616 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1041 col / rDen col % 65536))) + (1122177716029483744125727 * (r73 col / rDen col % 65536) + 1157445460644638451893883 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1051 col / rDen col % 65536))) + (1496834920745200979501365 * (r83 col / rDen col % 65536) + 1375227529427116076539991 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1061 col / rDen col % 65536))) + (1198869564074789882160163 * (r93 col / rDen col % 65536) + 1230825976337912309835982 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1071 col / rDen col % 65536))) + (1113657046473770819464932 * (r103 col / rDen col % 65536) + 1114088695067385030309244 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1081 col / rDen col % 65536))) + (1204217058526101704623977 * (r113 col / rDen col % 65536) + 1149491573861756218198229 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1091 col / rDen col % 65536))) + (1293423082905804196886411 * (r123 col / rDen col % 65536) + 1130488916420882799162351 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1101 col / rDen col % 65536))) + (1256679575560240600592492 * (r133 col / rDen col % 65536) + 1181616567918478963343979 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1111 col / rDen col % 65536))) + (1212040748806236507529060 * (r143 col / rDen col % 65536) + 1210693865285888575162348 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1121 col / rDen col % 65536))) + (1234148040237221208234339 * (r153 col / rDen col % 65536) + 1174781806053820699153909 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1131 col / rDen col % 65536))) + (1197289671046859491807376 * (r163 col / rDen col % 65536) + 1115046102082882837985176 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1141 col / rDen col % 65536))) + (1270336996959641853930150 * (r173 col / rDen col % 65536) + 1298211941496249003715311 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1151 col / rDen col % 65536))) + (1205341018347910856961488 * (r183 col / rDen col % 65536) + 1185131363303202095785844 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1161 col / rDen col % 65536))) + (1404236736974650822022176 * (r193 col / rDen col % 65536) + 1205293575980329865977376 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1171 col / rDen col % 65536))) + (1175109378097896759434890 * (r203 col / rDen col % 65536) + 1320392099046795494652010 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1181 col / rDen col % 65536))) + (1212388952090150955899744 * (r213 col / rDen col % 65536) + 1240374719563327350581344 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1191 col / rDen col % 65536))) + (1149405762811250148746952 * (r223 col / rDen col % 65536) + 1201255969849628862634532 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1201 col / rDen col % 65536))) + (1237944458291197561981132 * (r233 col / rDen col % 65536) + 1205960077638527332968628 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1211 col / rDen col % 65536))) + (1196492238105525133083166 * (r243 col / rDen col % 65536) + 1269361879883250580363261 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1221 col / rDen col % 65536))) + (1365823964472137033259101 * (r253 col / rDen col % 65536) + 1133665822671949207762456 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1231 col / rDen col % 65536))) + (1226766086167092963905424 * (r263 col / rDen col % 65536) + 1227290355532663845288688 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1241 col / rDen col % 65536))) + (1204016490322650284089954 * (r273 col / rDen col % 65536) + 1206719841037939487030685 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1251 col / rDen col % 65536))) + (1211455160936415893819977 * (r283 col / rDen col % 65536) + 1211970729029357227412959 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1261 col / rDen col % 65536))) + (1213725281315220099658796 * (r293 col / rDen col % 65536) + 1273699186961187356816016 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1271 col / rDen col % 65536))) + (1273182591125865474343730 * (r303 col / rDen col % 65536) + 1201541977334189391448450 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1281 col / rDen col % 65536))) + (1203493609150525851697717 * (r313 col / rDen col % 65536) + 1222511250123487509737228 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1291 col / rDen col % 65536))) + (1275918059789106747688588 * (r323 col / rDen col % 65536) + 1190207361888254353036306 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1301 col / rDen col % 65536))) + (1129499079109420597644441 * (r333 col / rDen col % 65536) + 1268041530245208091007835 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1311 col / rDen col % 65536))) + (1166402092258143300524806 * (r343 col / rDen col % 65536) + 1085662393506364871777398 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1321 col / rDen col % 65536))) + (1218003224587743010459726 * (r353 col / rDen col % 65536) + 1206714544471097003504350 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1331 col / rDen col % 65536))) + (1138170018567387722894144 * (r363 col / rDen col % 65536) + 1172598835345821263165612 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1341 col / rDen col % 65536))) + (1199248931425765876932883 * (r373 col / rDen col % 65536) + 1191170494758663450495661 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1351 col / rDen col % 65536))) + (1207966201505346864803296 * (r383 col / rDen col % 65536) + 1206080732837410710729166 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1361 col / rDen col % 65536))) + (1215544266373389382448140 * (r393 col / rDen col % 65536) + 1216115597205729144420904 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1371 col / rDen col % 65536))) + (876823384894700959133260 * (r403 col / rDen col % 65536) + 1375120680470479090248901 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1381 col / rDen col % 65536))) + (1213372870942795650132727 * (r413 col / rDen col % 65536) + 1233068012650314401516105 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1391 col / rDen col % 65536))) + (1210262451832425047126947 * (r423 col / rDen col % 65536) + 1218982233036449934460191 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1401 col / rDen col % 65536))) + (1249394475795497055604108 * (r433 col / rDen col % 65536) + 1254719603213556732738872 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1411 col / rDen col % 65536))) + (1276572391097783275480379 * (r443 col / rDen col % 65536) + 1169693975391016613455333 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1421 col / rDen col % 65536))) + (1181383681504668236583517 * (r453 col / rDen col % 65536) + 1199408032600036252582117 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1431 col / rDen col % 65536))) + (1209135078577759181128890 * (r463 col / rDen col % 65536) + 1206995028006961659205829 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1441 col / rDen col % 65536))) + (1275041268858618904413948 * (r473 col / rDen col % 65536) + 1230024983053903694532832 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1451 col / rDen col % 65536))) + (1178220637879979087237568 * (r483 col / rDen col % 65536) + 1307874458565623613496584 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177210078474210721621881241 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_391 (col : Nat) : specialized391 col = jrNat 391 col := by
  rfl

def alphaSpecial391 (b : Nat) : Nat :=
  sumNat (fun j => (specialized391 (20*b+j) - if 391 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_391 (b : Nat) : alphaPart 391 b = alphaSpecial391 b := by
  unfold alphaPart alphaSpecial391
  simp only [specialized_correct_391]

theorem alpha_part_391_0 : alphaPart 391 0 = 5107269725551871586357633 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_1 : alphaPart 391 1 = 5605582216314397237061335 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_2 : alphaPart 391 2 = 3588898254745558771031429 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_3 : alphaPart 391 3 = 4147885634866819581492632 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_4 : alphaPart 391 4 = 4728437951596248477497306 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_5 : alphaPart 391 5 = 7301186822782682241803534 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_6 : alphaPart 391 6 = 6376076942676102458606289 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_7 : alphaPart 391 7 = 4704993447649260415507190 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_8 : alphaPart 391 8 = 5082719600241003785007332 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_9 : alphaPart 391 9 = 6066298176532843123010053 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_10 : alphaPart 391 10 = 5063818251407070168260965 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_11 : alphaPart 391 11 = 5987965535355309018856595 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_12 : alphaPart 391 12 = 6151009393265739980737215 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_13 : alphaPart 391 13 = 5448419992424931900991580 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_14 : alphaPart 391 14 = 6061296028462816548845033 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_15 : alphaPart 391 15 = 5221326099142107698488937 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_16 : alphaPart 391 16 = 4499292194670653690276180 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_17 : alphaPart 391 17 = 4864497912852734227226276 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_18 : alphaPart 391 18 = 6196665015805948213027830 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_19 : alphaPart 391 19 = 5556576651598927010330952 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_20 : alphaPart 391 20 = 7149903650929556741928306 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_21 : alphaPart 391 21 = 5314730971951299431063403 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_22 : alphaPart 391 22 = 7066002374768413842056897 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_23 : alphaPart 391 23 = 5560840912103793984422025 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_24 : alphaPart 391 24 = 5108335056447437887609182 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_25 : alphaPart 391 25 = 5419575976352681744431350 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_26 : alphaPart 391 26 = 5514123720012959082787678 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_27 : alphaPart 391 27 = 4022514916603698101656644 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_28 : alphaPart 391 28 = 6145063815568623490877060 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_29 : alphaPart 391 29 = 4584143885554170317797134 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_30 : alphaPart 391 30 = 5045862157877062099749684 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_31 : alphaPart 391 31 = 3985888510654340797222266 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_32 : alphaPart 391 32 = 5619925605275856586796252 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_33 : alphaPart 391 33 = 5277332006546544056021534 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_34 : alphaPart 391 34 = 4849238762304653772544945 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_35 : alphaPart 391 35 = 4738105933725911824314086 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_36 : alphaPart 391 36 = 4885903612999926969817197 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_37 : alphaPart 391 37 = 5583682218603451010244139 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_38 : alphaPart 391 38 = 5886050925906540067990964 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_39 : alphaPart 391 39 = 6215975325542352409273568 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_40 : alphaPart 391 40 = 4434968178223414554625958 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_41 : alphaPart 391 41 = 5220098903422690256961894 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_42 : alphaPart 391 42 = 4957998985222303853053916 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_43 : alphaPart 391 43 = 4030294031641270025586384 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_44 : alphaPart 391 44 = 4083325637817137905772377 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_45 : alphaPart 391 45 = 6985119260143008061296591 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_46 : alphaPart 391 46 = 5915229207384744345065087 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_47 : alphaPart 391 47 = 5690334445260900638439793 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_48 : alphaPart 391 48 = 4717655620379022120423466 := by
  rw [alpha_special_eq_391]
  decide +kernel
theorem alpha_part_391_49 : alphaPart 391 49 = 5868645013221641983100289 := by
  rw [alpha_special_eq_391]
  decide +kernel

def alphaValues391 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5107269725551871586357633 else (if b < 2 then 5605582216314397237061335 else 3588898254745558771031429)) else (if b < 4 then 4147885634866819581492632 else (if b < 5 then 4728437951596248477497306 else 7301186822782682241803534))) else (if b < 9 then (if b < 7 then 6376076942676102458606289 else (if b < 8 then 4704993447649260415507190 else 5082719600241003785007332)) else (if b < 10 then 6066298176532843123010053 else (if b < 11 then 5063818251407070168260965 else 5987965535355309018856595)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6151009393265739980737215 else (if b < 14 then 5448419992424931900991580 else 6061296028462816548845033)) else (if b < 16 then 5221326099142107698488937 else (if b < 17 then 4499292194670653690276180 else 4864497912852734227226276))) else (if b < 21 then (if b < 19 then 6196665015805948213027830 else (if b < 20 then 5556576651598927010330952 else 7149903650929556741928306)) else (if b < 23 then (if b < 22 then 5314730971951299431063403 else 7066002374768413842056897) else (if b < 24 then 5560840912103793984422025 else 5108335056447437887609182))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5419575976352681744431350 else (if b < 27 then 5514123720012959082787678 else 4022514916603698101656644)) else (if b < 29 then 6145063815568623490877060 else (if b < 30 then 4584143885554170317797134 else 5045862157877062099749684))) else (if b < 34 then (if b < 32 then 3985888510654340797222266 else (if b < 33 then 5619925605275856586796252 else 5277332006546544056021534)) else (if b < 35 then 4849238762304653772544945 else (if b < 36 then 4738105933725911824314086 else 4885903612999926969817197)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5583682218603451010244139 else (if b < 39 then 5886050925906540067990964 else 6215975325542352409273568)) else (if b < 41 then 4434968178223414554625958 else (if b < 42 then 5220098903422690256961894 else 4957998985222303853053916))) else (if b < 46 then (if b < 44 then 4030294031641270025586384 else (if b < 45 then 4083325637817137905772377 else 6985119260143008061296591)) else (if b < 48 then (if b < 47 then 5915229207384744345065087 else 5690334445260900638439793) else (if b < 49 then 4717655620379022120423466 else 5868645013221641983100289))))))

theorem alpha_row_391 : alphaRow 391 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 391 380000000000000000000000000 alphaValues391
  · intro b
    fin_cases b
    · exact alpha_part_391_0
    · exact alpha_part_391_1
    · exact alpha_part_391_2
    · exact alpha_part_391_3
    · exact alpha_part_391_4
    · exact alpha_part_391_5
    · exact alpha_part_391_6
    · exact alpha_part_391_7
    · exact alpha_part_391_8
    · exact alpha_part_391_9
    · exact alpha_part_391_10
    · exact alpha_part_391_11
    · exact alpha_part_391_12
    · exact alpha_part_391_13
    · exact alpha_part_391_14
    · exact alpha_part_391_15
    · exact alpha_part_391_16
    · exact alpha_part_391_17
    · exact alpha_part_391_18
    · exact alpha_part_391_19
    · exact alpha_part_391_20
    · exact alpha_part_391_21
    · exact alpha_part_391_22
    · exact alpha_part_391_23
    · exact alpha_part_391_24
    · exact alpha_part_391_25
    · exact alpha_part_391_26
    · exact alpha_part_391_27
    · exact alpha_part_391_28
    · exact alpha_part_391_29
    · exact alpha_part_391_30
    · exact alpha_part_391_31
    · exact alpha_part_391_32
    · exact alpha_part_391_33
    · exact alpha_part_391_34
    · exact alpha_part_391_35
    · exact alpha_part_391_36
    · exact alpha_part_391_37
    · exact alpha_part_391_38
    · exact alpha_part_391_39
    · exact alpha_part_391_40
    · exact alpha_part_391_41
    · exact alpha_part_391_42
    · exact alpha_part_391_43
    · exact alpha_part_391_44
    · exact alpha_part_391_45
    · exact alpha_part_391_46
    · exact alpha_part_391_47
    · exact alpha_part_391_48
    · exact alpha_part_391_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
