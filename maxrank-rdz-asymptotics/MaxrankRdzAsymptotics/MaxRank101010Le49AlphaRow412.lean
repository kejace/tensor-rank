module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized412 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1294698359430517083117850 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r491 col / rDen col % 65536) + 1281431826933710004608266 * (r982 col / rDen col % 65536))) + (1255088743679266606267511 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r501 col / rDen col % 65536) + 1161988373966501383269055 * (r992 col / rDen col % 65536))) + (1193449919271898722175387 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r511 col / rDen col % 65536) + 1194409117624302776343208 * (r1002 col / rDen col % 65536))) + (1197230689919381091061922 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r521 col / rDen col % 65536) + 1261320510930243684626051 * (r1012 col / rDen col % 65536))) + (1027274672715541672073278 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r531 col / rDen col % 65536) + 1261955987957358698609717 * (r1022 col / rDen col % 65536))) + (1325355800378983696370788 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r541 col / rDen col % 65536) + 1279019679880277748611425 * (r1032 col / rDen col % 65536))) + (1194876043430526761547104 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r551 col / rDen col % 65536) + 1224727437685967136041152 * (r1042 col / rDen col % 65536))) + (1363968995817127584318208 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r561 col / rDen col % 65536) + 1204067197770147053304340 * (r1052 col / rDen col % 65536))) + (1118785913946033005738394 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r571 col / rDen col % 65536) + 1168102995296595488645405 * (r1062 col / rDen col % 65536))) + (816850112906913548098459 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r581 col / rDen col % 65536) + 851304418547233016742250 * (r1072 col / rDen col % 65536))) + (1194950929040299455675088 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r591 col / rDen col % 65536) + 1190020442300522283579280 * (r1082 col / rDen col % 65536))) + (1156997561846985112523770 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r601 col / rDen col % 65536) + 1183813178895135739844408 * (r1092 col / rDen col % 65536))) + (1268793785581422218336743 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r611 col / rDen col % 65536) + 1284115780894532337133453 * (r1102 col / rDen col % 65536))) + (1218281057732707962349656 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r621 col / rDen col % 65536) + 1238476873236348729769906 * (r1112 col / rDen col % 65536))) + (978547767942873586045012 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r631 col / rDen col % 65536) + 1059351119056010913359926 * (r1122 col / rDen col % 65536))) + (1217595176362182775576717 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r641 col / rDen col % 65536) + 1227627876614684466000454 * (r1132 col / rDen col % 65536))) + (1235313413844636164411925 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r651 col / rDen col % 65536) + 1195887733034363508184260 * (r1142 col / rDen col % 65536))) + (1223151199536030672178308 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r661 col / rDen col % 65536) + 1190820119820251474888746 * (r1152 col / rDen col % 65536))) + (1203267157721815479142651 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r671 col / rDen col % 65536) + 1207185247562344869373276 * (r1162 col / rDen col % 65536))) + (1186103692456837160810856 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r681 col / rDen col % 65536) + 1148724569947956199750376 * (r1172 col / rDen col % 65536))) + (1184057275400445486385378 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r691 col / rDen col % 65536) + 1212849596245695228764592 * (r1182 col / rDen col % 65536))) + (1178915529729611614421877 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r701 col / rDen col % 65536) + 1491168640713822785680494 * (r1192 col / rDen col % 65536))) + (1151542166132518097578876 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r711 col / rDen col % 65536) + 1191314672331163277438836 * (r1202 col / rDen col % 65536))) + (1082730247449345082955656 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r721 col / rDen col % 65536) + 1281807970588865479462516 * (r1212 col / rDen col % 65536))) + (1332163451449992737992405 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r731 col / rDen col % 65536) + 1260137974142626104961903 * (r1222 col / rDen col % 65536))) + (1002515627110341608459659 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r741 col / rDen col % 65536) + 1242727354498643460572479 * (r1232 col / rDen col % 65536))) + (1348465503734528740366711 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r751 col / rDen col % 65536) + 1115708108004887090606896 * (r1242 col / rDen col % 65536))) + (1248900440230028479481917 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r761 col / rDen col % 65536) + 1281311845938264211270009 * (r1252 col / rDen col % 65536))) + (1166532658084077467828839 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r771 col / rDen col % 65536) + 1140175808735598272232336 * (r1262 col / rDen col % 65536))) + (1256600209726898279280456 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r781 col / rDen col % 65536) + 1207527667290199899978896 * (r1272 col / rDen col % 65536))) + (1178998745042120719993576 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r791 col / rDen col % 65536) + 1159435000066130720277086 * (r1282 col / rDen col % 65536))) + (1380852681689393706594142 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r801 col / rDen col % 65536) + 1346101665771992609672584 * (r1292 col / rDen col % 65536))) + (1396852632690055626722053 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r811 col / rDen col % 65536) + 1129884412484097860806506 * (r1302 col / rDen col % 65536))) + (1196043977034598243233676 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r821 col / rDen col % 65536) + 1229416322947459329314176 * (r1312 col / rDen col % 65536))) + (1252206828060075289480832 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r831 col / rDen col % 65536) + 1216238826257138713084288 * (r1322 col / rDen col % 65536))) + (1122431885072423748708456 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r841 col / rDen col % 65536) + 1154969653732073187149348 * (r1332 col / rDen col % 65536))) + (1331433554919855020788404 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r851 col / rDen col % 65536) + 1330124113725087613894430 * (r1342 col / rDen col % 65536))) + (1201173101599290507547640 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r861 col / rDen col % 65536) + 1205250576815059808065624 * (r1352 col / rDen col % 65536))) + (1220461891893871928156501 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r871 col / rDen col % 65536) + 1044085432771571924818937 * (r1362 col / rDen col % 65536))) + (1194662969472423026129537 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r881 col / rDen col % 65536) + 1067958852956344783778704 * (r1372 col / rDen col % 65536))) + (1186028972527505363280391 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r891 col / rDen col % 65536) + 1190663702604913550551486 * (r1382 col / rDen col % 65536))) + (1322882232200131930682440 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r901 col / rDen col % 65536) + 1164483464060716006690390 * (r1392 col / rDen col % 65536))) + (1139140946312409040142985 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r911 col / rDen col % 65536) + 1315695248943219663986594 * (r1402 col / rDen col % 65536))) + (1219216001791547271985676 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r921 col / rDen col % 65536) + 1167774628034654849076801 * (r1412 col / rDen col % 65536))) + (986485629218209463812774 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r931 col / rDen col % 65536) + 1269167918080249813356049 * (r1422 col / rDen col % 65536))) + (1039263090006346732413506 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r941 col / rDen col % 65536) + 973727175051420412598714 * (r1432 col / rDen col % 65536))) + (884446825013374610914176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r951 col / rDen col % 65536) + 1439577732860062352356002 * (r1442 col / rDen col % 65536))) + (1205319379207417958802612 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r961 col / rDen col % 65536) + 1179496775926758463547784 * (r1452 col / rDen col % 65536))) + (1215379720235614109417683 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r971 col / rDen col % 65536) + 1198081316156236229413840 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177514886303585972632868184 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_412 (col : Nat) : specialized412 col = jrNat 412 col := by
  rfl

def alphaSpecial412 (b : Nat) : Nat :=
  sumNat (fun j => (specialized412 (20*b+j) - if 412 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_412 (b : Nat) : alphaPart 412 b = alphaSpecial412 b := by
  unfold alphaPart alphaSpecial412
  simp only [specialized_correct_412]

theorem alpha_part_412_0 : alphaPart 412 0 = 4646859363657038780869516 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_1 : alphaPart 412 1 = 5586634407924255498521310 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_2 : alphaPart 412 2 = 6120190039983882439836804 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_3 : alphaPart 412 3 = 6631051504886983591038839 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_4 : alphaPart 412 4 = 4193233574742945405017594 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_5 : alphaPart 412 5 = 5454957485250290914913846 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_6 : alphaPart 412 6 = 5356358754474702334281246 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_7 : alphaPart 412 7 = 4951470776507003588528252 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_8 : alphaPart 412 8 = 5859252375967273671598938 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_9 : alphaPart 412 9 = 4974379648028500990698951 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_10 : alphaPart 412 10 = 5359556223633975618103393 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_11 : alphaPart 412 11 = 4706691562588365631960295 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_12 : alphaPart 412 12 = 5853851661980178934429319 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_13 : alphaPart 412 13 = 5773347154975930325417515 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_14 : alphaPart 412 14 = 2855323154039312292261881 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_15 : alphaPart 412 15 = 4343210594003185497504184 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_16 : alphaPart 412 16 = 5735184328163406755993631 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_17 : alphaPart 412 17 = 5437377703846907631632693 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_18 : alphaPart 412 18 = 5805522018932335920259440 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_19 : alphaPart 412 19 = 4211787505369148478706914 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_20 : alphaPart 412 20 = 5035742715290635875973092 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_21 : alphaPart 412 21 = 7857452415815175406740918 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_22 : alphaPart 412 22 = 4976018769115537799000265 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_23 : alphaPart 412 23 = 5596216994007794228677977 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_24 : alphaPart 412 24 = 6851001251352324664555535 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_25 : alphaPart 412 25 = 5387192343782489343855066 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_26 : alphaPart 412 26 = 5019639739453457278049060 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_27 : alphaPart 412 27 = 4478021218401196939182484 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_28 : alphaPart 412 28 = 6456365143688613333636523 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_29 : alphaPart 412 29 = 6352285419393177766574813 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_30 : alphaPart 412 30 = 6024948402860536023639884 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_31 : alphaPart 412 31 = 5312628864961523710368383 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_32 : alphaPart 412 32 = 6389257828732970760501267 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_33 : alphaPart 412 33 = 7482201218303923141651126 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_34 : alphaPart 412 34 = 5731978893083249268443753 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_35 : alphaPart 412 35 = 7520852084150308329003415 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_36 : alphaPart 412 36 = 4932144343584978286709882 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_37 : alphaPart 412 37 = 8104275989057149781594438 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_38 : alphaPart 412 38 = 4980368933618215200607475 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_39 : alphaPart 412 39 = 5175694637401683130072695 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_40 : alphaPart 412 40 = 5543199231372648528705363 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_41 : alphaPart 412 41 = 5589026161559462287714327 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_42 : alphaPart 412 42 = 7987925867373994388490198 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_43 : alphaPart 412 43 = 4239753886943298337651918 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_44 : alphaPart 412 44 = 8092188684412392463818447 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_45 : alphaPart 412 45 = 5579764230339714412540349 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_46 : alphaPart 412 46 = 6205764341151660081847216 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_47 : alphaPart 412 47 = 4616078970756121329996129 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_48 : alphaPart 412 48 = 7465882334673814348970656 := by
  rw [alpha_special_eq_412]
  decide +kernel
theorem alpha_part_412_49 : alphaPart 412 49 = 5849766563665737169791218 := by
  rw [alpha_special_eq_412]
  decide +kernel

def alphaValues412 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4646859363657038780869516 else (if b < 2 then 5586634407924255498521310 else 6120190039983882439836804)) else (if b < 4 then 6631051504886983591038839 else (if b < 5 then 4193233574742945405017594 else 5454957485250290914913846))) else (if b < 9 then (if b < 7 then 5356358754474702334281246 else (if b < 8 then 4951470776507003588528252 else 5859252375967273671598938)) else (if b < 10 then 4974379648028500990698951 else (if b < 11 then 5359556223633975618103393 else 4706691562588365631960295)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5853851661980178934429319 else (if b < 14 then 5773347154975930325417515 else 2855323154039312292261881)) else (if b < 16 then 4343210594003185497504184 else (if b < 17 then 5735184328163406755993631 else 5437377703846907631632693))) else (if b < 21 then (if b < 19 then 5805522018932335920259440 else (if b < 20 then 4211787505369148478706914 else 5035742715290635875973092)) else (if b < 23 then (if b < 22 then 7857452415815175406740918 else 4976018769115537799000265) else (if b < 24 then 5596216994007794228677977 else 6851001251352324664555535))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5387192343782489343855066 else (if b < 27 then 5019639739453457278049060 else 4478021218401196939182484)) else (if b < 29 then 6456365143688613333636523 else (if b < 30 then 6352285419393177766574813 else 6024948402860536023639884))) else (if b < 34 then (if b < 32 then 5312628864961523710368383 else (if b < 33 then 6389257828732970760501267 else 7482201218303923141651126)) else (if b < 35 then 5731978893083249268443753 else (if b < 36 then 7520852084150308329003415 else 4932144343584978286709882)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8104275989057149781594438 else (if b < 39 then 4980368933618215200607475 else 5175694637401683130072695)) else (if b < 41 then 5543199231372648528705363 else (if b < 42 then 5589026161559462287714327 else 7987925867373994388490198))) else (if b < 46 then (if b < 44 then 4239753886943298337651918 else (if b < 45 then 8092188684412392463818447 else 5579764230339714412540349)) else (if b < 48 then (if b < 47 then 6205764341151660081847216 else 4616078970756121329996129) else (if b < 49 then 7465882334673814348970656 else 5849766563665737169791218))))))

theorem alpha_row_412 : alphaRow 412 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 412 380000000000000000000000000 alphaValues412
  · intro b
    fin_cases b
    · exact alpha_part_412_0
    · exact alpha_part_412_1
    · exact alpha_part_412_2
    · exact alpha_part_412_3
    · exact alpha_part_412_4
    · exact alpha_part_412_5
    · exact alpha_part_412_6
    · exact alpha_part_412_7
    · exact alpha_part_412_8
    · exact alpha_part_412_9
    · exact alpha_part_412_10
    · exact alpha_part_412_11
    · exact alpha_part_412_12
    · exact alpha_part_412_13
    · exact alpha_part_412_14
    · exact alpha_part_412_15
    · exact alpha_part_412_16
    · exact alpha_part_412_17
    · exact alpha_part_412_18
    · exact alpha_part_412_19
    · exact alpha_part_412_20
    · exact alpha_part_412_21
    · exact alpha_part_412_22
    · exact alpha_part_412_23
    · exact alpha_part_412_24
    · exact alpha_part_412_25
    · exact alpha_part_412_26
    · exact alpha_part_412_27
    · exact alpha_part_412_28
    · exact alpha_part_412_29
    · exact alpha_part_412_30
    · exact alpha_part_412_31
    · exact alpha_part_412_32
    · exact alpha_part_412_33
    · exact alpha_part_412_34
    · exact alpha_part_412_35
    · exact alpha_part_412_36
    · exact alpha_part_412_37
    · exact alpha_part_412_38
    · exact alpha_part_412_39
    · exact alpha_part_412_40
    · exact alpha_part_412_41
    · exact alpha_part_412_42
    · exact alpha_part_412_43
    · exact alpha_part_412_44
    · exact alpha_part_412_45
    · exact alpha_part_412_46
    · exact alpha_part_412_47
    · exact alpha_part_412_48
    · exact alpha_part_412_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
