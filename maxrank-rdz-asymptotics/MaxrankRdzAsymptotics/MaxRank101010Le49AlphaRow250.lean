module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized250 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1231273212570628142573272 * (r2 col / rDen col % 65536) + 1281772183719595206796440 * (r495 col / rDen col % 65536) + 1234068686808249307475425 * (r980 col / rDen col % 65536))) + (1147281519188393142183292 * (r12 col / rDen col % 65536) + 1236803450278150934069062 * (r505 col / rDen col % 65536) + 1102004822475379502982810 * (r990 col / rDen col % 65536))) + (1195309154374412762038171 * (r22 col / rDen col % 65536) + 1218630125094343761187867 * (r515 col / rDen col % 65536) + 1156623581813461078504721 * (r1000 col / rDen col % 65536))) + (1251673268872075887520594 * (r32 col / rDen col % 65536) + 1060218423892549618909651 * (r525 col / rDen col % 65536) + 1177928246877105432908726 * (r1010 col / rDen col % 65536))) + (1202012513726515218685916 * (r42 col / rDen col % 65536) + 1236010246076678870713356 * (r535 col / rDen col % 65536) + 1198110748865258316128976 * (r1020 col / rDen col % 65536))) + (1191904928889169091903301 * (r52 col / rDen col % 65536) + 1233186054245736637268306 * (r545 col / rDen col % 65536) + 1135373102184982144151226 * (r1030 col / rDen col % 65536))) + (1168110873473065262110353 * (r62 col / rDen col % 65536) + 1207255022593536642761642 * (r555 col / rDen col % 65536) + 1210912900214913429985434 * (r1040 col / rDen col % 65536))) + (1178742132755341167675338 * (r72 col / rDen col % 65536) + 1244444872283407377529668 * (r565 col / rDen col % 65536) + 1112947822192578403340730 * (r1050 col / rDen col % 65536))) + (1156289437990523526380381 * (r82 col / rDen col % 65536) + 1319892397027429019785556 * (r575 col / rDen col % 65536) + 1135751135501220733277060 * (r1060 col / rDen col % 65536))) + (1210093443765515655225600 * (r92 col / rDen col % 65536) + 1219383465841308499466928 * (r585 col / rDen col % 65536) + 1210580026141270852246064 * (r1070 col / rDen col % 65536))) + (1316310864127065014683976 * (r102 col / rDen col % 65536) + 1245691895732978968057158 * (r595 col / rDen col % 65536) + 1345421188599698634620076 * (r1080 col / rDen col % 65536))) + (1174719941869472061243016 * (r112 col / rDen col % 65536) + 1197627579432851581925256 * (r605 col / rDen col % 65536) + 1231509623137518643475008 * (r1090 col / rDen col % 65536))) + (1213803104688171827804886 * (r122 col / rDen col % 65536) + 1241819760225807881129656 * (r615 col / rDen col % 65536) + 1214812795050233257284304 * (r1100 col / rDen col % 65536))) + (1187213961556990600001549 * (r132 col / rDen col % 65536) + 1166063651096344370121686 * (r625 col / rDen col % 65536) + 1223017199544967543252046 * (r1110 col / rDen col % 65536))) + (1269442952162796819115120 * (r142 col / rDen col % 65536) + 1193122742893423028753476 * (r635 col / rDen col % 65536) + 1204460563648121242980976 * (r1120 col / rDen col % 65536))) + (1219601564354629762741880 * (r152 col / rDen col % 65536) + 1189886689524901909863448 * (r645 col / rDen col % 65536) + 1200760249158714957521428 * (r1130 col / rDen col % 65536))) + (1220059439108427015033502 * (r162 col / rDen col % 65536) + 1278401562659965562898880 * (r655 col / rDen col % 65536) + 1222519788993695999900192 * (r1140 col / rDen col % 65536))) + (1205614120849112789026692 * (r172 col / rDen col % 65536) + 1226217270589480702589388 * (r665 col / rDen col % 65536) + 1193478121485528262581068 * (r1150 col / rDen col % 65536))) + (1268194904118645862916176 * (r182 col / rDen col % 65536) + 1433681477578793989305340 * (r675 col / rDen col % 65536) + 1257548214115843996266176 * (r1160 col / rDen col % 65536))) + (1234629286784505818810080 * (r192 col / rDen col % 65536) + 1152638790362818156193428 * (r685 col / rDen col % 65536) + 1202791711420247392097664 * (r1170 col / rDen col % 65536))) + (1174961998609646846816201 * (r202 col / rDen col % 65536) + 1199259554112094624328154 * (r695 col / rDen col % 65536) + 1314691347766973028877626 * (r1180 col / rDen col % 65536))) + (1260273457027710320472758 * (r212 col / rDen col % 65536) + 1641928740536381511189579 * (r705 col / rDen col % 65536) + 1251864927588394101975330 * (r1190 col / rDen col % 65536))) + (1116905881192594445510109 * (r222 col / rDen col % 65536) + 1280817337418420966184762 * (r715 col / rDen col % 65536) + 947742365702266228940834 * (r1200 col / rDen col % 65536))) + (1169102794801259744311712 * (r232 col / rDen col % 65536) + 1284042992739327424663120 * (r725 col / rDen col % 65536) + 1162082530866646065308680 * (r1210 col / rDen col % 65536))) + (1200961068443608143448567 * (r242 col / rDen col % 65536) + 1149611138460283635688714 * (r735 col / rDen col % 65536) + 1217971075190336078891958 * (r1220 col / rDen col % 65536))) + (1228427731729564031976484 * (r252 col / rDen col % 65536) + 1230428411672255636855242 * (r745 col / rDen col % 65536) + 1239526807939243054862824 * (r1230 col / rDen col % 65536))) + (1257680370442110658775256 * (r262 col / rDen col % 65536) + 1121702312527600680859628 * (r755 col / rDen col % 65536) + 866174681171271550405986 * (r1240 col / rDen col % 65536))) + (1170261766106016814229458 * (r272 col / rDen col % 65536) + 1202043957689439185116015 * (r765 col / rDen col % 65536) + 1225578785407129577307118 * (r1250 col / rDen col % 65536))) + (1345876257443476042699861 * (r282 col / rDen col % 65536) + 1249674198964812557107191 * (r775 col / rDen col % 65536) + 1300084228094448495016435 * (r1260 col / rDen col % 65536))) + (1200125658534154271274338 * (r292 col / rDen col % 65536) + 1212407692699710307882883 * (r785 col / rDen col % 65536) + 1195352762138945498120870 * (r1270 col / rDen col % 65536))) + (1193969534748967082511770 * (r302 col / rDen col % 65536) + 1124105506342672604160703 * (r795 col / rDen col % 65536) + 1212653027590047302594278 * (r1280 col / rDen col % 65536))) + (1204901649370284282995048 * (r312 col / rDen col % 65536) + 1215763364623115975008729 * (r805 col / rDen col % 65536) + 1167391961235365905987240 * (r1290 col / rDen col % 65536))) + (1343345572221644941172290 * (r322 col / rDen col % 65536) + 1121135500170529333872130 * (r815 col / rDen col % 65536) + 920908536418456423410017 * (r1300 col / rDen col % 65536))) + (1250788144691525917360874 * (r332 col / rDen col % 65536) + 1055546451122923466324964 * (r825 col / rDen col % 65536) + 1183873497702303024349800 * (r1310 col / rDen col % 65536))) + (1287672821543978344862756 * (r342 col / rDen col % 65536) + 1337812913106380686864384 * (r835 col / rDen col % 65536) + 1339765255481759345852416 * (r1320 col / rDen col % 65536))) + (1285107189691148395529376 * (r352 col / rDen col % 65536) + 1224537477950596135356228 * (r845 col / rDen col % 65536) + 1274603162133951811868576 * (r1330 col / rDen col % 65536))) + (1189654904465448519686144 * (r362 col / rDen col % 65536) + 1205325780515172635340928 * (r855 col / rDen col % 65536) + 1268920663390275575780272 * (r1340 col / rDen col % 65536))) + (1045919294373231867170277 * (r372 col / rDen col % 65536) + 1519069901938270535185064 * (r865 col / rDen col % 65536) + 1082453443806517920811464 * (r1350 col / rDen col % 65536))) + (1475206717123345599322399 * (r382 col / rDen col % 65536) + 1088989885401176975887915 * (r875 col / rDen col % 65536) + 1128414302764885644049869 * (r1360 col / rDen col % 65536))) + (1020650871194405561475520 * (r392 col / rDen col % 65536) + 1298729686470279408719716 * (r885 col / rDen col % 65536) + 1174100297227698858695536 * (r1370 col / rDen col % 65536))) + (1172299655010158293837068 * (r402 col / rDen col % 65536) + 1209214993429953114238008 * (r895 col / rDen col % 65536) + 1208044388955123759565472 * (r1380 col / rDen col % 65536))) + (1220074294003379060121984 * (r412 col / rDen col % 65536) + 1197051606914177664537344 * (r905 col / rDen col % 65536) + 1036717826990541858085152 * (r1390 col / rDen col % 65536))) + (1249173145733818653478898 * (r422 col / rDen col % 65536) + 1742357834446028660213902 * (r915 col / rDen col % 65536) + 1252118278928417155755388 * (r1400 col / rDen col % 65536))) + (1215768062250540572207836 * (r432 col / rDen col % 65536) + 1199397578161501031950906 * (r925 col / rDen col % 65536) + 1167559935744350604061654 * (r1410 col / rDen col % 65536))) + (1209152388330382345125103 * (r442 col / rDen col % 65536) + 1227439027857571506702643 * (r935 col / rDen col % 65536) + 1209052458870765517813957 * (r1420 col / rDen col % 65536))) + (1055787992848680149392885 * (r452 col / rDen col % 65536) + 1406753818880762625089741 * (r945 col / rDen col % 65536) + 893786625816615064476361 * (r1430 col / rDen col % 65536))) + (1154934666336388994845555 * (r462 col / rDen col % 65536) + 1190070148661179151482102 * (r955 col / rDen col % 65536) + 1310478856151510027090770 * (r1440 col / rDen col % 65536))) + (1232808555613774322956077 * (r472 col / rDen col % 65536) + 1184979122377516560369118 * (r965 col / rDen col % 65536) + 1125386954317742549962918 * (r1450 col / rDen col % 65536))) + (1184849379304044275109698 * (r482 col / rDen col % 65536) + 1228719811821991829024248 * (r975 col / rDen col % 65536) + 1201555533203660212376572 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178140061903397606449155133 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_250 (col : Nat) : specialized250 col = jrNat 250 col := by
  rfl

def alphaSpecial250 (b : Nat) : Nat :=
  sumNat (fun j => (specialized250 (20*b+j) - if 250 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_250 (b : Nat) : alphaPart 250 b = alphaSpecial250 b := by
  unfold alphaPart alphaSpecial250
  simp only [specialized_correct_250]

theorem alpha_part_250_0 : alphaPart 250 0 = 7380537413867933678617670 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_1 : alphaPart 250 1 = 5616063022261033849080616 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_2 : alphaPart 250 2 = 7165437579672711068648913 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_3 : alphaPart 250 3 = 5498823150105743650602664 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_4 : alphaPart 250 4 = 5806740069147320993224797 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_5 : alphaPart 250 5 = 8157228019007484288429080 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_6 : alphaPart 250 6 = 6554714290799709473949582 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_7 : alphaPart 250 7 = 5387153678134685304686317 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_8 : alphaPart 250 8 = 3876990012447793148081996 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_9 : alphaPart 250 9 = 6340631651595878921454474 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_10 : alphaPart 250 10 = 6294451142388751061657015 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_11 : alphaPart 250 11 = 3294358627581805828058739 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_12 : alphaPart 250 12 = 4851962549792676724205554 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_13 : alphaPart 250 13 = 7186584138882849079827508 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_14 : alphaPart 250 14 = 6594907772673442710970551 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_15 : alphaPart 250 15 = 6043748969829152047515758 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_16 : alphaPart 250 16 = 6784927855677223807310009 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_17 : alphaPart 250 17 = 6311926117219610812591371 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_18 : alphaPart 250 18 = 6134572600157616570984991 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_19 : alphaPart 250 19 = 4457731928994132649846974 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_20 : alphaPart 250 20 = 6546950321501292225513180 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_21 : alphaPart 250 21 = 5395896042649266801099726 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_22 : alphaPart 250 22 = 5823270984053077216822769 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_23 : alphaPart 250 23 = 5919941543548934503291173 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_24 : alphaPart 250 24 = 4491834576963689413395369 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_25 : alphaPart 250 25 = 6710940600981958984858089 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_26 : alphaPart 250 26 = 6515844465441848631697451 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_27 : alphaPart 250 27 = 5018086675264812106357217 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_28 : alphaPart 250 28 = 6060943666444035219641605 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_29 : alphaPart 250 29 = 5377764354274161777149768 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_30 : alphaPart 250 30 = 5493209362461311982441188 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_31 : alphaPart 250 31 = 5411841936651575889513821 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_32 : alphaPart 250 32 = 6935129283969133553906745 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_33 : alphaPart 250 33 = 6799697504790637931041673 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_34 : alphaPart 250 34 = 5830123716439212570002537 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_35 : alphaPart 250 35 = 5068402266911037869111676 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_36 : alphaPart 250 36 = 6229478099287830897522617 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_37 : alphaPart 250 37 = 7589924244390728023829140 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_38 : alphaPart 250 38 = 7118645546389412674671034 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_39 : alphaPart 250 39 = 4375764487647425714070342 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_40 : alphaPart 250 40 = 4976851588874148476304765 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_41 : alphaPart 250 41 = 5001555988861490085907638 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_42 : alphaPart 250 42 = 4263144238718565214623306 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_43 : alphaPart 250 43 = 6604245972067796633737700 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_44 : alphaPart 250 44 = 4735884250889442249668623 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_45 : alphaPart 250 45 = 6020217612469542543202192 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_46 : alphaPart 250 46 = 5509943979208411766758285 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_47 : alphaPart 250 47 = 5808849110742400748142089 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_48 : alphaPart 250 48 = 5999226803161905196286279 := by
  rw [alpha_special_eq_250]
  decide +kernel
theorem alpha_part_250_49 : alphaPart 250 49 = 4795639082785351886124040 := by
  rw [alpha_special_eq_250]
  decide +kernel

def alphaValues250 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7380537413867933678617670 else (if b < 2 then 5616063022261033849080616 else 7165437579672711068648913)) else (if b < 4 then 5498823150105743650602664 else (if b < 5 then 5806740069147320993224797 else 8157228019007484288429080))) else (if b < 9 then (if b < 7 then 6554714290799709473949582 else (if b < 8 then 5387153678134685304686317 else 3876990012447793148081996)) else (if b < 10 then 6340631651595878921454474 else (if b < 11 then 6294451142388751061657015 else 3294358627581805828058739)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4851962549792676724205554 else (if b < 14 then 7186584138882849079827508 else 6594907772673442710970551)) else (if b < 16 then 6043748969829152047515758 else (if b < 17 then 6784927855677223807310009 else 6311926117219610812591371))) else (if b < 21 then (if b < 19 then 6134572600157616570984991 else (if b < 20 then 4457731928994132649846974 else 6546950321501292225513180)) else (if b < 23 then (if b < 22 then 5395896042649266801099726 else 5823270984053077216822769) else (if b < 24 then 5919941543548934503291173 else 4491834576963689413395369))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6710940600981958984858089 else (if b < 27 then 6515844465441848631697451 else 5018086675264812106357217)) else (if b < 29 then 6060943666444035219641605 else (if b < 30 then 5377764354274161777149768 else 5493209362461311982441188))) else (if b < 34 then (if b < 32 then 5411841936651575889513821 else (if b < 33 then 6935129283969133553906745 else 6799697504790637931041673)) else (if b < 35 then 5830123716439212570002537 else (if b < 36 then 5068402266911037869111676 else 6229478099287830897522617)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7589924244390728023829140 else (if b < 39 then 7118645546389412674671034 else 4375764487647425714070342)) else (if b < 41 then 4976851588874148476304765 else (if b < 42 then 5001555988861490085907638 else 4263144238718565214623306))) else (if b < 46 then (if b < 44 then 6604245972067796633737700 else (if b < 45 then 4735884250889442249668623 else 6020217612469542543202192)) else (if b < 48 then (if b < 47 then 5509943979208411766758285 else 5808849110742400748142089) else (if b < 49 then 5999226803161905196286279 else 4795639082785351886124040))))))

theorem alpha_row_250 : alphaRow 250 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 250 380000000000000000000000000 alphaValues250
  · intro b
    fin_cases b
    · exact alpha_part_250_0
    · exact alpha_part_250_1
    · exact alpha_part_250_2
    · exact alpha_part_250_3
    · exact alpha_part_250_4
    · exact alpha_part_250_5
    · exact alpha_part_250_6
    · exact alpha_part_250_7
    · exact alpha_part_250_8
    · exact alpha_part_250_9
    · exact alpha_part_250_10
    · exact alpha_part_250_11
    · exact alpha_part_250_12
    · exact alpha_part_250_13
    · exact alpha_part_250_14
    · exact alpha_part_250_15
    · exact alpha_part_250_16
    · exact alpha_part_250_17
    · exact alpha_part_250_18
    · exact alpha_part_250_19
    · exact alpha_part_250_20
    · exact alpha_part_250_21
    · exact alpha_part_250_22
    · exact alpha_part_250_23
    · exact alpha_part_250_24
    · exact alpha_part_250_25
    · exact alpha_part_250_26
    · exact alpha_part_250_27
    · exact alpha_part_250_28
    · exact alpha_part_250_29
    · exact alpha_part_250_30
    · exact alpha_part_250_31
    · exact alpha_part_250_32
    · exact alpha_part_250_33
    · exact alpha_part_250_34
    · exact alpha_part_250_35
    · exact alpha_part_250_36
    · exact alpha_part_250_37
    · exact alpha_part_250_38
    · exact alpha_part_250_39
    · exact alpha_part_250_40
    · exact alpha_part_250_41
    · exact alpha_part_250_42
    · exact alpha_part_250_43
    · exact alpha_part_250_44
    · exact alpha_part_250_45
    · exact alpha_part_250_46
    · exact alpha_part_250_47
    · exact alpha_part_250_48
    · exact alpha_part_250_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
