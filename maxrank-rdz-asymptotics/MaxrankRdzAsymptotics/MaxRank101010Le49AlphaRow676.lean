module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized676 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1205898610395415135536076 * (r6 col / rDen col % 65536) + 1219323538799151435994376 * (r497 col / rDen col % 65536) + 1131196921582271590012054 * (r986 col / rDen col % 65536))) + (1194687991142998692811627 * (r16 col / rDen col % 65536) + 1172873932895803174409560 * (r507 col / rDen col % 65536) + 1288566087941143123600392 * (r996 col / rDen col % 65536))) + (1053970140837549241838023 * (r26 col / rDen col % 65536) + 1126085145117568829677093 * (r517 col / rDen col % 65536) + 1315796249141615524176355 * (r1006 col / rDen col % 65536))) + (1237986117542725769389778 * (r36 col / rDen col % 65536) + 1183027537333700161414164 * (r527 col / rDen col % 65536) + 972956096395654145079930 * (r1016 col / rDen col % 65536))) + (1279844606023931140454696 * (r46 col / rDen col % 65536) + 1328875459789171597578376 * (r537 col / rDen col % 65536) + 1505200361603064725563216 * (r1026 col / rDen col % 65536))) + (1167465428230059701872925 * (r56 col / rDen col % 65536) + 1136105184215963115240518 * (r547 col / rDen col % 65536) + 1275446482865553633078254 * (r1036 col / rDen col % 65536))) + (1211435793327217039857984 * (r66 col / rDen col % 65536) + 1212334448282204581581984 * (r557 col / rDen col % 65536) + 1223432036592778199495330 * (r1046 col / rDen col % 65536))) + (1221924633677959225319104 * (r76 col / rDen col % 65536) + 1220834099617413867331300 * (r567 col / rDen col % 65536) + 1210289138866278209000128 * (r1056 col / rDen col % 65536))) + (1225183537888190435489722 * (r86 col / rDen col % 65536) + 1249211720328835909285366 * (r577 col / rDen col % 65536) + 1271495992684670791117916 * (r1066 col / rDen col % 65536))) + (1068317314197684274489518 * (r96 col / rDen col % 65536) + 1158636068055412282850525 * (r587 col / rDen col % 65536) + 1237361758673044755891654 * (r1076 col / rDen col % 65536))) + (1151160706414758985883291 * (r106 col / rDen col % 65536) + 1277614270153989353591226 * (r597 col / rDen col % 65536) + 1194099955339026052252926 * (r1086 col / rDen col % 65536))) + (1323682635665167346197976 * (r116 col / rDen col % 65536) + 1539687358176124308611240 * (r607 col / rDen col % 65536) + 1337326170728272691515376 * (r1096 col / rDen col % 65536))) + (1300899265104247300370865 * (r126 col / rDen col % 65536) + 1247502417107169201573386 * (r617 col / rDen col % 65536) + 1434276117476182585229466 * (r1106 col / rDen col % 65536))) + (1203736413292173173659798 * (r136 col / rDen col % 65536) + 1226363858294254917176962 * (r627 col / rDen col % 65536) + 1130942441031038594990963 * (r1116 col / rDen col % 65536))) + (1032887698891136485234249 * (r146 col / rDen col % 65536) + 1294954679888641305404347 * (r637 col / rDen col % 65536) + 1125498973094124286366323 * (r1126 col / rDen col % 65536))) + (1324361783899569405045480 * (r156 col / rDen col % 65536) + 1161242099192097487011266 * (r647 col / rDen col % 65536) + 1169024530284906107389716 * (r1136 col / rDen col % 65536))) + (1380673731812130206846194 * (r166 col / rDen col % 65536) + 1151944619932692345672220 * (r657 col / rDen col % 65536) + 1128827215292925737213374 * (r1146 col / rDen col % 65536))) + (1548670689871559805438940 * (r176 col / rDen col % 65536) + 1041775852626028719439220 * (r667 col / rDen col % 65536) + 945408514056290989128112 * (r1156 col / rDen col % 65536))) + (1273051493137063402991133 * (r186 col / rDen col % 65536) + 1255320383885803185298201 * (r677 col / rDen col % 65536) + 1284431411565746096113501 * (r1166 col / rDen col % 65536))) + (1168563659231960435241005 * (r196 col / rDen col % 65536) + 1203697613866619774588192 * (r687 col / rDen col % 65536) + 1216283209775526004767392 * (r1176 col / rDen col % 65536))) + (1103991826239609439462933 * (r206 col / rDen col % 65536) + 1117878472463604389282119 * (r697 col / rDen col % 65536) + 1249114411263564185120155 * (r1186 col / rDen col % 65536))) + (1209027764565963578607303 * (r216 col / rDen col % 65536) + 1208684597033240259728868 * (r707 col / rDen col % 65536) + 1201462634265607393812572 * (r1196 col / rDen col % 65536))) + (1095034982287047807824905 * (r226 col / rDen col % 65536) + 1212827175948061638489388 * (r717 col / rDen col % 65536) + 1207240207119596439221164 * (r1206 col / rDen col % 65536))) + (1081643422795457906972686 * (r236 col / rDen col % 65536) + 1141854977785752156571942 * (r727 col / rDen col % 65536) + 1268448088628502999818861 * (r1216 col / rDen col % 65536))) + (1201453057608267396818470 * (r246 col / rDen col % 65536) + 1207835007661177894714804 * (r737 col / rDen col % 65536) + 1239664509749907931222894 * (r1226 col / rDen col % 65536))) + (1207841368794302298157663 * (r256 col / rDen col % 65536) + 1233040258321436280756286 * (r747 col / rDen col % 65536) + 1205078698342794099609346 * (r1236 col / rDen col % 65536))) + (1218826922777681315967553 * (r266 col / rDen col % 65536) + 1208142250299342391210537 * (r757 col / rDen col % 65536) + 1206361073539159671615673 * (r1246 col / rDen col % 65536))) + (1170965742661992171188840 * (r276 col / rDen col % 65536) + 1202956355630318893809576 * (r767 col / rDen col % 65536) + 1216825389637276176942276 * (r1256 col / rDen col % 65536))) + (1166801893627788790313305 * (r286 col / rDen col % 65536) + 1262564535153973019869435 * (r777 col / rDen col % 65536) + 1199573387625006445759555 * (r1266 col / rDen col % 65536))) + (1185152900352650454690019 * (r296 col / rDen col % 65536) + 1241137489043817206675535 * (r787 col / rDen col % 65536) + 1089195929378707280394949 * (r1276 col / rDen col % 65536))) + (1172889963299202027448720 * (r306 col / rDen col % 65536) + 1204324563337270009573936 * (r797 col / rDen col % 65536) + 1222896113513615680706736 * (r1286 col / rDen col % 65536))) + (1188935283720352161206464 * (r316 col / rDen col % 65536) + 1183472379002082871677082 * (r807 col / rDen col % 65536) + 1287774262476190053119968 * (r1296 col / rDen col % 65536))) + (1250265823526956429399849 * (r326 col / rDen col % 65536) + 1230814170403513639929172 * (r817 col / rDen col % 65536) + 1213816832587302428141844 * (r1306 col / rDen col % 65536))) + (943152898452076325787688 * (r336 col / rDen col % 65536) + 1412665134843171655957886 * (r827 col / rDen col % 65536) + 851353954610656543675696 * (r1316 col / rDen col % 65536))) + (1415311136437835593217048 * (r346 col / rDen col % 65536) + 1021834450213262463007768 * (r837 col / rDen col % 65536) + 1099034647163724372579265 * (r1326 col / rDen col % 65536))) + (1213951881428906320959412 * (r356 col / rDen col % 65536) + 1212284792905830371300800 * (r847 col / rDen col % 65536) + 1222503279606594594661120 * (r1336 col / rDen col % 65536))) + (1151427752026159211972513 * (r366 col / rDen col % 65536) + 1466376073877983035714193 * (r857 col / rDen col % 65536) + 1106260335340980566147065 * (r1346 col / rDen col % 65536))) + (1098207535723763782696272 * (r376 col / rDen col % 65536) + 1283451981121678218222496 * (r867 col / rDen col % 65536) + 1113465887085307345426696 * (r1356 col / rDen col % 65536))) + (1178758204249152548421866 * (r386 col / rDen col % 65536) + 1183024454314072302496777 * (r877 col / rDen col % 65536) + 1236729500284227014489386 * (r1366 col / rDen col % 65536))) + (1224691599345686295327292 * (r396 col / rDen col % 65536) + 1228614518120876812231900 * (r887 col / rDen col % 65536) + 1227092559783560490934660 * (r1376 col / rDen col % 65536))) + (1239034461448149356043538 * (r406 col / rDen col % 65536) + 1202086361404781528521990 * (r897 col / rDen col % 65536) + 1202683456927401351249379 * (r1386 col / rDen col % 65536))) + (1257638197686006602106820 * (r416 col / rDen col % 65536) + 1271710852713006976005229 * (r907 col / rDen col % 65536) + 1217153748921026958537268 * (r1396 col / rDen col % 65536))) + (1212363366172285366852562 * (r426 col / rDen col % 65536) + 1201932954476378216896312 * (r917 col / rDen col % 65536) + 1173980094891962359074940 * (r1406 col / rDen col % 65536))) + (1381251960114303741939796 * (r436 col / rDen col % 65536) + 1322415540688736987699696 * (r927 col / rDen col % 65536) + 1342696050153055750284076 * (r1416 col / rDen col % 65536))) + (1248590633466791986470256 * (r446 col / rDen col % 65536) + 1281965982606614692382512 * (r937 col / rDen col % 65536) + 1473097651055026886159056 * (r1426 col / rDen col % 65536))) + (1156466639997597649032575 * (r456 col / rDen col % 65536) + 1199380077291788544916941 * (r947 col / rDen col % 65536) + 1221058612630504923373011 * (r1436 col / rDen col % 65536))) + (1057916206489918296112771 * (r466 col / rDen col % 65536) + 1275333327673694871518556 * (r957 col / rDen col % 65536) + 1186519048585872411976276 * (r1446 col / rDen col % 65536))) + (1230049970817565742844184 * (r476 col / rDen col % 65536) + 1291495733144254857278167 * (r967 col / rDen col % 65536) + 1275004056313879481279208 * (r1456 col / rDen col % 65536))) + (1160551370408067801125029 * (r486 col / rDen col % 65536) + 1192606020601646791502374 * (r977 col / rDen col % 65536) + 1241015019685444981805790 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 178501676898901620793729778 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_676 (col : Nat) : specialized676 col = jrNat 676 col := by
  rfl

def alphaSpecial676 (b : Nat) : Nat :=
  sumNat (fun j => (specialized676 (20*b+j) - if 676 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_676 (b : Nat) : alphaPart 676 b = alphaSpecial676 b := by
  unfold alphaPart alphaSpecial676
  simp only [specialized_correct_676]

theorem alpha_part_676_0 : alphaPart 676 0 = 5613078784590196835375617 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_1 : alphaPart 676 1 = 5619743457487556613229005 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_2 : alphaPart 676 2 = 5372421131465297318485906 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_3 : alphaPart 676 3 = 7648158175182193990987504 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_4 : alphaPart 676 4 = 6641960855506206103727021 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_5 : alphaPart 676 5 = 4050064354740976170778264 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_6 : alphaPart 676 6 = 5257228320373767520209629 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_7 : alphaPart 676 7 = 4792147782238388520088874 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_8 : alphaPart 676 8 = 5436782051940850327145801 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_9 : alphaPart 676 9 = 5442776424761668176278493 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_10 : alphaPart 676 10 = 7016301004425147787822004 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_11 : alphaPart 676 11 = 3527787031976029480658019 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_12 : alphaPart 676 12 = 7083982754612215244284307 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_13 : alphaPart 676 13 = 5972234364280104098629307 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_14 : alphaPart 676 14 = 7369943500298298184796794 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_15 : alphaPart 676 15 = 6515267290701072188992410 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_16 : alphaPart 676 16 = 5546116146239692808794230 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_17 : alphaPart 676 17 = 3776336875222503272975312 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_18 : alphaPart 676 18 = 8522722027532979844646808 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_19 : alphaPart 676 19 = 4118263034547362710149519 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_20 : alphaPart 676 20 = 4748801837908715009211300 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_21 : alphaPart 676 21 = 6936878036046977686345198 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_22 : alphaPart 676 22 = 7667944242574551913846736 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_23 : alphaPart 676 23 = 4310799292071318167241535 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_24 : alphaPart 676 24 = 4736938978804552593732056 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_25 : alphaPart 676 25 = 6153428971677336246025889 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_26 : alphaPart 676 26 = 4440089369977667350441918 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_27 : alphaPart 676 27 = 7219036443398448747246782 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_28 : alphaPart 676 28 = 5335790461116138783573095 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_29 : alphaPart 676 29 = 5021540080136165840665739 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_30 : alphaPart 676 30 = 4678163642654710508169455 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_31 : alphaPart 676 31 = 4860908441552630568337453 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_32 : alphaPart 676 32 = 5670028433986270547039388 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_33 : alphaPart 676 33 = 6148466700184342363478617 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_34 : alphaPart 676 34 = 6243666453497228637310513 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_35 : alphaPart 676 35 = 6295204347049576197303840 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_36 : alphaPart 676 36 = 6200097028776882648343859 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_37 : alphaPart 676 37 = 6083619080782188909287381 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_38 : alphaPart 676 38 = 4671458680365674956113725 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_39 : alphaPart 676 39 = 5575816211682298020383335 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_40 : alphaPart 676 40 = 5571880741089172374833267 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_41 : alphaPart 676 41 = 6513871458908167159451471 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_42 : alphaPart 676 42 = 4641508385381709696231043 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_43 : alphaPart 676 43 = 6381940997005243079003148 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_44 : alphaPart 676 44 = 6163445898306802423101862 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_45 : alphaPart 676 45 = 4891062878425675332432882 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_46 : alphaPart 676 46 = 5020101638408419040335959 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_47 : alphaPart 676 47 = 5996819672746924090311762 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_48 : alphaPart 676 48 = 4116309161437940232537580 := by
  rw [alpha_special_eq_676]
  decide +kernel
theorem alpha_part_676_49 : alphaPart 676 49 = 7187777003690606810157638 := by
  rw [alpha_special_eq_676]
  decide +kernel

def alphaValues676 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5613078784590196835375617 else (if b < 2 then 5619743457487556613229005 else 5372421131465297318485906)) else (if b < 4 then 7648158175182193990987504 else (if b < 5 then 6641960855506206103727021 else 4050064354740976170778264))) else (if b < 9 then (if b < 7 then 5257228320373767520209629 else (if b < 8 then 4792147782238388520088874 else 5436782051940850327145801)) else (if b < 10 then 5442776424761668176278493 else (if b < 11 then 7016301004425147787822004 else 3527787031976029480658019)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7083982754612215244284307 else (if b < 14 then 5972234364280104098629307 else 7369943500298298184796794)) else (if b < 16 then 6515267290701072188992410 else (if b < 17 then 5546116146239692808794230 else 3776336875222503272975312))) else (if b < 21 then (if b < 19 then 8522722027532979844646808 else (if b < 20 then 4118263034547362710149519 else 4748801837908715009211300)) else (if b < 23 then (if b < 22 then 6936878036046977686345198 else 7667944242574551913846736) else (if b < 24 then 4310799292071318167241535 else 4736938978804552593732056))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6153428971677336246025889 else (if b < 27 then 4440089369977667350441918 else 7219036443398448747246782)) else (if b < 29 then 5335790461116138783573095 else (if b < 30 then 5021540080136165840665739 else 4678163642654710508169455))) else (if b < 34 then (if b < 32 then 4860908441552630568337453 else (if b < 33 then 5670028433986270547039388 else 6148466700184342363478617)) else (if b < 35 then 6243666453497228637310513 else (if b < 36 then 6295204347049576197303840 else 6200097028776882648343859)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6083619080782188909287381 else (if b < 39 then 4671458680365674956113725 else 5575816211682298020383335)) else (if b < 41 then 5571880741089172374833267 else (if b < 42 then 6513871458908167159451471 else 4641508385381709696231043))) else (if b < 46 then (if b < 44 then 6381940997005243079003148 else (if b < 45 then 6163445898306802423101862 else 4891062878425675332432882)) else (if b < 48 then (if b < 47 then 5020101638408419040335959 else 5996819672746924090311762) else (if b < 49 then 4116309161437940232537580 else 7187777003690606810157638))))))

theorem alpha_row_676 : alphaRow 676 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 676 380000000000000000000000000 alphaValues676
  · intro b
    fin_cases b
    · exact alpha_part_676_0
    · exact alpha_part_676_1
    · exact alpha_part_676_2
    · exact alpha_part_676_3
    · exact alpha_part_676_4
    · exact alpha_part_676_5
    · exact alpha_part_676_6
    · exact alpha_part_676_7
    · exact alpha_part_676_8
    · exact alpha_part_676_9
    · exact alpha_part_676_10
    · exact alpha_part_676_11
    · exact alpha_part_676_12
    · exact alpha_part_676_13
    · exact alpha_part_676_14
    · exact alpha_part_676_15
    · exact alpha_part_676_16
    · exact alpha_part_676_17
    · exact alpha_part_676_18
    · exact alpha_part_676_19
    · exact alpha_part_676_20
    · exact alpha_part_676_21
    · exact alpha_part_676_22
    · exact alpha_part_676_23
    · exact alpha_part_676_24
    · exact alpha_part_676_25
    · exact alpha_part_676_26
    · exact alpha_part_676_27
    · exact alpha_part_676_28
    · exact alpha_part_676_29
    · exact alpha_part_676_30
    · exact alpha_part_676_31
    · exact alpha_part_676_32
    · exact alpha_part_676_33
    · exact alpha_part_676_34
    · exact alpha_part_676_35
    · exact alpha_part_676_36
    · exact alpha_part_676_37
    · exact alpha_part_676_38
    · exact alpha_part_676_39
    · exact alpha_part_676_40
    · exact alpha_part_676_41
    · exact alpha_part_676_42
    · exact alpha_part_676_43
    · exact alpha_part_676_44
    · exact alpha_part_676_45
    · exact alpha_part_676_46
    · exact alpha_part_676_47
    · exact alpha_part_676_48
    · exact alpha_part_676_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
