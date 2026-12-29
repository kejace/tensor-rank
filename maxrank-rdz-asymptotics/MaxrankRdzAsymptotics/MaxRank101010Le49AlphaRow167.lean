module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized167 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1311472607965787081332336 * (r1 col / rDen col % 65536) + 1083367692016208219999488 * (r496 col / rDen col % 65536) + 980700489583552722148096 * (r987 col / rDen col % 65536))) + (1212640283706064750374450 * (r11 col / rDen col % 65536) + 1213744177841593748989496 * (r506 col / rDen col % 65536) + 1210774067778147851701596 * (r997 col / rDen col % 65536))) + (1166644506635152355052771 * (r21 col / rDen col % 65536) + 1218924499507495616868561 * (r516 col / rDen col % 65536) + 1198540108652498316005459 * (r1007 col / rDen col % 65536))) + (1216329810474204866228580 * (r31 col / rDen col % 65536) + 1199883733521189521607908 * (r526 col / rDen col % 65536) + 1090193978043307871565729 * (r1017 col / rDen col % 65536))) + (1285246714146719545222860 * (r41 col / rDen col % 65536) + 1306197235961840769005592 * (r536 col / rDen col % 65536) + 1326428284925627717414210 * (r1027 col / rDen col % 65536))) + (1144946008494956167385152 * (r51 col / rDen col % 65536) + 1181063336967749239784932 * (r546 col / rDen col % 65536) + 1267759329384965837791120 * (r1037 col / rDen col % 65536))) + (1105888487512917067039851 * (r61 col / rDen col % 65536) + 1308145947699359962967401 * (r556 col / rDen col % 65536) + 1153952464356693145311019 * (r1047 col / rDen col % 65536))) + (1177256147127310082707326 * (r71 col / rDen col % 65536) + 1286758417416517689068576 * (r566 col / rDen col % 65536) + 1189873810444706411491776 * (r1057 col / rDen col % 65536))) + (1166268849718503442237826 * (r81 col / rDen col % 65536) + 1160121780409368849029656 * (r576 col / rDen col % 65536) + 1451809740896058087534256 * (r1067 col / rDen col % 65536))) + (1207283899188969310967503 * (r91 col / rDen col % 65536) + 1213999161706208452586239 * (r586 col / rDen col % 65536) + 1181139397248777945683737 * (r1077 col / rDen col % 65536))) + (1284055773997146196213885 * (r101 col / rDen col % 65536) + 1222110393391776077214232 * (r596 col / rDen col % 65536) + 1233567343958740228069240 * (r1087 col / rDen col % 65536))) + (1092717391610710540273402 * (r111 col / rDen col % 65536) + 1231643434799561696686236 * (r606 col / rDen col % 65536) + 1202940073396261020112216 * (r1097 col / rDen col % 65536))) + (1273958982796225753853788 * (r121 col / rDen col % 65536) + 1391735464473818974688140 * (r616 col / rDen col % 65536) + 1351289879526911061576493 * (r1107 col / rDen col % 65536))) + (1241394133469305204372460 * (r131 col / rDen col % 65536) + 1223452702093708794692196 * (r626 col / rDen col % 65536) + 1284657565226617711177356 * (r1117 col / rDen col % 65536))) + (1247621040369683996263412 * (r141 col / rDen col % 65536) + 1206378656214515242495352 * (r636 col / rDen col % 65536) + 1208565350025151398288992 * (r1127 col / rDen col % 65536))) + (1149554105787855652748392 * (r151 col / rDen col % 65536) + 1240077225601819486037548 * (r646 col / rDen col % 65536) + 1041347994829772199609568 * (r1137 col / rDen col % 65536))) + (1306766409442568370922144 * (r161 col / rDen col % 65536) + 1073504021253850208887200 * (r656 col / rDen col % 65536) + 1057724836998173593854313 * (r1147 col / rDen col % 65536))) + (1248840033572200444123882 * (r171 col / rDen col % 65536) + 1145065834714230006183610 * (r666 col / rDen col % 65536) + 1031768880133217099232580 * (r1157 col / rDen col % 65536))) + (1360617674549445984003088 * (r181 col / rDen col % 65536) + 1440303878620131735598840 * (r676 col / rDen col % 65536) + 1281080960905672170942688 * (r1167 col / rDen col % 65536))) + (1032027196598206950627704 * (r191 col / rDen col % 65536) + 1041975973674077027646808 * (r686 col / rDen col % 65536) + 1418359952549522527415380 * (r1177 col / rDen col % 65536))) + (1209121094862955337512252 * (r201 col / rDen col % 65536) + 1205471341277265449784440 * (r696 col / rDen col % 65536) + 1208900707688414109616402 * (r1187 col / rDen col % 65536))) + (987944497675282241841416 * (r211 col / rDen col % 65536) + 1102300839734359560494084 * (r706 col / rDen col % 65536) + 1285981261130951094759746 * (r1197 col / rDen col % 65536))) + (1199554119365806499844292 * (r221 col / rDen col % 65536) + 1175888293902611618585436 * (r716 col / rDen col % 65536) + 1296401757879673630207711 * (r1207 col / rDen col % 65536))) + (1365031719650093654529400 * (r231 col / rDen col % 65536) + 1247405557904087138617315 * (r726 col / rDen col % 65536) + 1227471784872055560516712 * (r1217 col / rDen col % 65536))) + (1248323138549564663427897 * (r241 col / rDen col % 65536) + 1469266582735452130507554 * (r736 col / rDen col % 65536) + 1253409420110909758111154 * (r1227 col / rDen col % 65536))) + (1213074073456848389233989 * (r251 col / rDen col % 65536) + 1228875736766350926623245 * (r746 col / rDen col % 65536) + 1224689840360667038463049 * (r1237 col / rDen col % 65536))) + (1208277046723295624470528 * (r261 col / rDen col % 65536) + 1227751172950813536944128 * (r756 col / rDen col % 65536) + 1208211935768971467210752 * (r1247 col / rDen col % 65536))) + (1220252885299285434408406 * (r271 col / rDen col % 65536) + 1222294003006476651836245 * (r766 col / rDen col % 65536) + 1210745468072025297626446 * (r1257 col / rDen col % 65536))) + (1194890861259366352701941 * (r281 col / rDen col % 65536) + 1209944306215685385396763 * (r776 col / rDen col % 65536) + 1197055022573049848340271 * (r1267 col / rDen col % 65536))) + (1225860543115702211792380 * (r291 col / rDen col % 65536) + 1206595993638247313349596 * (r786 col / rDen col % 65536) + 1208498288305372836698596 * (r1277 col / rDen col % 65536))) + (1125254284805827688806264 * (r301 col / rDen col % 65536) + 1119024841327690335134040 * (r796 col / rDen col % 65536) + 1462665896363370182584144 * (r1287 col / rDen col % 65536))) + (1215595794693234510386692 * (r311 col / rDen col % 65536) + 1212693956008964668722424 * (r806 col / rDen col % 65536) + 1305736489815873151050424 * (r1297 col / rDen col % 65536))) + (1189700429844097843471626 * (r321 col / rDen col % 65536) + 1131320846123401276677551 * (r816 col / rDen col % 65536) + 1282969690154191439429766 * (r1307 col / rDen col % 65536))) + (1256874395562181092161210 * (r331 col / rDen col % 65536) + 1133507521662353355545220 * (r826 col / rDen col % 65536) + 1111929030416833226513802 * (r1317 col / rDen col % 65536))) + (1216788653668196159618102 * (r341 col / rDen col % 65536) + 1203484106618160191502877 * (r836 col / rDen col % 65536) + 1088155585627305510854782 * (r1327 col / rDen col % 65536))) + (1200967904326878703125328 * (r351 col / rDen col % 65536) + 1188520504338347855136448 * (r846 col / rDen col % 65536) + 1212064384592168227388380 * (r1337 col / rDen col % 65536))) + (1257629102818516718124220 * (r361 col / rDen col % 65536) + 1245061635152438981195190 * (r856 col / rDen col % 65536) + 1214217881343327678863002 * (r1347 col / rDen col % 65536))) + (1147636346463165383135194 * (r371 col / rDen col % 65536) + 1317787687828378041126682 * (r866 col / rDen col % 65536) + 1184932310954861799392548 * (r1357 col / rDen col % 65536))) + (1357739251550324506564751 * (r381 col / rDen col % 65536) + 1347931929993434445915926 * (r876 col / rDen col % 65536) + 1506735068297228773104506 * (r1367 col / rDen col % 65536))) + (969214826760305230319026 * (r391 col / rDen col % 65536) + 1039466866785276670263310 * (r886 col / rDen col % 65536) + 1477776296042718697510076 * (r1377 col / rDen col % 65536))) + (1180262264170717631533412 * (r401 col / rDen col % 65536) + 1174182140197202687166612 * (r896 col / rDen col % 65536) + 1260586566885585471815565 * (r1387 col / rDen col % 65536))) + (1276155428994340792324701 * (r411 col / rDen col % 65536) + 1234735843182563510908826 * (r906 col / rDen col % 65536) + 1262286081624646651876002 * (r1397 col / rDen col % 65536))) + (1011858246241955457294592 * (r421 col / rDen col % 65536) + 1182874059291381886071020 * (r916 col / rDen col % 65536) + 1224996911648529518929600 * (r1407 col / rDen col % 65536))) + (1249973932870487334817385 * (r431 col / rDen col % 65536) + 1222601714591857483678257 * (r926 col / rDen col % 65536) + 1254026435090392822015137 * (r1417 col / rDen col % 65536))) + (1269285783167703609688339 * (r441 col / rDen col % 65536) + 1260458389112694409604575 * (r936 col / rDen col % 65536) + 1270578959266573875039053 * (r1427 col / rDen col % 65536))) + (1213890967128093286671336 * (r451 col / rDen col % 65536) + 1131333670090604303230151 * (r946 col / rDen col % 65536) + 1200283908464896837277016 * (r1437 col / rDen col % 65536))) + (1195635672489288643097252 * (r461 col / rDen col % 65536) + 1198705869374607168504506 * (r956 col / rDen col % 65536) + 1213960811470657449380456 * (r1447 col / rDen col % 65536))) + (1294749705924402556394798 * (r471 col / rDen col % 65536) + 1144044901737846836909578 * (r966 col / rDen col % 65536) + 1161604986909242614392835 * (r1457 col / rDen col % 65536))) + (1427925898032459961513181 * (r481 col / rDen col % 65536) + 1138247841135227503569021 * (r976 col / rDen col % 65536) + 1063336585696230204914457 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178913914523494213614607967 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_167 (col : Nat) : specialized167 col = jrNat 167 col := by
  rfl

def alphaSpecial167 (b : Nat) : Nat :=
  sumNat (fun j => (specialized167 (20*b+j) - if 167 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_167 (b : Nat) : alphaPart 167 b = alphaSpecial167 b := by
  unfold alphaPart alphaSpecial167
  simp only [specialized_correct_167]

theorem alpha_part_167_0 : alphaPart 167 0 = 5351226024210532728987338 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_1 : alphaPart 167 1 = 4559427476751836048651229 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_2 : alphaPart 167 2 = 4874228293039088042755272 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_3 : alphaPart 167 3 = 5027886939965451589983223 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_4 : alphaPart 167 4 = 5351705342773103748745750 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_5 : alphaPart 167 5 = 5625295412581212032411102 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_6 : alphaPart 167 6 = 7815379652274048898094500 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_7 : alphaPart 167 7 = 5142839794559236876522893 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_8 : alphaPart 167 8 = 5652236903420588140136223 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_9 : alphaPart 167 9 = 6067472771565970636410730 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_10 : alphaPart 167 10 = 4778547242294627848735689 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_11 : alphaPart 167 11 = 3995396541461788274116486 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_12 : alphaPart 167 12 = 5829737140491188987639631 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_13 : alphaPart 167 13 = 4669942901117342966005170 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_14 : alphaPart 167 14 = 6898421772958183289762279 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_15 : alphaPart 167 15 = 5354633495883661662831821 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_16 : alphaPart 167 16 = 6085516918328906805798635 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_17 : alphaPart 167 17 = 3757712188273374632679978 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_18 : alphaPart 167 18 = 6555080049445333852571538 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_19 : alphaPart 167 19 = 4982727375419471962287408 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_20 : alphaPart 167 20 = 5979925359830256168065046 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_21 : alphaPart 167 21 = 7779490134651304746688468 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_22 : alphaPart 167 22 = 5839295713850852185018050 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_23 : alphaPart 167 23 = 5552952891452747599127464 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_24 : alphaPart 167 24 = 4787961998067162419255903 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_25 : alphaPart 167 25 = 5469866658121321872113935 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_26 : alphaPart 167 26 = 4987944049700302870923575 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_27 : alphaPart 167 27 = 5015362441979743591728623 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_28 : alphaPart 167 28 = 6005944380414611477907035 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_29 : alphaPart 167 29 = 3488367579712212940129878 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_30 : alphaPart 167 30 = 4795143666349640895180265 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_31 : alphaPart 167 31 = 5080557973364410820007887 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_32 : alphaPart 167 32 = 6671781294267340907377390 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_33 : alphaPart 167 33 = 5440604919253749193395987 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_34 : alphaPart 167 34 = 5400128992762014715145892 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_35 : alphaPart 167 35 = 5875381796526159023575988 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_36 : alphaPart 167 36 = 5847075115856885829317782 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_37 : alphaPart 167 37 = 4555864869085267835944092 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_38 : alphaPart 167 38 = 5155970365024044362028516 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_39 : alphaPart 167 39 = 4249273182444796108789432 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_40 : alphaPart 167 40 = 6426238991957164372547407 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_41 : alphaPart 167 41 = 5850190562232381777285892 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_42 : alphaPart 167 42 = 4313115443787446225666096 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_43 : alphaPart 167 43 = 4488823025178640459008209 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_44 : alphaPart 167 44 = 5161861439842981422363931 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_45 : alphaPart 167 45 = 6701737540242500269966433 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_46 : alphaPart 167 46 = 5226900582430308605889863 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_47 : alphaPart 167 47 = 5833582140424988483050769 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_48 : alphaPart 167 48 = 6103699820402425679587274 := by
  rw [alpha_special_eq_167]
  decide +kernel
theorem alpha_part_167_49 : alphaPart 167 49 = 4321578045239627899264700 := by
  rw [alpha_special_eq_167]
  decide +kernel

def alphaValues167 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5351226024210532728987338 else (if b < 2 then 4559427476751836048651229 else 4874228293039088042755272)) else (if b < 4 then 5027886939965451589983223 else (if b < 5 then 5351705342773103748745750 else 5625295412581212032411102))) else (if b < 9 then (if b < 7 then 7815379652274048898094500 else (if b < 8 then 5142839794559236876522893 else 5652236903420588140136223)) else (if b < 10 then 6067472771565970636410730 else (if b < 11 then 4778547242294627848735689 else 3995396541461788274116486)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5829737140491188987639631 else (if b < 14 then 4669942901117342966005170 else 6898421772958183289762279)) else (if b < 16 then 5354633495883661662831821 else (if b < 17 then 6085516918328906805798635 else 3757712188273374632679978))) else (if b < 21 then (if b < 19 then 6555080049445333852571538 else (if b < 20 then 4982727375419471962287408 else 5979925359830256168065046)) else (if b < 23 then (if b < 22 then 7779490134651304746688468 else 5839295713850852185018050) else (if b < 24 then 5552952891452747599127464 else 4787961998067162419255903))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5469866658121321872113935 else (if b < 27 then 4987944049700302870923575 else 5015362441979743591728623)) else (if b < 29 then 6005944380414611477907035 else (if b < 30 then 3488367579712212940129878 else 4795143666349640895180265))) else (if b < 34 then (if b < 32 then 5080557973364410820007887 else (if b < 33 then 6671781294267340907377390 else 5440604919253749193395987)) else (if b < 35 then 5400128992762014715145892 else (if b < 36 then 5875381796526159023575988 else 5847075115856885829317782)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4555864869085267835944092 else (if b < 39 then 5155970365024044362028516 else 4249273182444796108789432)) else (if b < 41 then 6426238991957164372547407 else (if b < 42 then 5850190562232381777285892 else 4313115443787446225666096))) else (if b < 46 then (if b < 44 then 4488823025178640459008209 else (if b < 45 then 5161861439842981422363931 else 6701737540242500269966433)) else (if b < 48 then (if b < 47 then 5226900582430308605889863 else 5833582140424988483050769) else (if b < 49 then 6103699820402425679587274 else 4321578045239627899264700))))))

theorem alpha_row_167 : alphaRow 167 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 167 380000000000000000000000000 alphaValues167
  · intro b
    fin_cases b
    · exact alpha_part_167_0
    · exact alpha_part_167_1
    · exact alpha_part_167_2
    · exact alpha_part_167_3
    · exact alpha_part_167_4
    · exact alpha_part_167_5
    · exact alpha_part_167_6
    · exact alpha_part_167_7
    · exact alpha_part_167_8
    · exact alpha_part_167_9
    · exact alpha_part_167_10
    · exact alpha_part_167_11
    · exact alpha_part_167_12
    · exact alpha_part_167_13
    · exact alpha_part_167_14
    · exact alpha_part_167_15
    · exact alpha_part_167_16
    · exact alpha_part_167_17
    · exact alpha_part_167_18
    · exact alpha_part_167_19
    · exact alpha_part_167_20
    · exact alpha_part_167_21
    · exact alpha_part_167_22
    · exact alpha_part_167_23
    · exact alpha_part_167_24
    · exact alpha_part_167_25
    · exact alpha_part_167_26
    · exact alpha_part_167_27
    · exact alpha_part_167_28
    · exact alpha_part_167_29
    · exact alpha_part_167_30
    · exact alpha_part_167_31
    · exact alpha_part_167_32
    · exact alpha_part_167_33
    · exact alpha_part_167_34
    · exact alpha_part_167_35
    · exact alpha_part_167_36
    · exact alpha_part_167_37
    · exact alpha_part_167_38
    · exact alpha_part_167_39
    · exact alpha_part_167_40
    · exact alpha_part_167_41
    · exact alpha_part_167_42
    · exact alpha_part_167_43
    · exact alpha_part_167_44
    · exact alpha_part_167_45
    · exact alpha_part_167_46
    · exact alpha_part_167_47
    · exact alpha_part_167_48
    · exact alpha_part_167_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
