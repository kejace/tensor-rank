module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized395 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r3 col / rDen col % 65536) + 1254711190634683869029936 * (r499 col / rDen col % 65536) + 1085589214794010314837592 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r13 col / rDen col % 65536) + 1212407716139569138941840 * (r509 col / rDen col % 65536) + 1186561822493751211856520 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r23 col / rDen col % 65536) + 1287795454470958242160660 * (r519 col / rDen col % 65536) + 1188595315111100946630340 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r33 col / rDen col % 65536) + 1243719725782952178692194 * (r529 col / rDen col % 65536) + 1183222019667319187775664 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r43 col / rDen col % 65536) + 1193568206404064308105239 * (r539 col / rDen col % 65536) + 1212068543670553810302963 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r53 col / rDen col % 65536) + 1304545846795956648334476 * (r549 col / rDen col % 65536) + 1186723258022421846216101 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r63 col / rDen col % 65536) + 1330802360483402603961088 * (r559 col / rDen col % 65536) + 1445897709537880630526848 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r73 col / rDen col % 65536) + 1227707671519125685913334 * (r569 col / rDen col % 65536) + 1409015031035310580918813 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r83 col / rDen col % 65536) + 1203325957995940894777541 * (r579 col / rDen col % 65536) + 1337906490634397942900011 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r93 col / rDen col % 65536) + 963228960279976648746838 * (r589 col / rDen col % 65536) + 1043898559449381771103498 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r103 col / rDen col % 65536) + 1181002093822508405226052 * (r599 col / rDen col % 65536) + 1352339150775751717904368 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r113 col / rDen col % 65536) + 1178503369159400750307776 * (r609 col / rDen col % 65536) + 1237466703150350307566733 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r123 col / rDen col % 65536) + 1151426889599586838369851 * (r619 col / rDen col % 65536) + 1189443026472684788526621 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r133 col / rDen col % 65536) + 1359271206459912373049664 * (r629 col / rDen col % 65536) + 1034150177325662541735588 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r143 col / rDen col % 65536) + 1196700952892516938062328 * (r639 col / rDen col % 65536) + 1248674258128909057184323 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r153 col / rDen col % 65536) + 1329503893286269477692118 * (r649 col / rDen col % 65536) + 1070601459470335275022687 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r163 col / rDen col % 65536) + 1349062620379217204100376 * (r659 col / rDen col % 65536) + 1218590581147924763945056 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r173 col / rDen col % 65536) + 1281994208085535452822196 * (r669 col / rDen col % 65536) + 1225506801768693352641866 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r183 col / rDen col % 65536) + 1169716553497010808573298 * (r679 col / rDen col % 65536) + 1211678220912634380845252 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r193 col / rDen col % 65536) + 1210523801377297889903046 * (r689 col / rDen col % 65536) + 1203597598904279552836996 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r203 col / rDen col % 65536) + 984013832756587759125418 * (r699 col / rDen col % 65536) + 1005745345497217962695785 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r213 col / rDen col % 65536) + 1168036239277723886394712 * (r709 col / rDen col % 65536) + 1212263813237279724185137 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r223 col / rDen col % 65536) + 1204656379200143425609428 * (r719 col / rDen col % 65536) + 1211709503873433546009480 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r233 col / rDen col % 65536) + 1215368359714636762732120 * (r729 col / rDen col % 65536) + 1201940026148591099201023 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r243 col / rDen col % 65536) + 1170705922724945589371161 * (r739 col / rDen col % 65536) + 1202473762456127709557302 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r253 col / rDen col % 65536) + 1252751558233721832378760 * (r749 col / rDen col % 65536) + 1012349455502082017807416 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r263 col / rDen col % 65536) + 836378033325527014081855 * (r759 col / rDen col % 65536) + 1436456736936330704776087 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r273 col / rDen col % 65536) + 1228815655344294839373126 * (r769 col / rDen col % 65536) + 1228390107783744934322554 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r283 col / rDen col % 65536) + 1163455681078387607795491 * (r779 col / rDen col % 65536) + 1294739511426087873403279 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r293 col / rDen col % 65536) + 1023287505626894762152328 * (r789 col / rDen col % 65536) + 1255526159109251878407084 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r303 col / rDen col % 65536) + 1213815808419108244521556 * (r799 col / rDen col % 65536) + 1188548854097588661460945 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r313 col / rDen col % 65536) + 1278503778675420765257908 * (r809 col / rDen col % 65536) + 1185831923027511868666684 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r323 col / rDen col % 65536) + 1201947471771647694686656 * (r819 col / rDen col % 65536) + 1203052367862987810246616 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r333 col / rDen col % 65536) + 1229528017821578281402658 * (r829 col / rDen col % 65536) + 1175164744882198892084891 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r343 col / rDen col % 65536) + 1391455199986907998590326 * (r839 col / rDen col % 65536) + 1256795259466811286796041 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r353 col / rDen col % 65536) + 1229468828813855148540308 * (r849 col / rDen col % 65536) + 1147677159308919425170601 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r363 col / rDen col % 65536) + 1199817244438900622293432 * (r859 col / rDen col % 65536) + 1232343901078404024747968 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r373 col / rDen col % 65536) + 1147001757906237840143291 * (r869 col / rDen col % 65536) + 1227989335787676485305031 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r383 col / rDen col % 65536) + 1267167730737190221089819 * (r879 col / rDen col % 65536) + 1232805320065162070088208 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r393 col / rDen col % 65536) + 1205631410191389159284000 * (r889 col / rDen col % 65536) + 1236152196716896730365918 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r403 col / rDen col % 65536) + 1089332758876495154553376 * (r899 col / rDen col % 65536) + 1031631232430345061737276 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r413 col / rDen col % 65536) + 1172873602881477266457052 * (r909 col / rDen col % 65536) + 1211121538220018805712807 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r423 col / rDen col % 65536) + 1188356288151476614728731 * (r919 col / rDen col % 65536) + 1209428296551786462818941 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r433 col / rDen col % 65536) + 1137953487018054651687284 * (r929 col / rDen col % 65536) + 1237645952702809353144424 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r443 col / rDen col % 65536) + 1169580589052511294443389 * (r939 col / rDen col % 65536) + 1195636958190037649521495 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r453 col / rDen col % 65536) + 1308750255651453151462195 * (r949 col / rDen col % 65536) + 1280466130080420900917185 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r463 col / rDen col % 65536) + 1218044753819202027734489 * (r959 col / rDen col % 65536) + 1165268483968154790128994 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r473 col / rDen col % 65536) + 1292841440813095124644624 * (r969 col / rDen col % 65536) + 1331158488294762272842888 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r483 col / rDen col % 65536) + 1094732537440641386935836 * (r979 col / rDen col % 65536) + 1139341212271195486407392 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177288690409495266553741370 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_395 (col : Nat) : specialized395 col = jrNat 395 col := by
  rfl

def alphaSpecial395 (b : Nat) : Nat :=
  sumNat (fun j => (specialized395 (20*b+j) - if 395 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_395 (b : Nat) : alphaPart 395 b = alphaSpecial395 b := by
  unfold alphaPart alphaSpecial395
  simp only [specialized_correct_395]

theorem alpha_part_395_0 : alphaPart 395 0 = 6690213952315875709405914 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_1 : alphaPart 395 1 = 4447700370552223095936248 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_2 : alphaPart 395 2 = 7567163524547177632140806 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_3 : alphaPart 395 3 = 6747374509049266067745387 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_4 : alphaPart 395 4 = 6947591729984580281290027 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_5 : alphaPart 395 5 = 6706280150844580604319493 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_6 : alphaPart 395 6 = 4986375742403780053346689 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_7 : alphaPart 395 7 = 5666273962710970299214599 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_8 : alphaPart 395 8 = 6081305552710674425456443 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_9 : alphaPart 395 9 = 5215667772659109477004794 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_10 : alphaPart 395 10 = 6629788449392969361331759 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_11 : alphaPart 395 11 = 5525908160402208501602568 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_12 : alphaPart 395 12 = 6132160504126953391432241 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_13 : alphaPart 395 13 = 4253049876021310041302909 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_14 : alphaPart 395 14 = 5334372615445908546682989 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_15 : alphaPart 395 15 = 7438552316121892102981820 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_16 : alphaPart 395 16 = 6329010883983364826487505 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_17 : alphaPart 395 17 = 4726069507033077896768835 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_18 : alphaPart 395 18 = 4264006277574611754194771 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_19 : alphaPart 395 19 = 5233326350965137445224898 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_20 : alphaPart 395 20 = 5307903778218755306573277 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_21 : alphaPart 395 21 = 5901621778537997913801762 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_22 : alphaPart 395 22 = 6879334101888209300375743 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_23 : alphaPart 395 23 = 5681674521334165081263853 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_24 : alphaPart 395 24 = 4016965475014880491735204 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_25 : alphaPart 395 25 = 5380185845739891647322056 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_26 : alphaPart 395 26 = 6862664134990869873467667 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_27 : alphaPart 395 27 = 5904165744739221883657559 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_28 : alphaPart 395 28 = 5604570360074845073182670 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_29 : alphaPart 395 29 = 5074791077006679339934357 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_30 : alphaPart 395 30 = 5497537235387745467437005 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_31 : alphaPart 395 31 = 4025466456641105431637746 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_32 : alphaPart 395 32 = 5379745138440681931379752 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_33 : alphaPart 395 33 = 3855984265955294573705191 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_34 : alphaPart 395 34 = 4481143396572495785413669 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_35 : alphaPart 395 35 = 4828364296687812036024503 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_36 : alphaPart 395 36 = 6147353452843406693684741 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_37 : alphaPart 395 37 = 7122799678267434169649015 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_38 : alphaPart 395 38 = 5828299291992810164247230 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_39 : alphaPart 395 39 = 5346015569652597156016047 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_40 : alphaPart 395 40 = 6407738033673545976751211 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_41 : alphaPart 395 41 = 7137400672265669524329940 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_42 : alphaPart 395 42 = 4357050450627713282492392 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_43 : alphaPart 395 43 = 5232447757694939796253726 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_44 : alphaPart 395 44 = 5574607158355415139460361 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_45 : alphaPart 395 45 = 4742139878306581692573974 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_46 : alphaPart 395 46 = 6359374096010256480307196 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_47 : alphaPart 395 47 = 5060551516063228818617449 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_48 : alphaPart 395 48 = 6514875099485610380019327 := by
  rw [alpha_special_eq_395]
  decide +kernel
theorem alpha_part_395_49 : alphaPart 395 49 = 4296271583028384865472166 := by
  rw [alpha_special_eq_395]
  decide +kernel

def alphaValues395 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6690213952315875709405914 else (if b < 2 then 4447700370552223095936248 else 7567163524547177632140806)) else (if b < 4 then 6747374509049266067745387 else (if b < 5 then 6947591729984580281290027 else 6706280150844580604319493))) else (if b < 9 then (if b < 7 then 4986375742403780053346689 else (if b < 8 then 5666273962710970299214599 else 6081305552710674425456443)) else (if b < 10 then 5215667772659109477004794 else (if b < 11 then 6629788449392969361331759 else 5525908160402208501602568)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6132160504126953391432241 else (if b < 14 then 4253049876021310041302909 else 5334372615445908546682989)) else (if b < 16 then 7438552316121892102981820 else (if b < 17 then 6329010883983364826487505 else 4726069507033077896768835))) else (if b < 21 then (if b < 19 then 4264006277574611754194771 else (if b < 20 then 5233326350965137445224898 else 5307903778218755306573277)) else (if b < 23 then (if b < 22 then 5901621778537997913801762 else 6879334101888209300375743) else (if b < 24 then 5681674521334165081263853 else 4016965475014880491735204))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5380185845739891647322056 else (if b < 27 then 6862664134990869873467667 else 5904165744739221883657559)) else (if b < 29 then 5604570360074845073182670 else (if b < 30 then 5074791077006679339934357 else 5497537235387745467437005))) else (if b < 34 then (if b < 32 then 4025466456641105431637746 else (if b < 33 then 5379745138440681931379752 else 3855984265955294573705191)) else (if b < 35 then 4481143396572495785413669 else (if b < 36 then 4828364296687812036024503 else 6147353452843406693684741)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7122799678267434169649015 else (if b < 39 then 5828299291992810164247230 else 5346015569652597156016047)) else (if b < 41 then 6407738033673545976751211 else (if b < 42 then 7137400672265669524329940 else 4357050450627713282492392))) else (if b < 46 then (if b < 44 then 5232447757694939796253726 else (if b < 45 then 5574607158355415139460361 else 4742139878306581692573974)) else (if b < 48 then (if b < 47 then 6359374096010256480307196 else 5060551516063228818617449) else (if b < 49 then 6514875099485610380019327 else 4296271583028384865472166))))))

theorem alpha_row_395 : alphaRow 395 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 395 380000000000000000000000000 alphaValues395
  · intro b
    fin_cases b
    · exact alpha_part_395_0
    · exact alpha_part_395_1
    · exact alpha_part_395_2
    · exact alpha_part_395_3
    · exact alpha_part_395_4
    · exact alpha_part_395_5
    · exact alpha_part_395_6
    · exact alpha_part_395_7
    · exact alpha_part_395_8
    · exact alpha_part_395_9
    · exact alpha_part_395_10
    · exact alpha_part_395_11
    · exact alpha_part_395_12
    · exact alpha_part_395_13
    · exact alpha_part_395_14
    · exact alpha_part_395_15
    · exact alpha_part_395_16
    · exact alpha_part_395_17
    · exact alpha_part_395_18
    · exact alpha_part_395_19
    · exact alpha_part_395_20
    · exact alpha_part_395_21
    · exact alpha_part_395_22
    · exact alpha_part_395_23
    · exact alpha_part_395_24
    · exact alpha_part_395_25
    · exact alpha_part_395_26
    · exact alpha_part_395_27
    · exact alpha_part_395_28
    · exact alpha_part_395_29
    · exact alpha_part_395_30
    · exact alpha_part_395_31
    · exact alpha_part_395_32
    · exact alpha_part_395_33
    · exact alpha_part_395_34
    · exact alpha_part_395_35
    · exact alpha_part_395_36
    · exact alpha_part_395_37
    · exact alpha_part_395_38
    · exact alpha_part_395_39
    · exact alpha_part_395_40
    · exact alpha_part_395_41
    · exact alpha_part_395_42
    · exact alpha_part_395_43
    · exact alpha_part_395_44
    · exact alpha_part_395_45
    · exact alpha_part_395_46
    · exact alpha_part_395_47
    · exact alpha_part_395_48
    · exact alpha_part_395_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
