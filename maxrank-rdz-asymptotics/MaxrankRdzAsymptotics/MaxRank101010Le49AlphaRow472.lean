module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized472 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1174348454216936302213213 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r497 col / rDen col % 65536) + 1179696573121741015499221 * (r982 col / rDen col % 65536))) + (1281267767392807099265441 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r507 col / rDen col % 65536) + 1135370118568407020675737 * (r992 col / rDen col % 65536))) + (1316180028279258905063245 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r517 col / rDen col % 65536) + 1309532398224711627604504 * (r1002 col / rDen col % 65536))) + (1236135274749333808439682 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r527 col / rDen col % 65536) + 1087026273410522694756051 * (r1012 col / rDen col % 65536))) + (1364093523281107974997912 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r537 col / rDen col % 65536) + 1163627072057811657367364 * (r1022 col / rDen col % 65536))) + (1280012215325772739523652 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r547 col / rDen col % 65536) + 1251721668716847489500953 * (r1032 col / rDen col % 65536))) + (1187190637745190624804524 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r557 col / rDen col % 65536) + 1233371123092172022592792 * (r1042 col / rDen col % 65536))) + (1221463002099805423863808 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r567 col / rDen col % 65536) + 1208532939191364507363040 * (r1052 col / rDen col % 65536))) + (1248209052107892998640164 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r577 col / rDen col % 65536) + 1226716524927910612983090 * (r1062 col / rDen col % 65536))) + (1059214482495453207488334 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r587 col / rDen col % 65536) + 1072370615555159265902500 * (r1072 col / rDen col % 65536))) + (1244081477729667515599336 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r597 col / rDen col % 65536) + 1256484759547324964877896 * (r1082 col / rDen col % 65536))) + (1145168508869222349742876 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r607 col / rDen col % 65536) + 1178092618062696174813776 * (r1092 col / rDen col % 65536))) + (1436204350515750457654865 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r617 col / rDen col % 65536) + 1494371694754054696425435 * (r1102 col / rDen col % 65536))) + (1230614962955216021811300 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r627 col / rDen col % 65536) + 1277436853730184938093875 * (r1112 col / rDen col % 65536))) + (1390677573001987108924380 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r637 col / rDen col % 65536) + 1326929526528740735077426 * (r1122 col / rDen col % 65536))) + (1183616798432687502977804 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r647 col / rDen col % 65536) + 1154327679228510132253800 * (r1132 col / rDen col % 65536))) + (1264521094986701896345279 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r657 col / rDen col % 65536) + 1181456244046784630888524 * (r1142 col / rDen col % 65536))) + (1399660864273697439656560 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r667 col / rDen col % 65536) + 966163132224549094245016 * (r1152 col / rDen col % 65536))) + (1274171106751601467710921 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r677 col / rDen col % 65536) + 1228994896983980602455796 * (r1162 col / rDen col % 65536))) + (1256422727149698792003116 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r687 col / rDen col % 65536) + 1334215332250498845927276 * (r1172 col / rDen col % 65536))) + (1109949875106498896240830 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r697 col / rDen col % 65536) + 1224542314683817528733008 * (r1182 col / rDen col % 65536))) + (1212259666327196571911877 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r707 col / rDen col % 65536) + 1177571430674285753500494 * (r1192 col / rDen col % 65536))) + (1155949113708014126382466 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r717 col / rDen col % 65536) + 1192667172531359981220358 * (r1202 col / rDen col % 65536))) + (1353578934971291702421866 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r727 col / rDen col % 65536) + 1125383821972194183266321 * (r1212 col / rDen col % 65536))) + (1350210430244475994525699 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r737 col / rDen col % 65536) + 1267637506980300693283225 * (r1222 col / rDen col % 65536))) + (1203359608103315652225193 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r747 col / rDen col % 65536) + 1209837337065820727262373 * (r1232 col / rDen col % 65536))) + (1250822419545901543656181 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r757 col / rDen col % 65536) + 1180937328781682471061136 * (r1242 col / rDen col % 65536))) + (1166064666860485935407258 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r767 col / rDen col % 65536) + 1131312862099090696298642 * (r1252 col / rDen col % 65536))) + (1235987026696063213788217 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r777 col / rDen col % 65536) + 1252811630770928802077296 * (r1262 col / rDen col % 65536))) + (1377336613291099071526015 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r787 col / rDen col % 65536) + 1203986816890457182688062 * (r1272 col / rDen col % 65536))) + (1304787229895583277750816 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r797 col / rDen col % 65536) + 1367453167364062585732952 * (r1282 col / rDen col % 65536))) + (1306926308444360104800608 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r807 col / rDen col % 65536) + 1287117789251157513316992 * (r1292 col / rDen col % 65536))) + (1255834706664061922333485 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r817 col / rDen col % 65536) + 1189196094097354647257786 * (r1302 col / rDen col % 65536))) + (1313164399448667273801376 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r827 col / rDen col % 65536) + 1043118719098601043260416 * (r1312 col / rDen col % 65536))) + (1122996658435970937288800 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r837 col / rDen col % 65536) + 1194406737249049065886624 * (r1322 col / rDen col % 65536))) + (1259542214143886189357016 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r847 col / rDen col % 65536) + 1240501057740313519591292 * (r1332 col / rDen col % 65536))) + (1263936596051091761578734 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r857 col / rDen col % 65536) + 1263348605614058749701245 * (r1342 col / rDen col % 65536))) + (1121981654463012334342250 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r867 col / rDen col % 65536) + 1167709188711010410273394 * (r1352 col / rDen col % 65536))) + (1200874211563086242397926 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r877 col / rDen col % 65536) + 1323976259122809245395166 * (r1362 col / rDen col % 65536))) + (1218049573523483437640698 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r887 col / rDen col % 65536) + 1299100497203221718825632 * (r1372 col / rDen col % 65536))) + (1155328629302044160645989 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r897 col / rDen col % 65536) + 1166177656203481721600218 * (r1382 col / rDen col % 65536))) + (1171158672287877343607344 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r907 col / rDen col % 65536) + 1223654793190321181190244 * (r1392 col / rDen col % 65536))) + (1228029811777532789588793 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r917 col / rDen col % 65536) + 1179697102206236425079810 * (r1402 col / rDen col % 65536))) + (1189084207910512767785356 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r927 col / rDen col % 65536) + 1288273876865069235276001 * (r1412 col / rDen col % 65536))) + (1399903019956696184909416 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r937 col / rDen col % 65536) + 1157204647792252704153916 * (r1422 col / rDen col % 65536))) + (1119386369761701166423281 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r947 col / rDen col % 65536) + 1084799812158740623474029 * (r1432 col / rDen col % 65536))) + (1081365709554954294146176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r957 col / rDen col % 65536) + 1299600359195282453512606 * (r1442 col / rDen col % 65536))) + (1203600665951879042067872 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r967 col / rDen col % 65536) + 1165471842260021463424064 * (r1452 col / rDen col % 65536))) + (1251081511662992438305027 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r977 col / rDen col % 65536) + 1138091517220357687941328 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 180285218588530937922568148 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_472 (col : Nat) : specialized472 col = jrNat 472 col := by
  rfl

def alphaSpecial472 (b : Nat) : Nat :=
  sumNat (fun j => (specialized472 (20*b+j) - if 472 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_472 (b : Nat) : alphaPart 472 b = alphaSpecial472 b := by
  unfold alphaPart alphaSpecial472
  simp only [specialized_correct_472]

theorem alpha_part_472_0 : alphaPart 472 0 = 5305918609089912882260952 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_1 : alphaPart 472 1 = 4012266240606316932946056 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_2 : alphaPart 472 2 = 5080792080662813678742402 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_3 : alphaPart 472 3 = 4188329951797148959543172 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_4 : alphaPart 472 4 = 5010718898457801663361160 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_5 : alphaPart 472 5 = 6743018613553627888913928 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_6 : alphaPart 472 6 = 6036293238945978402440165 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_7 : alphaPart 472 7 = 4657549111714219387287357 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_8 : alphaPart 472 8 = 3286858360165628197023792 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_9 : alphaPart 472 9 = 4310479362867413490058021 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_10 : alphaPart 472 10 = 4315873200251685614042955 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_11 : alphaPart 472 11 = 5015956155306014071782919 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_12 : alphaPart 472 12 = 4771642850007385344162580 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_13 : alphaPart 472 13 = 4927812013190249286212257 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_14 : alphaPart 472 14 = 3799444979546213859275943 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_15 : alphaPart 472 15 = 6052479207967579680072201 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_16 : alphaPart 472 16 = 5858451606801971653278076 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_17 : alphaPart 472 17 = 5509351069695560344436936 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_18 : alphaPart 472 18 = 4449582728502075665277538 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_19 : alphaPart 472 19 = 5308337431068084329253928 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_20 : alphaPart 472 20 = 6075347689568951832141153 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_21 : alphaPart 472 21 = 4559222749954677847638043 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_22 : alphaPart 472 22 = 4515084774708553242268224 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_23 : alphaPart 472 23 = 5246082968699162674992174 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_24 : alphaPart 472 24 = 4511655431880835311156012 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_25 : alphaPart 472 25 = 4196634511021506945675959 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_26 : alphaPart 472 26 = 5014671864982280293407383 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_27 : alphaPart 472 27 = 4495754224128071347377908 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_28 : alphaPart 472 28 = 6260793851136166486858630 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_29 : alphaPart 472 29 = 2712251099715791217554143 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_30 : alphaPart 472 30 = 5471181746572096827736769 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_31 : alphaPart 472 31 = 5160031749776186001761787 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_32 : alphaPart 472 32 = 5598238057070933127468678 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_33 : alphaPart 472 33 = 3608003591747835027502114 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_34 : alphaPart 472 34 = 7256719917422766188876647 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_35 : alphaPart 472 35 = 4608771144941377315286379 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_36 : alphaPart 472 36 = 4827757242985133452609325 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_37 : alphaPart 472 37 = 5364981393613657747603995 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_38 : alphaPart 472 38 = 4716384929897473342075275 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_39 : alphaPart 472 39 = 4182353187795023328685886 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_40 : alphaPart 472 40 = 4913548999767068260009118 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_41 : alphaPart 472 41 = 4756052724628843622297359 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_42 : alphaPart 472 42 = 5396593962394977911727913 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_43 : alphaPart 472 43 = 6577415472584500144623287 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_44 : alphaPart 472 44 = 5826263306823226002495830 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_45 : alphaPart 472 45 = 4397576452789251611289175 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_46 : alphaPart 472 46 = 3951994773093015777009218 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_47 : alphaPart 472 47 = 5513371342003177762347636 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_48 : alphaPart 472 48 = 5564004058136874389383202 := by
  rw [alpha_special_eq_472]
  decide +kernel
theorem alpha_part_472_49 : alphaPart 472 49 = 5816583090063616148322009 := by
  rw [alpha_special_eq_472]
  decide +kernel

def alphaValues472 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5305918609089912882260952 else (if b < 2 then 4012266240606316932946056 else 5080792080662813678742402)) else (if b < 4 then 4188329951797148959543172 else (if b < 5 then 5010718898457801663361160 else 6743018613553627888913928))) else (if b < 9 then (if b < 7 then 6036293238945978402440165 else (if b < 8 then 4657549111714219387287357 else 3286858360165628197023792)) else (if b < 10 then 4310479362867413490058021 else (if b < 11 then 4315873200251685614042955 else 5015956155306014071782919)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4771642850007385344162580 else (if b < 14 then 4927812013190249286212257 else 3799444979546213859275943)) else (if b < 16 then 6052479207967579680072201 else (if b < 17 then 5858451606801971653278076 else 5509351069695560344436936))) else (if b < 21 then (if b < 19 then 4449582728502075665277538 else (if b < 20 then 5308337431068084329253928 else 6075347689568951832141153)) else (if b < 23 then (if b < 22 then 4559222749954677847638043 else 4515084774708553242268224) else (if b < 24 then 5246082968699162674992174 else 4511655431880835311156012))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4196634511021506945675959 else (if b < 27 then 5014671864982280293407383 else 4495754224128071347377908)) else (if b < 29 then 6260793851136166486858630 else (if b < 30 then 2712251099715791217554143 else 5471181746572096827736769))) else (if b < 34 then (if b < 32 then 5160031749776186001761787 else (if b < 33 then 5598238057070933127468678 else 3608003591747835027502114)) else (if b < 35 then 7256719917422766188876647 else (if b < 36 then 4608771144941377315286379 else 4827757242985133452609325)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5364981393613657747603995 else (if b < 39 then 4716384929897473342075275 else 4182353187795023328685886)) else (if b < 41 then 4913548999767068260009118 else (if b < 42 then 4756052724628843622297359 else 5396593962394977911727913))) else (if b < 46 then (if b < 44 then 6577415472584500144623287 else (if b < 45 then 5826263306823226002495830 else 4397576452789251611289175)) else (if b < 48 then (if b < 47 then 3951994773093015777009218 else 5513371342003177762347636) else (if b < 49 then 5564004058136874389383202 else 5816583090063616148322009))))))

theorem alpha_row_472 : alphaRow 472 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 472 380000000000000000000000000 alphaValues472
  · intro b
    fin_cases b
    · exact alpha_part_472_0
    · exact alpha_part_472_1
    · exact alpha_part_472_2
    · exact alpha_part_472_3
    · exact alpha_part_472_4
    · exact alpha_part_472_5
    · exact alpha_part_472_6
    · exact alpha_part_472_7
    · exact alpha_part_472_8
    · exact alpha_part_472_9
    · exact alpha_part_472_10
    · exact alpha_part_472_11
    · exact alpha_part_472_12
    · exact alpha_part_472_13
    · exact alpha_part_472_14
    · exact alpha_part_472_15
    · exact alpha_part_472_16
    · exact alpha_part_472_17
    · exact alpha_part_472_18
    · exact alpha_part_472_19
    · exact alpha_part_472_20
    · exact alpha_part_472_21
    · exact alpha_part_472_22
    · exact alpha_part_472_23
    · exact alpha_part_472_24
    · exact alpha_part_472_25
    · exact alpha_part_472_26
    · exact alpha_part_472_27
    · exact alpha_part_472_28
    · exact alpha_part_472_29
    · exact alpha_part_472_30
    · exact alpha_part_472_31
    · exact alpha_part_472_32
    · exact alpha_part_472_33
    · exact alpha_part_472_34
    · exact alpha_part_472_35
    · exact alpha_part_472_36
    · exact alpha_part_472_37
    · exact alpha_part_472_38
    · exact alpha_part_472_39
    · exact alpha_part_472_40
    · exact alpha_part_472_41
    · exact alpha_part_472_42
    · exact alpha_part_472_43
    · exact alpha_part_472_44
    · exact alpha_part_472_45
    · exact alpha_part_472_46
    · exact alpha_part_472_47
    · exact alpha_part_472_48
    · exact alpha_part_472_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
