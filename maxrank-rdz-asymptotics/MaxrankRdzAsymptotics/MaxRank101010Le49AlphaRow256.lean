module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized256 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207158496739256829453276 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r986 col / rDen col % 65536))) + (1169889438072879679729990 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r996 col / rDen col % 65536))) + (1302813815835392120709881 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1006 col / rDen col % 65536))) + (1214256836183905402433060 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1016 col / rDen col % 65536))) + (1200022935877824646462376 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1026 col / rDen col % 65536))) + (1257321728458248243100851 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1036 col / rDen col % 65536))) + (1203575215028181489975072 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1046 col / rDen col % 65536))) + (1305157683867467759815654 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1056 col / rDen col % 65536))) + (1227987009323343840214663 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1066 col / rDen col % 65536))) + (1202148761960434797037680 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1076 col / rDen col % 65536))) + (1535567711578556590885476 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1086 col / rDen col % 65536))) + (1351095554217469731252880 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1096 col / rDen col % 65536))) + (1212632979779729566781330 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1106 col / rDen col % 65536))) + (1206047792897197598596822 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1116 col / rDen col % 65536))) + (1153211855648770580580472 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1126 col / rDen col % 65536))) + (1234058046663750467427300 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1136 col / rDen col % 65536))) + (1225240320204920286086122 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1146 col / rDen col % 65536))) + (1234176123682211905859682 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1156 col / rDen col % 65536))) + (1231402746129430497816176 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1166 col / rDen col % 65536))) + (1217889142686405350006624 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1176 col / rDen col % 65536))) + (1506154927478603766603601 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1186 col / rDen col % 65536))) + (1209055349820851545491578 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1196 col / rDen col % 65536))) + (1505783510201513598106549 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1206 col / rDen col % 65536))) + (1268606326802030439360520 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1216 col / rDen col % 65536))) + (1209493348889362622874950 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1226 col / rDen col % 65536))) + (1195190572177725810204028 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1236 col / rDen col % 65536))) + (1232999283053998856668606 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1246 col / rDen col % 65536))) + (1260731334307240024145032 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1256 col / rDen col % 65536))) + (1480986785289962341319683 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1266 col / rDen col % 65536))) + (1223738179958866119172550 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1276 col / rDen col % 65536))) + (1206132911775943008207592 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1286 col / rDen col % 65536))) + (1221485486414768058054544 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1296 col / rDen col % 65536))) + (923291836938504064527157 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1306 col / rDen col % 65536))) + (1176747503914516995260174 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1316 col / rDen col % 65536))) + (1376522920596318067967456 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1326 col / rDen col % 65536))) + (1188963289767629896560976 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1336 col / rDen col % 65536))) + (993739042445219641926128 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1346 col / rDen col % 65536))) + (1133125319360498072537832 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1356 col / rDen col % 65536))) + (1138048869221612089240943 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1366 col / rDen col % 65536))) + (1244246194061109778694112 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1376 col / rDen col % 65536))) + (1148239297502172139401160 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1386 col / rDen col % 65536))) + (1454077240193440840950452 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1396 col / rDen col % 65536))) + (1210423047093851232495740 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1406 col / rDen col % 65536))) + (1143025409108358896173192 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1416 col / rDen col % 65536))) + (1209056191404305642216932 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1426 col / rDen col % 65536))) + (1108583583123127606404967 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1436 col / rDen col % 65536))) + (1569677211033420974758207 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1446 col / rDen col % 65536))) + (1255821715752031928609953 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1456 col / rDen col % 65536))) + (1194074754659975832227497 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178338455771685406586018727 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_256 (col : Nat) : specialized256 col = jrNat 256 col := by
  rfl

def alphaSpecial256 (b : Nat) : Nat :=
  sumNat (fun j => (specialized256 (20*b+j) - if 256 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_256 (b : Nat) : alphaPart 256 b = alphaSpecial256 b := by
  unfold alphaPart alphaSpecial256
  simp only [specialized_correct_256]

theorem alpha_part_256_0 : alphaPart 256 0 = 6641897767030732259906724 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_1 : alphaPart 256 1 = 5386962147544959699057533 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_2 : alphaPart 256 2 = 6512700141670301420111282 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_3 : alphaPart 256 3 = 6952415287239517350213137 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_4 : alphaPart 256 4 = 4589095417621735140538172 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_5 : alphaPart 256 5 = 7128245053984462623240165 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_6 : alphaPart 256 6 = 6169810582863051419173239 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_7 : alphaPart 256 7 = 5752655883690123356635613 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_8 : alphaPart 256 8 = 5693038326596929298948175 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_9 : alphaPart 256 9 = 5859679243122213939557537 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_10 : alphaPart 256 10 = 5216630414388136871930942 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_11 : alphaPart 256 11 = 7657713785530939637412386 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_12 : alphaPart 256 12 = 5592082932558364976489509 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_13 : alphaPart 256 13 = 5019137533910247814403641 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_14 : alphaPart 256 14 = 5685805096575352062300879 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_15 : alphaPart 256 15 = 6597641677129718323852585 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_16 : alphaPart 256 16 = 4443480020593751337139460 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_17 : alphaPart 256 17 = 5988230788215501275918779 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_18 : alphaPart 256 18 = 5643708035523554792196971 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_19 : alphaPart 256 19 = 6029080121855527062565860 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_20 : alphaPart 256 20 = 4648714806522599425629848 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_21 : alphaPart 256 21 = 5965285939758538616208423 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_22 : alphaPart 256 22 = 5945897333654144675888709 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_23 : alphaPart 256 23 = 8426525405043792198127442 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_24 : alphaPart 256 24 = 5411771645460994396562593 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_25 : alphaPart 256 25 = 7578220012378162653206489 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_26 : alphaPart 256 26 = 6558102215201544953722540 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_27 : alphaPart 256 27 = 6949935500627077209101100 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_28 : alphaPart 256 28 = 6016529845246319594185754 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_29 : alphaPart 256 29 = 5543716046817398008833351 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_30 : alphaPart 256 30 = 4444594461271019569282733 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_31 : alphaPart 256 31 = 6375196694998189001060530 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_32 : alphaPart 256 32 = 7690162574486119770449921 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_33 : alphaPart 256 33 = 5397261790326946299166452 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_34 : alphaPart 256 34 = 3401972868970420416707890 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_35 : alphaPart 256 35 = 5484191999401388289225878 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_36 : alphaPart 256 36 = 5524922484562508174784022 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_37 : alphaPart 256 37 = 5951041880234517298235322 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_38 : alphaPart 256 38 = 4663195057813796857228339 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_39 : alphaPart 256 39 = 5567141766281029949801936 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_40 : alphaPart 256 40 = 7701844954003721326432777 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_41 : alphaPart 256 41 = 5236254871781122014692304 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_42 : alphaPart 256 42 = 6153814837202344164499307 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_43 : alphaPart 256 43 = 6434049480571850438351784 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_44 : alphaPart 256 44 = 5981014150460015480148064 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_45 : alphaPart 256 45 = 6710626544431795693982707 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_46 : alphaPart 256 46 = 5820097036014373560558340 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_47 : alphaPart 256 47 = 6072991980284588932019619 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_48 : alphaPart 256 48 = 4216752579969369386930534 := by
  rw [alpha_special_eq_256]
  decide +kernel
theorem alpha_part_256_49 : alphaPart 256 49 = 4913856177139740023519431 := by
  rw [alpha_special_eq_256]
  decide +kernel

def alphaValues256 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6641897767030732259906724 else (if b < 2 then 5386962147544959699057533 else 6512700141670301420111282)) else (if b < 4 then 6952415287239517350213137 else (if b < 5 then 4589095417621735140538172 else 7128245053984462623240165))) else (if b < 9 then (if b < 7 then 6169810582863051419173239 else (if b < 8 then 5752655883690123356635613 else 5693038326596929298948175)) else (if b < 10 then 5859679243122213939557537 else (if b < 11 then 5216630414388136871930942 else 7657713785530939637412386)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5592082932558364976489509 else (if b < 14 then 5019137533910247814403641 else 5685805096575352062300879)) else (if b < 16 then 6597641677129718323852585 else (if b < 17 then 4443480020593751337139460 else 5988230788215501275918779))) else (if b < 21 then (if b < 19 then 5643708035523554792196971 else (if b < 20 then 6029080121855527062565860 else 4648714806522599425629848)) else (if b < 23 then (if b < 22 then 5965285939758538616208423 else 5945897333654144675888709) else (if b < 24 then 8426525405043792198127442 else 5411771645460994396562593))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7578220012378162653206489 else (if b < 27 then 6558102215201544953722540 else 6949935500627077209101100)) else (if b < 29 then 6016529845246319594185754 else (if b < 30 then 5543716046817398008833351 else 4444594461271019569282733))) else (if b < 34 then (if b < 32 then 6375196694998189001060530 else (if b < 33 then 7690162574486119770449921 else 5397261790326946299166452)) else (if b < 35 then 3401972868970420416707890 else (if b < 36 then 5484191999401388289225878 else 5524922484562508174784022)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5951041880234517298235322 else (if b < 39 then 4663195057813796857228339 else 5567141766281029949801936)) else (if b < 41 then 7701844954003721326432777 else (if b < 42 then 5236254871781122014692304 else 6153814837202344164499307))) else (if b < 46 then (if b < 44 then 6434049480571850438351784 else (if b < 45 then 5981014150460015480148064 else 6710626544431795693982707)) else (if b < 48 then (if b < 47 then 5820097036014373560558340 else 6072991980284588932019619) else (if b < 49 then 4216752579969369386930534 else 4913856177139740023519431))))))

theorem alpha_row_256 : alphaRow 256 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 256 380000000000000000000000000 alphaValues256
  · intro b
    fin_cases b
    · exact alpha_part_256_0
    · exact alpha_part_256_1
    · exact alpha_part_256_2
    · exact alpha_part_256_3
    · exact alpha_part_256_4
    · exact alpha_part_256_5
    · exact alpha_part_256_6
    · exact alpha_part_256_7
    · exact alpha_part_256_8
    · exact alpha_part_256_9
    · exact alpha_part_256_10
    · exact alpha_part_256_11
    · exact alpha_part_256_12
    · exact alpha_part_256_13
    · exact alpha_part_256_14
    · exact alpha_part_256_15
    · exact alpha_part_256_16
    · exact alpha_part_256_17
    · exact alpha_part_256_18
    · exact alpha_part_256_19
    · exact alpha_part_256_20
    · exact alpha_part_256_21
    · exact alpha_part_256_22
    · exact alpha_part_256_23
    · exact alpha_part_256_24
    · exact alpha_part_256_25
    · exact alpha_part_256_26
    · exact alpha_part_256_27
    · exact alpha_part_256_28
    · exact alpha_part_256_29
    · exact alpha_part_256_30
    · exact alpha_part_256_31
    · exact alpha_part_256_32
    · exact alpha_part_256_33
    · exact alpha_part_256_34
    · exact alpha_part_256_35
    · exact alpha_part_256_36
    · exact alpha_part_256_37
    · exact alpha_part_256_38
    · exact alpha_part_256_39
    · exact alpha_part_256_40
    · exact alpha_part_256_41
    · exact alpha_part_256_42
    · exact alpha_part_256_43
    · exact alpha_part_256_44
    · exact alpha_part_256_45
    · exact alpha_part_256_46
    · exact alpha_part_256_47
    · exact alpha_part_256_48
    · exact alpha_part_256_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
