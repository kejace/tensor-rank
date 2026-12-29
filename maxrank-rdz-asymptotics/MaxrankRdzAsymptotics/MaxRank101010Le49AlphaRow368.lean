module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized368 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1091679076679025689620576 * (r3 col / rDen col % 65536) + 1272415809643325719263936 * (r496 col / rDen col % 65536) + 1107989945524149298352416 * (r988 col / rDen col % 65536))) + (1190424054172753011043982 * (r13 col / rDen col % 65536) + 1159565578464902581408020 * (r506 col / rDen col % 65536) + 1212727026125949442333782 * (r998 col / rDen col % 65536))) + (1124323301568396269401128 * (r23 col / rDen col % 65536) + 1284929987275172917554448 * (r516 col / rDen col % 65536) + 1169471355372454631204362 * (r1008 col / rDen col % 65536))) + (1164724980941485092490410 * (r33 col / rDen col % 65536) + 1228379140856320653454450 * (r526 col / rDen col % 65536) + 1166137257866353996569877 * (r1018 col / rDen col % 65536))) + (1299223927810014442876733 * (r43 col / rDen col % 65536) + 1219062301428553608059349 * (r536 col / rDen col % 65536) + 1219275186544783133104425 * (r1028 col / rDen col % 65536))) + (1031613963263911051812928 * (r53 col / rDen col % 65536) + 1048794772432045053849876 * (r546 col / rDen col % 65536) + 1330933077695062451050576 * (r1038 col / rDen col % 65536))) + (1188114996697447167231857 * (r63 col / rDen col % 65536) + 1176296138417699495493760 * (r556 col / rDen col % 65536) + 1298435631272149496828032 * (r1048 col / rDen col % 65536))) + (1185422209121054553474706 * (r73 col / rDen col % 65536) + 1300912679164391898376525 * (r566 col / rDen col % 65536) + 1178585927030528998622906 * (r1058 col / rDen col % 65536))) + (1341896443867524202213666 * (r83 col / rDen col % 65536) + 1287697876082026540080871 * (r576 col / rDen col % 65536) + 1334687831630647145856126 * (r1068 col / rDen col % 65536))) + (1254089339617300152912613 * (r93 col / rDen col % 65536) + 1494438757800155332646770 * (r586 col / rDen col % 65536) + 1265775575121978423499354 * (r1078 col / rDen col % 65536))) + (1094623558595366528057746 * (r103 col / rDen col % 65536) + 1324179866991811070792296 * (r596 col / rDen col % 65536) + 1067341237058549142253012 * (r1088 col / rDen col % 65536))) + (1177293586501903258081816 * (r113 col / rDen col % 65536) + 1100425250709262083561356 * (r606 col / rDen col % 65536) + 1313951462902598518508434 * (r1098 col / rDen col % 65536))) + (1163133136133116925850217 * (r123 col / rDen col % 65536) + 1181561003591624564642361 * (r616 col / rDen col % 65536) + 1239190255029722489743561 * (r1108 col / rDen col % 65536))) + (1095872466837646898131676 * (r133 col / rDen col % 65536) + 1295800334493465990485426 * (r626 col / rDen col % 65536) + 1078856692557518686603502 * (r1118 col / rDen col % 65536))) + (1211685030824222615293980 * (r143 col / rDen col % 65536) + 1203325238974578729498847 * (r636 col / rDen col % 65536) + 1197810620066270577775300 * (r1128 col / rDen col % 65536))) + (1542921364369956089446456 * (r153 col / rDen col % 65536) + 1464664484149128400524331 * (r646 col / rDen col % 65536) + 1453479498661151436098152 * (r1138 col / rDen col % 65536))) + (1093969633924118746701715 * (r163 col / rDen col % 65536) + 1111804041370292346130996 * (r656 col / rDen col % 65536) + 1301218950548817231617596 * (r1148 col / rDen col % 65536))) + (1188158358362022554925034 * (r173 col / rDen col % 65536) + 1218615921284763220732421 * (r666 col / rDen col % 65536) + 1157260173689042075964466 * (r1158 col / rDen col % 65536))) + (1195348070821307304166072 * (r183 col / rDen col % 65536) + 1217363737839408828530963 * (r676 col / rDen col % 65536) + 1179528014079630524538088 * (r1168 col / rDen col % 65536))) + (1177126261834758818809000 * (r193 col / rDen col % 65536) + 1208253859550365127508184 * (r686 col / rDen col % 65536) + 1213615122394651777671548 * (r1178 col / rDen col % 65536))) + (1208330448033551437179949 * (r203 col / rDen col % 65536) + 799981189791263943638869 * (r696 col / rDen col % 65536) + 1209900856759159925697745 * (r1188 col / rDen col % 65536))) + (1211790694535066074683166 * (r213 col / rDen col % 65536) + 1207677670035363873065155 * (r706 col / rDen col % 65536) + 1139349590472099407442586 * (r1198 col / rDen col % 65536))) + (1238817472668010374286714 * (r223 col / rDen col % 65536) + 1205331870387409375520900 * (r716 col / rDen col % 65536) + 1205942350892317146555514 * (r1208 col / rDen col % 65536))) + (1205357327929434984380392 * (r233 col / rDen col % 65536) + 1208578201500096694105363 * (r726 col / rDen col % 65536) + 1216254982274084656742008 * (r1218 col / rDen col % 65536))) + (1169042570635335160796035 * (r243 col / rDen col % 65536) + 1295010796952429219211763 * (r736 col / rDen col % 65536) + 1194395965085722630570129 * (r1228 col / rDen col % 65536))) + (1227069024518129036255280 * (r253 col / rDen col % 65536) + 1306235766523055507644288 * (r746 col / rDen col % 65536) + 1226506450492720298634664 * (r1238 col / rDen col % 65536))) + (1207657899469271994230032 * (r263 col / rDen col % 65536) + 1332638114746942711131169 * (r756 col / rDen col % 65536) + 1206525339708742686828304 * (r1248 col / rDen col % 65536))) + (1223544154486151912617396 * (r273 col / rDen col % 65536) + 1243742749580021990239098 * (r766 col / rDen col % 65536) + 1212598009121913880733266 * (r1258 col / rDen col % 65536))) + (1095563032397775238023541 * (r283 col / rDen col % 65536) + 1299013298484142555509295 * (r776 col / rDen col % 65536) + 1078929934263121960959091 * (r1268 col / rDen col % 65536))) + (1237185085874281142656990 * (r293 col / rDen col % 65536) + 806907246159120541489964 * (r786 col / rDen col % 65536) + 1164717115098754589771944 * (r1278 col / rDen col % 65536))) + (1170236423391383963827228 * (r303 col / rDen col % 65536) + 1205073322959146646853525 * (r796 col / rDen col % 65536) + 1232441237600662814825548 * (r1288 col / rDen col % 65536))) + (1006174256305576615471410 * (r313 col / rDen col % 65536) + 1091219219125242399149180 * (r806 col / rDen col % 65536) + 1308410779432993921143672 * (r1298 col / rDen col % 65536))) + (1209566811011612083951218 * (r323 col / rDen col % 65536) + 1209117547079164370254366 * (r816 col / rDen col % 65536) + 1214412464342473099225756 * (r1308 col / rDen col % 65536))) + (1144033493938455896328474 * (r333 col / rDen col % 65536) + 1250348804030717370685142 * (r826 col / rDen col % 65536) + 1169561351191833147177063 * (r1318 col / rDen col % 65536))) + (1190673103381091473306562 * (r343 col / rDen col % 65536) + 1192649491458290797749315 * (r836 col / rDen col % 65536) + 1364533962679933271970870 * (r1328 col / rDen col % 65536))) + (1189687398859440526508500 * (r353 col / rDen col % 65536) + 1276094170985994958950012 * (r846 col / rDen col % 65536) + 1204652332520623592903947 * (r1338 col / rDen col % 65536))) + (1182530600370191454495070 * (r363 col / rDen col % 65536) + 1243195648577647944404914 * (r856 col / rDen col % 65536) + 1199665372775533359692668 * (r1348 col / rDen col % 65536))) + (1208640414888399789123574 * (r373 col / rDen col % 65536) + 1208466561137919835654061 * (r866 col / rDen col % 65536) + 1230662833684460968162846 * (r1358 col / rDen col % 65536))) + (1135704581074523857437919 * (r383 col / rDen col % 65536) + 1174421376752452391188105 * (r876 col / rDen col % 65536) + 1359165403070352253819839 * (r1368 col / rDen col % 65536))) + (1282022188047822926307826 * (r393 col / rDen col % 65536) + 1229310471323981547111574 * (r886 col / rDen col % 65536) + 1314983405507257110716876 * (r1378 col / rDen col % 65536))) + (1183010880450399125332816 * (r403 col / rDen col % 65536) + 1246316488142648177180176 * (r896 col / rDen col % 65536) + 1147432495387262464036701 * (r1388 col / rDen col % 65536))) + (1236559466776607935150667 * (r413 col / rDen col % 65536) + 1200833299885185293840199 * (r906 col / rDen col % 65536) + 1168221949948011277010709 * (r1398 col / rDen col % 65536))) + (1192031128200675886542976 * (r423 col / rDen col % 65536) + 1211905105545541982815426 * (r916 col / rDen col % 65536) + 1187487763415097155100736 * (r1408 col / rDen col % 65536))) + (1419076063794531796232163 * (r433 col / rDen col % 65536) + 1105956690555978067189548 * (r926 col / rDen col % 65536) + 1142597796737753577426500 * (r1418 col / rDen col % 65536))) + (1313123760046314385857197 * (r443 col / rDen col % 65536) + 1242965721810691810492669 * (r936 col / rDen col % 65536) + 1232517101381248084884793 * (r1428 col / rDen col % 65536))) + (1215629178631348013893720 * (r453 col / rDen col % 65536) + 1164105497792173255359205 * (r946 col / rDen col % 65536) + 1205228332576740525561400 * (r1438 col / rDen col % 65536))) + (1240941646266739046521748 * (r463 col / rDen col % 65536) + 957807087224109864515093 * (r956 col / rDen col % 65536) + 1157569467187230245993252 * (r1448 col / rDen col % 65536))) + (1288327706025632970987102 * (r473 col / rDen col % 65536) + 1271606517610052032265008 * (r966 col / rDen col % 65536) + 1258339428473408748448744 * (r1458 col / rDen col % 65536))) + (895355024117669708522898 * (r483 col / rDen col % 65536) + 987847289385885855891764 * (r976 col / rDen col % 65536) + 1526979461363430624563322 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177478423968747674263947214 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_368 (col : Nat) : specialized368 col = jrNat 368 col := by
  rfl

def alphaSpecial368 (b : Nat) : Nat :=
  sumNat (fun j => (specialized368 (20*b+j) - if 368 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_368 (b : Nat) : alphaPart 368 b = alphaSpecial368 b := by
  unfold alphaPart alphaSpecial368
  simp only [specialized_correct_368]

theorem alpha_part_368_0 : alphaPart 368 0 = 4184591403015202183009623 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_1 : alphaPart 368 1 = 6008494107667539767130731 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_2 : alphaPart 368 2 = 7771681687466548044798261 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_3 : alphaPart 368 3 = 6896906238510604332757888 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_4 : alphaPart 368 4 = 4992282346370324164550616 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_5 : alphaPart 368 5 = 3919534418624024110153647 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_6 : alphaPart 368 6 = 5591556440265473644329307 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_7 : alphaPart 368 7 = 6480745986799535390716290 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_8 : alphaPart 368 8 = 7582136345621326882921176 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_9 : alphaPart 368 9 = 6019035128268917092325668 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_10 : alphaPart 368 10 = 6737512317764370527882992 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_11 : alphaPart 368 11 = 8644337349737730997063012 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_12 : alphaPart 368 12 = 6819512225189365012971384 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_13 : alphaPart 368 13 = 6056883709068608876160850 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_14 : alphaPart 368 14 = 6370807573645885066892664 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_15 : alphaPart 368 15 = 4343635660559961589696325 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_16 : alphaPart 368 16 = 4132228844351794398235113 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_17 : alphaPart 368 17 = 5797013752779143353261986 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_18 : alphaPart 368 18 = 6881251367672851312665431 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_19 : alphaPart 368 19 = 4087244092753969798002152 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_20 : alphaPart 368 20 = 6455056950631215742024301 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_21 : alphaPart 368 21 = 6591937759829161079224717 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_22 : alphaPart 368 22 = 5861213237668492671834231 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_23 : alphaPart 368 23 = 5067546344250040982891279 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_24 : alphaPart 368 24 = 6253771152029782063217352 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_25 : alphaPart 368 25 = 9228854831355662153559560 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_26 : alphaPart 368 26 = 6415001220602273395360994 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_27 : alphaPart 368 27 = 6765388190673777015851186 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_28 : alphaPart 368 28 = 6071823190698053765846680 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_29 : alphaPart 368 29 = 5057342938949057865833276 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_30 : alphaPart 368 30 = 6537506979775735040555739 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_31 : alphaPart 368 31 = 5244867251514741427323795 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_32 : alphaPart 368 32 = 6240221393868383998354234 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_33 : alphaPart 368 33 = 6096450962476046549771320 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_34 : alphaPart 368 34 = 6116711871730542273188399 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_35 : alphaPart 368 35 = 6302100947261988783039423 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_36 : alphaPart 368 36 = 4992591817310641853442910 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_37 : alphaPart 368 37 = 4979587608565444217667985 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_38 : alphaPart 368 38 = 5798737699669435251132113 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_39 : alphaPart 368 39 = 5545041791267959173301571 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_40 : alphaPart 368 40 = 6288081245839155094057782 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_41 : alphaPart 368 41 = 4503502793786517850019080 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_42 : alphaPart 368 42 = 5892744104021454751986940 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_43 : alphaPart 368 43 = 7873557840943150103274421 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_44 : alphaPart 368 44 = 5784447731571342149748805 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_45 : alphaPart 368 45 = 6841755628421686585517319 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_46 : alphaPart 368 46 = 5477532013934540928818311 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_47 : alphaPart 368 47 = 7081777743380191772061892 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_48 : alphaPart 368 48 = 6592631891909715076591719 := by
  rw [alpha_special_eq_368]
  decide +kernel
theorem alpha_part_368_49 : alphaPart 368 49 = 6527515111506729967044110 := by
  rw [alpha_special_eq_368]
  decide +kernel

def alphaValues368 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4184591403015202183009623 else (if b < 2 then 6008494107667539767130731 else 7771681687466548044798261)) else (if b < 4 then 6896906238510604332757888 else (if b < 5 then 4992282346370324164550616 else 3919534418624024110153647))) else (if b < 9 then (if b < 7 then 5591556440265473644329307 else (if b < 8 then 6480745986799535390716290 else 7582136345621326882921176)) else (if b < 10 then 6019035128268917092325668 else (if b < 11 then 6737512317764370527882992 else 8644337349737730997063012)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6819512225189365012971384 else (if b < 14 then 6056883709068608876160850 else 6370807573645885066892664)) else (if b < 16 then 4343635660559961589696325 else (if b < 17 then 4132228844351794398235113 else 5797013752779143353261986))) else (if b < 21 then (if b < 19 then 6881251367672851312665431 else (if b < 20 then 4087244092753969798002152 else 6455056950631215742024301)) else (if b < 23 then (if b < 22 then 6591937759829161079224717 else 5861213237668492671834231) else (if b < 24 then 5067546344250040982891279 else 6253771152029782063217352))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 9228854831355662153559560 else (if b < 27 then 6415001220602273395360994 else 6765388190673777015851186)) else (if b < 29 then 6071823190698053765846680 else (if b < 30 then 5057342938949057865833276 else 6537506979775735040555739))) else (if b < 34 then (if b < 32 then 5244867251514741427323795 else (if b < 33 then 6240221393868383998354234 else 6096450962476046549771320)) else (if b < 35 then 6116711871730542273188399 else (if b < 36 then 6302100947261988783039423 else 4992591817310641853442910)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4979587608565444217667985 else (if b < 39 then 5798737699669435251132113 else 5545041791267959173301571)) else (if b < 41 then 6288081245839155094057782 else (if b < 42 then 4503502793786517850019080 else 5892744104021454751986940))) else (if b < 46 then (if b < 44 then 7873557840943150103274421 else (if b < 45 then 5784447731571342149748805 else 6841755628421686585517319)) else (if b < 48 then (if b < 47 then 5477532013934540928818311 else 7081777743380191772061892) else (if b < 49 then 6592631891909715076591719 else 6527515111506729967044110))))))

theorem alpha_row_368 : alphaRow 368 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 368 380000000000000000000000000 alphaValues368
  · intro b
    fin_cases b
    · exact alpha_part_368_0
    · exact alpha_part_368_1
    · exact alpha_part_368_2
    · exact alpha_part_368_3
    · exact alpha_part_368_4
    · exact alpha_part_368_5
    · exact alpha_part_368_6
    · exact alpha_part_368_7
    · exact alpha_part_368_8
    · exact alpha_part_368_9
    · exact alpha_part_368_10
    · exact alpha_part_368_11
    · exact alpha_part_368_12
    · exact alpha_part_368_13
    · exact alpha_part_368_14
    · exact alpha_part_368_15
    · exact alpha_part_368_16
    · exact alpha_part_368_17
    · exact alpha_part_368_18
    · exact alpha_part_368_19
    · exact alpha_part_368_20
    · exact alpha_part_368_21
    · exact alpha_part_368_22
    · exact alpha_part_368_23
    · exact alpha_part_368_24
    · exact alpha_part_368_25
    · exact alpha_part_368_26
    · exact alpha_part_368_27
    · exact alpha_part_368_28
    · exact alpha_part_368_29
    · exact alpha_part_368_30
    · exact alpha_part_368_31
    · exact alpha_part_368_32
    · exact alpha_part_368_33
    · exact alpha_part_368_34
    · exact alpha_part_368_35
    · exact alpha_part_368_36
    · exact alpha_part_368_37
    · exact alpha_part_368_38
    · exact alpha_part_368_39
    · exact alpha_part_368_40
    · exact alpha_part_368_41
    · exact alpha_part_368_42
    · exact alpha_part_368_43
    · exact alpha_part_368_44
    · exact alpha_part_368_45
    · exact alpha_part_368_46
    · exact alpha_part_368_47
    · exact alpha_part_368_48
    · exact alpha_part_368_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
