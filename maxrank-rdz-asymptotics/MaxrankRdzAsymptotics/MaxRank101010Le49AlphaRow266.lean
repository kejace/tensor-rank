module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized266 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217613814240234218512176 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r496 col / rDen col % 65536) + 1085325826600080990807316 * (r986 col / rDen col % 65536))) + (1205895431868804384486367 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r506 col / rDen col % 65536) + 1200625560556150149631697 * (r996 col / rDen col % 65536))) + (1281556113302148928169517 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r516 col / rDen col % 65536) + 1168465621879859931573285 * (r1006 col / rDen col % 65536))) + (1226535018141836886648174 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r526 col / rDen col % 65536) + 1106535889832301750812901 * (r1016 col / rDen col % 65536))) + (1157475799354755057491186 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r536 col / rDen col % 65536) + 1146425215808381836354116 * (r1026 col / rDen col % 65536))) + (1287230837921956339987984 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r546 col / rDen col % 65536) + 1089916857441960716683744 * (r1036 col / rDen col % 65536))) + (1203123243028293695949984 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r556 col / rDen col % 65536) + 1211080751301335230608210 * (r1046 col / rDen col % 65536))) + (1238593870479197041403716 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r566 col / rDen col % 65536) + 1179336035279626304310396 * (r1056 col / rDen col % 65536))) + (1161785865210353746514206 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r576 col / rDen col % 65536) + 1389893079547846371880136 * (r1066 col / rDen col % 65536))) + (1256214484121749524312679 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r586 col / rDen col % 65536) + 1197383167706476543262467 * (r1076 col / rDen col % 65536))) + (1015073070418501025100223 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r596 col / rDen col % 65536) + 1127919668287236850843357 * (r1086 col / rDen col % 65536))) + (1304065181640130929199324 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r606 col / rDen col % 65536) + 1224038801750238041403760 * (r1096 col / rDen col % 65536))) + (1237163706145490366036287 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r616 col / rDen col % 65536) + 1253767622222867293933528 * (r1106 col / rDen col % 65536))) + (1222940696049306245388412 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r626 col / rDen col % 65536) + 1140306252144447813895596 * (r1116 col / rDen col % 65536))) + (1240454595537055906492468 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r636 col / rDen col % 65536) + 1211452727498810235140776 * (r1126 col / rDen col % 65536))) + (999021483503847108881104 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r646 col / rDen col % 65536) + 1277124656198608572146320 * (r1136 col / rDen col % 65536))) + (1324454976137074102431970 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r656 col / rDen col % 65536) + 1305189864441729283511200 * (r1146 col / rDen col % 65536))) + (1363399146571244918669722 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r666 col / rDen col % 65536) + 1114421717112066782920348 * (r1156 col / rDen col % 65536))) + (1252098960643574088574408 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r676 col / rDen col % 65536) + 1302318548090366604070048 * (r1166 col / rDen col % 65536))) + (1129145717137386127536818 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r686 col / rDen col % 65536) + 1263523849434087557542728 * (r1176 col / rDen col % 65536))) + (1208344904427264036879865 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r696 col / rDen col % 65536) + 1208719107687776069646922 * (r1186 col / rDen col % 65536))) + (1209651223182225853731206 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r706 col / rDen col % 65536) + 1449396232053520001931486 * (r1196 col / rDen col % 65536))) + (1289802454657178970228727 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r716 col / rDen col % 65536) + 1137768360835435688616022 * (r1206 col / rDen col % 65536))) + (1312805268481128760070320 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r726 col / rDen col % 65536) + 1127390738102084225890480 * (r1216 col / rDen col % 65536))) + (1207589731642304800735074 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r736 col / rDen col % 65536) + 1187631310733165631018290 * (r1226 col / rDen col % 65536))) + (1204205502411827764868847 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r746 col / rDen col % 65536) + 1219442293546020226375130 * (r1236 col / rDen col % 65536))) + (1208653018040083733945200 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r756 col / rDen col % 65536) + 1212809890989738235946384 * (r1246 col / rDen col % 65536))) + (1202275450622448796694056 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r766 col / rDen col % 65536) + 1206788047835091550886086 * (r1256 col / rDen col % 65536))) + (1010129120024996845778641 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r776 col / rDen col % 65536) + 1142315783512435436334881 * (r1266 col / rDen col % 65536))) + (1204467636956355749592202 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r786 col / rDen col % 65536) + 1213011000372561826675882 * (r1276 col / rDen col % 65536))) + (1155983367097589920927888 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r796 col / rDen col % 65536) + 1279578896141683724723740 * (r1286 col / rDen col % 65536))) + (1242180234990604560298564 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r806 col / rDen col % 65536) + 1098956009054393327047450 * (r1296 col / rDen col % 65536))) + (1150671286614618291921334 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r816 col / rDen col % 65536) + 1150185216793747278062814 * (r1306 col / rDen col % 65536))) + (1112289743200418584533357 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r826 col / rDen col % 65536) + 1133690119982764591190204 * (r1316 col / rDen col % 65536))) + (1456546301280281167793040 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r836 col / rDen col % 65536) + 1402237779908147093413888 * (r1326 col / rDen col % 65536))) + (1210159496664294328077079 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r846 col / rDen col % 65536) + 1204866983847314586597790 * (r1336 col / rDen col % 65536))) + (1176856946676742912365742 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r856 col / rDen col % 65536) + 1217866736186165837680294 * (r1346 col / rDen col % 65536))) + (1174754998015701544211152 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r866 col / rDen col % 65536) + 1151912145873129413831824 * (r1356 col / rDen col % 65536))) + (1303583069976310863084639 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r876 col / rDen col % 65536) + 1316450180710669793706653 * (r1366 col / rDen col % 65536))) + (1128314719022910587768076 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r886 col / rDen col % 65536) + 1288407527617068398543926 * (r1376 col / rDen col % 65536))) + (1171429434499864014618298 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r896 col / rDen col % 65536) + 1208381209999342088329544 * (r1386 col / rDen col % 65536))) + (1436224819023085479573735 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r906 col / rDen col % 65536) + 1049258360534944942579160 * (r1396 col / rDen col % 65536))) + (1218070459054507186169728 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r916 col / rDen col % 65536) + 1472733071637159992248192 * (r1406 col / rDen col % 65536))) + (1068245267837444645923308 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r926 col / rDen col % 65536) + 1120620218436803035220057 * (r1416 col / rDen col % 65536))) + (1180784043216520026035044 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r936 col / rDen col % 65536) + 1181589739943897112584869 * (r1426 col / rDen col % 65536))) + (1213703282162287041678744 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r946 col / rDen col % 65536) + 1223930126358346411246056 * (r1436 col / rDen col % 65536))) + (1263058700601467946515700 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r956 col / rDen col % 65536) + 1224164453675284108168152 * (r1446 col / rDen col % 65536))) + (1168277451890427722349037 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r966 col / rDen col % 65536) + 1281335535507488641196782 * (r1456 col / rDen col % 65536))) + (1314274883260287631577203 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r976 col / rDen col % 65536) + 1261208452177798448254228 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178504177157851014927367392 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_266 (col : Nat) : specialized266 col = jrNat 266 col := by
  rfl

def alphaSpecial266 (b : Nat) : Nat :=
  sumNat (fun j => (specialized266 (20*b+j) - if 266 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_266 (b : Nat) : alphaPart 266 b = alphaSpecial266 b := by
  unfold alphaPart alphaSpecial266
  simp only [specialized_correct_266]

theorem alpha_part_266_0 : alphaPart 266 0 = 5705641852225478888811190 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_1 : alphaPart 266 1 = 4470135810358028536064209 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_2 : alphaPart 266 2 = 7012479822217925322718505 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_3 : alphaPart 266 3 = 4938191040064052028003820 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_4 : alphaPart 266 4 = 5747477865417062410927832 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_5 : alphaPart 266 5 = 5634296840149063183377552 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_6 : alphaPart 266 6 = 4393581249160133600642689 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_7 : alphaPart 266 7 = 5056895311076727935686408 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_8 : alphaPart 266 8 = 4513480660829731611282976 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_9 : alphaPart 266 9 = 6062622194736184942977936 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_10 : alphaPart 266 10 = 3539863118318785773363881 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_11 : alphaPart 266 11 = 4145575269502492906168410 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_12 : alphaPart 266 12 = 4798485719043793361512316 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_13 : alphaPart 266 13 = 3828815242147515572064882 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_14 : alphaPart 266 14 = 5561758394018563832421685 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_15 : alphaPart 266 15 = 4618627651636218745601604 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_16 : alphaPart 266 16 = 4167824956017636350321684 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_17 : alphaPart 266 17 = 5150287959484168058278641 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_18 : alphaPart 266 18 = 5408211365735125468213831 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_19 : alphaPart 266 19 = 6793201693166760042783875 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_20 : alphaPart 266 20 = 5098783515501961599692360 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_21 : alphaPart 266 21 = 4928939781421239763446294 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_22 : alphaPart 266 22 = 5202435112445160908831320 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_23 : alphaPart 266 23 = 6013518511232120812719673 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_24 : alphaPart 266 24 = 4887315569410745771799364 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_25 : alphaPart 266 25 = 5266512230049525286557201 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_26 : alphaPart 266 26 = 4769028104919590672711445 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_27 : alphaPart 266 27 = 5164227838554403219503075 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_28 : alphaPart 266 28 = 5387967538259214653230233 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_29 : alphaPart 266 29 = 4764680432940944957864547 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_30 : alphaPart 266 30 = 6696767771724133861157835 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_31 : alphaPart 266 31 = 5371836537530856980263381 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_32 : alphaPart 266 32 = 3905203514470694328462965 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_33 : alphaPart 266 33 = 6714341495519796125883221 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_34 : alphaPart 266 34 = 4935792194568282895351459 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_35 : alphaPart 266 35 = 4535392383822650369926847 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_36 : alphaPart 266 36 = 5050265839494049089897466 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_37 : alphaPart 266 37 = 4907164800232551939279255 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_38 : alphaPart 266 38 = 4882783006227072297348019 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_39 : alphaPart 266 39 = 6323022976577569827289355 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_40 : alphaPart 266 40 = 5964882420684393668224996 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_41 : alphaPart 266 41 = 5204173311019625826962327 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_42 : alphaPart 266 42 = 6950303345535512719635837 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_43 : alphaPart 266 43 = 6087226000802518838884025 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_44 : alphaPart 266 44 = 5904968448912133593943229 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_45 : alphaPart 266 45 = 6794121847683701658647212 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_46 : alphaPart 266 46 = 5488053476084459157572495 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_47 : alphaPart 266 47 = 4996616636574339746884963 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_48 : alphaPart 266 48 = 4311681190763096714630368 := by
  rw [alpha_special_eq_266]
  decide +kernel
theorem alpha_part_266_49 : alphaPart 266 49 = 5651534787657086992836935 := by
  rw [alpha_special_eq_266]
  decide +kernel

def alphaValues266 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5705641852225478888811190 else (if b < 2 then 4470135810358028536064209 else 7012479822217925322718505)) else (if b < 4 then 4938191040064052028003820 else (if b < 5 then 5747477865417062410927832 else 5634296840149063183377552))) else (if b < 9 then (if b < 7 then 4393581249160133600642689 else (if b < 8 then 5056895311076727935686408 else 4513480660829731611282976)) else (if b < 10 then 6062622194736184942977936 else (if b < 11 then 3539863118318785773363881 else 4145575269502492906168410)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4798485719043793361512316 else (if b < 14 then 3828815242147515572064882 else 5561758394018563832421685)) else (if b < 16 then 4618627651636218745601604 else (if b < 17 then 4167824956017636350321684 else 5150287959484168058278641))) else (if b < 21 then (if b < 19 then 5408211365735125468213831 else (if b < 20 then 6793201693166760042783875 else 5098783515501961599692360)) else (if b < 23 then (if b < 22 then 4928939781421239763446294 else 5202435112445160908831320) else (if b < 24 then 6013518511232120812719673 else 4887315569410745771799364))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5266512230049525286557201 else (if b < 27 then 4769028104919590672711445 else 5164227838554403219503075)) else (if b < 29 then 5387967538259214653230233 else (if b < 30 then 4764680432940944957864547 else 6696767771724133861157835))) else (if b < 34 then (if b < 32 then 5371836537530856980263381 else (if b < 33 then 3905203514470694328462965 else 6714341495519796125883221)) else (if b < 35 then 4935792194568282895351459 else (if b < 36 then 4535392383822650369926847 else 5050265839494049089897466)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4907164800232551939279255 else (if b < 39 then 4882783006227072297348019 else 6323022976577569827289355)) else (if b < 41 then 5964882420684393668224996 else (if b < 42 then 5204173311019625826962327 else 6950303345535512719635837))) else (if b < 46 then (if b < 44 then 6087226000802518838884025 else (if b < 45 then 5904968448912133593943229 else 6794121847683701658647212)) else (if b < 48 then (if b < 47 then 5488053476084459157572495 else 4996616636574339746884963) else (if b < 49 then 4311681190763096714630368 else 5651534787657086992836935))))))

theorem alpha_row_266 : alphaRow 266 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 266 380000000000000000000000000 alphaValues266
  · intro b
    fin_cases b
    · exact alpha_part_266_0
    · exact alpha_part_266_1
    · exact alpha_part_266_2
    · exact alpha_part_266_3
    · exact alpha_part_266_4
    · exact alpha_part_266_5
    · exact alpha_part_266_6
    · exact alpha_part_266_7
    · exact alpha_part_266_8
    · exact alpha_part_266_9
    · exact alpha_part_266_10
    · exact alpha_part_266_11
    · exact alpha_part_266_12
    · exact alpha_part_266_13
    · exact alpha_part_266_14
    · exact alpha_part_266_15
    · exact alpha_part_266_16
    · exact alpha_part_266_17
    · exact alpha_part_266_18
    · exact alpha_part_266_19
    · exact alpha_part_266_20
    · exact alpha_part_266_21
    · exact alpha_part_266_22
    · exact alpha_part_266_23
    · exact alpha_part_266_24
    · exact alpha_part_266_25
    · exact alpha_part_266_26
    · exact alpha_part_266_27
    · exact alpha_part_266_28
    · exact alpha_part_266_29
    · exact alpha_part_266_30
    · exact alpha_part_266_31
    · exact alpha_part_266_32
    · exact alpha_part_266_33
    · exact alpha_part_266_34
    · exact alpha_part_266_35
    · exact alpha_part_266_36
    · exact alpha_part_266_37
    · exact alpha_part_266_38
    · exact alpha_part_266_39
    · exact alpha_part_266_40
    · exact alpha_part_266_41
    · exact alpha_part_266_42
    · exact alpha_part_266_43
    · exact alpha_part_266_44
    · exact alpha_part_266_45
    · exact alpha_part_266_46
    · exact alpha_part_266_47
    · exact alpha_part_266_48
    · exact alpha_part_266_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
