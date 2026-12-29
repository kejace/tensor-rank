module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized526 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207873011304579011664876 * (r5 col / rDen col % 65536) + 1203320084312889836404376 * (r492 col / rDen col % 65536) + 1223499991272553886140690 * (r986 col / rDen col % 65536))) + (1251752571706760384710036 * (r15 col / rDen col % 65536) + 1217017624484868179550178 * (r502 col / rDen col % 65536) + 1262693524814298085140456 * (r996 col / rDen col % 65536))) + (1358570570028561064779316 * (r25 col / rDen col % 65536) + 1336387812010231518384255 * (r512 col / rDen col % 65536) + 1367725133194385587215436 * (r1006 col / rDen col % 65536))) + (1204112187556992483990866 * (r35 col / rDen col % 65536) + 1202691560063562538654018 * (r522 col / rDen col % 65536) + 1218334810127533161249721 * (r1016 col / rDen col % 65536))) + (1231158120207760274795176 * (r45 col / rDen col % 65536) + 1182560719360731652242706 * (r532 col / rDen col % 65536) + 1188510888278991233125876 * (r1026 col / rDen col % 65536))) + (1299975739142049010574385 * (r55 col / rDen col % 65536) + 1096120428919285435970236 * (r542 col / rDen col % 65536) + 982629167217938968824316 * (r1036 col / rDen col % 65536))) + (1215633100873394430369824 * (r65 col / rDen col % 65536) + 1201599909577688219650400 * (r552 col / rDen col % 65536) + 1125612698749910397639923 * (r1046 col / rDen col % 65536))) + (1247435702512405398144166 * (r75 col / rDen col % 65536) + 1001831664180111358197376 * (r562 col / rDen col % 65536) + 1138685765316175659914176 * (r1056 col / rDen col % 65536))) + (1216495922141320336341328 * (r85 col / rDen col % 65536) + 1182945498402799262616088 * (r572 col / rDen col % 65536) + 1190136936599342442083200 * (r1066 col / rDen col % 65536))) + (1248541843551867026316697 * (r95 col / rDen col % 65536) + 1220472241921510147142521 * (r582 col / rDen col % 65536) + 1210765298536673490423721 * (r1076 col / rDen col % 65536))) + (1393043537709729824403766 * (r105 col / rDen col % 65536) + 1099026542872306332518256 * (r592 col / rDen col % 65536) + 1133318979177102856962976 * (r1086 col / rDen col % 65536))) + (1159947632305293278021152 * (r115 col / rDen col % 65536) + 1443988897688157305868982 * (r602 col / rDen col % 65536) + 1169980090005554587074352 * (r1096 col / rDen col % 65536))) + (1265085166828996477642565 * (r125 col / rDen col % 65536) + 1199048287813639966441305 * (r612 col / rDen col % 65536) + 1173693417976506555355797 * (r1106 col / rDen col % 65536))) + (1207119756575568542427376 * (r135 col / rDen col % 65536) + 1219308505618192496921494 * (r622 col / rDen col % 65536) + 1192766266044895406668776 * (r1116 col / rDen col % 65536))) + (995824031844081537676120 * (r145 col / rDen col % 65536) + 1276369103169301489512043 * (r632 col / rDen col % 65536) + 1129752157329570652408008 * (r1126 col / rDen col % 65536))) + (1080029667266751345039550 * (r155 col / rDen col % 65536) + 1473175616669670902148624 * (r642 col / rDen col % 65536) + 962020596575108330872504 * (r1136 col / rDen col % 65536))) + (1299419967180508230383614 * (r165 col / rDen col % 65536) + 1366727806747786464137680 * (r652 col / rDen col % 65536) + 1325804380353873022227864 * (r1146 col / rDen col % 65536))) + (1338570611517445381626849 * (r175 col / rDen col % 65536) + 1245451043930526465142684 * (r662 col / rDen col % 65536) + 1230899252151674943587740 * (r1156 col / rDen col % 65536))) + (1091647722534150953226129 * (r185 col / rDen col % 65536) + 1150532358518483952413567 * (r672 col / rDen col % 65536) + 1382730394978713020020743 * (r1166 col / rDen col % 65536))) + (1273712047569621182108284 * (r195 col / rDen col % 65536) + 1215306812316623133106542 * (r682 col / rDen col % 65536) + 1223339259989947098497608 * (r1176 col / rDen col % 65536))) + (1170552278462383557340033 * (r205 col / rDen col % 65536) + 1213119074117519315160034 * (r692 col / rDen col % 65536) + 1208248954096052250936850 * (r1186 col / rDen col % 65536))) + (1209554634204238087335946 * (r215 col / rDen col % 65536) + 1208337744063582498609319 * (r702 col / rDen col % 65536) + 1096699097667692323047766 * (r1196 col / rDen col % 65536))) + (997140061421974757435467 * (r225 col / rDen col % 65536) + 1272175733452376979136102 * (r712 col / rDen col % 65536) + 1158108702039207535567122 * (r1206 col / rDen col % 65536))) + (985468137425861283521068 * (r235 col / rDen col % 65536) + 1135015556539321546504564 * (r722 col / rDen col % 65536) + 1324079391603259188002012 * (r1216 col / rDen col % 65536))) + (1200356598810254644488554 * (r245 col / rDen col % 65536) + 1215238174504673665375416 * (r732 col / rDen col % 65536) + 1004946067975972264066956 * (r1226 col / rDen col % 65536))) + (1185193477639060367223377 * (r255 col / rDen col % 65536) + 1158256481382707621129023 * (r742 col / rDen col % 65536) + 1385828611658193534585583 * (r1236 col / rDen col % 65536))) + (1209703237338387996846820 * (r265 col / rDen col % 65536) + 1208818776528576959777599 * (r752 col / rDen col % 65536) + 1208898309244936819104988 * (r1246 col / rDen col % 65536))) + (1313162210227925556369508 * (r275 col / rDen col % 65536) + 1259072969074388109566648 * (r762 col / rDen col % 65536) + 1391150269798221871030270 * (r1256 col / rDen col % 65536))) + (1480981644988461681118834 * (r285 col / rDen col % 65536) + 1071496482473220485577805 * (r772 col / rDen col % 65536) + 1054167206302004214963274 * (r1266 col / rDen col % 65536))) + (1210946020098755537031441 * (r295 col / rDen col % 65536) + 1221898154441023378141134 * (r782 col / rDen col % 65536) + 1213023324272393938321406 * (r1276 col / rDen col % 65536))) + (1239618731138645724841972 * (r305 col / rDen col % 65536) + 1207162837763495058547588 * (r792 col / rDen col % 65536) + 1204366708236110227125949 * (r1286 col / rDen col % 65536))) + (1238317893143396481027490 * (r315 col / rDen col % 65536) + 1164821642286487653798454 * (r802 col / rDen col % 65536) + 1008047928612093657910339 * (r1296 col / rDen col % 65536))) + (1344764762062918840352635 * (r325 col / rDen col % 65536) + 1144259247721252024312513 * (r812 col / rDen col % 65536) + 1161444870503111813963219 * (r1306 col / rDen col % 65536))) + (1149128226096911665209864 * (r335 col / rDen col % 65536) + 1246159496656265898806532 * (r822 col / rDen col % 65536) + 1194223109255600543676704 * (r1316 col / rDen col % 65536))) + (1210040584792238910920264 * (r345 col / rDen col % 65536) + 1418773271766177793991888 * (r832 col / rDen col % 65536) + 1209591579082668882527642 * (r1326 col / rDen col % 65536))) + (1199638064078190017206942 * (r355 col / rDen col % 65536) + 1221134374939743591772711 * (r842 col / rDen col % 65536) + 1117733301731227627969186 * (r1336 col / rDen col % 65536))) + (1320068561909328668426960 * (r365 col / rDen col % 65536) + 1224898793159594385619038 * (r852 col / rDen col % 65536) + 1221238277740954246718304 * (r1346 col / rDen col % 65536))) + (1323902298106793594475904 * (r375 col / rDen col % 65536) + 1139526263522117365442712 * (r862 col / rDen col % 65536) + 1116613700763489901010704 * (r1356 col / rDen col % 65536))) + (1206223239494896692458833 * (r385 col / rDen col % 65536) + 1184114136893149747047182 * (r872 col / rDen col % 65536) + 1211311836152152875771454 * (r1366 col / rDen col % 65536))) + (1192974006504215210153420 * (r395 col / rDen col % 65536) + 1230404265124876324643338 * (r882 col / rDen col % 65536) + 1188873831401170617057454 * (r1376 col / rDen col % 65536))) + (1231697756101526828561602 * (r405 col / rDen col % 65536) + 1263644954308090006880866 * (r892 col / rDen col % 65536) + 1246698283716879202360041 * (r1386 col / rDen col % 65536))) + (1087775455948800502700450 * (r415 col / rDen col % 65536) + 1073769935270494513749135 * (r902 col / rDen col % 65536) + 1252976718308230228219422 * (r1396 col / rDen col % 65536))) + (1217359589646007935147904 * (r425 col / rDen col % 65536) + 1201172539003599263004356 * (r912 col / rDen col % 65536) + 1113865872772654458353536 * (r1406 col / rDen col % 65536))) + (1023500355441116506771476 * (r435 col / rDen col % 65536) + 1007381743908848299498932 * (r922 col / rDen col % 65536) + 1464543681034887072949601 * (r1416 col / rDen col % 65536))) + (1216521009034847225019328 * (r445 col / rDen col % 65536) + 1209086063218091420087728 * (r932 col / rDen col % 65536) + 1209036798067188817871680 * (r1426 col / rDen col % 65536))) + (1212797024649372016966912 * (r455 col / rDen col % 65536) + 1211441462405231912248067 * (r942 col / rDen col % 65536) + 1209161772196824334112512 * (r1436 col / rDen col % 65536))) + (1192703104857243739916699 * (r465 col / rDen col % 65536) + 1254099741710946294863059 * (r952 col / rDen col % 65536) + 1207288366671070306406545 * (r1446 col / rDen col % 65536))) + (1206054033479095186794067 * (r475 col / rDen col % 65536) + 1262847542437655285392681 * (r962 col / rDen col % 65536) + 1203059398944507762319571 * (r1456 col / rDen col % 65536))) + (1230417286806715778182996 * (r485 col / rDen col % 65536) + 1099951789240948892984638 * (r972 col / rDen col % 65536) + 1113730163696807334816216 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177386326102996537352981423 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_526 (col : Nat) : specialized526 col = jrNat 526 col := by
  rfl

def alphaSpecial526 (b : Nat) : Nat :=
  sumNat (fun j => (specialized526 (20*b+j) - if 526 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_526 (b : Nat) : alphaPart 526 b = alphaSpecial526 b := by
  unfold alphaPart alphaSpecial526
  simp only [specialized_correct_526]

theorem alpha_part_526_0 : alphaPart 526 0 = 5119373548074149136009986 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_1 : alphaPart 526 1 = 5837516514298764218735924 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_2 : alphaPart 526 2 = 6754407928497302606590349 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_3 : alphaPart 526 3 = 6270336137240408664200026 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_4 : alphaPart 526 4 = 4817296456501867994732664 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_5 : alphaPart 526 5 = 5499127411327187898778176 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_6 : alphaPart 526 6 = 4035993930197752504135540 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_7 : alphaPart 526 7 = 7848816305207254733676577 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_8 : alphaPart 526 8 = 4507882442695504316857613 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_9 : alphaPart 526 9 = 4756016875415660587151825 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_10 : alphaPart 526 10 = 4903348666196320298193261 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_11 : alphaPart 526 11 = 5776411281627968392274717 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_12 : alphaPart 526 12 = 6471552141295187503171092 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_13 : alphaPart 526 13 = 3969905770674929370622722 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_14 : alphaPart 526 14 = 6238377489156964984879054 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_15 : alphaPart 526 15 = 6410062737992520157050108 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_16 : alphaPart 526 16 = 4805914341925310205376265 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_17 : alphaPart 526 17 = 5708524985467888334872648 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_18 : alphaPart 526 18 = 5485485050235501207643326 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_19 : alphaPart 526 19 = 3125221860612087662008414 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_20 : alphaPart 526 20 = 4796299107316829345406321 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_21 : alphaPart 526 21 = 4670142857287804465253011 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_22 : alphaPart 526 22 = 3927812131069727138706341 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_23 : alphaPart 526 23 = 5431260300325144601707712 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_24 : alphaPart 526 24 = 7064976911569526383858695 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_25 : alphaPart 526 25 = 6997668885189973466556177 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_26 : alphaPart 526 26 = 4459374330233815882527699 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_27 : alphaPart 526 27 = 6033542930021468392083141 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_28 : alphaPart 526 28 = 4895923261168581665844395 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_29 : alphaPart 526 29 = 7346390304437737835291955 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_30 : alphaPart 526 30 = 5235939654766739854628984 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_31 : alphaPart 526 31 = 5782043195661893010800843 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_32 : alphaPart 526 32 = 5078213898425099466657809 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_33 : alphaPart 526 33 = 5426805589842676247582349 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_34 : alphaPart 526 34 = 7582256099350178856711089 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_35 : alphaPart 526 35 = 5269945697997382110606096 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_36 : alphaPart 526 36 = 5856172454326005534817303 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_37 : alphaPart 526 37 = 5328659056663834437606748 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_38 : alphaPart 526 38 = 4586399442773574219907211 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_39 : alphaPart 526 39 = 4708802715338034047556082 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_40 : alphaPart 526 40 = 7345200099192441104788331 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_41 : alphaPart 526 41 = 5147813849351957035789021 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_42 : alphaPart 526 42 = 3715335189620450057034977 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_43 : alphaPart 526 43 = 5464292615578606222298419 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_44 : alphaPart 526 44 = 5666079402406925172376431 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_45 : alphaPart 526 45 = 5734901900887098508218485 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_46 : alphaPart 526 46 = 3254527413101132583630302 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_47 : alphaPart 526 47 = 4314795526679502325853261 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_48 : alphaPart 526 48 = 4309519166740318933315268 := by
  rw [alpha_special_eq_526]
  decide +kernel
theorem alpha_part_526_49 : alphaPart 526 49 = 3629023808244778313293439 := by
  rw [alpha_special_eq_526]
  decide +kernel

def alphaValues526 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5119373548074149136009986 else (if b < 2 then 5837516514298764218735924 else 6754407928497302606590349)) else (if b < 4 then 6270336137240408664200026 else (if b < 5 then 4817296456501867994732664 else 5499127411327187898778176))) else (if b < 9 then (if b < 7 then 4035993930197752504135540 else (if b < 8 then 7848816305207254733676577 else 4507882442695504316857613)) else (if b < 10 then 4756016875415660587151825 else (if b < 11 then 4903348666196320298193261 else 5776411281627968392274717)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6471552141295187503171092 else (if b < 14 then 3969905770674929370622722 else 6238377489156964984879054)) else (if b < 16 then 6410062737992520157050108 else (if b < 17 then 4805914341925310205376265 else 5708524985467888334872648))) else (if b < 21 then (if b < 19 then 5485485050235501207643326 else (if b < 20 then 3125221860612087662008414 else 4796299107316829345406321)) else (if b < 23 then (if b < 22 then 4670142857287804465253011 else 3927812131069727138706341) else (if b < 24 then 5431260300325144601707712 else 7064976911569526383858695))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6997668885189973466556177 else (if b < 27 then 4459374330233815882527699 else 6033542930021468392083141)) else (if b < 29 then 4895923261168581665844395 else (if b < 30 then 7346390304437737835291955 else 5235939654766739854628984))) else (if b < 34 then (if b < 32 then 5782043195661893010800843 else (if b < 33 then 5078213898425099466657809 else 5426805589842676247582349)) else (if b < 35 then 7582256099350178856711089 else (if b < 36 then 5269945697997382110606096 else 5856172454326005534817303)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5328659056663834437606748 else (if b < 39 then 4586399442773574219907211 else 4708802715338034047556082)) else (if b < 41 then 7345200099192441104788331 else (if b < 42 then 5147813849351957035789021 else 3715335189620450057034977))) else (if b < 46 then (if b < 44 then 5464292615578606222298419 else (if b < 45 then 5666079402406925172376431 else 5734901900887098508218485)) else (if b < 48 then (if b < 47 then 3254527413101132583630302 else 4314795526679502325853261) else (if b < 49 then 4309519166740318933315268 else 3629023808244778313293439))))))

theorem alpha_row_526 : alphaRow 526 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 526 380000000000000000000000000 alphaValues526
  · intro b
    fin_cases b
    · exact alpha_part_526_0
    · exact alpha_part_526_1
    · exact alpha_part_526_2
    · exact alpha_part_526_3
    · exact alpha_part_526_4
    · exact alpha_part_526_5
    · exact alpha_part_526_6
    · exact alpha_part_526_7
    · exact alpha_part_526_8
    · exact alpha_part_526_9
    · exact alpha_part_526_10
    · exact alpha_part_526_11
    · exact alpha_part_526_12
    · exact alpha_part_526_13
    · exact alpha_part_526_14
    · exact alpha_part_526_15
    · exact alpha_part_526_16
    · exact alpha_part_526_17
    · exact alpha_part_526_18
    · exact alpha_part_526_19
    · exact alpha_part_526_20
    · exact alpha_part_526_21
    · exact alpha_part_526_22
    · exact alpha_part_526_23
    · exact alpha_part_526_24
    · exact alpha_part_526_25
    · exact alpha_part_526_26
    · exact alpha_part_526_27
    · exact alpha_part_526_28
    · exact alpha_part_526_29
    · exact alpha_part_526_30
    · exact alpha_part_526_31
    · exact alpha_part_526_32
    · exact alpha_part_526_33
    · exact alpha_part_526_34
    · exact alpha_part_526_35
    · exact alpha_part_526_36
    · exact alpha_part_526_37
    · exact alpha_part_526_38
    · exact alpha_part_526_39
    · exact alpha_part_526_40
    · exact alpha_part_526_41
    · exact alpha_part_526_42
    · exact alpha_part_526_43
    · exact alpha_part_526_44
    · exact alpha_part_526_45
    · exact alpha_part_526_46
    · exact alpha_part_526_47
    · exact alpha_part_526_48
    · exact alpha_part_526_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
