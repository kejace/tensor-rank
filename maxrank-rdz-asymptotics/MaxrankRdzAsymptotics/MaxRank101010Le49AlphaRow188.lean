module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized188 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1266340717295218290184456 * (r1 col / rDen col % 65536) + 1352482548662024424096256 * (r498 col / rDen col % 65536) + 1320686143558552394697280 * (r988 col / rDen col % 65536))) + (1278331236386133036162430 * (r11 col / rDen col % 65536) + 1184925551598636949997256 * (r508 col / rDen col % 65536) + 1201992511845207340784956 * (r998 col / rDen col % 65536))) + (1077172597022768205732048 * (r21 col / rDen col % 65536) + 1228932613076443908219192 * (r518 col / rDen col % 65536) + 1192751940635984683797014 * (r1008 col / rDen col % 65536))) + (1297852619159269952011836 * (r31 col / rDen col % 65536) + 1262905868518648203496298 * (r528 col / rDen col % 65536) + 1447800080645203775276646 * (r1018 col / rDen col % 65536))) + (1191430689623046064450436 * (r41 col / rDen col % 65536) + 1324011274672362347832794 * (r538 col / rDen col % 65536) + 1186159884136786424880296 * (r1028 col / rDen col % 65536))) + (1259002921529186330456212 * (r51 col / rDen col % 65536) + 1131708515683907583413988 * (r548 col / rDen col % 65536) + 1192309831685808920615293 * (r1038 col / rDen col % 65536))) + (1220178432845514544539161 * (r61 col / rDen col % 65536) + 1228965668019799005699403 * (r558 col / rDen col % 65536) + 1238650444497717485948131 * (r1048 col / rDen col % 65536))) + (1249571843551437615759664 * (r71 col / rDen col % 65536) + 1266689191281043845919456 * (r568 col / rDen col % 65536) + 1241873456360765501159936 * (r1058 col / rDen col % 65536))) + (1146007649875841037548194 * (r81 col / rDen col % 65536) + 1361058134098964587181464 * (r578 col / rDen col % 65536) + 1093999595331112764371632 * (r1068 col / rDen col % 65536))) + (1127782069829879578879908 * (r91 col / rDen col % 65536) + 1069375824710735246403829 * (r588 col / rDen col % 65536) + 1258848733146051415624372 * (r1078 col / rDen col % 65536))) + (1109094219491285282495706 * (r101 col / rDen col % 65536) + 1188866888317662212403056 * (r598 col / rDen col % 65536) + 1230447728129950403903832 * (r1088 col / rDen col % 65536))) + (1300945598429239414376296 * (r111 col / rDen col % 65536) + 1215109612921520440754576 * (r608 col / rDen col % 65536) + 1226338660532048720019496 * (r1098 col / rDen col % 65536))) + (1238691498868374362205065 * (r121 col / rDen col % 65536) + 1080201584242152203855453 * (r618 col / rDen col % 65536) + 1116387828336595310808269 * (r1108 col / rDen col % 65536))) + (1234636209020282562050926 * (r131 col / rDen col % 65536) + 1158343803652607539658676 * (r628 col / rDen col % 65536) + 1191703042737811625001286 * (r1118 col / rDen col % 65536))) + (1202501123651361654913074 * (r141 col / rDen col % 65536) + 1208744190936225979313640 * (r638 col / rDen col % 65536) + 1209765156417968637237968 * (r1128 col / rDen col % 65536))) + (1291095063084001550732911 * (r151 col / rDen col % 65536) + 1033683601696807690674436 * (r648 col / rDen col % 65536) + 1167698493977989457681980 * (r1138 col / rDen col % 65536))) + (986778732174547575574763 * (r161 col / rDen col % 65536) + 1368037425812848526611803 * (r658 col / rDen col % 65536) + 916737472336360371386097 * (r1148 col / rDen col % 65536))) + (1229100663110579015393817 * (r171 col / rDen col % 65536) + 1242152322920465083153338 * (r668 col / rDen col % 65536) + 1381027430147806044898634 * (r1158 col / rDen col % 65536))) + (1176247937464435205280829 * (r181 col / rDen col % 65536) + 1188215458054260054001188 * (r678 col / rDen col % 65536) + 1382583267511956947600692 * (r1168 col / rDen col % 65536))) + (1217155632197733793157764 * (r191 col / rDen col % 65536) + 1178914668697789123682632 * (r688 col / rDen col % 65536) + 1154723692827499442027074 * (r1178 col / rDen col % 65536))) + (1324880086139197252368023 * (r201 col / rDen col % 65536) + 1219458123360978989275098 * (r698 col / rDen col % 65536) + 1213816605600779138226390 * (r1188 col / rDen col % 65536))) + (1210220755170146649677047 * (r211 col / rDen col % 65536) + 1210308141107098640112559 * (r708 col / rDen col % 65536) + 1243755204399904781798329 * (r1198 col / rDen col % 65536))) + (1146528567074731908561874 * (r221 col / rDen col % 65536) + 1314301176284818293003606 * (r718 col / rDen col % 65536) + 1026324402378153195721411 * (r1208 col / rDen col % 65536))) + (1206052333013918191735321 * (r231 col / rDen col % 65536) + 1208046194782363489532377 * (r728 col / rDen col % 65536) + 1223859743346489043695721 * (r1218 col / rDen col % 65536))) + (1013546688519759064965088 * (r241 col / rDen col % 65536) + 945373990309821459705238 * (r738 col / rDen col % 65536) + 1426841045564420346831680 * (r1228 col / rDen col % 65536))) + (1190317936566803131763216 * (r251 col / rDen col % 65536) + 1296180710095944744388528 * (r748 col / rDen col % 65536) + 1192758055651979385082531 * (r1238 col / rDen col % 65536))) + (1232773263749542179664522 * (r261 col / rDen col % 65536) + 1245716883263038446840832 * (r758 col / rDen col % 65536) + 1222352773347068840097792 * (r1248 col / rDen col % 65536))) + (1250017608844622030903872 * (r271 col / rDen col % 65536) + 1226178353226284087551142 * (r768 col / rDen col % 65536) + 1214040807849688967938912 * (r1258 col / rDen col % 65536))) + (1134775759853592890555908 * (r281 col / rDen col % 65536) + 1217152312128264418278043 * (r778 col / rDen col % 65536) + 1201161187748614370512972 * (r1268 col / rDen col % 65536))) + (969592328104039376949789 * (r291 col / rDen col % 65536) + 1205037998676716792413646 * (r788 col / rDen col % 65536) + 1212546669499203399520566 * (r1278 col / rDen col % 65536))) + (1229999786474438335527706 * (r301 col / rDen col % 65536) + 1167355952661084722094732 * (r798 col / rDen col % 65536) + 1070714565617451228208696 * (r1288 col / rDen col % 65536))) + (1275960182915465909574899 * (r311 col / rDen col % 65536) + 1094383330968178897958428 * (r808 col / rDen col % 65536) + 1176917969555413751004532 * (r1298 col / rDen col % 65536))) + (1207492127009807059717517 * (r321 col / rDen col % 65536) + 1211513237657368239236171 * (r818 col / rDen col % 65536) + 1043313379066059806371871 * (r1308 col / rDen col % 65536))) + (1358992887786370310668750 * (r331 col / rDen col % 65536) + 1310994935452711292837444 * (r828 col / rDen col % 65536) + 1433236223430688279485214 * (r1318 col / rDen col % 65536))) + (1178306461688147742612532 * (r341 col / rDen col % 65536) + 1221558165976287807094087 * (r838 col / rDen col % 65536) + 1006330930502826232152652 * (r1328 col / rDen col % 65536))) + (1122464777173620694387824 * (r351 col / rDen col % 65536) + 1159595558266955499179440 * (r848 col / rDen col % 65536) + 1223031114595958629637584 * (r1338 col / rDen col % 65536))) + (1251649450813588605102427 * (r361 col / rDen col % 65536) + 1189341662018844857485915 * (r858 col / rDen col % 65536) + 1200360022472152779124305 * (r1348 col / rDen col % 65536))) + (1207559240957331618766023 * (r371 col / rDen col % 65536) + 1209432753188973701481142 * (r868 col / rDen col % 65536) + 1094039786431811518558234 * (r1358 col / rDen col % 65536))) + (1253465710821473723332735 * (r381 col / rDen col % 65536) + 1140530114776796569856566 * (r878 col / rDen col % 65536) + 1027770845987000332593466 * (r1368 col / rDen col % 65536))) + (1176017017451906873514775 * (r391 col / rDen col % 65536) + 1260599853845696837379022 * (r888 col / rDen col % 65536) + 1087886329831879874849410 * (r1378 col / rDen col % 65536))) + (1216829012844794217621376 * (r401 col / rDen col % 65536) + 1177513793977894360300816 * (r898 col / rDen col % 65536) + 1193171012493158571520696 * (r1388 col / rDen col % 65536))) + (1260424675064060251235880 * (r411 col / rDen col % 65536) + 1219534613732268193177782 * (r908 col / rDen col % 65536) + 1308369530533057334939120 * (r1398 col / rDen col % 65536))) + (1196739079387625464405726 * (r421 col / rDen col % 65536) + 1206692390522674028011126 * (r918 col / rDen col % 65536) + 1220518468393029272162645 * (r1408 col / rDen col % 65536))) + (1363504861348056796695820 * (r431 col / rDen col % 65536) + 1278941039338109950401659 * (r928 col / rDen col % 65536) + 1242100227519971304847108 * (r1418 col / rDen col % 65536))) + (1210396187837701618362401 * (r441 col / rDen col % 65536) + 1297885243888131401514209 * (r938 col / rDen col % 65536) + 1209795825461398299784001 * (r1428 col / rDen col % 65536))) + (1169790892644902443817989 * (r451 col / rDen col % 65536) + 1104170012515640757391441 * (r948 col / rDen col % 65536) + 1259378221295657537146981 * (r1438 col / rDen col % 65536))) + (1128605979244252461783276 * (r461 col / rDen col % 65536) + 1233545573797324080215186 * (r958 col / rDen col % 65536) + 1196294262524545829185176 * (r1448 col / rDen col % 65536))) + (1201407009030344739802558 * (r471 col / rDen col % 65536) + 1148899788482696158610842 * (r968 col / rDen col % 65536) + 1213406775847340366193139 * (r1458 col / rDen col % 65536))) + (1186741114694078615522094 * (r481 col / rDen col % 65536) + 1310124641532943652259794 * (r978 col / rDen col % 65536) + 1198625580432692953164615 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 177213863492422843593534702 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_188 (col : Nat) : specialized188 col = jrNat 188 col := by
  rfl

def alphaSpecial188 (b : Nat) : Nat :=
  sumNat (fun j => (specialized188 (20*b+j) - if 188 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_188 (b : Nat) : alphaPart 188 b = alphaSpecial188 b := by
  unfold alphaPart alphaSpecial188
  simp only [specialized_correct_188]

theorem alpha_part_188_0 : alphaPart 188 0 = 5898458453375216968870557 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_1 : alphaPart 188 1 = 5264030797450522003241029 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_2 : alphaPart 188 2 = 4105779632382052836615111 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_3 : alphaPart 188 3 = 6397171158748008001869499 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_4 : alphaPart 188 4 = 5271996664978521349066013 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_5 : alphaPart 188 5 = 3891616456684145879752850 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_6 : alphaPart 188 6 = 5702692207927287101143272 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_7 : alphaPart 188 7 = 6194013738902153363145533 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_8 : alphaPart 188 8 = 5615464096119330554714510 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_9 : alphaPart 188 9 = 4873217752623287399997122 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_10 : alphaPart 188 10 = 3573968626434092647078541 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_11 : alphaPart 188 11 = 5132886527395693430974142 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_12 : alphaPart 188 12 = 4514343867750381714912886 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_13 : alphaPart 188 13 = 3605136430714615503331440 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_14 : alphaPart 188 14 = 6097785772270429904872847 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_15 : alphaPart 188 15 = 8025787899359464052246978 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_16 : alphaPart 188 16 = 6513597535978587777556337 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_17 : alphaPart 188 17 = 4727621879230089429285895 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_18 : alphaPart 188 18 = 4620480357245849444339465 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_19 : alphaPart 188 19 = 5014448500582813971031764 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_20 : alphaPart 188 20 = 6996068827802406891310968 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_21 : alphaPart 188 21 = 5261261068938015621800943 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_22 : alphaPart 188 22 = 5632722084430226351361732 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_23 : alphaPart 188 23 = 4476874164057535411958735 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_24 : alphaPart 188 24 = 5793710312976388872855118 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_25 : alphaPart 188 25 = 3866424737333524366690713 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_26 : alphaPart 188 26 = 7493351898328865395610098 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_27 : alphaPart 188 27 = 5333113905420632586464499 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_28 : alphaPart 188 28 = 5718499725296168847712040 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_29 : alphaPart 188 29 = 4362069063573108095048626 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_30 : alphaPart 188 30 = 4691505370651156147559674 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_31 : alphaPart 188 31 = 6699734586454301561139988 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_32 : alphaPart 188 32 = 4880429704405529136681214 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_33 : alphaPart 188 33 = 6716136583912436941427746 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_34 : alphaPart 188 34 = 6797326818720784268723151 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_35 : alphaPart 188 35 = 6367217744849489734327707 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_36 : alphaPart 188 36 = 5850149054679162053545436 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_37 : alphaPart 188 37 = 4355141189708050969971970 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_38 : alphaPart 188 38 = 4877630089599223820732060 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_39 : alphaPart 188 39 = 4984405785991326257009133 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_40 : alphaPart 188 40 = 3437015290047528244471656 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_41 : alphaPart 188 41 = 5280205978023995225876147 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_42 : alphaPart 188 42 = 5536145074609792845490918 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_43 : alphaPart 188 43 = 4456450257822233473698240 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_44 : alphaPart 188 44 = 6179841645107015472866138 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_45 : alphaPart 188 45 = 5945433470294153414250927 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_46 : alphaPart 188 46 = 4503985200184599804481684 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_47 : alphaPart 188 47 = 5293185184415528511106338 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_48 : alphaPart 188 48 = 5529744531735727385764007 := by
  rw [alpha_special_eq_188]
  decide +kernel
theorem alpha_part_188_49 : alphaPart 188 49 = 5830778116775174394207090 := by
  rw [alpha_special_eq_188]
  decide +kernel

def alphaValues188 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5898458453375216968870557 else (if b < 2 then 5264030797450522003241029 else 4105779632382052836615111)) else (if b < 4 then 6397171158748008001869499 else (if b < 5 then 5271996664978521349066013 else 3891616456684145879752850))) else (if b < 9 then (if b < 7 then 5702692207927287101143272 else (if b < 8 then 6194013738902153363145533 else 5615464096119330554714510)) else (if b < 10 then 4873217752623287399997122 else (if b < 11 then 3573968626434092647078541 else 5132886527395693430974142)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4514343867750381714912886 else (if b < 14 then 3605136430714615503331440 else 6097785772270429904872847)) else (if b < 16 then 8025787899359464052246978 else (if b < 17 then 6513597535978587777556337 else 4727621879230089429285895))) else (if b < 21 then (if b < 19 then 4620480357245849444339465 else (if b < 20 then 5014448500582813971031764 else 6996068827802406891310968)) else (if b < 23 then (if b < 22 then 5261261068938015621800943 else 5632722084430226351361732) else (if b < 24 then 4476874164057535411958735 else 5793710312976388872855118))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3866424737333524366690713 else (if b < 27 then 7493351898328865395610098 else 5333113905420632586464499)) else (if b < 29 then 5718499725296168847712040 else (if b < 30 then 4362069063573108095048626 else 4691505370651156147559674))) else (if b < 34 then (if b < 32 then 6699734586454301561139988 else (if b < 33 then 4880429704405529136681214 else 6716136583912436941427746)) else (if b < 35 then 6797326818720784268723151 else (if b < 36 then 6367217744849489734327707 else 5850149054679162053545436)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4355141189708050969971970 else (if b < 39 then 4877630089599223820732060 else 4984405785991326257009133)) else (if b < 41 then 3437015290047528244471656 else (if b < 42 then 5280205978023995225876147 else 5536145074609792845490918))) else (if b < 46 then (if b < 44 then 4456450257822233473698240 else (if b < 45 then 6179841645107015472866138 else 5945433470294153414250927)) else (if b < 48 then (if b < 47 then 4503985200184599804481684 else 5293185184415528511106338) else (if b < 49 then 5529744531735727385764007 else 5830778116775174394207090))))))

theorem alpha_row_188 : alphaRow 188 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 188 380000000000000000000000000 alphaValues188
  · intro b
    fin_cases b
    · exact alpha_part_188_0
    · exact alpha_part_188_1
    · exact alpha_part_188_2
    · exact alpha_part_188_3
    · exact alpha_part_188_4
    · exact alpha_part_188_5
    · exact alpha_part_188_6
    · exact alpha_part_188_7
    · exact alpha_part_188_8
    · exact alpha_part_188_9
    · exact alpha_part_188_10
    · exact alpha_part_188_11
    · exact alpha_part_188_12
    · exact alpha_part_188_13
    · exact alpha_part_188_14
    · exact alpha_part_188_15
    · exact alpha_part_188_16
    · exact alpha_part_188_17
    · exact alpha_part_188_18
    · exact alpha_part_188_19
    · exact alpha_part_188_20
    · exact alpha_part_188_21
    · exact alpha_part_188_22
    · exact alpha_part_188_23
    · exact alpha_part_188_24
    · exact alpha_part_188_25
    · exact alpha_part_188_26
    · exact alpha_part_188_27
    · exact alpha_part_188_28
    · exact alpha_part_188_29
    · exact alpha_part_188_30
    · exact alpha_part_188_31
    · exact alpha_part_188_32
    · exact alpha_part_188_33
    · exact alpha_part_188_34
    · exact alpha_part_188_35
    · exact alpha_part_188_36
    · exact alpha_part_188_37
    · exact alpha_part_188_38
    · exact alpha_part_188_39
    · exact alpha_part_188_40
    · exact alpha_part_188_41
    · exact alpha_part_188_42
    · exact alpha_part_188_43
    · exact alpha_part_188_44
    · exact alpha_part_188_45
    · exact alpha_part_188_46
    · exact alpha_part_188_47
    · exact alpha_part_188_48
    · exact alpha_part_188_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
