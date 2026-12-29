module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized868 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r8 col / rDen col % 65536) + 1228903362544240903296016 * (r496 col / rDen col % 65536) + 1177165682987279891077336 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r18 col / rDen col % 65536) + 1419396611140494324508426 * (r506 col / rDen col % 65536) + 1192717573371179031907051 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r28 col / rDen col % 65536) + 1495436534715555516193088 * (r516 col / rDen col % 65536) + 1060195465584086985903432 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r38 col / rDen col % 65536) + 1176082761827107643007932 * (r526 col / rDen col % 65536) + 1281165782584640903780070 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r48 col / rDen col % 65536) + 1130483702841253368622069 * (r536 col / rDen col % 65536) + 1128836271370143684899785 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r58 col / rDen col % 65536) + 1037462016752933198016168 * (r546 col / rDen col % 65536) + 1339567745807407602885280 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r68 col / rDen col % 65536) + 1249562849813512843947951 * (r556 col / rDen col % 65536) + 1097450230948279941467151 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r78 col / rDen col % 65536) + 1274414907746261318512522 * (r566 col / rDen col % 65536) + 1187325648578574773984596 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r88 col / rDen col % 65536) + 1245521507335561057787581 * (r576 col / rDen col % 65536) + 1267351961133469970057226 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r98 col / rDen col % 65536) + 1112700314927243378327675 * (r586 col / rDen col % 65536) + 1189765929874380307586839 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r108 col / rDen col % 65536) + 1199880786680463231009096 * (r596 col / rDen col % 65536) + 1220037249029327739258052 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r118 col / rDen col % 65536) + 1223822501711979894121896 * (r606 col / rDen col % 65536) + 1194506230520168266099708 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r128 col / rDen col % 65536) + 1265728827814791155056286 * (r616 col / rDen col % 65536) + 1146103874398128399823486 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r138 col / rDen col % 65536) + 1138824362798375684894176 * (r626 col / rDen col % 65536) + 1313882207644406024960032 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r148 col / rDen col % 65536) + 1213888338299983794228379 * (r636 col / rDen col % 65536) + 1218774688686475613981908 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r158 col / rDen col % 65536) + 1416797275052404176138826 * (r646 col / rDen col % 65536) + 1407705809682205861355056 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r168 col / rDen col % 65536) + 1124461597358100769292585 * (r656 col / rDen col % 65536) + 1289190695988334686962755 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r178 col / rDen col % 65536) + 1193010457128892003591243 * (r666 col / rDen col % 65536) + 1293783286642020397988590 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r188 col / rDen col % 65536) + 1223077039114486603699258 * (r676 col / rDen col % 65536) + 1159622805783779529737008 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r198 col / rDen col % 65536) + 1201575516675353565704752 * (r686 col / rDen col % 65536) + 1260220231053951374523960 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r208 col / rDen col % 65536) + 1255830841568449501146473 * (r696 col / rDen col % 65536) + 1208813985064583220984277 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r218 col / rDen col % 65536) + 1208464016334243270263011 * (r706 col / rDen col % 65536) + 1183183287318288053300826 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r228 col / rDen col % 65536) + 1235273425966466844951244 * (r716 col / rDen col % 65536) + 1230797931458375580230542 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r238 col / rDen col % 65536) + 1211426974682952201787450 * (r726 col / rDen col % 65536) + 1156191593272842502132240 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r248 col / rDen col % 65536) + 1301578071154057217899102 * (r736 col / rDen col % 65536) + 1193287507585331375396170 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r258 col / rDen col % 65536) + 1252819896208232597724816 * (r746 col / rDen col % 65536) + 1216856001295367290961411 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r268 col / rDen col % 65536) + 1202222511523144837262386 * (r756 col / rDen col % 65536) + 1209055888791337638018336 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r278 col / rDen col % 65536) + 906608408792695394054952 * (r766 col / rDen col % 65536) + 1177039986343480225685896 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r288 col / rDen col % 65536) + 1132411305398571864192913 * (r776 col / rDen col % 65536) + 1319335969200054937798221 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r298 col / rDen col % 65536) + 1164677121483737941950042 * (r786 col / rDen col % 65536) + 1204059930946683855048652 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r308 col / rDen col % 65536) + 1212244941160210785641219 * (r796 col / rDen col % 65536) + 1188666092619220347882580 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r318 col / rDen col % 65536) + 1066100304320871913072873 * (r806 col / rDen col % 65536) + 1329641145611303928610354 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r328 col / rDen col % 65536) + 1209840284387567290939856 * (r816 col / rDen col % 65536) + 1235094962034592015563936 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r338 col / rDen col % 65536) + 1161520994854677548547094 * (r826 col / rDen col % 65536) + 1253974860712366624590727 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r348 col / rDen col % 65536) + 1196216257964394527215027 * (r836 col / rDen col % 65536) + 1330434262340198648256022 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r358 col / rDen col % 65536) + 763906650175623456695432 * (r846 col / rDen col % 65536) + 1237239506616829654314442 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r368 col / rDen col % 65536) + 1174546678037662662263449 * (r856 col / rDen col % 65536) + 1218215805079418104503358 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r378 col / rDen col % 65536) + 1208389996420826865898627 * (r866 col / rDen col % 65536) + 1234286693486957088252418 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r388 col / rDen col % 65536) + 1169557227423290274415438 * (r876 col / rDen col % 65536) + 1380344929776486352755490 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r398 col / rDen col % 65536) + 1239294620612447559993997 * (r886 col / rDen col % 65536) + 1366929094147131631018826 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r408 col / rDen col % 65536) + 1135998537509251144365376 * (r896 col / rDen col % 65536) + 1328863258020313797038596 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r418 col / rDen col % 65536) + 1191993095092623167700969 * (r906 col / rDen col % 65536) + 1123757363424551877536379 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r428 col / rDen col % 65536) + 1215571540054363511045926 * (r916 col / rDen col % 65536) + 1161105190250010824572096 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r438 col / rDen col % 65536) + 852678748499989357066376 * (r926 col / rDen col % 65536) + 979447682830034145879576 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r448 col / rDen col % 65536) + 1082631900618156673879393 * (r936 col / rDen col % 65536) + 1121398087857486938329549 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r458 col / rDen col % 65536) + 1173992280414292197756439 * (r946 col / rDen col % 65536) + 1206043950339069757504104 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r468 col / rDen col % 65536) + 1262661735135405092640104 * (r956 col / rDen col % 65536) + 1219915364636711695177760 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r478 col / rDen col % 65536) + 1069027806843937132754178 * (r966 col / rDen col % 65536) + 1098638826899960848909199 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r488 col / rDen col % 65536) + 1127567225675244910021212 * (r976 col / rDen col % 65536) + 1325971998016528266757838 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176359370796304896571801315 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_868 (col : Nat) : specialized868 col = jrNat 868 col := by
  rfl

def alphaSpecial868 (b : Nat) : Nat :=
  sumNat (fun j => (specialized868 (20*b+j) - if 868 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_868 (b : Nat) : alphaPart 868 b = alphaSpecial868 b := by
  unfold alphaPart alphaSpecial868
  simp only [specialized_correct_868]

theorem alpha_part_868_0 : alphaPart 868 0 = 4001246191557794747311858 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_1 : alphaPart 868 1 = 4577665572227743605869800 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_2 : alphaPart 868 2 = 6518622568977376822940691 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_3 : alphaPart 868 3 = 7129407346561629042282451 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_4 : alphaPart 868 4 = 5629626909809742797059445 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_5 : alphaPart 868 5 = 5247756761581164299865563 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_6 : alphaPart 868 6 = 4811992526226645550235320 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_7 : alphaPart 868 7 = 6206703671980327193218886 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_8 : alphaPart 868 8 = 5493579012469260631348037 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_9 : alphaPart 868 9 = 4750343266397736734381029 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_10 : alphaPart 868 10 = 4866087286662278441299840 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_11 : alphaPart 868 11 = 4834581291124429305812152 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_12 : alphaPart 868 12 = 4630944101524421579553992 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_13 : alphaPart 868 13 = 6046753515716538399390704 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_14 : alphaPart 868 14 = 5991740953537985178813662 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_15 : alphaPart 868 15 = 6373130709232334848143116 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_16 : alphaPart 868 16 = 5068513077671932585695556 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_17 : alphaPart 868 17 = 8686703219151037304511517 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_18 : alphaPart 868 18 = 5321781972478261195408714 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_19 : alphaPart 868 19 = 4981809184717389583001891 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_20 : alphaPart 868 20 = 5287710773035832233798768 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_21 : alphaPart 868 21 = 4731300207935815015310502 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_22 : alphaPart 868 22 = 6529930869042057909063411 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_23 : alphaPart 868 23 = 4524637031615049717223146 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_24 : alphaPart 868 24 = 5893128650687196872057302 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_25 : alphaPart 868 25 = 5837330535425565072210197 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_26 : alphaPart 868 26 = 5870395317060434382427201 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_27 : alphaPart 868 27 = 7367381150640040448726440 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_28 : alphaPart 868 28 = 3737594004138088460682767 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_29 : alphaPart 868 29 = 6729444751622095719426391 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_30 : alphaPart 868 30 = 6614945096978393264371007 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_31 : alphaPart 868 31 = 5685617711602465639807908 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_32 : alphaPart 868 32 = 6687910800074021081103754 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_33 : alphaPart 868 33 = 5817720287966290906144826 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_34 : alphaPart 868 34 = 4797026391824144165397524 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_35 : alphaPart 868 35 = 8182071085560422516830330 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_36 : alphaPart 868 36 = 3633314982061134571752202 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_37 : alphaPart 868 37 = 5043754674200211338087438 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_38 : alphaPart 868 38 = 4596622307550020581877807 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_39 : alphaPart 868 39 = 5537817963187925052799879 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_40 : alphaPart 868 40 = 4398584240655136653736470 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_41 : alphaPart 868 41 = 4205593368547506748303916 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_42 : alphaPart 868 42 = 7110143746715583408622906 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_43 : alphaPart 868 43 = 6790272935128864330139238 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_44 : alphaPart 868 44 = 5462363259322561248497593 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_45 : alphaPart 868 45 = 5513335133827604708325623 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_46 : alphaPart 868 46 = 5270890548553634557993118 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_47 : alphaPart 868 47 = 7030803389385148847860465 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_48 : alphaPart 868 48 = 4821046092418253551692865 := by
  rw [alpha_special_eq_868]
  decide +kernel
theorem alpha_part_868_49 : alphaPart 868 49 = 4676269165305720795965867 := by
  rw [alpha_special_eq_868]
  decide +kernel

def alphaValues868 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4001246191557794747311858 else (if b < 2 then 4577665572227743605869800 else 6518622568977376822940691)) else (if b < 4 then 7129407346561629042282451 else (if b < 5 then 5629626909809742797059445 else 5247756761581164299865563))) else (if b < 9 then (if b < 7 then 4811992526226645550235320 else (if b < 8 then 6206703671980327193218886 else 5493579012469260631348037)) else (if b < 10 then 4750343266397736734381029 else (if b < 11 then 4866087286662278441299840 else 4834581291124429305812152)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4630944101524421579553992 else (if b < 14 then 6046753515716538399390704 else 5991740953537985178813662)) else (if b < 16 then 6373130709232334848143116 else (if b < 17 then 5068513077671932585695556 else 8686703219151037304511517))) else (if b < 21 then (if b < 19 then 5321781972478261195408714 else (if b < 20 then 4981809184717389583001891 else 5287710773035832233798768)) else (if b < 23 then (if b < 22 then 4731300207935815015310502 else 6529930869042057909063411) else (if b < 24 then 4524637031615049717223146 else 5893128650687196872057302))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5837330535425565072210197 else (if b < 27 then 5870395317060434382427201 else 7367381150640040448726440)) else (if b < 29 then 3737594004138088460682767 else (if b < 30 then 6729444751622095719426391 else 6614945096978393264371007))) else (if b < 34 then (if b < 32 then 5685617711602465639807908 else (if b < 33 then 6687910800074021081103754 else 5817720287966290906144826)) else (if b < 35 then 4797026391824144165397524 else (if b < 36 then 8182071085560422516830330 else 3633314982061134571752202)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5043754674200211338087438 else (if b < 39 then 4596622307550020581877807 else 5537817963187925052799879)) else (if b < 41 then 4398584240655136653736470 else (if b < 42 then 4205593368547506748303916 else 7110143746715583408622906))) else (if b < 46 then (if b < 44 then 6790272935128864330139238 else (if b < 45 then 5462363259322561248497593 else 5513335133827604708325623)) else (if b < 48 then (if b < 47 then 5270890548553634557993118 else 7030803389385148847860465) else (if b < 49 then 4821046092418253551692865 else 4676269165305720795965867))))))

theorem alpha_row_868 : alphaRow 868 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 868 380000000000000000000000000 alphaValues868
  · intro b
    fin_cases b
    · exact alpha_part_868_0
    · exact alpha_part_868_1
    · exact alpha_part_868_2
    · exact alpha_part_868_3
    · exact alpha_part_868_4
    · exact alpha_part_868_5
    · exact alpha_part_868_6
    · exact alpha_part_868_7
    · exact alpha_part_868_8
    · exact alpha_part_868_9
    · exact alpha_part_868_10
    · exact alpha_part_868_11
    · exact alpha_part_868_12
    · exact alpha_part_868_13
    · exact alpha_part_868_14
    · exact alpha_part_868_15
    · exact alpha_part_868_16
    · exact alpha_part_868_17
    · exact alpha_part_868_18
    · exact alpha_part_868_19
    · exact alpha_part_868_20
    · exact alpha_part_868_21
    · exact alpha_part_868_22
    · exact alpha_part_868_23
    · exact alpha_part_868_24
    · exact alpha_part_868_25
    · exact alpha_part_868_26
    · exact alpha_part_868_27
    · exact alpha_part_868_28
    · exact alpha_part_868_29
    · exact alpha_part_868_30
    · exact alpha_part_868_31
    · exact alpha_part_868_32
    · exact alpha_part_868_33
    · exact alpha_part_868_34
    · exact alpha_part_868_35
    · exact alpha_part_868_36
    · exact alpha_part_868_37
    · exact alpha_part_868_38
    · exact alpha_part_868_39
    · exact alpha_part_868_40
    · exact alpha_part_868_41
    · exact alpha_part_868_42
    · exact alpha_part_868_43
    · exact alpha_part_868_44
    · exact alpha_part_868_45
    · exact alpha_part_868_46
    · exact alpha_part_868_47
    · exact alpha_part_868_48
    · exact alpha_part_868_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
