module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized128 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1223133741075022824788056 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r492 col / rDen col % 65536) + 1236582089487600587757760 * (r988 col / rDen col % 65536))) + (1470400781997810578952936 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r502 col / rDen col % 65536) + 1182805576087110736519376 * (r998 col / rDen col % 65536))) + (1034613944298694070148256 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r512 col / rDen col % 65536) + 1187527487790640347265996 * (r1008 col / rDen col % 65536))) + (1221008514558566088087446 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r522 col / rDen col % 65536) + 1241382231413660699899391 * (r1018 col / rDen col % 65536))) + (1169906696313009079613476 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r532 col / rDen col % 65536) + 1158151298710009592108776 * (r1028 col / rDen col % 65536))) + (1002754738872034401947972 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r542 col / rDen col % 65536) + 1277335053733964998653513 * (r1038 col / rDen col % 65536))) + (1232981347440079102590237 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r552 col / rDen col % 65536) + 1272470307130968684430159 * (r1048 col / rDen col % 65536))) + (1178417536751211388364731 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r562 col / rDen col % 65536) + 1184195828236013845679776 * (r1058 col / rDen col % 65536))) + (1187572356902301084118192 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r572 col / rDen col % 65536) + 1169921620110812035589248 * (r1068 col / rDen col % 65536))) + (1246761506203882095486235 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r582 col / rDen col % 65536) + 1185647776450394420304103 * (r1078 col / rDen col % 65536))) + (1317487970831195714049076 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r592 col / rDen col % 65536) + 1185521760340585018542256 * (r1088 col / rDen col % 65536))) + (1225210240756662751809856 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r602 col / rDen col % 65536) + 1212007309685907990734656 * (r1098 col / rDen col % 65536))) + (1117853592636690471723635 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r612 col / rDen col % 65536) + 1492058647658364361011359 * (r1108 col / rDen col % 65536))) + (1223494730217878108056176 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r622 col / rDen col % 65536) + 1199166453752870415312176 * (r1118 col / rDen col % 65536))) + (1190276416826281395684104 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r632 col / rDen col % 65536) + 1211362219750924635809088 * (r1128 col / rDen col % 65536))) + (1414022776723576183008541 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r642 col / rDen col % 65536) + 1106021147734983440218612 * (r1138 col / rDen col % 65536))) + (1118880480891269034359229 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r652 col / rDen col % 65536) + 1090489881494184582506375 * (r1148 col / rDen col % 65536))) + (1191496317411959907355305 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r662 col / rDen col % 65536) + 1060243357692526914047978 * (r1158 col / rDen col % 65536))) + (1245809226824912098414335 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r672 col / rDen col % 65536) + 1012919287231146328552124 * (r1168 col / rDen col % 65536))) + (1234748967683187705186352 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r682 col / rDen col % 65536) + 1038852743038343189352472 * (r1178 col / rDen col % 65536))) + (1169597331800445414141525 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r692 col / rDen col % 65536) + 1207266999953885380199714 * (r1188 col / rDen col % 65536))) + (1211409230543174548497586 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r702 col / rDen col % 65536) + 1275721170504272858573806 * (r1198 col / rDen col % 65536))) + (1130650723201289012006834 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r712 col / rDen col % 65536) + 979858946353525739758611 * (r1208 col / rDen col % 65536))) + (1216602091385267557707514 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r722 col / rDen col % 65536) + 1169031129610027072245274 * (r1218 col / rDen col % 65536))) + (953128017389940513079375 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r732 col / rDen col % 65536) + 1494228735831337630045434 * (r1228 col / rDen col % 65536))) + (1300144423111685450114000 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r742 col / rDen col % 65536) + 1288182597322894455096439 * (r1238 col / rDen col % 65536))) + (1212539081726308609922812 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r752 col / rDen col % 65536) + 1210960213863431301189632 * (r1248 col / rDen col % 65536))) + (979801320571691428528834 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r762 col / rDen col % 65536) + 1180405058194165732581379 * (r1258 col / rDen col % 65536))) + (1364064243474900196414714 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r772 col / rDen col % 65536) + 1225171157156241656610190 * (r1268 col / rDen col % 65536))) + (1196120291498175914541011 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r782 col / rDen col % 65536) + 1209119553031167412021226 * (r1278 col / rDen col % 65536))) + (1231355649717711342218067 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r792 col / rDen col % 65536) + 1061822288223828146686820 * (r1288 col / rDen col % 65536))) + (1029722884020173534580953 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r802 col / rDen col % 65536) + 1294492391895430985289820 * (r1298 col / rDen col % 65536))) + (1207431144625395393761817 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r812 col / rDen col % 65536) + 1036269022780117941670371 * (r1308 col / rDen col % 65536))) + (1168770992792288021118480 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r822 col / rDen col % 65536) + 1148905020052028102926224 * (r1318 col / rDen col % 65536))) + (1208843647524836482009713 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r832 col / rDen col % 65536) + 1208382122863717300662703 * (r1328 col / rDen col % 65536))) + (1353762548910880130614504 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r842 col / rDen col % 65536) + 1185297087723633571135864 * (r1338 col / rDen col % 65536))) + (1300405088498782151620432 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r852 col / rDen col % 65536) + 1190584849102207176393200 * (r1348 col / rDen col % 65536))) + (1209886136892101509197520 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r862 col / rDen col % 65536) + 1289658122886432251303392 * (r1358 col / rDen col % 65536))) + (1211016375413203110892753 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r872 col / rDen col % 65536) + 1200423001796799614907046 * (r1368 col / rDen col % 65536))) + (1223390571984181342074130 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r882 col / rDen col % 65536) + 1262127581197663865993340 * (r1378 col / rDen col % 65536))) + (1224664226047767796433296 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r892 col / rDen col % 65536) + 1177551721761749897503313 * (r1388 col / rDen col % 65536))) + (1194197086044311616338202 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r902 col / rDen col % 65536) + 1180484800671995793890012 * (r1398 col / rDen col % 65536))) + (1193344457104584487221376 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r912 col / rDen col % 65536) + 1223747606220668039058112 * (r1408 col / rDen col % 65536))) + (1485916534258351138579101 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r922 col / rDen col % 65536) + 1268371154833031811849951 * (r1418 col / rDen col % 65536))) + (1180803817521384603724720 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r932 col / rDen col % 65536) + 1192286241949619394998704 * (r1428 col / rDen col % 65536))) + (1214357589495888155256064 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r942 col / rDen col % 65536) + 1201923229930478720025856 * (r1438 col / rDen col % 65536))) + (1199331214375987737442995 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r952 col / rDen col % 65536) + 1207416917165746685310486 * (r1448 col / rDen col % 65536))) + (1214535521782192531042082 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r962 col / rDen col % 65536) + 1205582627282595081577405 * (r1458 col / rDen col % 65536))) + (1144956608777726524056696 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r972 col / rDen col % 65536) + 1179225259059079900368636 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177140430715866452005005011 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_128 (col : Nat) : specialized128 col = jrNat 128 col := by
  rfl

def alphaSpecial128 (b : Nat) : Nat :=
  sumNat (fun j => (specialized128 (20*b+j) - if 128 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_128 (b : Nat) : alphaPart 128 b = alphaSpecial128 b := by
  unfold alphaPart alphaSpecial128
  simp only [specialized_correct_128]

theorem alpha_part_128_0 : alphaPart 128 0 = 4922470225643603638569799 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_1 : alphaPart 128 1 = 3995348129586582833284768 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_2 : alphaPart 128 2 = 5376774035533546527293578 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_3 : alphaPart 128 3 = 4888186584793438838605195 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_4 : alphaPart 128 4 = 4937173113123405289693480 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_5 : alphaPart 128 5 = 5992378565653450551095771 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_6 : alphaPart 128 6 = 5885363949951205983473435 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_7 : alphaPart 128 7 = 3762578635096653164814217 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_8 : alphaPart 128 8 = 4393241122060075250893883 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_9 : alphaPart 128 9 = 4575413032305760615527603 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_10 : alphaPart 128 10 = 5928262077881938047651675 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_11 : alphaPart 128 11 = 4933777801421828873239033 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_12 : alphaPart 128 12 = 5281747288132941941117366 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_13 : alphaPart 128 13 = 5038408566907674696474211 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_14 : alphaPart 128 14 = 6112055318604469702865440 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_15 : alphaPart 128 15 = 5106373668381875492201668 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_16 : alphaPart 128 16 = 6091539276537240910164566 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_17 : alphaPart 128 17 = 4409311480374690533135266 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_18 : alphaPart 128 18 = 4478771148672291396892766 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_19 : alphaPart 128 19 = 6296953125764742158338814 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_20 : alphaPart 128 20 = 6905621682743163740318843 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_21 : alphaPart 128 21 = 5036237940219421745638115 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_22 : alphaPart 128 22 = 4745235704339702828086781 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_23 : alphaPart 128 23 = 5261273963993013603833315 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_24 : alphaPart 128 24 = 4527940362682632659377980 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_25 : alphaPart 128 25 = 4066331189890134513004152 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_26 : alphaPart 128 26 = 5855918130485786371136263 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_27 : alphaPart 128 27 = 5542137126969421751364230 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_28 : alphaPart 128 28 = 6500909563887531961818192 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_29 : alphaPart 128 29 = 5521847611334922099871030 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_30 : alphaPart 128 30 = 4434899609161804940904716 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_31 : alphaPart 128 31 = 5201238494125291483893195 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_32 : alphaPart 128 32 = 5669721886638686557900766 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_33 : alphaPart 128 33 = 5408190391730406748729610 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_34 : alphaPart 128 34 = 4504760071774264057050867 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_35 : alphaPart 128 35 = 5604322840537206242329835 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_36 : alphaPart 128 36 = 6569031764809804761579474 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_37 : alphaPart 128 37 = 5864571172055314478639800 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_38 : alphaPart 128 38 = 4500327301523259745645287 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_39 : alphaPart 128 39 = 5046010912827427672863108 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_40 : alphaPart 128 40 = 5305919697713820636856254 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_41 : alphaPart 128 41 = 5689209156616673856009418 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_42 : alphaPart 128 42 = 5446495451189188469502188 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_43 : alphaPart 128 43 = 6777608398865181416610634 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_44 : alphaPart 128 44 = 5196866525984338892710213 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_45 : alphaPart 128 45 = 4792969238652733198460029 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_46 : alphaPart 128 46 = 4824201943120470965465395 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_47 : alphaPart 128 47 = 5770369920163399550681391 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_48 : alphaPart 128 48 = 5281209719793487091432214 := by
  rw [alpha_special_eq_128]
  decide +kernel
theorem alpha_part_128_49 : alphaPart 128 49 = 6010343381347547343708294 := by
  rw [alpha_special_eq_128]
  decide +kernel

def alphaValues128 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4922470225643603638569799 else (if b < 2 then 3995348129586582833284768 else 5376774035533546527293578)) else (if b < 4 then 4888186584793438838605195 else (if b < 5 then 4937173113123405289693480 else 5992378565653450551095771))) else (if b < 9 then (if b < 7 then 5885363949951205983473435 else (if b < 8 then 3762578635096653164814217 else 4393241122060075250893883)) else (if b < 10 then 4575413032305760615527603 else (if b < 11 then 5928262077881938047651675 else 4933777801421828873239033)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5281747288132941941117366 else (if b < 14 then 5038408566907674696474211 else 6112055318604469702865440)) else (if b < 16 then 5106373668381875492201668 else (if b < 17 then 6091539276537240910164566 else 4409311480374690533135266))) else (if b < 21 then (if b < 19 then 4478771148672291396892766 else (if b < 20 then 6296953125764742158338814 else 6905621682743163740318843)) else (if b < 23 then (if b < 22 then 5036237940219421745638115 else 4745235704339702828086781) else (if b < 24 then 5261273963993013603833315 else 4527940362682632659377980))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4066331189890134513004152 else (if b < 27 then 5855918130485786371136263 else 5542137126969421751364230)) else (if b < 29 then 6500909563887531961818192 else (if b < 30 then 5521847611334922099871030 else 4434899609161804940904716))) else (if b < 34 then (if b < 32 then 5201238494125291483893195 else (if b < 33 then 5669721886638686557900766 else 5408190391730406748729610)) else (if b < 35 then 4504760071774264057050867 else (if b < 36 then 5604322840537206242329835 else 6569031764809804761579474)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5864571172055314478639800 else (if b < 39 then 4500327301523259745645287 else 5046010912827427672863108)) else (if b < 41 then 5305919697713820636856254 else (if b < 42 then 5689209156616673856009418 else 5446495451189188469502188))) else (if b < 46 then (if b < 44 then 6777608398865181416610634 else (if b < 45 then 5196866525984338892710213 else 4792969238652733198460029)) else (if b < 48 then (if b < 47 then 4824201943120470965465395 else 5770369920163399550681391) else (if b < 49 then 5281209719793487091432214 else 6010343381347547343708294))))))

theorem alpha_row_128 : alphaRow 128 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 128 380000000000000000000000000 alphaValues128
  · intro b
    fin_cases b
    · exact alpha_part_128_0
    · exact alpha_part_128_1
    · exact alpha_part_128_2
    · exact alpha_part_128_3
    · exact alpha_part_128_4
    · exact alpha_part_128_5
    · exact alpha_part_128_6
    · exact alpha_part_128_7
    · exact alpha_part_128_8
    · exact alpha_part_128_9
    · exact alpha_part_128_10
    · exact alpha_part_128_11
    · exact alpha_part_128_12
    · exact alpha_part_128_13
    · exact alpha_part_128_14
    · exact alpha_part_128_15
    · exact alpha_part_128_16
    · exact alpha_part_128_17
    · exact alpha_part_128_18
    · exact alpha_part_128_19
    · exact alpha_part_128_20
    · exact alpha_part_128_21
    · exact alpha_part_128_22
    · exact alpha_part_128_23
    · exact alpha_part_128_24
    · exact alpha_part_128_25
    · exact alpha_part_128_26
    · exact alpha_part_128_27
    · exact alpha_part_128_28
    · exact alpha_part_128_29
    · exact alpha_part_128_30
    · exact alpha_part_128_31
    · exact alpha_part_128_32
    · exact alpha_part_128_33
    · exact alpha_part_128_34
    · exact alpha_part_128_35
    · exact alpha_part_128_36
    · exact alpha_part_128_37
    · exact alpha_part_128_38
    · exact alpha_part_128_39
    · exact alpha_part_128_40
    · exact alpha_part_128_41
    · exact alpha_part_128_42
    · exact alpha_part_128_43
    · exact alpha_part_128_44
    · exact alpha_part_128_45
    · exact alpha_part_128_46
    · exact alpha_part_128_47
    · exact alpha_part_128_48
    · exact alpha_part_128_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
