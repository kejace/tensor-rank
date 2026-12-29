module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized129 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1224367835940353553285697 * (r1 col / rDen col % 65536) + 1364951833679887732664512 * (r492 col / rDen col % 65536) + 1236582089487600587757760 * (r989 col / rDen col % 65536))) + (1004914284894131061445976 * (r11 col / rDen col % 65536) + 1227651633616164336659576 * (r502 col / rDen col % 65536) + 1182805576087110736519376 * (r999 col / rDen col % 65536))) + (1244423801053391872555276 * (r21 col / rDen col % 65536) + 1204851508660946641871121 * (r512 col / rDen col % 65536) + 1187527487790640347265996 * (r1009 col / rDen col % 65536))) + (1260542382975682592738871 * (r31 col / rDen col % 65536) + 1439525419076105743796553 * (r522 col / rDen col % 65536) + 1241382231413660699899391 * (r1019 col / rDen col % 65536))) + (1179848425744157426474476 * (r41 col / rDen col % 65536) + 1294688512938321527007054 * (r532 col / rDen col % 65536) + 1158151298710009592108776 * (r1029 col / rDen col % 65536))) + (1020027113059483567923817 * (r51 col / rDen col % 65536) + 1138177542098444226647953 * (r542 col / rDen col % 65536) + 1277335053733964998653513 * (r1039 col / rDen col % 65536))) + (1189611246099432821175750 * (r61 col / rDen col % 65536) + 1192835500247554400556394 * (r552 col / rDen col % 65536) + 1272470307130968684430159 * (r1049 col / rDen col % 65536))) + (1191135174620924179794181 * (r71 col / rDen col % 65536) + 1242610037227180039226656 * (r562 col / rDen col % 65536) + 1184195828236013845679776 * (r1059 col / rDen col % 65536))) + (1173689792546780923759744 * (r81 col / rDen col % 65536) + 1459964183896859682702400 * (r572 col / rDen col % 65536) + 1169921620110812035589248 * (r1069 col / rDen col % 65536))) + (1216552113962521642688206 * (r91 col / rDen col % 65536) + 1180797630771710572831186 * (r582 col / rDen col % 65536) + 1185647776450394420304103 * (r1079 col / rDen col % 65536))) + (1192445864179853130911236 * (r101 col / rDen col % 65536) + 1211970806197326930581808 * (r592 col / rDen col % 65536) + 1185521760340585018542256 * (r1089 col / rDen col % 65536))) + (1219611714346715054833936 * (r111 col / rDen col % 65536) + 1212983646647353863867476 * (r602 col / rDen col % 65536) + 1212007309685907990734656 * (r1099 col / rDen col % 65536))) + (1105362717071411459187578 * (r121 col / rDen col % 65536) + 1062546603578697156068582 * (r612 col / rDen col % 65536) + 1492058647658364361011359 * (r1109 col / rDen col % 65536))) + (1205786365414460748339976 * (r131 col / rDen col % 65536) + 1219825737033955098949846 * (r622 col / rDen col % 65536) + 1199166453752870415312176 * (r1119 col / rDen col % 65536))) + (1055231895096720288806776 * (r141 col / rDen col % 65536) + 1207428976809226858893976 * (r632 col / rDen col % 65536) + 1211362219750924635809088 * (r1129 col / rDen col % 65536))) + (1190153694645242733128272 * (r151 col / rDen col % 65536) + 1224965398460834740886080 * (r642 col / rDen col % 65536) + 1106021147734983440218612 * (r1139 col / rDen col % 65536))) + (1326976086260296311289670 * (r161 col / rDen col % 65536) + 1000329041542347589981322 * (r652 col / rDen col % 65536) + 1090489881494184582506375 * (r1149 col / rDen col % 65536))) + (1173046967664861255630192 * (r171 col / rDen col % 65536) + 1277322999238955481289824 * (r662 col / rDen col % 65536) + 1060243357692526914047978 * (r1159 col / rDen col % 65536))) + (1220514913914508630596511 * (r181 col / rDen col % 65536) + 1202418439975342447361956 * (r672 col / rDen col % 65536) + 1012919287231146328552124 * (r1169 col / rDen col % 65536))) + (996235660540687218973024 * (r191 col / rDen col % 65536) + 1456110107353219291496464 * (r682 col / rDen col % 65536) + 1038852743038343189352472 * (r1179 col / rDen col % 65536))) + (1214152349743230924010879 * (r201 col / rDen col % 65536) + 1207526136944042750112910 * (r692 col / rDen col % 65536) + 1207266999953885380199714 * (r1189 col / rDen col % 65536))) + (1279291251818455040311366 * (r211 col / rDen col % 65536) + 1248092776699425784328373 * (r702 col / rDen col % 65536) + 1275721170504272858573806 * (r1199 col / rDen col % 65536))) + (1384823896298294404572358 * (r221 col / rDen col % 65536) + 972128633568843775760146 * (r712 col / rDen col % 65536) + 979858946353525739758611 * (r1209 col / rDen col % 65536))) + (963212183785819196377340 * (r231 col / rDen col % 65536) + 1237082172354513225348454 * (r722 col / rDen col % 65536) + 1169031129610027072245274 * (r1219 col / rDen col % 65536))) + (1433223115429345048698415 * (r241 col / rDen col % 65536) + 1440022264173465568028758 * (r732 col / rDen col % 65536) + 1494228735831337630045434 * (r1229 col / rDen col % 65536))) + (1226651990032290460954850 * (r251 col / rDen col % 65536) + 1225881736490687082688078 * (r742 col / rDen col % 65536) + 1288182597322894455096439 * (r1239 col / rDen col % 65536))) + (1213112863892443921179604 * (r261 col / rDen col % 65536) + 1251559264895516938200064 * (r752 col / rDen col % 65536) + 1210960213863431301189632 * (r1249 col / rDen col % 65536))) + (1467217213406447722866445 * (r271 col / rDen col % 65536) + 1189477087717306139526039 * (r762 col / rDen col % 65536) + 1180405058194165732581379 * (r1259 col / rDen col % 65536))) + (1136658112003644900950074 * (r281 col / rDen col % 65536) + 1205093695110291025164283 * (r772 col / rDen col % 65536) + 1225171157156241656610190 * (r1269 col / rDen col % 65536))) + (1206816563483074846128166 * (r291 col / rDen col % 65536) + 1208285439141672292403356 * (r782 col / rDen col % 65536) + 1209119553031167412021226 * (r1279 col / rDen col % 65536))) + (1035252486949600383857465 * (r301 col / rDen col % 65536) + 1530799739260228421262500 * (r792 col / rDen col % 65536) + 1061822288223828146686820 * (r1289 col / rDen col % 65536))) + (1050024378080393521067252 * (r311 col / rDen col % 65536) + 1107359589672786137557552 * (r802 col / rDen col % 65536) + 1294492391895430985289820 * (r1299 col / rDen col % 65536))) + (1140233398356911198991994 * (r321 col / rDen col % 65536) + 1327838634401718921080686 * (r812 col / rDen col % 65536) + 1036269022780117941670371 * (r1309 col / rDen col % 65536))) + (1130801485051899546073128 * (r331 col / rDen col % 65536) + 1407509212578479560050410 * (r822 col / rDen col % 65536) + 1148905020052028102926224 * (r1319 col / rDen col % 65536))) + (1209651208859045633264377 * (r341 col / rDen col % 65536) + 1097411457431456075223679 * (r832 col / rDen col % 65536) + 1208382122863717300662703 * (r1329 col / rDen col % 65536))) + (1089686546943578807062972 * (r351 col / rDen col % 65536) + 1249537786705781198062024 * (r842 col / rDen col % 65536) + 1185297087723633571135864 * (r1339 col / rDen col % 65536))) + (1133595780553583684726528 * (r361 col / rDen col % 65536) + 1225052701417066343246864 * (r852 col / rDen col % 65536) + 1190584849102207176393200 * (r1349 col / rDen col % 65536))) + (1203634850527380557965792 * (r371 col / rDen col % 65536) + 1206132815745944109316900 * (r862 col / rDen col % 65536) + 1289658122886432251303392 * (r1359 col / rDen col % 65536))) + (1218044775855069116970214 * (r381 col / rDen col % 65536) + 910585330508481155648836 * (r872 col / rDen col % 65536) + 1200423001796799614907046 * (r1369 col / rDen col % 65536))) + (1269420299239463983004408 * (r391 col / rDen col % 65536) + 1425036937942824982654344 * (r882 col / rDen col % 65536) + 1262127581197663865993340 * (r1379 col / rDen col % 65536))) + (1203469895305433152854490 * (r401 col / rDen col % 65536) + 1219815208893056421863434 * (r892 col / rDen col % 65536) + 1177551721761749897503313 * (r1389 col / rDen col % 65536))) + (1127658414806924408163038 * (r411 col / rDen col % 65536) + 1267461006089672383604498 * (r902 col / rDen col % 65536) + 1180484800671995793890012 * (r1399 col / rDen col % 65536))) + (1223868359278191117194176 * (r421 col / rDen col % 65536) + 1211067679979586256887301 * (r912 col / rDen col % 65536) + 1223747606220668039058112 * (r1409 col / rDen col % 65536))) + (1153534689149364441738001 * (r431 col / rDen col % 65536) + 1194924548217333977702503 * (r922 col / rDen col % 65536) + 1268371154833031811849951 * (r1419 col / rDen col % 65536))) + (1190899733485322265909760 * (r441 col / rDen col % 65536) + 1265948439791196158384864 * (r932 col / rDen col % 65536) + 1192286241949619394998704 * (r1429 col / rDen col % 65536))) + (1213508771305652624937472 * (r451 col / rDen col % 65536) + 1120540115915127192567306 * (r942 col / rDen col % 65536) + 1201923229930478720025856 * (r1439 col / rDen col % 65536))) + (1210672720567932950160248 * (r461 col / rDen col % 65536) + 1204443272289113136559056 * (r952 col / rDen col % 65536) + 1207416917165746685310486 * (r1449 col / rDen col % 65536))) + (1205633533650979121961351 * (r471 col / rDen col % 65536) + 1244154581115014514191851 * (r962 col / rDen col % 65536) + 1205582627282595081577405 * (r1459 col / rDen col % 65536))) + (1212256382868892930720636 * (r481 col / rDen col % 65536) + 1203656892997490380362265 * (r972 col / rDen col % 65536) + 1179225259059079900368636 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 177223024704607625001508191 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_129 (col : Nat) : specialized129 col = jrNat 129 col := by
  rfl

def alphaSpecial129 (b : Nat) : Nat :=
  sumNat (fun j => (specialized129 (20*b+j) - if 129 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_129 (b : Nat) : alphaPart 129 b = alphaSpecial129 b := by
  unfold alphaPart alphaSpecial129
  simp only [specialized_correct_129]

theorem alpha_part_129_0 : alphaPart 129 0 = 5102979372067845457125003 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_1 : alphaPart 129 1 = 6754270303911196316654128 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_2 : alphaPart 129 2 = 6192838386291359308361195 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_3 : alphaPart 129 3 = 4906641606578753815885464 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_4 : alphaPart 129 4 = 4134776624525370505054225 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_5 : alphaPart 129 5 = 5928100324725431992127995 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_6 : alphaPart 129 6 = 4588182309065298091054776 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_7 : alphaPart 129 7 = 4342599539827918678125047 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_8 : alphaPart 129 8 = 4927817292890562573562706 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_9 : alphaPart 129 9 = 4799192949536707802025118 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_10 : alphaPart 129 10 = 6924571023085285361733304 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_11 : alphaPart 129 11 = 7877149735267818369110440 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_12 : alphaPart 129 12 = 7390365729432362938606314 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_13 : alphaPart 129 13 = 6444131484226456914102971 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_14 : alphaPart 129 14 = 8020770647161390013283127 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_15 : alphaPart 129 15 = 7138390092180751680581722 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_16 : alphaPart 129 16 = 4734720937583679306598600 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_17 : alphaPart 129 17 = 8569008424203959890086112 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_18 : alphaPart 129 18 = 8842030135946577342875042 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_19 : alphaPart 129 19 = 7263912837829975063909651 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_20 : alphaPart 129 20 = 6675692898905309664422547 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_21 : alphaPart 129 21 = 5950931696830933895027420 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_22 : alphaPart 129 22 = 6316291981620429432550849 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_23 : alphaPart 129 23 = 5426823762768740153449151 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_24 : alphaPart 129 24 = 3979495865157479508469597 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_25 : alphaPart 129 25 = 6280222448703006421580824 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_26 : alphaPart 129 26 = 6671699693133266529364769 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_27 : alphaPart 129 27 = 4458742276268201125295426 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_28 : alphaPart 129 28 = 6447171571414445285563873 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_29 : alphaPart 129 29 = 6530193958687103263555911 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_30 : alphaPart 129 30 = 6048547808237174084522223 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_31 : alphaPart 129 31 = 6944839181382695055629833 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_32 : alphaPart 129 32 = 7870536453073673844711888 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_33 : alphaPart 129 33 = 5429750038275699643860478 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_34 : alphaPart 129 34 = 5828218329448718410350114 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_35 : alphaPart 129 35 = 5935976990874806449671611 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_36 : alphaPart 129 36 = 4810384988999642707342988 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_37 : alphaPart 129 37 = 6227551358392871082163348 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_38 : alphaPart 129 38 = 5697729741506072318060679 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_39 : alphaPart 129 39 = 5232601309366296727236772 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_40 : alphaPart 129 40 = 6005934383074828758665539 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_41 : alphaPart 129 41 = 6890377059704793782531341 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_42 : alphaPart 129 42 = 7052322201501477038293028 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_43 : alphaPart 129 43 = 5367060201854582101109051 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_44 : alphaPart 129 44 = 3149836538303119988969159 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_45 : alphaPart 129 45 = 5807513718566180214304756 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_46 : alphaPart 129 46 = 6062814253162832308470588 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_47 : alphaPart 129 47 = 5034004227699763253035616 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_48 : alphaPart 129 48 = 6446324625449727740165021 := by
  rw [alpha_special_eq_129]
  decide +kernel
theorem alpha_part_129_49 : alphaPart 129 49 = 7195325228806081637943070 := by
  rw [alpha_special_eq_129]
  decide +kernel

def alphaValues129 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5102979372067845457125003 else (if b < 2 then 6754270303911196316654128 else 6192838386291359308361195)) else (if b < 4 then 4906641606578753815885464 else (if b < 5 then 4134776624525370505054225 else 5928100324725431992127995))) else (if b < 9 then (if b < 7 then 4588182309065298091054776 else (if b < 8 then 4342599539827918678125047 else 4927817292890562573562706)) else (if b < 10 then 4799192949536707802025118 else (if b < 11 then 6924571023085285361733304 else 7877149735267818369110440)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7390365729432362938606314 else (if b < 14 then 6444131484226456914102971 else 8020770647161390013283127)) else (if b < 16 then 7138390092180751680581722 else (if b < 17 then 4734720937583679306598600 else 8569008424203959890086112))) else (if b < 21 then (if b < 19 then 8842030135946577342875042 else (if b < 20 then 7263912837829975063909651 else 6675692898905309664422547)) else (if b < 23 then (if b < 22 then 5950931696830933895027420 else 6316291981620429432550849) else (if b < 24 then 5426823762768740153449151 else 3979495865157479508469597))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6280222448703006421580824 else (if b < 27 then 6671699693133266529364769 else 4458742276268201125295426)) else (if b < 29 then 6447171571414445285563873 else (if b < 30 then 6530193958687103263555911 else 6048547808237174084522223))) else (if b < 34 then (if b < 32 then 6944839181382695055629833 else (if b < 33 then 7870536453073673844711888 else 5429750038275699643860478)) else (if b < 35 then 5828218329448718410350114 else (if b < 36 then 5935976990874806449671611 else 4810384988999642707342988)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6227551358392871082163348 else (if b < 39 then 5697729741506072318060679 else 5232601309366296727236772)) else (if b < 41 then 6005934383074828758665539 else (if b < 42 then 6890377059704793782531341 else 7052322201501477038293028))) else (if b < 46 then (if b < 44 then 5367060201854582101109051 else (if b < 45 then 3149836538303119988969159 else 5807513718566180214304756)) else (if b < 48 then (if b < 47 then 6062814253162832308470588 else 5034004227699763253035616) else (if b < 49 then 6446324625449727740165021 else 7195325228806081637943070))))))

theorem alpha_row_129 : alphaRow 129 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 129 380000000000000000000000000 alphaValues129
  · intro b
    fin_cases b
    · exact alpha_part_129_0
    · exact alpha_part_129_1
    · exact alpha_part_129_2
    · exact alpha_part_129_3
    · exact alpha_part_129_4
    · exact alpha_part_129_5
    · exact alpha_part_129_6
    · exact alpha_part_129_7
    · exact alpha_part_129_8
    · exact alpha_part_129_9
    · exact alpha_part_129_10
    · exact alpha_part_129_11
    · exact alpha_part_129_12
    · exact alpha_part_129_13
    · exact alpha_part_129_14
    · exact alpha_part_129_15
    · exact alpha_part_129_16
    · exact alpha_part_129_17
    · exact alpha_part_129_18
    · exact alpha_part_129_19
    · exact alpha_part_129_20
    · exact alpha_part_129_21
    · exact alpha_part_129_22
    · exact alpha_part_129_23
    · exact alpha_part_129_24
    · exact alpha_part_129_25
    · exact alpha_part_129_26
    · exact alpha_part_129_27
    · exact alpha_part_129_28
    · exact alpha_part_129_29
    · exact alpha_part_129_30
    · exact alpha_part_129_31
    · exact alpha_part_129_32
    · exact alpha_part_129_33
    · exact alpha_part_129_34
    · exact alpha_part_129_35
    · exact alpha_part_129_36
    · exact alpha_part_129_37
    · exact alpha_part_129_38
    · exact alpha_part_129_39
    · exact alpha_part_129_40
    · exact alpha_part_129_41
    · exact alpha_part_129_42
    · exact alpha_part_129_43
    · exact alpha_part_129_44
    · exact alpha_part_129_45
    · exact alpha_part_129_46
    · exact alpha_part_129_47
    · exact alpha_part_129_48
    · exact alpha_part_129_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
