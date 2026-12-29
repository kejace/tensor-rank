module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized764 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r7 col / rDen col % 65536) + 1103999362109200394924692 * (r496 col / rDen col % 65536) + 1360726754381906953851256 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r17 col / rDen col % 65536) + 1297665300890805977993192 * (r506 col / rDen col % 65536) + 1203488951545054131730838 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r27 col / rDen col % 65536) + 1267143350851101633328684 * (r516 col / rDen col % 65536) + 1290707852146275792390732 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r37 col / rDen col % 65536) + 1236142413804689054616112 * (r526 col / rDen col % 65536) + 1269529093654744879699668 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r47 col / rDen col % 65536) + 1261132691608393685368035 * (r536 col / rDen col % 65536) + 1120289475232525200861897 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r57 col / rDen col % 65536) + 1253020880916130524929941 * (r546 col / rDen col % 65536) + 1313943636608182621948336 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r67 col / rDen col % 65536) + 1378763917556320524114079 * (r556 col / rDen col % 65536) + 1310121024123921792970129 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r77 col / rDen col % 65536) + 1243034878897470846015344 * (r566 col / rDen col % 65536) + 1201320102529241488764356 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r87 col / rDen col % 65536) + 1066655745780474957410544 * (r576 col / rDen col % 65536) + 1043383985194509733859936 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r97 col / rDen col % 65536) + 1206879847579999966718584 * (r586 col / rDen col % 65536) + 1207826559504728925304702 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r107 col / rDen col % 65536) + 1227345685031121582789796 * (r596 col / rDen col % 65536) + 1220777697187205373207397 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r117 col / rDen col % 65536) + 1209673045679477650379372 * (r606 col / rDen col % 65536) + 1200619471407033968696044 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r127 col / rDen col % 65536) + 1207507901478829977286072 * (r616 col / rDen col % 65536) + 1207592025920917239933250 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r137 col / rDen col % 65536) + 1259787040253886207224082 * (r626 col / rDen col % 65536) + 1076517788396493062692614 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r147 col / rDen col % 65536) + 1295378475744406990549801 * (r636 col / rDen col % 65536) + 1272665925586642137378356 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r157 col / rDen col % 65536) + 1180969161873328840163628 * (r646 col / rDen col % 65536) + 1249596600144630440334160 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r167 col / rDen col % 65536) + 1181546538342968882984056 * (r656 col / rDen col % 65536) + 1151009759040597829815079 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r177 col / rDen col % 65536) + 1218548854719948333461624 * (r666 col / rDen col % 65536) + 1223779888236032378148184 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r187 col / rDen col % 65536) + 1144292470978609374165121 * (r676 col / rDen col % 65536) + 1281673908950362164777784 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r197 col / rDen col % 65536) + 1320437623735350896017540 * (r686 col / rDen col % 65536) + 1397232598019745207903928 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r207 col / rDen col % 65536) + 1196836901577056519765863 * (r696 col / rDen col % 65536) + 1208881190358845245375915 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r217 col / rDen col % 65536) + 1196221440717656907788356 * (r706 col / rDen col % 65536) + 1272268098184943447755256 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r227 col / rDen col % 65536) + 1418005670547905530355936 * (r716 col / rDen col % 65536) + 1280705899698793089352216 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r237 col / rDen col % 65536) + 1125450267278354195037927 * (r726 col / rDen col % 65536) + 990305825724379801048360 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r247 col / rDen col % 65536) + 1250603270806370596727574 * (r736 col / rDen col % 65536) + 1237358478707376847437333 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r257 col / rDen col % 65536) + 1254363746927328523171336 * (r746 col / rDen col % 65536) + 1216731800016565356661432 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r267 col / rDen col % 65536) + 1236264018544677109940737 * (r756 col / rDen col % 65536) + 1208562664402196787222128 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r277 col / rDen col % 65536) + 1141542901074192906249766 * (r766 col / rDen col % 65536) + 1204764737464959785507566 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r287 col / rDen col % 65536) + 1181049733542881869204027 * (r776 col / rDen col % 65536) + 1191399024331645937753461 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r297 col / rDen col % 65536) + 1167292570596914669283328 * (r786 col / rDen col % 65536) + 1217844069173209168660480 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r307 col / rDen col % 65536) + 1322172095343701722873776 * (r796 col / rDen col % 65536) + 1378212709928473161597856 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r317 col / rDen col % 65536) + 1266713452315107016495573 * (r806 col / rDen col % 65536) + 1353818006189456448314818 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r327 col / rDen col % 65536) + 998033670439273309094468 * (r816 col / rDen col % 65536) + 1270019736671070140858922 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r337 col / rDen col % 65536) + 1258023937628045726451589 * (r826 col / rDen col % 65536) + 1272060766250366498910679 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r347 col / rDen col % 65536) + 1216603009536811940507632 * (r836 col / rDen col % 65536) + 1289251023920715021699360 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r357 col / rDen col % 65536) + 1145268746987957810716552 * (r846 col / rDen col % 65536) + 1214050929276993828089800 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r367 col / rDen col % 65536) + 1170949117148382808881301 * (r856 col / rDen col % 65536) + 1218953674097957877871606 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r377 col / rDen col % 65536) + 1132551215409783727349248 * (r866 col / rDen col % 65536) + 1172268824801073866590792 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r387 col / rDen col % 65536) + 1279883085043279368391928 * (r876 col / rDen col % 65536) + 1083756565672687463129288 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r397 col / rDen col % 65536) + 1185853863517607211006328 * (r886 col / rDen col % 65536) + 1149665768318363665168076 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r407 col / rDen col % 65536) + 990161813046666568705696 * (r896 col / rDen col % 65536) + 1101743007834026931305248 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r417 col / rDen col % 65536) + 1212593060618960764709393 * (r906 col / rDen col % 65536) + 956321762112025619195943 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r427 col / rDen col % 65536) + 1218980046800000699270986 * (r916 col / rDen col % 65536) + 1175898775310479375633984 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r437 col / rDen col % 65536) + 1096649334100550143447868 * (r926 col / rDen col % 65536) + 1323518836047220754942805 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r447 col / rDen col % 65536) + 1286266708371236978812963 * (r936 col / rDen col % 65536) + 1097035970972787539219485 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r457 col / rDen col % 65536) + 1205431740242413892238284 * (r946 col / rDen col % 65536) + 1208674908067624870879184 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r467 col / rDen col % 65536) + 1201259984768962125662422 * (r956 col / rDen col % 65536) + 1201307814119676998906984 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r477 col / rDen col % 65536) + 1275966842023461057064707 * (r966 col / rDen col % 65536) + 1253320701524207663749283 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r487 col / rDen col % 65536) + 1282938289041383942667088 * (r976 col / rDen col % 65536) + 1400517006367896805267804 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 179550158573181665348070960 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_764 (col : Nat) : specialized764 col = jrNat 764 col := by
  rfl

def alphaSpecial764 (b : Nat) : Nat :=
  sumNat (fun j => (specialized764 (20*b+j) - if 764 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_764 (b : Nat) : alphaPart 764 b = alphaSpecial764 b := by
  unfold alphaPart alphaSpecial764
  simp only [specialized_correct_764]

theorem alpha_part_764_0 : alphaPart 764 0 = 5931497519170206663073333 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_1 : alphaPart 764 1 = 5745728839070222405158720 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_2 : alphaPart 764 2 = 5218341286781813697432071 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_3 : alphaPart 764 3 = 5247935143926580376742311 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_4 : alphaPart 764 4 = 4663768121363069780620429 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_5 : alphaPart 764 5 = 6217098690061370439383724 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_6 : alphaPart 764 6 = 4123755889925800026709922 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_7 : alphaPart 764 7 = 5405893074007998000963790 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_8 : alphaPart 764 8 = 4121573900721240779837061 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_9 : alphaPart 764 9 = 3889699581817580072323052 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_10 : alphaPart 764 10 = 5955199125931509389023323 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_11 : alphaPart 764 11 = 5076291574666291538868615 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_12 : alphaPart 764 12 = 4744831072268353957895432 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_13 : alphaPart 764 13 = 5572163985161058868996332 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_14 : alphaPart 764 14 = 4104677879058325024379098 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_15 : alphaPart 764 15 = 5374461430888878379520461 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_16 : alphaPart 764 16 = 3833167834268533721341678 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_17 : alphaPart 764 17 = 4516418238482579394598460 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_18 : alphaPart 764 18 = 6544616614089873462945691 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_19 : alphaPart 764 19 = 4401055370408925125805369 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_20 : alphaPart 764 20 = 3559072982081663896996942 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_21 : alphaPart 764 21 = 6532851469385481425568056 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_22 : alphaPart 764 22 = 4516049080385885370947337 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_23 : alphaPart 764 23 = 4285744705821471003636290 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_24 : alphaPart 764 24 = 5922074779206455466237716 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_25 : alphaPart 764 25 = 5891354471145167509500229 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_26 : alphaPart 764 26 = 3857501793395374373309977 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_27 : alphaPart 764 27 = 6343296676892857790859268 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_28 : alphaPart 764 28 = 5223120151282880213746844 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_29 : alphaPart 764 29 = 6773521925017233755411416 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_30 : alphaPart 764 30 = 4318958167886087330938601 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_31 : alphaPart 764 31 = 5099794493071616632590278 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_32 : alphaPart 764 32 = 4887064808127722408586832 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_33 : alphaPart 764 33 = 5098798152480864498524651 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_34 : alphaPart 764 34 = 4440150482695353003227775 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_35 : alphaPart 764 35 = 5478038283059297853654558 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_36 : alphaPart 764 36 = 4385656139610324461417685 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_37 : alphaPart 764 37 = 5041288111583139067762422 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_38 : alphaPart 764 38 = 5280321681688066784967883 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_39 : alphaPart 764 39 = 5425495075205174672195885 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_40 : alphaPart 764 40 = 5614117972982384975343679 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_41 : alphaPart 764 41 = 4164520832931783115530985 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_42 : alphaPart 764 42 = 4569629477063929404401734 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_43 : alphaPart 764 43 = 6231330099815550560716927 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_44 : alphaPart 764 44 = 5776896969951043659794328 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_45 : alphaPart 764 45 = 5449176939791822994105622 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_46 : alphaPart 764 46 = 3337039087992568702505374 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_47 : alphaPart 764 47 = 4488474063318259097090973 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_48 : alphaPart 764 48 = 5346128248600202554051110 := by
  rw [alpha_special_eq_764]
  decide +kernel
theorem alpha_part_764_49 : alphaPart 764 49 = 5797481315556371118854940 := by
  rw [alpha_special_eq_764]
  decide +kernel

def alphaValues764 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5931497519170206663073333 else (if b < 2 then 5745728839070222405158720 else 5218341286781813697432071)) else (if b < 4 then 5247935143926580376742311 else (if b < 5 then 4663768121363069780620429 else 6217098690061370439383724))) else (if b < 9 then (if b < 7 then 4123755889925800026709922 else (if b < 8 then 5405893074007998000963790 else 4121573900721240779837061)) else (if b < 10 then 3889699581817580072323052 else (if b < 11 then 5955199125931509389023323 else 5076291574666291538868615)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4744831072268353957895432 else (if b < 14 then 5572163985161058868996332 else 4104677879058325024379098)) else (if b < 16 then 5374461430888878379520461 else (if b < 17 then 3833167834268533721341678 else 4516418238482579394598460))) else (if b < 21 then (if b < 19 then 6544616614089873462945691 else (if b < 20 then 4401055370408925125805369 else 3559072982081663896996942)) else (if b < 23 then (if b < 22 then 6532851469385481425568056 else 4516049080385885370947337) else (if b < 24 then 4285744705821471003636290 else 5922074779206455466237716))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5891354471145167509500229 else (if b < 27 then 3857501793395374373309977 else 6343296676892857790859268)) else (if b < 29 then 5223120151282880213746844 else (if b < 30 then 6773521925017233755411416 else 4318958167886087330938601))) else (if b < 34 then (if b < 32 then 5099794493071616632590278 else (if b < 33 then 4887064808127722408586832 else 5098798152480864498524651)) else (if b < 35 then 4440150482695353003227775 else (if b < 36 then 5478038283059297853654558 else 4385656139610324461417685)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5041288111583139067762422 else (if b < 39 then 5280321681688066784967883 else 5425495075205174672195885)) else (if b < 41 then 5614117972982384975343679 else (if b < 42 then 4164520832931783115530985 else 4569629477063929404401734))) else (if b < 46 then (if b < 44 then 6231330099815550560716927 else (if b < 45 then 5776896969951043659794328 else 5449176939791822994105622)) else (if b < 48 then (if b < 47 then 3337039087992568702505374 else 4488474063318259097090973) else (if b < 49 then 5346128248600202554051110 else 5797481315556371118854940))))))

theorem alpha_row_764 : alphaRow 764 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 764 380000000000000000000000000 alphaValues764
  · intro b
    fin_cases b
    · exact alpha_part_764_0
    · exact alpha_part_764_1
    · exact alpha_part_764_2
    · exact alpha_part_764_3
    · exact alpha_part_764_4
    · exact alpha_part_764_5
    · exact alpha_part_764_6
    · exact alpha_part_764_7
    · exact alpha_part_764_8
    · exact alpha_part_764_9
    · exact alpha_part_764_10
    · exact alpha_part_764_11
    · exact alpha_part_764_12
    · exact alpha_part_764_13
    · exact alpha_part_764_14
    · exact alpha_part_764_15
    · exact alpha_part_764_16
    · exact alpha_part_764_17
    · exact alpha_part_764_18
    · exact alpha_part_764_19
    · exact alpha_part_764_20
    · exact alpha_part_764_21
    · exact alpha_part_764_22
    · exact alpha_part_764_23
    · exact alpha_part_764_24
    · exact alpha_part_764_25
    · exact alpha_part_764_26
    · exact alpha_part_764_27
    · exact alpha_part_764_28
    · exact alpha_part_764_29
    · exact alpha_part_764_30
    · exact alpha_part_764_31
    · exact alpha_part_764_32
    · exact alpha_part_764_33
    · exact alpha_part_764_34
    · exact alpha_part_764_35
    · exact alpha_part_764_36
    · exact alpha_part_764_37
    · exact alpha_part_764_38
    · exact alpha_part_764_39
    · exact alpha_part_764_40
    · exact alpha_part_764_41
    · exact alpha_part_764_42
    · exact alpha_part_764_43
    · exact alpha_part_764_44
    · exact alpha_part_764_45
    · exact alpha_part_764_46
    · exact alpha_part_764_47
    · exact alpha_part_764_48
    · exact alpha_part_764_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
