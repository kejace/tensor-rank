module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized467 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1311472607965787081332336 * (r4 col / rDen col % 65536) + 1255076245464801747794956 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r987 col / rDen col % 65536))) + (1212640283706064750374450 * (r14 col / rDen col % 65536) + 1168111779656304456434122 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r997 col / rDen col % 65536))) + (1166644506635152355052771 * (r24 col / rDen col % 65536) + 1254324488182978562477656 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1007 col / rDen col % 65536))) + (1216329810474204866228580 * (r34 col / rDen col % 65536) + 1203300553789206090086676 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1017 col / rDen col % 65536))) + (1285246714146719545222860 * (r44 col / rDen col % 65536) + 1236130818378186597828732 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1027 col / rDen col % 65536))) + (1144946008494956167385152 * (r54 col / rDen col % 65536) + 1247204142285855771056692 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1037 col / rDen col % 65536))) + (1105888487512917067039851 * (r64 col / rDen col % 65536) + 1310924529841711268215876 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1047 col / rDen col % 65536))) + (1177256147127310082707326 * (r74 col / rDen col % 65536) + 1212589068418741185110131 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1057 col / rDen col % 65536))) + (1166268849718503442237826 * (r84 col / rDen col % 65536) + 1219291068442039132194171 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1067 col / rDen col % 65536))) + (1207283899188969310967503 * (r94 col / rDen col % 65536) + 1200540584829281437232254 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1077 col / rDen col % 65536))) + (1284055773997146196213885 * (r104 col / rDen col % 65536) + 1294321720837540804149640 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1087 col / rDen col % 65536))) + (1092717391610710540273402 * (r114 col / rDen col % 65536) + 1305942141490035045300980 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1097 col / rDen col % 65536))) + (1273958982796225753853788 * (r124 col / rDen col % 65536) + 1321462019130791221258348 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1107 col / rDen col % 65536))) + (1241394133469305204372460 * (r134 col / rDen col % 65536) + 1173434138152640651832394 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1117 col / rDen col % 65536))) + (1247621040369683996263412 * (r144 col / rDen col % 65536) + 1059583046841591214447426 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1127 col / rDen col % 65536))) + (1149554105787855652748392 * (r154 col / rDen col % 65536) + 1190470599476824194850514 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1137 col / rDen col % 65536))) + (1306766409442568370922144 * (r164 col / rDen col % 65536) + 1192376274976601376412544 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1147 col / rDen col % 65536))) + (1248840033572200444123882 * (r174 col / rDen col % 65536) + 1169137722325287532415386 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1157 col / rDen col % 65536))) + (1360617674549445984003088 * (r184 col / rDen col % 65536) + 1252253357060964166519816 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1167 col / rDen col % 65536))) + (1032027196598206950627704 * (r194 col / rDen col % 65536) + 1011513857324226402978576 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1177 col / rDen col % 65536))) + (1209121094862955337512252 * (r204 col / rDen col % 65536) + 1220818576620901078235072 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1187 col / rDen col % 65536))) + (987944497675282241841416 * (r214 col / rDen col % 65536) + 1517648086540222434275864 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1197 col / rDen col % 65536))) + (1199554119365806499844292 * (r224 col / rDen col % 65536) + 1204565306503179517767464 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1207 col / rDen col % 65536))) + (1365031719650093654529400 * (r234 col / rDen col % 65536) + 1350390758276064252602563 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1217 col / rDen col % 65536))) + (1248323138549564663427897 * (r244 col / rDen col % 65536) + 1270361504951891141868059 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1227 col / rDen col % 65536))) + (1213074073456848389233989 * (r254 col / rDen col % 65536) + 1213946937396056001613129 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1237 col / rDen col % 65536))) + (1208277046723295624470528 * (r264 col / rDen col % 65536) + 1188590155952530398601216 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1247 col / rDen col % 65536))) + (1220252885299285434408406 * (r274 col / rDen col % 65536) + 1109032190195972166250435 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1257 col / rDen col % 65536))) + (1194890861259366352701941 * (r284 col / rDen col % 65536) + 1191156127665126580466096 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1267 col / rDen col % 65536))) + (1225860543115702211792380 * (r294 col / rDen col % 65536) + 1203878391216534218643228 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1277 col / rDen col % 65536))) + (1125254284805827688806264 * (r304 col / rDen col % 65536) + 1126407808160480128428180 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1287 col / rDen col % 65536))) + (1215595794693234510386692 * (r314 col / rDen col % 65536) + 1203863023694632138483192 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1297 col / rDen col % 65536))) + (1189700429844097843471626 * (r324 col / rDen col % 65536) + 1179786413442746778157926 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1307 col / rDen col % 65536))) + (1256874395562181092161210 * (r334 col / rDen col % 65536) + 1162049764945232073523456 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1317 col / rDen col % 65536))) + (1216788653668196159618102 * (r344 col / rDen col % 65536) + 1208140904555069245082272 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1327 col / rDen col % 65536))) + (1200967904326878703125328 * (r354 col / rDen col % 65536) + 1158537197864707364941200 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1337 col / rDen col % 65536))) + (1257629102818516718124220 * (r364 col / rDen col % 65536) + 1416189963787026848958714 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1347 col / rDen col % 65536))) + (1147636346463165383135194 * (r374 col / rDen col % 65536) + 1266641070320617806355285 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1357 col / rDen col % 65536))) + (1357739251550324506564751 * (r384 col / rDen col % 65536) + 1040426987566760544822651 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1367 col / rDen col % 65536))) + (969214826760305230319026 * (r394 col / rDen col % 65536) + 1499540602604546181312400 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1377 col / rDen col % 65536))) + (1180262264170717631533412 * (r404 col / rDen col % 65536) + 1173121879532308622282824 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1387 col / rDen col % 65536))) + (1276155428994340792324701 * (r414 col / rDen col % 65536) + 1242168889525485633325251 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1397 col / rDen col % 65536))) + (1011858246241955457294592 * (r424 col / rDen col % 65536) + 1334969025801341996549304 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1407 col / rDen col % 65536))) + (1249973932870487334817385 * (r434 col / rDen col % 65536) + 1189283512912851652047071 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1417 col / rDen col % 65536))) + (1269285783167703609688339 * (r444 col / rDen col % 65536) + 1239597745307417139659899 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1427 col / rDen col % 65536))) + (1213890967128093286671336 * (r454 col / rDen col % 65536) + 1310421268653577058036541 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1437 col / rDen col % 65536))) + (1195635672489288643097252 * (r464 col / rDen col % 65536) + 1274902720861213410279042 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1447 col / rDen col % 65536))) + (1294749705924402556394798 * (r474 col / rDen col % 65536) + 1323571576004705710200464 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1457 col / rDen col % 65536))) + (1427925898032459961513181 * (r484 col / rDen col % 65536) + 1283813973813019533076336 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 178617035059208307519242337 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_467 (col : Nat) : specialized467 col = jrNat 467 col := by
  rfl

def alphaSpecial467 (b : Nat) : Nat :=
  sumNat (fun j => (specialized467 (20*b+j) - if 467 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_467 (b : Nat) : alphaPart 467 b = alphaSpecial467 b := by
  unfold alphaPart alphaSpecial467
  simp only [specialized_correct_467]

theorem alpha_part_467_0 : alphaPart 467 0 = 4141936291854740186152861 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_1 : alphaPart 467 1 = 6788984496938618402554923 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_2 : alphaPart 467 2 = 6515195660246332738444236 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_3 : alphaPart 467 3 = 5300815964081028357562236 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_4 : alphaPart 467 4 = 4132350143464739817815099 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_5 : alphaPart 467 5 = 5133697872631244679830472 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_6 : alphaPart 467 6 = 4212543230246622946426416 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_7 : alphaPart 467 7 = 4194377599018144822948129 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_8 : alphaPart 467 8 = 6303538089944594339575977 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_9 : alphaPart 467 9 = 7165429217999154798388010 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_10 : alphaPart 467 10 = 4723519889487167243578835 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_11 : alphaPart 467 11 = 6950793936535174388291446 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_12 : alphaPart 467 12 = 4497078305814828972201333 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_13 : alphaPart 467 13 = 5567303621614801038857305 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_14 : alphaPart 467 14 = 4226606821790487610647816 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_15 : alphaPart 467 15 = 5799330128542530854487120 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_16 : alphaPart 467 16 = 6551920123558400519805487 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_17 : alphaPart 467 17 = 7532067756299023706480640 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_18 : alphaPart 467 18 = 5221276029352646711688214 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_19 : alphaPart 467 19 = 5803043103055698177904669 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_20 : alphaPart 467 20 = 6154067974790457567864611 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_21 : alphaPart 467 21 = 5577344011420239213019598 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_22 : alphaPart 467 22 = 6035357209359321591446606 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_23 : alphaPart 467 23 = 4657557400055674521926410 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_24 : alphaPart 467 24 = 6068914478329260613578284 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_25 : alphaPart 467 25 = 6035697449038727231013824 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_26 : alphaPart 467 26 = 4529299577232286632788876 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_27 : alphaPart 467 27 = 5554124259135091942233338 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_28 : alphaPart 467 28 = 7161297306683972326646536 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_29 : alphaPart 467 29 = 4102872415585463252722420 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_30 : alphaPart 467 30 = 5752407987007696344914044 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_31 : alphaPart 467 31 = 6856532586423239623637720 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_32 : alphaPart 467 32 = 5356064894561865004654259 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_33 : alphaPart 467 33 = 9771096897654131291379058 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_34 : alphaPart 467 34 = 6453952948957166438685313 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_35 : alphaPart 467 35 = 5382563071700342996634833 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_36 : alphaPart 467 36 = 4459000740050559789585555 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_37 : alphaPart 467 37 = 5815717847494064108786359 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_38 : alphaPart 467 38 = 6729726611614306200309088 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_39 : alphaPart 467 39 = 6313388076004073081760400 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_40 : alphaPart 467 40 = 7343080976797205301811407 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_41 : alphaPart 467 41 = 6299352125887468992895442 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_42 : alphaPart 467 42 = 4535271035933260324112329 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_43 : alphaPart 467 43 = 5355904059343987221724287 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_44 : alphaPart 467 44 = 4974771792576598292622547 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_45 : alphaPart 467 45 = 4698422331325185734484521 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_46 : alphaPart 467 46 = 6455162480384056128069984 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_47 : alphaPart 467 47 = 5321295443124095545889652 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_48 : alphaPart 467 48 = 5726043107535463454300350 := by
  rw [alpha_special_eq_467]
  decide +kernel
theorem alpha_part_467_49 : alphaPart 467 49 = 6171385420077374786229741 := by
  rw [alpha_special_eq_467]
  decide +kernel

def alphaValues467 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4141936291854740186152861 else (if b < 2 then 6788984496938618402554923 else 6515195660246332738444236)) else (if b < 4 then 5300815964081028357562236 else (if b < 5 then 4132350143464739817815099 else 5133697872631244679830472))) else (if b < 9 then (if b < 7 then 4212543230246622946426416 else (if b < 8 then 4194377599018144822948129 else 6303538089944594339575977)) else (if b < 10 then 7165429217999154798388010 else (if b < 11 then 4723519889487167243578835 else 6950793936535174388291446)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4497078305814828972201333 else (if b < 14 then 5567303621614801038857305 else 4226606821790487610647816)) else (if b < 16 then 5799330128542530854487120 else (if b < 17 then 6551920123558400519805487 else 7532067756299023706480640))) else (if b < 21 then (if b < 19 then 5221276029352646711688214 else (if b < 20 then 5803043103055698177904669 else 6154067974790457567864611)) else (if b < 23 then (if b < 22 then 5577344011420239213019598 else 6035357209359321591446606) else (if b < 24 then 4657557400055674521926410 else 6068914478329260613578284))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6035697449038727231013824 else (if b < 27 then 4529299577232286632788876 else 5554124259135091942233338)) else (if b < 29 then 7161297306683972326646536 else (if b < 30 then 4102872415585463252722420 else 5752407987007696344914044))) else (if b < 34 then (if b < 32 then 6856532586423239623637720 else (if b < 33 then 5356064894561865004654259 else 9771096897654131291379058)) else (if b < 35 then 6453952948957166438685313 else (if b < 36 then 5382563071700342996634833 else 4459000740050559789585555)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5815717847494064108786359 else (if b < 39 then 6729726611614306200309088 else 6313388076004073081760400)) else (if b < 41 then 7343080976797205301811407 else (if b < 42 then 6299352125887468992895442 else 4535271035933260324112329))) else (if b < 46 then (if b < 44 then 5355904059343987221724287 else (if b < 45 then 4974771792576598292622547 else 4698422331325185734484521)) else (if b < 48 then (if b < 47 then 6455162480384056128069984 else 5321295443124095545889652) else (if b < 49 then 5726043107535463454300350 else 6171385420077374786229741))))))

theorem alpha_row_467 : alphaRow 467 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 467 380000000000000000000000000 alphaValues467
  · intro b
    fin_cases b
    · exact alpha_part_467_0
    · exact alpha_part_467_1
    · exact alpha_part_467_2
    · exact alpha_part_467_3
    · exact alpha_part_467_4
    · exact alpha_part_467_5
    · exact alpha_part_467_6
    · exact alpha_part_467_7
    · exact alpha_part_467_8
    · exact alpha_part_467_9
    · exact alpha_part_467_10
    · exact alpha_part_467_11
    · exact alpha_part_467_12
    · exact alpha_part_467_13
    · exact alpha_part_467_14
    · exact alpha_part_467_15
    · exact alpha_part_467_16
    · exact alpha_part_467_17
    · exact alpha_part_467_18
    · exact alpha_part_467_19
    · exact alpha_part_467_20
    · exact alpha_part_467_21
    · exact alpha_part_467_22
    · exact alpha_part_467_23
    · exact alpha_part_467_24
    · exact alpha_part_467_25
    · exact alpha_part_467_26
    · exact alpha_part_467_27
    · exact alpha_part_467_28
    · exact alpha_part_467_29
    · exact alpha_part_467_30
    · exact alpha_part_467_31
    · exact alpha_part_467_32
    · exact alpha_part_467_33
    · exact alpha_part_467_34
    · exact alpha_part_467_35
    · exact alpha_part_467_36
    · exact alpha_part_467_37
    · exact alpha_part_467_38
    · exact alpha_part_467_39
    · exact alpha_part_467_40
    · exact alpha_part_467_41
    · exact alpha_part_467_42
    · exact alpha_part_467_43
    · exact alpha_part_467_44
    · exact alpha_part_467_45
    · exact alpha_part_467_46
    · exact alpha_part_467_47
    · exact alpha_part_467_48
    · exact alpha_part_467_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
