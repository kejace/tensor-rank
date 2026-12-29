module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized429 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224367835940353553285697 * (r4 col / rDen col % 65536) + 1151576549355940997784141 * (r492 col / rDen col % 65536) + 1198760419281907261189261 * (r989 col / rDen col % 65536))) + (1004914284894131061445976 * (r14 col / rDen col % 65536) + 1050308281251923348589946 * (r502 col / rDen col % 65536) + 1430178082903675854604636 * (r999 col / rDen col % 65536))) + (1244423801053391872555276 * (r24 col / rDen col % 65536) + 1190426548249556827112536 * (r512 col / rDen col % 65536) + 1111767416225206027541536 * (r1009 col / rDen col % 65536))) + (1260542382975682592738871 * (r34 col / rDen col % 65536) + 1352386524677816715457301 * (r522 col / rDen col % 65536) + 1229117614099025401788051 * (r1019 col / rDen col % 65536))) + (1179848425744157426474476 * (r44 col / rDen col % 65536) + 1232912043455578605217299 * (r532 col / rDen col % 65536) + 1194725134250906766550276 * (r1029 col / rDen col % 65536))) + (1020027113059483567923817 * (r54 col / rDen col % 65536) + 1306121946374757328938373 * (r542 col / rDen col % 65536) + 1114943141527446855941533 * (r1039 col / rDen col % 65536))) + (1189611246099432821175750 * (r64 col / rDen col % 65536) + 1192384903428934050658792 * (r552 col / rDen col % 65536) + 1274249820841200814018972 * (r1049 col / rDen col % 65536))) + (1191135174620924179794181 * (r74 col / rDen col % 65536) + 1210511192239614739221067 * (r562 col / rDen col % 65536) + 1207761884272601893394671 * (r1059 col / rDen col % 65536))) + (1173689792546780923759744 * (r84 col / rDen col % 65536) + 1155609021386771841855432 * (r572 col / rDen col % 65536) + 1217209728892520021622544 * (r1069 col / rDen col % 65536))) + (1216552113962521642688206 * (r94 col / rDen col % 65536) + 1255416173167951260995236 * (r582 col / rDen col % 65536) + 1247399838072707607209038 * (r1079 col / rDen col % 65536))) + (1192445864179853130911236 * (r104 col / rDen col % 65536) + 1228648063036093670291984 * (r592 col / rDen col % 65536) + 1057338762819082442263696 * (r1089 col / rDen col % 65536))) + (1219611714346715054833936 * (r114 col / rDen col % 65536) + 1226254903249369459477596 * (r602 col / rDen col % 65536) + 1222085424184801445583808 * (r1099 col / rDen col % 65536))) + (1105362717071411459187578 * (r124 col / rDen col % 65536) + 1118815909530139775997014 * (r612 col / rDen col % 65536) + 1383220192599421137518135 * (r1109 col / rDen col % 65536))) + (1205786365414460748339976 * (r134 col / rDen col % 65536) + 1182295439864134644955279 * (r622 col / rDen col % 65536) + 1232769635033069344891576 * (r1119 col / rDen col % 65536))) + (1055231895096720288806776 * (r144 col / rDen col % 65536) + 1121164408252422935362426 * (r632 col / rDen col % 65536) + 1351774429924708498976176 * (r1129 col / rDen col % 65536))) + (1190153694645242733128272 * (r154 col / rDen col % 65536) + 1199423392705033926928992 * (r642 col / rDen col % 65536) + 1269890270899055547893470 * (r1139 col / rDen col % 65536))) + (1326976086260296311289670 * (r164 col / rDen col % 65536) + 1183433751632641515760248 * (r652 col / rDen col % 65536) + 1194452072637431512258644 * (r1149 col / rDen col % 65536))) + (1173046967664861255630192 * (r174 col / rDen col % 65536) + 1251540825575776220915296 * (r662 col / rDen col % 65536) + 1116288900432732199951306 * (r1159 col / rDen col % 65536))) + (1220514913914508630596511 * (r184 col / rDen col % 65536) + 1207707256643660486816476 * (r672 col / rDen col % 65536) + 1172221905647706063337156 * (r1169 col / rDen col % 65536))) + (996235660540687218973024 * (r194 col / rDen col % 65536) + 1501212014998160149127776 * (r682 col / rDen col % 65536) + 1007820753655803335103376 * (r1179 col / rDen col % 65536))) + (1214152349743230924010879 * (r204 col / rDen col % 65536) + 1213744517044898047607152 * (r692 col / rDen col % 65536) + 1214636649793841606382608 * (r1189 col / rDen col % 65536))) + (1279291251818455040311366 * (r214 col / rDen col % 65536) + 1095521701804958741731518 * (r702 col / rDen col % 65536) + 1015526372600458283678356 * (r1199 col / rDen col % 65536))) + (1384823896298294404572358 * (r224 col / rDen col % 65536) + 1177671746791268997887212 * (r712 col / rDen col % 65536) + 1178692045058973444079154 * (r1209 col / rDen col % 65536))) + (963212183785819196377340 * (r234 col / rDen col % 65536) + 1312438392473490327558950 * (r722 col / rDen col % 65536) + 1062259024950795138898010 * (r1219 col / rDen col % 65536))) + (1433223115429345048698415 * (r244 col / rDen col % 65536) + 1263460377631145595647353 * (r732 col / rDen col % 65536) + 1276252119101422768578239 * (r1229 col / rDen col % 65536))) + (1226651990032290460954850 * (r254 col / rDen col % 65536) + 1213193389002476075149750 * (r742 col / rDen col % 65536) + 1228873652621806296521707 * (r1239 col / rDen col % 65536))) + (1213112863892443921179604 * (r264 col / rDen col % 65536) + 1162872001207821489817936 * (r752 col / rDen col % 65536) + 1206728211077835919583296 * (r1249 col / rDen col % 65536))) + (1467217213406447722866445 * (r274 col / rDen col % 65536) + 1354256292713824633789169 * (r762 col / rDen col % 65536) + 1422046951227109869007909 * (r1259 col / rDen col % 65536))) + (1136658112003644900950074 * (r284 col / rDen col % 65536) + 1275785483633391270629296 * (r772 col / rDen col % 65536) + 925490923730111285000416 * (r1269 col / rDen col % 65536))) + (1206816563483074846128166 * (r294 col / rDen col % 65536) + 1207538473685124321003484 * (r782 col / rDen col % 65536) + 1209345531455001747797706 * (r1279 col / rDen col % 65536))) + (1035252486949600383857465 * (r304 col / rDen col % 65536) + 1504366384269376707854990 * (r792 col / rDen col % 65536) + 1073902918645647741662510 * (r1289 col / rDen col % 65536))) + (1050024378080393521067252 * (r314 col / rDen col % 65536) + 1345388261720503066629168 * (r802 col / rDen col % 65536) + 1093960211235219587170524 * (r1299 col / rDen col % 65536))) + (1140233398356911198991994 * (r324 col / rDen col % 65536) + 1253575648784592155473516 * (r812 col / rDen col % 65536) + 1144095998728655990901806 * (r1309 col / rDen col % 65536))) + (1130801485051899546073128 * (r334 col / rDen col % 65536) + 1332354831376448127216256 * (r822 col / rDen col % 65536) + 1171620041600680873255936 * (r1319 col / rDen col % 65536))) + (1209651208859045633264377 * (r344 col / rDen col % 65536) + 1192840939303670316784864 * (r832 col / rDen col % 65536) + 1208847396557790005318368 * (r1329 col / rDen col % 65536))) + (1089686546943578807062972 * (r354 col / rDen col % 65536) + 1309212486131122502887942 * (r842 col / rDen col % 65536) + 1150577334547621107743722 * (r1339 col / rDen col % 65536))) + (1133595780553583684726528 * (r364 col / rDen col % 65536) + 1301424751912260233743472 * (r852 col / rDen col % 65536) + 1103727541950996511274384 * (r1349 col / rDen col % 65536))) + (1203634850527380557965792 * (r374 col / rDen col % 65536) + 1207445053932862233928162 * (r862 col / rDen col % 65536) + 1251727630752530852287600 * (r1359 col / rDen col % 65536))) + (1218044775855069116970214 * (r384 col / rDen col % 65536) + 1570564770808825420435522 * (r872 col / rDen col % 65536) + 1219232667763360186832323 * (r1369 col / rDen col % 65536))) + (1269420299239463983004408 * (r394 col / rDen col % 65536) + 838304588301448067929024 * (r882 col / rDen col % 65536) + 1117687096968298474216480 * (r1379 col / rDen col % 65536))) + (1203469895305433152854490 * (r404 col / rDen col % 65536) + 1220147516561968558413220 * (r892 col / rDen col % 65536) + 1176594289434267030119242 * (r1389 col / rDen col % 65536))) + (1127658414806924408163038 * (r414 col / rDen col % 65536) + 1284318594484172502065607 * (r902 col / rDen col % 65536) + 1172294052171356621754354 * (r1399 col / rDen col % 65536))) + (1223868359278191117194176 * (r424 col / rDen col % 65536) + 1198563105377521424473426 * (r912 col / rDen col % 65536) + 1137215290957057437889408 * (r1409 col / rDen col % 65536))) + (1153534689149364441738001 * (r434 col / rDen col % 65536) + 1229035455397766424581641 * (r922 col / rDen col % 65536) + 1123546141846257806294801 * (r1419 col / rDen col % 65536))) + (1190899733485322265909760 * (r444 col / rDen col % 65536) + 1242865395806912762989152 * (r932 col / rDen col % 65536) + 1199022026835196436574832 * (r1429 col / rDen col % 65536))) + (1213508771305652624937472 * (r454 col / rDen col % 65536) + 1324539921564810834374798 * (r942 col / rDen col % 65536) + 1218085650715948140775168 * (r1439 col / rDen col % 65536))) + (1210672720567932950160248 * (r464 col / rDen col % 65536) + 1237863786559962864871952 * (r952 col / rDen col % 65536) + 1218666836500483871159438 * (r1449 col / rDen col % 65536))) + (1205633533650979121961351 * (r474 col / rDen col % 65536) + 1146675960317515547128376 * (r962 col / rDen col % 65536) + 1214833300985214260306952 * (r1459 col / rDen col % 65536))) + (1212256382868892930720636 * (r484 col / rDen col % 65536) + 1214508607881264296686768 * (r972 col / rDen col % 65536) + 1240395595724748527669056 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 176895971820057662291337016 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_429 (col : Nat) : specialized429 col = jrNat 429 col := by
  rfl

def alphaSpecial429 (b : Nat) : Nat :=
  sumNat (fun j => (specialized429 (20*b+j) - if 429 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_429 (b : Nat) : alphaPart 429 b = alphaSpecial429 b := by
  unfold alphaPart alphaSpecial429
  simp only [specialized_correct_429]

theorem alpha_part_429_0 : alphaPart 429 0 = 4056281315198066238432413 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_1 : alphaPart 429 1 = 4995701605446633683005174 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_2 : alphaPart 429 2 = 7277852780350066317253696 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_3 : alphaPart 429 3 = 5767999426284487024141270 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_4 : alphaPart 429 4 = 6364653588132676836649458 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_5 : alphaPart 429 5 = 5538731088508316122228709 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_6 : alphaPart 429 6 = 4636675770762675835640754 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_7 : alphaPart 429 7 = 4686284741912983292101292 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_8 : alphaPart 429 8 = 5343551267122306385393452 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_9 : alphaPart 429 9 = 5253748558747441867016682 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_10 : alphaPart 429 10 = 5314999260821784935930699 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_11 : alphaPart 429 11 = 4202825869613983181705380 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_12 : alphaPart 429 12 = 6007996257525488659205295 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_13 : alphaPart 429 13 = 6291237240470222882821395 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_14 : alphaPart 429 14 = 5485476288648118217638559 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_15 : alphaPart 429 15 = 6089812658199065298314142 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_16 : alphaPart 429 16 = 5709397398301186757186253 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_17 : alphaPart 429 17 = 5551691699107797961969739 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_18 : alphaPart 429 18 = 6674808448525892392082996 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_19 : alphaPart 429 19 = 5746052737742897256215354 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_20 : alphaPart 429 20 = 6220062357099028733032084 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_21 : alphaPart 429 21 = 5753380088498028442901613 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_22 : alphaPart 429 22 = 6233751658503294774476273 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_23 : alphaPart 429 23 = 5849114133326028772862724 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_24 : alphaPart 429 24 = 5214981960684759681121166 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_25 : alphaPart 429 25 = 6219581519365239941417044 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_26 : alphaPart 429 26 = 6996024524187200471898982 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_27 : alphaPart 429 27 = 6757476202625822489566070 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_28 : alphaPart 429 28 = 6401375905163154343606173 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_29 : alphaPart 429 29 = 8523257390194973463356309 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_30 : alphaPart 429 30 = 6086500065587125420629416 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_31 : alphaPart 429 31 = 4559326400032267944962174 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_32 : alphaPart 429 32 = 6191197902876333142840197 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_33 : alphaPart 429 33 = 4688493077773505690194395 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_34 : alphaPart 429 34 = 8930469509829659101021433 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_35 : alphaPart 429 35 = 5951858033842387501490714 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_36 : alphaPart 429 36 = 5089399796535110284072133 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_37 : alphaPart 429 37 = 5322793156881851558895257 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_38 : alphaPart 429 38 = 8178939617252621247773812 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_39 : alphaPart 429 39 = 4566115326861680391176891 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_40 : alphaPart 429 40 = 4679682551866721339111304 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_41 : alphaPart 429 41 = 5781113412724724637440286 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_42 : alphaPart 429 42 = 6019798695949933112263164 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_43 : alphaPart 429 43 = 8201795020362116062166381 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_44 : alphaPart 429 44 = 3846564330888488759631063 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_45 : alphaPart 429 45 = 7644647360623740079922574 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_46 : alphaPart 429 46 = 7598664201237067162625153 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_47 : alphaPart 429 47 = 5057208106835325317423416 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_48 : alphaPart 429 48 = 5476231770375940319445448 := by
  rw [alpha_special_eq_429]
  decide +kernel
theorem alpha_part_429_49 : alphaPart 429 49 = 5367412245447359041358460 := by
  rw [alpha_special_eq_429]
  decide +kernel

def alphaValues429 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4056281315198066238432413 else (if b < 2 then 4995701605446633683005174 else 7277852780350066317253696)) else (if b < 4 then 5767999426284487024141270 else (if b < 5 then 6364653588132676836649458 else 5538731088508316122228709))) else (if b < 9 then (if b < 7 then 4636675770762675835640754 else (if b < 8 then 4686284741912983292101292 else 5343551267122306385393452)) else (if b < 10 then 5253748558747441867016682 else (if b < 11 then 5314999260821784935930699 else 4202825869613983181705380)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6007996257525488659205295 else (if b < 14 then 6291237240470222882821395 else 5485476288648118217638559)) else (if b < 16 then 6089812658199065298314142 else (if b < 17 then 5709397398301186757186253 else 5551691699107797961969739))) else (if b < 21 then (if b < 19 then 6674808448525892392082996 else (if b < 20 then 5746052737742897256215354 else 6220062357099028733032084)) else (if b < 23 then (if b < 22 then 5753380088498028442901613 else 6233751658503294774476273) else (if b < 24 then 5849114133326028772862724 else 5214981960684759681121166))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6219581519365239941417044 else (if b < 27 then 6996024524187200471898982 else 6757476202625822489566070)) else (if b < 29 then 6401375905163154343606173 else (if b < 30 then 8523257390194973463356309 else 6086500065587125420629416))) else (if b < 34 then (if b < 32 then 4559326400032267944962174 else (if b < 33 then 6191197902876333142840197 else 4688493077773505690194395)) else (if b < 35 then 8930469509829659101021433 else (if b < 36 then 5951858033842387501490714 else 5089399796535110284072133)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5322793156881851558895257 else (if b < 39 then 8178939617252621247773812 else 4566115326861680391176891)) else (if b < 41 then 4679682551866721339111304 else (if b < 42 then 5781113412724724637440286 else 6019798695949933112263164))) else (if b < 46 then (if b < 44 then 8201795020362116062166381 else (if b < 45 then 3846564330888488759631063 else 7644647360623740079922574)) else (if b < 48 then (if b < 47 then 7598664201237067162625153 else 5057208106835325317423416) else (if b < 49 then 5476231770375940319445448 else 5367412245447359041358460))))))

theorem alpha_row_429 : alphaRow 429 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 429 380000000000000000000000000 alphaValues429
  · intro b
    fin_cases b
    · exact alpha_part_429_0
    · exact alpha_part_429_1
    · exact alpha_part_429_2
    · exact alpha_part_429_3
    · exact alpha_part_429_4
    · exact alpha_part_429_5
    · exact alpha_part_429_6
    · exact alpha_part_429_7
    · exact alpha_part_429_8
    · exact alpha_part_429_9
    · exact alpha_part_429_10
    · exact alpha_part_429_11
    · exact alpha_part_429_12
    · exact alpha_part_429_13
    · exact alpha_part_429_14
    · exact alpha_part_429_15
    · exact alpha_part_429_16
    · exact alpha_part_429_17
    · exact alpha_part_429_18
    · exact alpha_part_429_19
    · exact alpha_part_429_20
    · exact alpha_part_429_21
    · exact alpha_part_429_22
    · exact alpha_part_429_23
    · exact alpha_part_429_24
    · exact alpha_part_429_25
    · exact alpha_part_429_26
    · exact alpha_part_429_27
    · exact alpha_part_429_28
    · exact alpha_part_429_29
    · exact alpha_part_429_30
    · exact alpha_part_429_31
    · exact alpha_part_429_32
    · exact alpha_part_429_33
    · exact alpha_part_429_34
    · exact alpha_part_429_35
    · exact alpha_part_429_36
    · exact alpha_part_429_37
    · exact alpha_part_429_38
    · exact alpha_part_429_39
    · exact alpha_part_429_40
    · exact alpha_part_429_41
    · exact alpha_part_429_42
    · exact alpha_part_429_43
    · exact alpha_part_429_44
    · exact alpha_part_429_45
    · exact alpha_part_429_46
    · exact alpha_part_429_47
    · exact alpha_part_429_48
    · exact alpha_part_429_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
