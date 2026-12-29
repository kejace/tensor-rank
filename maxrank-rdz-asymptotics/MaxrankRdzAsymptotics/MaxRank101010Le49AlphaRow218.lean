module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized218 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1107586017572579207611696 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r988 col / rDen col % 65536))) + (1153455350509536762407850 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r998 col / rDen col % 65536))) + (1182881406995022150150472 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1008 col / rDen col % 65536))) + (1240278608607085122251382 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1018 col / rDen col % 65536))) + (1354636440213031015835549 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1028 col / rDen col % 65536))) + (1362691675392685677465748 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1038 col / rDen col % 65536))) + (1214744756851553725662992 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1048 col / rDen col % 65536))) + (1081574922871803986196772 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1058 col / rDen col % 65536))) + (1314154960548557545295599 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1068 col / rDen col % 65536))) + (857237802852386522164369 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1078 col / rDen col % 65536))) + (1222465289765754991456756 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1088 col / rDen col % 65536))) + (1177850051700467697578856 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1098 col / rDen col % 65536))) + (1169637590724168895049953 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1108 col / rDen col % 65536))) + (1226981933994448186288676 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1118 col / rDen col % 65536))) + (1228453337814554955261985 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1128 col / rDen col % 65536))) + (1271843387173697437042681 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1138 col / rDen col % 65536))) + (1127812136732504747111865 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1148 col / rDen col % 65536))) + (1205519258415985128226457 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1158 col / rDen col % 65536))) + (1210674903590825668335481 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1168 col / rDen col % 65536))) + (1216656036537026551317112 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1178 col / rDen col % 65536))) + (1181904143855091577643063 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1188 col / rDen col % 65536))) + (1205301585330392283409267 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1198 col / rDen col % 65536))) + (1163330644290913175928436 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1208 col / rDen col % 65536))) + (1205111301138315254085556 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1218 col / rDen col % 65536))) + (1014351683276980352219647 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1228 col / rDen col % 65536))) + (1363495431615464066745488 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1238 col / rDen col % 65536))) + (1362192436420017192225517 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1248 col / rDen col % 65536))) + (1131104292046592764463434 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1258 col / rDen col % 65536))) + (1246556218986818610442243 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1268 col / rDen col % 65536))) + (1251583846335224726724216 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1278 col / rDen col % 65536))) + (1217147170705212931074891 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1288 col / rDen col % 65536))) + (1422749020053201922139518 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1298 col / rDen col % 65536))) + (1207103491359864379398107 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1308 col / rDen col % 65536))) + (1230981186279942097313126 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1318 col / rDen col % 65536))) + (1216588426285461116994708 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1328 col / rDen col % 65536))) + (1342859624113935845248272 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1338 col / rDen col % 65536))) + (1103533111849185085394854 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1348 col / rDen col % 65536))) + (1208843360506813362763464 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1358 col / rDen col % 65536))) + (1175490959453586388321027 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1368 col / rDen col % 65536))) + (1231274359860013725844129 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1378 col / rDen col % 65536))) + (1217815489179449607315376 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1388 col / rDen col % 65536))) + (1191056640487398069156814 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1398 col / rDen col % 65536))) + (1232124828386456277799726 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1408 col / rDen col % 65536))) + (1342429461957963713932301 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1418 col / rDen col % 65536))) + (1379984368281947328122653 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1428 col / rDen col % 65536))) + (1069453279180186657458958 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1438 col / rDen col % 65536))) + (981740703208465675420613 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1448 col / rDen col % 65536))) + (1180980209665322730387074 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1458 col / rDen col % 65536))) + (1230969647499645140682782 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177513199625782065734733715 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_218 (col : Nat) : specialized218 col = jrNat 218 col := by
  rfl

def alphaSpecial218 (b : Nat) : Nat :=
  sumNat (fun j => (specialized218 (20*b+j) - if 218 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_218 (b : Nat) : alphaPart 218 b = alphaSpecial218 b := by
  unfold alphaPart alphaSpecial218
  simp only [specialized_correct_218]

theorem alpha_part_218_0 : alphaPart 218 0 = 4641928354225236786837516 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_1 : alphaPart 218 1 = 5849892922700867222376324 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_2 : alphaPart 218 2 = 6263551147428298530842860 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_3 : alphaPart 218 3 = 3938723147590199654706573 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_4 : alphaPart 218 4 = 7025671310680294789985278 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_5 : alphaPart 218 5 = 5089791867617872850527981 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_6 : alphaPart 218 6 = 5201151642840336317681137 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_7 : alphaPart 218 7 = 6099232989737747382314346 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_8 : alphaPart 218 8 = 5905784166228325995109592 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_9 : alphaPart 218 9 = 5718902998829334931297292 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_10 : alphaPart 218 10 = 4631861271795155536689000 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_11 : alphaPart 218 11 = 6687525926447351607536942 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_12 : alphaPart 218 12 = 5796847651704524913604145 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_13 : alphaPart 218 13 = 5626202020842834377326941 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_14 : alphaPart 218 14 = 5746441454514169785362845 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_15 : alphaPart 218 15 = 7039248693616711066119506 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_16 : alphaPart 218 16 = 5669398328062606000684984 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_17 : alphaPart 218 17 = 6307758351123754517879573 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_18 : alphaPart 218 18 = 6069419231083093088283382 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_19 : alphaPart 218 19 = 4960275647052699031627621 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_20 : alphaPart 218 20 = 6997669153849531145763121 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_21 : alphaPart 218 21 = 5235035606873890269285022 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_22 : alphaPart 218 22 = 6881386354031569428777873 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_23 : alphaPart 218 23 = 5918101953156942603119110 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_24 : alphaPart 218 24 = 4367742555108145603562593 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_25 : alphaPart 218 25 = 5510142376972027108218344 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_26 : alphaPart 218 26 = 5653627879699349626446925 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_27 : alphaPart 218 27 = 7281914073550143703590967 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_28 : alphaPart 218 28 = 5966448683889235494790699 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_29 : alphaPart 218 29 = 4865245041116330120536401 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_30 : alphaPart 218 30 = 6068795324402125626157484 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_31 : alphaPart 218 31 = 4606922494461621312669016 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_32 : alphaPart 218 32 = 6055800746162577518502867 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_33 : alphaPart 218 33 = 6237476932067404131733673 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_34 : alphaPart 218 34 = 5104423341484074858430956 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_35 : alphaPart 218 35 = 6448370980903972282297835 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_36 : alphaPart 218 36 = 4590319028981335304539103 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_37 : alphaPart 218 37 = 5232989007343512213439524 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_38 : alphaPart 218 38 = 4569116817676457609044747 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_39 : alphaPart 218 39 = 7658758519686889093231952 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_40 : alphaPart 218 40 = 4312297600941735770091959 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_41 : alphaPart 218 41 = 6139051684105324103461485 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_42 : alphaPart 218 42 = 5023465822593153660136765 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_43 : alphaPart 218 43 = 4693787434806916796847124 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_44 : alphaPart 218 44 = 4640613589368290131094021 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_45 : alphaPart 218 45 = 4211058220964488833507440 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_46 : alphaPart 218 46 = 5525414680466388299681263 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_47 : alphaPart 218 47 = 3628665437302030557471513 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_48 : alphaPart 218 48 = 5476998445722150600131816 := by
  rw [alpha_special_eq_218]
  decide +kernel
theorem alpha_part_218_49 : alphaPart 218 49 = 6298897294519908568239091 := by
  rw [alpha_special_eq_218]
  decide +kernel

def alphaValues218 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4641928354225236786837516 else (if b < 2 then 5849892922700867222376324 else 6263551147428298530842860)) else (if b < 4 then 3938723147590199654706573 else (if b < 5 then 7025671310680294789985278 else 5089791867617872850527981))) else (if b < 9 then (if b < 7 then 5201151642840336317681137 else (if b < 8 then 6099232989737747382314346 else 5905784166228325995109592)) else (if b < 10 then 5718902998829334931297292 else (if b < 11 then 4631861271795155536689000 else 6687525926447351607536942)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5796847651704524913604145 else (if b < 14 then 5626202020842834377326941 else 5746441454514169785362845)) else (if b < 16 then 7039248693616711066119506 else (if b < 17 then 5669398328062606000684984 else 6307758351123754517879573))) else (if b < 21 then (if b < 19 then 6069419231083093088283382 else (if b < 20 then 4960275647052699031627621 else 6997669153849531145763121)) else (if b < 23 then (if b < 22 then 5235035606873890269285022 else 6881386354031569428777873) else (if b < 24 then 5918101953156942603119110 else 4367742555108145603562593))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5510142376972027108218344 else (if b < 27 then 5653627879699349626446925 else 7281914073550143703590967)) else (if b < 29 then 5966448683889235494790699 else (if b < 30 then 4865245041116330120536401 else 6068795324402125626157484))) else (if b < 34 then (if b < 32 then 4606922494461621312669016 else (if b < 33 then 6055800746162577518502867 else 6237476932067404131733673)) else (if b < 35 then 5104423341484074858430956 else (if b < 36 then 6448370980903972282297835 else 4590319028981335304539103)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5232989007343512213439524 else (if b < 39 then 4569116817676457609044747 else 7658758519686889093231952)) else (if b < 41 then 4312297600941735770091959 else (if b < 42 then 6139051684105324103461485 else 5023465822593153660136765))) else (if b < 46 then (if b < 44 then 4693787434806916796847124 else (if b < 45 then 4640613589368290131094021 else 4211058220964488833507440)) else (if b < 48 then (if b < 47 then 5525414680466388299681263 else 3628665437302030557471513) else (if b < 49 then 5476998445722150600131816 else 6298897294519908568239091))))))

theorem alpha_row_218 : alphaRow 218 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 218 380000000000000000000000000 alphaValues218
  · intro b
    fin_cases b
    · exact alpha_part_218_0
    · exact alpha_part_218_1
    · exact alpha_part_218_2
    · exact alpha_part_218_3
    · exact alpha_part_218_4
    · exact alpha_part_218_5
    · exact alpha_part_218_6
    · exact alpha_part_218_7
    · exact alpha_part_218_8
    · exact alpha_part_218_9
    · exact alpha_part_218_10
    · exact alpha_part_218_11
    · exact alpha_part_218_12
    · exact alpha_part_218_13
    · exact alpha_part_218_14
    · exact alpha_part_218_15
    · exact alpha_part_218_16
    · exact alpha_part_218_17
    · exact alpha_part_218_18
    · exact alpha_part_218_19
    · exact alpha_part_218_20
    · exact alpha_part_218_21
    · exact alpha_part_218_22
    · exact alpha_part_218_23
    · exact alpha_part_218_24
    · exact alpha_part_218_25
    · exact alpha_part_218_26
    · exact alpha_part_218_27
    · exact alpha_part_218_28
    · exact alpha_part_218_29
    · exact alpha_part_218_30
    · exact alpha_part_218_31
    · exact alpha_part_218_32
    · exact alpha_part_218_33
    · exact alpha_part_218_34
    · exact alpha_part_218_35
    · exact alpha_part_218_36
    · exact alpha_part_218_37
    · exact alpha_part_218_38
    · exact alpha_part_218_39
    · exact alpha_part_218_40
    · exact alpha_part_218_41
    · exact alpha_part_218_42
    · exact alpha_part_218_43
    · exact alpha_part_218_44
    · exact alpha_part_218_45
    · exact alpha_part_218_46
    · exact alpha_part_218_47
    · exact alpha_part_218_48
    · exact alpha_part_218_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
