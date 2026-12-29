module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized258 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1232776300626933250972216 * (r2 col / rDen col % 65536) + 1286671838012470329036536 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r988 col / rDen col % 65536))) + (970592630741316040118700 * (r12 col / rDen col % 65536) + 1316708121763066197951230 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r998 col / rDen col % 65536))) + (1099561524204150374444936 * (r22 col / rDen col % 65536) + 1286867409021006229412744 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1008 col / rDen col % 65536))) + (1195544438118000591544748 * (r32 col / rDen col % 65536) + 1255476208657563999943826 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1018 col / rDen col % 65536))) + (1224550955520433347236516 * (r42 col / rDen col % 65536) + 1147710845006332258877556 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1028 col / rDen col % 65536))) + (1099339376467865040716876 * (r52 col / rDen col % 65536) + 1365121688914950604600440 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1038 col / rDen col % 65536))) + (1189735985083079080792373 * (r62 col / rDen col % 65536) + 1208140266247503159350802 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1048 col / rDen col % 65536))) + (1132689053512461785427547 * (r72 col / rDen col % 65536) + 1298638442300646630692062 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1058 col / rDen col % 65536))) + (1155158726994345051929497 * (r82 col / rDen col % 65536) + 1322276130966151761755332 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1068 col / rDen col % 65536))) + (1202453321773664015168592 * (r92 col / rDen col % 65536) + 1150955887618643855752119 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1078 col / rDen col % 65536))) + (1401525135073975454589176 * (r102 col / rDen col % 65536) + 1274867228166174288755946 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1088 col / rDen col % 65536))) + (1161656780903543586644896 * (r112 col / rDen col % 65536) + 1193312802562458958886816 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1098 col / rDen col % 65536))) + (1202914009493139334344350 * (r122 col / rDen col % 65536) + 1168380286163099532403288 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1108 col / rDen col % 65536))) + (1232141905129468707817926 * (r132 col / rDen col % 65536) + 1254757538255672606678676 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1118 col / rDen col % 65536))) + (1204050064390775564865128 * (r142 col / rDen col % 65536) + 1210199044743315699758326 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1128 col / rDen col % 65536))) + (1168935926982036461214166 * (r152 col / rDen col % 65536) + 1280243820058513585057246 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1138 col / rDen col % 65536))) + (1192692231352075857495327 * (r162 col / rDen col % 65536) + 1107625374825652455763680 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1148 col / rDen col % 65536))) + (1205531157755062088592114 * (r172 col / rDen col % 65536) + 1226650447751738694535542 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1158 col / rDen col % 65536))) + (1201856932464182565036176 * (r182 col / rDen col % 65536) + 1182119730135292166133548 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1168 col / rDen col % 65536))) + (1212498511314315761448832 * (r192 col / rDen col % 65536) + 1201102120154984391146704 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1178 col / rDen col % 65536))) + (1513551637186979081996901 * (r202 col / rDen col % 65536) + 1295623780693538154775538 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1188 col / rDen col % 65536))) + (1209437380152544550447842 * (r212 col / rDen col % 65536) + 1213239693013782494336065 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1198 col / rDen col % 65536))) + (1318643132761778359683150 * (r222 col / rDen col % 65536) + 1123208046849702971344284 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1208 col / rDen col % 65536))) + (1206875660550538349465692 * (r232 col / rDen col % 65536) + 1212792983248537216761790 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1218 col / rDen col % 65536))) + (1225867003006808525710393 * (r242 col / rDen col % 65536) + 1335089320483369472578582 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1228 col / rDen col % 65536))) + (1261719180302362869394624 * (r252 col / rDen col % 65536) + 1267135193727751289986272 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1238 col / rDen col % 65536))) + (1320813844139986523835346 * (r262 col / rDen col % 65536) + 1008754435928326849440649 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1248 col / rDen col % 65536))) + (1095050880816701464496740 * (r272 col / rDen col % 65536) + 1188657080710358898313854 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1258 col / rDen col % 65536))) + (1364067174705179434950703 * (r282 col / rDen col % 65536) + 1255086743890255314470389 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1268 col / rDen col % 65536))) + (1115034100278074898418962 * (r292 col / rDen col % 65536) + 1246075031712039763966347 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1278 col / rDen col % 65536))) + (1206884812580601816831462 * (r302 col / rDen col % 65536) + 1197350829062401303106689 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1288 col / rDen col % 65536))) + (1132349760478473839457800 * (r312 col / rDen col % 65536) + 1339037673518376307941277 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1298 col / rDen col % 65536))) + (1212068732554662997119095 * (r322 col / rDen col % 65536) + 1206873164959050204899735 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1308 col / rDen col % 65536))) + (1187317680919385801794460 * (r332 col / rDen col % 65536) + 1288095876730895382550680 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1318 col / rDen col % 65536))) + (1196571824075952919002396 * (r342 col / rDen col % 65536) + 1188705740894443573301248 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1328 col / rDen col % 65536))) + (1520228967094613982704576 * (r352 col / rDen col % 65536) + 1272720397901776616975000 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1338 col / rDen col % 65536))) + (1031810079598076346047344 * (r362 col / rDen col % 65536) + 1175838465731703726030853 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1348 col / rDen col % 65536))) + (1208292711599931638571339 * (r372 col / rDen col % 65536) + 1210130401479921542434520 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1358 col / rDen col % 65536))) + (1263752027558475841236463 * (r382 col / rDen col % 65536) + 1184231474167220587159867 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1368 col / rDen col % 65536))) + (1176898082928404809158352 * (r392 col / rDen col % 65536) + 1224202491445859207100211 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1378 col / rDen col % 65536))) + (1166983442400945719688256 * (r402 col / rDen col % 65536) + 1209256966415655569673856 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1388 col / rDen col % 65536))) + (1238729856918634607408100 * (r412 col / rDen col % 65536) + 1177181612655058288356680 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1398 col / rDen col % 65536))) + (1206159696750600184606276 * (r422 col / rDen col % 65536) + 1172264042674206166604476 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1408 col / rDen col % 65536))) + (1307368619166503963649682 * (r432 col / rDen col % 65536) + 1071838198879119171208419 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1418 col / rDen col % 65536))) + (1208443104103621365763533 * (r442 col / rDen col % 65536) + 1169482541897851823019673 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1428 col / rDen col % 65536))) + (1068133499626103985814879 * (r452 col / rDen col % 65536) + 1390805526043637792877031 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1438 col / rDen col % 65536))) + (1422285127333343527846519 * (r462 col / rDen col % 65536) + 1283438636195292085891518 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1448 col / rDen col % 65536))) + (1117320108814406958195158 * (r472 col / rDen col % 65536) + 1300776863054624389355620 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1458 col / rDen col % 65536))) + (1253129916838226841272982 * (r482 col / rDen col % 65536) + 1172584253141751474302632 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177409770758399121583500774 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_258 (col : Nat) : specialized258 col = jrNat 258 col := by
  rfl

def alphaSpecial258 (b : Nat) : Nat :=
  sumNat (fun j => (specialized258 (20*b+j) - if 258 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_258 (b : Nat) : alphaPart 258 b = alphaSpecial258 b := by
  unfold alphaPart alphaSpecial258
  simp only [specialized_correct_258]

theorem alpha_part_258_0 : alphaPart 258 0 = 4223822002862609518286784 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_1 : alphaPart 258 1 = 5521254374688539259972088 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_2 : alphaPart 258 2 = 5709666926536355855255390 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_3 : alphaPart 258 3 = 4054427617952973446835314 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_4 : alphaPart 258 4 = 4039575174856213026820951 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_5 : alphaPart 258 5 = 4965013225759293812215512 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_6 : alphaPart 258 6 = 3679817722115210847707895 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_7 : alphaPart 258 7 = 7373131880984250777133565 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_8 : alphaPart 258 8 = 4179026073354372856161187 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_9 : alphaPart 258 9 = 5478452224584822328870674 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_10 : alphaPart 258 10 = 5957347090596577633915065 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_11 : alphaPart 258 11 = 5829822001444636252627145 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_12 : alphaPart 258 12 = 4773236034025069311291499 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_13 : alphaPart 258 13 = 5645619911098127204264017 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_14 : alphaPart 258 14 = 5617967356930308257075123 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_15 : alphaPart 258 15 = 4018619668981100112375097 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_16 : alphaPart 258 16 = 5991895058594230349263912 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_17 : alphaPart 258 17 = 4744616657232584115508367 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_18 : alphaPart 258 18 = 4383478874668304152138759 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_19 : alphaPart 258 19 = 4747358970403437809381123 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_20 : alphaPart 258 20 = 5837726589011826464240805 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_21 : alphaPart 258 21 = 3642511362627176265452594 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_22 : alphaPart 258 22 = 4614398116841169384939612 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_23 : alphaPart 258 23 = 6831466969305679469817515 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_24 : alphaPart 258 24 = 6571995658069619898484360 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_25 : alphaPart 258 25 = 5966601588668256196773479 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_26 : alphaPart 258 26 = 5893129077338135109963160 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_27 : alphaPart 258 27 = 4363419606853492637841111 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_28 : alphaPart 258 28 = 6748487202675268834642489 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_29 : alphaPart 258 29 = 6961492050804451500169695 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_30 : alphaPart 258 30 = 6220875584572608501792364 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_31 : alphaPart 258 31 = 6539664868877961753585001 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_32 : alphaPart 258 32 = 6559874537824044827445542 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_33 : alphaPart 258 33 = 4981742527422175319750970 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_34 : alphaPart 258 34 = 4177581142964723300817162 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_35 : alphaPart 258 35 = 5335698682780180901258511 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_36 : alphaPart 258 36 = 6284899803924832177776890 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_37 : alphaPart 258 37 = 4916574099757844736351158 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_38 : alphaPart 258 38 = 5739531290086704768478994 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_39 : alphaPart 258 39 = 5779268914409767201395679 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_40 : alphaPart 258 40 = 6003841191448183214047653 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_41 : alphaPart 258 41 = 6040307563792671918722922 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_42 : alphaPart 258 42 = 5488241100287516608336216 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_43 : alphaPart 258 43 = 3397955987572359463986456 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_44 : alphaPart 258 44 = 5374114766697929126190462 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_45 : alphaPart 258 45 = 5095709598686254846375896 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_46 : alphaPart 258 46 = 5429760477827053052743061 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_47 : alphaPart 258 47 = 4995700962964442627576879 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_48 : alphaPart 258 48 = 4266262965377534869430440 := by
  rw [alpha_special_eq_258]
  decide +kernel
theorem alpha_part_258_49 : alphaPart 258 49 = 5462986409731065695327383 := by
  rw [alpha_special_eq_258]
  decide +kernel

def alphaValues258 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4223822002862609518286784 else (if b < 2 then 5521254374688539259972088 else 5709666926536355855255390)) else (if b < 4 then 4054427617952973446835314 else (if b < 5 then 4039575174856213026820951 else 4965013225759293812215512))) else (if b < 9 then (if b < 7 then 3679817722115210847707895 else (if b < 8 then 7373131880984250777133565 else 4179026073354372856161187)) else (if b < 10 then 5478452224584822328870674 else (if b < 11 then 5957347090596577633915065 else 5829822001444636252627145)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4773236034025069311291499 else (if b < 14 then 5645619911098127204264017 else 5617967356930308257075123)) else (if b < 16 then 4018619668981100112375097 else (if b < 17 then 5991895058594230349263912 else 4744616657232584115508367))) else (if b < 21 then (if b < 19 then 4383478874668304152138759 else (if b < 20 then 4747358970403437809381123 else 5837726589011826464240805)) else (if b < 23 then (if b < 22 then 3642511362627176265452594 else 4614398116841169384939612) else (if b < 24 then 6831466969305679469817515 else 6571995658069619898484360))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5966601588668256196773479 else (if b < 27 then 5893129077338135109963160 else 4363419606853492637841111)) else (if b < 29 then 6748487202675268834642489 else (if b < 30 then 6961492050804451500169695 else 6220875584572608501792364))) else (if b < 34 then (if b < 32 then 6539664868877961753585001 else (if b < 33 then 6559874537824044827445542 else 4981742527422175319750970)) else (if b < 35 then 4177581142964723300817162 else (if b < 36 then 5335698682780180901258511 else 6284899803924832177776890)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4916574099757844736351158 else (if b < 39 then 5739531290086704768478994 else 5779268914409767201395679)) else (if b < 41 then 6003841191448183214047653 else (if b < 42 then 6040307563792671918722922 else 5488241100287516608336216))) else (if b < 46 then (if b < 44 then 3397955987572359463986456 else (if b < 45 then 5374114766697929126190462 else 5095709598686254846375896)) else (if b < 48 then (if b < 47 then 5429760477827053052743061 else 4995700962964442627576879) else (if b < 49 then 4266262965377534869430440 else 5462986409731065695327383))))))

theorem alpha_row_258 : alphaRow 258 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 258 380000000000000000000000000 alphaValues258
  · intro b
    fin_cases b
    · exact alpha_part_258_0
    · exact alpha_part_258_1
    · exact alpha_part_258_2
    · exact alpha_part_258_3
    · exact alpha_part_258_4
    · exact alpha_part_258_5
    · exact alpha_part_258_6
    · exact alpha_part_258_7
    · exact alpha_part_258_8
    · exact alpha_part_258_9
    · exact alpha_part_258_10
    · exact alpha_part_258_11
    · exact alpha_part_258_12
    · exact alpha_part_258_13
    · exact alpha_part_258_14
    · exact alpha_part_258_15
    · exact alpha_part_258_16
    · exact alpha_part_258_17
    · exact alpha_part_258_18
    · exact alpha_part_258_19
    · exact alpha_part_258_20
    · exact alpha_part_258_21
    · exact alpha_part_258_22
    · exact alpha_part_258_23
    · exact alpha_part_258_24
    · exact alpha_part_258_25
    · exact alpha_part_258_26
    · exact alpha_part_258_27
    · exact alpha_part_258_28
    · exact alpha_part_258_29
    · exact alpha_part_258_30
    · exact alpha_part_258_31
    · exact alpha_part_258_32
    · exact alpha_part_258_33
    · exact alpha_part_258_34
    · exact alpha_part_258_35
    · exact alpha_part_258_36
    · exact alpha_part_258_37
    · exact alpha_part_258_38
    · exact alpha_part_258_39
    · exact alpha_part_258_40
    · exact alpha_part_258_41
    · exact alpha_part_258_42
    · exact alpha_part_258_43
    · exact alpha_part_258_44
    · exact alpha_part_258_45
    · exact alpha_part_258_46
    · exact alpha_part_258_47
    · exact alpha_part_258_48
    · exact alpha_part_258_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
