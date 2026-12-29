module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized667 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1311472607965787081332336 * (r6 col / rDen col % 65536) + 1331652956830799266193128 * (r496 col / rDen col % 65536) + 1432005296273549000145496 * (r987 col / rDen col % 65536))) + (1212640283706064750374450 * (r16 col / rDen col % 65536) + 1253116018981058658527952 * (r506 col / rDen col % 65536) + 1225876500941613040576232 * (r997 col / rDen col % 65536))) + (1166644506635152355052771 * (r26 col / rDen col % 65536) + 1257151047794355434883691 * (r516 col / rDen col % 65536) + 1158833878846050437241313 * (r1007 col / rDen col % 65536))) + (1216329810474204866228580 * (r36 col / rDen col % 65536) + 1198036587774211314528600 * (r526 col / rDen col % 65536) + 1065939064528551904423622 * (r1017 col / rDen col % 65536))) + (1285246714146719545222860 * (r46 col / rDen col % 65536) + 1030992676135127638004656 * (r536 col / rDen col % 65536) + 993985153543240180956196 * (r1027 col / rDen col % 65536))) + (1144946008494956167385152 * (r56 col / rDen col % 65536) + 1268424566938020981055000 * (r546 col / rDen col % 65536) + 1083290205002032708397152 * (r1037 col / rDen col % 65536))) + (1105888487512917067039851 * (r66 col / rDen col % 65536) + 1269453414348917429239851 * (r556 col / rDen col % 65536) + 1175390235328798482650705 * (r1047 col / rDen col % 65536))) + (1177256147127310082707326 * (r76 col / rDen col % 65536) + 1196214120780854924040366 * (r566 col / rDen col % 65536) + 1212037413080426191052036 * (r1057 col / rDen col % 65536))) + (1166268849718503442237826 * (r86 col / rDen col % 65536) + 1245380552669024476131626 * (r576 col / rDen col % 65536) + 1027500907707647121821876 * (r1067 col / rDen col % 65536))) + (1207283899188969310967503 * (r96 col / rDen col % 65536) + 1210671941463217332597717 * (r586 col / rDen col % 65536) + 1199362403958578235530803 * (r1077 col / rDen col % 65536))) + (1284055773997146196213885 * (r106 col / rDen col % 65536) + 1182304788048000355428526 * (r596 col / rDen col % 65536) + 1159172008190595007868326 * (r1087 col / rDen col % 65536))) + (1092717391610710540273402 * (r116 col / rDen col % 65536) + 804915559065626397942044 * (r606 col / rDen col % 65536) + 1315376380977560777740888 * (r1097 col / rDen col % 65536))) + (1273958982796225753853788 * (r126 col / rDen col % 65536) + 1297769513953484979003496 * (r616 col / rDen col % 65536) + 1278113356374123662610886 * (r1107 col / rDen col % 65536))) + (1241394133469305204372460 * (r136 col / rDen col % 65536) + 1249324585561588088382410 * (r626 col / rDen col % 65536) + 1419533227648620269007182 * (r1117 col / rDen col % 65536))) + (1247621040369683996263412 * (r146 col / rDen col % 65536) + 1314508914492752295020619 * (r636 col / rDen col % 65536) + 1223867732985717890032764 * (r1127 col / rDen col % 65536))) + (1149554105787855652748392 * (r156 col / rDen col % 65536) + 1195438417421907127785281 * (r646 col / rDen col % 65536) + 1281480795861424507276456 * (r1137 col / rDen col % 65536))) + (1306766409442568370922144 * (r166 col / rDen col % 65536) + 1160668960880434582270144 * (r656 col / rDen col % 65536) + 1155046130030570849400910 * (r1147 col / rDen col % 65536))) + (1248840033572200444123882 * (r176 col / rDen col % 65536) + 1165736100866241454461460 * (r666 col / rDen col % 65536) + 1089111222062484973844680 * (r1157 col / rDen col % 65536))) + (1360617674549445984003088 * (r186 col / rDen col % 65536) + 1371936370745681617749826 * (r676 col / rDen col % 65536) + 1259760585016962143250376 * (r1167 col / rDen col % 65536))) + (1032027196598206950627704 * (r196 col / rDen col % 65536) + 1197333174720080187240320 * (r686 col / rDen col % 65536) + 1223468483719731227514944 * (r1177 col / rDen col % 65536))) + (1209121094862955337512252 * (r206 col / rDen col % 65536) + 1239531480666453994894788 * (r696 col / rDen col % 65536) + 1209148303887806943722359 * (r1187 col / rDen col % 65536))) + (987944497675282241841416 * (r216 col / rDen col % 65536) + 1282409997661271824721712 * (r706 col / rDen col % 65536) + 1155820479850847904254616 * (r1197 col / rDen col % 65536))) + (1199554119365806499844292 * (r226 col / rDen col % 65536) + 1208473744153013601545168 * (r716 col / rDen col % 65536) + 1210122813769583109643348 * (r1207 col / rDen col % 65536))) + (1365031719650093654529400 * (r236 col / rDen col % 65536) + 1108134428785353425569687 * (r726 col / rDen col % 65536) + 1160347692120463112407240 * (r1217 col / rDen col % 65536))) + (1248323138549564663427897 * (r246 col / rDen col % 65536) + 1241090667527597769773482 * (r736 col / rDen col % 65536) + 1214421725163312258690682 * (r1227 col / rDen col % 65536))) + (1213074073456848389233989 * (r256 col / rDen col % 65536) + 1187733851210661548174506 * (r746 col / rDen col % 65536) + 1192180355108241836386786 * (r1237 col / rDen col % 65536))) + (1208277046723295624470528 * (r266 col / rDen col % 65536) + 1207062346021832227362304 * (r756 col / rDen col % 65536) + 1208996485151203751622640 * (r1247 col / rDen col % 65536))) + (1220252885299285434408406 * (r276 col / rDen col % 65536) + 1219093151793035682686326 * (r766 col / rDen col % 65536) + 1210309775068558247280676 * (r1257 col / rDen col % 65536))) + (1194890861259366352701941 * (r286 col / rDen col % 65536) + 1212712689016276628827015 * (r776 col / rDen col % 65536) + 1164788608537619739334891 * (r1267 col / rDen col % 65536))) + (1225860543115702211792380 * (r296 col / rDen col % 65536) + 1086567505228621657568762 * (r786 col / rDen col % 65536) + 1186472636038623578455462 * (r1277 col / rDen col % 65536))) + (1125254284805827688806264 * (r306 col / rDen col % 65536) + 1201653882700649503077416 * (r796 col / rDen col % 65536) + 1229450421969632466587056 * (r1287 col / rDen col % 65536))) + (1215595794693234510386692 * (r316 col / rDen col % 65536) + 1203820518179286616570618 * (r806 col / rDen col % 65536) + 1077760808104464392332618 * (r1297 col / rDen col % 65536))) + (1189700429844097843471626 * (r326 col / rDen col % 65536) + 1216149499106667024844076 * (r816 col / rDen col % 65536) + 1202033617155617954506104 * (r1307 col / rDen col % 65536))) + (1256874395562181092161210 * (r336 col / rDen col % 65536) + 1107835104922683844525116 * (r826 col / rDen col % 65536) + 1078911287212505859577686 * (r1317 col / rDen col % 65536))) + (1216788653668196159618102 * (r346 col / rDen col % 65536) + 1202985000904633095770329 * (r836 col / rDen col % 65536) + 1077078721807734343216294 * (r1327 col / rDen col % 65536))) + (1200967904326878703125328 * (r356 col / rDen col % 65536) + 1187258540554480706900992 * (r846 col / rDen col % 65536) + 1212258488691092490868288 * (r1337 col / rDen col % 65536))) + (1257629102818516718124220 * (r366 col / rDen col % 65536) + 817933823463503009722354 * (r856 col / rDen col % 65536) + 1151665349682968151895678 * (r1347 col / rDen col % 65536))) + (1147636346463165383135194 * (r376 col / rDen col % 65536) + 1342597442392095023736436 * (r866 col / rDen col % 65536) + 1179464160621427913732296 * (r1357 col / rDen col % 65536))) + (1357739251550324506564751 * (r386 col / rDen col % 65536) + 1168205525633257264090201 * (r876 col / rDen col % 65536) + 1121685912507811968215743 * (r1367 col / rDen col % 65536))) + (969214826760305230319026 * (r396 col / rDen col % 65536) + 1267473555997066359113962 * (r886 col / rDen col % 65536) + 1116038506448853773284276 * (r1377 col / rDen col % 65536))) + (1180262264170717631533412 * (r406 col / rDen col % 65536) + 1203697497230904590561308 * (r896 col / rDen col % 65536) + 1216699867897529378328319 * (r1387 col / rDen col % 65536))) + (1276155428994340792324701 * (r416 col / rDen col % 65536) + 1227496131235363781332351 * (r906 col / rDen col % 65536) + 1247318527435367415952363 * (r1397 col / rDen col % 65536))) + (1011858246241955457294592 * (r426 col / rDen col % 65536) + 1359622517147393357317264 * (r916 col / rDen col % 65536) + 1115962408881391740807424 * (r1407 col / rDen col % 65536))) + (1249973932870487334817385 * (r436 col / rDen col % 65536) + 1175811513015916724840916 * (r926 col / rDen col % 65536) + 1099720856345910406036116 * (r1417 col / rDen col % 65536))) + (1269285783167703609688339 * (r446 col / rDen col % 65536) + 1052265432802548487366852 * (r936 col / rDen col % 65536) + 1021498629390483374704524 * (r1427 col / rDen col % 65536))) + (1213890967128093286671336 * (r456 col / rDen col % 65536) + 1199005068109908952654851 * (r946 col / rDen col % 65536) + 1207820884984408373331896 * (r1437 col / rDen col % 65536))) + (1195635672489288643097252 * (r466 col / rDen col % 65536) + 1192622132534926235890796 * (r956 col / rDen col % 65536) + 1216958043817450825874096 * (r1447 col / rDen col % 65536))) + (1294749705924402556394798 * (r476 col / rDen col % 65536) + 1034589892537409025710058 * (r966 col / rDen col % 65536) + 1081774085179753498318995 * (r1457 col / rDen col % 65536))) + (1427925898032459961513181 * (r486 col / rDen col % 65536) + 1175000152504500387687546 * (r976 col / rDen col % 65536) + 1139042498232230638894002 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 175575765222284182233689944 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_667 (col : Nat) : specialized667 col = jrNat 667 col := by
  rfl

def alphaSpecial667 (b : Nat) : Nat :=
  sumNat (fun j => (specialized667 (20*b+j) - if 667 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_667 (b : Nat) : alphaPart 667 b = alphaSpecial667 b := by
  unfold alphaPart alphaSpecial667
  simp only [specialized_correct_667]

theorem alpha_part_667_0 : alphaPart 667 0 = 6482255429169362910558709 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_1 : alphaPart 667 1 = 5656439511191681722147792 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_2 : alphaPart 667 2 = 4916514613123218460093652 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_3 : alphaPart 667 3 = 5824518951662140023337688 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_4 : alphaPart 667 4 = 3477143910127563186713196 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_5 : alphaPart 667 5 = 6325515360088348194485548 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_6 : alphaPart 667 6 = 4991841884784198508405452 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_7 : alphaPart 667 7 = 5122713447365057469824627 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_8 : alphaPart 667 8 = 4967187026287669784645387 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_9 : alphaPart 667 9 = 5351745214886331913040593 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_10 : alphaPart 667 10 = 6508988659481313683328339 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_11 : alphaPart 667 11 = 4945939277358624494177465 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_12 : alphaPart 667 12 = 5538982425987990035438124 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_13 : alphaPart 667 13 = 5925273616443683517966152 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_14 : alphaPart 667 14 = 5217313221045567814850070 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_15 : alphaPart 667 15 = 5957879578786488885819294 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_16 : alphaPart 667 16 = 5470596081881939275355534 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_17 : alphaPart 667 17 = 5164790278247681180337820 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_18 : alphaPart 667 18 = 5362334589561575786391850 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_19 : alphaPart 667 19 = 5074326470449959209615116 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_20 : alphaPart 667 20 = 6432297949193198484754261 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_21 : alphaPart 667 21 = 6286144467638013511009939 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_22 : alphaPart 667 22 = 4776920245752660694783874 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_23 : alphaPart 667 23 = 3934932579201486110251489 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_24 : alphaPart 667 24 = 3884433204287452042260168 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_25 : alphaPart 667 25 = 6208862622906061267363015 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_26 : alphaPart 667 26 = 5273147023677003762924572 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_27 : alphaPart 667 27 = 6321798352812789237001598 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_28 : alphaPart 667 28 = 5559864280798483933171423 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_29 : alphaPart 667 29 = 6283972007367145899135102 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_30 : alphaPart 667 30 = 6236169819284129055168693 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_31 : alphaPart 667 31 = 7047081447179387195839834 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_32 : alphaPart 667 32 = 6887076230793489408481720 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_33 : alphaPart 667 33 = 6445522385400884151224950 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_34 : alphaPart 667 34 = 4744018880487092515483105 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_35 : alphaPart 667 35 = 5394958311770065983462723 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_36 : alphaPart 667 36 = 6535793572514763382567562 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_37 : alphaPart 667 37 = 3925642961482020104864721 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_38 : alphaPart 667 38 = 5358514147651000769487137 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_39 : alphaPart 667 39 = 5166895290736323908207885 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_40 : alphaPart 667 40 = 5695722158273449210344741 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_41 : alphaPart 667 41 = 6119499427506360888526975 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_42 : alphaPart 667 42 = 6809027811550142018062007 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_43 : alphaPart 667 43 = 4926332251029916294936245 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_44 : alphaPart 667 44 = 5745764113482547914582965 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_45 : alphaPart 667 45 = 6822975244907410471125228 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_46 : alphaPart 667 46 = 6135981986215930972623961 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_47 : alphaPart 667 47 = 6695911431772053593676575 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_48 : alphaPart 667 48 = 3812261025583541007307060 := by
  rw [alpha_special_eq_667]
  decide +kernel
theorem alpha_part_667_49 : alphaPart 667 49 = 5533973396068666289321466 := by
  rw [alpha_special_eq_667]
  decide +kernel

def alphaValues667 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6482255429169362910558709 else (if b < 2 then 5656439511191681722147792 else 4916514613123218460093652)) else (if b < 4 then 5824518951662140023337688 else (if b < 5 then 3477143910127563186713196 else 6325515360088348194485548))) else (if b < 9 then (if b < 7 then 4991841884784198508405452 else (if b < 8 then 5122713447365057469824627 else 4967187026287669784645387)) else (if b < 10 then 5351745214886331913040593 else (if b < 11 then 6508988659481313683328339 else 4945939277358624494177465)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5538982425987990035438124 else (if b < 14 then 5925273616443683517966152 else 5217313221045567814850070)) else (if b < 16 then 5957879578786488885819294 else (if b < 17 then 5470596081881939275355534 else 5164790278247681180337820))) else (if b < 21 then (if b < 19 then 5362334589561575786391850 else (if b < 20 then 5074326470449959209615116 else 6432297949193198484754261)) else (if b < 23 then (if b < 22 then 6286144467638013511009939 else 4776920245752660694783874) else (if b < 24 then 3934932579201486110251489 else 3884433204287452042260168))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6208862622906061267363015 else (if b < 27 then 5273147023677003762924572 else 6321798352812789237001598)) else (if b < 29 then 5559864280798483933171423 else (if b < 30 then 6283972007367145899135102 else 6236169819284129055168693))) else (if b < 34 then (if b < 32 then 7047081447179387195839834 else (if b < 33 then 6887076230793489408481720 else 6445522385400884151224950)) else (if b < 35 then 4744018880487092515483105 else (if b < 36 then 5394958311770065983462723 else 6535793572514763382567562)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3925642961482020104864721 else (if b < 39 then 5358514147651000769487137 else 5166895290736323908207885)) else (if b < 41 then 5695722158273449210344741 else (if b < 42 then 6119499427506360888526975 else 6809027811550142018062007))) else (if b < 46 then (if b < 44 then 4926332251029916294936245 else (if b < 45 then 5745764113482547914582965 else 6822975244907410471125228)) else (if b < 48 then (if b < 47 then 6135981986215930972623961 else 6695911431772053593676575) else (if b < 49 then 3812261025583541007307060 else 5533973396068666289321466))))))

theorem alpha_row_667 : alphaRow 667 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 667 380000000000000000000000000 alphaValues667
  · intro b
    fin_cases b
    · exact alpha_part_667_0
    · exact alpha_part_667_1
    · exact alpha_part_667_2
    · exact alpha_part_667_3
    · exact alpha_part_667_4
    · exact alpha_part_667_5
    · exact alpha_part_667_6
    · exact alpha_part_667_7
    · exact alpha_part_667_8
    · exact alpha_part_667_9
    · exact alpha_part_667_10
    · exact alpha_part_667_11
    · exact alpha_part_667_12
    · exact alpha_part_667_13
    · exact alpha_part_667_14
    · exact alpha_part_667_15
    · exact alpha_part_667_16
    · exact alpha_part_667_17
    · exact alpha_part_667_18
    · exact alpha_part_667_19
    · exact alpha_part_667_20
    · exact alpha_part_667_21
    · exact alpha_part_667_22
    · exact alpha_part_667_23
    · exact alpha_part_667_24
    · exact alpha_part_667_25
    · exact alpha_part_667_26
    · exact alpha_part_667_27
    · exact alpha_part_667_28
    · exact alpha_part_667_29
    · exact alpha_part_667_30
    · exact alpha_part_667_31
    · exact alpha_part_667_32
    · exact alpha_part_667_33
    · exact alpha_part_667_34
    · exact alpha_part_667_35
    · exact alpha_part_667_36
    · exact alpha_part_667_37
    · exact alpha_part_667_38
    · exact alpha_part_667_39
    · exact alpha_part_667_40
    · exact alpha_part_667_41
    · exact alpha_part_667_42
    · exact alpha_part_667_43
    · exact alpha_part_667_44
    · exact alpha_part_667_45
    · exact alpha_part_667_46
    · exact alpha_part_667_47
    · exact alpha_part_667_48
    · exact alpha_part_667_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
