module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized126 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207873011304579011664876 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r492 col / rDen col % 65536) + 1236582089487600587757760 * (r986 col / rDen col % 65536))) + (1251752571706760384710036 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r502 col / rDen col % 65536) + 1182805576087110736519376 * (r996 col / rDen col % 65536))) + (1358570570028561064779316 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r512 col / rDen col % 65536) + 1187527487790640347265996 * (r1006 col / rDen col % 65536))) + (1204112187556992483990866 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r522 col / rDen col % 65536) + 1241382231413660699899391 * (r1016 col / rDen col % 65536))) + (1231158120207760274795176 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r532 col / rDen col % 65536) + 1158151298710009592108776 * (r1026 col / rDen col % 65536))) + (1299975739142049010574385 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r542 col / rDen col % 65536) + 1277335053733964998653513 * (r1036 col / rDen col % 65536))) + (1215633100873394430369824 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r552 col / rDen col % 65536) + 1272470307130968684430159 * (r1046 col / rDen col % 65536))) + (1247435702512405398144166 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r562 col / rDen col % 65536) + 1184195828236013845679776 * (r1056 col / rDen col % 65536))) + (1216495922141320336341328 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r572 col / rDen col % 65536) + 1169921620110812035589248 * (r1066 col / rDen col % 65536))) + (1248541843551867026316697 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r582 col / rDen col % 65536) + 1185647776450394420304103 * (r1076 col / rDen col % 65536))) + (1393043537709729824403766 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r592 col / rDen col % 65536) + 1185521760340585018542256 * (r1086 col / rDen col % 65536))) + (1159947632305293278021152 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r602 col / rDen col % 65536) + 1212007309685907990734656 * (r1096 col / rDen col % 65536))) + (1265085166828996477642565 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r612 col / rDen col % 65536) + 1492058647658364361011359 * (r1106 col / rDen col % 65536))) + (1207119756575568542427376 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r622 col / rDen col % 65536) + 1199166453752870415312176 * (r1116 col / rDen col % 65536))) + (995824031844081537676120 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r632 col / rDen col % 65536) + 1211362219750924635809088 * (r1126 col / rDen col % 65536))) + (1080029667266751345039550 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r642 col / rDen col % 65536) + 1106021147734983440218612 * (r1136 col / rDen col % 65536))) + (1299419967180508230383614 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r652 col / rDen col % 65536) + 1090489881494184582506375 * (r1146 col / rDen col % 65536))) + (1338570611517445381626849 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r662 col / rDen col % 65536) + 1060243357692526914047978 * (r1156 col / rDen col % 65536))) + (1091647722534150953226129 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r672 col / rDen col % 65536) + 1012919287231146328552124 * (r1166 col / rDen col % 65536))) + (1273712047569621182108284 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r682 col / rDen col % 65536) + 1038852743038343189352472 * (r1176 col / rDen col % 65536))) + (1170552278462383557340033 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r692 col / rDen col % 65536) + 1207266999953885380199714 * (r1186 col / rDen col % 65536))) + (1209554634204238087335946 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r702 col / rDen col % 65536) + 1275721170504272858573806 * (r1196 col / rDen col % 65536))) + (997140061421974757435467 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r712 col / rDen col % 65536) + 979858946353525739758611 * (r1206 col / rDen col % 65536))) + (985468137425861283521068 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r722 col / rDen col % 65536) + 1169031129610027072245274 * (r1216 col / rDen col % 65536))) + (1200356598810254644488554 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r732 col / rDen col % 65536) + 1494228735831337630045434 * (r1226 col / rDen col % 65536))) + (1185193477639060367223377 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r742 col / rDen col % 65536) + 1288182597322894455096439 * (r1236 col / rDen col % 65536))) + (1209703237338387996846820 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r752 col / rDen col % 65536) + 1210960213863431301189632 * (r1246 col / rDen col % 65536))) + (1313162210227925556369508 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r762 col / rDen col % 65536) + 1180405058194165732581379 * (r1256 col / rDen col % 65536))) + (1480981644988461681118834 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r772 col / rDen col % 65536) + 1225171157156241656610190 * (r1266 col / rDen col % 65536))) + (1210946020098755537031441 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r782 col / rDen col % 65536) + 1209119553031167412021226 * (r1276 col / rDen col % 65536))) + (1239618731138645724841972 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r792 col / rDen col % 65536) + 1061822288223828146686820 * (r1286 col / rDen col % 65536))) + (1238317893143396481027490 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r802 col / rDen col % 65536) + 1294492391895430985289820 * (r1296 col / rDen col % 65536))) + (1344764762062918840352635 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r812 col / rDen col % 65536) + 1036269022780117941670371 * (r1306 col / rDen col % 65536))) + (1149128226096911665209864 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r822 col / rDen col % 65536) + 1148905020052028102926224 * (r1316 col / rDen col % 65536))) + (1210040584792238910920264 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r832 col / rDen col % 65536) + 1208382122863717300662703 * (r1326 col / rDen col % 65536))) + (1199638064078190017206942 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r842 col / rDen col % 65536) + 1185297087723633571135864 * (r1336 col / rDen col % 65536))) + (1320068561909328668426960 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r852 col / rDen col % 65536) + 1190584849102207176393200 * (r1346 col / rDen col % 65536))) + (1323902298106793594475904 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r862 col / rDen col % 65536) + 1289658122886432251303392 * (r1356 col / rDen col % 65536))) + (1206223239494896692458833 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r872 col / rDen col % 65536) + 1200423001796799614907046 * (r1366 col / rDen col % 65536))) + (1192974006504215210153420 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r882 col / rDen col % 65536) + 1262127581197663865993340 * (r1376 col / rDen col % 65536))) + (1231697756101526828561602 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r892 col / rDen col % 65536) + 1177551721761749897503313 * (r1386 col / rDen col % 65536))) + (1087775455948800502700450 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r902 col / rDen col % 65536) + 1180484800671995793890012 * (r1396 col / rDen col % 65536))) + (1217359589646007935147904 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r912 col / rDen col % 65536) + 1223747606220668039058112 * (r1406 col / rDen col % 65536))) + (1023500355441116506771476 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r922 col / rDen col % 65536) + 1268371154833031811849951 * (r1416 col / rDen col % 65536))) + (1216521009034847225019328 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r932 col / rDen col % 65536) + 1192286241949619394998704 * (r1426 col / rDen col % 65536))) + (1212797024649372016966912 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r942 col / rDen col % 65536) + 1201923229930478720025856 * (r1436 col / rDen col % 65536))) + (1192703104857243739916699 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r952 col / rDen col % 65536) + 1207416917165746685310486 * (r1446 col / rDen col % 65536))) + (1206054033479095186794067 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r962 col / rDen col % 65536) + 1205582627282595081577405 * (r1456 col / rDen col % 65536))) + (1230417286806715778182996 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r972 col / rDen col % 65536) + 1179225259059079900368636 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176881148635175028395428104 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_126 (col : Nat) : specialized126 col = jrNat 126 col := by
  rfl

def alphaSpecial126 (b : Nat) : Nat :=
  sumNat (fun j => (specialized126 (20*b+j) - if 126 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_126 (b : Nat) : alphaPart 126 b = alphaSpecial126 b := by
  unfold alphaPart alphaSpecial126
  simp only [specialized_correct_126]

theorem alpha_part_126_0 : alphaPart 126 0 = 6033774546112720237347064 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_1 : alphaPart 126 1 = 6222866505655087351958878 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_2 : alphaPart 126 2 = 5059927584822810014667212 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_3 : alphaPart 126 3 = 4846945414172232067266277 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_4 : alphaPart 126 4 = 5451039975244876274135169 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_5 : alphaPart 126 5 = 4528831631503717977128331 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_6 : alphaPart 126 6 = 6166822764375900877406202 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_7 : alphaPart 126 7 = 6753958654353605729839284 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_8 : alphaPart 126 8 = 5113098160245640941924815 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_9 : alphaPart 126 9 = 5781870085016907270622090 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_10 : alphaPart 126 10 = 4801593169244702677141589 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_11 : alphaPart 126 11 = 5046727463908987716370187 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_12 : alphaPart 126 12 = 4298477078363539305075486 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_13 : alphaPart 126 13 = 6395332650782996664725669 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_14 : alphaPart 126 14 = 6884873803573611581274102 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_15 : alphaPart 126 15 = 5315554018510617602171958 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_16 : alphaPart 126 16 = 5141021463292436192647830 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_17 : alphaPart 126 17 = 6835613524206393474403092 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_18 : alphaPart 126 18 = 4381255125862684469471597 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_19 : alphaPart 126 19 = 4201968266057178424661943 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_20 : alphaPart 126 20 = 5048385098713189646674422 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_21 : alphaPart 126 21 = 6107106976495899876512305 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_22 : alphaPart 126 22 = 5540222346332770269934178 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_23 : alphaPart 126 23 = 4878578313280023184972220 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_24 : alphaPart 126 24 = 4611986625972756099156853 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_25 : alphaPart 126 25 = 3459641135612136453836027 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_26 : alphaPart 126 26 = 4769791869445424704504808 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_27 : alphaPart 126 27 = 4929190400350345218962156 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_28 : alphaPart 126 28 = 6378043032914679060241387 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_29 : alphaPart 126 29 = 5015708633935409321423708 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_30 : alphaPart 126 30 = 5363601372577279788529883 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_31 : alphaPart 126 31 = 3116661871050158593870818 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_32 : alphaPart 126 32 = 4520330166283070998225146 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_33 : alphaPart 126 33 = 5806858520901163245398194 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_34 : alphaPart 126 34 = 5033117396716342086188717 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_35 : alphaPart 126 35 = 3408137787783841482050193 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_36 : alphaPart 126 36 = 5774872329074288833609062 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_37 : alphaPart 126 37 = 4974865551485026961374619 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_38 : alphaPart 126 38 = 5292001746645100062125045 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_39 : alphaPart 126 39 = 4849939496900551230868124 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_40 : alphaPart 126 40 = 6258903786336019880177474 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_41 : alphaPart 126 41 = 5464798687991363386799691 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_42 : alphaPart 126 42 = 4965335889671093522326395 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_43 : alphaPart 126 43 = 4896098061471477340148516 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_44 : alphaPart 126 44 = 4255435337471002655708279 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_45 : alphaPart 126 45 = 4963391271660572672380995 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_46 : alphaPart 126 46 = 4141643868151083667351436 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_47 : alphaPart 126 47 = 6928142292394665716749761 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_48 : alphaPart 126 48 = 6790015067017521255714810 := by
  rw [alpha_special_eq_126]
  decide +kernel
theorem alpha_part_126_49 : alphaPart 126 49 = 7137325728924278482195073 := by
  rw [alpha_special_eq_126]
  decide +kernel

def alphaValues126 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6033774546112720237347064 else (if b < 2 then 6222866505655087351958878 else 5059927584822810014667212)) else (if b < 4 then 4846945414172232067266277 else (if b < 5 then 5451039975244876274135169 else 4528831631503717977128331))) else (if b < 9 then (if b < 7 then 6166822764375900877406202 else (if b < 8 then 6753958654353605729839284 else 5113098160245640941924815)) else (if b < 10 then 5781870085016907270622090 else (if b < 11 then 4801593169244702677141589 else 5046727463908987716370187)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4298477078363539305075486 else (if b < 14 then 6395332650782996664725669 else 6884873803573611581274102)) else (if b < 16 then 5315554018510617602171958 else (if b < 17 then 5141021463292436192647830 else 6835613524206393474403092))) else (if b < 21 then (if b < 19 then 4381255125862684469471597 else (if b < 20 then 4201968266057178424661943 else 5048385098713189646674422)) else (if b < 23 then (if b < 22 then 6107106976495899876512305 else 5540222346332770269934178) else (if b < 24 then 4878578313280023184972220 else 4611986625972756099156853))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3459641135612136453836027 else (if b < 27 then 4769791869445424704504808 else 4929190400350345218962156)) else (if b < 29 then 6378043032914679060241387 else (if b < 30 then 5015708633935409321423708 else 5363601372577279788529883))) else (if b < 34 then (if b < 32 then 3116661871050158593870818 else (if b < 33 then 4520330166283070998225146 else 5806858520901163245398194)) else (if b < 35 then 5033117396716342086188717 else (if b < 36 then 3408137787783841482050193 else 5774872329074288833609062)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4974865551485026961374619 else (if b < 39 then 5292001746645100062125045 else 4849939496900551230868124)) else (if b < 41 then 6258903786336019880177474 else (if b < 42 then 5464798687991363386799691 else 4965335889671093522326395))) else (if b < 46 then (if b < 44 then 4896098061471477340148516 else (if b < 45 then 4255435337471002655708279 else 4963391271660572672380995)) else (if b < 48 then (if b < 47 then 4141643868151083667351436 else 6928142292394665716749761) else (if b < 49 then 6790015067017521255714810 else 7137325728924278482195073))))))

theorem alpha_row_126 : alphaRow 126 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 126 380000000000000000000000000 alphaValues126
  · intro b
    fin_cases b
    · exact alpha_part_126_0
    · exact alpha_part_126_1
    · exact alpha_part_126_2
    · exact alpha_part_126_3
    · exact alpha_part_126_4
    · exact alpha_part_126_5
    · exact alpha_part_126_6
    · exact alpha_part_126_7
    · exact alpha_part_126_8
    · exact alpha_part_126_9
    · exact alpha_part_126_10
    · exact alpha_part_126_11
    · exact alpha_part_126_12
    · exact alpha_part_126_13
    · exact alpha_part_126_14
    · exact alpha_part_126_15
    · exact alpha_part_126_16
    · exact alpha_part_126_17
    · exact alpha_part_126_18
    · exact alpha_part_126_19
    · exact alpha_part_126_20
    · exact alpha_part_126_21
    · exact alpha_part_126_22
    · exact alpha_part_126_23
    · exact alpha_part_126_24
    · exact alpha_part_126_25
    · exact alpha_part_126_26
    · exact alpha_part_126_27
    · exact alpha_part_126_28
    · exact alpha_part_126_29
    · exact alpha_part_126_30
    · exact alpha_part_126_31
    · exact alpha_part_126_32
    · exact alpha_part_126_33
    · exact alpha_part_126_34
    · exact alpha_part_126_35
    · exact alpha_part_126_36
    · exact alpha_part_126_37
    · exact alpha_part_126_38
    · exact alpha_part_126_39
    · exact alpha_part_126_40
    · exact alpha_part_126_41
    · exact alpha_part_126_42
    · exact alpha_part_126_43
    · exact alpha_part_126_44
    · exact alpha_part_126_45
    · exact alpha_part_126_46
    · exact alpha_part_126_47
    · exact alpha_part_126_48
    · exact alpha_part_126_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
