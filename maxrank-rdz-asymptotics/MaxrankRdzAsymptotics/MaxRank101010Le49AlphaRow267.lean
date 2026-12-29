module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized267 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1311472607965787081332336 * (r2 col / rDen col % 65536) + 1140927303884708105493580 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r987 col / rDen col % 65536))) + (1212640283706064750374450 * (r12 col / rDen col % 65536) + 1187287155332544797179842 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r997 col / rDen col % 65536))) + (1166644506635152355052771 * (r22 col / rDen col % 65536) + 1247878238666837758483031 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1007 col / rDen col % 65536))) + (1216329810474204866228580 * (r32 col / rDen col % 65536) + 1201128260443133352457076 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1017 col / rDen col % 65536))) + (1285246714146719545222860 * (r42 col / rDen col % 65536) + 1157186290246469244562736 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1027 col / rDen col % 65536))) + (1144946008494956167385152 * (r52 col / rDen col % 65536) + 1265286304588296436070008 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1037 col / rDen col % 65536))) + (1105888487512917067039851 * (r62 col / rDen col % 65536) + 1205036433620894445482726 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1047 col / rDen col % 65536))) + (1177256147127310082707326 * (r72 col / rDen col % 65536) + 1329808072118827195868306 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1057 col / rDen col % 65536))) + (1166268849718503442237826 * (r82 col / rDen col % 65536) + 1172563045158201768322436 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1067 col / rDen col % 65536))) + (1207283899188969310967503 * (r92 col / rDen col % 65536) + 1211033317334308519645829 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1077 col / rDen col % 65536))) + (1284055773997146196213885 * (r102 col / rDen col % 65536) + 1165583063555222737891225 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1087 col / rDen col % 65536))) + (1092717391610710540273402 * (r112 col / rDen col % 65536) + 1151567739280391174704152 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1097 col / rDen col % 65536))) + (1273958982796225753853788 * (r122 col / rDen col % 65536) + 1266507164335402299379360 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1107 col / rDen col % 65536))) + (1241394133469305204372460 * (r132 col / rDen col % 65536) + 1195763196934414619183556 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1117 col / rDen col % 65536))) + (1247621040369683996263412 * (r142 col / rDen col % 65536) + 1226781548546908913063026 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1127 col / rDen col % 65536))) + (1149554105787855652748392 * (r152 col / rDen col % 65536) + 1196248189689493834801930 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1137 col / rDen col % 65536))) + (1306766409442568370922144 * (r162 col / rDen col % 65536) + 1295143844407741668148224 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1147 col / rDen col % 65536))) + (1248840033572200444123882 * (r172 col / rDen col % 65536) + 1174859806866239907755638 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1157 col / rDen col % 65536))) + (1360617674549445984003088 * (r182 col / rDen col % 65536) + 1508405910060055250982760 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1167 col / rDen col % 65536))) + (1032027196598206950627704 * (r192 col / rDen col % 65536) + 1165403149554683099444592 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1177 col / rDen col % 65536))) + (1209121094862955337512252 * (r202 col / rDen col % 65536) + 1180489853879735612013720 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1187 col / rDen col % 65536))) + (987944497675282241841416 * (r212 col / rDen col % 65536) + 876176407197522186670140 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1197 col / rDen col % 65536))) + (1199554119365806499844292 * (r222 col / rDen col % 65536) + 1235800254123653980075032 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1207 col / rDen col % 65536))) + (1365031719650093654529400 * (r232 col / rDen col % 65536) + 1039754328432415336365322 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1217 col / rDen col % 65536))) + (1248323138549564663427897 * (r242 col / rDen col % 65536) + 1084299471238289936291490 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1227 col / rDen col % 65536))) + (1213074073456848389233989 * (r252 col / rDen col % 65536) + 1222234783554696619275138 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1237 col / rDen col % 65536))) + (1208277046723295624470528 * (r262 col / rDen col % 65536) + 1106501571658685650196992 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1247 col / rDen col % 65536))) + (1220252885299285434408406 * (r272 col / rDen col % 65536) + 1193220519460296199750153 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1257 col / rDen col % 65536))) + (1194890861259366352701941 * (r282 col / rDen col % 65536) + 1214640804802930309924469 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1267 col / rDen col % 65536))) + (1225860543115702211792380 * (r292 col / rDen col % 65536) + 1231187955841803595840182 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1277 col / rDen col % 65536))) + (1125254284805827688806264 * (r302 col / rDen col % 65536) + 1183893192604533990059698 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1287 col / rDen col % 65536))) + (1215595794693234510386692 * (r312 col / rDen col % 65536) + 1204645493442020157733450 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1297 col / rDen col % 65536))) + (1189700429844097843471626 * (r322 col / rDen col % 65536) + 1270491522373746928381451 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1307 col / rDen col % 65536))) + (1256874395562181092161210 * (r332 col / rDen col % 65536) + 1150427507882751511376408 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1317 col / rDen col % 65536))) + (1216788653668196159618102 * (r342 col / rDen col % 65536) + 1217636146422578785251328 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1327 col / rDen col % 65536))) + (1200967904326878703125328 * (r352 col / rDen col % 65536) + 1235314256393670126367328 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1337 col / rDen col % 65536))) + (1257629102818516718124220 * (r362 col / rDen col % 65536) + 1269977131661107090407178 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1347 col / rDen col % 65536))) + (1147636346463165383135194 * (r372 col / rDen col % 65536) + 1467604745037327078987880 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1357 col / rDen col % 65536))) + (1357739251550324506564751 * (r382 col / rDen col % 65536) + 1259114130666232973953451 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1367 col / rDen col % 65536))) + (969214826760305230319026 * (r392 col / rDen col % 65536) + 1158827760700516395636691 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1377 col / rDen col % 65536))) + (1180262264170717631533412 * (r402 col / rDen col % 65536) + 1209292088839925888818208 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1387 col / rDen col % 65536))) + (1276155428994340792324701 * (r412 col / rDen col % 65536) + 1131695672560531314118776 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1397 col / rDen col % 65536))) + (1011858246241955457294592 * (r422 col / rDen col % 65536) + 781285726039885155204472 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1407 col / rDen col % 65536))) + (1249973932870487334817385 * (r432 col / rDen col % 65536) + 1182148842962105774089577 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1417 col / rDen col % 65536))) + (1269285783167703609688339 * (r442 col / rDen col % 65536) + 1186077049326704118435367 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1427 col / rDen col % 65536))) + (1213890967128093286671336 * (r452 col / rDen col % 65536) + 1343643290344341706984001 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1437 col / rDen col % 65536))) + (1195635672489288643097252 * (r462 col / rDen col % 65536) + 1177994670909922443976662 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1447 col / rDen col % 65536))) + (1294749705924402556394798 * (r472 col / rDen col % 65536) + 1308205746905320714069444 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1457 col / rDen col % 65536))) + (1427925898032459961513181 * (r482 col / rDen col % 65536) + 1234307028648377341506916 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177549982158359171910720794 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_267 (col : Nat) : specialized267 col = jrNat 267 col := by
  rfl

def alphaSpecial267 (b : Nat) : Nat :=
  sumNat (fun j => (specialized267 (20*b+j) - if 267 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_267 (b : Nat) : alphaPart 267 b = alphaSpecial267 b := by
  unfold alphaPart alphaSpecial267
  simp only [specialized_correct_267]

theorem alpha_part_267_0 : alphaPart 267 0 = 6144057146634573651031358 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_1 : alphaPart 267 1 = 4488100847811433885649671 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_2 : alphaPart 267 2 = 6502726209922884532155577 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_3 : alphaPart 267 3 = 5261565933801110229226687 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_4 : alphaPart 267 4 = 5247098445369143384225973 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_5 : alphaPart 267 5 = 4509597821304130238576668 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_6 : alphaPart 267 6 = 3315318872105180056937128 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_7 : alphaPart 267 7 = 5027383356585739517795462 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_8 : alphaPart 267 8 = 4297171182256513150547755 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_9 : alphaPart 267 9 = 4901587898705377091966094 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_10 : alphaPart 267 10 = 5390473667228412614171426 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_11 : alphaPart 267 11 = 6012269977667747467444584 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_12 : alphaPart 267 12 = 5786522676948416878431087 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_13 : alphaPart 267 13 = 5545132129917506506421793 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_14 : alphaPart 267 14 = 5459695507705412224570737 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_15 : alphaPart 267 15 = 4921015186367120051083376 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_16 : alphaPart 267 16 = 7477806257864465485970573 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_17 : alphaPart 267 17 = 5545930707528956335851561 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_18 : alphaPart 267 18 = 6521458008884397624346189 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_19 : alphaPart 267 19 = 5476229258649930992006548 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_20 : alphaPart 267 20 = 5255738960297947981874454 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_21 : alphaPart 267 21 = 5178696620321914411453301 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_22 : alphaPart 267 22 = 5346561192806674007210934 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_23 : alphaPart 267 23 = 3332861440551678747753620 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_24 : alphaPart 267 24 = 6082110367087272300997263 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_25 : alphaPart 267 25 = 3963119438781939013369737 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_26 : alphaPart 267 26 = 5794541405669359504473022 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_27 : alphaPart 267 27 = 6551317432236290420572811 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_28 : alphaPart 267 28 = 4975190301989329496155658 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_29 : alphaPart 267 29 = 6306843220107495920213480 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_30 : alphaPart 267 30 = 5369958719237054160731722 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_31 : alphaPart 267 31 = 5933112859829777963054192 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_32 : alphaPart 267 32 = 3298424662562533871777021 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_33 : alphaPart 267 33 = 4609799584814554598451793 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_34 : alphaPart 267 34 = 5841031878816181558925696 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_35 : alphaPart 267 35 = 5206039072042068553386845 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_36 : alphaPart 267 36 = 4075052148039080551530461 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_37 : alphaPart 267 37 = 7383779140931563820650120 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_38 : alphaPart 267 38 = 5880690263797911857283895 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_39 : alphaPart 267 39 = 6782351603889371271461627 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_40 : alphaPart 267 40 = 5759087713555872387263935 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_41 : alphaPart 267 41 = 7092765045085267766164555 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_42 : alphaPart 267 42 = 6852927807622850766270109 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_43 : alphaPart 267 43 = 8587682804998749327052693 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_44 : alphaPart 267 44 = 5098280753728641726206199 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_45 : alphaPart 267 45 = 4594005804910074494466905 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_46 : alphaPart 267 46 = 5569368304435351661967920 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_47 : alphaPart 267 47 = 5269817392184178687256420 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_48 : alphaPart 267 48 = 4845230257025177009388494 := by
  rw [alpha_special_eq_267]
  decide +kernel
theorem alpha_part_267_49 : alphaPart 267 49 = 6808326796659839590417510 := by
  rw [alpha_special_eq_267]
  decide +kernel

def alphaValues267 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6144057146634573651031358 else (if b < 2 then 4488100847811433885649671 else 6502726209922884532155577)) else (if b < 4 then 5261565933801110229226687 else (if b < 5 then 5247098445369143384225973 else 4509597821304130238576668))) else (if b < 9 then (if b < 7 then 3315318872105180056937128 else (if b < 8 then 5027383356585739517795462 else 4297171182256513150547755)) else (if b < 10 then 4901587898705377091966094 else (if b < 11 then 5390473667228412614171426 else 6012269977667747467444584)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5786522676948416878431087 else (if b < 14 then 5545132129917506506421793 else 5459695507705412224570737)) else (if b < 16 then 4921015186367120051083376 else (if b < 17 then 7477806257864465485970573 else 5545930707528956335851561))) else (if b < 21 then (if b < 19 then 6521458008884397624346189 else (if b < 20 then 5476229258649930992006548 else 5255738960297947981874454)) else (if b < 23 then (if b < 22 then 5178696620321914411453301 else 5346561192806674007210934) else (if b < 24 then 3332861440551678747753620 else 6082110367087272300997263))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3963119438781939013369737 else (if b < 27 then 5794541405669359504473022 else 6551317432236290420572811)) else (if b < 29 then 4975190301989329496155658 else (if b < 30 then 6306843220107495920213480 else 5369958719237054160731722))) else (if b < 34 then (if b < 32 then 5933112859829777963054192 else (if b < 33 then 3298424662562533871777021 else 4609799584814554598451793)) else (if b < 35 then 5841031878816181558925696 else (if b < 36 then 5206039072042068553386845 else 4075052148039080551530461)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7383779140931563820650120 else (if b < 39 then 5880690263797911857283895 else 6782351603889371271461627)) else (if b < 41 then 5759087713555872387263935 else (if b < 42 then 7092765045085267766164555 else 6852927807622850766270109))) else (if b < 46 then (if b < 44 then 8587682804998749327052693 else (if b < 45 then 5098280753728641726206199 else 4594005804910074494466905)) else (if b < 48 then (if b < 47 then 5569368304435351661967920 else 5269817392184178687256420) else (if b < 49 then 4845230257025177009388494 else 6808326796659839590417510))))))

theorem alpha_row_267 : alphaRow 267 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 267 380000000000000000000000000 alphaValues267
  · intro b
    fin_cases b
    · exact alpha_part_267_0
    · exact alpha_part_267_1
    · exact alpha_part_267_2
    · exact alpha_part_267_3
    · exact alpha_part_267_4
    · exact alpha_part_267_5
    · exact alpha_part_267_6
    · exact alpha_part_267_7
    · exact alpha_part_267_8
    · exact alpha_part_267_9
    · exact alpha_part_267_10
    · exact alpha_part_267_11
    · exact alpha_part_267_12
    · exact alpha_part_267_13
    · exact alpha_part_267_14
    · exact alpha_part_267_15
    · exact alpha_part_267_16
    · exact alpha_part_267_17
    · exact alpha_part_267_18
    · exact alpha_part_267_19
    · exact alpha_part_267_20
    · exact alpha_part_267_21
    · exact alpha_part_267_22
    · exact alpha_part_267_23
    · exact alpha_part_267_24
    · exact alpha_part_267_25
    · exact alpha_part_267_26
    · exact alpha_part_267_27
    · exact alpha_part_267_28
    · exact alpha_part_267_29
    · exact alpha_part_267_30
    · exact alpha_part_267_31
    · exact alpha_part_267_32
    · exact alpha_part_267_33
    · exact alpha_part_267_34
    · exact alpha_part_267_35
    · exact alpha_part_267_36
    · exact alpha_part_267_37
    · exact alpha_part_267_38
    · exact alpha_part_267_39
    · exact alpha_part_267_40
    · exact alpha_part_267_41
    · exact alpha_part_267_42
    · exact alpha_part_267_43
    · exact alpha_part_267_44
    · exact alpha_part_267_45
    · exact alpha_part_267_46
    · exact alpha_part_267_47
    · exact alpha_part_267_48
    · exact alpha_part_267_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
