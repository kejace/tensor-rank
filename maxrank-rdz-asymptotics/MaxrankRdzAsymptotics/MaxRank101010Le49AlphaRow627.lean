module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized627 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1196499233780094813192508 * (r6 col / rDen col % 65536) + 1331652956830799266193128 * (r492 col / rDen col % 65536) + 1181893122548268339229990 * (r987 col / rDen col % 65536))) + (1156431404331235163336216 * (r16 col / rDen col % 65536) + 1253116018981058658527952 * (r502 col / rDen col % 65536) + 969371449721322464787936 * (r997 col / rDen col % 65536))) + (1121810978041651172222476 * (r26 col / rDen col % 65536) + 1257151047794355434883691 * (r512 col / rDen col % 65536) + 1105718251622218858513156 * (r1007 col / rDen col % 65536))) + (1206901872431511464128796 * (r36 col / rDen col % 65536) + 1198036587774211314528600 * (r522 col / rDen col % 65536) + 1248012529156595423085306 * (r1017 col / rDen col % 65536))) + (1175946453227529516593776 * (r46 col / rDen col % 65536) + 1030992676135127638004656 * (r532 col / rDen col % 65536) + 1301804801462451426884176 * (r1027 col / rDen col % 65536))) + (1134532673686705201197124 * (r56 col / rDen col % 65536) + 1268424566938020981055000 * (r542 col / rDen col % 65536) + 1062841790167637039254374 * (r1037 col / rDen col % 65536))) + (1328028145327392971966351 * (r66 col / rDen col % 65536) + 1269453414348917429239851 * (r552 col / rDen col % 65536) + 1247690081082851737408125 * (r1047 col / rDen col % 65536))) + (1167817781056082371268701 * (r76 col / rDen col % 65536) + 1196214120780854924040366 * (r562 col / rDen col % 65536) + 1212964746895033583606086 * (r1057 col / rDen col % 65536))) + (1215776009430730539695536 * (r86 col / rDen col % 65536) + 1245380552669024476131626 * (r572 col / rDen col % 65536) + 1238060450765379783641056 * (r1067 col / rDen col % 65536))) + (1207550302679144841820465 * (r96 col / rDen col % 65536) + 1210671941463217332597717 * (r582 col / rDen col % 65536) + 1200914079221858665263565 * (r1077 col / rDen col % 65536))) + (1137568793114566908367906 * (r106 col / rDen col % 65536) + 1182304788048000355428526 * (r592 col / rDen col % 65536) + 1256181059810676320391676 * (r1087 col / rDen col % 65536))) + (1268750460357687432634288 * (r116 col / rDen col % 65536) + 804915559065626397942044 * (r602 col / rDen col % 65536) + 1154124574129925473779520 * (r1097 col / rDen col % 65536))) + (1338263402566256174176564 * (r126 col / rDen col % 65536) + 1297769513953484979003496 * (r612 col / rDen col % 65536) + 1346525596975330694866466 * (r1107 col / rDen col % 65536))) + (1204741706977827193868976 * (r136 col / rDen col % 65536) + 1249324585561588088382410 * (r622 col / rDen col % 65536) + 1181785355182035193736376 * (r1117 col / rDen col % 65536))) + (947386305953627633901528 * (r146 col / rDen col % 65536) + 1314508914492752295020619 * (r632 col / rDen col % 65536) + 1107933999953570308152392 * (r1127 col / rDen col % 65536))) + (1172467375675998660807679 * (r156 col / rDen col % 65536) + 1195438417421907127785281 * (r642 col / rDen col % 65536) + 1253479721859734845304791 * (r1137 col / rDen col % 65536))) + (1285564488504261598569312 * (r166 col / rDen col % 65536) + 1160668960880434582270144 * (r652 col / rDen col % 65536) + 1166721784487996320854994 * (r1147 col / rDen col % 65536))) + (1242424612347611028197929 * (r176 col / rDen col % 65536) + 1165736100866241454461460 * (r662 col / rDen col % 65536) + 1108369051189941930119028 * (r1157 col / rDen col % 65536))) + (796861011139469010967474 * (r186 col / rDen col % 65536) + 1371936370745681617749826 * (r672 col / rDen col % 65536) + 1070835228802134870363601 * (r1167 col / rDen col % 65536))) + (1352578110847712191285648 * (r196 col / rDen col % 65536) + 1197333174720080187240320 * (r682 col / rDen col % 65536) + 1197116304177433916353408 * (r1177 col / rDen col % 65536))) + (1221825125641808260980764 * (r206 col / rDen col % 65536) + 1239531480666453994894788 * (r692 col / rDen col % 65536) + 1223622473443285699263855 * (r1187 col / rDen col % 65536))) + (1017368615495963355409336 * (r216 col / rDen col % 65536) + 1282409997661271824721712 * (r702 col / rDen col % 65536) + 1162891565137167645108136 * (r1197 col / rDen col % 65536))) + (1233466809008005694054132 * (r226 col / rDen col % 65536) + 1208473744153013601545168 * (r712 col / rDen col % 65536) + 1205791338135204082018628 * (r1207 col / rDen col % 65536))) + (873122511274533214961758 * (r236 col / rDen col % 65536) + 1108134428785353425569687 * (r722 col / rDen col % 65536) + 1313423445404570396483378 * (r1217 col / rDen col % 65536))) + (1461607029270683612555357 * (r246 col / rDen col % 65536) + 1241090667527597769773482 * (r732 col / rDen col % 65536) + 1244174717248757921942242 * (r1227 col / rDen col % 65536))) + (1229781998247409816211579 * (r256 col / rDen col % 65536) + 1187733851210661548174506 * (r742 col / rDen col % 65536) + 1124734636452302748509086 * (r1237 col / rDen col % 65536))) + (1210774663578441947404288 * (r266 col / rDen col % 65536) + 1207062346021832227362304 * (r752 col / rDen col % 65536) + 1208724440129618715051460 * (r1247 col / rDen col % 65536))) + (1031387934935361836571223 * (r276 col / rDen col % 65536) + 1219093151793035682686326 * (r762 col / rDen col % 65536) + 1187234012519898875499226 * (r1257 col / rDen col % 65536))) + (1228132839586843672460794 * (r286 col / rDen col % 65536) + 1212712689016276628827015 * (r772 col / rDen col % 65536) + 1269328157349823126011334 * (r1267 col / rDen col % 65536))) + (1201251944576798545532486 * (r296 col / rDen col % 65536) + 1086567505228621657568762 * (r782 col / rDen col % 65536) + 1219100353905243388391591 * (r1277 col / rDen col % 65536))) + (1257433640708460782991030 * (r306 col / rDen col % 65536) + 1201653882700649503077416 * (r792 col / rDen col % 65536) + 1197026865671288743594716 * (r1287 col / rDen col % 65536))) + (1214821108878593970534274 * (r316 col / rDen col % 65536) + 1203820518179286616570618 * (r802 col / rDen col % 65536) + 1092994999026709093333477 * (r1297 col / rDen col % 65536))) + (1253755920897642712700901 * (r326 col / rDen col % 65536) + 1216149499106667024844076 * (r812 col / rDen col % 65536) + 1224997178270468210492220 * (r1307 col / rDen col % 65536))) + (1238595996226264511233808 * (r336 col / rDen col % 65536) + 1107835104922683844525116 * (r822 col / rDen col % 65536) + 1128473917504549162828656 * (r1317 col / rDen col % 65536))) + (1208961217387629534413643 * (r346 col / rDen col % 65536) + 1202985000904633095770329 * (r832 col / rDen col % 65536) + 1208332255817259261455107 * (r1327 col / rDen col % 65536))) + (1268837100117398796553120 * (r356 col / rDen col % 65536) + 1187258540554480706900992 * (r842 col / rDen col % 65536) + 1183835772203563972186240 * (r1337 col / rDen col % 65536))) + (1040132346126495274000032 * (r366 col / rDen col % 65536) + 817933823463503009722354 * (r852 col / rDen col % 65536) + 1407376375255125051820624 * (r1347 col / rDen col % 65536))) + (1415149944814373091720880 * (r376 col / rDen col % 65536) + 1342597442392095023736436 * (r862 col / rDen col % 65536) + 1308057114768550572185536 * (r1357 col / rDen col % 65536))) + (1204677014360284071405601 * (r386 col / rDen col % 65536) + 1168205525633257264090201 * (r872 col / rDen col % 65536) + 1211416625524301321192689 * (r1367 col / rDen col % 65536))) + (1161490355634414202412242 * (r396 col / rDen col % 65536) + 1267473555997066359113962 * (r882 col / rDen col % 65536) + 1190544715162853891225332 * (r1377 col / rDen col % 65536))) + (1226333488702185994330164 * (r406 col / rDen col % 65536) + 1203697497230904590561308 * (r892 col / rDen col % 65536) + 1204204560933227135741995 * (r1387 col / rDen col % 65536))) + (1173092438708154973794326 * (r416 col / rDen col % 65536) + 1227496131235363781332351 * (r902 col / rDen col % 65536) + 1188462506856089602768858 * (r1397 col / rDen col % 65536))) + (1027177528127134310560000 * (r426 col / rDen col % 65536) + 1359622517147393357317264 * (r912 col / rDen col % 65536) + 1123189030032995174971648 * (r1407 col / rDen col % 65536))) + (1263029712141078758224151 * (r436 col / rDen col % 65536) + 1175811513015916724840916 * (r922 col / rDen col % 65536) + 1064987082181857681869676 * (r1417 col / rDen col % 65536))) + (1192635257494539943344208 * (r446 col / rDen col % 65536) + 1052265432802548487366852 * (r932 col / rDen col % 65536) + 1259510579869752103882048 * (r1427 col / rDen col % 65536))) + (1212949106843073539658496 * (r456 col / rDen col % 65536) + 1199005068109908952654851 * (r942 col / rDen col % 65536) + 1208030484808567852431616 * (r1437 col / rDen col % 65536))) + (1212908653374216151793103 * (r466 col / rDen col % 65536) + 1192622132534926235890796 * (r952 col / rDen col % 65536) + 1206518696998313520822516 * (r1447 col / rDen col % 65536))) + (1214989232750288962251858 * (r476 col / rDen col % 65536) + 1034589892537409025710058 * (r962 col / rDen col % 65536) + 1199942615404887465240365 * (r1457 col / rDen col % 65536))) + (1253602372376521415514476 * (r486 col / rDen col % 65536) + 1175000152504500387687546 * (r972 col / rDen col % 65536) + 1194669450770047071033336 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 175510996337269070418052801 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_627 (col : Nat) : specialized627 col = jrNat 627 col := by
  rfl

def alphaSpecial627 (b : Nat) : Nat :=
  sumNat (fun j => (specialized627 (20*b+j) - if 627 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_627 (b : Nat) : alphaPart 627 b = alphaSpecial627 b := by
  unfold alphaPart alphaSpecial627
  simp only [specialized_correct_627]

theorem alpha_part_627_0 : alphaPart 627 0 = 5687962929413631716145307 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_1 : alphaPart 627 1 = 5609738456424698495599163 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_2 : alphaPart 627 2 = 6737253446851502944269758 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_3 : alphaPart 627 3 = 5069156626776626923208013 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_4 : alphaPart 627 4 = 4833202319096283099288807 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_5 : alphaPart 627 5 = 5655273863017737809260159 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_6 : alphaPart 627 6 = 5592905950735692431130460 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_7 : alphaPart 627 7 = 6944380540211101082158882 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_8 : alphaPart 627 8 = 6789652244479831826863408 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_9 : alphaPart 627 9 = 5107124457021793070731823 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_10 : alphaPart 627 10 = 5212584720729137067744831 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_11 : alphaPart 627 11 = 5494336652175854103264356 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_12 : alphaPart 627 12 = 6494058762843620629548479 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_13 : alphaPart 627 13 = 4334239231599572602871061 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_14 : alphaPart 627 14 = 5123845000651326724591038 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_15 : alphaPart 627 15 = 6447238886741125692550589 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_16 : alphaPart 627 16 = 7172818183056439943317039 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_17 : alphaPart 627 17 = 6509849363146938354464743 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_18 : alphaPart 627 18 = 4852563100285114297646737 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_19 : alphaPart 627 19 = 4870783415357755561914043 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_20 : alphaPart 627 20 = 7068604165562258263275398 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_21 : alphaPart 627 21 = 6092838425971257304458089 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_22 : alphaPart 627 22 = 5468316348783968194326553 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_23 : alphaPart 627 23 = 6597478813619238678662638 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_24 : alphaPart 627 24 = 4366067015289278570802455 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_25 : alphaPart 627 25 = 6069693253807390329627120 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_26 : alphaPart 627 26 = 5006879421843437129848708 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_27 : alphaPart 627 27 = 4511929229551906887745353 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_28 : alphaPart 627 28 = 4979235050427946553218755 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_29 : alphaPart 627 29 = 4716010825088069234547823 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_30 : alphaPart 627 30 = 7095241977297144222665019 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_31 : alphaPart 627 31 = 4555626520985937040024023 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_32 : alphaPart 627 32 = 7170274008244680611233315 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_33 : alphaPart 627 33 = 6348364267893993087277212 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_34 : alphaPart 627 34 = 5900398666775043633557144 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_35 : alphaPart 627 35 = 5577373631957868009200786 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_36 : alphaPart 627 36 = 5881509084125003069659213 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_37 : alphaPart 627 37 = 6133607195032427880419395 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_38 : alphaPart 627 38 = 6006903601975109420432646 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_39 : alphaPart 627 39 = 4509019630885001312211499 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_40 : alphaPart 627 40 = 4922295618413366807928770 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_41 : alphaPart 627 41 = 5488385607648910161745270 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_42 : alphaPart 627 42 = 5135971063967007022315863 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_43 : alphaPart 627 43 = 7346163803762172712314632 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_44 : alphaPart 627 44 = 4463465218863752480978518 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_45 : alphaPart 627 45 = 5324927474215472817319442 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_46 : alphaPart 627 46 = 5564997700598808155939797 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_47 : alphaPart 627 47 = 4908821763904407759783041 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_48 : alphaPart 627 48 = 4649047637121618626346060 := by
  rw [alpha_special_eq_627]
  decide +kernel
theorem alpha_part_627_49 : alphaPart 627 49 = 6183814812254407381391889 := by
  rw [alpha_special_eq_627]
  decide +kernel

def alphaValues627 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5687962929413631716145307 else (if b < 2 then 5609738456424698495599163 else 6737253446851502944269758)) else (if b < 4 then 5069156626776626923208013 else (if b < 5 then 4833202319096283099288807 else 5655273863017737809260159))) else (if b < 9 then (if b < 7 then 5592905950735692431130460 else (if b < 8 then 6944380540211101082158882 else 6789652244479831826863408)) else (if b < 10 then 5107124457021793070731823 else (if b < 11 then 5212584720729137067744831 else 5494336652175854103264356)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6494058762843620629548479 else (if b < 14 then 4334239231599572602871061 else 5123845000651326724591038)) else (if b < 16 then 6447238886741125692550589 else (if b < 17 then 7172818183056439943317039 else 6509849363146938354464743))) else (if b < 21 then (if b < 19 then 4852563100285114297646737 else (if b < 20 then 4870783415357755561914043 else 7068604165562258263275398)) else (if b < 23 then (if b < 22 then 6092838425971257304458089 else 5468316348783968194326553) else (if b < 24 then 6597478813619238678662638 else 4366067015289278570802455))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6069693253807390329627120 else (if b < 27 then 5006879421843437129848708 else 4511929229551906887745353)) else (if b < 29 then 4979235050427946553218755 else (if b < 30 then 4716010825088069234547823 else 7095241977297144222665019))) else (if b < 34 then (if b < 32 then 4555626520985937040024023 else (if b < 33 then 7170274008244680611233315 else 6348364267893993087277212)) else (if b < 35 then 5900398666775043633557144 else (if b < 36 then 5577373631957868009200786 else 5881509084125003069659213)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6133607195032427880419395 else (if b < 39 then 6006903601975109420432646 else 4509019630885001312211499)) else (if b < 41 then 4922295618413366807928770 else (if b < 42 then 5488385607648910161745270 else 5135971063967007022315863))) else (if b < 46 then (if b < 44 then 7346163803762172712314632 else (if b < 45 then 4463465218863752480978518 else 5324927474215472817319442)) else (if b < 48 then (if b < 47 then 5564997700598808155939797 else 4908821763904407759783041) else (if b < 49 then 4649047637121618626346060 else 6183814812254407381391889))))))

theorem alpha_row_627 : alphaRow 627 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 627 380000000000000000000000000 alphaValues627
  · intro b
    fin_cases b
    · exact alpha_part_627_0
    · exact alpha_part_627_1
    · exact alpha_part_627_2
    · exact alpha_part_627_3
    · exact alpha_part_627_4
    · exact alpha_part_627_5
    · exact alpha_part_627_6
    · exact alpha_part_627_7
    · exact alpha_part_627_8
    · exact alpha_part_627_9
    · exact alpha_part_627_10
    · exact alpha_part_627_11
    · exact alpha_part_627_12
    · exact alpha_part_627_13
    · exact alpha_part_627_14
    · exact alpha_part_627_15
    · exact alpha_part_627_16
    · exact alpha_part_627_17
    · exact alpha_part_627_18
    · exact alpha_part_627_19
    · exact alpha_part_627_20
    · exact alpha_part_627_21
    · exact alpha_part_627_22
    · exact alpha_part_627_23
    · exact alpha_part_627_24
    · exact alpha_part_627_25
    · exact alpha_part_627_26
    · exact alpha_part_627_27
    · exact alpha_part_627_28
    · exact alpha_part_627_29
    · exact alpha_part_627_30
    · exact alpha_part_627_31
    · exact alpha_part_627_32
    · exact alpha_part_627_33
    · exact alpha_part_627_34
    · exact alpha_part_627_35
    · exact alpha_part_627_36
    · exact alpha_part_627_37
    · exact alpha_part_627_38
    · exact alpha_part_627_39
    · exact alpha_part_627_40
    · exact alpha_part_627_41
    · exact alpha_part_627_42
    · exact alpha_part_627_43
    · exact alpha_part_627_44
    · exact alpha_part_627_45
    · exact alpha_part_627_46
    · exact alpha_part_627_47
    · exact alpha_part_627_48
    · exact alpha_part_627_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
