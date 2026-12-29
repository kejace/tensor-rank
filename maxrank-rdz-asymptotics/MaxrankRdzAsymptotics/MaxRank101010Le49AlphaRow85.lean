module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized85 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1250330179438848525138706 * (r0 col / rDen col % 65536) + 1261669296467006227415396 * (r498 col / rDen col % 65536) + 1265865021288830570256562 * (r985 col / rDen col % 65536))) + (1204029926202446204099800 * (r10 col / rDen col % 65536) + 1217258904379547932002816 * (r508 col / rDen col % 65536) + 1174799331435449950753216 * (r995 col / rDen col % 65536))) + (1072205309716075284817860 * (r20 col / rDen col % 65536) + 1263939640382241663809552 * (r518 col / rDen col % 65536) + 1166067406595464602533520 * (r1005 col / rDen col % 65536))) + (1367978902672464142824796 * (r30 col / rDen col % 65536) + 1068208230336781818206668 * (r528 col / rDen col % 65536) + 860768893070879767709236 * (r1015 col / rDen col % 65536))) + (1235432396986493770512236 * (r40 col / rDen col % 65536) + 1092876016144005779938016 * (r538 col / rDen col % 65536) + 1193773713932552859483776 * (r1025 col / rDen col % 65536))) + (1179022974847915842220300 * (r50 col / rDen col % 65536) + 1118429149853829850712764 * (r548 col / rDen col % 65536) + 1241537322430003760787613 * (r1035 col / rDen col % 65536))) + (1166895694709714462798406 * (r60 col / rDen col % 65536) + 1109026309987793357288862 * (r558 col / rDen col % 65536) + 1248597264496532339861381 * (r1045 col / rDen col % 65536))) + (1217224913700722752832672 * (r70 col / rDen col % 65536) + 1193290181545082989547200 * (r568 col / rDen col % 65536) + 1165246614810360148057600 * (r1055 col / rDen col % 65536))) + (1213398637256303665301702 * (r80 col / rDen col % 65536) + 1202257198663980450132982 * (r578 col / rDen col % 65536) + 1138061342430325877914372 * (r1065 col / rDen col % 65536))) + (1278753704135207235148012 * (r90 col / rDen col % 65536) + 1014596056448327832813640 * (r588 col / rDen col % 65536) + 1128139912142356902502752 * (r1075 col / rDen col % 65536))) + (1233112998205502768522545 * (r100 col / rDen col % 65536) + 1201811606078573508542914 * (r598 col / rDen col % 65536) + 1177420585769265912290098 * (r1085 col / rDen col % 65536))) + (1234727224990947710440576 * (r110 col / rDen col % 65536) + 1199623075409732830557376 * (r608 col / rDen col % 65536) + 1115500719962694404207974 * (r1095 col / rDen col % 65536))) + (1271469441571469684700971 * (r120 col / rDen col % 65536) + 1404938556328511309507461 * (r618 col / rDen col % 65536) + 1275987867150356068064599 * (r1105 col / rDen col % 65536))) + (1253420323515191095114432 * (r130 col / rDen col % 65536) + 1066998089086982052167424 * (r628 col / rDen col % 65536) + 1181001886771518397955668 * (r1115 col / rDen col % 65536))) + (1194902085839709277604752 * (r140 col / rDen col % 65536) + 1208968888298509467468112 * (r638 col / rDen col % 65536) + 1208834639031372971258260 * (r1125 col / rDen col % 65536))) + (1247667748257399437768030 * (r150 col / rDen col % 65536) + 1166817098568764844486416 * (r648 col / rDen col % 65536) + 1187914829182127160941816 * (r1135 col / rDen col % 65536))) + (1529461364739282806163146 * (r160 col / rDen col % 65536) + 1103407639148144805470576 * (r658 col / rDen col % 65536) + 1074633012286916211428696 * (r1145 col / rDen col % 65536))) + (1361054595151140918273412 * (r170 col / rDen col % 65536) + 962023124631578888662528 * (r668 col / rDen col % 65536) + 1039326178001656440793984 * (r1155 col / rDen col % 65536))) + (1360773199887218317443694 * (r180 col / rDen col % 65536) + 1371535216024395507565900 * (r678 col / rDen col % 65536) + 1502351398231318225776298 * (r1165 col / rDen col % 65536))) + (1189354581504837340736121 * (r190 col / rDen col % 65536) + 1211191810181536275599686 * (r688 col / rDen col % 65536) + 1207204888768418537732998 * (r1175 col / rDen col % 65536))) + (1272698522730872475931694 * (r200 col / rDen col % 65536) + 1071899099842507284442018 * (r698 col / rDen col % 65536) + 1093231389145870232705767 * (r1185 col / rDen col % 65536))) + (1251348116034914363970040 * (r210 col / rDen col % 65536) + 1258634833543143568439856 * (r708 col / rDen col % 65536) + 1247157718802845829150746 * (r1195 col / rDen col % 65536))) + (1134800857100121637903930 * (r220 col / rDen col % 65536) + 1303708190548761183954858 * (r718 col / rDen col % 65536) + 1070666748401195908879369 * (r1205 col / rDen col % 65536))) + (1262181251014724499665416 * (r230 col / rDen col % 65536) + 1188854691109901647065136 * (r728 col / rDen col % 65536) + 1190539554898794312593526 * (r1215 col / rDen col % 65536))) + (1295669993520137934661536 * (r240 col / rDen col % 65536) + 1252609082945594832289296 * (r738 col / rDen col % 65536) + 1290278988420828787218944 * (r1225 col / rDen col % 65536))) + (1200545338023409103150831 * (r250 col / rDen col % 65536) + 1164836239806989793057469 * (r748 col / rDen col % 65536) + 1227065270400489500286811 * (r1235 col / rDen col % 65536))) + (1137111514402581590946614 * (r260 col / rDen col % 65536) + 1358002610600091313258768 * (r758 col / rDen col % 65536) + 1190859234923096080970080 * (r1245 col / rDen col % 65536))) + (1232400288455936778083776 * (r270 col / rDen col % 65536) + 1216585949787634870933676 * (r768 col / rDen col % 65536) + 1212901277751033438112576 * (r1255 col / rDen col % 65536))) + (1246351814127013105330996 * (r280 col / rDen col % 65536) + 1203891743296070263137721 * (r778 col / rDen col % 65536) + 1199512038105345156666772 * (r1265 col / rDen col % 65536))) + (1098409866426360267172878 * (r290 col / rDen col % 65536) + 1124207829356434985077994 * (r788 col / rDen col % 65536) + 1379792905613192234309355 * (r1275 col / rDen col % 65536))) + (1182176552522138352284776 * (r300 col / rDen col % 65536) + 1196039678210157631183516 * (r798 col / rDen col % 65536) + 1242679572852892599589366 * (r1285 col / rDen col % 65536))) + (1169300903373569297178985 * (r310 col / rDen col % 65536) + 1116415913396653236118495 * (r808 col / rDen col % 65536) + 1252658617340624057011655 * (r1295 col / rDen col % 65536))) + (1261108253261334580402848 * (r320 col / rDen col % 65536) + 1131891176378966877548096 * (r818 col / rDen col % 65536) + 1073455502921126258133786 * (r1305 col / rDen col % 65536))) + (1283563403709346659867274 * (r330 col / rDen col % 65536) + 1138913326640514950165108 * (r828 col / rDen col % 65536) + 899569899896127612080482 * (r1315 col / rDen col % 65536))) + (1552303783983160351172776 * (r340 col / rDen col % 65536) + 1200530594886388532354126 * (r838 col / rDen col % 65536) + 1196919761419212094203628 * (r1325 col / rDen col % 65536))) + (1182482264666852162316752 * (r350 col / rDen col % 65536) + 1190435448473282733962088 * (r848 col / rDen col % 65536) + 1226212635765719526096648 * (r1335 col / rDen col % 65536))) + (1197570308999861750235988 * (r360 col / rDen col % 65536) + 1192505988870927529086388 * (r858 col / rDen col % 65536) + 1235946299370674654800137 * (r1345 col / rDen col % 65536))) + (1024663350013175673193329 * (r370 col / rDen col % 65536) + 1407100401362228113784901 * (r868 col / rDen col % 65536) + 875835604383996168476501 * (r1355 col / rDen col % 65536))) + (1133744533673009855948029 * (r380 col / rDen col % 65536) + 1185000414425224753065417 * (r878 col / rDen col % 65536) + 1246468055683263722706229 * (r1365 col / rDen col % 65536))) + (1214244285168920371054288 * (r390 col / rDen col % 65536) + 1212799207560562868798592 * (r888 col / rDen col % 65536) + 1265065693988690231081704 * (r1375 col / rDen col % 65536))) + (1183647665861051088084736 * (r400 col / rDen col % 65536) + 1291238715493495273637152 * (r898 col / rDen col % 65536) + 1196018315332796459343736 * (r1385 col / rDen col % 65536))) + (1438353483710017114827424 * (r410 col / rDen col % 65536) + 1162401961540853953032016 * (r908 col / rDen col % 65536) + 1111035709506377745357856 * (r1395 col / rDen col % 65536))) + (1293065288717487858817749 * (r420 col / rDen col % 65536) + 1338688550777747514610798 * (r918 col / rDen col % 65536) + 1306480536649417787290870 * (r1405 col / rDen col % 65536))) + (1315470715766131268281492 * (r430 col / rDen col % 65536) + 1169471610244301493824886 * (r928 col / rDen col % 65536) + 1181803799766386676231736 * (r1415 col / rDen col % 65536))) + (1207226285449848626186401 * (r440 col / rDen col % 65536) + 1107502695892948906361155 * (r938 col / rDen col % 65536) + 1209783969994101409447651 * (r1425 col / rDen col % 65536))) + (1296087666188831241888019 * (r450 col / rDen col % 65536) + 952063464728545998613180 * (r948 col / rDen col % 65536) + 1153381160914078622169844 * (r1435 col / rDen col % 65536))) + (1211842493065020133178076 * (r460 col / rDen col % 65536) + 1216964175058743945095636 * (r958 col / rDen col % 65536) + 1322498901621642505312176 * (r1445 col / rDen col % 65536))) + (1198859791618260935084074 * (r470 col / rDen col % 65536) + 1071878374468674363617530 * (r968 col / rDen col % 65536) + 1216567573154476056113449 * (r1455 col / rDen col % 65536))) + (1197466795229412256250186 * (r480 col / rDen col % 65536) + 1269528754614143681093426 * (r978 col / rDen col % 65536) + 1196983972048874051592701 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 176933781938830782893283189 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_85 (col : Nat) : specialized85 col = jrNat 85 col := by
  rfl

def alphaSpecial85 (b : Nat) : Nat :=
  sumNat (fun j => (specialized85 (20*b+j) - if 85 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_85 (b : Nat) : alphaPart 85 b = alphaSpecial85 b := by
  unfold alphaPart alphaSpecial85
  simp only [specialized_correct_85]

theorem alpha_part_85_0 : alphaPart 85 0 = 5364013597424911633041018 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_1 : alphaPart 85 1 = 5264070410897600398441746 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_2 : alphaPart 85 2 = 4439092258131446840713206 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_3 : alphaPart 85 3 = 4244234717929976565140421 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_4 : alphaPart 85 4 = 7126709710328065981537831 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_5 : alphaPart 85 5 = 3139513808865225239318588 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_6 : alphaPart 85 6 = 5758831677152056770103577 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_7 : alphaPart 85 7 = 5951261601370852603396540 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_8 : alphaPart 85 8 = 6194722851412441721539419 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_9 : alphaPart 85 9 = 6704843578897139147538612 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_10 : alphaPart 85 10 = 5346912899412092496617276 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_11 : alphaPart 85 11 = 6829834530964117916044964 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_12 : alphaPart 85 12 = 5372887947272317570540463 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_13 : alphaPart 85 13 = 7089392601955495970697005 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_14 : alphaPart 85 14 = 6201960752512018952553849 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_15 : alphaPart 85 15 = 5585229020173246088259971 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_16 : alphaPart 85 16 = 6220085177722551538261835 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_17 : alphaPart 85 17 = 8122232674963646141770808 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_18 : alphaPart 85 18 = 5218750718096856580451894 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_19 : alphaPart 85 19 = 6003322129813014270931823 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_20 : alphaPart 85 20 = 5911304938621296127690570 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_21 : alphaPart 85 21 = 6989785380617532607645440 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_22 : alphaPart 85 22 = 6077662002830369019963358 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_23 : alphaPart 85 23 = 4878637302018821736397392 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_24 : alphaPart 85 24 = 5776081846572939198953919 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_25 : alphaPart 85 25 = 6180097412955304611183871 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_26 : alphaPart 85 26 = 4871214082476042533384108 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_27 : alphaPart 85 27 = 6569145302591735794406975 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_28 : alphaPart 85 28 = 6343726012010944463252982 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_29 : alphaPart 85 29 = 4139053110646297292326352 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_30 : alphaPart 85 30 = 6914744631567955967098067 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_31 : alphaPart 85 31 = 6915513159353716059245190 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_32 : alphaPart 85 32 = 6343174997943911274706412 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_33 : alphaPart 85 33 = 6193120318874785650403127 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_34 : alphaPart 85 34 = 5623360262991270629956118 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_35 : alphaPart 85 35 = 6244464190731079964144058 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_36 : alphaPart 85 36 = 5852273758281106466270089 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_37 : alphaPart 85 37 = 5164393345620322003062144 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_38 : alphaPart 85 38 = 7590867044690817880604427 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_39 : alphaPart 85 39 = 6393988871759435499691817 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_40 : alphaPart 85 40 = 4507108970356252709950890 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_41 : alphaPart 85 41 = 6144444776669559086701850 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_42 : alphaPart 85 42 = 6753347493315662756952511 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_43 : alphaPart 85 43 = 5360856379262727348978766 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_44 : alphaPart 85 44 = 6862650323542617502412552 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_45 : alphaPart 85 45 = 5896711848140560471377164 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_46 : alphaPart 85 46 = 6767309044333229273639735 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_47 : alphaPart 85 47 = 5679411376072792185119450 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_48 : alphaPart 85 48 = 6799393632805462423984439 := by
  rw [alpha_special_eq_85]
  decide +kernel
theorem alpha_part_85_49 : alphaPart 85 49 = 4803624243629504834211342 := by
  rw [alpha_special_eq_85]
  decide +kernel

def alphaValues85 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5364013597424911633041018 else (if b < 2 then 5264070410897600398441746 else 4439092258131446840713206)) else (if b < 4 then 4244234717929976565140421 else (if b < 5 then 7126709710328065981537831 else 3139513808865225239318588))) else (if b < 9 then (if b < 7 then 5758831677152056770103577 else (if b < 8 then 5951261601370852603396540 else 6194722851412441721539419)) else (if b < 10 then 6704843578897139147538612 else (if b < 11 then 5346912899412092496617276 else 6829834530964117916044964)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5372887947272317570540463 else (if b < 14 then 7089392601955495970697005 else 6201960752512018952553849)) else (if b < 16 then 5585229020173246088259971 else (if b < 17 then 6220085177722551538261835 else 8122232674963646141770808))) else (if b < 21 then (if b < 19 then 5218750718096856580451894 else (if b < 20 then 6003322129813014270931823 else 5911304938621296127690570)) else (if b < 23 then (if b < 22 then 6989785380617532607645440 else 6077662002830369019963358) else (if b < 24 then 4878637302018821736397392 else 5776081846572939198953919))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6180097412955304611183871 else (if b < 27 then 4871214082476042533384108 else 6569145302591735794406975)) else (if b < 29 then 6343726012010944463252982 else (if b < 30 then 4139053110646297292326352 else 6914744631567955967098067))) else (if b < 34 then (if b < 32 then 6915513159353716059245190 else (if b < 33 then 6343174997943911274706412 else 6193120318874785650403127)) else (if b < 35 then 5623360262991270629956118 else (if b < 36 then 6244464190731079964144058 else 5852273758281106466270089)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5164393345620322003062144 else (if b < 39 then 7590867044690817880604427 else 6393988871759435499691817)) else (if b < 41 then 4507108970356252709950890 else (if b < 42 then 6144444776669559086701850 else 6753347493315662756952511))) else (if b < 46 then (if b < 44 then 5360856379262727348978766 else (if b < 45 then 6862650323542617502412552 else 5896711848140560471377164)) else (if b < 48 then (if b < 47 then 6767309044333229273639735 else 5679411376072792185119450) else (if b < 49 then 6799393632805462423984439 else 4803624243629504834211342))))))

theorem alpha_row_85 : alphaRow 85 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 85 380000000000000000000000000 alphaValues85
  · intro b
    fin_cases b
    · exact alpha_part_85_0
    · exact alpha_part_85_1
    · exact alpha_part_85_2
    · exact alpha_part_85_3
    · exact alpha_part_85_4
    · exact alpha_part_85_5
    · exact alpha_part_85_6
    · exact alpha_part_85_7
    · exact alpha_part_85_8
    · exact alpha_part_85_9
    · exact alpha_part_85_10
    · exact alpha_part_85_11
    · exact alpha_part_85_12
    · exact alpha_part_85_13
    · exact alpha_part_85_14
    · exact alpha_part_85_15
    · exact alpha_part_85_16
    · exact alpha_part_85_17
    · exact alpha_part_85_18
    · exact alpha_part_85_19
    · exact alpha_part_85_20
    · exact alpha_part_85_21
    · exact alpha_part_85_22
    · exact alpha_part_85_23
    · exact alpha_part_85_24
    · exact alpha_part_85_25
    · exact alpha_part_85_26
    · exact alpha_part_85_27
    · exact alpha_part_85_28
    · exact alpha_part_85_29
    · exact alpha_part_85_30
    · exact alpha_part_85_31
    · exact alpha_part_85_32
    · exact alpha_part_85_33
    · exact alpha_part_85_34
    · exact alpha_part_85_35
    · exact alpha_part_85_36
    · exact alpha_part_85_37
    · exact alpha_part_85_38
    · exact alpha_part_85_39
    · exact alpha_part_85_40
    · exact alpha_part_85_41
    · exact alpha_part_85_42
    · exact alpha_part_85_43
    · exact alpha_part_85_44
    · exact alpha_part_85_45
    · exact alpha_part_85_46
    · exact alpha_part_85_47
    · exact alpha_part_85_48
    · exact alpha_part_85_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
