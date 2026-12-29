module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized276 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1205898610395415135536076 * (r2 col / rDen col % 65536) + 1203164832374466586070076 * (r497 col / rDen col % 65536) + 1251992494316027701247557 * (r986 col / rDen col % 65536))) + (1194687991142998692811627 * (r12 col / rDen col % 65536) + 1226579387252458201940695 * (r507 col / rDen col % 65536) + 1169928280468840195370757 * (r996 col / rDen col % 65536))) + (1053970140837549241838023 * (r22 col / rDen col % 65536) + 1142013856947469440154745 * (r517 col / rDen col % 65536) + 1295247064994962125314479 * (r1006 col / rDen col % 65536))) + (1237986117542725769389778 * (r32 col / rDen col % 65536) + 1190380582311839187050726 * (r527 col / rDen col % 65536) + 1039952662789010310019451 * (r1016 col / rDen col % 65536))) + (1279844606023931140454696 * (r42 col / rDen col % 65536) + 1243804863558603112869576 * (r537 col / rDen col % 65536) + 1295076747241076437231056 * (r1026 col / rDen col % 65536))) + (1167465428230059701872925 * (r52 col / rDen col % 65536) + 1139946109758689725535582 * (r547 col / rDen col % 65536) + 1271937849451400926929830 * (r1036 col / rDen col % 65536))) + (1211435793327217039857984 * (r62 col / rDen col % 65536) + 1208706787739073739175744 * (r557 col / rDen col % 65536) + 1207993678210620463223460 * (r1046 col / rDen col % 65536))) + (1221924633677959225319104 * (r72 col / rDen col % 65536) + 1095683700759308010208924 * (r567 col / rDen col % 65536) + 1195961297391698135414080 * (r1056 col / rDen col % 65536))) + (1225183537888190435489722 * (r82 col / rDen col % 65536) + 1168741541780009144702908 * (r577 col / rDen col % 65536) + 1146513482438805849209048 * (r1066 col / rDen col % 65536))) + (1068317314197684274489518 * (r92 col / rDen col % 65536) + 1148228144466708704602893 * (r587 col / rDen col % 65536) + 1243246836083787677397350 * (r1076 col / rDen col % 65536))) + (1151160706414758985883291 * (r102 col / rDen col % 65536) + 1320760206962643827811443 * (r597 col / rDen col % 65536) + 1184787242675602233614321 * (r1086 col / rDen col % 65536))) + (1323682635665167346197976 * (r112 col / rDen col % 65536) + 1255884644062567385287824 * (r607 col / rDen col % 65536) + 1227155053803168916980576 * (r1096 col / rDen col % 65536))) + (1300899265104247300370865 * (r122 col / rDen col % 65536) + 1233928070758084573063528 * (r617 col / rDen col % 65536) + 1354979777418362305152424 * (r1106 col / rDen col % 65536))) + (1203736413292173173659798 * (r132 col / rDen col % 65536) + 1203244202415622164750196 * (r627 col / rDen col % 65536) + 1234334164735166114666766 * (r1116 col / rDen col % 65536))) + (1032887698891136485234249 * (r142 col / rDen col % 65536) + 1223474626042200677060626 * (r637 col / rDen col % 65536) + 1194817053823433408889826 * (r1126 col / rDen col % 65536))) + (1324361783899569405045480 * (r152 col / rDen col % 65536) + 1164104989603592744271508 * (r647 col / rDen col % 65536) + 1171420170088514728122568 * (r1136 col / rDen col % 65536))) + (1380673731812130206846194 * (r162 col / rDen col % 65536) + 1310731171553903471767360 * (r657 col / rDen col % 65536) + 1352033838546015069241504 * (r1146 col / rDen col % 65536))) + (1548670689871559805438940 * (r172 col / rDen col % 65536) + 1077085810664835510789318 * (r667 col / rDen col % 65536) + 1001075799963675767088424 * (r1156 col / rDen col % 65536))) + (1273051493137063402991133 * (r182 col / rDen col % 65536) + 1294161089403619922196500 * (r677 col / rDen col % 65536) + 1347643352619450802418148 * (r1166 col / rDen col % 65536))) + (1168563659231960435241005 * (r192 col / rDen col % 65536) + 1189297384874674228162500 * (r687 col / rDen col % 65536) + 1236547925474662440141300 * (r1176 col / rDen col % 65536))) + (1103991826239609439462933 * (r202 col / rDen col % 65536) + 1293518641820151611680042 * (r697 col / rDen col % 65536) + 1171586276020794347639074 * (r1186 col / rDen col % 65536))) + (1209027764565963578607303 * (r212 col / rDen col % 65536) + 1210018118315554311548109 * (r707 col / rDen col % 65536) + 1242720448685266503921155 * (r1196 col / rDen col % 65536))) + (1095034982287047807824905 * (r222 col / rDen col % 65536) + 977002713448877235947242 * (r717 col / rDen col % 65536) + 1309130069682668375095210 * (r1206 col / rDen col % 65536))) + (1081643422795457906972686 * (r232 col / rDen col % 65536) + 1096351975423346877985252 * (r727 col / rDen col % 65536) + 1308829897976658772259086 * (r1216 col / rDen col % 65536))) + (1201453057608267396818470 * (r242 col / rDen col % 65536) + 1213152294146445099267108 * (r737 col / rDen col % 65536) + 1089825281169769127143318 * (r1226 col / rDen col % 65536))) + (1207841368794302298157663 * (r252 col / rDen col % 65536) + 1193781488089305866687430 * (r747 col / rDen col % 65536) + 1211341885800832688072314 * (r1236 col / rDen col % 65536))) + (1218826922777681315967553 * (r262 col / rDen col % 65536) + 1165857595761162677639743 * (r757 col / rDen col % 65536) + 1067956723517249930674735 * (r1246 col / rDen col % 65536))) + (1170965742661992171188840 * (r272 col / rDen col % 65536) + 1218146746204712008322588 * (r767 col / rDen col % 65536) + 1196723491991328642552374 * (r1256 col / rDen col % 65536))) + (1166801893627788790313305 * (r282 col / rDen col % 65536) + 1289875129536298968349009 * (r777 col / rDen col % 65536) + 1194811519746766039313449 * (r1266 col / rDen col % 65536))) + (1185152900352650454690019 * (r292 col / rDen col % 65536) + 1203065158845185795638265 * (r787 col / rDen col % 65536) + 1230709734669947596626259 * (r1276 col / rDen col % 65536))) + (1172889963299202027448720 * (r302 col / rDen col % 65536) + 1193086637628937784220604 * (r797 col / rDen col % 65536) + 1257016604852664476308444 * (r1286 col / rDen col % 65536))) + (1188935283720352161206464 * (r312 col / rDen col % 65536) + 1187585448352198338049258 * (r807 col / rDen col % 65536) + 1275032994269079346290400 * (r1296 col / rDen col % 65536))) + (1250265823526956429399849 * (r322 col / rDen col % 65536) + 1395475029064064790330517 * (r817 col / rDen col % 65536) + 1250610760259973723812229 * (r1306 col / rDen col % 65536))) + (943152898452076325787688 * (r332 col / rDen col % 65536) + 1326823947158762548930764 * (r827 col / rDen col % 65536) + 1002009185487618562078432 * (r1316 col / rDen col % 65536))) + (1415311136437835593217048 * (r342 col / rDen col % 65536) + 1483235986274100178223104 * (r837 col / rDen col % 65536) + 1370046377585125057687552 * (r1326 col / rDen col % 65536))) + (1213951881428906320959412 * (r352 col / rDen col % 65536) + 1204834948117045641661954 * (r847 col / rDen col % 65536) + 1192389920315814203736744 * (r1336 col / rDen col % 65536))) + (1151427752026159211972513 * (r362 col / rDen col % 65536) + 1168726337363841860986429 * (r857 col / rDen col % 65536) + 1224956486683247732991877 * (r1346 col / rDen col % 65536))) + (1098207535723763782696272 * (r372 col / rDen col % 65536) + 1353147509857861503619904 * (r867 col / rDen col % 65536) + 1024193471383041745933584 * (r1356 col / rDen col % 65536))) + (1178758204249152548421866 * (r382 col / rDen col % 65536) + 1240849601377114600056507 * (r877 col / rDen col % 65536) + 1174657408525465741642686 * (r1366 col / rDen col % 65536))) + (1224691599345686295327292 * (r392 col / rDen col % 65536) + 1192078616995808838421186 * (r887 col / rDen col % 65536) + 1193380924534218989171086 * (r1376 col / rDen col % 65536))) + (1239034461448149356043538 * (r402 col / rDen col % 65536) + 1209404956683102286377040 * (r897 col / rDen col % 65536) + 1209363127258968286840104 * (r1386 col / rDen col % 65536))) + (1257638197686006602106820 * (r412 col / rDen col % 65536) + 947815643435889005680872 * (r907 col / rDen col % 65536) + 1174707535976657283721120 * (r1396 col / rDen col % 65536))) + (1212363366172285366852562 * (r422 col / rDen col % 65536) + 1228769847725643561811588 * (r917 col / rDen col % 65536) + 1308093175204418029823314 * (r1406 col / rDen col % 65536))) + (1381251960114303741939796 * (r432 col / rDen col % 65536) + 1300696172783399339769324 * (r927 col / rDen col % 65536) + 1317095451047267871351511 * (r1416 col / rDen col % 65536))) + (1248590633466791986470256 * (r442 col / rDen col % 65536) + 1219578658790868131604052 * (r937 col / rDen col % 65536) + 1247455033131524730259756 * (r1426 col / rDen col % 65536))) + (1156466639997597649032575 * (r452 col / rDen col % 65536) + 1338550905109291698440111 * (r947 col / rDen col % 65536) + 1044170237619835848942641 * (r1436 col / rDen col % 65536))) + (1057916206489918296112771 * (r462 col / rDen col % 65536) + 1334913303110994078019790 * (r957 col / rDen col % 65536) + 1166415977313643472397706 * (r1446 col / rDen col % 65536))) + (1230049970817565742844184 * (r472 col / rDen col % 65536) + 1161904329844543408471510 * (r967 col / rDen col % 65536) + 1171295925163252610886544 * (r1456 col / rDen col % 65536))) + (1160551370408067801125029 * (r482 col / rDen col % 65536) + 1221135343123559533143772 * (r977 col / rDen col % 65536) + 1184918548303522725189004 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177839991351494377611327095 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_276 (col : Nat) : specialized276 col = jrNat 276 col := by
  rfl

def alphaSpecial276 (b : Nat) : Nat :=
  sumNat (fun j => (specialized276 (20*b+j) - if 276 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_276 (b : Nat) : alphaPart 276 b = alphaSpecial276 b := by
  unfold alphaPart alphaSpecial276
  simp only [specialized_correct_276]

theorem alpha_part_276_0 : alphaPart 276 0 = 3816855350914148944345609 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_1 : alphaPart 276 1 = 6077628352974345395331570 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_2 : alphaPart 276 2 = 4185842536534324494632185 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_3 : alphaPart 276 3 = 4084029646405774644958020 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_4 : alphaPart 276 4 = 5763280939950801313427532 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_5 : alphaPart 276 5 = 5993459514564209846091050 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_6 : alphaPart 276 6 = 4648829240165778327954343 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_7 : alphaPart 276 7 = 5371451743093722133883105 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_8 : alphaPart 276 8 = 4468131225113933046846702 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_9 : alphaPart 276 9 = 5131822770201461134919731 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_10 : alphaPart 276 10 = 5098439446305516284424771 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_11 : alphaPart 276 11 = 4623411448304317901715919 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_12 : alphaPart 276 12 = 5891033913203509585662942 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_13 : alphaPart 276 13 = 4455145541408861576797526 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_14 : alphaPart 276 14 = 4845282081673422491326889 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_15 : alphaPart 276 15 = 5038800513596730461950670 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_16 : alphaPart 276 16 = 4834036612337496152070226 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_17 : alphaPart 276 17 = 4223931030257503341293521 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_18 : alphaPart 276 18 = 5262514952994016084002969 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_19 : alphaPart 276 19 = 4648031204353982082202170 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_20 : alphaPart 276 20 = 4573232770029971738704598 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_21 : alphaPart 276 21 = 4842289924976061842968283 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_22 : alphaPart 276 22 = 5439648157888018889774644 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_23 : alphaPart 276 23 = 4845049789279513085584810 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_24 : alphaPart 276 24 = 5536759644105462223266678 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_25 : alphaPart 276 25 = 4586958362063949807339807 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_26 : alphaPart 276 26 = 6652011409727197634228456 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_27 : alphaPart 276 27 = 5431495730657450182300034 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_28 : alphaPart 276 28 = 6320252669832576626886661 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_29 : alphaPart 276 29 = 5706128922249316866289011 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_30 : alphaPart 276 30 = 6445438229561693134252381 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_31 : alphaPart 276 31 = 4643051534146287707197368 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_32 : alphaPart 276 32 = 4914293179249615535556252 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_33 : alphaPart 276 33 = 4820902836933404107588633 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_34 : alphaPart 276 34 = 6608580615606471570160174 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_35 : alphaPart 276 35 = 6148206988181346431815763 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_36 : alphaPart 276 36 = 5965472694840744662811452 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_37 : alphaPart 276 37 = 6376431295115967949304352 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_38 : alphaPart 276 38 = 5735814600502939055436342 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_39 : alphaPart 276 39 = 6497873827799442805793575 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_40 : alphaPart 276 40 = 5311555801516833987444898 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_41 : alphaPart 276 41 = 5645227775132437729112024 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_42 : alphaPart 276 42 = 5605793044375267872048905 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_43 : alphaPart 276 43 = 5416891515664649632000143 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_44 : alphaPart 276 44 = 6621886135084791425420530 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_45 : alphaPart 276 45 = 4805943519572724044364780 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_46 : alphaPart 276 46 = 6171194453010620926692904 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_47 : alphaPart 276 47 = 4377541001436947562333552 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_48 : alphaPart 276 48 = 4275933419714825680227215 := by
  rw [alpha_special_eq_276]
  decide +kernel
theorem alpha_part_276_49 : alphaPart 276 49 = 6092672506151594505655084 := by
  rw [alpha_special_eq_276]
  decide +kernel

def alphaValues276 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3816855350914148944345609 else (if b < 2 then 6077628352974345395331570 else 4185842536534324494632185)) else (if b < 4 then 4084029646405774644958020 else (if b < 5 then 5763280939950801313427532 else 5993459514564209846091050))) else (if b < 9 then (if b < 7 then 4648829240165778327954343 else (if b < 8 then 5371451743093722133883105 else 4468131225113933046846702)) else (if b < 10 then 5131822770201461134919731 else (if b < 11 then 5098439446305516284424771 else 4623411448304317901715919)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5891033913203509585662942 else (if b < 14 then 4455145541408861576797526 else 4845282081673422491326889)) else (if b < 16 then 5038800513596730461950670 else (if b < 17 then 4834036612337496152070226 else 4223931030257503341293521))) else (if b < 21 then (if b < 19 then 5262514952994016084002969 else (if b < 20 then 4648031204353982082202170 else 4573232770029971738704598)) else (if b < 23 then (if b < 22 then 4842289924976061842968283 else 5439648157888018889774644) else (if b < 24 then 4845049789279513085584810 else 5536759644105462223266678))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4586958362063949807339807 else (if b < 27 then 6652011409727197634228456 else 5431495730657450182300034)) else (if b < 29 then 6320252669832576626886661 else (if b < 30 then 5706128922249316866289011 else 6445438229561693134252381))) else (if b < 34 then (if b < 32 then 4643051534146287707197368 else (if b < 33 then 4914293179249615535556252 else 4820902836933404107588633)) else (if b < 35 then 6608580615606471570160174 else (if b < 36 then 6148206988181346431815763 else 5965472694840744662811452)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6376431295115967949304352 else (if b < 39 then 5735814600502939055436342 else 6497873827799442805793575)) else (if b < 41 then 5311555801516833987444898 else (if b < 42 then 5645227775132437729112024 else 5605793044375267872048905))) else (if b < 46 then (if b < 44 then 5416891515664649632000143 else (if b < 45 then 6621886135084791425420530 else 4805943519572724044364780)) else (if b < 48 then (if b < 47 then 6171194453010620926692904 else 4377541001436947562333552) else (if b < 49 then 4275933419714825680227215 else 6092672506151594505655084))))))

theorem alpha_row_276 : alphaRow 276 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 276 380000000000000000000000000 alphaValues276
  · intro b
    fin_cases b
    · exact alpha_part_276_0
    · exact alpha_part_276_1
    · exact alpha_part_276_2
    · exact alpha_part_276_3
    · exact alpha_part_276_4
    · exact alpha_part_276_5
    · exact alpha_part_276_6
    · exact alpha_part_276_7
    · exact alpha_part_276_8
    · exact alpha_part_276_9
    · exact alpha_part_276_10
    · exact alpha_part_276_11
    · exact alpha_part_276_12
    · exact alpha_part_276_13
    · exact alpha_part_276_14
    · exact alpha_part_276_15
    · exact alpha_part_276_16
    · exact alpha_part_276_17
    · exact alpha_part_276_18
    · exact alpha_part_276_19
    · exact alpha_part_276_20
    · exact alpha_part_276_21
    · exact alpha_part_276_22
    · exact alpha_part_276_23
    · exact alpha_part_276_24
    · exact alpha_part_276_25
    · exact alpha_part_276_26
    · exact alpha_part_276_27
    · exact alpha_part_276_28
    · exact alpha_part_276_29
    · exact alpha_part_276_30
    · exact alpha_part_276_31
    · exact alpha_part_276_32
    · exact alpha_part_276_33
    · exact alpha_part_276_34
    · exact alpha_part_276_35
    · exact alpha_part_276_36
    · exact alpha_part_276_37
    · exact alpha_part_276_38
    · exact alpha_part_276_39
    · exact alpha_part_276_40
    · exact alpha_part_276_41
    · exact alpha_part_276_42
    · exact alpha_part_276_43
    · exact alpha_part_276_44
    · exact alpha_part_276_45
    · exact alpha_part_276_46
    · exact alpha_part_276_47
    · exact alpha_part_276_48
    · exact alpha_part_276_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
