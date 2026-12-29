module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized295 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1105609552413668739584386 * (r2 col / rDen col % 65536) + 1264991827753364978306286 * (r499 col / rDen col % 65536) + 1057895240728460785848127 * (r985 col / rDen col % 65536))) + (1201247260681903419556640 * (r12 col / rDen col % 65536) + 1201322801181994332752600 * (r509 col / rDen col % 65536) + 1257759517319175249795980 * (r995 col / rDen col % 65536))) + (1163687369488939156234132 * (r22 col / rDen col % 65536) + 1289805919822530144526922 * (r519 col / rDen col % 65536) + 1188077070352407987911842 * (r1005 col / rDen col % 65536))) + (1161435008971470981543520 * (r32 col / rDen col % 65536) + 1292185117517323669092226 * (r529 col / rDen col % 65536) + 1147418487649909652652976 * (r1015 col / rDen col % 65536))) + (1167381887819935953150197 * (r42 col / rDen col % 65536) + 1301671598671554148960956 * (r539 col / rDen col % 65536) + 1189946673120227477652396 * (r1025 col / rDen col % 65536))) + (1189658180112263997321372 * (r52 col / rDen col % 65536) + 1115655629161942302055752 * (r549 col / rDen col % 65536) + 1230582759162614139037022 * (r1035 col / rDen col % 65536))) + (1414715091939529354592922 * (r62 col / rDen col % 65536) + 1211859974149431837252044 * (r559 col / rDen col % 65536) + 1214630872781404889111934 * (r1045 col / rDen col % 65536))) + (1240574589497564160555070 * (r72 col / rDen col % 65536) + 1227243318456311287348388 * (r569 col / rDen col % 65536) + 1404068125978676238396094 * (r1055 col / rDen col % 65536))) + (1199231083902590967516895 * (r82 col / rDen col % 65536) + 1200867809116116035629068 * (r579 col / rDen col % 65536) + 1394524620433928669179444 * (r1065 col / rDen col % 65536))) + (1321746491814586351504375 * (r92 col / rDen col % 65536) + 1258811580721545681779365 * (r589 col / rDen col % 65536) + 1242432599062385005934635 * (r1075 col / rDen col % 65536))) + (1180874999743853233170268 * (r102 col / rDen col % 65536) + 1192949549343498535284697 * (r599 col / rDen col % 65536) + 1290978270500669804991708 * (r1085 col / rDen col % 65536))) + (1206515558508315566813376 * (r112 col / rDen col % 65536) + 1204548089225578751422976 * (r609 col / rDen col % 65536) + 1213032796249156071554712 * (r1095 col / rDen col % 65536))) + (1270867355175268666827911 * (r122 col / rDen col % 65536) + 1123731576452453317094536 * (r619 col / rDen col % 65536) + 1180058816072494476915640 * (r1105 col / rDen col % 65536))) + (946027480588726995629312 * (r132 col / rDen col % 65536) + 1288242377278083164971136 * (r629 col / rDen col % 65536) + 1116720780267158550434216 * (r1115 col / rDen col % 65536))) + (1187388143956572278830120 * (r142 col / rDen col % 65536) + 1211704997079574447596976 * (r639 col / rDen col % 65536) + 1199889486777900911413726 * (r1125 col / rDen col % 65536))) + (1119854663085916276770938 * (r152 col / rDen col % 65536) + 1242551502016973581454524 * (r649 col / rDen col % 65536) + 1170351219265764110819110 * (r1135 col / rDen col % 65536))) + (1226295414202057129025936 * (r162 col / rDen col % 65536) + 1355092009169387911972416 * (r659 col / rDen col % 65536) + 1219006407715468688685312 * (r1145 col / rDen col % 65536))) + (1259182406731835235521224 * (r172 col / rDen col % 65536) + 1342578701525697773711512 * (r669 col / rDen col % 65536) + 1239254886618605331394668 * (r1155 col / rDen col % 65536))) + (1203018669436205788577224 * (r182 col / rDen col % 65536) + 1333488190091437340460808 * (r679 col / rDen col % 65536) + 1200181824530545791250832 * (r1165 col / rDen col % 65536))) + (1123000062585497898711526 * (r192 col / rDen col % 65536) + 1227531284013478813944596 * (r689 col / rDen col % 65536) + 1146888803265916848410296 * (r1175 col / rDen col % 65536))) + (1277159217990732412390858 * (r202 col / rDen col % 65536) + 1256608095553112363653604 * (r699 col / rDen col % 65536) + 1252000924536863150164282 * (r1185 col / rDen col % 65536))) + (1204423085534702944191512 * (r212 col / rDen col % 65536) + 1350249003829255331998152 * (r709 col / rDen col % 65536) + 1197388995715868807536827 * (r1195 col / rDen col % 65536))) + (1175793836098023287254568 * (r222 col / rDen col % 65536) + 1107097190397909320550860 * (r719 col / rDen col % 65536) + 1275318303108359429801144 * (r1205 col / rDen col % 65536))) + (1145888055430182441111208 * (r232 col / rDen col % 65536) + 1137254189906115560408944 * (r729 col / rDen col % 65536) + 1286641005666392379096310 * (r1215 col / rDen col % 65536))) + (1216788843794816570965766 * (r242 col / rDen col % 65536) + 1152911911688240821991106 * (r739 col / rDen col % 65536) + 1199469882654484018018764 * (r1225 col / rDen col % 65536))) + (1117560188925290226194991 * (r252 col / rDen col % 65536) + 1235141729664023768724498 * (r749 col / rDen col % 65536) + 1091336739731638046138846 * (r1235 col / rDen col % 65536))) + (847013499009732884573417 * (r262 col / rDen col % 65536) + 1811722864087858134062295 * (r759 col / rDen col % 65536) + 840771801430851331768047 * (r1245 col / rDen col % 65536))) + (1253189963515257674838076 * (r272 col / rDen col % 65536) + 1197346915683290808524226 * (r769 col / rDen col % 65536) + 1197594648967204942339198 * (r1255 col / rDen col % 65536))) + (1171154745128541640378981 * (r282 col / rDen col % 65536) + 1185626870103411548917681 * (r779 col / rDen col % 65536) + 1252896850652785932487957 * (r1265 col / rDen col % 65536))) + (1195170722193501408757062 * (r292 col / rDen col % 65536) + 1226080044705424049552610 * (r789 col / rDen col % 65536) + 1204619635746513274793387 * (r1275 col / rDen col % 65536))) + (1166371431077066799055156 * (r302 col / rDen col % 65536) + 1223617999588827208607236 * (r799 col / rDen col % 65536) + 1147702357419754136769229 * (r1285 col / rDen col % 65536))) + (1181104683064371474306907 * (r312 col / rDen col % 65536) + 1132014947950682964025159 * (r809 col / rDen col % 65536) + 1234453612332440132526253 * (r1295 col / rDen col % 65536))) + (1233900908991749667468928 * (r322 col / rDen col % 65536) + 1283636754862593633230304 * (r819 col / rDen col % 65536) + 1271807619629837441592460 * (r1305 col / rDen col % 65536))) + (1181245099322758510762646 * (r332 col / rDen col % 65536) + 1248301959015422976141384 * (r829 col / rDen col % 65536) + 1144399657326937324794636 * (r1315 col / rDen col % 65536))) + (1271895265220349606865926 * (r342 col / rDen col % 65536) + 1435682026814648800485376 * (r839 col / rDen col % 65536) + 1268394013718677161373696 * (r1325 col / rDen col % 65536))) + (1124595647309653808545076 * (r352 col / rDen col % 65536) + 1228436981967979688947464 * (r849 col / rDen col % 65536) + 1150753594525281267091626 * (r1335 col / rDen col % 65536))) + (1191184613017662162354304 * (r362 col / rDen col % 65536) + 1217720104830752778841900 * (r859 col / rDen col % 65536) + 1186315775383383010267744 * (r1345 col / rDen col % 65536))) + (1175176382405597526048389 * (r372 col / rDen col % 65536) + 1371345471166064265721832 * (r869 col / rDen col % 65536) + 1158924421632172330942088 * (r1355 col / rDen col % 65536))) + (1228570209051165779648560 * (r382 col / rDen col % 65536) + 1250608737913662862241073 * (r879 col / rDen col % 65536) + 1226016042911160518957104 * (r1365 col / rDen col % 65536))) + (1205893198216679064571888 * (r392 col / rDen col % 65536) + 1206456922311200660682256 * (r889 col / rDen col % 65536) + 1229329819353012309227191 * (r1375 col / rDen col % 65536))) + (1447905210687325838472064 * (r402 col / rDen col % 65536) + 1207866655361957102030080 * (r899 col / rDen col % 65536) + 1207355627433085917522528 * (r1385 col / rDen col % 65536))) + (1202284912632006405040420 * (r412 col / rDen col % 65536) + 1067505215452923229237024 * (r909 col / rDen col % 65536) + 1217538878113685647432264 * (r1395 col / rDen col % 65536))) + (1206191853009899266288303 * (r422 col / rDen col % 65536) + 1462045389792998212709674 * (r919 col / rDen col % 65536) + 1202742560332052252965030 * (r1405 col / rDen col % 65536))) + (1146206500517522741694562 * (r432 col / rDen col % 65536) + 1114437031541343539346053 * (r929 col / rDen col % 65536) + 1247162276970922879103338 * (r1415 col / rDen col % 65536))) + (1276767900567315087383203 * (r442 col / rDen col % 65536) + 1254516575044935870198553 * (r939 col / rDen col % 65536) + 1224324108619424309242027 * (r1425 col / rDen col % 65536))) + (1497793221234327975244795 * (r452 col / rDen col % 65536) + 803840840690574733522081 * (r949 col / rDen col % 65536) + 918617090531849975407131 * (r1435 col / rDen col % 65536))) + (1207937510617986662615970 * (r462 col / rDen col % 65536) + 1206220017999081822953814 * (r959 col / rDen col % 65536) + 1221879974856092144138444 * (r1445 col / rDen col % 65536))) + (1471880273239915294982002 * (r472 col / rDen col % 65536) + 1331894095567097390332492 * (r969 col / rDen col % 65536) + 1388043131957661685097830 * (r1455 col / rDen col % 65536))) + (1244361632771847286250016 * (r482 col / rDen col % 65536) + 1190154377853241420495096 * (r979 col / rDen col % 65536) + 1197487288561233797061568 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178881880552998089758491128 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_295 (col : Nat) : specialized295 col = jrNat 295 col := by
  rfl

def alphaSpecial295 (b : Nat) : Nat :=
  sumNat (fun j => (specialized295 (20*b+j) - if 295 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_295 (b : Nat) : alphaPart 295 b = alphaSpecial295 b := by
  unfold alphaPart alphaSpecial295
  simp only [specialized_correct_295]

theorem alpha_part_295_0 : alphaPart 295 0 = 5477043047264633205846600 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_1 : alphaPart 295 1 = 5671996020632422610263900 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_2 : alphaPart 295 2 = 7014770185074707109598506 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_3 : alphaPart 295 3 = 8704005601024310105255237 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_4 : alphaPart 295 4 = 4634906921922126382376653 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_5 : alphaPart 295 5 = 6195334666171308126525238 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_6 : alphaPart 295 6 = 7888541987113099651408070 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_7 : alphaPart 295 7 = 5413391732802629252271766 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_8 : alphaPart 295 8 = 6958092159958374649833198 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_9 : alphaPart 295 9 = 7755361739855412119121733 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_10 : alphaPart 295 10 = 6005667051821560482722786 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_11 : alphaPart 295 11 = 5848252958653704570528958 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_12 : alphaPart 295 12 = 6093114861980838519338830 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_13 : alphaPart 295 13 = 8018768003069268344445846 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_14 : alphaPart 295 14 = 6390057807637095792241401 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_15 : alphaPart 295 15 = 4926683101002658965216028 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_16 : alphaPart 295 16 = 5926498920135074652702121 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_17 : alphaPart 295 17 = 7607268921647723807067874 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_18 : alphaPart 295 18 = 7718261349366696849690927 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_19 : alphaPart 295 19 = 6331757297220046107388548 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_20 : alphaPart 295 20 = 5621646992519615031896024 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_21 : alphaPart 295 21 = 5505285825891440673748856 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_22 : alphaPart 295 22 = 8801250037288240553917983 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_23 : alphaPart 295 23 = 6299470604724089122530472 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_24 : alphaPart 295 24 = 6470833261023573499290276 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_25 : alphaPart 295 25 = 5653949709673454575539167 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_26 : alphaPart 295 26 = 6110528558595073567129955 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_27 : alphaPart 295 27 = 5829532371450043719712381 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_28 : alphaPart 295 28 = 6073539588380978456195523 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_29 : alphaPart 295 29 = 6399390314689885900055517 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_30 : alphaPart 295 30 = 5321181641652722679219777 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_31 : alphaPart 295 31 = 7282719177902019408373013 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_32 : alphaPart 295 32 = 5522894171023331568876919 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_33 : alphaPart 295 33 = 4947410300604529449128800 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_34 : alphaPart 295 34 = 5777855956637895564146824 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_35 : alphaPart 295 35 = 4445382431105299619209416 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_36 : alphaPart 295 36 = 7444469380371291296186427 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_37 : alphaPart 295 37 = 6343034322758444642799239 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_38 : alphaPart 295 38 = 1916713467246931514244125 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_39 : alphaPart 295 39 = 5553645375783715411200058 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_40 : alphaPart 295 40 = 7160892221359913444621895 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_41 : alphaPart 295 41 = 7699040808567648461382091 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_42 : alphaPart 295 42 = 4485463014337112473741463 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_43 : alphaPart 295 43 = 7489338860542797622907829 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_44 : alphaPart 295 44 = 7745115845955023350546282 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_45 : alphaPart 295 45 = 6272974471665053739173364 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_46 : alphaPart 295 46 = 6221032668287779741023266 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_47 : alphaPart 295 47 = 7439196159664852885481879 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_48 : alphaPart 295 48 = 4116415472293565106566395 := by
  rw [alpha_special_eq_295]
  decide +kernel
theorem alpha_part_295_49 : alphaPart 295 49 = 6121988157942157047411243 := by
  rw [alpha_special_eq_295]
  decide +kernel

def alphaValues295 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5477043047264633205846600 else (if b < 2 then 5671996020632422610263900 else 7014770185074707109598506)) else (if b < 4 then 8704005601024310105255237 else (if b < 5 then 4634906921922126382376653 else 6195334666171308126525238))) else (if b < 9 then (if b < 7 then 7888541987113099651408070 else (if b < 8 then 5413391732802629252271766 else 6958092159958374649833198)) else (if b < 10 then 7755361739855412119121733 else (if b < 11 then 6005667051821560482722786 else 5848252958653704570528958)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6093114861980838519338830 else (if b < 14 then 8018768003069268344445846 else 6390057807637095792241401)) else (if b < 16 then 4926683101002658965216028 else (if b < 17 then 5926498920135074652702121 else 7607268921647723807067874))) else (if b < 21 then (if b < 19 then 7718261349366696849690927 else (if b < 20 then 6331757297220046107388548 else 5621646992519615031896024)) else (if b < 23 then (if b < 22 then 5505285825891440673748856 else 8801250037288240553917983) else (if b < 24 then 6299470604724089122530472 else 6470833261023573499290276))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5653949709673454575539167 else (if b < 27 then 6110528558595073567129955 else 5829532371450043719712381)) else (if b < 29 then 6073539588380978456195523 else (if b < 30 then 6399390314689885900055517 else 5321181641652722679219777))) else (if b < 34 then (if b < 32 then 7282719177902019408373013 else (if b < 33 then 5522894171023331568876919 else 4947410300604529449128800)) else (if b < 35 then 5777855956637895564146824 else (if b < 36 then 4445382431105299619209416 else 7444469380371291296186427)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6343034322758444642799239 else (if b < 39 then 1916713467246931514244125 else 5553645375783715411200058)) else (if b < 41 then 7160892221359913444621895 else (if b < 42 then 7699040808567648461382091 else 4485463014337112473741463))) else (if b < 46 then (if b < 44 then 7489338860542797622907829 else (if b < 45 then 7745115845955023350546282 else 6272974471665053739173364)) else (if b < 48 then (if b < 47 then 6221032668287779741023266 else 7439196159664852885481879) else (if b < 49 then 4116415472293565106566395 else 6121988157942157047411243))))))

theorem alpha_row_295 : alphaRow 295 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 295 380000000000000000000000000 alphaValues295
  · intro b
    fin_cases b
    · exact alpha_part_295_0
    · exact alpha_part_295_1
    · exact alpha_part_295_2
    · exact alpha_part_295_3
    · exact alpha_part_295_4
    · exact alpha_part_295_5
    · exact alpha_part_295_6
    · exact alpha_part_295_7
    · exact alpha_part_295_8
    · exact alpha_part_295_9
    · exact alpha_part_295_10
    · exact alpha_part_295_11
    · exact alpha_part_295_12
    · exact alpha_part_295_13
    · exact alpha_part_295_14
    · exact alpha_part_295_15
    · exact alpha_part_295_16
    · exact alpha_part_295_17
    · exact alpha_part_295_18
    · exact alpha_part_295_19
    · exact alpha_part_295_20
    · exact alpha_part_295_21
    · exact alpha_part_295_22
    · exact alpha_part_295_23
    · exact alpha_part_295_24
    · exact alpha_part_295_25
    · exact alpha_part_295_26
    · exact alpha_part_295_27
    · exact alpha_part_295_28
    · exact alpha_part_295_29
    · exact alpha_part_295_30
    · exact alpha_part_295_31
    · exact alpha_part_295_32
    · exact alpha_part_295_33
    · exact alpha_part_295_34
    · exact alpha_part_295_35
    · exact alpha_part_295_36
    · exact alpha_part_295_37
    · exact alpha_part_295_38
    · exact alpha_part_295_39
    · exact alpha_part_295_40
    · exact alpha_part_295_41
    · exact alpha_part_295_42
    · exact alpha_part_295_43
    · exact alpha_part_295_44
    · exact alpha_part_295_45
    · exact alpha_part_295_46
    · exact alpha_part_295_47
    · exact alpha_part_295_48
    · exact alpha_part_295_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
