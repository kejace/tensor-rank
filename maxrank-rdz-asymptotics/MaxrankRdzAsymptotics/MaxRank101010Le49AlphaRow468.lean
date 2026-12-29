module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized468 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r4 col / rDen col % 65536) + 1156159787610831998176376 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r14 col / rDen col % 65536) + 1412220770233586389314550 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r24 col / rDen col % 65536) + 1299765990039162936334144 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r34 col / rDen col % 65536) + 1242507906891452961915426 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r44 col / rDen col % 65536) + 1241113072356722360863889 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r54 col / rDen col % 65536) + 1315009290822939543795508 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r64 col / rDen col % 65536) + 1229526868312409807749900 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r74 col / rDen col % 65536) + 1211644495441396155257077 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r84 col / rDen col % 65536) + 1176615188773443470460523 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r94 col / rDen col % 65536) + 1439574463140059678738794 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r104 col / rDen col % 65536) + 1079005008777190172338896 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r114 col / rDen col % 65536) + 1235333912056931256434736 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r124 col / rDen col % 65536) + 1129684178695735078101797 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r134 col / rDen col % 65536) + 1332506415851615593513426 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r144 col / rDen col % 65536) + 1198276746042583374989926 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r154 col / rDen col % 65536) + 1312745650746504488230966 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r164 col / rDen col % 65536) + 1228370433857533584041540 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r174 col / rDen col % 65536) + 1229627662062276970839706 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r184 col / rDen col % 65536) + 1205047625762148590664796 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r194 col / rDen col % 65536) + 1173438753665515064115376 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r204 col / rDen col % 65536) + 1172666183009938247327184 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r214 col / rDen col % 65536) + 1204923442073696937634714 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r224 col / rDen col % 65536) + 1222833962385045599299460 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r234 col / rDen col % 65536) + 1205692011941471709670009 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r244 col / rDen col % 65536) + 1146732381056889566764633 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r254 col / rDen col % 65536) + 1230886666809143607036400 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r264 col / rDen col % 65536) + 1169183102292726122957296 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r274 col / rDen col % 65536) + 1080006418330338115589802 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r284 col / rDen col % 65536) + 1065396942906196472510896 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r294 col / rDen col % 65536) + 1200503088471764275234158 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r304 col / rDen col % 65536) + 1170769808158651561086042 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r314 col / rDen col % 65536) + 1362822914490840747093660 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r324 col / rDen col % 65536) + 1209897353034357137859006 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r334 col / rDen col % 65536) + 1272366623557335801262336 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r344 col / rDen col % 65536) + 1210747914771664614526432 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r354 col / rDen col % 65536) + 1087110309968374403108964 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r364 col / rDen col % 65536) + 1096596995620592935489789 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r374 col / rDen col % 65536) + 1209194580373696160235475 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r384 col / rDen col % 65536) + 1291832940394139497217035 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r394 col / rDen col % 65536) + 1120307083374721938297232 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r404 col / rDen col % 65536) + 1176555204221549526721696 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r414 col / rDen col % 65536) + 1222589847607253822135189 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r424 col / rDen col % 65536) + 1219731560188309379178076 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r434 col / rDen col % 65536) + 1108364911396856651684661 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r444 col / rDen col % 65536) + 1261874020675950221883717 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r454 col / rDen col % 65536) + 1345953054279099606894667 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r464 col / rDen col % 65536) + 1049988148463762265528378 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r474 col / rDen col % 65536) + 1314992903241344825003280 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r484 col / rDen col % 65536) + 1101698743464978415523680 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176793944546765655548121684 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_468 (col : Nat) : specialized468 col = jrNat 468 col := by
  rfl

def alphaSpecial468 (b : Nat) : Nat :=
  sumNat (fun j => (specialized468 (20*b+j) - if 468 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_468 (b : Nat) : alphaPart 468 b = alphaSpecial468 b := by
  unfold alphaPart alphaSpecial468
  simp only [specialized_correct_468]

theorem alpha_part_468_0 : alphaPart 468 0 = 7765811682433331077693482 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_1 : alphaPart 468 1 = 5616977310062573791206654 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_2 : alphaPart 468 2 = 7339215071686437196067003 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_3 : alphaPart 468 3 = 8122570219716127464321710 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_4 : alphaPart 468 4 = 3537834352598264125657324 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_5 : alphaPart 468 5 = 7239712687557266162717508 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_6 : alphaPart 468 6 = 6477092526386563013778833 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_7 : alphaPart 468 7 = 4286146670168496452629809 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_8 : alphaPart 468 8 = 5545074340419158248505378 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_9 : alphaPart 468 9 = 6813670617107594205300871 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_10 : alphaPart 468 10 = 4962047753744386743797733 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_11 : alphaPart 468 11 = 5612107124026589191027498 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_12 : alphaPart 468 12 = 6464077843830727282321505 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_13 : alphaPart 468 13 = 5095184094261526795815456 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_14 : alphaPart 468 14 = 5970754087393278778595394 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_15 : alphaPart 468 15 = 6565323489377709397515865 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_16 : alphaPart 468 16 = 5694456510632829921269995 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_17 : alphaPart 468 17 = 5677849609263642529438202 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_18 : alphaPart 468 18 = 6384033656729292402302973 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_19 : alphaPart 468 19 = 4704284583210201312002098 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_20 : alphaPart 468 20 = 5472007331998937752674278 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_21 : alphaPart 468 21 = 6033559418691517616325675 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_22 : alphaPart 468 22 = 7211709661190177065977123 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_23 : alphaPart 468 23 = 3471793355015820189242027 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_24 : alphaPart 468 24 = 6211256830846297738391914 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_25 : alphaPart 468 25 = 7070426819813693120594027 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_26 : alphaPart 468 26 = 7250239715311865633690022 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_27 : alphaPart 468 27 = 4490746180950699034472451 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_28 : alphaPart 468 28 = 7391567308193285283232588 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_29 : alphaPart 468 29 = 4357810851654693405196986 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_30 : alphaPart 468 30 = 7474445595695514951297393 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_31 : alphaPart 468 31 = 4729441345786904767807528 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_32 : alphaPart 468 32 = 6848244493799066245090837 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_33 : alphaPart 468 33 = 5091645445052213987156988 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_34 : alphaPart 468 34 = 5837535822701946277273318 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_35 : alphaPart 468 35 = 6108346070393927069205115 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_36 : alphaPart 468 36 = 5809520789216634482017422 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_37 : alphaPart 468 37 = 5640627658715268959998090 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_38 : alphaPart 468 38 = 4031594279369645491031625 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_39 : alphaPart 468 39 = 6857147969992981424180722 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_40 : alphaPart 468 40 = 6627601646087555692935485 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_41 : alphaPart 468 41 = 5715587007639598985819282 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_42 : alphaPart 468 42 = 5729024627394367327296846 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_43 : alphaPart 468 43 = 6823885798230375504435640 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_44 : alphaPart 468 44 = 5855586923049757408311637 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_45 : alphaPart 468 45 = 5587906436105091358347034 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_46 : alphaPart 468 46 = 5473086931708177776355280 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_47 : alphaPart 468 47 = 5773469243601088443171912 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_48 : alphaPart 468 48 = 5506200255890514798739573 := by
  rw [alpha_special_eq_468]
  decide +kernel
theorem alpha_part_468_49 : alphaPart 468 49 = 7177484819675447825715215 := by
  rw [alpha_special_eq_468]
  decide +kernel

def alphaValues468 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7765811682433331077693482 else (if b < 2 then 5616977310062573791206654 else 7339215071686437196067003)) else (if b < 4 then 8122570219716127464321710 else (if b < 5 then 3537834352598264125657324 else 7239712687557266162717508))) else (if b < 9 then (if b < 7 then 6477092526386563013778833 else (if b < 8 then 4286146670168496452629809 else 5545074340419158248505378)) else (if b < 10 then 6813670617107594205300871 else (if b < 11 then 4962047753744386743797733 else 5612107124026589191027498)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6464077843830727282321505 else (if b < 14 then 5095184094261526795815456 else 5970754087393278778595394)) else (if b < 16 then 6565323489377709397515865 else (if b < 17 then 5694456510632829921269995 else 5677849609263642529438202))) else (if b < 21 then (if b < 19 then 6384033656729292402302973 else (if b < 20 then 4704284583210201312002098 else 5472007331998937752674278)) else (if b < 23 then (if b < 22 then 6033559418691517616325675 else 7211709661190177065977123) else (if b < 24 then 3471793355015820189242027 else 6211256830846297738391914))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7070426819813693120594027 else (if b < 27 then 7250239715311865633690022 else 4490746180950699034472451)) else (if b < 29 then 7391567308193285283232588 else (if b < 30 then 4357810851654693405196986 else 7474445595695514951297393))) else (if b < 34 then (if b < 32 then 4729441345786904767807528 else (if b < 33 then 6848244493799066245090837 else 5091645445052213987156988)) else (if b < 35 then 5837535822701946277273318 else (if b < 36 then 6108346070393927069205115 else 5809520789216634482017422)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5640627658715268959998090 else (if b < 39 then 4031594279369645491031625 else 6857147969992981424180722)) else (if b < 41 then 6627601646087555692935485 else (if b < 42 then 5715587007639598985819282 else 5729024627394367327296846))) else (if b < 46 then (if b < 44 then 6823885798230375504435640 else (if b < 45 then 5855586923049757408311637 else 5587906436105091358347034)) else (if b < 48 then (if b < 47 then 5473086931708177776355280 else 5773469243601088443171912) else (if b < 49 then 5506200255890514798739573 else 7177484819675447825715215))))))

theorem alpha_row_468 : alphaRow 468 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 468 380000000000000000000000000 alphaValues468
  · intro b
    fin_cases b
    · exact alpha_part_468_0
    · exact alpha_part_468_1
    · exact alpha_part_468_2
    · exact alpha_part_468_3
    · exact alpha_part_468_4
    · exact alpha_part_468_5
    · exact alpha_part_468_6
    · exact alpha_part_468_7
    · exact alpha_part_468_8
    · exact alpha_part_468_9
    · exact alpha_part_468_10
    · exact alpha_part_468_11
    · exact alpha_part_468_12
    · exact alpha_part_468_13
    · exact alpha_part_468_14
    · exact alpha_part_468_15
    · exact alpha_part_468_16
    · exact alpha_part_468_17
    · exact alpha_part_468_18
    · exact alpha_part_468_19
    · exact alpha_part_468_20
    · exact alpha_part_468_21
    · exact alpha_part_468_22
    · exact alpha_part_468_23
    · exact alpha_part_468_24
    · exact alpha_part_468_25
    · exact alpha_part_468_26
    · exact alpha_part_468_27
    · exact alpha_part_468_28
    · exact alpha_part_468_29
    · exact alpha_part_468_30
    · exact alpha_part_468_31
    · exact alpha_part_468_32
    · exact alpha_part_468_33
    · exact alpha_part_468_34
    · exact alpha_part_468_35
    · exact alpha_part_468_36
    · exact alpha_part_468_37
    · exact alpha_part_468_38
    · exact alpha_part_468_39
    · exact alpha_part_468_40
    · exact alpha_part_468_41
    · exact alpha_part_468_42
    · exact alpha_part_468_43
    · exact alpha_part_468_44
    · exact alpha_part_468_45
    · exact alpha_part_468_46
    · exact alpha_part_468_47
    · exact alpha_part_468_48
    · exact alpha_part_468_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
