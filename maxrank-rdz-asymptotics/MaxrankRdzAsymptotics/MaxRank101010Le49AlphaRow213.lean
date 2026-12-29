module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized213 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177449626213940387990959120 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_213 (col : Nat) : specialized213 col = jrNat 213 col := by
  rfl

def alphaSpecial213 (b : Nat) : Nat :=
  sumNat (fun j => (specialized213 (20*b+j) - if 213 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_213 (b : Nat) : alphaPart 213 b = alphaSpecial213 b := by
  unfold alphaPart alphaSpecial213
  simp only [specialized_correct_213]

theorem alpha_part_213_0 : alphaPart 213 0 = 5514919637257748361861276 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_1 : alphaPart 213 1 = 6443263745231008309939842 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_2 : alphaPart 213 2 = 4644042293869313732217883 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_3 : alphaPart 213 3 = 7116596751075427025777630 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_4 : alphaPart 213 4 = 4400182006631936902343051 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_5 : alphaPart 213 5 = 4660189483320672170665582 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_6 : alphaPart 213 6 = 5471876431153501851843165 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_7 : alphaPart 213 7 = 3882628321477328052908131 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_8 : alphaPart 213 8 = 4594598443946668486861436 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_9 : alphaPart 213 9 = 5340120112530507914220236 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_10 : alphaPart 213 10 = 6271578682291444552647939 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_11 : alphaPart 213 11 = 3510039698560975322011014 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_12 : alphaPart 213 12 = 5428897043247492585753596 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_13 : alphaPart 213 13 = 6266082705177826488508210 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_14 : alphaPart 213 14 = 5917584317688633077452405 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_15 : alphaPart 213 15 = 5977077842679013675470423 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_16 : alphaPart 213 16 = 5353404567745039232725491 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_17 : alphaPart 213 17 = 5009291886148740798154720 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_18 : alphaPart 213 18 = 4231400605894709338025383 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_19 : alphaPart 213 19 = 5709762050364228352240212 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_20 : alphaPart 213 20 = 7785866948334595756117189 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_21 : alphaPart 213 21 = 5463772856234040064926983 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_22 : alphaPart 213 22 = 4697803072493275980614930 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_23 : alphaPart 213 23 = 7054410886499402978781186 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_24 : alphaPart 213 24 = 4897454139560649351853000 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_25 : alphaPart 213 25 = 6035566760120950698481819 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_26 : alphaPart 213 26 = 5184132694698059807575443 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_27 : alphaPart 213 27 = 4833469263747829268255547 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_28 : alphaPart 213 28 = 4611821726689237077156661 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_29 : alphaPart 213 29 = 3251815242938124623637159 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_30 : alphaPart 213 30 = 6013359248406402690193154 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_31 : alphaPart 213 31 = 5698782460450351650098329 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_32 : alphaPart 213 32 = 5497920680981062734296041 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_33 : alphaPart 213 33 = 4536468099040129096002610 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_34 : alphaPart 213 34 = 5818032602656127904837696 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_35 : alphaPart 213 35 = 4176863540455939761471663 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_36 : alphaPart 213 36 = 5278210248199275750666555 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_37 : alphaPart 213 37 = 3859265336895390091510939 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_38 : alphaPart 213 38 = 4055295618117005524684847 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_39 : alphaPart 213 39 = 4877489511378713748065271 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_40 : alphaPart 213 40 = 6404994082985867159593950 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_41 : alphaPart 213 41 = 6013000393317092173211827 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_42 : alphaPart 213 42 = 5510958073608753447303780 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_43 : alphaPart 213 43 = 4587076527318273046345604 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_44 : alphaPart 213 44 = 7779356767233763225658659 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_45 : alphaPart 213 45 = 4685878180807411308202198 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_46 : alphaPart 213 46 = 5812584801577161128316816 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_47 : alphaPart 213 47 = 5123602844939074732761359 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_48 : alphaPart 213 48 = 5063596574891846802313213 := by
  rw [alpha_special_eq_213]
  decide +kernel
theorem alpha_part_213_49 : alphaPart 213 49 = 5336862389678160841786400 := by
  rw [alpha_special_eq_213]
  decide +kernel

def alphaValues213 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5514919637257748361861276 else (if b < 2 then 6443263745231008309939842 else 4644042293869313732217883)) else (if b < 4 then 7116596751075427025777630 else (if b < 5 then 4400182006631936902343051 else 4660189483320672170665582))) else (if b < 9 then (if b < 7 then 5471876431153501851843165 else (if b < 8 then 3882628321477328052908131 else 4594598443946668486861436)) else (if b < 10 then 5340120112530507914220236 else (if b < 11 then 6271578682291444552647939 else 3510039698560975322011014)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5428897043247492585753596 else (if b < 14 then 6266082705177826488508210 else 5917584317688633077452405)) else (if b < 16 then 5977077842679013675470423 else (if b < 17 then 5353404567745039232725491 else 5009291886148740798154720))) else (if b < 21 then (if b < 19 then 4231400605894709338025383 else (if b < 20 then 5709762050364228352240212 else 7785866948334595756117189)) else (if b < 23 then (if b < 22 then 5463772856234040064926983 else 4697803072493275980614930) else (if b < 24 then 7054410886499402978781186 else 4897454139560649351853000))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6035566760120950698481819 else (if b < 27 then 5184132694698059807575443 else 4833469263747829268255547)) else (if b < 29 then 4611821726689237077156661 else (if b < 30 then 3251815242938124623637159 else 6013359248406402690193154))) else (if b < 34 then (if b < 32 then 5698782460450351650098329 else (if b < 33 then 5497920680981062734296041 else 4536468099040129096002610)) else (if b < 35 then 5818032602656127904837696 else (if b < 36 then 4176863540455939761471663 else 5278210248199275750666555)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3859265336895390091510939 else (if b < 39 then 4055295618117005524684847 else 4877489511378713748065271)) else (if b < 41 then 6404994082985867159593950 else (if b < 42 then 6013000393317092173211827 else 5510958073608753447303780))) else (if b < 46 then (if b < 44 then 4587076527318273046345604 else (if b < 45 then 7779356767233763225658659 else 4685878180807411308202198)) else (if b < 48 then (if b < 47 then 5812584801577161128316816 else 5123602844939074732761359) else (if b < 49 then 5063596574891846802313213 else 5336862389678160841786400))))))

theorem alpha_row_213 : alphaRow 213 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 213 380000000000000000000000000 alphaValues213
  · intro b
    fin_cases b
    · exact alpha_part_213_0
    · exact alpha_part_213_1
    · exact alpha_part_213_2
    · exact alpha_part_213_3
    · exact alpha_part_213_4
    · exact alpha_part_213_5
    · exact alpha_part_213_6
    · exact alpha_part_213_7
    · exact alpha_part_213_8
    · exact alpha_part_213_9
    · exact alpha_part_213_10
    · exact alpha_part_213_11
    · exact alpha_part_213_12
    · exact alpha_part_213_13
    · exact alpha_part_213_14
    · exact alpha_part_213_15
    · exact alpha_part_213_16
    · exact alpha_part_213_17
    · exact alpha_part_213_18
    · exact alpha_part_213_19
    · exact alpha_part_213_20
    · exact alpha_part_213_21
    · exact alpha_part_213_22
    · exact alpha_part_213_23
    · exact alpha_part_213_24
    · exact alpha_part_213_25
    · exact alpha_part_213_26
    · exact alpha_part_213_27
    · exact alpha_part_213_28
    · exact alpha_part_213_29
    · exact alpha_part_213_30
    · exact alpha_part_213_31
    · exact alpha_part_213_32
    · exact alpha_part_213_33
    · exact alpha_part_213_34
    · exact alpha_part_213_35
    · exact alpha_part_213_36
    · exact alpha_part_213_37
    · exact alpha_part_213_38
    · exact alpha_part_213_39
    · exact alpha_part_213_40
    · exact alpha_part_213_41
    · exact alpha_part_213_42
    · exact alpha_part_213_43
    · exact alpha_part_213_44
    · exact alpha_part_213_45
    · exact alpha_part_213_46
    · exact alpha_part_213_47
    · exact alpha_part_213_48
    · exact alpha_part_213_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
