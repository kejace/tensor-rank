module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized217 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1297560019348962702155704 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r987 col / rDen col % 65536))) + (1220062219882659950684822 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r997 col / rDen col % 65536))) + (1195909753582948299478111 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1007 col / rDen col % 65536))) + (1203673978923574771880412 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1017 col / rDen col % 65536))) + (1332081942474181996088652 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1027 col / rDen col % 65536))) + (1264409477683584309713812 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1037 col / rDen col % 65536))) + (1237736202123097582220976 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1047 col / rDen col % 65536))) + (1037328303058002928751356 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1057 col / rDen col % 65536))) + (1175168316239472795773631 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1067 col / rDen col % 65536))) + (1221711442571997967690579 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1077 col / rDen col % 65536))) + (1200026435072742398241922 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1087 col / rDen col % 65536))) + (1094761697042249810697638 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1097 col / rDen col % 65536))) + (1264721584490054278262140 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1107 col / rDen col % 65536))) + (1203740200840134466934036 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1117 col / rDen col % 65536))) + (1482780037413279261371707 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1127 col / rDen col % 65536))) + (1197741467384631016169587 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1137 col / rDen col % 65536))) + (1277962648982555905918944 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1147 col / rDen col % 65536))) + (1215473091372517860576793 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1157 col / rDen col % 65536))) + (1189384892998244290161886 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1167 col / rDen col % 65536))) + (1251928453130997406843368 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1177 col / rDen col % 65536))) + (1217788628340871997164020 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1187 col / rDen col % 65536))) + (1488480112695750430216692 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1197 col / rDen col % 65536))) + (1223220924511079460111496 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1207 col / rDen col % 65536))) + (1375794315460511726335996 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1217 col / rDen col % 65536))) + (1401129301075322958575725 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1227 col / rDen col % 65536))) + (1244266543058099127113615 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1237 col / rDen col % 65536))) + (1287349706555656839643648 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1247 col / rDen col % 65536))) + (1148625548606292722395123 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1257 col / rDen col % 65536))) + (1213584677261365535832963 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1267 col / rDen col % 65536))) + (1234489182830683459589616 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1277 col / rDen col % 65536))) + (1226705705865163620206886 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1287 col / rDen col % 65536))) + (1201891617782217280405084 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1297 col / rDen col % 65536))) + (1263583294196365950961151 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1307 col / rDen col % 65536))) + (1192629232728837288515526 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1317 col / rDen col % 65536))) + (1205624951738329020604188 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1327 col / rDen col % 65536))) + (1264327137837912003077184 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1337 col / rDen col % 65536))) + (1403391750978569457283404 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1347 col / rDen col % 65536))) + (1191218070547751558184184 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1357 col / rDen col % 65536))) + (1276878184065956790782451 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1367 col / rDen col % 65536))) + (1135636395175409068682113 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1377 col / rDen col % 65536))) + (1218758354232383274929756 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1387 col / rDen col % 65536))) + (1165452081760989326834626 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1397 col / rDen col % 65536))) + (1479529895847683195906652 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1407 col / rDen col % 65536))) + (1235002746873811751176551 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1417 col / rDen col % 65536))) + (1308016912204607191302307 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1427 col / rDen col % 65536))) + (1105619143721628758403906 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1437 col / rDen col % 65536))) + (1303233040057008466796297 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1447 col / rDen col % 65536))) + (1178719977416726818325682 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1457 col / rDen col % 65536))) + (1193530253111706958947291 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177929629976567768746711196 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_217 (col : Nat) : specialized217 col = jrNat 217 col := by
  rfl

def alphaSpecial217 (b : Nat) : Nat :=
  sumNat (fun j => (specialized217 (20*b+j) - if 217 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_217 (b : Nat) : alphaPart 217 b = alphaSpecial217 b := by
  unfold alphaPart alphaSpecial217
  simp only [specialized_correct_217]

theorem alpha_part_217_0 : alphaPart 217 0 = 7136194247006759129242530 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_1 : alphaPart 217 1 = 7428005076027598802472692 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_2 : alphaPart 217 2 = 6553330421081707702358955 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_3 : alphaPart 217 3 = 8471624637945435358568507 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_4 : alphaPart 217 4 = 7306655708800877213770080 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_5 : alphaPart 217 5 = 4441722712844881740851015 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_6 : alphaPart 217 6 = 7705462842637026947840615 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_7 : alphaPart 217 7 = 7049660960439370056054535 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_8 : alphaPart 217 8 = 4860691682766833416186358 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_9 : alphaPart 217 9 = 7618825896720656746494846 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_10 : alphaPart 217 10 = 5622562672462512449962036 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_11 : alphaPart 217 11 = 6732676322956741702527002 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_12 : alphaPart 217 12 = 4659208454143999507194167 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_13 : alphaPart 217 13 = 7413645560830438533520715 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_14 : alphaPart 217 14 = 5476088600254576897033827 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_15 : alphaPart 217 15 = 4934347854594567660717270 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_16 : alphaPart 217 16 = 6794260068427780311444948 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_17 : alphaPart 217 17 = 5339069312635672432238034 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_18 : alphaPart 217 18 = 6665242783867389253629108 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_19 : alphaPart 217 19 = 5887847473452529355075767 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_20 : alphaPart 217 20 = 6571647738755684256174722 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_21 : alphaPart 217 21 = 6220687569026861865838539 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_22 : alphaPart 217 22 = 6523149363254353569031839 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_23 : alphaPart 217 23 = 6534941960153394817158060 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_24 : alphaPart 217 24 = 7558747550712510456021448 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_25 : alphaPart 217 25 = 7382385294970707692276024 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_26 : alphaPart 217 26 = 5373618971198662373819767 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_27 : alphaPart 217 27 = 6616075067276826713090878 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_28 : alphaPart 217 28 = 6168780704488472319378233 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_29 : alphaPart 217 29 = 5671402964945033291979426 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_30 : alphaPart 217 30 = 3690963636985631247568022 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_31 : alphaPart 217 31 = 7834868707309331027041097 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_32 : alphaPart 217 32 = 7332556092250635185633492 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_33 : alphaPart 217 33 = 6259987274704106142800390 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_34 : alphaPart 217 34 = 7022480671475841227322691 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_35 : alphaPart 217 35 = 6555265862416184944398212 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_36 : alphaPart 217 36 = 5341728748827060314040811 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_37 : alphaPart 217 37 = 5910871381117722678644765 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_38 : alphaPart 217 38 = 7710522467115331949257677 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_39 : alphaPart 217 39 = 5544365851893510447447696 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_40 : alphaPart 217 40 = 6719897462478736890951247 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_41 : alphaPart 217 41 = 5481791383991166037828572 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_42 : alphaPart 217 42 = 6444737506591481376414637 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_43 : alphaPart 217 43 = 5756720576457483793448953 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_44 : alphaPart 217 44 = 6324663994415600171229741 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_45 : alphaPart 217 45 = 6263215504455011103232502 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_46 : alphaPart 217 46 = 5193564802689474065703691 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_47 : alphaPart 217 47 = 4924782470356078328751078 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_48 : alphaPart 217 48 = 8038204918674200846552495 := by
  rw [alpha_special_eq_217]
  decide +kernel
theorem alpha_part_217_49 : alphaPart 217 49 = 7661288652308265929349777 := by
  rw [alpha_special_eq_217]
  decide +kernel

def alphaValues217 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7136194247006759129242530 else (if b < 2 then 7428005076027598802472692 else 6553330421081707702358955)) else (if b < 4 then 8471624637945435358568507 else (if b < 5 then 7306655708800877213770080 else 4441722712844881740851015))) else (if b < 9 then (if b < 7 then 7705462842637026947840615 else (if b < 8 then 7049660960439370056054535 else 4860691682766833416186358)) else (if b < 10 then 7618825896720656746494846 else (if b < 11 then 5622562672462512449962036 else 6732676322956741702527002)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4659208454143999507194167 else (if b < 14 then 7413645560830438533520715 else 5476088600254576897033827)) else (if b < 16 then 4934347854594567660717270 else (if b < 17 then 6794260068427780311444948 else 5339069312635672432238034))) else (if b < 21 then (if b < 19 then 6665242783867389253629108 else (if b < 20 then 5887847473452529355075767 else 6571647738755684256174722)) else (if b < 23 then (if b < 22 then 6220687569026861865838539 else 6523149363254353569031839) else (if b < 24 then 6534941960153394817158060 else 7558747550712510456021448))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7382385294970707692276024 else (if b < 27 then 5373618971198662373819767 else 6616075067276826713090878)) else (if b < 29 then 6168780704488472319378233 else (if b < 30 then 5671402964945033291979426 else 3690963636985631247568022))) else (if b < 34 then (if b < 32 then 7834868707309331027041097 else (if b < 33 then 7332556092250635185633492 else 6259987274704106142800390)) else (if b < 35 then 7022480671475841227322691 else (if b < 36 then 6555265862416184944398212 else 5341728748827060314040811)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5910871381117722678644765 else (if b < 39 then 7710522467115331949257677 else 5544365851893510447447696)) else (if b < 41 then 6719897462478736890951247 else (if b < 42 then 5481791383991166037828572 else 6444737506591481376414637))) else (if b < 46 then (if b < 44 then 5756720576457483793448953 else (if b < 45 then 6324663994415600171229741 else 6263215504455011103232502)) else (if b < 48 then (if b < 47 then 5193564802689474065703691 else 4924782470356078328751078) else (if b < 49 then 8038204918674200846552495 else 7661288652308265929349777))))))

theorem alpha_row_217 : alphaRow 217 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 217 380000000000000000000000000 alphaValues217
  · intro b
    fin_cases b
    · exact alpha_part_217_0
    · exact alpha_part_217_1
    · exact alpha_part_217_2
    · exact alpha_part_217_3
    · exact alpha_part_217_4
    · exact alpha_part_217_5
    · exact alpha_part_217_6
    · exact alpha_part_217_7
    · exact alpha_part_217_8
    · exact alpha_part_217_9
    · exact alpha_part_217_10
    · exact alpha_part_217_11
    · exact alpha_part_217_12
    · exact alpha_part_217_13
    · exact alpha_part_217_14
    · exact alpha_part_217_15
    · exact alpha_part_217_16
    · exact alpha_part_217_17
    · exact alpha_part_217_18
    · exact alpha_part_217_19
    · exact alpha_part_217_20
    · exact alpha_part_217_21
    · exact alpha_part_217_22
    · exact alpha_part_217_23
    · exact alpha_part_217_24
    · exact alpha_part_217_25
    · exact alpha_part_217_26
    · exact alpha_part_217_27
    · exact alpha_part_217_28
    · exact alpha_part_217_29
    · exact alpha_part_217_30
    · exact alpha_part_217_31
    · exact alpha_part_217_32
    · exact alpha_part_217_33
    · exact alpha_part_217_34
    · exact alpha_part_217_35
    · exact alpha_part_217_36
    · exact alpha_part_217_37
    · exact alpha_part_217_38
    · exact alpha_part_217_39
    · exact alpha_part_217_40
    · exact alpha_part_217_41
    · exact alpha_part_217_42
    · exact alpha_part_217_43
    · exact alpha_part_217_44
    · exact alpha_part_217_45
    · exact alpha_part_217_46
    · exact alpha_part_217_47
    · exact alpha_part_217_48
    · exact alpha_part_217_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
