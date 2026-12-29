module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized729 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224367835940353553285697 * (r7 col / rDen col % 65536) + 1105147265411668397766190 * (r492 col / rDen col % 65536) + 1190530632637261211085742 * (r989 col / rDen col % 65536))) + (1004914284894131061445976 * (r17 col / rDen col % 65536) + 1153841344363252048523916 * (r502 col / rDen col % 65536) + 1285761993894346841562696 * (r999 col / rDen col % 65536))) + (1244423801053391872555276 * (r27 col / rDen col % 65536) + 1241008883756609164846916 * (r512 col / rDen col % 65536) + 1377426471686827062170416 * (r1009 col / rDen col % 65536))) + (1260542382975682592738871 * (r37 col / rDen col % 65536) + 1091222846808382814409204 * (r522 col / rDen col % 65536) + 1192359372126033525547436 * (r1019 col / rDen col % 65536))) + (1179848425744157426474476 * (r47 col / rDen col % 65536) + 1144231929146409133896383 * (r532 col / rDen col % 65536) + 1247226870650678738973076 * (r1029 col / rDen col % 65536))) + (1020027113059483567923817 * (r57 col / rDen col % 65536) + 1082640141778868005839331 * (r542 col / rDen col % 65536) + 1331036304905373573742731 * (r1039 col / rDen col % 65536))) + (1189611246099432821175750 * (r67 col / rDen col % 65536) + 1238544953308236228404254 * (r552 col / rDen col % 65536) + 1091952835530200975227069 * (r1049 col / rDen col % 65536))) + (1191135174620924179794181 * (r77 col / rDen col % 65536) + 1222372833371485009899070 * (r562 col / rDen col % 65536) + 1199053405830220561852006 * (r1059 col / rDen col % 65536))) + (1173689792546780923759744 * (r87 col / rDen col % 65536) + 1037826180273109141963904 * (r572 col / rDen col % 65536) + 1235509821972153264636160 * (r1069 col / rDen col % 65536))) + (1216552113962521642688206 * (r97 col / rDen col % 65536) + 1207813038863237381051836 * (r582 col / rDen col % 65536) + 1208004915730348369225858 * (r1079 col / rDen col % 65536))) + (1192445864179853130911236 * (r107 col / rDen col % 65536) + 1210390372200106527483874 * (r592 col / rDen col % 65536) + 1197669127806779309386546 * (r1089 col / rDen col % 65536))) + (1219611714346715054833936 * (r117 col / rDen col % 65536) + 1214556817500335230117386 * (r602 col / rDen col % 65536) + 1213201966413460085989792 * (r1099 col / rDen col % 65536))) + (1105362717071411459187578 * (r127 col / rDen col % 65536) + 1210297230877833670630908 * (r612 col / rDen col % 65536) + 1206273178345756649490102 * (r1109 col / rDen col % 65536))) + (1205786365414460748339976 * (r137 col / rDen col % 65536) + 1189868598705875364130123 * (r622 col / rDen col % 65536) + 1225988920554011246010776 * (r1119 col / rDen col % 65536))) + (1055231895096720288806776 * (r147 col / rDen col % 65536) + 1473605342727829031328301 * (r632 col / rDen col % 65536) + 778108886894500748334936 * (r1129 col / rDen col % 65536))) + (1190153694645242733128272 * (r157 col / rDen col % 65536) + 1205033048050818866540384 * (r642 col / rDen col % 65536) + 1233900563921651935724398 * (r1139 col / rDen col % 65536))) + (1326976086260296311289670 * (r167 col / rDen col % 65536) + 1129024859810501440483350 * (r652 col / rDen col % 65536) + 1163560089527241649806057 * (r1149 col / rDen col % 65536))) + (1173046967664861255630192 * (r177 col / rDen col % 65536) + 1203190924878785176183872 * (r662 col / rDen col % 65536) + 1221392390208223130364380 * (r1159 col / rDen col % 65536))) + (1220514913914508630596511 * (r187 col / rDen col % 65536) + 1202364964395305719981321 * (r672 col / rDen col % 65536) + 1011308567772439103613583 * (r1169 col / rDen col % 65536))) + (996235660540687218973024 * (r197 col / rDen col % 65536) + 1431174582240571341793120 * (r682 col / rDen col % 65536) + 1056009422011556092017424 * (r1179 col / rDen col % 65536))) + (1214152349743230924010879 * (r207 col / rDen col % 65536) + 1206438284592944541735877 * (r692 col / rDen col % 65536) + 1205977742820172338543683 * (r1189 col / rDen col % 65536))) + (1279291251818455040311366 * (r217 col / rDen col % 65536) + 1241122433605754259856044 * (r702 col / rDen col % 65536) + 1263833943427760444909896 * (r1199 col / rDen col % 65536))) + (1384823896298294404572358 * (r227 col / rDen col % 65536) + 1014617289575537290827856 * (r712 col / rDen col % 65536) + 1020960547867650284181816 * (r1209 col / rDen col % 65536))) + (963212183785819196377340 * (r237 col / rDen col % 65536) + 877018497535489317787958 * (r722 col / rDen col % 65536) + 1679204759750518383742538 * (r1219 col / rDen col % 65536))) + (1433223115429345048698415 * (r247 col / rDen col % 65536) + 1356636129759979351480159 * (r732 col / rDen col % 65536) + 1391283373060301514698153 * (r1229 col / rDen col % 65536))) + (1226651990032290460954850 * (r257 col / rDen col % 65536) + 1217321999559053176312720 * (r742 col / rDen col % 65536) + 1248171952532008756637512 * (r1239 col / rDen col % 65536))) + (1213112863892443921179604 * (r267 col / rDen col % 65536) + 1230613602538812234280477 * (r752 col / rDen col % 65536) + 1209960723093799935076388 * (r1249 col / rDen col % 65536))) + (1467217213406447722866445 * (r277 col / rDen col % 65536) + 1253400218393535305425767 * (r762 col / rDen col % 65536) + 1274145687089193091312147 * (r1259 col / rDen col % 65536))) + (1136658112003644900950074 * (r287 col / rDen col % 65536) + 1203267828710464702517497 * (r772 col / rDen col % 65536) + 1232911463072056443092218 * (r1269 col / rDen col % 65536))) + (1206816563483074846128166 * (r297 col / rDen col % 65536) + 1222284076066548429371392 * (r782 col / rDen col % 65536) + 1204884564812660035572736 * (r1279 col / rDen col % 65536))) + (1035252486949600383857465 * (r307 col / rDen col % 65536) + 1423669330486535432385416 * (r792 col / rDen col % 65536) + 1110783264830140641508616 * (r1289 col / rDen col % 65536))) + (1050024378080393521067252 * (r317 col / rDen col % 65536) + 1056916200139375989248980 * (r802 col / rDen col % 65536) + 1336989469310539155852577 * (r1299 col / rDen col % 65536))) + (1140233398356911198991994 * (r327 col / rDen col % 65536) + 1307041296164017787965570 * (r812 col / rDen col % 65536) + 1066465951590815192405109 * (r1309 col / rDen col % 65536))) + (1130801485051899546073128 * (r337 col / rDen col % 65536) + 1079668428507076524998503 * (r822 col / rDen col % 65536) + 1247993195027352746759320 * (r1319 col / rDen col % 65536))) + (1209651208859045633264377 * (r347 col / rDen col % 65536) + 1283094872945820239847568 * (r832 col / rDen col % 65536) + 1209287436472986303714704 * (r1329 col / rDen col % 65536))) + (1089686546943578807062972 * (r357 col / rDen col % 65536) + 1275243001650382868766064 * (r842 col / rDen col % 65536) + 1170341357291685736793104 * (r1339 col / rDen col % 65536))) + (1133595780553583684726528 * (r367 col / rDen col % 65536) + 1239484424611183803964016 * (r852 col / rDen col % 65536) + 1174171768583024384452496 * (r1349 col / rDen col % 65536))) + (1203634850527380557965792 * (r377 col / rDen col % 65536) + 1204658701796204156171848 * (r862 col / rDen col % 65536) + 1332267664456322785061824 * (r1359 col / rDen col % 65536))) + (1218044775855069116970214 * (r387 col / rDen col % 65536) + 1334318353954253317646800 * (r872 col / rDen col % 65536) + 1212499554706369995029944 * (r1369 col / rDen col % 65536))) + (1269420299239463983004408 * (r397 col / rDen col % 65536) + 1161290583374876177747304 * (r882 col / rDen col % 65536) + 1197199081531999818177420 * (r1379 col / rDen col % 65536))) + (1203469895305433152854490 * (r407 col / rDen col % 65536) + 1186333127423907590839360 * (r892 col / rDen col % 65536) + 1274019032597281953345952 * (r1389 col / rDen col % 65536))) + (1127658414806924408163038 * (r417 col / rDen col % 65536) + 931824001645827306236975 * (r902 col / rDen col % 65536) + 1343563778908548436520738 * (r1399 col / rDen col % 65536))) + (1223868359278191117194176 * (r427 col / rDen col % 65536) + 1204524169930990840016551 * (r912 col / rDen col % 65536) + 1178466171827676856103488 * (r1409 col / rDen col % 65536))) + (1153534689149364441738001 * (r437 col / rDen col % 65536) + 1173350963121381809712979 * (r922 col / rDen col % 65536) + 1359966336549126435204651 * (r1419 col / rDen col % 65536))) + (1190899733485322265909760 * (r447 col / rDen col % 65536) + 1105439567710245339957472 * (r932 col / rDen col % 65536) + 1239123792287435090840752 * (r1429 col / rDen col % 65536))) + (1213508771305652624937472 * (r457 col / rDen col % 65536) + 1206359605583489437555532 * (r942 col / rDen col % 65536) + 1208722504563103680865792 * (r1439 col / rDen col % 65536))) + (1210672720567932950160248 * (r467 col / rDen col % 65536) + 1215707969642593906132944 * (r952 col / rDen col % 65536) + 1211208807844922162894742 * (r1449 col / rDen col % 65536))) + (1205633533650979121961351 * (r477 col / rDen col % 65536) + 1175875329646131984685451 * (r962 col / rDen col % 65536) + 1212062295037741648132893 * (r1459 col / rDen col % 65536))) + (1212256382868892930720636 * (r487 col / rDen col % 65536) + 1215859573411694298742108 * (r972 col / rDen col % 65536) + 1248010891298324944016656 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 176465774171974192773911844 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_729 (col : Nat) : specialized729 col = jrNat 729 col := by
  rfl

def alphaSpecial729 (b : Nat) : Nat :=
  sumNat (fun j => (specialized729 (20*b+j) - if 729 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_729 (b : Nat) : alphaPart 729 b = alphaSpecial729 b := by
  unfold alphaPart alphaSpecial729
  simp only [specialized_correct_729]

theorem alpha_part_729_0 : alphaPart 729 0 = 6275660466615514397856684 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_1 : alphaPart 729 1 = 5124484280159809543114934 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_2 : alphaPart 729 2 = 6850773173446859149168845 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_3 : alphaPart 729 3 = 5203815387752486671540791 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_4 : alphaPart 729 4 = 8603917882675683463184788 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_5 : alphaPart 729 5 = 4984477430799060976780677 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_6 : alphaPart 729 6 = 6260483928388653212021382 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_7 : alphaPart 729 7 = 4936676786484938590252667 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_8 : alphaPart 729 8 = 5319521959462580560534105 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_9 : alphaPart 729 9 = 6902309574811516949404271 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_10 : alphaPart 729 10 = 5386456074720324620316373 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_11 : alphaPart 729 11 = 4674926954013166227494651 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_12 : alphaPart 729 12 = 6258315700319050542029279 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_13 : alphaPart 729 13 = 7873943418505259320002702 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_14 : alphaPart 729 14 = 6908410850243379797298412 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_15 : alphaPart 729 15 = 5887605445369609169665800 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_16 : alphaPart 729 16 = 5761338385759508920498165 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_17 : alphaPart 729 17 = 7046968234711427159938622 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_18 : alphaPart 729 18 = 7702603694966857861218268 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_19 : alphaPart 729 19 = 4644537268169110794276282 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_20 : alphaPart 729 20 = 6419364296783910465077499 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_21 : alphaPart 729 21 = 5724431915176510849670303 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_22 : alphaPart 729 22 = 5396699278363559093501984 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_23 : alphaPart 729 23 = 8893658721665083475066984 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_24 : alphaPart 729 24 = 5152922430185327922705586 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_25 : alphaPart 729 25 = 5500339148991646726867025 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_26 : alphaPart 729 26 = 4634361768641813103937094 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_27 : alphaPart 729 27 = 6325177743271728008868268 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_28 : alphaPart 729 28 = 6309889978580224203468495 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_29 : alphaPart 729 29 = 6010041075325049150483906 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_30 : alphaPart 729 30 = 6119690293395656590472790 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_31 : alphaPart 729 31 = 5830009941217109075373861 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_32 : alphaPart 729 32 = 7133856563524905073543589 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_33 : alphaPart 729 33 = 5551206242602557879539752 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_34 : alphaPart 729 34 = 5943111286477870848804903 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_35 : alphaPart 729 35 = 6827360617765736462572284 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_36 : alphaPart 729 36 = 8063836513117669524249365 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_37 : alphaPart 729 37 = 6349296509285943737220056 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_38 : alphaPart 729 38 = 6306192930846043548870881 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_39 : alphaPart 729 39 = 7829581773597370335548436 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_40 : alphaPart 729 40 = 7049899824467189009122587 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_41 : alphaPart 729 41 = 4054309792757397852320478 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_42 : alphaPart 729 42 = 4788699411510131494690641 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_43 : alphaPart 729 43 = 4869981501904717712733663 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_44 : alphaPart 729 44 = 7854511462372312363311686 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_45 : alphaPart 729 45 = 6217928756856086003906208 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_46 : alphaPart 729 46 = 5971176751688919547595859 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_47 : alphaPart 729 47 = 5477999834927568995480387 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_48 : alphaPart 729 48 = 6010940616797404640590550 := by
  rw [alpha_special_eq_729]
  decide +kernel
theorem alpha_part_729_49 : alphaPart 729 49 = 6697087674371350016603696 := by
  rw [alpha_special_eq_729]
  decide +kernel

def alphaValues729 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6275660466615514397856684 else (if b < 2 then 5124484280159809543114934 else 6850773173446859149168845)) else (if b < 4 then 5203815387752486671540791 else (if b < 5 then 8603917882675683463184788 else 4984477430799060976780677))) else (if b < 9 then (if b < 7 then 6260483928388653212021382 else (if b < 8 then 4936676786484938590252667 else 5319521959462580560534105)) else (if b < 10 then 6902309574811516949404271 else (if b < 11 then 5386456074720324620316373 else 4674926954013166227494651)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6258315700319050542029279 else (if b < 14 then 7873943418505259320002702 else 6908410850243379797298412)) else (if b < 16 then 5887605445369609169665800 else (if b < 17 then 5761338385759508920498165 else 7046968234711427159938622))) else (if b < 21 then (if b < 19 then 7702603694966857861218268 else (if b < 20 then 4644537268169110794276282 else 6419364296783910465077499)) else (if b < 23 then (if b < 22 then 5724431915176510849670303 else 5396699278363559093501984) else (if b < 24 then 8893658721665083475066984 else 5152922430185327922705586))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5500339148991646726867025 else (if b < 27 then 4634361768641813103937094 else 6325177743271728008868268)) else (if b < 29 then 6309889978580224203468495 else (if b < 30 then 6010041075325049150483906 else 6119690293395656590472790))) else (if b < 34 then (if b < 32 then 5830009941217109075373861 else (if b < 33 then 7133856563524905073543589 else 5551206242602557879539752)) else (if b < 35 then 5943111286477870848804903 else (if b < 36 then 6827360617765736462572284 else 8063836513117669524249365)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6349296509285943737220056 else (if b < 39 then 6306192930846043548870881 else 7829581773597370335548436)) else (if b < 41 then 7049899824467189009122587 else (if b < 42 then 4054309792757397852320478 else 4788699411510131494690641))) else (if b < 46 then (if b < 44 then 4869981501904717712733663 else (if b < 45 then 7854511462372312363311686 else 6217928756856086003906208)) else (if b < 48 then (if b < 47 then 5971176751688919547595859 else 5477999834927568995480387) else (if b < 49 then 6010940616797404640590550 else 6697087674371350016603696))))))

theorem alpha_row_729 : alphaRow 729 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 729 380000000000000000000000000 alphaValues729
  · intro b
    fin_cases b
    · exact alpha_part_729_0
    · exact alpha_part_729_1
    · exact alpha_part_729_2
    · exact alpha_part_729_3
    · exact alpha_part_729_4
    · exact alpha_part_729_5
    · exact alpha_part_729_6
    · exact alpha_part_729_7
    · exact alpha_part_729_8
    · exact alpha_part_729_9
    · exact alpha_part_729_10
    · exact alpha_part_729_11
    · exact alpha_part_729_12
    · exact alpha_part_729_13
    · exact alpha_part_729_14
    · exact alpha_part_729_15
    · exact alpha_part_729_16
    · exact alpha_part_729_17
    · exact alpha_part_729_18
    · exact alpha_part_729_19
    · exact alpha_part_729_20
    · exact alpha_part_729_21
    · exact alpha_part_729_22
    · exact alpha_part_729_23
    · exact alpha_part_729_24
    · exact alpha_part_729_25
    · exact alpha_part_729_26
    · exact alpha_part_729_27
    · exact alpha_part_729_28
    · exact alpha_part_729_29
    · exact alpha_part_729_30
    · exact alpha_part_729_31
    · exact alpha_part_729_32
    · exact alpha_part_729_33
    · exact alpha_part_729_34
    · exact alpha_part_729_35
    · exact alpha_part_729_36
    · exact alpha_part_729_37
    · exact alpha_part_729_38
    · exact alpha_part_729_39
    · exact alpha_part_729_40
    · exact alpha_part_729_41
    · exact alpha_part_729_42
    · exact alpha_part_729_43
    · exact alpha_part_729_44
    · exact alpha_part_729_45
    · exact alpha_part_729_46
    · exact alpha_part_729_47
    · exact alpha_part_729_48
    · exact alpha_part_729_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
