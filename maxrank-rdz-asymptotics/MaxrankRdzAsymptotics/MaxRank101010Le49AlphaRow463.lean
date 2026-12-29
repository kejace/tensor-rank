module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized463 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1246958328750547723598296 * (r4 col / rDen col % 65536) + 1226042069874585764855886 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r983 col / rDen col % 65536))) + (1207503620992895468126479 * (r14 col / rDen col % 65536) + 1224552749892391047100963 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r993 col / rDen col % 65536))) + (1320237597584337541999852 * (r24 col / rDen col % 65536) + 1089407144348953569700960 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1003 col / rDen col % 65536))) + (1268899167934322053446519 * (r34 col / rDen col % 65536) + 1163360389681305739359051 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1013 col / rDen col % 65536))) + (1225963625671281859565751 * (r44 col / rDen col % 65536) + 1214999038430350413724851 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1023 col / rDen col % 65536))) + (1027110503303790104166160 * (r54 col / rDen col % 65536) + 1317703654724202338443645 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1033 col / rDen col % 65536))) + (1144219290947239089098849 * (r64 col / rDen col % 65536) + 1272980102976997346529868 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1043 col / rDen col % 65536))) + (1262016638579102652459126 * (r74 col / rDen col % 65536) + 1202784774766160699552191 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1053 col / rDen col % 65536))) + (1190985243146182809423996 * (r84 col / rDen col % 65536) + 1213285213628208930229322 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1063 col / rDen col % 65536))) + (1193858653577488250139742 * (r94 col / rDen col % 65536) + 1131978287446333494591100 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1073 col / rDen col % 65536))) + (1301706534392687587083421 * (r104 col / rDen col % 65536) + 1314384325741739805058696 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1083 col / rDen col % 65536))) + (1263030835527541182746590 * (r114 col / rDen col % 65536) + 1163756379419602825567932 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1093 col / rDen col % 65536))) + (1280862622219962737092246 * (r124 col / rDen col % 65536) + 1333408375506043793118846 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1103 col / rDen col % 65536))) + (898667885123895921723308 * (r134 col / rDen col % 65536) + 1548074191509948250166890 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1113 col / rDen col % 65536))) + (1220558186059887516519388 * (r144 col / rDen col % 65536) + 1164031131719096411369926 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1123 col / rDen col % 65536))) + (1481434500844469213065552 * (r154 col / rDen col % 65536) + 1293632953321989218872644 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1133 col / rDen col % 65536))) + (1224780239114381871085288 * (r164 col / rDen col % 65536) + 1206244075527818182993888 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1143 col / rDen col % 65536))) + (1302721006617369783962332 * (r174 col / rDen col % 65536) + 1115426996621294708848636 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1153 col / rDen col % 65536))) + (1220119627612524299964760 * (r184 col / rDen col % 65536) + 1212123091712094747658156 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1163 col / rDen col % 65536))) + (1177982375656317763319530 * (r194 col / rDen col % 65536) + 1174394143292500443976876 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1173 col / rDen col % 65536))) + (1209237536723409244579243 * (r204 col / rDen col % 65536) + 1227910180721301560485808 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1183 col / rDen col % 65536))) + (1286182915054715184092796 * (r214 col / rDen col % 65536) + 1100993685663069767288820 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1193 col / rDen col % 65536))) + (1195455309979839134556502 * (r224 col / rDen col % 65536) + 1202658191295233242649244 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1203 col / rDen col % 65536))) + (1255288851617753965899568 * (r234 col / rDen col % 65536) + 1250940525509730963859822 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1213 col / rDen col % 65536))) + (1222321205557648767909065 * (r244 col / rDen col % 65536) + 1229814416555086982053323 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1223 col / rDen col % 65536))) + (1168464395134942144102925 * (r254 col / rDen col % 65536) + 1159950615674812231572145 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1233 col / rDen col % 65536))) + (1209737325072141019619216 * (r264 col / rDen col % 65536) + 1234362304807463967876976 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1243 col / rDen col % 65536))) + (1219367553335080766233006 * (r274 col / rDen col % 65536) + 1116839951323777145209615 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1253 col / rDen col % 65536))) + (1313432412192220306334266 * (r284 col / rDen col % 65536) + 1341241848617993690713696 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1263 col / rDen col % 65536))) + (1184952188923879166547862 * (r294 col / rDen col % 65536) + 1216071208457043113230694 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1273 col / rDen col % 65536))) + (1163839480447245026396800 * (r304 col / rDen col % 65536) + 1164461055578192521093568 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1283 col / rDen col % 65536))) + (984178935968348337609720 * (r314 col / rDen col % 65536) + 1379518301917330445640720 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1293 col / rDen col % 65536))) + (1219914905581312181011342 * (r324 col / rDen col % 65536) + 1225581681642026668979266 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1303 col / rDen col % 65536))) + (1235746385205180482824323 * (r334 col / rDen col % 65536) + 1182705180647956710764416 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1313 col / rDen col % 65536))) + (1246056271581320042115112 * (r344 col / rDen col % 65536) + 1205219236120895011407232 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1323 col / rDen col % 65536))) + (1199152511713250800940821 * (r354 col / rDen col % 65536) + 1147042336656960539402041 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1333 col / rDen col % 65536))) + (1216113469153263974418940 * (r364 col / rDen col % 65536) + 1239513942883439070824154 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1343 col / rDen col % 65536))) + (1200728029702712819544382 * (r374 col / rDen col % 65536) + 1216645538445169927043479 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1353 col / rDen col % 65536))) + (1136391053884553741779400 * (r384 col / rDen col % 65536) + 1291055659303191761315688 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1363 col / rDen col % 65536))) + (1298403184571928250965426 * (r394 col / rDen col % 65536) + 1100447502913576716382096 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1373 col / rDen col % 65536))) + (1125456613613780462724062 * (r404 col / rDen col % 65536) + 1104663581239450406774524 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1383 col / rDen col % 65536))) + (1284275854492926431532580 * (r414 col / rDen col % 65536) + 1246184201752434969261148 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1393 col / rDen col % 65536))) + (1238329730007172906251520 * (r424 col / rDen col % 65536) + 1190119259626729456271128 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1403 col / rDen col % 65536))) + (1066865654668912904417255 * (r434 col / rDen col % 65536) + 1276904323585713254531921 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1413 col / rDen col % 65536))) + (1225981660234926268497774 * (r444 col / rDen col % 65536) + 1217592747911790831041534 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1423 col / rDen col % 65536))) + (1203954314221761395301680 * (r454 col / rDen col % 65536) + 1107300405489395165842982 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1433 col / rDen col % 65536))) + (1195503119596250407864812 * (r464 col / rDen col % 65536) + 1275560759410482563386502 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1443 col / rDen col % 65536))) + (1362607921816146156681486 * (r474 col / rDen col % 65536) + 1414218327424352523286416 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1453 col / rDen col % 65536))) + (785172865699359202318727 * (r484 col / rDen col % 65536) + 1064021412346406107997008 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177699061224067001693603680 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_463 (col : Nat) : specialized463 col = jrNat 463 col := by
  rfl

def alphaSpecial463 (b : Nat) : Nat :=
  sumNat (fun j => (specialized463 (20*b+j) - if 463 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_463 (b : Nat) : alphaPart 463 b = alphaSpecial463 b := by
  unfold alphaPart alphaSpecial463
  simp only [specialized_correct_463]

theorem alpha_part_463_0 : alphaPart 463 0 = 4517743408375675465083307 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_1 : alphaPart 463 1 = 6308822640889843946670790 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_2 : alphaPart 463 2 = 8205566789024183621904857 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_3 : alphaPart 463 3 = 6986763841909176614861074 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_4 : alphaPart 463 4 = 5931654754535340852872317 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_5 : alphaPart 463 5 = 5317177464376668428371849 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_6 : alphaPart 463 6 = 7302393432119312405824393 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_7 : alphaPart 463 7 = 4147505908664578903986514 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_8 : alphaPart 463 8 = 5872346349722329305297718 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_9 : alphaPart 463 9 = 5355406140070117459999304 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_10 : alphaPart 463 10 = 8425158895109993044001692 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_11 : alphaPart 463 11 = 4583846323065216195749023 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_12 : alphaPart 463 12 = 7946898701148111260627283 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_13 : alphaPart 463 13 = 7847631396831340689675485 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_14 : alphaPart 463 14 = 7022189641352999329127454 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_15 : alphaPart 463 15 = 6096835227065049649550261 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_16 : alphaPart 463 16 = 5944642760665823852700901 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_17 : alphaPart 463 17 = 5666155985548215375487210 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_18 : alphaPart 463 18 = 6951282533681567994294276 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_19 : alphaPart 463 19 = 5754022006494857416704117 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_20 : alphaPart 463 20 = 5216710670651835514086423 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_21 : alphaPart 463 21 = 6904540120632008536380049 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_22 : alphaPart 463 22 = 7611712094030479221728957 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_23 : alphaPart 463 23 = 7377264015810228886719292 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_24 : alphaPart 463 24 = 5752673663769582352792127 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_25 : alphaPart 463 25 = 5521113731969284819020667 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_26 : alphaPart 463 26 = 6453969217283655565700451 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_27 : alphaPart 463 27 = 6722179617439601813057797 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_28 : alphaPart 463 28 = 5897827307443870972286835 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_29 : alphaPart 463 29 = 5545770594116985905507959 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_30 : alphaPart 463 30 = 6295195651788424587991840 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_31 : alphaPart 463 31 = 5499442987677759928614579 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_32 : alphaPart 463 32 = 5592910464775774485057243 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_33 : alphaPart 463 33 = 4922660067849447583826255 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_34 : alphaPart 463 34 = 5200061426216161096904005 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_35 : alphaPart 463 35 = 5574612707849427441376059 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_36 : alphaPart 463 36 = 4676509749582966137316665 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_37 : alphaPart 463 37 = 5997515327102351175960825 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_38 : alphaPart 463 38 = 5681053151494441104748269 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_39 : alphaPart 463 39 = 6587113112086804527288429 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_40 : alphaPart 463 40 = 6054211063723346825141947 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_41 : alphaPart 463 41 = 7108514197604069254889956 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_42 : alphaPart 463 42 = 6381933266074414980863838 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_43 : alphaPart 463 43 = 4804784867541616893123852 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_44 : alphaPart 463 44 = 6517162744986968393863685 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_45 : alphaPart 463 45 = 6163610470177475341420408 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_46 : alphaPart 463 46 = 7804102389461390484932485 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_47 : alphaPart 463 47 = 7011945601527390655438572 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_48 : alphaPart 463 48 = 6533839269478097787877575 := by
  rw [alpha_special_eq_463]
  decide +kernel
theorem alpha_part_463_49 : alphaPart 463 49 = 5201603993343951594536401 := by
  rw [alpha_special_eq_463]
  decide +kernel

def alphaValues463 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4517743408375675465083307 else (if b < 2 then 6308822640889843946670790 else 8205566789024183621904857)) else (if b < 4 then 6986763841909176614861074 else (if b < 5 then 5931654754535340852872317 else 5317177464376668428371849))) else (if b < 9 then (if b < 7 then 7302393432119312405824393 else (if b < 8 then 4147505908664578903986514 else 5872346349722329305297718)) else (if b < 10 then 5355406140070117459999304 else (if b < 11 then 8425158895109993044001692 else 4583846323065216195749023)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7946898701148111260627283 else (if b < 14 then 7847631396831340689675485 else 7022189641352999329127454)) else (if b < 16 then 6096835227065049649550261 else (if b < 17 then 5944642760665823852700901 else 5666155985548215375487210))) else (if b < 21 then (if b < 19 then 6951282533681567994294276 else (if b < 20 then 5754022006494857416704117 else 5216710670651835514086423)) else (if b < 23 then (if b < 22 then 6904540120632008536380049 else 7611712094030479221728957) else (if b < 24 then 7377264015810228886719292 else 5752673663769582352792127))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5521113731969284819020667 else (if b < 27 then 6453969217283655565700451 else 6722179617439601813057797)) else (if b < 29 then 5897827307443870972286835 else (if b < 30 then 5545770594116985905507959 else 6295195651788424587991840))) else (if b < 34 then (if b < 32 then 5499442987677759928614579 else (if b < 33 then 5592910464775774485057243 else 4922660067849447583826255)) else (if b < 35 then 5200061426216161096904005 else (if b < 36 then 5574612707849427441376059 else 4676509749582966137316665)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5997515327102351175960825 else (if b < 39 then 5681053151494441104748269 else 6587113112086804527288429)) else (if b < 41 then 6054211063723346825141947 else (if b < 42 then 7108514197604069254889956 else 6381933266074414980863838))) else (if b < 46 then (if b < 44 then 4804784867541616893123852 else (if b < 45 then 6517162744986968393863685 else 6163610470177475341420408)) else (if b < 48 then (if b < 47 then 7804102389461390484932485 else 7011945601527390655438572) else (if b < 49 then 6533839269478097787877575 else 5201603993343951594536401))))))

theorem alpha_row_463 : alphaRow 463 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 463 380000000000000000000000000 alphaValues463
  · intro b
    fin_cases b
    · exact alpha_part_463_0
    · exact alpha_part_463_1
    · exact alpha_part_463_2
    · exact alpha_part_463_3
    · exact alpha_part_463_4
    · exact alpha_part_463_5
    · exact alpha_part_463_6
    · exact alpha_part_463_7
    · exact alpha_part_463_8
    · exact alpha_part_463_9
    · exact alpha_part_463_10
    · exact alpha_part_463_11
    · exact alpha_part_463_12
    · exact alpha_part_463_13
    · exact alpha_part_463_14
    · exact alpha_part_463_15
    · exact alpha_part_463_16
    · exact alpha_part_463_17
    · exact alpha_part_463_18
    · exact alpha_part_463_19
    · exact alpha_part_463_20
    · exact alpha_part_463_21
    · exact alpha_part_463_22
    · exact alpha_part_463_23
    · exact alpha_part_463_24
    · exact alpha_part_463_25
    · exact alpha_part_463_26
    · exact alpha_part_463_27
    · exact alpha_part_463_28
    · exact alpha_part_463_29
    · exact alpha_part_463_30
    · exact alpha_part_463_31
    · exact alpha_part_463_32
    · exact alpha_part_463_33
    · exact alpha_part_463_34
    · exact alpha_part_463_35
    · exact alpha_part_463_36
    · exact alpha_part_463_37
    · exact alpha_part_463_38
    · exact alpha_part_463_39
    · exact alpha_part_463_40
    · exact alpha_part_463_41
    · exact alpha_part_463_42
    · exact alpha_part_463_43
    · exact alpha_part_463_44
    · exact alpha_part_463_45
    · exact alpha_part_463_46
    · exact alpha_part_463_47
    · exact alpha_part_463_48
    · exact alpha_part_463_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
