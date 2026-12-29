module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized215 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1135845316160509932081196 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r491 col / rDen col % 65536) + 1102094717011014655477738 * (r985 col / rDen col % 65536))) + (1212838734728393377525320 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r501 col / rDen col % 65536) + 1184040666621308361374835 * (r995 col / rDen col % 65536))) + (1181899494919775205026938 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r511 col / rDen col % 65536) + 1196470373738900414780233 * (r1005 col / rDen col % 65536))) + (1265002927722051212936518 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r521 col / rDen col % 65536) + 1281553623968218940225451 * (r1015 col / rDen col % 65536))) + (988162107618657190747439 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r531 col / rDen col % 65536) + 1108070973921986479888836 * (r1025 col / rDen col % 65536))) + (1117106677931922724294924 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r541 col / rDen col % 65536) + 1312131072158727340028374 * (r1035 col / rDen col % 65536))) + (1187191254152935523290464 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r551 col / rDen col % 65536) + 1208323276779840570381600 * (r1045 col / rDen col % 65536))) + (1182923348237349292521208 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r561 col / rDen col % 65536) + 1048597874658275145285880 * (r1055 col / rDen col % 65536))) + (1201445138597657944915037 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r571 col / rDen col % 65536) + 1352138122384011395872668 * (r1065 col / rDen col % 65536))) + (1511569341597396074136115 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r581 col / rDen col % 65536) + 1298808369901122354433975 * (r1075 col / rDen col % 65536))) + (1205645479700549138686210 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r591 col / rDen col % 65536) + 1218521258568981755521090 * (r1085 col / rDen col % 65536))) + (1200212491940270874907776 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r601 col / rDen col % 65536) + 1223772938490599598071184 * (r1095 col / rDen col % 65536))) + (1126373423812353202322611 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r611 col / rDen col % 65536) + 1247398232034935715248920 * (r1105 col / rDen col % 65536))) + (1240173804194947986631296 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r621 col / rDen col % 65536) + 1219885271311558981915476 * (r1115 col / rDen col % 65536))) + (1251550204968638384139784 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r631 col / rDen col % 65536) + 1226809278309751065171526 * (r1125 col / rDen col % 65536))) + (1238590786819282425267058 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r641 col / rDen col % 65536) + 1221773011667342758187950 * (r1135 col / rDen col % 65536))) + (1325964574699378212134766 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r651 col / rDen col % 65536) + 1276850230625254610213600 * (r1145 col / rDen col % 65536))) + (1183238582732521616254852 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r661 col / rDen col % 65536) + 1193423972528842444144230 * (r1155 col / rDen col % 65536))) + (1200798187033010824258006 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r671 col / rDen col % 65536) + 1196894979498443947707436 * (r1165 col / rDen col % 65536))) + (1190542665138041009129966 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r681 col / rDen col % 65536) + 1195653477371332278870104 * (r1175 col / rDen col % 65536))) + (1194064397455995082393454 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r691 col / rDen col % 65536) + 1199543943084777586130750 * (r1185 col / rDen col % 65536))) + (1090195323376909090850520 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r701 col / rDen col % 65536) + 904716687520057808211155 * (r1195 col / rDen col % 65536))) + (1154760924140236032097156 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r711 col / rDen col % 65536) + 1317465712100114388023596 * (r1205 col / rDen col % 65536))) + (1279621756386865570776736 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r721 col / rDen col % 65536) + 1121769367439670740807896 * (r1215 col / rDen col % 65536))) + (1295312592989067297861181 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r731 col / rDen col % 65536) + 1105038579222146379929242 * (r1225 col / rDen col % 65536))) + (1278539745315132948526535 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r741 col / rDen col % 65536) + 1298520094928051999905038 * (r1235 col / rDen col % 65536))) + (747378010305955481530099 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r751 col / rDen col % 65536) + 739417955674256218859989 * (r1245 col / rDen col % 65536))) + (1164468786754511270884726 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r761 col / rDen col % 65536) + 1220306367873893935612075 * (r1255 col / rDen col % 65536))) + (1189932508955931263722471 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r771 col / rDen col % 65536) + 1231036799083814719338615 * (r1265 col / rDen col % 65536))) + (1228623825332097531408336 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r781 col / rDen col % 65536) + 1215092496000674169575336 * (r1275 col / rDen col % 65536))) + (1198490427092371165874476 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r791 col / rDen col % 65536) + 1193912306754229320489931 * (r1285 col / rDen col % 65536))) + (1082532041997171820468762 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r801 col / rDen col % 65536) + 1324900742134811359646038 * (r1295 col / rDen col % 65536))) + (1275253512815347816684128 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r811 col / rDen col % 65536) + 1375924410744337973091485 * (r1305 col / rDen col % 65536))) + (1219895310151608342223826 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r821 col / rDen col % 65536) + 1234496654446202964663876 * (r1315 col / rDen col % 65536))) + (1122994224095723526166376 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r831 col / rDen col % 65536) + 1127772225949758355947520 * (r1325 col / rDen col % 65536))) + (1249888614171017937802928 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r841 col / rDen col % 65536) + 1237182573278138226993432 * (r1335 col / rDen col % 65536))) + (1236938139217714089684712 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r851 col / rDen col % 65536) + 1244625746887548219969742 * (r1345 col / rDen col % 65536))) + (1197807455687212964736888 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r861 col / rDen col % 65536) + 1192453434128457066550464 * (r1355 col / rDen col % 65536))) + (1265362324376435406214793 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r871 col / rDen col % 65536) + 1258024442484583382297865 * (r1365 col / rDen col % 65536))) + (1205314021746811069521840 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r881 col / rDen col % 65536) + 1233226618520772665834131 * (r1375 col / rDen col % 65536))) + (1180492447491024679747936 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r891 col / rDen col % 65536) + 1209112638479649266204216 * (r1385 col / rDen col % 65536))) + (1129318535322877289269432 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r901 col / rDen col % 65536) + 1312174095542909375775088 * (r1395 col / rDen col % 65536))) + (1048755647327793586149389 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r911 col / rDen col % 65536) + 846677903758187655830002 * (r1405 col / rDen col % 65536))) + (1300944320633981117175051 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r921 col / rDen col % 65536) + 1152827291427979199314551 * (r1415 col / rDen col % 65536))) + (1011206742803786074680733 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r931 col / rDen col % 65536) + 1164049019791552480064917 * (r1425 col / rDen col % 65536))) + (1519560976288487656933378 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r941 col / rDen col % 65536) + 896740723488267988560066 * (r1435 col / rDen col % 65536))) + (1217175646734432856957769 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r951 col / rDen col % 65536) + 1100792086553181869760822 * (r1445 col / rDen col % 65536))) + (1171512815393819038402198 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r961 col / rDen col % 65536) + 1183441114296576202537714 * (r1455 col / rDen col % 65536))) + (1220312077046610101624346 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r971 col / rDen col % 65536) + 1205250383731732325383372 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177566606605082261843438300 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_215 (col : Nat) : specialized215 col = jrNat 215 col := by
  rfl

def alphaSpecial215 (b : Nat) : Nat :=
  sumNat (fun j => (specialized215 (20*b+j) - if 215 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_215 (b : Nat) : alphaPart 215 b = alphaSpecial215 b := by
  unfold alphaPart alphaSpecial215
  simp only [specialized_correct_215]

theorem alpha_part_215_0 : alphaPart 215 0 = 8791035455477377530673215 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_1 : alphaPart 215 1 = 5890540286276193295739174 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_2 : alphaPart 215 2 = 8816472837357981821784549 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_3 : alphaPart 215 3 = 7042756092572931362609611 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_4 : alphaPart 215 4 = 5801552014136648158379147 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_5 : alphaPart 215 5 = 5720128096379956342106198 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_6 : alphaPart 215 6 = 6256996113421111231922611 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_7 : alphaPart 215 7 = 7805879927135497270066358 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_8 : alphaPart 215 8 = 9535963857123999104448914 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_9 : alphaPart 215 9 = 9012875136040040197280032 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_10 : alphaPart 215 10 = 7373486347473608048673667 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_11 : alphaPart 215 11 = 7518067829861029995229354 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_12 : alphaPart 215 12 = 6703651365754454218211882 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_13 : alphaPart 215 13 = 6701007548021106702426599 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_14 : alphaPart 215 14 = 7119918375069831899772694 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_15 : alphaPart 215 15 = 7285252871430050710889780 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_16 : alphaPart 215 16 = 7951899435613399522858168 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_17 : alphaPart 215 17 = 6363146144867939377078170 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_18 : alphaPart 215 18 = 5317411783658976999696321 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_19 : alphaPart 215 19 = 4568219136227962496201168 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_20 : alphaPart 215 20 = 4721969759946467515012023 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_21 : alphaPart 215 21 = 8078553179622432437783285 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_22 : alphaPart 215 22 = 8465968144999409703958691 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_23 : alphaPart 215 23 = 7250494901487487848265916 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_24 : alphaPart 215 24 = 5920879130727012416848250 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_25 : alphaPart 215 25 = 7672837660305861097329778 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_26 : alphaPart 215 26 = 10824196886293832043902137 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_27 : alphaPart 215 27 = 8640560616356466343885857 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_28 : alphaPart 215 28 = 7347253757791732558962459 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_29 : alphaPart 215 29 = 7648502948130258555249862 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_30 : alphaPart 215 30 = 7653100419523072349961886 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_31 : alphaPart 215 31 = 7479830017959538741431630 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_32 : alphaPart 215 32 = 8918445497771240488896512 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_33 : alphaPart 215 33 = 6102784284189445730682961 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_34 : alphaPart 215 34 = 6713093238706422874428609 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_35 : alphaPart 215 35 = 6412575795381368268190465 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_36 : alphaPart 215 36 = 7814153025800228828308629 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_37 : alphaPart 215 37 = 6548433319709311441576485 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_38 : alphaPart 215 38 = 7518712940640814825152628 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_39 : alphaPart 215 39 = 7639706139140858909123154 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_40 : alphaPart 215 40 = 6791029941937217871656830 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_41 : alphaPart 215 41 = 9286966164496537642549390 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_42 : alphaPart 215 42 = 6074841227282902210434095 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_43 : alphaPart 215 43 = 6945753262665492274525183 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_44 : alphaPart 215 44 = 6689075882939478945605007 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_45 : alphaPart 215 45 = 6828249745542456899596233 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_46 : alphaPart 215 46 = 6622374725204914540955941 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_47 : alphaPart 215 47 = 7982315933942557110349505 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_48 : alphaPart 215 48 = 7343860625219307509444743 := by
  rw [alpha_special_eq_215]
  decide +kernel
theorem alpha_part_215_49 : alphaPart 215 49 = 6377035687399305344708223 := by
  rw [alpha_special_eq_215]
  decide +kernel

def alphaValues215 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8791035455477377530673215 else (if b < 2 then 5890540286276193295739174 else 8816472837357981821784549)) else (if b < 4 then 7042756092572931362609611 else (if b < 5 then 5801552014136648158379147 else 5720128096379956342106198))) else (if b < 9 then (if b < 7 then 6256996113421111231922611 else (if b < 8 then 7805879927135497270066358 else 9535963857123999104448914)) else (if b < 10 then 9012875136040040197280032 else (if b < 11 then 7373486347473608048673667 else 7518067829861029995229354)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6703651365754454218211882 else (if b < 14 then 6701007548021106702426599 else 7119918375069831899772694)) else (if b < 16 then 7285252871430050710889780 else (if b < 17 then 7951899435613399522858168 else 6363146144867939377078170))) else (if b < 21 then (if b < 19 then 5317411783658976999696321 else (if b < 20 then 4568219136227962496201168 else 4721969759946467515012023)) else (if b < 23 then (if b < 22 then 8078553179622432437783285 else 8465968144999409703958691) else (if b < 24 then 7250494901487487848265916 else 5920879130727012416848250))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7672837660305861097329778 else (if b < 27 then 10824196886293832043902137 else 8640560616356466343885857)) else (if b < 29 then 7347253757791732558962459 else (if b < 30 then 7648502948130258555249862 else 7653100419523072349961886))) else (if b < 34 then (if b < 32 then 7479830017959538741431630 else (if b < 33 then 8918445497771240488896512 else 6102784284189445730682961)) else (if b < 35 then 6713093238706422874428609 else (if b < 36 then 6412575795381368268190465 else 7814153025800228828308629)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6548433319709311441576485 else (if b < 39 then 7518712940640814825152628 else 7639706139140858909123154)) else (if b < 41 then 6791029941937217871656830 else (if b < 42 then 9286966164496537642549390 else 6074841227282902210434095))) else (if b < 46 then (if b < 44 then 6945753262665492274525183 else (if b < 45 then 6689075882939478945605007 else 6828249745542456899596233)) else (if b < 48 then (if b < 47 then 6622374725204914540955941 else 7982315933942557110349505) else (if b < 49 then 7343860625219307509444743 else 6377035687399305344708223))))))

theorem alpha_row_215 : alphaRow 215 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 215 380000000000000000000000000 alphaValues215
  · intro b
    fin_cases b
    · exact alpha_part_215_0
    · exact alpha_part_215_1
    · exact alpha_part_215_2
    · exact alpha_part_215_3
    · exact alpha_part_215_4
    · exact alpha_part_215_5
    · exact alpha_part_215_6
    · exact alpha_part_215_7
    · exact alpha_part_215_8
    · exact alpha_part_215_9
    · exact alpha_part_215_10
    · exact alpha_part_215_11
    · exact alpha_part_215_12
    · exact alpha_part_215_13
    · exact alpha_part_215_14
    · exact alpha_part_215_15
    · exact alpha_part_215_16
    · exact alpha_part_215_17
    · exact alpha_part_215_18
    · exact alpha_part_215_19
    · exact alpha_part_215_20
    · exact alpha_part_215_21
    · exact alpha_part_215_22
    · exact alpha_part_215_23
    · exact alpha_part_215_24
    · exact alpha_part_215_25
    · exact alpha_part_215_26
    · exact alpha_part_215_27
    · exact alpha_part_215_28
    · exact alpha_part_215_29
    · exact alpha_part_215_30
    · exact alpha_part_215_31
    · exact alpha_part_215_32
    · exact alpha_part_215_33
    · exact alpha_part_215_34
    · exact alpha_part_215_35
    · exact alpha_part_215_36
    · exact alpha_part_215_37
    · exact alpha_part_215_38
    · exact alpha_part_215_39
    · exact alpha_part_215_40
    · exact alpha_part_215_41
    · exact alpha_part_215_42
    · exact alpha_part_215_43
    · exact alpha_part_215_44
    · exact alpha_part_215_45
    · exact alpha_part_215_46
    · exact alpha_part_215_47
    · exact alpha_part_215_48
    · exact alpha_part_215_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
