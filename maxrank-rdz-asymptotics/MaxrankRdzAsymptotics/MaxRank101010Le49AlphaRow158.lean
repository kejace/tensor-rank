module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized158 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1232776300626933250972216 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r988 col / rDen col % 65536))) + (970592630741316040118700 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r998 col / rDen col % 65536))) + (1099561524204150374444936 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1008 col / rDen col % 65536))) + (1195544438118000591544748 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1018 col / rDen col % 65536))) + (1224550955520433347236516 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1028 col / rDen col % 65536))) + (1099339376467865040716876 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1038 col / rDen col % 65536))) + (1189735985083079080792373 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1048 col / rDen col % 65536))) + (1132689053512461785427547 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1058 col / rDen col % 65536))) + (1155158726994345051929497 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1068 col / rDen col % 65536))) + (1202453321773664015168592 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1078 col / rDen col % 65536))) + (1401525135073975454589176 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1088 col / rDen col % 65536))) + (1161656780903543586644896 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1098 col / rDen col % 65536))) + (1202914009493139334344350 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1108 col / rDen col % 65536))) + (1232141905129468707817926 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1118 col / rDen col % 65536))) + (1204050064390775564865128 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1128 col / rDen col % 65536))) + (1168935926982036461214166 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1138 col / rDen col % 65536))) + (1192692231352075857495327 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1148 col / rDen col % 65536))) + (1205531157755062088592114 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1158 col / rDen col % 65536))) + (1201856932464182565036176 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1168 col / rDen col % 65536))) + (1212498511314315761448832 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1178 col / rDen col % 65536))) + (1513551637186979081996901 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1188 col / rDen col % 65536))) + (1209437380152544550447842 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1198 col / rDen col % 65536))) + (1318643132761778359683150 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1208 col / rDen col % 65536))) + (1206875660550538349465692 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1218 col / rDen col % 65536))) + (1225867003006808525710393 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1228 col / rDen col % 65536))) + (1261719180302362869394624 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1238 col / rDen col % 65536))) + (1320813844139986523835346 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1248 col / rDen col % 65536))) + (1095050880816701464496740 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1258 col / rDen col % 65536))) + (1364067174705179434950703 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1268 col / rDen col % 65536))) + (1115034100278074898418962 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1278 col / rDen col % 65536))) + (1206884812580601816831462 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1288 col / rDen col % 65536))) + (1132349760478473839457800 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1298 col / rDen col % 65536))) + (1212068732554662997119095 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1308 col / rDen col % 65536))) + (1187317680919385801794460 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1318 col / rDen col % 65536))) + (1196571824075952919002396 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1328 col / rDen col % 65536))) + (1520228967094613982704576 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1338 col / rDen col % 65536))) + (1031810079598076346047344 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1348 col / rDen col % 65536))) + (1208292711599931638571339 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1358 col / rDen col % 65536))) + (1263752027558475841236463 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1368 col / rDen col % 65536))) + (1176898082928404809158352 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1378 col / rDen col % 65536))) + (1166983442400945719688256 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1388 col / rDen col % 65536))) + (1238729856918634607408100 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1398 col / rDen col % 65536))) + (1206159696750600184606276 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1408 col / rDen col % 65536))) + (1307368619166503963649682 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1418 col / rDen col % 65536))) + (1208443104103621365763533 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1428 col / rDen col % 65536))) + (1068133499626103985814879 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1438 col / rDen col % 65536))) + (1422285127333343527846519 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1448 col / rDen col % 65536))) + (1117320108814406958195158 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1458 col / rDen col % 65536))) + (1253129916838226841272982 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178587282517609537559337485 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_158 (col : Nat) : specialized158 col = jrNat 158 col := by
  rfl

def alphaSpecial158 (b : Nat) : Nat :=
  sumNat (fun j => (specialized158 (20*b+j) - if 158 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_158 (b : Nat) : alphaPart 158 b = alphaSpecial158 b := by
  unfold alphaPart alphaSpecial158
  simp only [specialized_correct_158]

theorem alpha_part_158_0 : alphaPart 158 0 = 5960719384805731240418901 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_1 : alphaPart 158 1 = 3615350370791666007569415 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_2 : alphaPart 158 2 = 5735571122246982702952077 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_3 : alphaPart 158 3 = 4040511056539145320727475 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_4 : alphaPart 158 4 = 4463850462920422731579981 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_5 : alphaPart 158 5 = 4059172631382061078777701 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_6 : alphaPart 158 6 = 3486994595287508554846487 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_7 : alphaPart 158 7 = 4711529008643229892563409 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_8 : alphaPart 158 8 = 6116436636544488788477504 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_9 : alphaPart 158 9 = 5690495497424302360412580 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_10 : alphaPart 158 10 = 5592980681126977766711454 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_11 : alphaPart 158 11 = 4960654537106396009761792 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_12 : alphaPart 158 12 = 4668585397489162195022342 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_13 : alphaPart 158 13 = 4744277746327704199993686 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_14 : alphaPart 158 14 = 3908027015988750923322574 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_15 : alphaPart 158 15 = 4842907573141796865508264 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_16 : alphaPart 158 16 = 5411318453907358311227965 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_17 : alphaPart 158 17 = 4915437583755414077004994 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_18 : alphaPart 158 18 = 4384347859575827453366093 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_19 : alphaPart 158 19 = 4699938587940490459489093 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_20 : alphaPart 158 20 = 5527166407736404783944223 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_21 : alphaPart 158 21 = 4245407078439416116759715 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_22 : alphaPart 158 22 = 4449407779258201627276111 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_23 : alphaPart 158 23 = 4980238600225123150140731 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_24 : alphaPart 158 24 = 5521550673437022299957254 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_25 : alphaPart 158 25 = 5898430823878562254601898 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_26 : alphaPart 158 26 = 3753498405621355347964735 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_27 : alphaPart 158 27 = 4721297504081561062519836 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_28 : alphaPart 158 28 = 7340264880170899144332187 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_29 : alphaPart 158 29 = 5515339423959248913775354 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_30 : alphaPart 158 30 = 4691056582743516877705030 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_31 : alphaPart 158 31 = 5680346139476578196092521 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_32 : alphaPart 158 32 = 5596703356785107713726257 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_33 : alphaPart 158 33 = 4955134148537698242306510 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_34 : alphaPart 158 34 = 5416227929673397000886060 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_35 : alphaPart 158 35 = 5116792756702588888684381 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_36 : alphaPart 158 36 = 5425970082643030603330938 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_37 : alphaPart 158 37 = 4767334438691556449071913 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_38 : alphaPart 158 38 = 4808876890494375532323653 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_39 : alphaPart 158 39 = 6609272746713233516892851 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_40 : alphaPart 158 40 = 5836123717784165746042378 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_41 : alphaPart 158 41 = 4016482857376730377216141 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_42 : alphaPart 158 42 = 6147798597075088188730375 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_43 : alphaPart 158 43 = 5697872429883845918184144 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_44 : alphaPart 158 44 = 5547668737964822665566099 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_45 : alphaPart 158 45 = 5946808784053114163239794 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_46 : alphaPart 158 46 = 5260688149855893107385027 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_47 : alphaPart 158 47 = 5723134107068678971446338 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_48 : alphaPart 158 48 = 5399562538502666287466018 := by
  rw [alpha_special_eq_158]
  decide +kernel
theorem alpha_part_158_49 : alphaPart 158 49 = 7230054050842837357561977 := by
  rw [alpha_special_eq_158]
  decide +kernel

def alphaValues158 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5960719384805731240418901 else (if b < 2 then 3615350370791666007569415 else 5735571122246982702952077)) else (if b < 4 then 4040511056539145320727475 else (if b < 5 then 4463850462920422731579981 else 4059172631382061078777701))) else (if b < 9 then (if b < 7 then 3486994595287508554846487 else (if b < 8 then 4711529008643229892563409 else 6116436636544488788477504)) else (if b < 10 then 5690495497424302360412580 else (if b < 11 then 5592980681126977766711454 else 4960654537106396009761792)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4668585397489162195022342 else (if b < 14 then 4744277746327704199993686 else 3908027015988750923322574)) else (if b < 16 then 4842907573141796865508264 else (if b < 17 then 5411318453907358311227965 else 4915437583755414077004994))) else (if b < 21 then (if b < 19 then 4384347859575827453366093 else (if b < 20 then 4699938587940490459489093 else 5527166407736404783944223)) else (if b < 23 then (if b < 22 then 4245407078439416116759715 else 4449407779258201627276111) else (if b < 24 then 4980238600225123150140731 else 5521550673437022299957254))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5898430823878562254601898 else (if b < 27 then 3753498405621355347964735 else 4721297504081561062519836)) else (if b < 29 then 7340264880170899144332187 else (if b < 30 then 5515339423959248913775354 else 4691056582743516877705030))) else (if b < 34 then (if b < 32 then 5680346139476578196092521 else (if b < 33 then 5596703356785107713726257 else 4955134148537698242306510)) else (if b < 35 then 5416227929673397000886060 else (if b < 36 then 5116792756702588888684381 else 5425970082643030603330938)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4767334438691556449071913 else (if b < 39 then 4808876890494375532323653 else 6609272746713233516892851)) else (if b < 41 then 5836123717784165746042378 else (if b < 42 then 4016482857376730377216141 else 6147798597075088188730375))) else (if b < 46 then (if b < 44 then 5697872429883845918184144 else (if b < 45 then 5547668737964822665566099 else 5946808784053114163239794)) else (if b < 48 then (if b < 47 then 5260688149855893107385027 else 5723134107068678971446338) else (if b < 49 then 5399562538502666287466018 else 7230054050842837357561977))))))

theorem alpha_row_158 : alphaRow 158 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 158 380000000000000000000000000 alphaValues158
  · intro b
    fin_cases b
    · exact alpha_part_158_0
    · exact alpha_part_158_1
    · exact alpha_part_158_2
    · exact alpha_part_158_3
    · exact alpha_part_158_4
    · exact alpha_part_158_5
    · exact alpha_part_158_6
    · exact alpha_part_158_7
    · exact alpha_part_158_8
    · exact alpha_part_158_9
    · exact alpha_part_158_10
    · exact alpha_part_158_11
    · exact alpha_part_158_12
    · exact alpha_part_158_13
    · exact alpha_part_158_14
    · exact alpha_part_158_15
    · exact alpha_part_158_16
    · exact alpha_part_158_17
    · exact alpha_part_158_18
    · exact alpha_part_158_19
    · exact alpha_part_158_20
    · exact alpha_part_158_21
    · exact alpha_part_158_22
    · exact alpha_part_158_23
    · exact alpha_part_158_24
    · exact alpha_part_158_25
    · exact alpha_part_158_26
    · exact alpha_part_158_27
    · exact alpha_part_158_28
    · exact alpha_part_158_29
    · exact alpha_part_158_30
    · exact alpha_part_158_31
    · exact alpha_part_158_32
    · exact alpha_part_158_33
    · exact alpha_part_158_34
    · exact alpha_part_158_35
    · exact alpha_part_158_36
    · exact alpha_part_158_37
    · exact alpha_part_158_38
    · exact alpha_part_158_39
    · exact alpha_part_158_40
    · exact alpha_part_158_41
    · exact alpha_part_158_42
    · exact alpha_part_158_43
    · exact alpha_part_158_44
    · exact alpha_part_158_45
    · exact alpha_part_158_46
    · exact alpha_part_158_47
    · exact alpha_part_158_48
    · exact alpha_part_158_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
