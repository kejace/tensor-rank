module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized754 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1235134671492958896433918 * (r7 col / rDen col % 65536) + 1103999362109200394924692 * (r495 col / rDen col % 65536) + 1178046281116016014651654 * (r984 col / rDen col % 65536))) + (909356863041088077909144 * (r17 col / rDen col % 65536) + 1297665300890805977993192 * (r505 col / rDen col % 65536) + 1138890010946744805804924 * (r994 col / rDen col % 65536))) + (1249339666096596393580141 * (r27 col / rDen col % 65536) + 1267143350851101633328684 * (r515 col / rDen col % 65536) + 1314644119395880649820956 * (r1004 col / rDen col % 65536))) + (1222144027362108608893000 * (r37 col / rDen col % 65536) + 1236142413804689054616112 * (r525 col / rDen col % 65536) + 1227272881666378044442712 * (r1014 col / rDen col % 65536))) + (1199529318284564493303356 * (r47 col / rDen col % 65536) + 1261132691608393685368035 * (r535 col / rDen col % 65536) + 1193588234422176431858196 * (r1024 col / rDen col % 65536))) + (1243984367113380168807901 * (r57 col / rDen col % 65536) + 1253020880916130524929941 * (r545 col / rDen col % 65536) + 1273831400483388236652801 * (r1034 col / rDen col % 65536))) + (1297275346391160977612699 * (r67 col / rDen col % 65536) + 1378763917556320524114079 * (r555 col / rDen col % 65536) + 1302238767288427960340437 * (r1044 col / rDen col % 65536))) + (1096158751928297662788968 * (r77 col / rDen col % 65536) + 1243034878897470846015344 * (r565 col / rDen col % 65536) + 1184255768405412883707302 * (r1054 col / rDen col % 65536))) + (1135152446670018172158549 * (r87 col / rDen col % 65536) + 1066655745780474957410544 * (r575 col / rDen col % 65536) + 1275863184117560089250480 * (r1064 col / rDen col % 65536))) + (1206527130595961558722112 * (r97 col / rDen col % 65536) + 1206879847579999966718584 * (r585 col / rDen col % 65536) + 1209083357350562239896544 * (r1074 col / rDen col % 65536))) + (841208729673440615984176 * (r107 col / rDen col % 65536) + 1227345685031121582789796 * (r595 col / rDen col % 65536) + 1188955405319836953096076 * (r1084 col / rDen col % 65536))) + (1204809756885358139328880 * (r117 col / rDen col % 65536) + 1209673045679477650379372 * (r605 col / rDen col % 65536) + 1196513382795092252879440 * (r1094 col / rDen col % 65536))) + (1215994002803895940760392 * (r127 col / rDen col % 65536) + 1207507901478829977286072 * (r615 col / rDen col % 65536) + 1208750714907540453387612 * (r1104 col / rDen col % 65536))) + (1222277725997159685277518 * (r137 col / rDen col % 65536) + 1259787040253886207224082 * (r625 col / rDen col % 65536) + 1236116487561256032863519 * (r1114 col / rDen col % 65536))) + (1195801050763707917265976 * (r147 col / rDen col % 65536) + 1295378475744406990549801 * (r635 col / rDen col % 65536) + 1096291761887740875857016 * (r1124 col / rDen col % 65536))) + (1235212200004830439447500 * (r157 col / rDen col % 65536) + 1180969161873328840163628 * (r645 col / rDen col % 65536) + 1204056233261703570550148 * (r1134 col / rDen col % 65536))) + (1216218552554848844152936 * (r167 col / rDen col % 65536) + 1181546538342968882984056 * (r655 col / rDen col % 65536) + 1200747177678134112422403 * (r1144 col / rDen col % 65536))) + (1220651463350096312657252 * (r177 col / rDen col % 65536) + 1218548854719948333461624 * (r665 col / rDen col % 65536) + 1211353874714630417534264 * (r1154 col / rDen col % 65536))) + (1187044892734030384156176 * (r187 col / rDen col % 65536) + 1144292470978609374165121 * (r675 col / rDen col % 65536) + 1246800141915969334796176 * (r1164 col / rDen col % 65536))) + (1194161438672006897247904 * (r197 col / rDen col % 65536) + 1320437623735350896017540 * (r685 col / rDen col % 65536) + 1187769485653640920910464 * (r1174 col / rDen col % 65536))) + (1012186508106048309935701 * (r207 col / rDen col % 65536) + 1196836901577056519765863 * (r695 col / rDen col % 65536) + 1231760674288436443644851 * (r1184 col / rDen col % 65536))) + (1203206412070520317112866 * (r217 col / rDen col % 65536) + 1196221440717656907788356 * (r705 col / rDen col % 65536) + 1220236404194452280163848 * (r1194 col / rDen col % 65536))) + (1474223198206699871180348 * (r227 col / rDen col % 65536) + 1418005670547905530355936 * (r715 col / rDen col % 65536) + 1472394605039690111633096 * (r1204 col / rDen col % 65536))) + (1225430569288352390355140 * (r237 col / rDen col % 65536) + 1125450267278354195037927 * (r725 col / rDen col % 65536) + 1083324921082288862208060 * (r1214 col / rDen col % 65536))) + (1204734398332091558447898 * (r247 col / rDen col % 65536) + 1250603270806370596727574 * (r735 col / rDen col % 65536) + 1196848496318635235620367 * (r1224 col / rDen col % 65536))) + (1264445580218196167122396 * (r257 col / rDen col % 65536) + 1254363746927328523171336 * (r745 col / rDen col % 65536) + 1231639774567610033998048 * (r1234 col / rDen col % 65536))) + (1372361334001880579594686 * (r267 col / rDen col % 65536) + 1236264018544677109940737 * (r755 col / rDen col % 65536) + 1240972569138984950017566 * (r1244 col / rDen col % 65536))) + (1014431780442536797717156 * (r277 col / rDen col % 65536) + 1141542901074192906249766 * (r765 col / rDen col % 65536) + 1241340111617873775154294 * (r1254 col / rDen col % 65536))) + (852866763491636204527453 * (r287 col / rDen col % 65536) + 1181049733542881869204027 * (r775 col / rDen col % 65536) + 1232911916263745645468719 * (r1264 col / rDen col % 65536))) + (1257126108975247646859724 * (r297 col / rDen col % 65536) + 1167292570596914669283328 * (r785 col / rDen col % 65536) + 1179294838511517745641472 * (r1274 col / rDen col % 65536))) + (1217259858739387628332236 * (r307 col / rDen col % 65536) + 1322172095343701722873776 * (r795 col / rDen col % 65536) + 1217856321706351711590416 * (r1284 col / rDen col % 65536))) + (1234738883816121335377192 * (r317 col / rDen col % 65536) + 1266713452315107016495573 * (r805 col / rDen col % 65536) + 1263649307150004631138888 * (r1294 col / rDen col % 65536))) + (898457491263047572282892 * (r327 col / rDen col % 65536) + 998033670439273309094468 * (r815 col / rDen col % 65536) + 1508481887570968697794523 * (r1304 col / rDen col % 65536))) + (1224894733987382181084274 * (r337 col / rDen col % 65536) + 1258023937628045726451589 * (r825 col / rDen col % 65536) + 1229948778326720907699850 * (r1314 col / rDen col % 65536))) + (1220214255447622011478756 * (r347 col / rDen col % 65536) + 1216603009536811940507632 * (r835 col / rDen col % 65536) + 1263292369937551205713856 * (r1324 col / rDen col % 65536))) + (1454931264872212803593776 * (r357 col / rDen col % 65536) + 1145268746987957810716552 * (r845 col / rDen col % 65536) + 1125994752175328123784576 * (r1334 col / rDen col % 65536))) + (1027672323205496416020976 * (r367 col / rDen col % 65536) + 1170949117148382808881301 * (r855 col / rDen col % 65536) + 1276214174037650189593136 * (r1344 col / rDen col % 65536))) + (1271358593557593963278208 * (r377 col / rDen col % 65536) + 1132551215409783727349248 * (r865 col / rDen col % 65536) + 1127610287395533163155172 * (r1354 col / rDen col % 65536))) + (1344256656329776301688495 * (r387 col / rDen col % 65536) + 1279883085043279368391928 * (r875 col / rDen col % 65536) + 1302649385094038977600584 * (r1364 col / rDen col % 65536))) + (1144049368536215087184448 * (r397 col / rDen col % 65536) + 1185853863517607211006328 * (r885 col / rDen col % 65536) + 1234891067404792394950112 * (r1374 col / rDen col % 65536))) + (1349714748639411660489956 * (r407 col / rDen col % 65536) + 990161813046666568705696 * (r895 col / rDen col % 65536) + 1035454375439667764306560 * (r1384 col / rDen col % 65536))) + (1206749482541501691507380 * (r417 col / rDen col % 65536) + 1212593060618960764709393 * (r905 col / rDen col % 65536) + 936481841850109277667764 * (r1394 col / rDen col % 65536))) + (1202866502651217435331316 * (r427 col / rDen col % 65536) + 1218980046800000699270986 * (r915 col / rDen col % 65536) + 1203518389544284370620882 * (r1404 col / rDen col % 65536))) + (1146795351361956061192072 * (r437 col / rDen col % 65536) + 1096649334100550143447868 * (r925 col / rDen col % 65536) + 1262605782684579931750078 * (r1414 col / rDen col % 65536))) + (1209157064938988291615095 * (r447 col / rDen col % 65536) + 1286266708371236978812963 * (r935 col / rDen col % 65536) + 1209444169259928967642429 * (r1424 col / rDen col % 65536))) + (1047183832980205677795094 * (r457 col / rDen col % 65536) + 1205431740242413892238284 * (r945 col / rDen col % 65536) + 1214195777366636526095122 * (r1434 col / rDen col % 65536))) + (1252833938405369395136149 * (r467 col / rDen col % 65536) + 1201259984768962125662422 * (r955 col / rDen col % 65536) + 1158158041657121879971678 * (r1444 col / rDen col % 65536))) + (1099871462509654276191845 * (r477 col / rDen col % 65536) + 1275966842023461057064707 * (r965 col / rDen col % 65536) + 1157707581647737886384175 * (r1454 col / rDen col % 65536))) + (1184359183298140799649284 * (r487 col / rDen col % 65536) + 1282938289041383942667088 * (r975 col / rDen col % 65536) + 1181917196464620230926420 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177136080243084416763543927 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_754 (col : Nat) : specialized754 col = jrNat 754 col := by
  rfl

def alphaSpecial754 (b : Nat) : Nat :=
  sumNat (fun j => (specialized754 (20*b+j) - if 754 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_754 (b : Nat) : alphaPart 754 b = alphaSpecial754 b := by
  unfold alphaPart alphaSpecial754
  simp only [specialized_correct_754]

theorem alpha_part_754_0 : alphaPart 754 0 = 5173078046679290577799878 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_1 : alphaPart 754 1 = 4796619946750759699351833 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_2 : alphaPart 754 2 = 6882941037565791033564792 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_3 : alphaPart 754 3 = 5611086693116857793596859 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_4 : alphaPart 754 4 = 5692943826773593434918919 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_5 : alphaPart 754 5 = 7208820754604863897377782 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_6 : alphaPart 754 6 = 5971809445819636531962630 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_7 : alphaPart 754 7 = 6258930733517562595671207 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_8 : alphaPart 754 8 = 5182093824874617480647870 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_9 : alphaPart 754 9 = 6296969177821893728242201 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_10 : alphaPart 754 10 = 5781090354231504947219631 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_11 : alphaPart 754 11 = 5029440994307993716138534 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_12 : alphaPart 754 12 = 3881791580499162533211385 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_13 : alphaPart 754 13 = 5247302450276565755156306 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_14 : alphaPart 754 14 = 5439977308509037565931779 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_15 : alphaPart 754 15 = 4772140462881451344291481 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_16 : alphaPart 754 16 = 5888400229693113219627798 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_17 : alphaPart 754 17 = 4708604334936196538829839 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_18 : alphaPart 754 18 = 5475859546625185312831986 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_19 : alphaPart 754 19 = 5531963663535930898508344 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_20 : alphaPart 754 20 = 6786569397220172243261127 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_21 : alphaPart 754 21 = 5490414459167699070631690 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_22 : alphaPart 754 22 = 6856146513099293864766920 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_23 : alphaPart 754 23 = 7065080096506919434322037 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_24 : alphaPart 754 24 = 4905603431610378609814200 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_25 : alphaPart 754 25 = 5735348376637128328656046 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_26 : alphaPart 754 26 = 6454379236637314699059096 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_27 : alphaPart 754 27 = 7288870633880810211278128 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_28 : alphaPart 754 28 = 6214208182504989900230417 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_29 : alphaPart 754 29 = 5565550289803909725193351 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_30 : alphaPart 754 30 = 5879876997599508355418383 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_31 : alphaPart 754 31 = 5444236223723587238823388 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_32 : alphaPart 754 32 = 5895692308709106239444513 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_33 : alphaPart 754 33 = 5641084801030114053108610 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_34 : alphaPart 754 34 = 5982147135189296541444737 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_35 : alphaPart 754 35 = 7142241014695367620536045 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_36 : alphaPart 754 36 = 6407877024570026381705458 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_37 : alphaPart 754 37 = 6472067998276698247108352 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_38 : alphaPart 754 38 = 5346596993012127148614785 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_39 : alphaPart 754 39 = 5592454539530318932580858 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_40 : alphaPart 754 40 = 7414360340000569326324928 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_41 : alphaPart 754 41 = 6570205846568790543367260 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_42 : alphaPart 754 42 = 5441007117858075789194812 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_43 : alphaPart 754 43 = 6321887220847840703233209 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_44 : alphaPart 754 44 = 4811318674819227979062071 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_45 : alphaPart 754 45 = 7625770932091228184883542 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_46 : alphaPart 754 46 = 6011945859187150988473470 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_47 : alphaPart 754 47 = 5922100650779892001095746 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_48 : alphaPart 754 48 = 3553508245795272998405953 := by
  rw [alpha_special_eq_754]
  decide +kernel
theorem alpha_part_754_49 : alphaPart 754 49 = 4528867182580119114374551 := by
  rw [alpha_special_eq_754]
  decide +kernel

def alphaValues754 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5173078046679290577799878 else (if b < 2 then 4796619946750759699351833 else 6882941037565791033564792)) else (if b < 4 then 5611086693116857793596859 else (if b < 5 then 5692943826773593434918919 else 7208820754604863897377782))) else (if b < 9 then (if b < 7 then 5971809445819636531962630 else (if b < 8 then 6258930733517562595671207 else 5182093824874617480647870)) else (if b < 10 then 6296969177821893728242201 else (if b < 11 then 5781090354231504947219631 else 5029440994307993716138534)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3881791580499162533211385 else (if b < 14 then 5247302450276565755156306 else 5439977308509037565931779)) else (if b < 16 then 4772140462881451344291481 else (if b < 17 then 5888400229693113219627798 else 4708604334936196538829839))) else (if b < 21 then (if b < 19 then 5475859546625185312831986 else (if b < 20 then 5531963663535930898508344 else 6786569397220172243261127)) else (if b < 23 then (if b < 22 then 5490414459167699070631690 else 6856146513099293864766920) else (if b < 24 then 7065080096506919434322037 else 4905603431610378609814200))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5735348376637128328656046 else (if b < 27 then 6454379236637314699059096 else 7288870633880810211278128)) else (if b < 29 then 6214208182504989900230417 else (if b < 30 then 5565550289803909725193351 else 5879876997599508355418383))) else (if b < 34 then (if b < 32 then 5444236223723587238823388 else (if b < 33 then 5895692308709106239444513 else 5641084801030114053108610)) else (if b < 35 then 5982147135189296541444737 else (if b < 36 then 7142241014695367620536045 else 6407877024570026381705458)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6472067998276698247108352 else (if b < 39 then 5346596993012127148614785 else 5592454539530318932580858)) else (if b < 41 then 7414360340000569326324928 else (if b < 42 then 6570205846568790543367260 else 5441007117858075789194812))) else (if b < 46 then (if b < 44 then 6321887220847840703233209 else (if b < 45 then 4811318674819227979062071 else 7625770932091228184883542)) else (if b < 48 then (if b < 47 then 6011945859187150988473470 else 5922100650779892001095746) else (if b < 49 then 3553508245795272998405953 else 4528867182580119114374551))))))

theorem alpha_row_754 : alphaRow 754 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 754 380000000000000000000000000 alphaValues754
  · intro b
    fin_cases b
    · exact alpha_part_754_0
    · exact alpha_part_754_1
    · exact alpha_part_754_2
    · exact alpha_part_754_3
    · exact alpha_part_754_4
    · exact alpha_part_754_5
    · exact alpha_part_754_6
    · exact alpha_part_754_7
    · exact alpha_part_754_8
    · exact alpha_part_754_9
    · exact alpha_part_754_10
    · exact alpha_part_754_11
    · exact alpha_part_754_12
    · exact alpha_part_754_13
    · exact alpha_part_754_14
    · exact alpha_part_754_15
    · exact alpha_part_754_16
    · exact alpha_part_754_17
    · exact alpha_part_754_18
    · exact alpha_part_754_19
    · exact alpha_part_754_20
    · exact alpha_part_754_21
    · exact alpha_part_754_22
    · exact alpha_part_754_23
    · exact alpha_part_754_24
    · exact alpha_part_754_25
    · exact alpha_part_754_26
    · exact alpha_part_754_27
    · exact alpha_part_754_28
    · exact alpha_part_754_29
    · exact alpha_part_754_30
    · exact alpha_part_754_31
    · exact alpha_part_754_32
    · exact alpha_part_754_33
    · exact alpha_part_754_34
    · exact alpha_part_754_35
    · exact alpha_part_754_36
    · exact alpha_part_754_37
    · exact alpha_part_754_38
    · exact alpha_part_754_39
    · exact alpha_part_754_40
    · exact alpha_part_754_41
    · exact alpha_part_754_42
    · exact alpha_part_754_43
    · exact alpha_part_754_44
    · exact alpha_part_754_45
    · exact alpha_part_754_46
    · exact alpha_part_754_47
    · exact alpha_part_754_48
    · exact alpha_part_754_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
