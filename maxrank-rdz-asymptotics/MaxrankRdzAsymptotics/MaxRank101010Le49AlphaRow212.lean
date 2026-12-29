module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized212 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r2 col / rDen col % 65536) + 1143122716350340520021633 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r12 col / rDen col % 65536) + 1119228611174520074671461 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r22 col / rDen col % 65536) + 1255239640848555972461939 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r32 col / rDen col % 65536) + 1191561723637318392382326 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r42 col / rDen col % 65536) + 1285239888550230266498296 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r52 col / rDen col % 65536) + 1327195782514307671768920 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r62 col / rDen col % 65536) + 1210822531770029873211084 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r72 col / rDen col % 65536) + 1099705309021875165237888 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r82 col / rDen col % 65536) + 1111829271243607323602072 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r92 col / rDen col % 65536) + 1144298647314670643843709 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r102 col / rDen col % 65536) + 1140863778889321503838504 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r112 col / rDen col % 65536) + 1182836141758390300189288 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r122 col / rDen col % 65536) + 1270709684281815694375528 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r132 col / rDen col % 65536) + 1232672160174311066785016 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r142 col / rDen col % 65536) + 1193904805603363944974776 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r152 col / rDen col % 65536) + 1218752664681227869141750 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r162 col / rDen col % 65536) + 1241880494306139543423840 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r172 col / rDen col % 65536) + 1134909955958251046923928 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r182 col / rDen col % 65536) + 1295649269772769461992516 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r192 col / rDen col % 65536) + 1232023937779337420808816 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r202 col / rDen col % 65536) + 1288715544632309555599228 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r212 col / rDen col % 65536) + 1244646631538661853779255 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r222 col / rDen col % 65536) + 1101046007009930491222836 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r232 col / rDen col % 65536) + 1336863049560724855083820 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r242 col / rDen col % 65536) + 1129017506188319318337970 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r252 col / rDen col % 65536) + 1131193799971733705095690 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r262 col / rDen col % 65536) + 1026682274140557536283531 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r272 col / rDen col % 65536) + 1219337272246967066608007 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r282 col / rDen col % 65536) + 1156922451277740688176433 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r292 col / rDen col % 65536) + 1250443586985718045602573 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r302 col / rDen col % 65536) + 1251060695210607138300856 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r312 col / rDen col % 65536) + 1313543666108924041405549 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r322 col / rDen col % 65536) + 1420604943152765198653129 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r332 col / rDen col % 65536) + 1162685091527902119420976 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r342 col / rDen col % 65536) + 1094715938375752763441152 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r352 col / rDen col % 65536) + 1167727526927104611731996 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r362 col / rDen col % 65536) + 1247386324875210450514678 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r372 col / rDen col % 65536) + 1322179331268700658716008 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r382 col / rDen col % 65536) + 1217446140997693389729501 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r392 col / rDen col % 65536) + 1199176239614857394549971 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r402 col / rDen col % 65536) + 1208072895036138980011912 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r412 col / rDen col % 65536) + 1411366900971956522507488 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r422 col / rDen col % 65536) + 1319208008133331925259490 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r432 col / rDen col % 65536) + 1198359391861738109636148 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r442 col / rDen col % 65536) + 1260216855774665874590254 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r452 col / rDen col % 65536) + 1430175159140377819928001 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r462 col / rDen col % 65536) + 1315349357351035444434176 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r472 col / rDen col % 65536) + 1220779392147395901298984 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r482 col / rDen col % 65536) + 1198285886312196714837508 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 176331644187444616840398901 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_212 (col : Nat) : specialized212 col = jrNat 212 col := by
  rfl

def alphaSpecial212 (b : Nat) : Nat :=
  sumNat (fun j => (specialized212 (20*b+j) - if 212 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_212 (b : Nat) : alphaPart 212 b = alphaSpecial212 b := by
  unfold alphaPart alphaSpecial212
  simp only [specialized_correct_212]

theorem alpha_part_212_0 : alphaPart 212 0 = 3154231294441271148166093 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_1 : alphaPart 212 1 = 5393400851766711668829032 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_2 : alphaPart 212 2 = 5892565772568073360144291 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_3 : alphaPart 212 3 = 6039922520232860465182806 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_4 : alphaPart 212 4 = 7714290688827608997970888 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_5 : alphaPart 212 5 = 6117177826809965297383287 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_6 : alphaPart 212 6 = 4481661095939878459942615 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_7 : alphaPart 212 7 = 6670373230159236249412496 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_8 : alphaPart 212 8 = 5440665767528334551325803 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_9 : alphaPart 212 9 = 6210896836061286720631761 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_10 : alphaPart 212 10 = 5925014091464226269231338 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_11 : alphaPart 212 11 = 6247201969627921293339145 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_12 : alphaPart 212 12 = 5128403065503481237984857 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_13 : alphaPart 212 13 = 7507343603178096685505958 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_14 : alphaPart 212 14 = 4830860746498406734710306 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_15 : alphaPart 212 15 = 5395211749418317753690187 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_16 : alphaPart 212 16 = 4149303131518968006503041 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_17 : alphaPart 212 17 = 6701104265002835814744233 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_18 : alphaPart 212 18 = 5148842782849244360258163 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_19 : alphaPart 212 19 = 4488721868942132290220447 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_20 : alphaPart 212 20 = 6288152289160514138965603 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_21 : alphaPart 212 21 = 7787394641265488448758985 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_22 : alphaPart 212 22 = 6556337324202231254963623 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_23 : alphaPart 212 23 = 7721817530651739111978159 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_24 : alphaPart 212 24 = 7632051300558755397959788 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_25 : alphaPart 212 25 = 5542672485970800864294514 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_26 : alphaPart 212 26 = 6964359779640819681048147 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_27 : alphaPart 212 27 = 6088421973420505726437817 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_28 : alphaPart 212 28 = 6898380274622871956738200 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_29 : alphaPart 212 29 = 6839587430914043346825752 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_30 : alphaPart 212 30 = 6687737613460872501927825 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_31 : alphaPart 212 31 = 7003134778514638422986728 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_32 : alphaPart 212 32 = 8436540777626396549546026 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_33 : alphaPart 212 33 = 6170835630165256637674817 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_34 : alphaPart 212 34 = 9430305335156872349279217 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_35 : alphaPart 212 35 = 5730315280805044545805183 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_36 : alphaPart 212 36 = 6015047966197533313172357 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_37 : alphaPart 212 37 = 5722527199970334106493326 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_38 : alphaPart 212 38 = 6669825015213879668851536 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_39 : alphaPart 212 39 = 6609808035721263314575424 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_40 : alphaPart 212 40 = 5967272697942050948940870 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_41 : alphaPart 212 41 = 4826806144529817992814853 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_42 : alphaPart 212 42 = 5481780773703500244779338 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_43 : alphaPart 212 43 = 7243615337997072407247822 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_44 : alphaPart 212 44 = 4977473194726870853275050 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_45 : alphaPart 212 45 = 5871775070658186456731549 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_46 : alphaPart 212 46 = 5507766522511162029357705 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_47 : alphaPart 212 47 = 5871204966185016835639925 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_48 : alphaPart 212 48 = 5646493548137102225805827 := by
  rw [alpha_special_eq_212]
  decide +kernel
theorem alpha_part_212_49 : alphaPart 212 49 = 6652919389999907372897658 := by
  rw [alpha_special_eq_212]
  decide +kernel

def alphaValues212 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3154231294441271148166093 else (if b < 2 then 5393400851766711668829032 else 5892565772568073360144291)) else (if b < 4 then 6039922520232860465182806 else (if b < 5 then 7714290688827608997970888 else 6117177826809965297383287))) else (if b < 9 then (if b < 7 then 4481661095939878459942615 else (if b < 8 then 6670373230159236249412496 else 5440665767528334551325803)) else (if b < 10 then 6210896836061286720631761 else (if b < 11 then 5925014091464226269231338 else 6247201969627921293339145)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5128403065503481237984857 else (if b < 14 then 7507343603178096685505958 else 4830860746498406734710306)) else (if b < 16 then 5395211749418317753690187 else (if b < 17 then 4149303131518968006503041 else 6701104265002835814744233))) else (if b < 21 then (if b < 19 then 5148842782849244360258163 else (if b < 20 then 4488721868942132290220447 else 6288152289160514138965603)) else (if b < 23 then (if b < 22 then 7787394641265488448758985 else 6556337324202231254963623) else (if b < 24 then 7721817530651739111978159 else 7632051300558755397959788))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5542672485970800864294514 else (if b < 27 then 6964359779640819681048147 else 6088421973420505726437817)) else (if b < 29 then 6898380274622871956738200 else (if b < 30 then 6839587430914043346825752 else 6687737613460872501927825))) else (if b < 34 then (if b < 32 then 7003134778514638422986728 else (if b < 33 then 8436540777626396549546026 else 6170835630165256637674817)) else (if b < 35 then 9430305335156872349279217 else (if b < 36 then 5730315280805044545805183 else 6015047966197533313172357)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5722527199970334106493326 else (if b < 39 then 6669825015213879668851536 else 6609808035721263314575424)) else (if b < 41 then 5967272697942050948940870 else (if b < 42 then 4826806144529817992814853 else 5481780773703500244779338))) else (if b < 46 then (if b < 44 then 7243615337997072407247822 else (if b < 45 then 4977473194726870853275050 else 5871775070658186456731549)) else (if b < 48 then (if b < 47 then 5507766522511162029357705 else 5871204966185016835639925) else (if b < 49 then 5646493548137102225805827 else 6652919389999907372897658))))))

theorem alpha_row_212 : alphaRow 212 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 212 380000000000000000000000000 alphaValues212
  · intro b
    fin_cases b
    · exact alpha_part_212_0
    · exact alpha_part_212_1
    · exact alpha_part_212_2
    · exact alpha_part_212_3
    · exact alpha_part_212_4
    · exact alpha_part_212_5
    · exact alpha_part_212_6
    · exact alpha_part_212_7
    · exact alpha_part_212_8
    · exact alpha_part_212_9
    · exact alpha_part_212_10
    · exact alpha_part_212_11
    · exact alpha_part_212_12
    · exact alpha_part_212_13
    · exact alpha_part_212_14
    · exact alpha_part_212_15
    · exact alpha_part_212_16
    · exact alpha_part_212_17
    · exact alpha_part_212_18
    · exact alpha_part_212_19
    · exact alpha_part_212_20
    · exact alpha_part_212_21
    · exact alpha_part_212_22
    · exact alpha_part_212_23
    · exact alpha_part_212_24
    · exact alpha_part_212_25
    · exact alpha_part_212_26
    · exact alpha_part_212_27
    · exact alpha_part_212_28
    · exact alpha_part_212_29
    · exact alpha_part_212_30
    · exact alpha_part_212_31
    · exact alpha_part_212_32
    · exact alpha_part_212_33
    · exact alpha_part_212_34
    · exact alpha_part_212_35
    · exact alpha_part_212_36
    · exact alpha_part_212_37
    · exact alpha_part_212_38
    · exact alpha_part_212_39
    · exact alpha_part_212_40
    · exact alpha_part_212_41
    · exact alpha_part_212_42
    · exact alpha_part_212_43
    · exact alpha_part_212_44
    · exact alpha_part_212_45
    · exact alpha_part_212_46
    · exact alpha_part_212_47
    · exact alpha_part_212_48
    · exact alpha_part_212_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
